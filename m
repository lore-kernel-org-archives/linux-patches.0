Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440114;
	b=0je76g/oTR2bG8y/jCFawTSmHGcK0mvU1jsaIKet3JnbZqLfVqkWr+ZZ6Mvr4PvXxKo5
	 eVtuqWf8d79KP9sufmob8eVWIrw6SVLrjOYAvB0HifeQbuLDtrZcXQSpTCjY8P+7/6yVc
	 w0qtCKoveXRzReSzbUWGREHxejaPMEmS+vozv4Pd065lsCBu6QNLzpB745R91HRSGGi3U
	 7KcTFgE/tJ/rgWp8ZfbKIsnQU9V1lLl8NJSSbkchHVAA5XeT+H7KdMrsqf1Up5DlmQ8SV
	 1aU9Q3IEnWRJdJ8pZS5xpJJlC5KyG4BZASYd30r77XkTZ9Vx9CRQENdKl6t5H3c3/yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440114;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D2p7gaGi3FKaU7/zU/klMx0M4O6whegXJPgRX2/kbNs=;
	b=5A5kueldfmRiivtjp0NIc8+3aKEmHvB4rU3rto682zAWw7EU9so4J5cWCn4OhtAFbVZm
	 UYAbeK7cg4atnURknca/gCrd618dKIsajxlPjbEPGmMmxW6+bNJwlgUVos+fgc8AWRpsu
	 21QWbPQtctk8b+HSDSl+SF3kKOaqqlfZq7bdMKnZri9S/dYAHeEGo2yK3BYYl2+HFtoTB
	 uGl6JETx6r+CE/QQ3WTMT/TTSLK8EBgd+MoaDz4ns+26HpwCOjwn5detP4QgSOkRsdxiy
	 S1NhraxctycWg/qlXPw64S39bHPyEVqRq9AT306RoQHadZa25WOHQ1NyGMSwzriGarQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eTKJLtZv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F4F606A31D;
	Wed, 16 Dec 2026 16:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eTKJLtZv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22AA81F01565;
	Wed, 16 Dec 2026 16:55:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440114;
	bh=D2p7gaGi3FKaU7/zU/klMx0M4O6whegXJPgRX2/kbNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eTKJLtZvHvqYlFtRH54w5haFQjsQauOnuNmAkq0GgEjADbkFRcReq8kUSaSu795wf
	 qo+f16NCwXYcgxWctLop8gfERvk5tiFahO6o6FKWE8bcLT4LODye2uG/8g0ef7gDBc
	 36mB/KcF9t4qMCC45G5/OgigaBhyljhkMNNDVHLY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 938/986] drm/msm/a6xx: Fix stale boot up BW vote
Date: Wed, 16 Dec 2026 15:53:17 +0100
Message-ID: <20261216145351.466918401@linuxfoundation.org>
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

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

[ Upstream commit 0989920b0904cc27ee79dbcdc384aef49298bde3 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.c |   16 +++++++++++++---
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h |    1 +
 drivers/gpu/drm/msm/adreno/a6xx_hfi.c |    2 +-
 3 files changed, 15 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.c
@@ -75,6 +75,13 @@ static irqreturn_t a6xx_hfi_irq(int irq,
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
@@ -121,7 +128,6 @@ void a6xx_gmu_set_freq(struct msm_gpu *g
 		       bool suspended)
 {
 	struct adreno_gpu *adreno_gpu = to_adreno_gpu(gpu);
-	const struct a6xx_info *info = adreno_gpu->info->a6xx;
 	struct a6xx_gpu *a6xx_gpu = to_a6xx_gpu(adreno_gpu);
 	struct a6xx_gmu *gmu = &a6xx_gpu->gmu;
 	u32 perf_index;
@@ -139,7 +145,7 @@ void a6xx_gmu_set_freq(struct msm_gpu *g
 			break;
 
 	/* If enabled, find the corresponding DDR bandwidth index */
-	if (info->bcms && gmu->nr_gpu_bws > 1) {
+	if (a6xx_gmu_scales_bw(gmu)) {
 		unsigned int bw = dev_pm_opp_get_bw(opp, true, 0);
 
 		for (bw_index = 0; bw_index < gmu->nr_gpu_bws - 1; bw_index++) {
@@ -1167,6 +1173,10 @@ int a6xx_gmu_resume(struct a6xx_gpu *a6x
 	/* Set the GPU to the current freq */
 	a6xx_gmu_set_initial_freq(gpu, gmu);
 
+	/* Clear the boot bus quota to allow GMU-driven BW scaling */
+	if (a6xx_gmu_scales_bw(gmu))
+		dev_pm_opp_set_opp(&gpu->pdev->dev, NULL);
+
 	return 0;
 
 disable_irq:
@@ -1602,7 +1612,7 @@ static int a6xx_gmu_rpmh_votes_init(stru
 		gmu->gmu_freqs, gmu->nr_gmu_freqs, "cx.lvl", "mx.lvl");
 
 	/* Build the interconnect votes */
-	if (info->bcms && gmu->nr_gpu_bws > 1)
+	if (a6xx_gmu_scales_bw(gmu))
 		ret |= a6xx_gmu_rpmh_bw_votes_init(adreno_gpu, info, gmu);
 
 	return ret;
--- a/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gmu.h
@@ -232,6 +232,7 @@ int a6xx_hfi_set_freq(struct a6xx_gmu *g
 
 bool a6xx_gmu_gx_is_on(struct a6xx_gmu *gmu);
 bool a6xx_gmu_sptprac_is_on(struct a6xx_gmu *gmu);
+bool a6xx_gmu_scales_bw(struct a6xx_gmu *gmu);
 void a6xx_sptprac_disable(struct a6xx_gmu *gmu);
 int a6xx_sptprac_enable(struct a6xx_gmu *gmu);
 
--- a/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_hfi.c
@@ -740,7 +740,7 @@ static int a6xx_hfi_send_bw_table(struct
 	if (!msg)
 		return -ENOMEM;
 
-	if (info->bcms && gmu->nr_gpu_bws > 1)
+	if (a6xx_gmu_scales_bw(gmu))
 		a6xx_generate_bw_table(info, gmu, msg);
 	else if (adreno_is_a618(adreno_gpu))
 		a618_build_bw_table(msg);


