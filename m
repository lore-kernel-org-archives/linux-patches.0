Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441624;
	b=RCZ+mqLhhBDusLlRsozh4MYOR121hzPiv2HzQxveHdz2459niv47nhW+5OV6syTXhNqV
	 /upBk8JZjyF52kE3WwJfoH8yU5/mJXqjsDoRa80HnKf2haTGPfMBNzUWsjVz357gjunPW
	 dRAimrLiRSOwIYiXeT2543RKMidYFDzjzLmovox3pUiVBZw8YmoKkA0cuEBJ+stWM4V1n
	 ACI3K4LpVYqjhQ0r+g0qcxVdXDLEXVXx9sbBZ/RfXLorzi7qfXM0Fqq0T64CooW71iWhf
	 Cl6BrX4VSQdwt5JSw1NOXx8FrN7iKxUI0vp+rK5jV9u/v7N5MVkAjbVrv6MaExFWwMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SXlHKpFc0jf87YEpn2bSJqiDAE5s20TvGe5aUgecP+g=;
	b=NtUInyIp9Y2eWmZpY45eGoQZmLTsFKAX0qANGinWzWJxQw17P/AK20nUqifnj0AMWU1H
	 IvItgDkcbvllINT8w1gTZWCAqXOzzFYu2gqWPdKZma7ZqJtsF7znlXIRWc1xQtQ5bMGkQ
	 F1hJkjAMzmOR+vraWPoJXRHacNNUENR6im1WmS9epjVvZpMl3f9hAeDJ2eg585Par8MRZ
	 wv+kPjVXrctkbBsON8HRcmeHJ1CJCak1MqYLk4KTy9qVSkAjbxwg2lQlgLr5wU0AbqQ9k
	 TfRLC80ZQdtVwQJ0ltHPHb4lborgv6Pyf10iinnpm4qFTJ2yqBIZ5/9v/Taj0TBgTVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBPtAS45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A49A606A31D;
	Wed, 16 Dec 2026 17:20:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBPtAS45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE341F00936;
	Wed, 16 Dec 2026 17:20:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441623;
	bh=SXlHKpFc0jf87YEpn2bSJqiDAE5s20TvGe5aUgecP+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBPtAS45pW0xF/bmhg0YPEPcrztxGNd00f7SQzECXo8rSTbOEe13pPCYZrCV0aK1I
	 X9TLI7iloNKQZ3cU+wxnRBciG4ZVuRVNEr2p/mh7JEgmacOkQQmZcPSsVwNJ0YVMFC
	 xXqEQsm4bapw/+XWfJLKiinKgSX/JVQP0otzEqhQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>
Subject: [PATCH 6.12 490/747] drm/ast: Add an option to disable Write-Combine
Date: Wed, 16 Dec 2026 15:49:20 +0100
Message-ID: <20261216145319.203902153@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Thomas Zimmermann <tzimmermann@suse.de>

commit 204a4125a7e3c3e414448a1dd76d161ba4bf8797 upstream.

WC-mapped video memory presumably has PCI I/O bursts that interfere
with real-time tasks. Seen on AST2600 hardware.

Add an Kconfig option to ast for vmapping the video memory uncached
if CONFIG_RT=y. If set, video-memory access is slower, but avoids
I/O bursts on the PCI us. Mirrors a similar change to mgag200 in
commit b593ea940623 ("drm/mgag200: Add an option to disable
Write-Combine").

Signed-off-by: Thomas Zimmermann <tzimmermann@suse.de>
Fixes: f2fa5a99ca81 ("drm/ast: Convert ast to SHMEM")
Cc: <stable@vger.kernel.org> # v6.2+
Reviewed-by: Jocelyn Falempe <jfalempe@redhat.com>
Link: https://patch.msgid.link/20261120155821.119377-1-tzimmermann@suse.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/ast/Kconfig  |    9 +++++++++
 drivers/gpu/drm/ast/ast_mm.c |   13 +++++++++++++
 2 files changed, 22 insertions(+)

--- a/drivers/gpu/drm/ast/Kconfig
+++ b/drivers/gpu/drm/ast/Kconfig
@@ -13,3 +13,12 @@ config DRM_AST
 	 is bound to the driver. These GPUs are commonly found
 	 in server chipsets.
 
+config DRM_AST_DISABLE_WRITECOMBINE
+	bool "Disable Write Combine mapping of VRAM"
+	depends on DRM_AST && (PREEMPT_RT || COMPILE_TEST)
+	help
+	  The VRAM of AST GPUs is mapped with Write-Combine to improve
+	  performances. This can interfere with real-time tasks; even if they
+	  are running on other CPU cores than the graphics output.
+	  Enable this option only if you run real-time tasks on a server with
+	  Aspeed graphics.
--- a/drivers/gpu/drm/ast/ast_mm.c
+++ b/drivers/gpu/drm/ast/ast_mm.c
@@ -75,6 +75,18 @@ int ast_mm_init(struct ast_device *ast)
 {
 	struct drm_device *dev = &ast->base;
 	struct pci_dev *pdev = to_pci_dev(dev->dev);
+#if defined(CONFIG_DRM_AST_DISABLE_WRITECOMBINE)
+	resource_size_t base;
+	u32 vram_size;
+
+	base = pci_resource_start(pdev, 0);
+
+	vram_size = ast_get_vram_size(ast);
+
+	ast->vram = devm_ioremap(dev->dev, base, vram_size);
+	if (!ast->vram)
+		return -ENOMEM;
+#else
 	resource_size_t base, size;
 	u32 vram_size;
 
@@ -90,6 +102,7 @@ int ast_mm_init(struct ast_device *ast)
 	ast->vram = devm_ioremap_wc(dev->dev, base, vram_size);
 	if (!ast->vram)
 		return -ENOMEM;
+#endif
 
 	ast->vram_base = base;
 	ast->vram_size = vram_size;


