Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435187;
	b=eI+7qCW9tyrK6ZFAtIFJcYUqgi8o9TnqAtD04Rfs1oId7GQuivul+edxpPyGYBWd2vVz
	 cvsdQIQZR24/yfnUABVmt+0BwvA6SMvMV58uUK3a3ZA0dTUOoIgKT1n3iMGH5lex9shyX
	 HGuh3cjFX16QzuTBZkaMU1YoQ/68p9KHZViKOHUdyDmwF9lQfLnGhKNReIdwfineo7t0L
	 UQnTGoSSLGRaZc8EQ5XTwyS5fDn9HHufzmtkeYvLKcZoTby4OLz1KQ8e+5K9dgR44c46V
	 VC2luNZGgiXs9NfDAAnN1h4KU51/5qeip2b2LPMgT704GdWTGQYuJ/mIJBrBU/AcoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435187;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tq2MtPmYdYA2ScEQmspjydni3ca1svRSUcoROpVfK5s=;
	b=ZOcF6v2+TwObRNAVZjDZKHVeEKwEl8myQIjiEoPaQw6M9dPw0MNrcRxnBtMTEd8zwSOa
	 55Uo2rod2Hvrve7wBzNrxbzFQLj0ibZZKe5qR3t0J/rXHGTloEO9ERZh9YXKezCJoFSSm
	 gjN90ZrgXuRak6+n/UKErlX4b/dORHBdnEwOjwdFirBy2ER0vbs06XX8jVFqnB2KIDPzz
	 XdfwrBvNkn2tAghCTLEzB5yuHW2dH+v9Pa+p1cKOi5o/1bKxw8FvfKq/u1hr9yrRWeeD9
	 P6kuYNnGjbYuQYV2m+lobYo1wv7N/s9l2AJImhWDNcUnVXxqFKpAz9A9liJbiXchAmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lwLjL+Bg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30868606A331;
	Wed, 16 Dec 2026 15:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lwLjL+Bg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B6B1F01562;
	Wed, 16 Dec 2026 15:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435187;
	bh=Tq2MtPmYdYA2ScEQmspjydni3ca1svRSUcoROpVfK5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lwLjL+BgCEnFGvBXxBGn/ikwZUlmLUFShCaVKi/g/NY7Oy4wRgR3CE3k4OpevnAlD
	 ugsengFb8XHfBEZXLVh2QAnwzMwukxu3BbNAqjh24NbF10nelL55KGeshYxZ5IDNy+
	 gYCvz4Q9l35O/uuO+3oxc4I9hKTCfRwItvBhRWlU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Christoph Berliner <caberliner@gmail.com>
Subject: [PATCH 7.3 0609/1124] drm/amdgpu/gfx9: deactivate all compute HQDs before MODE2 on APUs
Date: Wed, 16 Dec 2026 15:45:50 +0100
Message-ID: <20261216145357.867126276@linuxfoundation.org>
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

From: Christoph Berliner <caberliner@gmail.com>

commit 851fb23c38be595f9255a4245a0c3c38869f0d36 upstream.

MODE2 does not reset the CP HQD registers on gfx9 APUs. Commit
c3988a7ad479 ("drm/amdgpu/gfx9: Fix Ring and IB test fail after mode2")
deactivates the HQDs of the kernel compute queues before MODE2, but the
HQDs owned by KFD stay active as well:

- the HIQ is never destroyed during a GPU reset, because
  kq_uninitialize() skips destroy_mqd() when it cannot take the reset
  domain semaphore, which amdgpu_device_gpu_recover() holds for write
  before calling amdgpu_amdkfd_pre_reset(), and kgd_gfx_v9_hqd_destroy()
  bails out with -EIO while amdgpu_in_reset() anyway;
- user queues mapped by the HWS stay active when the preceding unmap
  failed (which is the usual reason for the reset).

After MODE2 the MEC is unhalted with the stale HIQ. The reset reports
success and graphics/KCQs work again, but the HWS no longer answers:
the next KFD queue creation runs into

  amdgpu: qcm fence wait loop timeout expired
  amdgpu: The cp might be in an unrecoverable state due to an unsuccessful queues preemption
  amdgpu: process pid ... DQM create queue type 0 failed. ret -62

