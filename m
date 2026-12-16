Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442921;
	b=PwuFUEHxpWoX0FA/SP9BfN2f9w29oQyrJJ/42rE8Q9wSjXngi+zaNOKY6lXVllfPSTZj
	 wzrdreGfW7H72GIpmoikN3eK5yVdsIpdBK4GA01td1FhDiXDfsV2plXOmqfHJZ5PS6BjG
	 9c3+5rgI5YdWMKOgCVkF8a3ztktS0zc8coKgXO8G+fAJ+wN3jpwDlGVkS7Q01eH/Sro2Y
	 YfqU9x7t4TRyfu44q++Oc2VuckfuVfJcRfYm2/Dtqz5Yh97CNAU7cVQYhocIHyLQwkZ18
	 HifWBKDvo/uKlxkmgt8/lT8N7YwdY3jtXPXBfrv3GOw7K8W8/K2RpzKQuHV45nkBWqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F5Mo5FigOvGGCSewOYqRhPbY0IZnzCC3XXEGUR9ioI0=;
	b=Ew0BpNf4BNnz0PGK+ph925LX+sakSL36H+UH7VcvAdChc/oTKTd+130XSlABPtZJVmos
	 081ustAt6LINYfmBp0VrcOGpoLGo8pX9s3e2BPidJ/iYbzFx8vStXJJAocNMfjZDsEaFr
	 EIqKO5qW9aY6RoJ7JY8obVh5ILpqde4aUI/sj/rJ3KtWPiW7xToxhqhZW4N+Ccu1OdZpm
	 tg6q8O5VuBSAvFs2gnH+acomf4OZ5Bx53LcZxrtUCK+0M+vWkolBS6O5XgminchFc4ILD
	 bXcd7Uq7+5tv/GeoyMrza/Jkn1zaFWfe2i6J6rx9n+rHYaky2W1G4oW7uXrWApBpqrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Q3GDTl/I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241B6606A320;
	Wed, 16 Dec 2026 17:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q3GDTl/I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E4031F01562;
	Wed, 16 Dec 2026 17:41:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442920;
	bh=F5Mo5FigOvGGCSewOYqRhPbY0IZnzCC3XXEGUR9ioI0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q3GDTl/InhMjUykZEpnJzkGqfFH4UMAsvXy1E0YlbRihgomLSjNWIR/ksdOu64R9T
	 RBG7qrTiQWK6s3867UbgSvNbSdMF/jNKPKgm3kTy8yhYccXdew6vwAhIUa0LMnJQgf
	 zbFSQoKL/aN6roMQ3+Yknyx2kZIcSVbGqahOXc4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Forbes <ian.forbes@broadcom.com>,
	Zack Rusin <zack.rusin@broadcom.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 209/631] drm/vmwgfx: Check whether CRTC is active when updating planes
Date: Wed, 16 Dec 2026 15:46:25 +0100
Message-ID: <20261216145259.685017969@linuxfoundation.org>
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
index 52ea0c50c852c..65d9dfff4ee60 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_stdu.c
@@ -40,6 +40,8 @@
 	container_of(x, struct vmw_screen_target_display_unit, base.encoder)
 #define vmw_connector_to_stdu(x) \
 	container_of(x, struct vmw_screen_target_display_unit, base.connector)
+#define vmw_primary_to_stdu(x) \
+	container_of(x, struct vmw_screen_target_display_unit, base.primary)
 
 /*
  * Some renderers such as llvmpipe will align the width and height of their
@@ -1433,7 +1435,8 @@ vmw_stdu_primary_plane_atomic_update(struct drm_plane *plane,
 	int ret;
 
 	/* If case of device error, maintain consistent atomic state */
-	if (crtc && new_state->fb) {
+	if (crtc && new_state->fb &&
+	    drm_atomic_get_new_crtc_state(state, crtc)->active) {
 		struct vmw_framebuffer *vfb =
 			vmw_framebuffer_to_vfb(new_state->fb);
 		stdu = vmw_crtc_to_stdu(crtc);
@@ -1457,9 +1460,8 @@ vmw_stdu_primary_plane_atomic_update(struct drm_plane *plane,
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



