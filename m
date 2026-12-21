Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869650;
	b=TNR+xsccYtUDJTKrI5zn7aLU9NQlBUhUlYozkRmZj0lgx+7LFbMZjTkgr7uBeCEKvFCW
	 LEtfSG6wBTQry5Iz95+LadyB5hpNW7LYvpfd60MvstMD1vW5hEQSmKRRcX/5ftW+3Uv9q
	 VAPPijwVhio3RzB7aU1XaeEDXsaQed7aJN6kT3jnirMgt1qUFAH9Rn7eGh9ec7uy9z8vS
	 Ijq8qRUxzQYm4PATS/MhpQ4WiyxC8XZrpUO28uYX1K21+1yFNJWpR3Yi9rFMt0r05Hxza
	 GYsujWF24dXHBKvpiof2cPih35EKjaNdRH7G27qbBQloXmq5RtMaqndCII05gl9sjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869650;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4sJj0v8uZiVdBPakcykUxvQ1iastXJI7rjnAzPyF35g=;
	b=drkWqxa/6GHT9e/Y0+tVkqngwTevf61g5VGvVNUxPVJvqaN06Uw+oZPBoDLfu6Ft5+OY
	 Ie/BJPXS+Q2iS1+jolTf5GzTFFSo7fdA8Hi33Nd97CPn6YfDviCcobY58+OmjZCnaWd8R
	 VIiqIYqreu+jvj2L3r6iRS3iIfQN5ug7aSxtjt8k3ZpDcIHyiconYpwzA192EWsQNiZYK
	 uXOMQZdZ5bHpCsmdiEXrxKX8rT/sK9feYzI3w4cGNFhEVhmHRFBi6kXt626ScHTjwY0UI
	 gAO3ZVjy0pv5NYeenrl6OaHNXsvIcBBqdb+YoUtQyLKVvwMCgvzohtQgOVv0fvl59ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o1jKoBN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 844EA606A31A;
	Mon, 21 Dec 2026 16:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o1jKoBN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E46F51F000D9;
	Mon, 21 Dec 2026 16:14:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869650;
	bh=4sJj0v8uZiVdBPakcykUxvQ1iastXJI7rjnAzPyF35g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o1jKoBN3Hb3OeE3aCrvSny64s/3TUZ1pVDW/Il+M+61lt7BdupTNjj/1qgRHt+N+F
	 p9hqhjLqyKM7zXH0Ui2yJo3eZzPw7+Z6wOyXi/TkkYmlCtJqandR+DcesjkjeB4hKb
	 58sNx6s0NKx+vpsxZbkyMBSNWj5FISR+mQhwkipg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Deucher <alexander.deucher@amd.com>,
	Christoph Berliner <caberliner@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 119/336] drm/amdgpu/gfx9: deactivate the KIQ before MODE2 on APUs
Date: Mon, 21 Dec 2026 16:51:00 +0100
Message-ID: <20261221155106.102083687@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Christoph Berliner <caberliner@gmail.com>

[ Upstream commit 6aa8bc0cd6f3d51df869ddb5201c062f6471f4c2 ]

MODE2 does not reset the CP HQD registers on gfx9 APUs. "drm/amdgpu/gfx9:
deactivate all compute HQDs before MODE2 on APUs" deactivates all compute
HQDs before MODE2 except the KIQ, on the assumption that
gfx_v9_0_kiq_init_register() reprograms it on resume. It does, but the
KIQ HQD is then still active, so kiq_init_register() takes its "disable
the queue if it's active" branch and issues CP_HQD_DEQUEUE_REQUEST right
after gfx_v9_0_cp_resume() has halted the MEC and put its pipes into
reset. Recovery itself succeeds, but the CP fetcher never becomes idle
again. Right after the KIQ setup CP_CPF_BUSY_STAT shows a pending HQD
message (HQD_MESSAGE_BUSY, HQD_ROQ_ALIGN_BUSY, HQD_ROQ_PQ_BUSY,
HQD_FETCHER_ARB_BUSY). From then on CP_CPF_STATUS keeps HQD_BUSY,
CP_CPF_BUSY_STAT keeps HQD_ROQ_PQ_BUSY/HQD_FETCHER_ARB_BUSY and GRBM
reports CP_BUSY, while CP_STAT and CP_CPC_BUSY_STAT are 0 and no HQD has
pending work. The RLC therefore never sees the GFX block idle: clock
gating and light sleep stay off (RLC_GPM_STAT), gpu_busy_percent reads 99
and the sclk stays at the top DPM level until the next reboot.

