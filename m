Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916835;
	b=cja1dPoTUqDUpBZBGZTHIQLLt0Qvg2ybv4PWcdw1FGPvvYWIR6gH0cgYQegftk/KrZ2X
	 jSG00Llz87SsC9+UZW6GRsSl0HQYEFAlY7nynQa0Ty2Q3rxUkQpvSXPh425FAkuLLjdnC
	 0Gk9ytAK2uX1W06IHdPpqzU/IsAbB8b7UK+BfJmqqvkGDL1CKGZw6WCdBEHCULi/kK3L4
	 Ruc/U2UlZCqx/NIE1rXCAjKruCYP2OtwkH/QxoilWMmdO+xt3JvtgJxj6qjnzo6dXYKpq
	 wJ+Vx7iuhchRouS9zFEYfMnSrFK4ru7iy8hS5MsLoa+ltQMODTJNEI0sxNzSToI0RYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916835;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dudD48Xq5tseMEiizn3RSAsUmcZ7ClGXbAc+FwMVvUM=;
	b=ayacRSgatKZ3t2SCQhj3cTH3UzTMkCME1UWcEIC3gILAzp1PakAIUylfvHx/htvEHS/8
	 Nt18yhMQaw0jYidzCP1+kXeznEN7pVpx5s2iNj4YupRb4g7s+ay1/x7/9DgaNpGNYxlNN
	 gBnu/Q6/9CJqpAke0/3r7lzwW7wNjWZK6Z6zbRyny13vIU/zmCnTdgUkzh4hzaaNxojCB
	 ldmqrVoPGsVmywMxMMW42TaUUlmondBWhuoiOAiqkU9GNebybxX77cW6l8UotlWmtQcc0
	 gIZZz4d/kMd2J5uuAGlVr2xA5VQ1y7IbLQ5MNxYOBHQD6ln+7UVXEi5RD6A6zfzwGzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7ppI9Cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DCA2606A31A;
	Thu, 10 Dec 2026 15:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I7ppI9Cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91B721F00936;
	Thu, 10 Dec 2026 15:33:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916835;
	bh=dudD48Xq5tseMEiizn3RSAsUmcZ7ClGXbAc+FwMVvUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I7ppI9Cx3bX6tYoEc9rVTVqt8IQlOY6QAvfBx8OomgVht4AE9B/8zbyYCkF26aZTM
	 TASPdPlzXplC6mv2yfTG2rHa5YSmshG5+fgQAMnc35dHFSF6PiSEWpMCzhO0+sh6H7
	 e4FGpIiGAw7ksJcZXaA7MpeGExa4nN3lfwMwCEHE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Lipski <ivan.lipski@amd.com>,
	Hugo Sales <hugo@hsal.es>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 005/443] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Thu, 10 Dec 2026 14:33:28 +0100
Message-ID: <20261210134019.989659425@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Hugo Sales <hugo@hsal.es>

commit ad40065dc8bd5a5e16b13523d9fef6ac94cf2b66 upstream.

amdgpu_dm_handle_vrr_transition() takes a vblank reference when a CRTC
state turns VRR on and drops it when a later state turns it off. It only
looks at freesync_config.state, and disabling a CRTC keeps that state,
so a suspend or DPMS off with VRR active keeps the reference

On resume, drm_atomic_helper_resume() first calls drm_mode_config_reset(),
which swaps the CRTC state for a zeroed one. The restored state then goes
from VRR_STATE_UNSUPPORTED to active and takes a second reference, and
the first is never dropped. The vblank irq stays on for good, so the CRTC
never idles and PSR is never entered

A VRR change on a disabled CRTC can't take the reference at all, since
vblank is off there and drm_crtc_vblank_get() fails with a WARN

On a Cezanne laptop with VRR always on, each suspend added one to the
eDP CRTC's vblank refcount, and it stayed at 1 rather than 0 after VRR
was turned off again

Treat VRR as active for the reference only while the CRTC is active too.
Disabling the CRTC then drops it and enabling it takes it again, which
balances suspend, resume and DPMS, and the get only happens once
manage_dm_interrupts() has turned vblank on

Fixes: 66b0c973d7f7 ("drm/amd/display: Prevent vblank irq disable while VRR is active. (v3)")
Reviewed-by: Ivan Lipski <ivan.lipski@amd.com>
Signed-off-by: Hugo Sales <hugo@hsal.es>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 4232ec2333ab3ef16520b399b30d50f17ceb9c63)
Cc: stable@vger.kernel.org
[ Hugo: the function is in amdgpu_dm.c in this tree, and the KUnit tests
  are dropped since this tree has no amdgpu_dm tests ]
Signed-off-by: Hugo Sales <hugo@hsal.es>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
index 28c164bfb7a50..817cc28ced490 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -7831,8 +7831,16 @@ static void update_stream_irq_parameters(
 static void amdgpu_dm_handle_vrr_transition(struct dm_crtc_state *old_state,
 					    struct dm_crtc_state *new_state)
 {
-	bool old_vrr_active = amdgpu_dm_vrr_active(old_state);
-	bool new_vrr_active = amdgpu_dm_vrr_active(new_state);
+	/*
+	 * A disabled CRTC keeps its freesync state, but drm_crtc_vblank_get()
+	 * fails there because vblank is off. Hold the reference only while
+	 * the CRTC is active as well, which also covers resume, where the
+	 * reset state lost track of the reference taken before suspend
+	 */
+	bool old_vrr_active = old_state->base.active &&
+			      amdgpu_dm_vrr_active(old_state);
+	bool new_vrr_active = new_state->base.active &&
+			      amdgpu_dm_vrr_active(new_state);
 
 	if (!old_vrr_active && new_vrr_active) {
 		/* Transition VRR inactive -> active:
-- 
2.53.0



