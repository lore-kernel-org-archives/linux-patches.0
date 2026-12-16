Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433096;
	b=ijKmwH5BcEMHOecstPSf3+D+3359NbjX9NW4EDfViJEqw2Dvmyw5RjXglJsju77wUbl6
	 L+zh+hhKdfe5T4C0OnxvygcDgIG9UJVnsYY3zvAtNYNfmWjPCH2c9QuxYoTPkFxWO6BMA
	 vQDXNsmpD7a8iuhduX0QHKoqAxhJIBR5kLPjXixxh4+bXyS8ZFCfuWUQdyfNDYaoK/OW5
	 kSOlnLcu0t2l2D8Zx7W/nddQyEWsUGR/4Wpz38eayZFRffitwCg683oeR0VWpJ+0vyTV/
	 351QTJ0YShxBmebSf+58sxFYS7eq+gEQ+tXPTJsUd7zWua3rCqRBhJb6PP0KOXF2Dyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XolPL+hTNRmAVRI7XvMCRJac8x9LDnK7gxiZUvbh8AQ=;
	b=NNMRDrQ95bhcK311YfegDfqrLSntM3gTBWf6U+z2SD3HV8/gdxcK1Ahda3U4AuWPaNn7
	 NLfto5zr27pWZTp3hhLtZllZ0SIl/LMSm5PG8VKigqgitDLhvNsT2qm6dm/wr9Ii/p5LQ
	 3A5a1Z1A2wqcI3iruO7vn/5G5R6PXMuTubHYY4bSRCOZktJD1kq9k/jXSaS1Da5fQWBgx
	 LXXIPIQCNNmM4wXrwBJ1zEqWI5sqDqYjHkHGsZS9R1I3k+M+P1cPlBxtf9uu/8iT7uuPK
	 dmHc+yGZu2ZukVXGtiK854NXZ0xwEDiTQWsHhaqkIk0wb2kgeBRO9afRscRHBMKzHyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUcvcdtr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB8E3606A31D;
	Wed, 16 Dec 2026 14:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RUcvcdtr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C3E11F01566;
	Wed, 16 Dec 2026 14:58:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433096;
	bh=XolPL+hTNRmAVRI7XvMCRJac8x9LDnK7gxiZUvbh8AQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RUcvcdtrHsjzZjM6xR9fx4ypRooQsWAFDtZ5Q3g2JVOCsJTtmldq/ghdMuCdJdgWM
	 gNdDv5CCNV46m7zgHxqPj1agJbwlbh8x7140XRIW2rTe45xNaWycQTsOBS8+EpPCVy
	 X/9yPDMb1cjEPuvoMM8rZNFauVrWCJ11bOziKf0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>,
	Hanson Wang <hanson.wang@ugreen.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0084/1124] drm/i915/display: Refresh global state after non-atomic sanitization
Date: Wed, 16 Dec 2026 15:37:05 +0100
Message-ID: <20261216145344.742615881@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Hanson Wang <hanson.wang@ugreen.com>

[ Upstream commit 6a0ae0f7cfe8a5b1e78e1a450e1451bc74ef422d ]

Hardware state readout accounts firmware planes in the global bandwidth
state before sanitization. skl_dbuf_sanitize() may subsequently disable
those planes through intel_plane_disable_noatomic(), which clears the
CRTC-local plane data but leaves the global bandwidth entries unchanged.
A later atomic check can see identical, already cleared old and new
CRTC-local inputs and skip the global update. The stale data rate and
plane count then remain part of the QGV bandwidth check.

The issue was reproduced on an N5105 system running mainline.
After DBUF sanitization had cleared pipe B's local plane state,
the global bandwidth state still accounted for 196000 kB/s and
one plane.

Add intel_display_update_hw_state() to group the existing bandwidth,
DBUF bandwidth and CDCLK state updates. Keep the initial update after
hardware readout, and repeat it after intel_wm_sanitize(), once the
non-atomic CRTC and plane sanitization is complete. Update DBUF bandwidth
before CDCLK, which derives a minimum clock requirement from that state.

Also refresh the global state after intel_initial_plane_config(): failure
to reconstruct a BIOS framebuffer can disable a primary plane after the
main sanitization sequence has finished.

Reuse the existing accounting helpers so logically enabled but inactive
CRTCs retain their memory bandwidth reservations.

