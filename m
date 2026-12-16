Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439003;
	b=SicwDteKGgYoWrUer6aMuzbz+X5MOhyfadJI1GaE0/42eVKHJoYlBThufd4uxep7YGY+
	 crkDqmKotSblV0aR/SQGMkihnXOuCdqqVqcpI2tpGA5UKsNwTeWIyjpF6bt9CTR6A/KMk
	 DOYSDRvj/4kLL5MI/6CXp+iiAuRrP9XeHjbkCGHxRFvJNz6eQminZcKa3phHIn38wZUIa
	 1vxFLoTbZVmDsh3g3vHOGnOvJHpkCSPGt9Najdlfvv+EdrF519TfPtn6c4uJXL/lWLx5E
	 EXSHD4B1wjKbFFWolW817gmm7V/jY3O0BUA+++gpqpm2SeR/x95wi1sPdhWsQjCK5PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LA3W2/8ik/GF9I3haA9lFbs/m3Wi3s8MTNJdExT4cSI=;
	b=24XCAeKyr7WTkDwz2V4LlquXKBAXH0rrO170nl3fxgk0YexS0+jmAALK6m5Y4udNR6o4
	 wR6gxRxbWKzo0+qthklr4qVCwkT77AfHwP5dbGK+gmKIH8x/TAB+tgyuRUvaCPZUbYRQo
	 fV+eCs48wD1A1Yl1NJdyKQnBfrMw+I6gekjEG4H/yPBDxiG6absu5RjDAmPAyKHwGpuJo
	 tuTGvcSehA7a6bUKrAVwL4UkWJ+kEWBih8pEOFOviRNdQQNdEMYQjiU2x4bouvKeI8sJj
	 +al6j8DzDKQ8ErdK2yLLweBoLp1teFoREwpEmsAHOdkq+v2K/sQNvPB7TbZ4joa2Nqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=anwQDlyl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 309CD606A31D;
	Wed, 16 Dec 2026 16:36:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=anwQDlyl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47FD01F00936;
	Wed, 16 Dec 2026 16:36:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439002;
	bh=LA3W2/8ik/GF9I3haA9lFbs/m3Wi3s8MTNJdExT4cSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=anwQDlyl8Q737nEA7UhFHamJP2g/tPact9P71Z4NI5IEVwpq+OwOwLnwRooFiQqLu
	 dEWFG9Y9XHgkt9pOIfImRY7lCjdwl4U6Vae7VHBilWKUnFKf4Li6Kmq7yXWIIbjbAI
	 HXDDTEL6im2GCwoA+KJ9oq1rl/Et7C6eLbeqQP7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>
Subject: [PATCH 6.18 542/986] drm/ast: Add an option to disable Write-Combine
Date: Wed, 16 Dec 2026 15:46:41 +0100
Message-ID: <20261216145341.947885869@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


