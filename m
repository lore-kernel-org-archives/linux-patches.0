Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433110;
	b=buIOo6EIFlwCctq5ITr3U+G4cHD7XE5+kNV94qpyzJZD2xW17nCeDuckdfkVpMXeOaXW
	 Izw3Yn8C7YPF57s9ZmCJEJUrfVQz9cKAhu340+Y/aNIv2DeruBJoWQOlsT2Hh6SbFvI0a
	 G4AzBANrqrEO6Khp8rS2w1EMtpsXjUDKoGkGO0nCbBhf/UVm0LNK9NNNwgCwTqNomwaUA
	 c0bft49hE9I2T97/3KlRzcxEj1wpYBDRTZzowzQSx6uVRqdmbdJca313qw71bURiQsqmx
	 yOQNNcaueYR0L+W7RVKu67KU/t+OhrpayozdRNz5nrLeiIV0aK9u5jW/t3f2BRJy7/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fZqmHkNqubdzZebNKS3OXXpXiKW4lEOvp2tT9SXhjLc=;
	b=XVN4yvv1K5/WF32dxDhWkWyokOj2mqJkdvRHPmOhDJLlGrzactVHHg+XKMLN4sLDhDHH
	 RoK+yB0G/7JDSm5l6qJbrvIrZqegawNojOND5dz65CFfOYG+xllTZ43po/Z6jzmYQBMrr
	 6NJGoaanaX+dKK6KtSNtDv1gOERiW+XhEX/IAkSZkxiShg9iIaXwZt2PCfCBlQ5wetHx1
	 mjlRTBTgGMPggOIeGC+LF/J9bcAbwylnD+nsS32ry1j2xwxhxX5jjp5raodhi4PmOlesH
	 4oCrUbFSn0OjQhCLjrjSNIXYdmspkXRsAmkANHMIBMa8BfpA4S6PaLlrJuEAy3lZr6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tTuIbI1h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9132606A326;
	Wed, 16 Dec 2026 14:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tTuIbI1h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1608A1F01562;
	Wed, 16 Dec 2026 14:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433110;
	bh=fZqmHkNqubdzZebNKS3OXXpXiKW4lEOvp2tT9SXhjLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tTuIbI1h8yqiCkTWJ674pIJoARhlDxnQy0gBvZ7VBsGCxkdKH5T5pPhC5czC0hOyi
	 AzCY2bg6zhD/3p+KG8bmO9oqXKz6u1eAN7YdOQ0r/qMyX7eQQ3VGfzbG5xi7LwaRqr
	 SlcwyvV/2lrB4WqFiycyZGRDflecLlP2eNod6FJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0089/1124] sched/fair: Avoid transient double accounting for delayed tasks
Date: Wed, 16 Dec 2026 15:37:10 +0100
Message-ID: <20261216145344.865552463@linuxfoundation.org>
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

From: K Prateek Nayak <kprateek.nayak@amd.com>

[ Upstream commit 486c3d06b90240860e99686d29ed9f15637dc314 ]

When a task is delayed, h_nr_runnable is adjusted via set_delayed().

A dequeue of delayed task with DEQUEUE_DELAYED would decrement
cfs_rq->h_nr_runnable again in dequeue_hierarchy() and then correct it
immediately in __dequeue_task() via clear_delayed().

Adding:

   WARN_ON_ONCE(((int)cfs_rq->h_nr_runnable) < 0);

in dequeue_hierarchy() after h_nr_runnable accounting is tripped
reliably during early boot.

Although the cfs_rq->h_nr_runnable accounting is transient, this
incorrect value gets cached in se->runnable_weight and can affect PELT
calculation until the next enqueue / dequeue adjusts the runnable
weight.

Similarly, a task enqueue should never reach enqueue_hierarchy()
for just ENQUEUE_WAKEUP && se->sched_delayed. Wakeup of delayed tasks
must couple ENQUEUE_DELAYED which gets correctly handled in
enqueue_task_fair().

Avoid incorrect accounting in __dequeue_task() and warn for
incorrect wakeup flags if delayed tasks reaches enqueue with just
ENQUEUE_WAKEUP.

