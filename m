Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435382;
	b=RRaNBPZb5m6aHCPqJXJtVitsd9FmcwQl82r5FV/uHP/QbSVXxfXKeiYyMdUi2Tam5POX
	 2Dp5q7A3PGimDtWCUoShOltdyU5Puyaj+klI2aUtCpkW9Hr5pFENwXjulgMyk7tqYT/lB
	 eaObyA4blZ7DVS0SJIbS4rYTqJ9Re2qyt337qlw2Zm9eN9HOG8GSRW/zo4rkSBYbOgOXM
	 sOLrkyA7sHY82202Kxx5sCeiX1/R+qXlTerpDmMo1fZqJ4hXrADbVWMzJv45fFbGhR9EZ
	 Eg9C3UEupxxXDnnxH0ICpEpnPKkAh7JZOIbAhp1M258yIw3DYrV6/Jr2aAqPiNBPrMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tgjr9oCjjwwGZNo6cUPYxLi64Kh1YAFJKXOirBjqxNk=;
	b=Z6qnQ88Aj+Ptf1Qu82ARAHoUzNDGTQf2mV0SGfacvBlz4FveNpHSq9Pw+PLaSST1u5+k
	 0P4wG5PHua14NaCZ+c+7kQt5M69CvWuUl56Y3OY5v5WTOzOotM0u2jI2dOB5jKLuOC495
	 /KS8tbVsmlddfVya10PL9oJhtd9ke4jWAC/zyfwODL3/y7l5HFdd4SEVikcPqyI8/Evxr
	 coaB9VUkRFcN4H0odN5Ulx0IAGcJLw3dLlmdvV814i3f9GCYAB18MLmsPUTOvZl6Hvie2
	 BcANRmF7t3m1uemOtfjA+sRFrXfR7fgg99unRYdfR+C3uIUMCUplN03+AxuZ9243cig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXh1pB8S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DEFE606A326;
	Wed, 16 Dec 2026 15:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oXh1pB8S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 949231F00936;
	Wed, 16 Dec 2026 15:36:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435382;
	bh=Tgjr9oCjjwwGZNo6cUPYxLi64Kh1YAFJKXOirBjqxNk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oXh1pB8SahrTrvXD1N5yIusxPjEXeQoDsdbL33vgrEY6D0KlC2nEOgU9CK/DJxDp1
	 ArmCHl/sJamS1Pi1G/JFNbgVRgJhgPhVzsCvMIZb6Z7U47gPQCIjfMkpDfEytwnkxg
	 K5FvCWj8rf0A7g6SnBsycYktemkQoNQLBWPUJ0MY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 7.3 0680/1124] drm/msm/a6xx: Fix stale boot up BW vote
Date: Wed, 16 Dec 2026 15:47:01 +0100
Message-ID: <20261216145359.762740329@linuxfoundation.org>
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

commit 0989920b0904cc27ee79dbcdc384aef49298bde3 upstream.

An initial bus bandwidth is voted during boot to bring up the GMU. In GPUs
where the GMU drives bandwidth scaling, this boot-time BW vote is
redundant and can be removed.

Fixes: 7047e655a567 ("drm/msm: adreno: find bandwidth index of OPP and set it along freq index")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/762796/
Message-ID: <20261024-assorted-fixes-oct-v1-3-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c |   16 +++++++++++++---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h |    1 +
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c |    2 +-
 3 files changed, 15 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -76,6 +76,13 @@ static irqreturn_t a6xx_hfi_irq(int irq,
 	return IRQ_HANDLED;
 }
 
+bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu)
+{
+	struct a6xx_gpu *a6xx_gpu = container_of(gmu, struct a6xx_gpu, gmu);
+
+	return a6xx_gpu->base.info->a6xx->bcms && gmu->nr_gpu_bws > 1;
+}
+
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu)
 {
 	u32 val;
@@ -156,7 +163,6 @@ void a6xx_gmu_set_freq(struct msm_gpu *g
 		       bool suspended)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
-	const struct a6xx_info *info = adreno_gpu->info->a6xx;
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
 	u32 perf_index;
@@ -174,7 +180,7 @@ void a6xx_gmu_set_freq(struct msm_gpu *g
 			break;
 
 	/* If enabled, find the corresponding DDR bandwidth index */
-	if (info->bcms && gmu->nr_gpu_bws > 1) {
+	if (a6xx_gmu_scales_bw(gmu)) {
 		unsigned int bw = dev_pm_opp_get_bw(opp, true, 0);
 
 		for (bw_index = 0; bw_index < gmu->nr_gpu_bws - 1; bw_index++) {
@@ -1380,6 +1386,10 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6x
 	/* Set the GPU to the current freq */
 	a6xx_gmu_set_initial_freq(gpu, gmu);
 
+	/* Clear the boot bus quota to allow GMU-driven BW scaling */
+	if (a6xx_gmu_scales_bw(gmu))
+		dev_pm_opp_set_opp(&gpu->pdev->dev, NULL);
+
 	return 0;
 
 disable_irq:
@@ -1876,7 +1886,7 @@ static int a6xx_gmu_rpmh_votes_init(stru
 		gmu->gmu_freqs, gmu->nr_gmu_freqs, "cx.lvl", "mx.lvl");
 
 	/* Build the interconnect votes */
-	if (info->bcms && gmu->nr_gpu_bws > 1)
+	if (a6xx_gmu_scales_bw(gmu))
 		ret |= a6xx_gmu_rpmh_bw_votes_init(adreno_gpu, info, gmu);
 
 	return ret;
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -238,6 +238,7 @@ bool a6xx_gmu_gx_is_on(struct adreno_gpu
 bool a7xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
 bool a8xx_gmu_gx_is_on(struct adreno_gpu *adreno_gpu);
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu);
+bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu);
 void a6xx_sptprac_disable(struct a6xx_gmu *gmu);
 int a6xx_sptprac_enable(struct a6xx_gmu *gmu);
 
--- a/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
@@ -810,7 +810,7 @@ static int a6xx_hfi_send_bw_table(struct
 	if (!msg)
 		return -ENOMEM;
 
-	if (info->bcms && gmu->nr_gpu_bws > 1)
+	if (a6xx_gmu_scales_bw(gmu))
 		a6xx_generate_bw_table(info, gmu, msg);
 	else if (adreno_is_a618(adreno_gpu))
 		a618_build_bw_table(msg);


