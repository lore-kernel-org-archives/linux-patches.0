Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440112;
	b=cL/l07+2GGsiCsVawQ/4TwWzGe2YZPVk7Mh9ayiU2TpMzKd9j/p90b6WV9i/AOe9NXBn
	 /OUffXs+P5snlc4ki1XUJ5ZEnO9XbAqSV9CcYZPdPBKJk7mZUMbxaG8YsEjvqKy5gicdG
	 wp/5Mw9v9SxtGjGpLqEusEONC4PFWnEmvME06DC2Bx8VnTBdKsKEouvAwXo49uUG1s495
	 K8YESUCrswG/S+0+2gcpthLJBYIf6CqFD17EmQXbMvmJ+nVZqc9n8IRhtDGDhREQ01i00
	 QbeM2cNxMvmC0dEfX9bphOqawVhzzHhRp9ZoQmiUjdBH/GGIU+F78DLmcan3AmXuFUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XqiN8HHX88ckMaj/FTYTQ7VZK2YpwgE98wYInKEKgQo=;
	b=n34H2xN1iW4dZZJSpoaUmTDJHqGSbuDbxLjipq6tMf6hM0Ue+bow0Or5wO74oKgKb9nW
	 SJA039+SZAvmY2N3JTN6cTS1VPIvhuKglVY8xJ2GpfwqGBso4HXpeg2ZvDidtp030HzA+
	 DeStrr2CubySpg3DpuBHaAEy/PHEcGIwoIcFe1lG13lYrnt/WrYhLMbr+KNhVTw+qdAZZ
	 ADqqKBcyN6P+yIV/iDHqZhNaYtNW0vBSEfdgmHjhd0bM8JywO/xMxrMZF7W/ynwZLuu3h
	 GUOhwSe2vMTd6/3NnnS2dnanjqmcxmeYLcF+H0kIlb4DSt/b+jJM8JkhyzNQ5H2vsaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fgYl0frg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A14606A31D;
	Wed, 16 Dec 2026 16:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fgYl0frg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BEA91F01565;
	Wed, 16 Dec 2026 16:55:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440111;
	bh=XqiN8HHX88ckMaj/FTYTQ7VZK2YpwgE98wYInKEKgQo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fgYl0frghm4ZELuPQqZoom18hEhFWhRl1ai7RkdJ0OKGBbPaMlyoZqWLDV6rC3+iz
	 nGNevxf6vJtYUMZ1dlOeFg11o7cGQpy0JCOGcD6eLFAZ5QftDhjlyb31ZO8Tve6G7F
	 YMScJsuxHo6odMoqmA1qBawNPpTGxqAWvIimfE2M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 937/986] drm/msm/a6xx: Correct OOB usage
Date: Wed, 16 Dec 2026 15:53:16 +0100
Message-ID: <20261216145351.443487197@linuxfoundation.org>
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

[ Upstream commit d34b6919798c1a8c93e1d7cca297d0e068146bd5 ]

During the GMU resume sequence, using another OOB other than OOB_GPU may
confuse the internal state of GMU firmware. To align more strictly with
the downstream sequence, move the sysprof related OOB setup after the
OOB_GPU is cleared.

Fixes: 62cd0fa6990b ("drm/msm/adreno: Disable IFPC when sysprof is active")
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/714659/
Message-ID: <20260327-a8xx-gpu-batch2-v2-4-2b53c38d2101@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

With the profiling request moved to the shared A6xx and A7xx hardware
init path, GMU resume can return success after setting the initial
frequency. Keep the existing shutdown sequence for firmware and HFI
startup failures.

The updated register definitions also need 64-bit shifts and return
values for fields extending past bit 31. Use the current CP_SCRATCH
accessor in recovery, as in the submit and fault paths.

Stable-dep-of: 0989920b0904 ("drm/msm/a6xx: Fix stale boot up BW vote")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c       |   24 +++++++++---------------
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c       |    8 +++++++-
 drivers/gpu/drm/msm/registers/gen_header.py |    6 ++++--
 3 files changed, 20 insertions(+), 18 deletions(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -1150,11 +1150,11 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6x
 
 	ret = a6xx_gmu_fw_start(gmu, status);
 	if (ret)
-		goto out;
+		goto disable_irq;
 
 	ret = a6xx_hfi_start(gmu, status);
 	if (ret)
-		goto out;
+		goto disable_irq;
 
 	/*
 	 * Turn on the GMU firmware fault interrupt after we know the boot
@@ -1167,19 +1167,13 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6x
 	/* Set the GPU to the current freq */
 	a6xx_gmu_set_initial_freq(gpu, gmu);
 
-	if (refcount_read(&gpu->sysprof_active) > 1) {
-		ret = a6xx_gmu_set_oob(gmu, GMU_OOB_PERFCOUNTER_SET);
-		if (!ret)
-			set_bit(GMU_STATUS_OOB_PERF_SET, &gmu->status);
-	}
-out:
-	/* On failure, shut down the GMU to leave it in a good state */
-	if (ret) {
-		disable_irq(gmu->gmu_irq);
-		a6xx_rpmh_stop(gmu);
-		pm_runtime_put(gmu->gxpd);
-		pm_runtime_put(gmu->dev);
-	}
+	return 0;
+
+disable_irq:
+	disable_irq(gmu->gmu_irq);
+	a6xx_rpmh_stop(gmu);
+	pm_runtime_put(gmu->gxpd);
+	pm_runtime_put(gmu->dev);
 
 	return ret;
 }
--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -1535,6 +1535,12 @@ out:
 		a6xx_gmu_clear_oob(&a6xx_gpu->gmu, GMU_OOB_BOOT_SLUMBER);
 	}
 
+	if (!ret && (refcount_read(&gpu->sysprof_active) > 1)) {
+		ret = a6xx_gmu_set_oob(gmu, GMU_OOB_PERFCOUNTER_SET);
+		if (!ret)
+			set_bit(GMU_STATUS_OOB_PERF_SET, &gmu->status);
+	}
+
 	return ret;
 }
 
@@ -1573,7 +1579,7 @@ static void a6xx_recover(struct msm_gpu
 
 		for (i = 0; i < 8; i++)
 			DRM_DEV_INFO(&gpu->pdev->dev, "CP_SCRATCH_REG%d: %u\n", i,
-				gpu_read(gpu, REG_A6XX_CP_SCRATCH_REG(i)));
+				gpu_read(gpu, REG_A6XX_CP_SCRATCH(i)));
 
 		if (hang_debug)
 			a6xx_dump(gpu);
--- a/drivers/gpu/drm/msm/registers/gen_header.py
+++ b/drivers/gpu/drm/msm/registers/gen_header.py
@@ -286,11 +286,13 @@ class Bitset(object):
 				tab_to("#define %s__MASK" % name, "0x%08x" % mask(f.low, f.high))
 				tab_to("#define %s__SHIFT" % name, "%d" % f.low)
 				type, val = f.ctype("val")
+				ret_type = "uint64_t" if f.high >= 32 else "uint32_t"
+				cast = "(uint64_t)" if f.high >= 32 else ""
 
-				print("static inline uint32_t %s(%s val)\n{" % (name, type))
+				print("static inline %s %s(%s val)\n{" % (ret_type, name, type))
 				if f.shr > 0:
 					print("\tassert(!(val & 0x%x));" % mask(0, f.shr - 1))
-				print("\treturn ((%s) << %s__SHIFT) & %s__MASK;\n}" % (val, name, name))
+				print("\treturn (%s(%s) << %s__SHIFT) & %s__MASK;\n}" % (cast, val, name, name))
 		print()
 
 class Array(object):