Fixes: 15512021eb39 ("drm/i915: Workaround broken BIOS DBUF configuration on TGL/RKL")
Suggested-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Link: https://lore.kernel.org/intel-gfx/20261118033312.902366-1-hanson.wang@ugreen.com
Signed-off-by: Hanson Wang <hanson.wang@ugreen.com>
Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
Link: https://patch.msgid.link/20261126020213.3412946-1-hanson.wang@ugreen.com
(cherry picked from commit 1f3cc918a2983a1c7278184b7ad74f0e3e88c03b)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../drm/i915/display/intel_initial_plane.c    |  4 ++++
 .../drm/i915/display/intel_modeset_setup.c    | 24 ++++++++++++++++---
 .../drm/i915/display/intel_modeset_setup.h    |  1 +
 3 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_initial_plane.c b/drivers/gpu/drm/i915/display/intel_initial_plane.c
index 7427f41e4d7e1..022798baf7e01 100644
--- a/drivers/gpu/drm/i915/display/intel_initial_plane.c
+++ b/drivers/gpu/drm/i915/display/intel_initial_plane.c
@@ -15,6 +15,7 @@
 #include "intel_fb.h"
 #include "intel_frontbuffer.h"
 #include "intel_initial_plane.h"
+#include "intel_modeset_setup.h"
 #include "intel_parent.h"
 #include "intel_plane.h"
 
@@ -237,4 +238,7 @@ void intel_initial_plane_config(struct intel_display *display)
 
 		plane_config_fini(display, plane_config);
 	}
+
+	/* Failure to reconstruct the BIOS framebuffer may disable a plane. */
+	intel_display_update_hw_state(display);
 }
diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.c b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
index 6aed881737705..bb8f3acd35951 100644
--- a/drivers/gpu/drm/i915/display/intel_modeset_setup.c
+++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.c
@@ -14,6 +14,7 @@
 #include "i9xx_wm.h"
 #include "intel_atomic.h"
 #include "intel_bw.h"
+#include "intel_cdclk.h"
 #include "intel_cmtg.h"
 #include "intel_color.h"
 #include "intel_crtc.h"
@@ -37,6 +38,22 @@
 #include "intel_wm.h"
 #include "skl_watermark.h"
 
+/**
+ * intel_display_update_hw_state - synchronize global display accounting
+ * @display: display instance
+ *
+ * Update the global state from the current CRTC and plane state during
+ * hardware state setup, with atomic commits excluded. Call this again
+ * after non-atomic sanitization has changed the local state.
+ */
+void intel_display_update_hw_state(struct intel_display *display)
+{
+	intel_bw_update_hw_state(display);
+	/* CDCLK requirements depend on the DBUF bandwidth state. */
+	intel_dbuf_bw_update_hw_state(display);
+	intel_cdclk_update_hw_state(display);
+}
+
 static void intel_crtc_disable_noatomic_begin(struct intel_crtc *crtc,
 					      struct drm_modeset_acquire_ctx *ctx)
 {
@@ -877,9 +894,7 @@ static void intel_modeset_readout_hw_state(struct intel_display *display)
 	if (DISPLAY_VER(display) >= 9)
 		intel_wm_get_hw_state(display);
 
-	intel_bw_update_hw_state(display);
-	intel_dbuf_bw_update_hw_state(display);
-	intel_cdclk_update_hw_state(display);
+	intel_display_update_hw_state(display);
 
 	intel_pmdemand_init_pmdemand_params(display, pmdemand_state);
 }
@@ -995,6 +1010,9 @@ void intel_modeset_setup_hw_state(struct intel_display *display,
 		intel_wm_get_hw_state(display);
 	intel_wm_sanitize(display);
 
+	/* Sanitization may have disabled planes without an atomic commit. */
+	intel_display_update_hw_state(display);
+
 	for_each_intel_crtc(display, crtc) {
 		struct intel_crtc_state *crtc_state =
 			to_intel_crtc_state(crtc->base.state);
diff --git a/drivers/gpu/drm/i915/display/intel_modeset_setup.h b/drivers/gpu/drm/i915/display/intel_modeset_setup.h
index f5e6f3ae9572d..28a9165f7fca8 100644
--- a/drivers/gpu/drm/i915/display/intel_modeset_setup.h
+++ b/drivers/gpu/drm/i915/display/intel_modeset_setup.h
@@ -9,6 +9,7 @@
 struct drm_modeset_acquire_ctx;
 struct intel_display;
 
+void intel_display_update_hw_state(struct intel_display *display);
 void intel_modeset_setup_hw_state(struct intel_display *display,
 				  struct drm_modeset_acquire_ctx *ctx);
 
-- 
2.53.0



