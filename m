Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433288;
	b=hJ7ycEgUe+tusCO28/csgQErR/OSsyqG4h4zNJXXN/9+kYsfXxP19OzBeRGPLEjGM/6g
	 bvtIeRHaeopp5TpyLWyJq7vlUivXLWzzXWJQ20HKRggf9NJBGKKWKDdY7ni6AtTG7FgUc
	 IbgLuQFg5lFPbeoL8WNDmDgREDJqz04W6fQ1Cimc2YYagdVbvyFk8rBrvtDBeOuy1rNV8
	 E5UQmCgbfzLSqwRoOgkmojG8cT1IxYTrADYrb3K6P/8UMGCWAEtdOyyPY87FEyrBKTGCZ
	 vjnSQ5+y6IZVBHdYLcyOrQZ1o6joThDECI/Ge/VDjNlDAnSjGT5nC5F/h3a6X8OgoDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GtC4BoN6SoAAocYu8/zYE89GYxvNz5PbGwKYeY+pJCw=;
	b=HyiQ1yVHaFf5kJUMiflXEHDRwb3i3DE/mbHjdOaeoSptGhwxPmcLmpyjQTQQOmqvgDr+
	 YFUmzTrFtO3MRsXbB51dIed1nLV/G3QEMCLvvjh3zj7mHdIcjhstasE5eZgAXINfYgpbQ
	 DWG2DmKUFX85Led+W1+x/oUo3roxIfw7jfbcmSlzArLQ0b7TK1O4JnpiI0X9gZCTm2uYd
	 9GXTnc9hwrJTOowKy9dUKgTLyruCgmtX0mh6A2K+fDgHzPdSVhFi4GyOzoCn+dSUd+3hh
	 go1dgIv0dFMNwzpuUAPsHMAQ8pyRFEd3UyiTFZ8+Q66UhR0OzbCTfTfFHoHB1DE45vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TEADsrZT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE2F606A31D;
	Wed, 16 Dec 2026 15:01:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TEADsrZT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 386D41F00936;
	Wed, 16 Dec 2026 15:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433287;
	bh=GtC4BoN6SoAAocYu8/zYE89GYxvNz5PbGwKYeY+pJCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TEADsrZTJrI6axScxUsjlKLDCOdZVX5PI1ELuA/zfyEcwV5fqEq39vhFyF2hUVP/u
	 +47zRF+K5vGGoK9fuN8MC1qtt+5/VZ/jRaMxL79Xon1hrPaDoQn95teJHV++UMVFfQ
	 C9Plj1qHbMOqHBlzXkAnSieUG4/DcTVlE03pKFaY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tomasz Lis <tomasz.lis@intel.com>,
	Adam Miszczak <adam.miszczak@linux.intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0150/1124] drm/xe: Delay preempt fence retries during VF migration recovery
Date: Wed, 16 Dec 2026 15:38:11 +0100
Message-ID: <20261216145346.339427678@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tomasz Lis <tomasz.lis@intel.com>

[ Upstream commit 4001f16b511d6618e544fc004ba2b393c50082d8 ]

While VF post-migration recovery is pending, the queue suspend wait in
guc_exec_queue_wait_suspend_done() returns -EAGAIN immediately.
preempt_fence_work_func() then requeues itself on the ordered preempt
fence workqueue with no delay, so it spins for the whole recovery.

This keeps a worker busy at 100% for the duration of the recovery.
On a VM with few vCPUs, this competes with the recovery worker for
CPU and makes the recovery take several times longer than it should.

Make the preempt fence work a delayed work and requeue it with a 100 ms
delay on -EAGAIN. The first run is still queued with no delay, so the
normal preemption path is unchanged.

The 100 ms is enough to perform recovery in typical operation, that is
other than stress testing. During stress tests with many active exec
queues, the recovery can take longer - however, even then, repeating
the immediately exiting worker few times should not have measurable
influence on the migration recovery duration.

