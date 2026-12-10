Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913732;
	b=rHrg1MTK1FuSvHbplP66Ig4mrFsLFnQLywS0zqfh1vLlUty9uwzGUM45Tfp9jxKd+Crb
	 1PpjCQf4xlq7qtBgNaJDMWI3JDL6Kg7dQivllDHtQ3bvDXUxRi0iSjDEx/D2TfCRFB5Ha
	 oCyHaV0iXmSwVCJpyR3OQZ4ZO7eud6XDgSWL3dzR4d5tWIHWiy3bShmuH9eFr69hwY2DX
	 ntwvIJymJbEc0qrSCPkuaaKNzv6cclNQAOtKFjNcCgZGvqFnrQK6+fYn0u8RCPuMp6RM2
	 yyjxycaDiiJ6EddK1lNYiQ0zWYVJdSrq2Xo4u9j6+ekDj3AJ/dI5DnePo83FEHgJ75A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913732;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9YBDy8abj2myzsO+KqHDUmOIsQ9DrkfIKZUBXd9AZDc=;
	b=tWYwLmjZxdaNEcg6xjZD41ok3Clf7PXqkM8zYlf5U9lNx6Sq2OuV4Zz+QTES5nYZsHay
	 3LCDmUkvsbZ4jd0zOvaIsMtsLxIzzTAjVX4c4ZyT+m0Vj6N1aGycFkRMfmNgfDrsa+TRP
	 meeTCv1rBVqlC8L0MIJAUgRc8WGr2+GzfFrLVZ7k1Smsb7a2Ddvx/cUk9kSbScHoKElI2
	 wjR9IRkj5TaQcEsrSxT1tgjrMb5zf2ckybndDHOM7Q71XsxpYIJ0D2IoXGMtPHl1Vvedf
	 Vx/ZFpt35L1/RhdaNsWMlDb+lsfoVBv2loyzaP/Jf/Qali7fwGsFiQBJPCnqo+TOJ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BnH7mhbO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA40A606A31A;
	Thu, 10 Dec 2026 14:42:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BnH7mhbO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0682B1F0092B;
	Thu, 10 Dec 2026 14:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913732;
	bh=9YBDy8abj2myzsO+KqHDUmOIsQ9DrkfIKZUBXd9AZDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnH7mhbOD412jZVGgRqIAts8G4VIVBmIzupX7cg7ZlmRWRJ0TekA57OwAOja+lV0x
	 thTbO2IPH3ZiZM3ulOoNC7QMh+LifyqDGce5gRF4Ow9TxyGhrV/hF6Ph0AwXSRCbdp
	 db0vGwyz25+45j+Hsr86bAKW9PA65mjBsroBIohc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ivan Lipski <ivan.lipski@amd.com>,
	Hugo Sales <hugo@hsal.es>,
	Wayne Lin <Wayne.Lin@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 009/592] drm/amd/display: Hold the VRR vblank reference only on active CRTCs
Date: Thu, 10 Dec 2026 14:31:20 +0100
Message-ID: <20261210134032.526811615@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 0302109de6baa..170bdedeb1f2d 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm.c
@@ -8984,8 +8984,16 @@ static void update_stream_irq_parameters(
 static void amdgpu_dm_handle_vrr_transition(struct dm_crtc_state *old_state,
 					    struct dm_crtc_state *new_state)
 {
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
 
 	if (!old_vrr_active && new_vrr_active) {
 		/* Transition VRR inactive -> active:
-- 
2.53.0



