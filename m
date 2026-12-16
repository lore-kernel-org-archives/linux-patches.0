Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440190;
	b=3uV/H32JFughmxThjX7YpLJn6PP45qjf1B0mEv09d47IHoQ7ZSbxjruisxFSzya3Fj1Y
	 q3poSf8dBp1wyr7/Krv9lQnjXoic+Ecm46Llb/Mk9wuuN8XU2/qw3ZjX9ROfU5lJJQ2qi
	 6LVc01YtEqACKvyPmvRZ+A97Q2Z1UCOmAZSegbDDQiZLp+TXOJpNCjfF0e3f3TWyJyDo2
	 C18m5nLwr7Vv0a9QjbWdUeVlYCYue6Z4SGt5i46BFE3pWLiz18N+kCtejgytk7aEpOH2m
	 23KjJzhHLlw/YE1uGnNG64KiSgiIOtef+NaiZEbj5lbBd1YW/4R4EtdFE4w6uVd5ywQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e/RalH2iXjkwNquvnLoITMrYMZGAsWwTcTiCu680c10=;
	b=TFf2nboCp/GhRvLeVOqnG8hItZBQagjYQVyaJkEN/Qta3a03nArJXimMi/GByTXCQZlr
	 ASzvOxByZK+gII2kpJX7mY7VwVck9pBjHo5TrE4dCqy23PZBkGqKNMYVlTVCbPBAy8X/f
	 s4+0Sc0REDK/0LvMKpRNU90tIZ7gPO4KXomyTgwK29QvZZLrCB2HTywdZF+vixVccDhoW
	 1yhzOYgp6Hg56iuT9MlYjhrw2PjlMbNz2O+B2nCx3m9jZzgnW6/ZxBqbyU71t0hUS3XkX
	 ITin2q6D9goeAsF6dh5oj0zMHcGTm0AKHF2gc8NBGpdp2d6y4YysEp90+mqCIw385LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=quNNtsmq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E90606A6A4;
	Wed, 16 Dec 2026 16:56:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=quNNtsmq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71FE61F00936;
	Wed, 16 Dec 2026 16:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440190;
	bh=e/RalH2iXjkwNquvnLoITMrYMZGAsWwTcTiCu680c10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=quNNtsmqKbtFReFbRXqKzpknMlFZvApyhW9f/2QbML63rKfG2m7gC8kv4mcfNefJp
	 gKw7JMQoM7F1JbVAJtPN0U4k1Id2ZMR3ZfuYK5qb62A+TaqalKhBBFVNimLrZ1p8Bn
	 BkLRh8qbbfX0bZiak4SsIEHtzVrNe/9RpYsk6tH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Connor Abbott <cwabbott0@gmail.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 927/986] drm/msm/a6xx: Reset preemption records across suspend
Date: Wed, 16 Dec 2026 15:53:06 +0100
Message-ID: <20261216145351.200292517@linuxfoundation.org>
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

[ Upstream commit 034b2e10481fa8900668eacea00bdb2efe2bc125 ]

The preemption records are initialised only once at probe time. On every
resume, a6xx_preempt_hw_init() and a8xx_preempt_hw_init() refresh only a
subset of the fields (rptr, wptr, rptr_addr, info, data, rbase). Whatever
else the CP wrote into the record before the GPU was power-collapsed
is left in place and gets consumed again by the CP on the next preemption,
now carrying stale context state.

To fix this, zero the whole preemption record on suspend and fully
initialise every field in the hw_init path.

