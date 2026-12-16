Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441787;
	b=SW+jIaa1cdx4boqUqghXszDCSWnrx8uLJYmm8lWcw2tCE1U0Q5oevVrFCabQO7XEPUJj
	 4CBOARmgfO4C26uxxIfEMkfnpsnV3QdqLuC1pafDqehdYrGIaKVUQMlWz3VKIdvQexaq6
	 oRBDhUpE4dk/KaRkQCsKIHF1M2t/wB4hpIDD87XB77zYZOsYoIGd6rsnPt+TUcVVQ6tYR
	 2RfK3GjhSr8gBHBQr03Sruwo//sUGs/4Pjr8ZpR5K+ojMfJf/rInuI02bHWLxnsG033Yr
	 GwMZJTZMmjyqsi+lVPBbUSfjyMInOGDoH1qTToczyRLlcVVp8TTcyLcvFW/bKgMVKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eE9HmkYNyZBE59HnNqu/dgoyQj9otczg8gvdmtCirAs=;
	b=HrrWd0OWmu8bvqot9nFMCNvxPwk/8u2w0RTpaIh0QiBr65guTjSuAl5mA4rWEuk0AFIn
	 3fhw1LI4UTElY38Ua6bLh4PKG3cjQQv3zTZwQZjgfa+0pjuWpCWCMzc8Z3Y+Pu+LXQM+0
	 PYKZu5lGQX0JfJTX2I8m8VKWaGKZqeegrpZ3+E5bCl3664tH79HbBDdsDAw12Vq175bkP
	 D/bBN8NHw4CW4n4CIeZU+orPQqRPT9LFSjqklxLCtJYYXbc0/0yVG4h2D9d7f2HvI1Akl
	 uQ077Uz/fyt8ZMBrjAJf6RsB1tplXDhMDFNmjLDMSXFglVkmqlYqUejKDGFv47fGG0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKEQSuk+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC403606A31D;
	Wed, 16 Dec 2026 17:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZKEQSuk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07A821F01562;
	Wed, 16 Dec 2026 17:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441787;
	bh=eE9HmkYNyZBE59HnNqu/dgoyQj9otczg8gvdmtCirAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZKEQSuk+mc6/XbdLoFtyE5VKYvSYkJNpmpKxbvkJEM8E50xhnEfDS3AI1lU4+kdYE
	 e7/61dWsGnBYYRr/M+t/uJmPLpcGW1WLyjeKo/ly79nIeiMApMgu2T8lIBhgACBbtj
	 qBv3E2Uw05bF9QTVume3H6vUCRceX6TAQS9PNwas=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 6.12 511/747] drm/msm/devfreq: Record idle_time at GPU idle onset
Date: Wed, 16 Dec 2026 15:49:41 +0100
Message-ID: <20261216145319.695858321@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -357,7 +357,6 @@ static void msm_devfreq_idle_work(struct
 	if (priv->gpu_clamp_to_idle)
 		msm_devfreq_target(&gpu->pdev->dev, &target_freq, 0);
 
-	df->idle_time = ktime_get();
 	df->idle_freq = idle_freq;
 
 	mutex_unlock(&df->devfreq->lock);
@@ -370,6 +369,8 @@ void msm_devfreq_idle(struct msm_gpu *gp
 	if (!has_devfreq(gpu))
 		return;
 
+	df->idle_time = ktime_get();
+
 	msm_hrtimer_queue_work(&df->idle_work, ms_to_ktime(1),
 			       HRTIMER_MODE_REL);
 }


