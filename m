Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435220;
	b=PIsenVSUoeuTrf0fJ5DdkQdbY1c6lg7xAkhTKExQ8lmOecjJPU8zKAgfqv62Y+1mSFgJ
	 ADWXENNYLdfoScbd/CPRuy33Tg7ZhJBKCqYYH7S+UKEPRTT6Vr4qLB3hMs9iLI524jit0
	 v25xhMExNouzTmsMWGZmEl72mhRN13UfP82mOcdTLLR3t09+WbLYWAod//WX1ZYlS5nhC
	 9NNIKpds/SMucn9PPnHCCK3QN8jBpNy4nuFP0IafAAyNfBpv8100v3RTm6CI3NJV7HB6n
	 dVDwGMt5Rw7kxkbBqWRpqONOIraCBAxjhiwzJcM3V2QXv4mviNNfW4fd2x2Sa52Y1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLCDTBxH5XBfVHeOMjB4cPFB/I2K6wFRBEO3bKPNHWk=;
	b=CTf3IPaOiav4UJDXH5O7QPYTIm6kRm6jiPUZmx5CQxUA0ybnNycVToWkRRSx2x2k5F+4
	 KPB8r2xpZv/1UpUHWIeOmZGLjM2Whz1AQ7xUHVaNwyeTJDqbZtmZtgCnULohuKuy8jxc2
	 sOieJjI+CJcIz19lMf7JtCkyCGryfT7kAIdGW6XhnMKAgyU0vhgamcktG4PnhWLZyBzPy
	 5v+sJT6CRG93FrDopu4ixdY0r/JfsQeoTzDijhx9vmYZhiH230q4vqZfq/81Rrp54906i
	 PPRH2U/72HsYNwx+Jiq/qokXHsGBt1all3SSVXd/GBeP9CbfHnY8Z9nZOWaawz1VuCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ticKp/cQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BDE606A320;
	Wed, 16 Dec 2026 15:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ticKp/cQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0104E1F00936;
	Wed, 16 Dec 2026 15:33:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435220;
	bh=aLCDTBxH5XBfVHeOMjB4cPFB/I2K6wFRBEO3bKPNHWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ticKp/cQsR1dP4uXHaMQ20+HWrl+nNdf5XUndkMn59UBSNO7niL5TybhSD6sK2ihw
	 gkMaf2G++UwxmT2BkaXHcQVGnBiUw3XSbeUyoJMmxZvCof0WfB+9duFRnRJtpOnjtH
	 cq+CyhNrW6Jm7oq3rwpEpC1SzAaCPoB1UPJhOMjE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>
Subject: [PATCH 7.3 0623/1124] drm/ast: Add an option to disable Write-Combine
Date: Wed, 16 Dec 2026 15:46:04 +0100
Message-ID: <20261216145358.236742798@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -14,3 +14,12 @@ config DRM_AST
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
@@ -74,6 +74,18 @@ int ast_mm_init(struct ast_device *ast)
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
 
@@ -89,6 +101,7 @@ int ast_mm_init(struct ast_device *ast)
 	ast->vram = devm_ioremap_wc(dev->dev, base, vram_size);
 	if (!ast->vram)
 		return -ENOMEM;
+#endif
 
 	ast->vram_base = base;
 	ast->vram_size = vram_size;


