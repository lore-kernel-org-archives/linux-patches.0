Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913110;
	b=u6DX1kUkAL7qaqJPudR7xZ59cQY6ZdPRR1DvXxrdIYMAyCT6ZwBaFyvQnm/1/2aaLpKx
	 VQkeghhMZIoubf/Mr9azc4WkGfgsIh+51lnuGPDkb3qwM46B57k7mEkfJ3j5SVb2RiMgR
	 lM2ezakBHC7WWr+KmM2Y1e7UA8mrh6TDH4HhdjpvkyVyxiApshZXt5vRfVlNFwL97w85o
	 uZ9qewfx8effcISxH1oT+FL6KEO1JjbvvF++cz1annM1xuSpWT7ySo8B5UfMmj172XWFo
	 Kllwpad84DrLH0RSQJrCxZYqhvQqGQutX2zcaHnrVgOTAbrM3w3Y7SvQCRJUKd+qAcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=y/RHLsbcTV0azz+wIlXy7HIE8g6Dpd2IaFOB63ZySXE=;
	b=dw83glJcdMSefsMnv0aEE1rUa6x9NqWjqJNuZW07AL2fXgGGLjtcWIwnoOTcIMhROP9d
	 gdQ/SNik4FhkFzMTVVEAhon29SjMHQvfCW9OhJmGUT43OHKxIDLxWHOM1hwsJZSRysdKC
	 KYCNZwzM6X6wvF1NfVXWKpnt7teqzQASAwHc+i9BlAjkZPkD2X4/rSjWdpB0j7LYfxkX7
	 BFxh1PrudYMGK2SeTd9+dSTDKph+E1iSCdbCL2zhMbeVMbVA46U1J6jVKmPQaNMARr1vR
	 laecxazlpnyQ1oJI/3aHb5n3ZLOX7g+EuXd4xHQNkuUnDpgjOtOTRMZqC22MYUD68Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuCXf2tI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A01CF606A31A;
	Thu, 10 Dec 2026 14:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BuCXf2tI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B64A31F0092B;
	Thu, 10 Dec 2026 14:31:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913110;
	bh=y/RHLsbcTV0azz+wIlXy7HIE8g6Dpd2IaFOB63ZySXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BuCXf2tI95so5iwUmxdMWsx323Ea+TzlRhBfFX1SrG3M3oHWK+87SzWU133YpJJQy
	 F/E3r3glNYSkZHb9GbN5vBuupVjtppv/1kH25r1pzEu/Xt+mFcr1a+zI1a+ap1liXI
	 iQBNMMIOEY9e//tBpo+aykAsg6ofQCC7cxXdCuZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Dave Airlie <airlied@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 349/588] drm/xe/guc: Protect timeout handling from device unplug
Date: Thu, 10 Dec 2026 14:37:01 +0100
Message-ID: <20261210134040.946657377@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>

[ Upstream commit 78945c8c44bb2cfd6e5d2f762535efce0cefb086 ]

The GuC scheduler timeout callback accesses device and GT state while
handling a timed-out job. Guard the callback with drm_dev_enter() and
drm_dev_exit() so device unplug waits for in-flight timeout handling.
If unplug has already started, mark the job with -ENODEV and return it
to the scheduler for cleanup.

Fixes: 6eb2aad402cc ("drm/xe: Move hw_engine_fini to devm managed")
Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
Assisted-by: LLM
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261013152417.3189567-7-satyanarayana.k.v.p@intel.com
(cherry picked from commit 3e9a95f3df5b0f9de163c5ee4e4e287750ef9655)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
[ sashal: Adapted the guard to the older function body, with drm_dev_exit() inserted before the existing RESET return and the tail return since the handle_vf_resume label is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index 2072d77ad75e5..24c8ef621d9c5 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -1238,6 +1238,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	pid_t pid = -1;
 	int i = 0;
 	bool wedged = false, skip_timeout_check;
+	int idx;
 
 	/*
 	 * TDR has fired before free job worker. Common if exec queue
@@ -1248,6 +1249,11 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	if (test_bit(DMA_FENCE_FLAG_SIGNALED_BIT, &job->fence->flags))
 		return DRM_GPU_SCHED_STAT_NO_HANG;
 
+	if (!drm_dev_enter(&xe->drm, &idx)) {
+		xe_sched_job_set_error(job, -ENODEV);
+		return DRM_GPU_SCHED_STAT_NO_HANG;
+	}
+
 	/* Kill the run_job entry point */
 	xe_sched_submission_stop(sched);
 
@@ -1423,6 +1429,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	/* Start fence signaling */
 	xe_hw_fence_irq_start(q->fence_irq);
 
+	drm_dev_exit(idx);
 	return DRM_GPU_SCHED_STAT_RESET;
 
 sched_enable:
@@ -1434,6 +1441,7 @@ guc_exec_queue_timedout_job(struct drm_sched_job *drm_job)
 	 * some thought, do this in a follow up.
 	 */
 	xe_sched_submission_start(sched);
+	drm_dev_exit(idx);
 	return DRM_GPU_SCHED_STAT_NO_HANG;
 }
 
-- 
2.53.0