On a fresh boot the KIQ HQD starts inactive and the CPF stays idle after
the KIQ setup. Run the CAIL deinitialize sequence that is already used
when unbinding the driver (gfx_v9_0_kiq_fini_register()) before MODE2 on
APUs as well. The dequeue is then handled while the MEC is still running,
exactly like on unbind, and the KIQ is set up after the reset the same
way as on boot. Nothing uses the KIQ after this point of gfx hw_fini
during a reset: KCQ unmapping and the GMC TLB flushes are skipped while
the reset domain is locked, and KFD only uses the KIQ again in post-reset,
after it has been set up again.

Tested on Ryzen 5 5600G (Cezanne, gfx90c, GC 9.3.0), MEC firmware 0x1e3,
HWS enabled, amdgpu.noretry=1, with forced MODE2 resets on an idle GPU via
amdgpu_gpu_recover. Without this change the GPU stayed at 99 % / max sclk
after every reset (5 forced resets, each from a fresh boot; one run
instrumented: CPF idle at the start of gfx_v9_0_hw_init() and busy right
after gfx_v9_0_kiq_resume()). With it (3 forced resets, two of them in the
same boot without a reboot in between): the KIQ HQD is inactive at
hw_init, the CPF is idle after the KIQ setup, and after the resets the GPU
idles at 0 % / 400 MHz as after boot, with RLC_GPM_STAT back to its
pre-reset value. HIP/rocBLAS and Vulkan work afterwards. Not tested on
other gfx9 APUs, and not tested with a reset after a real hang.

Fixes: c3988a7ad479 ("drm/amdgpu/gfx9: Fix Ring and IB test fail after mode2")
Closes: https://gitlab.freedesktop.org/drm/amd/-/issues/6206
Assisted-by: Claude:Opus 5.5
Reviewed-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Christoph Berliner <caberliner@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 20f26c255b8269e346e9258954f721936f454a13)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
index 7d3bc8d52ac58..922f73db61a9c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v9_0.c
@@ -4084,7 +4084,8 @@ static bool gfx_v9_0_deactivate_hqd(struct amdgpu_device *adev,
  * active, because KFD cannot unmap/destroy them while the reset domain is
  * locked. After MODE2 the MEC then resumes with stale HQDs and the HWS no
  * longer answers (qcm fence timeout on the next KFD queue). Deactivate every
- * active HQD of all MECs except the KIQ, which is reprogrammed on resume.
+ * active HQD of all MECs except the KIQ, which gfx_v9_0_hw_fini() deactivates
+ * separately with the CAIL deinitialize sequence.
  */
 static void gfx_v9_0_deactivate_all_hqd(struct amdgpu_device *adev)
 {
@@ -4154,9 +4155,15 @@ static int gfx_v9_0_hw_fini(struct amdgpu_ip_block *ip_block)
 		gfx_v9_0_deactivate_all_hqd(adev);
 
 	/* Use deinitialize sequence from CAIL when unbinding device from driver,
-	 * otherwise KIQ is hanging when binding back
+	 * otherwise KIQ is hanging when binding back. MODE2 does not reset the
+	 * HQD registers on APUs either, so do the same before MODE2: otherwise
+	 * the KIQ HQD is still active after the reset, kiq_init_register()
+	 * dequeues it while the MEC is halted, and the CPF stays busy, so GFX
+	 * never goes idle again until reboot.
 	 */
-	if (!amdgpu_in_reset(adev) && !adev->in_suspend) {
+	if ((!amdgpu_in_reset(adev) && !adev->in_suspend) ||
+	    ((adev->flags & AMD_IS_APU) && amdgpu_in_reset(adev) &&
+	     amdgpu_asic_reset_method(adev) == AMD_RESET_METHOD_MODE2)) {
 		mutex_lock(&adev->srbm_mutex);
 		soc15_grbm_select(adev, adev->gfx.kiq[0].ring.me,
 				adev->gfx.kiq[0].ring.pipe,
-- 
2.53.0



