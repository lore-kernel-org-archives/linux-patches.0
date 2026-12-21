Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868681;
	b=dNsgmK0YiXTsYMVYIV/61kcCpFmVkf6si2ssQkKMaPmCe2hxSTe2VsRR8vjnO+IzwEX/
	 fQVyOi2CbC9c7HkR9mqJFjQd6GeY0OiXYUhO/29MAahY3GZneDAydWKW7YlcWJpV5SNGB
	 nOG6Z/280oMzKPMq2x1S5jj9DL5LuYqmEFJmLruuLCrwS3b5l4Qg6x7Qz14y4FL+OIzF/
	 hVAgezs2GVEveZyRqxD9TTB1j0Tsl0G4FgMqJAHXQ3TIdr5o7Lu6K0DQ+0SwM/3PfxMXx
	 FntIwY4IysHpLgvGV76F7Z2WGWKQPV/POHoEUGifsQCWdGJkW6WgCrNDuQkXbtSSm5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5RrWwWc/kDWOIX34V2lCbpXvlPsJa80AY9chfTlkNRk=;
	b=cnETx/9ZkGyrvvyolLK5clAgGbuGURBUCAdAsT9WappQ7eaosgr3NsnMcFHYfXh/vzJM
	 f6j9CGByRLZxnEubaeuMd7xymugvKYizf8qoyWWIMjFoZb4YKppiFeP5w9/EVd3XuAb2e
	 YQw3AWyRnBZRGWZnPa2OkDCiFSUx18U0EC6WEijgGutil4jT+rUt0GwbPz7eccpKNL+Jc
	 19vQGoDkDeRzB7CK9KcR3FqBhICIEA5utAfchW4l5oXmHgP47eGebX1Wg7a7MS80mYMQc
	 PJ0a59alTI1VP92uMFIlB57reLCm96xxQKQG1qt61rV02vREsIYCOCSMjb8U3Qa8MMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C1DryFm8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E3B7606A31A;
	Mon, 21 Dec 2026 15:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C1DryFm8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDFC21F000D9;
	Mon, 21 Dec 2026 15:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868681;
	bh=5RrWwWc/kDWOIX34V2lCbpXvlPsJa80AY9chfTlkNRk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C1DryFm83/zc9hTThs8VMjTvzpTfp6q0glJ0J7oQQR7BFa9SvQSBrWCn3c6J6vxOm
	 6QrfOmu1ROR+3J7fhXet6QWDmMRWfJV1yEhZ93hrJaLKNG0czJ8k9zyx/0anhOhiyf
	 OkJaW5oK4Ax6UHgGu4DxisJZlg9LNjkgWHx97lK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Srinivas Kandagatla <srini@kernel.org>,
	Sanman Pradhan <psanman@juniper.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 094/359] nvmem: core: reject reads and writes beyond the device size
Date: Mon, 21 Dec 2026 16:49:54 +0100
Message-ID: <20261221155108.240375760@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 489dd3947cf56..2d6cf10f3ee4b 100644
--- a/drivers/nvmem/core.c
+++ b/drivers/nvmem/core.c
@@ -154,6 +154,9 @@ static int nvmem_access_with_keepouts(struct nvmem_device *nvmem,
 static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
 			  void *val, size_t bytes)
 {
+	if (offset > nvmem->size || bytes > nvmem->size - offset)
+		return -ERANGE;
+
 	if (!nvmem->nkeepout)
 		return __nvmem_reg_read(nvmem, offset, val, bytes);
 
@@ -163,6 +166,9 @@ static int nvmem_reg_read(struct nvmem_device *nvmem, unsigned int offset,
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



