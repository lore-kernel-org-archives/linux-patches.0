Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435376;
	b=XCulpm7TZeF8EwUz3m7kdnV36FlJ3fFMpOBo78qMAoY8lk9fq4+vgn4uKhdSCeA58otH
	 H1uNxEUeiLhQF01nS/m56E4ifspjjmAxNyAzUCr+wksZrV97SJGNsFcRGJJfuRKQFAwfw
	 C1YSgHeU4TpPVyuK6QKZ58ygB9WVhGLnZUNx+DGcZ0QTIhBTXj0XpRTs8IdSCkRh2SbRa
	 pMIiT4iX/N5fp5qk8IjGRwhIBY0Zuvt1bXGeBzqvfGyByiH82TIt7oaRhb8vkab1domqw
	 AjMVq4xyjotTHDQhJaEbEI/aALuHEzqI5zpwmTKhOPc9Lw3g+7IVQ7gpkFA+O/sFzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7rUDKfa9beIjUPqgu8zovXbOM3qFmy2B4M7toFp7QK4=;
	b=wWfGjqkdMej5o3KNsD6lZ4DQ0f+NL0cZzYUppyJ/0gz0z+GOcY0n4mK7GGsClkNHs4TU
	 kxebYdP5P8o4vUNF96MUlYVu7RsyXyvuXabTyf6lltX/XxwU6nOTybviZXTqFZ+BitSId
	 WUG5Bzs6AnSE6qcmDVp2mck8+lh+Q2ZwnVt2lbYlpXcoFenW8TPQmGxVS8dFtODE0sbVI
	 gv1QfB/Py24S8SM6Fi0QFOVZHKw5zTgHEKLUtNpDPivkzadme8S5VQ0Z5u6+tXh7reh9n
	 4vBqI1McA2ioFHL3ClhxSO2EdV8ct4ZLYobWTb+uJ2OP12iEs5/OD2HMS+Kot8rJE6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Y4UoQqw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB525606A320;
	Wed, 16 Dec 2026 15:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Y4UoQqw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B27B1F00936;
	Wed, 16 Dec 2026 15:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435376;
	bh=7rUDKfa9beIjUPqgu8zovXbOM3qFmy2B4M7toFp7QK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Y4UoQqw7cDjT4O2K/Lgazw8jnYaPqVf96GfRXAuo5DEeUPU94uvlFRAE/Ou6flSW
	 IIxwxgJZ8aqF9Ht5ryyFWxnpSaRTC55i6edp6gqxxXfVLv3koWElfLRMYJpX9mOkLN
	 5+CCxd+gZVwmRlg5UPVNZWLZl2aCjJ0dAe2RCwt4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jie Zhang <jie.zhang@oss.qualcomm.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>
Subject: [PATCH 7.3 0678/1124] drm/msm/devfreq: Record idle_time at GPU idle onset
Date: Wed, 16 Dec 2026 15:46:59 +0100
Message-ID: <20261216145359.707924365@linuxfoundation.org>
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


