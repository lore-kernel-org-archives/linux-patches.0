Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869645;
	b=eCR1JETlKPjeVtQ/zz+YTM30IdLfLFr2CVcoJAYnIR4sUWqBJhT32HRqtZ9nA9R1+ciH
	 bFeyo4ZQQldCnHgTpL1/fLBHkhyzJj0STZt0CyiApuXjzyO7Sn+7g1jvgT8wCNq1pqOmi
	 Erf3hVetRTk0irMJf6e81DEEsADd21LCGmBstx0LlHaYgk4TVEExDocPC44nICAwaMWa5
	 J+4LF2ln1EraDbCpbr63doLUx0bU26MxdrOlh+5dznwAay5JqYnyHzXarE30r2N6QSGKE
	 oU09Okn/Qvn4mwSjCD4HE+QKy0a46LOwPF6yu8FBmpw+qUUBViPf8KhaUw5ZTi2PWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J+wqce9oZWwsEbCKKHoLQeM30WGBhyXNvL6IosK5tZA=;
	b=ChULDzKVDOBUe/RTQmDDPRc28gdb3C+Tagffd1Ued534QAjerlYUiLIHVe4pJvFWz0fl
	 6tYqugfEKYlWmAYQiAkc4kjURfn9NEujNNuYHYKJnNUvd0+cQWPFlYEqI+T7vnhbhRA2j
	 YZ0WqHTmRAKotGqCqvzexL+nAv/vmZcDOEd9VK2d3Z9XL9QezoaUIjbYyzMYxplELsb+u
	 Ez3YkmauddWNhHpoFdQB19ObYpZY3HrICvzoIAxIdikb8MmE/GKRpHWWSonxjTydUjpgB
	 EesNqzxvOQYfy0Og3wA62o1XybktH1DThbUhWboX5ykWxWv5R4430Oh9eDYwbnKFR7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEORza39;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875E1606A31A;
	Mon, 21 Dec 2026 16:14:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YEORza39
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E80FC1F000D9;
	Mon, 21 Dec 2026 16:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869645;
	bh=J+wqce9oZWwsEbCKKHoLQeM30WGBhyXNvL6IosK5tZA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YEORza390fL8XOQrlmhcSwRZ+e655ikuYvBAsKrmEbqR7oVF3ncjVaB8XrC2kO4Ix
	 dnXZEPAIzyfItXrGEVr6irWFC0NtzX9EC05ciDbXuhjKuNxNmaC5Q4xpSdfB/vKqKT
	 1oOKgvBttw1jhdkM/FGrqxidSJs+xv50oSCdBiWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Srinivas Kandagatla <srini@kernel.org>,
	Sanman Pradhan <psanman@juniper.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 117/336] nvmem: core: reject reads and writes beyond the device size
Date: Mon, 21 Dec 2026 16:50:58 +0100
Message-ID: <20261221155106.056041188@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sanman Pradhan <psanman@juniper.net>

[ Upstream commit ae35ac13e1a527e9daae791598cbb1c11e0026f9 ]

The nvmem core passes the requested offset and length to the provider
callbacks without checking them against the device size. The sysfs
binary attribute is bounded by its size, but the in-kernel device and
cell APIs are not, so a caller can request a range that extends past
the end of the device.

Add a bounds check to nvmem_access_locked(), the common entry point for
device and cell reads and writes, so out-of-range requests are rejected
before keepout processing or provider access, rather than relying on
each provider to validate. The subtraction-based test avoids an
offset + bytes overflow.

Fixes: 69aba7948cbe ("nvmem: Add a simple NVMEM framework for consumers")
Suggested-by: Srinivas Kandagatla <srini@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Sanman Pradhan <psanman@juniper.net>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261201232657.537736-10-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: placed the check in nvmem_reg_read() and nvmem_reg_write() because nvmem_access_locked() is missing ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvmem/core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/nvmem/core.c b/drivers/nvmem/core.c
index 51e6c323c8e84..0106b6feb9cd1 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -143,6 +143,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -152,6 +155,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 static int nvmem_reg_write(struct nvmem_device *nvmem, unsigned int offset,
 			   void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_write(nvmem, offset, val, bytes);
 
-- 
2.53.0



