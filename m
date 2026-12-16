Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440106;
	b=gi8p0o9pSBlSZ1sNa1iajzUG4WGXz+12CTddF+amfFGfZ2VLYCyJLknfKoij8nuOOkow
	 zY1vSx9uBc2bnBLyEqlFaBoX+qzgiqzovfSyWPOhsQrOsGYEm7OSyekLGIxpE9c/fSUv9
	 n7q6FUa714rCafQ1o2IweeLfcszuXNbGRST3PXYudfqogSN1uRJt5aw1199xvfqacexDU
	 PPR4FBgR2k9KWvcYR+ydDghGTL1zo+wQpkv5fRZ3H5ieNoNBp65cSGDAHjP9DWnNqV2C7
	 +L6hdhg7iHODYzqRjpvGu2cjEKmO9+NO6Gm58RONjRZT6x/qE1LAwpGpef1x1DGLKBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RufL14+p/ezWvI0WFSU13+evAKHo1xtWc/YTdRTkIdY=;
	b=VYKTIFSTCbAlvbQ0fhxfwluhc+6rHk2gQkXf1xRGUewvczMwSHaJzSSX3bhVWZVwUecN
	 tyUNo3fhSA8FTBWCz6ed5HG6nHjFftKHJkPVN9giczofw3fq/nWXEZs+Tatypp+q/reQK
	 sCDMDpTHQKBfnZfKDRskhFKfxRPn9K4YmI25DyMjROZf+RginJwcRbhM4pcnRHUBHqeDS
	 CxBgqc97R3/rjeXlLJimxurgWA8T2Jz6p9xmsw1GRZKC9HHdLKAgvIOWBWpbwgh3dpWyZ
	 Z4cChCXEvhkzcC9J7Fu6jR/zqmLuvXCbXwQqxO3yvj+cA2iiDZqpJs/bytzQkZJISnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AaekJMi7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FAC606A320;
	Wed, 16 Dec 2026 16:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AaekJMi7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41A271F00936;
	Wed, 16 Dec 2026 16:55:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440105;
	bh=RufL14+p/ezWvI0WFSU13+evAKHo1xtWc/YTdRTkIdY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AaekJMi744JJqjLJ07teOIVGfR0VoOZ9mjZ4RHcF8sdyo9RR4A9ZuHook1gCVhfTP
	 YiNgxEo0SrYNAe6gqi0YtNpgw88K+QDJ/zM5KhYihwsemDb6p6mWKwSSJmBTnqdtgp
	 Spj+CO8o4xkzmQFuQDH54aFOfH2yaSAIls8KPMzg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 935/986] drm/msm/adreno: Add MMU fault handler to adreno_gpu_func
Date: Wed, 16 Dec 2026 15:53:14 +0100
Message-ID: <20261216145351.394502161@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Akhil P Oommen <akhilpo@oss.qualcomm.com>

[ Upstream commit 0d9f5ee4583e770449c081460c2a3ff22532a1c2 ]

Move MMU fault handler for each generation to adreno function list. This
will help to use common code for mmu pagefault handler registration between
a6x/a7x and a8x layer.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/689007/
Message-ID: <20251118-kaana-gpu-support-v4-8-86eeb8e93fb6@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Stable-dep-of: 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   |    5 ++++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |    1 +
 2 files changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2658,7 +2658,7 @@ static struct msm_gpu *a6xx_gpu_init(str
 	adreno_gpu->uche_trap_base = 0x1fffffffff000ull;
 
 	msm_mmu_set_fault_handler(to_msm_vm(gpu->vm)->mmu, gpu,
-				  a6xx_fault_handler);
+				  adreno_gpu->funcs->mmu_fault_handler);
 
 	ret = a6xx_calc_ubwc_config(adreno_gpu);
 	if (ret) {
@@ -2703,6 +2703,7 @@ const struct adreno_gpu_funcs a6xx_gpu_f
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
 	.bus_halt = a6xx_bus_clear_pending_transactions,
+	.mmu_fault_handler = a6xx_fault_handler,
 };
 
 const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
@@ -2734,6 +2735,7 @@ const struct adreno_gpu_funcs a6xx_gmuwr
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_get_timestamp,
 	.bus_halt = a6xx_bus_clear_pending_transactions,
+	.mmu_fault_handler = a6xx_fault_handler,
 };
 
 const struct adreno_gpu_funcs a7xx_gpu_funcs = {
@@ -2767,4 +2769,5 @@ const struct adreno_gpu_funcs a7xx_gpu_f
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
 	.bus_halt = a6xx_bus_clear_pending_transactions,
+	.mmu_fault_handler = a6xx_fault_handler,
 };
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -78,6 +78,7 @@ struct adreno_gpu_funcs {
 	struct msm_gpu *(*init)(struct drm_device *dev);
 	int (*get_timestamp)(struct msm_gpu *gpu, uint64_t *value);
 	void (*bus_halt)(struct adreno_gpu *adreno_gpu, bool gx_off);
+	int (*mmu_fault_handler)(void *arg, unsigned long iova, int flags, void *data);
 };
 
 struct adreno_reglist {


