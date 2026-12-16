Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438349;
	b=lpHji6BDcvN7kypaNL74pUJUoAYvrsVL7668hJQkAK4GxCijFEA10USmYHWf+dpTL+Wt
	 +Yb8a5LZTfTWSyOUBeQuBYY8guK/vc/5QRT3xVRW7HFEUUInncjjxwnrhNQmV3bdaEhHF
	 4/D3MzmWA44RbsbfS6BHnKDiur25v2lwasCapevARw5eCQYCiP51C2SJT84vQEcqJJVgS
	 PoHl14YAquXE5fWINH8wNVCkHRo0GU3aqKVMqQMGwSMt2B9JH5zOa+jfgUiwftxJNcilE
	 g7t2yyDzJpvEG/10I9ZPp2a9ZVzbslK9dNb3HsBWbpiVaDrbma6gCLQUDhkGJd+vHpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rUwBBlBdLHBYi88nPE/L/wuQU6kMDwS+J0RRkTCgT7s=;
	b=gltk8jaTCVH3jxBLXwQDv52NwrW3SjbdaZUIhmZ7YLR7P7yWNx7Pww9ed4vOR5+jb6CM
	 /petI74Mr098/wuC/AS3WZsFs7DHXBnkNcif0W2MMCaeLHs6rTx5jemlN4PY/jLaN6AhZ
	 610EOVP21IGPNENdTS/+xoNVGO5labMTW7mJNI0LGDXJM/MPE4+r8J3rRyazu4gkLaLra
	 wJuXz97KLwLtYS3mY9DHLIWxVQuMupU1pXsh4XeHLeaWMHNnvcN+MjXb3AHYl+cAQZy4Z
	 dy6DV3kGI/kOgwPUuDQOgmOSxRClNS8sYmQ9l5SVI/mpeVR/PsPw8AIHANNVW7oF4CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="NF9Pq/0h";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1CB8606A322;
	Wed, 16 Dec 2026 16:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NF9Pq/0h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 12FCF1F00936;
	Wed, 16 Dec 2026 16:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438349;
	bh=rUwBBlBdLHBYi88nPE/L/wuQU6kMDwS+J0RRkTCgT7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NF9Pq/0hBgrmDvFsfIvvcQVlzW5MxXzAM4baqZiX/N1OhDLN1L00YAhXsRDH6U8tF
	 3SslzKKNQ4vOQe7PG6m8L724omqmP/+U+8RStF0QlM1hcaK/3cx5QGxDepnA2ZHuGy
	 SKaqDPdEgObtI8NGqZIMwP+1ToVKI/eUN9O3B6I8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 273/986] drm/vmwgfx: Check whether CRTC is active when updating planes
Date: Wed, 16 Dec 2026 15:42:12 +0100
Message-ID: <20261216145335.905438253@linuxfoundation.org>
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
index 8dd73d405026c..0a66dd55f3df6 100644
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



