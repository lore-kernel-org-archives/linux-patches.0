Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440103;
	b=0MJ3n+MOcv3Plhyj7nE+wCNii8MKo6JV/CjvrTAYy3dPcGmIVUu8QSOlxU0T0+PYghqv
	 uxpwQS2qBv4p+uT/6BZjcJhqBwdQv1sH8CPVlbg8KHqbGi55M2RW3YQr7/SvmqxsrmkvZ
	 6LXaNO2ZDFxGJ7jkMBxPm6E1STXuCc7RWgdsDTSdbqUgFFfpvQZZ+lHH+aC4pmdWZfJ+5
	 d4jfbGHJ2cYORzHXZkR9UF6CPcPyaOlj7sR6/fsmi0ULH0jYegJNSUDgDRWTTpsiWOQzP
	 hckfmjkBfj2C9kRpcAHbrt5b7yrUKl9vznRJksWOdFXsAvqAj1haXm8RtQzAY51bNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NJOY86qCHjIW/U3BitaZKV1BoVYynOIy/naIgWJLufg=;
	b=rCoNbmVLL+9WvFPCv7BH/l33XVC5DMokF/1DYvCj1nga3u4GdWSe9UzmUhRwvkWI9eRZ
	 P7KV3oLjz/1LXnxWqoV4tUw9+fcgYrN4Y9J2267nvVlBG8EiTbqJ+/KelGENhusyB6EFO
	 E570n7PsaneRsNOXLzqJPBc3Ae15YlwJYm6LZ429nwbNMqUdmxGhhHCEgaqHHZzd3jGLM
	 DJ9JoH8kTsTBp+VxspXAcZrNbfzXaNzeoGytEix0Lpn4m1iZTOORyk2OdqVBKDU5HN+8j
	 PoUCcylj6Ryzp1QFIlsjB+cr0hINBSofoXB9ysdlLYraMCHz3cDPIypKIMjcEDDY4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kA+ceOqv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25918606A31D;
	Wed, 16 Dec 2026 16:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kA+ceOqv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1FE21F00936;
	Wed, 16 Dec 2026 16:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440103;
	bh=NJOY86qCHjIW/U3BitaZKV1BoVYynOIy/naIgWJLufg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kA+ceOqvPcUVlh5xLp37TT7tdxwJzZBd1fYuM6138FODAmEGrXGSe9WnheO3Ui1Kd
	 ANwZcFB31ObbW82P51cjVUkfvl7tfWJVYX+L8JCgN+Lrm9aft5I8rtzW/kmeiUCctH
	 X/06/46y8ElgTXZbWpXI7GNu8ICd228+7q6XjA7Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 934/986] drm/msm/adreno: Move gbif_halt() to adreno_gpu_func
Date: Wed, 16 Dec 2026 15:53:13 +0100
Message-ID: <20261216145351.369893144@linuxfoundation.org>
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

[ Upstream commit d46b25b8c1e8dd82edd78032e51c913a08ed62c4 ]

Move the gbif halt fn to adreno_gpu_func so that we can call different
implementation from common code. This will come handy when we implement
A8x layer.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/689005/
Message-ID: <20251118-kaana-gpu-support-v4-7-86eeb8e93fb6@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Stable-dep-of: 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c   |    4 ++--
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c   |    7 +++++--
 drivers/gpu/drm/msm/adreno/adreno_gpu.h |    1 +
 3 files changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1056,7 +1056,7 @@ static void a6xx_gmu_force_off(struct a6
 	/* Halt the gmu cm3 core */
 	gmu_write(gmu, REG_A6XX_GMU_CM3_SYSRESET, 1);
 
-	a6xx_bus_clear_pending_transactions(adreno_gpu, true);
+	adreno_gpu->funcs->bus_halt(adreno_gpu, true);
 
 	/* Reset GPU core blocks */
 	a6xx_gpu_sw_reset(gpu, true);
@@ -1228,7 +1228,7 @@ static void a6xx_gmu_shutdown(struct a6x
 	if (ret)
 		goto force_off;
 
-	a6xx_bus_clear_pending_transactions(adreno_gpu, a6xx_gpu->hung);
+	adreno_gpu->funcs->bus_halt(adreno_gpu, a6xx_gpu->hung);
 
 	/* tell the GMU we want to slumber */
 	ret = a6xx_gmu_notify_slumber(gmu);
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1601,7 +1601,7 @@ static void a6xx_recover(struct msm_gpu
 
 	if (adreno_has_gmu_wrapper(adreno_gpu) || adreno_has_rgmu(adreno_gpu)) {
 		/* Drain the outstanding traffic on memory buses */
-		a6xx_bus_clear_pending_transactions(adreno_gpu, true);
+		adreno_gpu->funcs->bus_halt(adreno_gpu, true);
 
 		/* Reset the GPU to a clean state */
 		a6xx_gpu_sw_reset(gpu, true);
@@ -2330,7 +2330,7 @@ static int a6xx_pm_suspend(struct msm_gp
 	mutex_lock(&a6xx_gpu->gmu.lock);
 
 	/* Drain the outstanding traffic on memory buses */
-	a6xx_bus_clear_pending_transactions(adreno_gpu, true);
+	adreno_gpu->funcs->bus_halt(adreno_gpu, true);
 
 	if (adreno_is_a619_holi(adreno_gpu))
 		a6xx_sptprac_disable(gmu);
@@ -2702,6 +2702,7 @@ const struct adreno_gpu_funcs a6xx_gpu_f
 	},
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
+	.bus_halt = a6xx_bus_clear_pending_transactions,
 };
 
 const struct adreno_gpu_funcs a6xx_gmuwrapper_funcs = {
@@ -2732,6 +2733,7 @@ const struct adreno_gpu_funcs a6xx_gmuwr
 	},
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_get_timestamp,
+	.bus_halt = a6xx_bus_clear_pending_transactions,
 };
 
 const struct adreno_gpu_funcs a7xx_gpu_funcs = {
@@ -2764,4 +2766,5 @@ const struct adreno_gpu_funcs a7xx_gpu_f
 	},
 	.init = a6xx_gpu_init,
 	.get_timestamp = a6xx_gmu_get_timestamp,
+	.bus_halt = a6xx_bus_clear_pending_transactions,
 };
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -77,6 +77,7 @@ struct adreno_gpu_funcs {
 	struct msm_gpu_funcs base;
 	struct msm_gpu *(*init)(struct drm_device *dev);
 	int (*get_timestamp)(struct msm_gpu *gpu, uint64_t *value);
+	void (*bus_halt)(struct adreno_gpu *adreno_gpu, bool gx_off);
 };
 
 struct adreno_reglist {


