Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438206;
	b=MfnelHnOGJbpdYBdsO1+9B68vKG3XTZkBtDRfrZUm4OGuTbVBRnI1Iyk9O3WlEiPpfGC
	 Q4h5zEpCGUOxsR3NA6vN8VXCKROWaAHvVBjWomKGFyrKHrwLPuyf2XCKFwRh4LBDtDgyQ
	 T+oF+rzyB4oCc7370IEuKeBGbqx0jun8yaBh+cYzhM+5gk1uN0VB8CIKRjKr1Yni8v4qP
	 fOVR70xMeXsjkW9YYHrXnFb3L35DURVZtwgt2GQV3V6hLzJxaCaTfSx6XzHCbasIJjl9w
	 iQN56Qilm3F08Qk3DfWw+W0volP8IvdP3CSrsL5XLCv/qaeSXLDF2R4ikeblVmyXADQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oRZRhHw3q13N/vxeXgJhez9VPwwiHym8P2py7+q4Cls=;
	b=dPXXIiedIw8htJ9cSTdnGFKU0hTJyIHgRkOpR0tfkmqI0/Df6wd3xSvJ33avDslmplvR
	 jbxpRcrDnGw4rjANsOzZTj7PB2DQONWgvJt7Bj4FY+1DX8BLWjjwcyi5iu5lH1Fbi/J7s
	 tR3oudaC0KSZWUTQ+E1WZzOWMV5Ulr0tPQpGy4mhITpT25bhBrGKq9lUOoHWgDgAPDtQF
	 xn0Xyhe7760Yasjv/lm/pJevFB/CljLj4TM9AU7utHLfsLXqjkwwF4SEoFJWrLOiU0ThX
	 RVxeGwL9Pgo6G+DLilkZsOkd8j3XHnsXVfEO3J2fjfLCp3dgN47/7kUwDV0G0RmWl1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0/+XX/Ys";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A3B606A31D;
	Wed, 16 Dec 2026 16:23:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0/+XX/Ys
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8599B1F01565;
	Wed, 16 Dec 2026 16:23:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438206;
	bh=oRZRhHw3q13N/vxeXgJhez9VPwwiHym8P2py7+q4Cls=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0/+XX/Ys8TEl35zIL0/e7KJc558Nsd7wilIXS0a7OaRVpnpZq2Kq9bLKUpbRkCJ4y
	 kHY+iLLCkncgLDI3V7cl7sM5aPQn0HIO7bFPKOjM7OFvaDi7bEtarReAhv4c0jYjMF
	 8lMqE0H0sGIot9yRHIyD+20RiAHarTqkpQzQIcpo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 259/986] accel/rocket: publish read fences for input buffers
Date: Wed, 16 Dec 2026 15:41:58 +0100
Message-ID: <20261216145335.593433100@linuxfoundation.org>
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

From: Haoming Gao <Naixumogu@whut.edu.cn>

[ Upstream commit 4d8cb7be620e969e4189cc209f2338b6a77c80fd ]

Fix the bug that a fence is not attached to a BO reservation when the BO is
read. An exported input buffer can appear writable while an accepted Rocket
job is still reading it, allowing a later writer to overwrite data in use.

Fixes: 0810d5ad88a1 ("accel/rocket: Add job submission IOCTL")
Signed-off-by: Haoming Gao <Naixumogu@whut.edu.cn>
Reviewed-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Signed-off-by: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Link: https://patch.msgid.link/20261112155300.299899-1-Naixumogu@whut.edu.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/accel/rocket/rocket_job.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/accel/rocket/rocket_job.c b/drivers/accel/rocket/rocket_job.c
index 0b4247dfceb9b..7932a24fb6b0f 100644
--- a/drivers/accel/rocket/rocket_job.c
+++ b/drivers/accel/rocket/rocket_job.c
@@ -177,12 +177,13 @@ static int rocket_acquire_object_fences(struct drm_gem_object **bos,
 
 static void rocket_attach_object_fences(struct drm_gem_object **bos,
 					int bo_count,
-					struct dma_fence *fence)
+					struct dma_fence *fence,
+					enum dma_resv_usage usage)
 {
 	int i;
 
 	for (i = 0; i < bo_count; i++)
-		dma_resv_add_fence(bos[i]->resv, fence, DMA_RESV_USAGE_WRITE);
+		dma_resv_add_fence(bos[i]->resv, fence, usage);
 }
 
 static int rocket_job_push(struct rocket_job *job)
@@ -224,7 +225,10 @@ static int rocket_job_push(struct rocket_job *job)
 		drm_sched_entity_push_job(&job->base);
 	}
 
-	rocket_attach_object_fences(job->out_bos, job->out_bo_count, job->inference_done_fence);
+	rocket_attach_object_fences(job->in_bos, job->in_bo_count,
+				    job->inference_done_fence, DMA_RESV_USAGE_READ);
+	rocket_attach_object_fences(job->out_bos, job->out_bo_count,
+				    job->inference_done_fence, DMA_RESV_USAGE_WRITE);
 
 err_unlock:
 	drm_gem_unlock_reservations(bos, bo_count, &acquire_ctx);
-- 
2.53.0



