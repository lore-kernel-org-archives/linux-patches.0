Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443479;
	b=BPK5Ypv4NGSisnG1LH2f9a8+MXaQiz/MvQ7sJaLDy1v0aQ8WBkLBnscXLdgZMIbsM9hy
	 nhi93XaRRmWDe7f8erhTSwN592KOjhBHvKvwSHOFsBew4adLK8jHAj+qq59HGdYrEPhrp
	 UD3rXM72rEjz/cLvsKYKUCoETQoGMz1tBC5/Ffnbo3eCCYtie+iB55FAZNYbpvOWNhPBY
	 GzIYw9luPPbxQA2wZX8r4M+YENABLFYHNzRVlLBpVOKXH6MgdI4tVU2Va4Enm+G59OvNp
	 SznNeMo+4XJU1cHsKI6U+pQaTmrmlnFv5LZXZw9yFhJYaxAD7nVBPqU9APuSLrG6Bbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wn91Yt3pXFb8gYdE5xTmXQZO+ZcEgwWo4jTRJ+ro1nA=;
	b=bfCZHAAzNXbB/yP3Ngze1FRB33Ht/abw6+RgSSt7vx0wNQVC1p6RnIO5YAtvhSKdTXVP
	 eqtwcgtDgYqNIeuqY8fPzcQrTWOiBRpIRzEL2iO3YdkrFkF4CNEDVf4CkJYlsXYCUqA1o
	 ITTfI5IsxLUYEdjG+XLnoRG63/ej9w4PmK4OoA6A3zoBWcuM5BbJJfk+j3rdlQHy/AR4r
	 UjfEiXmqKx4AwdHakq8I3qW4xmbEOwFows5GYaJuExpY3nUSP8Mv+bSvLVS3xO9OMMfyg
	 2QoJGeKwNzxsqtouoSMD/s0fFYAWx3By69ihiHYJSO+GNoE+pbbsMjMR05N5lY1Yd5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oZg2NPLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE113606A326;
	Wed, 16 Dec 2026 17:51:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oZg2NPLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA2F1F00936;
	Wed, 16 Dec 2026 17:51:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443479;
	bh=Wn91Yt3pXFb8gYdE5xTmXQZO+ZcEgwWo4jTRJ+ro1nA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oZg2NPLCBTX+e5vUrWlBuHEIzlEbjCyi1jtzVIenIBknAPTWoxqgkE+jQBBjixuj6
	 bd9iHtVzzwrr3GeDhMLHb94veTEaTbxovIfpzuQV4dThPYjB4q1JmBfRfK1g3EwIuj
	 UEKAmbLwGabSIIYLFOPVrFuOzPX/YDMvzqAuUPeY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 399/631] nvmet: use scnprintf() in the passthru device_path show
Date: Wed, 16 Dec 2026 15:49:35 +0100
Message-ID: <20261216145304.628968532@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lin Tzu Yang <rongh7426@gmail.com>

[ Upstream commit 24ceb59772a29ae70b5f0f23c4835f00310d1b41 ]

nvmet_passthru_device_path_show() returns the value of snprintf(),
which is the length the output would have had. device_path keeps up
to 4095 bytes, and for such a path the string plus newline does not
fit: snprintf() stores 4095 characters and the NUL, and returns 4096.
configfs then hands all 4096 bytes to userspace, so the read ends
with a NUL byte instead of the last character of the path.

Use scnprintf(), which returns the number of characters actually
stored. A path that does not fit now loses only its trailing newline.

Fixes: cae5b01a2afc ("nvmet: introduce the passthru configfs interface")
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
[ sashal: Used subsys->passthru_ctrl_path directly because struct nvmet_passthru is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index ddf28f260b801..98e56ad53cd8a 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -784,7 +784,7 @@ static ssize_t nvmet_passthru_device_path_show(struct config_item *item,
 {
 	struct nvmet_subsys *subsys = to_subsys(item->ci_parent);
 
-	return snprintf(page, PAGE_SIZE, "%s\n", subsys->passthru_ctrl_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n", subsys->passthru_ctrl_path);
 }
 
 static ssize_t nvmet_passthru_device_path_store(struct config_item *item,
-- 
2.53.0



