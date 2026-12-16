Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445244;
	b=IlRUCcdPJgKwr0Y9JhI0AjwacGEtPByhoW5iwuL1yFMgrBS+o+u5ImmcHWaRUvovYUAM
	 0xxK9bfpt0qWYz42K8oitMpDh06Gf7RxjBJUIiU8bh5LtzlDkgRt99n/L6ginM+rfqxBc
	 aPnPAWNtSg5WFlucNgG4squJU0yKiifygblVY7X7pqSAyP5wYqrqtUOanWVyGyI9IRNSR
	 TURUhclAP1tKxioiWG4AFroceLjKe8fAMbHnfjSC11uliTEqTw7s5BHqf3iMCPTY7uoEl
	 aZZ5Yj4PY9uTaZauA9cyUnsYyUBGOzymb0tXNHezrRCiJjP3Hw2HsYxT6UMtxvPZ56A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445244;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rIx3JyeYv5d8QHkY/OrwD2YCOCYxiqKyFq4wswmxfuA=;
	b=RIFlZ0HUcIkUNvlEOXwrpyQunCe+IV2s2jiLcYxKUTUdhvj4VQKkqGQ+JwOflth5OIfS
	 TDMWb2kKGT07seBXLawk/4ORUPxRqabQGA8fczrLz1Xf/oJ0dl/bjkkPCba/ZyPiPyFQe
	 Ar46pYWSVGe2Mz+GFjlM695wt54S53G9MepqRVdgWaOjLOrE15ymK0Upx9SGaY/1qHjra
	 LFdb3hjQ3z2v5KTOlUcjUPPh2iIExXel6HvEV77RHXGrA6SQmBXy2clnBVfCMmyIwrNcX
	 aEz0vOPG8Et3CC1OfqeHEw86BnXVTu3fgKKRV7VFHYx9zzdB39ojdkDz25drCmbBglQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XuRaeF33;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6C25606A31D;
	Wed, 16 Dec 2026 18:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XuRaeF33
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17F861F01565;
	Wed, 16 Dec 2026 18:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445244;
	bh=rIx3JyeYv5d8QHkY/OrwD2YCOCYxiqKyFq4wswmxfuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XuRaeF33tZV4VUiGaCVKsKVW9zrAzKKHnV3mDjoKs97KkvtorthcoWaT655f7pdqJ
	 RF0+t3JOwn/ZeZfxA9LtAhoEGKKkivRi0ya8uHZWxaZ/GJrTpTc40yrygy4LmLaAC3
	 pSAnESbD/T/Av0dh4xCejMo2r9GS7tussSBkdbeg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 6.1 391/540] drm/msm/devfreq: Record idle_time at GPU idle onset
Date: Wed, 16 Dec 2026 15:50:48 +0100
Message-ID: <20261216145257.099511269@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jie Zhang <jie.zhang@oss.qualcomm.com>

commit 393dc23e41040a0ceba474135dc3f1fe23c2de59 upstream.

Setting df->idle_time in msm_devfreq_idle_work() means a cancelled
idle_work leaves a stale timestamp, causing idle_time to accumulate
across idle cycles and potentially trigger a spurious devfreq boost.

Move the assignment to msm_devfreq_idle() so the timestamp always
reflects the actual GPU idle onset.

Fixes: 658f4c829688 ("drm/msm/devfreq: Add 1ms delay before clamping freq")
Cc: stable@vger.kernel.org
Signed-off-by: Jie Zhang <jie.zhang@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Patchwork: https://patchwork.freedesktop.org/patch/762797/
Message-ID: <20261024-assorted-fixes-oct-v1-4-2977f974ddb7@oss.qualcomm.com>
Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/msm/msm_gpu_devfreq.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/msm/msm_gpu_devfreq.c
+++ b/drivers/gpu/drm/msm/msm_gpu_devfreq.c
@@ -348,7 +348,6 @@ static void msm_devfreq_idle_work(struct
 	if (priv->gpu_clamp_to_idle)
 		msm_devfreq_target(&gpu->pdev->dev, &target_freq, 0);
 
-	df->idle_time = ktime_get();
 	df->idle_freq = idle_freq;
 
 	mutex_unlock(&df->devfreq->lock);
@@ -361,6 +360,8 @@ void msm_devfreq_idle(struct msm_gpu *gp
 	if (!has_devfreq(gpu))
 		return;
 
+	df->idle_time = ktime_get();
+
 	msm_hrtimer_queue_work(&df->idle_work, ms_to_ktime(1),
 			       HRTIMER_MODE_REL);
 }


