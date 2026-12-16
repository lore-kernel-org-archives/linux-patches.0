Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439093;
	b=CHQD3fGUFSNwiENnYdRT2qJFnumX1siu5P17FPgPQpuRjTXKN7Sa7FtzGLNB9WAGawS0
	 Xm/rEXRGr3SQRz/lhZLPiDTnbQ9hInKgT4Bg6dE83TR5ynuiCe3MgHmOwoJwSrSenDcxV
	 +x3FAiAmemu7DbHy79KMaIv4vVMaG7WAKv3CfE6NnDRDyPubW7FVpxfB9/rb+/vrleyRO
	 Nsd9r+tI4EdPJLCMOYEJDkvIn2wqv96oNBSZdh7KSXqJxEq/gMDNGqcKzsw60ueWs4vh8
	 g8JtrpQz3KDh219Jaa+q6QLG7As5kBssVZmSIyIuXm9HTaJIOyUj9dLJyyBmMqUoXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UVzjiJweYd5P1H39FTZZVIIZ1M/X7lpJPIi3xj+yFIU=;
	b=eVYGZzQ+svlNGDfkYU2f2cnJqpYDxjkHp+CmD9ycPQlnuZn4J4yWCYwKctAhdjTiM7Z3
	 0AK4t3Zh6dOJBuguHgp4YwfLVCGH3HaJcxejxOEj/wwQOcAuVb5V8OzX8aPplW90F0woz
	 Gr/hNr0pgwxbXmfUGaYEM09e2QDHCxkGMhcz4KyfsV26YNLWZveKy7ZbWkLkH6pU1N6lV
	 9U4EY39S1z2WJppM9TkVsIskftnWHWEeVnBnBlLITFIOP0Ppymwgcrhfd4A2tSnulxKVl
	 IEiKCaEfzQBAEYzdG7C0ShhSHblFnN5UvuMTAh2i5tJ2xDSKgxrvhK4bIcn1PXdjk6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c1+liFJC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8BC606A31D;
	Wed, 16 Dec 2026 16:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c1+liFJC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9BD1F00936;
	Wed, 16 Dec 2026 16:38:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439093;
	bh=UVzjiJweYd5P1H39FTZZVIIZ1M/X7lpJPIi3xj+yFIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c1+liFJCPoxFrwfZvdl6js8LvTsghUjUeT2da3DDqXc5JrWe8VKara093LC5eGJiQ
	 HHDiGGY4InLH75V21bo21NZoMY8GvwA/I37sID7V8n99j9k1VRHyWM8iy32U7WA+WH
	 as8Qq5CMcGg+La5lOnWSLxEqAsE0YTfQyzmewevI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 6.18 575/986] drm/msm/devfreq: Record idle_time at GPU idle onset
Date: Wed, 16 Dec 2026 15:47:14 +0100
Message-ID: <20261216145342.687761237@linuxfoundation.org>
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