Signed-off-by: Tomasz Lis <tomasz.lis@intel.com>
Tested-by: Adam Miszczak <adam.miszczak@linux.intel.com>
Fixes: a4dae94aad6a ("drm/xe/vf: Wakeup in GuC backend on VF post migration recovery")
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Link: https://patch.msgid.link/20261201163329.2766164-1-tomasz.lis@intel.com
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
(cherry picked from commit cdf839f7c5fc3c6279f17673d1d3a9101babeda8)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_preempt_fence.c       | 19 ++++++++++++++-----
 drivers/gpu/drm/xe/xe_preempt_fence_types.h |  4 ++--
 2 files changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_preempt_fence.c b/drivers/gpu/drm/xe/xe_preempt_fence.c
index 4aa570fe745d3..40a0f882978b0 100644
--- a/drivers/gpu/drm/xe/xe_preempt_fence.c
+++ b/drivers/gpu/drm/xe/xe_preempt_fence.c
@@ -12,11 +12,14 @@
 #include "xe_guc_exec_queue_types.h"
 #include "xe_vm.h"
 
+/* Delay between retries while the suspend wait can't complete (VF recovery) */
+#define PREEMPT_FENCE_RETRY_DELAY_MS	100
+
 static void preempt_fence_work_func(struct work_struct *w)
 {
 	bool cookie = dma_fence_begin_signalling();
 	struct xe_preempt_fence *pfence =
-		container_of(w, typeof(*pfence), preempt_work);
+		container_of(to_delayed_work(w), typeof(*pfence), preempt_work);
 	struct xe_exec_queue *q = pfence->q;
 
 	if (pfence->error) {
@@ -27,8 +30,14 @@ static void preempt_fence_work_func(struct work_struct *w)
 		if (err == -EAGAIN) {
 			xe_gt_dbg(q->gt, "PREEMPT FENCE RETRY guc_id=%d",
 				  q->guc->id);
-			queue_work(q->vm->xe->preempt_fence_wq,
-				   &pfence->preempt_work);
+			/*
+			 * Don't retry back to back: we get EAGAIN immediately
+			 * while VF recovery is pending, so an immediate requeue
+			 * would spin the ordered wq and could starve the recovery.
+			 */
+			queue_delayed_work(q->vm->xe->preempt_fence_wq,
+					   &pfence->preempt_work,
+					   msecs_to_jiffies(PREEMPT_FENCE_RETRY_DELAY_MS));
 			dma_fence_end_signalling(cookie);
 			return;
 		}
@@ -81,7 +90,7 @@ static bool preempt_fence_enable_signaling(struct dma_fence *fence)
 	 */
 	if (!pfence->error)
 		WRITE_ONCE(q->lr.suspended, true);
-	queue_work(q->vm->xe->preempt_fence_wq, &pfence->preempt_work);
+	queue_delayed_work(q->vm->xe->preempt_fence_wq, &pfence->preempt_work, 0);
 	return true;
 }
 
@@ -113,7 +122,7 @@ struct xe_preempt_fence *xe_preempt_fence_alloc(void)
 		return ERR_PTR(-ENOMEM);
 
 	INIT_LIST_HEAD(&pfence->link);
-	INIT_WORK(&pfence->preempt_work, preempt_fence_work_func);
+	INIT_DELAYED_WORK(&pfence->preempt_work, preempt_fence_work_func);
 
 	return pfence;
 }
diff --git a/drivers/gpu/drm/xe/xe_preempt_fence_types.h b/drivers/gpu/drm/xe/xe_preempt_fence_types.h
index ac125c697a410..fb24dc39720aa 100644
--- a/drivers/gpu/drm/xe/xe_preempt_fence_types.h
+++ b/drivers/gpu/drm/xe/xe_preempt_fence_types.h
@@ -23,8 +23,8 @@ struct xe_preempt_fence {
 	struct list_head link;
 	/** @q: exec queue for this preempt fence */
 	struct xe_exec_queue *q;
-	/** @preempt_work: work struct which issues preemption */
-	struct work_struct preempt_work;
+	/** @preempt_work: work which issues preemption, delayed on retry */
+	struct delayed_work preempt_work;
 	/** @lock: dma-fence fence lock */
 	spinlock_t lock;
 	/** @error: preempt fence is in error state */
-- 
2.53.0



