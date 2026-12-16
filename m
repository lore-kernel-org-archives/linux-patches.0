Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433780;
	b=19DBa+Z1D26Mzz+Wy5x+9ZTssGraQdmgqqH8JfeluR3b2htyPFE+r2SMYSbzaudjO3tJ
	 pQoGg8WdXow+gzbmx54PXoRWqr/f60JAx5UKjBGPRrSvGQaLjMwNmU9xYIYGFWrNLsSVg
	 4Zt8EkfX3VlQSLBUE+IIohLWzEtZKWkWPQMa246loA80AULWgxdkqbpb/1F5pbCpByRjj
	 JSpMKPG/3vEhdvzZ3/YXwFduk53+4Ha3nF9fhvVOodTFGNGww/Re8eUTDUtjp+mObjjWA
	 xFMCRkwwdmYgRuDm2mlhm8l3ZCxXOBGL2H2GKnUCiTPNOgta2b5Po9ZFd8VnBNWZhaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2HFtsJ1igex1PaSUR+k0goVst9i3sNrZNIcI+dxoRzM=;
	b=zcGIAf+sVdkpEZ90OeslHp3TKfDpABzuDNEIEJwsqsZtST4IvvMx0fUU+nP5hm0yMFE3
	 w5qMdf2VLq0FTA83nc5UZwfc1/PJ6uOU1DXRC1VCTzWQ+LlGChvprcRATo5rM2F0u+B2+
	 YQIAc6wIyYhK6cqyVoeay+3MvQEq45IrM1rhMkAhuzZzHxDAcsMVpisntooaymdDGEsc4
	 ud1EorG9tYsHHCIZGAAsVI/qflOXrLYsk5mIt67MpECoXB0eV89ps1guR9Xh+rNb2J3Hd
	 /FY3pFTHH8FdeoK+KtkiKSYPUn4/rANsLdLqNfpKWYAyK2jSc04byUGrLbSmtBO/jIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JIMbNHGf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F8EC606A331;
	Wed, 16 Dec 2026 15:09:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JIMbNHGf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E8571F01562;
	Wed, 16 Dec 2026 15:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433779;
	bh=2HFtsJ1igex1PaSUR+k0goVst9i3sNrZNIcI+dxoRzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JIMbNHGfH0tzQaaVTCEx9PFPtt6SR9pFuKMQ73Y4utbvsfQbmsPA6rIxrcLsAbks6
	 EIDUqSLCnPehTye8iTp+u7Orx34arZuiR/6h5V8FBrRlOFoHP5PtlSj7KImc4G8deP
	 9Ta+psxIv47yGVpeK6tTEv0njwHootpUbfbSMYh0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0288/1124] drm/vmwgfx: Check whether CRTC is active when updating planes
Date: Wed, 16 Dec 2026 15:40:29 +0100
Message-ID: <20261216145349.656416450@linuxfoundation.org>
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
index 5ad7e942ceb85..9deeee9b92da3 100644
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



