Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382990;
	b=oMfKHccwT1HX5/xq/PIz1xbRAcZ1LL48C055mWvB6aSzQ/OQAtgWimVQvZrueIdN3V9Y
	 +ZsgHahPQi06hVnwyYFYlyNJ+l1vwZonk83MApBFXBJafRhNIDvK3fERjvckrYi7hdnBv
	 xHbsuOmxzsD7+XjhAs0RyjUM0o/pOA03S+riie2uIF9hCvDoRAHFv50FQsEDOXsdVM3+i
	 a1XNtGUqELJHm9Rq4LOig3it6fYIJcBXgXcKJpuetxBEfxJVxB7cv6PY2zmLuHtZw1m0t
	 uGVG194JcmPSyl7UH1QcK1ijfybKKQEtuLJUgZ3xusLSzN5/bmMtrnVM9kEjRKt0KAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yJLZk6Z2h6/Y44hhLDI6A+Pwb7rkMPNdC9yzJSa6FGE=;
	b=t84qTG/Fc/rOJio1J+zStPZwokx3vMF3IGAEBdk8TAyK+NjoMQgt0p/WITqDx8efuKpr
	 cRk/1SVeV6V9B5takOoBvCRnPHoS6e3nbAo7M7Q8myPKuTpJwPVNSf+3QM/07wrJpswLj
	 OjBej+E7DBYKBWJBtwFnmENso1SjrLuWDT8ip2wt8cN1IklXt4Zt7sbqqaZJovpx1D88B
	 UD6RmKNDV0kZyoHAMXeFOn6Qllrl8Tw7ADs5xx7BKI0TzbcvnW/4zCYE5TeCqXugNQ+NA
	 /5UQq3LRl5/nLzusrvZgl0+vUeT4Gd5xgxBLAMwEJDkPLSFgHqf6EpaAWS8HEiC6cUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qspgnRzJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 778A5606A32C;
	Fri,  4 Dec 2026 11:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qspgnRzJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E15BE1F000C2;
	Fri,  4 Dec 2026 11:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382990;
	bh=yJLZk6Z2h6/Y44hhLDI6A+Pwb7rkMPNdC9yzJSa6FGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qspgnRzJqC0tq7cfAONyyqWaRMMe1z/WIecl6AHLyV03T1mJ2JZxlG2f7XY4qaM7c
	 XQTxi6p3dEacGb9Yb/gb1nLO3iks92V6MdxfHgWeDWaMqmmd2yNmBXcPTocLNhLThl
	 2lvOVkSB7s3Hg32SM3rhcdcdpMBTBIAxLMLKJ02E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Harry Wentland <harry.wentland@amd.com>,
	Davey Hughes <davidralphhughes@gmail.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 681/703] drm/amd/display: Keep FreeSync flip timing across plane resets
Date: Fri,  4 Dec 2026 19:09:40 +0900
Message-ID: <20261204100645.936480967@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Davey Hughes <davidralphhughes@gmail.com>

[ Upstream commit fff46a322847a54cf11d5af3d7fc7fa07bc71b29 ]

dm_update_plane_state() replaces the DC plane with a newly allocated one
whenever the plane is reset. The new plane's flip timing is zero, and
mod_freesync_handle_preflip() runs before DC stores the new plane's
first flip timestamp, so FreeSync takes the 32-bit microsecond timestamp
itself as the last render time: the monotonic clock modulo about 71.6
minutes.

On a panel with below-the-range compensation (BTR), that engages BTR and
pins the frame time at the BTR mid-point (13.447 ms on a 48-165 Hz
panel). A panel without BTR (max refresh below twice the min) goes
through the fixed refresh path instead and locks to its max refresh
after six frames.

It takes a reset on every flip to keep the panel there, and color
management changes reset the plane. DRM sets color_mgmt_changed whenever
a color property is given a different blob, even one with the same
contents, and KWin 6.8.1 with HDR enabled and its color accuracy setting
at "Prefer efficiency" sets a new GAMMA_LUT blob on every commit
(current KWin master no longer does). Plane resets for CRTC color
changes, added by
commit 7316c4ad2996 ("drm/amd/display: Reset planes for color management
changes"), and later for plane color properties and colorops, made this
reachable on every flip.

Copy the flip timing from the old DC plane into the new one when the
plane stays on the same CRTC. Do it in amdgpu_dm_commit_planes() before
the preflip, after drm_atomic_helper_wait_for_dependencies() has waited
for the previous commit, so the copy holds that commit's flip and does
not race with DC writing it. This covers both the BTR and the fixed
refresh path. A plane that is newly enabled or moved to another CRTC
still starts without history.

Fixes: 180db303ff46 ("drm/amd/display: Add below the range support for FreeSync")
Reviewed-by: Harry Wentland <harry.wentland@amd.com>
Signed-off-by: Davey Hughes <davidralphhughes@gmail.com>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4acf82d2a2dcca2d7df8649ecafb3da6c1245003)
Cc: stable@vger.kernel.org
[ sashal: Kept this tree's struct drm_atomic_state signature instead of struct drm_atomic_commit, and adjusted the helper's neighbouring context lines to match the older function declarations and color-management check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |   22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -9837,6 +9837,25 @@ static void dm_arm_vblank_event_pre_prog
 		drm_crtc_vblank_get(&acrtc->base);
 }
 
+/*
+ * FreeSync times each frame from the plane's previous flip, and a plane
+ * reset gives the new DC plane zeroed flip timing, so copy it over. Do
+ * this at commit time, not in atomic check: by then the previous commit
+ * has finished writing it.
+ */
+static void
+dm_plane_inherit_flip_time(struct dc_plane_state *dc_plane_state,
+			   struct drm_plane_state *old_plane_state,
+			   struct drm_plane_state *new_plane_state)
+{
+	struct dc_plane_state *old_dc_plane_state =
+		to_dm_plane_state(old_plane_state)->dc_state;
+
+	if (old_dc_plane_state && old_dc_plane_state != dc_plane_state &&
+	    old_plane_state->crtc == new_plane_state->crtc)
+		dc_plane_state->time = old_dc_plane_state->time;
+}
+
 static void amdgpu_dm_commit_planes(struct drm_atomic_state *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -9936,6 +9955,9 @@ static void amdgpu_dm_commit_planes(stru
 		if (!dc_plane)
 			continue;
 
+		dm_plane_inherit_flip_time(dc_plane, old_plane_state,
+					   new_plane_state);
+
 		bundle->surface_updates[planes_count].surface = dc_plane;
 		if (new_pcrtc_state->color_mgmt_changed) {
 			bundle->surface_updates[planes_count].gamma = &dc_plane->gamma_correction;


