Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445178;
	b=y2942JMmCX8BvQEjVNkjNOlUOgWKtbKaVnpJWcmz9U7EJJXmLWzNaGXFQDzXvXzZ/GRS
	 RFqVo2yltzfGlV0UzFlMdcLZWoIUSEpfVGOAP9014veFTkN+89eeeyXiBEOnX/vdjnLrB
	 RT8WN2rMwzxluJb86ZJk1Bth2cVp15uWGlvTpfBHqKLMSu0RuVBd/zP6OnyoweEQ+wGEO
	 Um2UNhJMOvpYG4SbgW1mRfPdFC22q/OwMM6VYBXB8iWX/tf0qO35jRoUd9EAsC3PN5pxN
	 FrjCIzhmoj4Fu+Kb4gwA8FEqwBMOlE5Ak9pWYIX5p2zqT9vu6b8DuSkONRvQKzB7htg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RlHZGViSbVh8fR0Ok3GAorFybxRavzvFyypoXHlgjPI=;
	b=YXhGMmrRfL4RboR0QuVrKjoCchTfzaz3UL6zXMqBIRdWFbIfqq5rrrgDRsB/wCVIzCPe
	 QByATTieAQGLi+/lXeNDjrzJnK3DxZqUhn15hwocErCWaiVSKL5A5nrCzlXF8n3E9O+eE
	 E/6OgBQQ06qpOD9cpVfE8JUdx2zmH+VTqFrJOdYl6SwdZbtX0qlK/pKUwGWDFwG88ILIE
	 gq1I1vF/xXaORayoNhLVA0EA2csxoRsnXA9hWxTuw+L/Z1KUReN5RC2D88SlTMhIgIHqG
	 T33Br4Y2Z8WUPOl6icE2FRCWbu82HlDhkYfKZPZSpcZ1PRIFf+SKn3SKirrUM1Qwzow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KiwLEiiD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6971606A31D;
	Wed, 16 Dec 2026 18:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KiwLEiiD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E2B1F01566;
	Wed, 16 Dec 2026 18:19:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445177;
	bh=RlHZGViSbVh8fR0Ok3GAorFybxRavzvFyypoXHlgjPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KiwLEiiD+M1KlVNXjkpFjwpTw2s63oQKoVCOhE4I6k80R9MPStb9xdzzDP3Ci/liD
	 fP8JyiVe1C1dkLx+2Z4e9M1AamBsbTcmhXVsEXASpJ1oQN/BpWFL8nCSu0V4EX0nHI
	 vsDYZiX+W8Z+a/IKUa17HbQCCgbEfebr0FJ3O+eQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 369/540] nvmet: use scnprintf() in the passthru device_path show
Date: Wed, 16 Dec 2026 15:50:26 +0100
Message-ID: <20261216145256.525675380@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Used the existing subsys->passthru_ctrl_path field because struct nvmet_passthru is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index d314e636eb78d..2cd4a704cd8d9 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -783,7 +783,7 @@ static ssize_t nvmet_passthru_device_path_show(struct config_item *item,
 {
 	struct nvmet_subsys *subsys = to_subsys(item->ci_parent);
 
-	return snprintf(page, PAGE_SIZE, "%s\n", subsys->passthru_ctrl_path);
+	return scnprintf(page, PAGE_SIZE, "%s\n", subsys->passthru_ctrl_path);
 }
 
 static ssize_t nvmet_passthru_device_path_store(struct config_item *item,
-- 
2.53.0



