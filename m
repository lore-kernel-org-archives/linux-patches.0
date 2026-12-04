Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380678;
	b=BTQodeAb8or+kBISF7QdE81/MVS7LjfwXNZHa85DgPZ65nvMycKZlcewIytqS/E/0A4h
	 E9kpI/oEjNbS+69DlnrVyzas9JgmAN1hxp1p40Y6gj6Sm3jdQUYpSgv6TUWMYXIX/eUVG
	 LQ9NwnF6zUpqJrE2NDxYjVKYoEs8Guh1xdn1ePStq+orhpDEmo+IWRo1r4DF0oT8hNL3/
	 ShjKwK8aujlM076d/nVjNBGu+G2PWTaW4kUzAAmwRn9hZVhvL1TkvA7/hLYjI6ZFNAQDr
	 FRvNO0GXruWxclTOd6pE4BAwi6eSEWq96F+GcRnINSkDi8Z96eVQKu7AfVFxFKkh2Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F1msILFgLRkLdW5a7uut+B/cwIM/Tc0QdxtVi0vi+Uo=;
	b=j3xoMg2pXtzvLNsWOmXPV/pjVSeJoswgeEc4i9k/h3Kv+6kFG/MvS2d+MDI9ckCPMinG
	 dM4bedJnqSkiattItWbIJIRW3xhU6BdyiPpc5L8DEFKWMC6AhHKLict5HxEvPAMQM5bxh
	 bIBoNZs3SAWo2WrF+2xCYgla8lA2OAtYJ094lecSfce32U3Z2QUzEiRUXY+sb7jldYkqG
	 RSnKIVLvzuvDIHq+jsSaMxx/TWUfW/NY33N490c1mwGybqklPBcABvtiDV5vZZv1XeZAO
	 +i/uzBwwuSxEFdUa2IDvtiOsh0O7HFbNLOPD7l/ZFmmz67YR3VrQ3LKjRLDamJUAoUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zXoq1zZA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D40A5606A322;
	Fri,  4 Dec 2026 10:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zXoq1zZA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF9B41F000C2;
	Fri,  4 Dec 2026 10:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380678;
	bh=F1msILFgLRkLdW5a7uut+B/cwIM/Tc0QdxtVi0vi+Uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zXoq1zZADOge9iKFOy5aba44LR0KE/ELM/kKB3pWid5bMWod6uNSGA8UFONbkLoTw
	 1jj/SEi1ute3XTiqb6kmFhTuKo90Z+fPjCKfaognfRd52Cw5GzNDMfKtYHAUCneUVN
	 1DLFdgOvim6niXgbysEPvBunrumivSRne9YGLU6w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Harry Wentland <harry.wentland@amd.com>,
	Davey Hughes <davidralphhughes@gmail.com>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 377/742] drm/amd/display: Keep FreeSync flip timing across plane resets
Date: Fri,  4 Dec 2026 19:04:01 +0900
Message-ID: <20261204100645.100357528@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Davey Hughes <davidralphhughes@gmail.com>

commit fff46a322847a54cf11d5af3d7fc7fa07bc71b29 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c |   22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -3797,6 +3797,25 @@ static void dm_arm_vblank_event_pre_prog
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
 static void amdgpu_dm_commit_planes(struct drm_atomic_commit *state,
 				    struct drm_device *dev,
 				    struct amdgpu_display_manager *dm,
@@ -3896,6 +3915,9 @@ static void amdgpu_dm_commit_planes(stru
 		if (!dc_plane)
 			continue;
 
+		dm_plane_inherit_flip_time(dc_plane, old_plane_state,
+					   new_plane_state);
+
 		bundle->surface_updates[planes_count].surface = dc_plane;
 		if (new_pcrtc_state->color_mgmt_changed || new_plane_state->color_mgmt_changed) {
 			bundle->surface_updates[planes_count].gamma = &dc_plane->gamma_correction;