Fixes: 85570f10a4c6 ("sched/eevdf: Move to a single runqueue")
Signed-off-by: K Prateek Nayak <kprateek.nayak@amd.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Reviewed-by: Vincent Guittot <vincent.guittot@linaro.org>
Link: https://patch.msgid.link/20261112083447.25603-1-kprateek.nayak@amd.com
Stable-dep-of: 0cc4c16b6375 ("sched/fair: Use the task's cfs_rq for PELT on delayed wakeup")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/fair.c | 57 ++++++++++++++++++++-------------------------
 1 file changed, 25 insertions(+), 32 deletions(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index 2c9dd314771e8..3146e2d00b004 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -6600,19 +6600,8 @@ static __always_inline void return_cfs_rq_runtime(struct cfs_rq *cfs_rq);
 
 static void set_delayed(struct sched_entity *se)
 {
-	/*
-	 * Delayed se of cfs_rq have no tasks queued on them.
-	 * Do not adjust h_nr_runnable since __dequeue_task()
-	 * will account it for blocked tasks.
-	 *
-	 * This check can be removed because when flat pick
-	 * patches get merged as only task can get delayed,
-	 * same for clear_delayed().
-	 */
-	if (!entity_is_task(se)) {
-		se->sched_delayed = 1;
-		return;
-	}
+	/* Only tasks can be delayed. */
+	WARN_ON_ONCE(!entity_is_task(se));
 
 	/*
 	 * Drop a task leaving the runnable set.
@@ -6629,18 +6618,16 @@ static void set_delayed(struct sched_entity *se)
 	}
 }
 
-static void clear_delayed(struct sched_entity *se)
+static void __clear_delayed(struct sched_entity *se)
 {
+	/* Only tasks can be delayed. */
+	WARN_ON_ONCE(!entity_is_task(se));
 	se->sched_delayed = 0;
+}
 
-	/*
-	 * Delayed se of cfs_rq have no tasks queued on them.
-	 * Do not adjust h_nr_runnable since a dequeue has
-	 * already accounted for it or an enqueue of a task
-	 * below it will account for it in enqueue_task_fair().
-	 */
-	if (!entity_is_task(se))
-		return;
+static void clear_delayed(struct sched_entity *se)
+{
+	__clear_delayed(se);
 
 	/*
 	 * Re-add on wake, after sched_delayed is cleared. On a final delayed
@@ -8164,12 +8151,15 @@ requeue_delayed_entity(struct cfs_rq *cfs_rq, struct sched_entity *se)
 static unsigned long enqueue_hierarchy(struct task_struct *p, int flags)
 {
 	unsigned long weight = NICE_0_LOAD;
-	int task_new = !(flags & ENQUEUE_WAKEUP);
 	struct sched_entity *se = &p->se;
 	int h_nr_idle = task_has_idle_policy(p);
 	int h_nr_runnable = 1;
 
-	if (task_new && se->sched_delayed)
+	/*
+	 * Accounted via requeue_delayed_entity() calling
+	 * clear_delayed() when delayed task wakes up.
+	 */
+	if (se->sched_delayed)
 		h_nr_runnable = 0;
 
 	for_each_sched_entity(se) {
@@ -8243,6 +8233,9 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 		return;
 	}
 
+	/* Wakeup of delayed tasks must be handled above. */
+	WARN_ON_ONCE(!task_new && se->sched_delayed);
+
 	/*
 	 * If in_iowait is set, the code below may not trigger any cpufreq
 	 * utilization updates, so do it here explicitly with the IOWAIT flag
@@ -8258,9 +8251,6 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 	if (curr)
 		place_entity(cfs_rq, se, flags);
 
-	if (se->on_rq && se->sched_delayed)
-		requeue_delayed_entity(cfs_rq, se);
-
 	weight = enqueue_hierarchy(p, flags);
 
 	if (!curr) {
@@ -8300,15 +8290,14 @@ enqueue_task_fair(struct rq *rq, struct task_struct *p, int flags)
 static void dequeue_hierarchy(struct task_struct *p, int flags)
 {
 	struct sched_entity *se = &p->se;
-	bool task_sleep = flags & DEQUEUE_SLEEP;
-	bool task_delayed = flags & DEQUEUE_DELAYED;
 	bool task_throttled = flags & DEQUEUE_THROTTLE;
 	int h_nr_runnable = 0;
 	int h_nr_idle = task_has_idle_policy(p);
 	bool dequeue = true;
 
-	if (task_sleep || task_delayed || !se->sched_delayed)
-		h_nr_runnable = 1;
+	/* Already accounted via set_delayed(). */
+	if (se->sched_delayed)
+		h_nr_runnable = 0;
 
 	for_each_sched_entity(se) {
 		struct cfs_rq *cfs_rq = cfs_rq_of(se);
@@ -8398,7 +8387,11 @@ static bool __dequeue_task(struct rq *rq, struct task_struct *p, int flags)
 		rq->next_balance = jiffies;
 
 	if (task_delayed) {
-		clear_delayed(se);
+		/*
+		 * Skip accounting since set_delayed() has already
+		 * adjusted it. Just clear se->sched_delayed.
+		 */
+		__clear_delayed(se);
 
 		WARN_ON_ONCE(!task_sleep);
 		WARN_ON_ONCE(p->on_rq != 1);
-- 
2.53.0



