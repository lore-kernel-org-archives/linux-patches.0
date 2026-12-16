Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441107;
	b=GTJ9HC8QliCVKm3Kv2i5YQzIdeoXSZcvPhJCSXZ67cnSa+x2KmcaZxQWDkSisIUfd8+H
	 hsSWQh1Lr4B+8dJaYRCpocBYzsQ6RbIdKvN1F1K6fEhs3nJtKU+3LcX50jdBaA1gnBtrl
	 mHAT0UtLwtl3hQlMKPDTRQ2BNUODApP0ogmQv/IFDeTWlbo+JewAV+zbT96iCA94oljLA
	 Qke59r7y6oDOFE8Q+YiuGlXjvsRBcr1hX+wNQtZpkIdN+vW7jJoNjaDTMq6Wt2qghGLVH
	 mbbqEOUTl1m0rU0kx5sHUW35wg36g2ilxs7VMBuLD0NVYMwHMtfhkZ5vQrx4mg8ItTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V5g5vxCFcKIeSG/2+yPM57X2838rSoVRv8k3VV/qKDI=;
	b=d3vkDfNjyOhnash0C1RVdbLvDH1hH5ya7al2At2kUn6rLA+uhgN/bx/4UkrrjoT6sHXy
	 CbvBvzudL2pMEpID6S83rRxoD31+rQnEEYvhHz6o2hFAlUoonVBAwWOnIK45as7iMbZzv
	 tJRg5O0QpG0P+3aa1/lq54YvJ5nXVVs5ov4dgCp5TRtoKMjwQwtkModDxrQYsyAy74ARS
	 fKTXHZk+ZuqBL7Nlxtd9IxFD/1xv6PD/mTo05IEj+8l/vDJNyasFSvls8g0SdPZEABUq4
	 xf+377JEHkX8Mz66UiE3V8IHQGK1EQ1Qu5r/bkOh4jiON7A/YVQRwoTDzBNfeOY0BEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mXmOfIDX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E881606A31D;
	Wed, 16 Dec 2026 17:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mXmOfIDX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F871F00936;
	Wed, 16 Dec 2026 17:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441107;
	bh=V5g5vxCFcKIeSG/2+yPM57X2838rSoVRv8k3VV/qKDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mXmOfIDXVBFr+MzDUN6qZsI7yUQ/cUegUTpZIIM0YXMF+36kmoPkBaccibgyH56TQ
	 an64MhcZs0BWqPLcuSHllqV6Mhp2HnFEJh+1s5N/1Jt2xSJFKUd3b673pUd4DLVvuC
	 4xh/ZTyc5S2wTW5fjg1UCO1+NX5zwBf+EwXECJAw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 268/747] drm/vmwgfx: Check whether CRTC is active when updating planes
Date: Wed, 16 Dec 2026 15:45:38 +0100
Message-ID: <20261216145313.112704731@linuxfoundation.org>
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

From: Ian Forbes <ian.forbes@broadcom.com>

[ Upstream commit 0771ae93718bb016f80eb8e7d4b43135ad168999 ]

The IGT test kms_universal_plane triggers the error condition in this
branch because the screen target is not defined.

Also access the STDU via the plane since it's guaranteed to be non-null.

Fixes: e05162c017e2 ("drm: Store new plane state in a variable for atomic_update and disable")
Signed-off-by: Ian Forbes <ian.forbes@broadcom.com>
Reviewed-by: Zack Rusin <zack.rusin@broadcom.com>
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Link: https://patch.msgid.link/20260522195303.797091-1-ian.forbes@broadcom.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c b/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
index 3ce67d51566f8..187ee69e56e76 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
@@ -44,6 +44,8 @@
 	container_of(x, struct vmw_screen_target_display_unit, base.encoder)
 #define vmw_connector_to_stdu(x) \
 	container_of(x, struct vmw_screen_target_display_unit, base.connector)
+#define vmw_primary_to_stdu(x) \
+	container_of(x, struct vmw_screen_target_display_unit, base.primary)
 
 /*
  * Some renderers such as llvmpipe will align the width and height of their
@@ -1418,7 +1420,8 @@ vmw_stdu_primary_plane_atomic_update(struct drm_plane *plane,
 	int ret;
 
 	/* If case of device error, maintain consistent atomic state */
-	if (crtc && new_state->fb) {
+	if (crtc && new_state->fb &&
+	    drm_atomic_get_new_crtc_state(state, crtc)->active) {
 		struct vmw_framebuffer *vfb =
 			vmw_framebuffer_to_vfb(new_state->fb);
 		stdu = vmw_crtc_to_stdu(crtc);
@@ -1442,9 +1445,8 @@ vmw_stdu_primary_plane_atomic_update(struct drm_plane *plane,
 		if (ret)
 			DRM_ERROR("Failed to update STDU.\n");
 	} else {
-		crtc = old_state->crtc;
-		stdu = vmw_crtc_to_stdu(crtc);
-		dev_priv = vmw_priv(crtc->dev);
+		stdu = vmw_primary_to_stdu(plane);
+		dev_priv = vmw_priv(plane->dev);
 
 		/* Blank STDU when fb and crtc are NULL */
 		if (!stdu->defined)
-- 
2.53.0



