Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911585;
	b=xAWNyBpNsXD4BQkN51XPWww8Jfl9Vqz0EH7ik194IlBZB0sQdq7x2Ra0dexVtS8T/p91
	 McfQlnuCWx1I0kAZyKL/gblKsev5buO/DOnD/1sLvqU0vZAjutdx9OwQErgz4y8AeFBJa
	 8I1jPTTDoow0Acl/vBC/hT4UMxpn3L2vBZQxiwoamBkGWiXexJr8KGSxxV78dWqB6p+5s
	 HpQLHwcVF/IK/XqJC6Ez8bSjvnrUwx4il8Lo5AMqjXUqFO4Lhfh9rhursod8jWZ8MrfBR
	 /i5yD+tjxi9ggwKjcg4QDjN5emul+pHZRspbkQ9hKMGSXZDiSaPwgz1y6jxhBu9vDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/DG5HXF3dze19DpPorG5EB9s9utY8OQJ9OVWNNib7iU=;
	b=nH1LC9A8/9ZG51kl4ohrQsyWBmbRTFyn7S+PkYU37sylqa3IzM+XXOvOKteWp05e62my
	 6FBn14G29NizVuVtjFHPx2YcbMWk39QOBafAgh0iLLOIjNZ3xY5pCxTzeEwAhC88AGJi7
	 bTNGVOt2n378oO+OzlCV+0x2Pp7ld3D7g2KvTO1jISiDZk4LQltzB9pHDTe1MZlmOptsD
	 7uHJlxlw/opo8ZQLuLkRY0vxSumeWvNl2RqweJj2MoahsXsGsPYBOwDlTxqxptOWRuKmZ
	 LYinWdp9BObIOZw3bVnaNwP6IhDGjbfqseKgB15SnNAlz6jjmobozZAZyERmdncDdJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mqvIbQv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF8F606A325;
	Thu, 10 Dec 2026 14:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2mqvIbQv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931461F0092B;
	Thu, 10 Dec 2026 14:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911585;
	bh=/DG5HXF3dze19DpPorG5EB9s9utY8OQJ9OVWNNib7iU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2mqvIbQv3tnXsObYlr7drMG5wIyyc1ypPdx4EXCsFVFVodnL4YYpoU1OhztuN4nEZ
	 54rpq6pofjTcNwMJhZ/Vn7rUodVkxcEoKNSVDVzPrqhyS8nvZDNnJQIMvuoreP0GKs
	 PMNQAR277MwBOvWkDP3dpvmapG9UodddvaOEQLBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Lipski <ivan.lipski@amd.com>,
	Hugo Sales <hugo@hsal.es>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 004/588] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Thu, 10 Dec 2026 14:31:16 +0100
Message-ID: <20261210134032.096015553@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 17e57cbc71eb6..cd149be7dedda 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -9608,8 +9608,16 @@ static void amdgpu_dm_handle_vrr_transition(struct dm_crtc_state *old_state,
 					    struct dm_crtc_state *new_state)
 {
 	struct amdgpu_device *adev = drm_to_adev(new_state->base.crtc->dev);
-	bool old_vrr_active = amdgpu_dm_crtc_vrr_active(old_state);
-	bool new_vrr_active = amdgpu_dm_crtc_vrr_active(new_state);
+	/*
+	 * A disabled CRTC keeps its freesync state, but drm_crtc_vblank_get()
+	 * fails there because vblank is off. Hold the reference only while
+	 * the CRTC is active as well, which also covers resume, where the
+	 * reset state lost track of the reference taken before suspend
+	 */
+	bool old_vrr_active = old_state->base.active &&
+			      amdgpu_dm_crtc_vrr_active(old_state);
+	bool new_vrr_active = new_state->base.active &&
+			      amdgpu_dm_crtc_vrr_active(new_state);
 
 	/* Only DCE gates vupdate on VRR, keep it enabled for DCN */
 	bool vrr_gates_vupdate = amdgpu_ip_version(adev, DCE_HWIP, 0) == 0;
-- 
2.53.0



