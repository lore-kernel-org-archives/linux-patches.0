Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444689;
	b=SzczylrUlGs1lV2QjOYaWqwII/QCc9h8mq4YOgeCWKRIWnzsiK2zwkU2tC3WiXr4f8wC
	 Rrc86UkKReHu9WDKuBT9wTN23U/KvmmLD3HzGHzsI8K4UfTnhph3LJguxZtNcm6lo5ia2
	 aTildhqb4ezMY7g9fXNUaV988igYDxk489aeRRSC/w8s8DoUKAHDwqys221fa0DvCOhI9
	 csabrYoSVjy7L+iQWm5Qobzpkwpubn7Jmja2YtNGz6IW6+vhGYFblgxaMVSS06cn6iH7a
	 aLUXSC4pzJe+x93A146wuPLdiQyy/ScEWwBuO3gELyWXCGFkGuNLxhNtXxpDi+fV7dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xUIe/malmPPwoWH/V5tvUPurddraBQCfwj7tTSbjWFY=;
	b=FZZ/WnzIlUQKReH8HT0a01I+xePRxeqiol1Qn2OfifLoR9lY5SQdwEQ8Rykl4kpe0QNd
	 khrgKGinTzlUp0HmVcY41FFI/6puTkrP143PmrsgMSTq8O6cjSCoVOijCjggoZfrcIsnj
	 COL82AN8Wx7qp9Ra3klVjuOqxauge03vRZQEeKlvEb109nd1VtvJUMCJMxFFtnI0OHNzd
	 uYQR/kl58GB9uH5BV/ccEFuqk+kFdKeP7msK7jWW9MJLDw57hD/A3qv1+OaOa28GXwspn
	 vtVV8+dARimZ2KdUeRjweJF657itFP7kPzrN6xuLKexk8Zl0Lnts0LlqH5BXslKBWSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAupIIll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30DBC606A332;
	Wed, 16 Dec 2026 18:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAupIIll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DB331F00936;
	Wed, 16 Dec 2026 18:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444688;
	bh=xUIe/malmPPwoWH/V5tvUPurddraBQCfwj7tTSbjWFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAupIIllHv4dqN0HbBMepqd3pau+RCI2q4nlgfHbfH92ySQV6pGNiE+vpPzaeQUHQ
	 Shxb11lygESz2pk9PA5A1pVi6432aVfDvn/1qa+hJ2cs+azZaen7X31ZAhEdxhn81+
	 5FqJ1SJ7mIVKIWBFpYnA6RWPxg9DOpWn0vtk1b/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 195/540] drm/vmwgfx: Check whether CRTC is active when updating planes
Date: Wed, 16 Dec 2026 15:47:32 +0100
Message-ID: <20261216145251.523683141@linuxfoundation.org>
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
index 2f775679a5076..9a0fa8f53cd8d 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
@@ -39,6 +39,8 @@
 	container_of(x, struct vmw_screen_target_display_unit, base.encoder)
 #define vmw_connector_to_stdu(x) \
 	container_of(x, struct vmw_screen_target_display_unit, base.connector)
+#define vmw_primary_to_stdu(x) \
+	container_of(x, struct vmw_screen_target_display_unit, base.primary)
 
 /*
  * Some renderers such as llvmpipe will align the width and height of their
@@ -1666,7 +1668,8 @@ vmw_stdu_primary_plane_atomic_update(struct drm_plane *plane,
 	int ret;
 
 	/* If case of device error, maintain consistent atomic state */
-	if (crtc && new_state->fb) {
+	if (crtc && new_state->fb &&
+	    drm_atomic_get_new_crtc_state(state, crtc)->active) {
 		struct vmw_framebuffer *vfb =
 			vmw_framebuffer_to_vfb(new_state->fb);
 		stdu = vmw_crtc_to_stdu(crtc);
@@ -1690,9 +1693,8 @@ vmw_stdu_primary_plane_atomic_update(struct drm_plane *plane,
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



