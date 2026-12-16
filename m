Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433627;
	b=BVuVnyJDhPPfepBo3r62LCLUvPq8owR7yOnkMcAElHlsWrs7ndBXodDhyzkoGPZTTYsL
	 gcJT3E4ctHd8Kv5vmGb1KSPINdh0X7x6hbuf2LGyY8u9pj7NtPlk2lFeCvbFsgb1CT4GL
	 VxqLeFSx4rEMyc1T6j27V+0N3DRdBrplW3Jo+PkcYhLN4gAQe3WJeKgHeySExvNIIXiXc
	 ZiyHuilGOHErnl3oszT9zSrdzakq0YHwCMxu/OnHuX7Ivrb46t4tqAdtMu5oJ6MsQwmjv
	 sfBwfALdN5J8qJWZqVR9J+Dhq5O2zeIH2hDbszkM1HN+A+wP+a/KwAnSm1qSFg/p4dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jHVo3cFB+Sv9CTpMp1pqHwcpQ1obVU+DTNHixCCMXcw=;
	b=AiyF6CRrXAfTabsBAytgVasEZXDMJNJSOZd5O+hwZTELXOrb2ZfO6JuTvs4SvqL02OTL
	 Y+85EE3FIVQQdm4bo+B/pvssr4f1tsRTkaf+8lW5fDa+Ro/2riefIkxuZ9sdo+EJy28jg
	 Gq6oqnYkBQDnlnRMme6J++LYmARfWwnSdZAoJNJPSuLDKHfnWI39eQEdpXF6sGmLcSebu
	 MU9M6JV32nhQmsx2vAPol8hqMN+07rzy0TuqQ/TJ0lLznAknk/lRXEksZPeusr1cEkPW4
	 Lo92r38CULa2EAis8UAAhslgjkynC4YWNpcdJaXz0ib/FT/XPct+4d4AFxnDXBnOnlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yy1o4P5o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E997C606A31D;
	Wed, 16 Dec 2026 15:07:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yy1o4P5o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A0281F00936;
	Wed, 16 Dec 2026 15:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433626;
	bh=jHVo3cFB+Sv9CTpMp1pqHwcpQ1obVU+DTNHixCCMXcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yy1o4P5o19iF288PitVXk01gaxHeGKAmDzk3FNedzfmlgV8NmVxYJK/jI+MJT3HXF
	 e/Xf2LvkjIAZP5lskBNfGeWu0++elWFV4WPrXTy32m0uewDD6Mqhb0Vad/cWXe9gwx
	 3D8x/UaafWEffShkQKLI6co1INdchLUFFanLou30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haoming Gao <Naixumogu@whut.edu.cn>,
	Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0271/1124] accel/rocket: publish read fences for input buffers
Date: Wed, 16 Dec 2026 15:40:12 +0100
Message-ID: <20261216145349.249343798@linuxfoundation.org>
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
index e1afc5ae2d61f..1e89024993b7e 100644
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