which triggers another reset, and KFD stays unusable until reboot.

Deactivate every active HQD of all MECs before MODE2 instead of only
the KCQs, except the KIQ, which gfx_v9_0_kiq_init_register()
reprograms on resume. The KIQ is also identified by its MQD address,
because at least on Renoir the HQD registers of MEC2 pipes 2/3 read back as
those of pipes 0/1 and the KIQ would otherwise get a dequeue request
through the alias. amdgpu_gfx_kiq_acquire() already avoids MEC2 pipes
2/3 for the KIQ, so this is likely not Renoir specific.

While at it, fix the timeout check of the dequeue loop: it polled for
adev->usec_timeout iterations but compared the counter against
AMDGPU_MAX_USEC_TIMEOUT. Both are equal by default, but with
amdgpu_emu_mode usec_timeout is 10x larger and the manual
CP_HQD_ACTIVE=0 fallback was never reached.

Tested on Ryzen 5 5600G (Cezanne, gfx90c, GC 9.3.0), MEC firmware
0x1e3, HWS enabled, amdgpu.noretry=1. An instrumented build used the
old path for the first MODE2 and the new one afterwards (same boot):
with the old path the HIQ was still ACTIVE with its old MQD/PQ after
the reset and the next HIP program hung the GPU; with the new path
only the KIQ was active at resume and HIP/rocBLAS tests passed. Loaded
at boot, a requested reset deactivated 9 HQDs (8 KCQs + HIQ), skipped
the KIQ seen through the pipe alias, and HIP/rocBLAS tests passed
before and after the reset. Not tested on other gfx9 APUs.

Fixes: c3988a7ad479 ("drm/amdgpu/gfx9: Fix Ring and IB test fail after mode2")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6177
Assisted-by: Claude Code
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit af33373b09502de5f736ff91d6fde24a974d9f89)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c |   98 +++++++++++++++++++++++-----------
 1 file changed, 69 insertions(+), 29 deletions(-)

--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
@@ -4077,39 +4077,79 @@ err_priv_inst:
 	return r;
 }
 
