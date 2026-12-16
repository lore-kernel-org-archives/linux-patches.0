Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443602;
	b=zOSSepOuvfJcMnjDYboICRK9iilRovYf8DRsad/gmMoUEOG1cScazFs+bYcxPVDy5/eE
	 +wXv0uboTG1ragIBlshkiaKuerVFm/iN5m0JASA1Ib1dBdQYBOWmz4X9UIaIjxjxGYC/n
	 b5Pe/Lz6Sa96qJisdMNx/3gQhahJ4MhPGLQSmHcwbIo9YSm6RRhuOKiirvVdtELKCkX4R
	 6WEUHb1g9ks1jyGOx+x6n+DeeEuF98L8SEcYGNNH787YLYRUeByLKmoykgrhqOdve6TAG
	 kTN+h1twIkXhQSIpIc2M/EPliHXHrWZ/LsTfhFb3KlW8Ysw3CTduMoDzt2ZqNvH3DoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K8Au7gyscKNzBHxb4XvAEH/unQd/IU5bjkfClhv+yUg=;
	b=mUzQOMzFUflpnr1xckPgGTEFNSJEc+r2hXCPXV92qsGL2qqC/QTBlN0+vkouIZwV9KQj
	 6dqQHx21gSrEdtzc13Rs5jHUCnXkbGbKULNL0Iwl5Q/0VOYupQG3dJ94kxEqQmXdXFmpV
	 JlN+qr4OzHKepEZ6DOirENNH9MvTpD8Y3asY2GpL7PsA6dyBC8IXCJs1E0nrTapy4GG07
	 2AmCPjseGEU1g7oDp730ftfjtT5WfmkRqkhTNGULJ0dO+gDltUK7vzKlufmkUvRzA5PLb
	 4oViELR63YZJFJTwwHccgByD3ww9nbbd9PWQfEfR6ZXWFohyee6Cg5eFz7eOT9v2QtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="M8KKd8l/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F12A3606A320;
	Wed, 16 Dec 2026 17:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M8KKd8l/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518C81F01562;
	Wed, 16 Dec 2026 17:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443601;
	bh=K8Au7gyscKNzBHxb4XvAEH/unQd/IU5bjkfClhv+yUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M8KKd8l/sEGaa/U/L6VeN/Gwi9CSQY2eJvdqehf/oCFbpBDOGh2cf03VyDtwif8vi
	 YvaG9j9K8wRS6i8Qmdu2/jAop1b2eEfxaaowKwVwRrXY7yWuvdbCwk1tDtMMdkW137
	 O7SKZgnHutDZ5LidsQOna54rFMoeWwl7RH4B+NnY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 6.6 442/631] drm/msm/devfreq: Record idle_time at GPU idle onset
Date: Wed, 16 Dec 2026 15:50:18 +0100
Message-ID: <20261216145305.743141288@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