Fixes: e7ae83da4a28 ("drm/msm/a6xx: Implement preemption for a7xx targets")
Cc: stable@vger.kernel.org
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Tested-by: Connor Abbott <cwabbott0@gmail.com>
Patchwork: https://patchwork.freedesktop.org/patch/762801/
Message-ID: <20261024-assorted-fixes-oct-v1-6-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
[ sashal: Inlined the upstream reset loop in both existing suspend callbacks. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c     |    8 ++++++++
 drivers/gpu/drm/msm/adreno/a6xx_preempt.c |   24 ++++++++----------------
 2 files changed, 16 insertions(+), 16 deletions(-)

--- a/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_gpu.c
@@ -2305,6 +2305,10 @@ static int a6xx_gmu_pm_suspend(struct ms
 		for (i = 0; i < gpu->nr_rings; i++)
 			a6xx_gpu->shadow[i] = 0;
 
+	if (gpu->nr_rings > 1)
+		for (i = 0; i < gpu->nr_rings; i++)
+			memset(a6xx_gpu->preempt[i], 0, a6xx_gpu->preempt_bo[i]->size);
+
 	gpu->suspend_count++;
 
 	return 0;
@@ -2344,6 +2348,10 @@ static int a6xx_pm_suspend(struct msm_gp
 		for (i = 0; i < gpu->nr_rings; i++)
 			a6xx_gpu->shadow[i] = 0;
 
+	if (gpu->nr_rings > 1)
+		for (i = 0; i < gpu->nr_rings; i++)
+			memset(a6xx_gpu->preempt[i], 0, a6xx_gpu->preempt_bo[i]->size);
+
 	gpu->suspend_count++;
 
 	return 0;
--- a/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
+++ b/drivers/gpu/drm/msm/adreno/a6xx_preempt.c
@@ -215,12 +215,17 @@ void a6xx_preempt_hw_init(struct msm_gpu
 	for (i = 0; i < gpu->nr_rings; i++) {
 		struct a6xx_preempt_record *record_ptr = a6xx_gpu->preempt[i];
 
-		record_ptr->wptr = 0;
-		record_ptr->rptr = 0;
-		record_ptr->rptr_addr = shadowptr(a6xx_gpu, gpu->rb[i]);
+		record_ptr->magic = A6XX_PREEMPT_RECORD_MAGIC;
 		record_ptr->info = 0;
+		record_ptr->errno = 0;
 		record_ptr->data = 0;
+		record_ptr->cntl = MSM_GPU_RB_CNTL_DEFAULT;
+		record_ptr->rptr = 0;
+		record_ptr->wptr = 0;
+		record_ptr->rptr_addr = shadowptr(a6xx_gpu, gpu->rb[i]);
 		record_ptr->rbase = gpu->rb[i]->iova;
+		record_ptr->counter = 0;
+		record_ptr->bv_rptr_addr = rbmemptr(gpu->rb[i], bv_rptr);
 	}
 
 	/* Write a 0 to signal that we aren't switching pagetables */
@@ -377,8 +382,6 @@ static int preempt_init_ring(struct a6xx
 	a6xx_gpu->preempt_iova[ring->id] = iova;
 	a6xx_gpu->preempt[ring->id] = ptr;
 
-	struct a6xx_preempt_record *record_ptr = ptr;
-
 	ptr = msm_gem_kernel_new(gpu->dev,
 		PREEMPT_SMMU_INFO_SIZE,
 		MSM_BO_WC | MSM_BO_MAP_PRIV | MSM_BO_GPU_READONLY,
@@ -404,17 +407,6 @@ static int preempt_init_ring(struct a6xx
 	smmu_info_ptr->asid = 0xdecafbad;
 	smmu_info_ptr->context_idr = 0;
 
-	/* Set up the defaults on the preemption record */
-	record_ptr->magic = A6XX_PREEMPT_RECORD_MAGIC;
-	record_ptr->info = 0;
-	record_ptr->data = 0;
-	record_ptr->rptr = 0;
-	record_ptr->wptr = 0;
-	record_ptr->cntl = MSM_GPU_RB_CNTL_DEFAULT;
-	record_ptr->rbase = ring->iova;
-	record_ptr->counter = 0;
-	record_ptr->bv_rptr_addr = rbmemptr(ring, bv_rptr);
-
 	return 0;
 }
 