-static void gfx_v9_0_deactivate_kcq_hqd(struct amdgpu_device *adev)
+/* caller must hold srbm_mutex and have selected me/pipe/queue */
+static bool gfx_v9_0_deactivate_hqd(struct amdgpu_device *adev,
+				    u32 me, u32 pipe, u32 queue)
 {
+	int j;
+
+	/* disable the queue if it's active */
+	if (!(RREG32_SOC15(GC, 0, mmCP_HQD_ACTIVE) & CP_HQD_ACTIVE__ACTIVE_MASK))
+		return false;
+
+	WREG32_SOC15(GC, 0, mmCP_HQD_DEQUEUE_REQUEST, 1);
+	for (j = 0; j < adev->usec_timeout; j++) {
+		if (!(RREG32_SOC15(GC, 0, mmCP_HQD_ACTIVE) &
+		      CP_HQD_ACTIVE__ACTIVE_MASK))
+			break;
+		udelay(1);
+	}
+	if (j == adev->usec_timeout) {
+		dev_dbg(adev->dev, "comp_%u_%u_%u dequeue request failed.\n",
+			me, pipe, queue);
+		/* Manual disable if dequeue request times out */
+		WREG32_SOC15(GC, 0, mmCP_HQD_ACTIVE, 0);
+	}
+	WREG32_SOC15(GC, 0, mmCP_HQD_DEQUEUE_REQUEST, 0);
+
+	return true;
+}
+
+/*
+ * MODE2 does not reset the CP HQD registers on gfx9 APUs. Besides the KCQs,
+ * the HQDs owned by KFD (HIQ and the user queues mapped by the HWS) also stay
+ * active, because KFD cannot unmap/destroy them while the reset domain is
+ * locked. After MODE2 the MEC then resumes with stale HQDs and the HWS no
+ * longer answers (qcm fence timeout on the next KFD queue). Deactivate every
+ * active HQD of all MECs except the KIQ, which is reprogrammed on resume.
+ */
+static void gfx_v9_0_deactivate_all_hqd(struct amdgpu_device *adev)
+{
+	struct amdgpu_ring *kiq_ring = &adev->gfx.kiq[0].ring;
+	u64 kiq_mqd_addr = kiq_ring->mqd_gpu_addr & ~0x3ULL;
+	u32 me, pipe, queue, n = 0;
+	u64 mqd_addr;
+
 	amdgpu_gfx_rlc_enter_safe_mode(adev, 0);
-	for (int i = 0; i < adev->gfx.num_compute_rings; i++) {
-		u32 tmp;
-		struct amdgpu_ring *ring = &adev->gfx.compute_ring[i];
-
-		mutex_lock(&adev->srbm_mutex);
-		soc15_grbm_select(adev, ring->me, ring->pipe, ring->queue, 0, 0);
-		tmp = RREG32_SOC15(GC, 0, mmCP_HQD_ACTIVE);
-		/* disable the queue if it's active */
-		if (tmp & CP_HQD_ACTIVE__ACTIVE_MASK) {
-			int j;
-
-			WREG32_SOC15(GC, 0, mmCP_HQD_DEQUEUE_REQUEST, 1);
-			for (j = 0; j < adev->usec_timeout; j++) {
-				tmp = RREG32_SOC15(GC, 0, mmCP_HQD_ACTIVE);
-				if (!(tmp & CP_HQD_ACTIVE__ACTIVE_MASK))
-					break;
-				udelay(1);
+	mutex_lock(&adev->srbm_mutex);
+	for (me = 1; me <= adev->gfx.mec.num_mec; me++) {
+		for (pipe = 0; pipe < adev->gfx.mec.num_pipe_per_mec; pipe++) {
+			for (queue = 0; queue < adev->gfx.mec.num_queue_per_pipe;
+			     queue++) {
+				if (me == kiq_ring->me && pipe == kiq_ring->pipe &&
+				    queue == kiq_ring->queue)
+					continue;
+				soc15_grbm_select(adev, me, pipe, queue, 0, 0);
+				/*
+				 * At least on Renoir the HQD registers of MEC2
+				 * pipes 2/3 read back as those of pipes 0/1, so
+				 * the KIQ shows up a second time. Skip it by its
+				 * MQD address instead of sending it a dequeue.
+				 */
+				mqd_addr = ((u64)RREG32_SOC15(GC, 0, mmCP_MQD_BASE_ADDR_HI) << 32) |
+					   RREG32_SOC15(GC, 0, mmCP_MQD_BASE_ADDR);
+				if (mqd_addr == kiq_mqd_addr)
+					continue;
+				if (gfx_v9_0_deactivate_hqd(adev, me, pipe, queue))
+					n++;
 			}
-			if (j == AMDGPU_MAX_USEC_TIMEOUT) {
-				DRM_DEBUG("comp_%u_%u_%u dequeue request failed.\n",
-							ring->me, ring->pipe, ring->queue);
-				/* Manual disable if dequeue request times out */
-				WREG32_SOC15(GC, 0, mmCP_HQD_ACTIVE, 0);
-			}
-			WREG32_SOC15(GC, 0, mmCP_HQD_DEQUEUE_REQUEST, 0);
 		}
-		soc15_grbm_select(adev, 0, 0, 0, 0, 0);
-		mutex_unlock(&adev->srbm_mutex);
 	}
+	soc15_grbm_select(adev, 0, 0, 0, 0, 0);
+	mutex_unlock(&adev->srbm_mutex);
 	amdgpu_gfx_rlc_exit_safe_mode(adev, 0);
+
+	dev_dbg(adev->dev, "deactivated %u active compute HQDs before MODE2\n", n);
 }
 
 static int gfx_v9_0_hw_fini(struct amdgpu_ip_block *ip_block)
@@ -4137,8 +4177,8 @@ static int gfx_v9_0_hw_fini(struct amdgp
 	}
 
 	if ((adev->flags & AMD_IS_APU) && amdgpu_in_reset(adev) &&
-		amdgpu_asic_reset_method(adev) == AMD_RESET_METHOD_MODE2)
-		gfx_v9_0_deactivate_kcq_hqd(adev);
+	    amdgpu_asic_reset_method(adev) == AMD_RESET_METHOD_MODE2)
+		gfx_v9_0_deactivate_all_hqd(adev);
 
 	/* Use deinitialize sequence from CAIL when unbinding device from driver,
 	 * otherwise KIQ is hanging when binding back


