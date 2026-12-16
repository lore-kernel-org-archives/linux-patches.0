Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442521;
	b=owCUhk7CDRAs66TTZhRjinOydy9mIxCtqfr6zUHApOHJmmRZYiCkCU2DR1do7KYbRpR+
	 mZiScCx8jIT34dNWlEvwJVSh4KRqk4rFPgO6xijuAeGkniiaMqN8TctXtg2JMXgCHDqHM
	 67rUJktBWAOALxWTetwNDcywnrb1T1NFoorycSmFjMl1ZBTjHY8KuOz1AStw1h/9AQjc+
	 eAsl3rjWLL40alHhEKWC7TgDouDuR45XucB1G2EBLBAPWqOXVSFqVaOKptbe/CXgdf4gl
	 qDQG5nkakqr75oRp9fWPQlaneCaRDI1OtppVGQQidrZIJYYH3W0Gw4P1ruVYjpmDk4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aGwF9FXPZeFJeOf3Rvtgui5M1UrThqB9nORtjwlgKBc=;
	b=w66wEodwxk4LaOyDsxwxU6CI50+hNbwLi94qTtajiN25yZAkxHCZvLQ/lNKfC6YzdQ0Z
	 /AudQlaKpJyYm49ZsYZa0jBu3J5LLxsOKWC+WDuDNm89XCuZySUkTz2mBAK3ZyHAOQ/kc
	 BFgz/JHNOrltpps9C9fWEtP1MTZTe0A7Q45i/dyIHmMgzc8EuHL/iH0DMrVlRReMrCGzH
	 IKw1MIT8DQsvB0/sHqrvE39LmWPHGVnq7+U5websvSO48SsezIfzwO84b4p2vOJvGEwU7
	 REyCv/vWI4aZNDxPt/sdX7xyJqaVv6nh8NjsDVcUwb+0rVauu3HGLcTFv7U8PY8SC4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KU0JaODY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D359D606A31D;
	Wed, 16 Dec 2026 17:35:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KU0JaODY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 354E01F00936;
	Wed, 16 Dec 2026 17:35:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442521;
	bh=aGwF9FXPZeFJeOf3Rvtgui5M1UrThqB9nORtjwlgKBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KU0JaODYSlC13+Je9vrnUL0ThZN3kemVSG6AcI979toStaAK4bIr57aXkeP6DYwcA
	 8RJlcygPQ3CRsuAIiPvPFXWWz2ta77g3BfPBAQqrvrsCdNQmv6exOBhoVsKhXVaX6P
	 CCVyRDmLvR8vVyK8fdMBEZLY7zSf0yKlA1N9Nu2M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: [PATCH 6.6 065/631] workqueue: Fix drain_workqueue() missing work items chained across pwqs
Date: Wed, 16 Dec 2026 15:44:01 +0100
Message-ID: <20261216145255.781206266@linuxfoundation.org>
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

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 94ff2d27fafad99c63c02ab4d7e148c37e4eff80 ]

drain_workqueue() flushes the workqueue, then checks each pwq under its
pool's lock and returns once a pass finds every pwq empty. Only chained
queueing is allowed meanwhile, and a chained work item can land on a pwq
other than the one the queueing work item is executing on. The pass misses
it when:

1. The pass finds pwq A empty.
2. A work item executing on pwq B queues a work item on pwq A.
3. The work item on pwq B finishes.
4. The pass finds pwq B empty.

drain_workqueue() returns with the work item on pwq A pending, and
destroy_workqueue() can then trip WARN_ON(pwq_busy()) and leak the
workqueue.

Add pwq->nr_started, which counts the work items a pwq has started
executing, and check the pwqs twice after each flush. The drain is complete
only if both passes find every pwq empty and no work item started in
between. The counter is updated and read under pool->lock, and the queueing
path is not touched.

Verified with reproducers of both shapes: self-requeueing work items on an
unbound workqueue and chained queue_work_on() of another work item on a
per-cpu workqueue.

Fixes: c8efcc258946 ("workqueue: allow chained queueing during destruction")
Cc: stable@vger.kernel.org # v2.6.38+
Link: https://lore.kernel.org/all/CAHk-=wjm3vbiNYsR+aHxmM3KCEgsSWb379ZQbCuZEsN1dhvbKg@mail.gmail.com/
Originally-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: Inlined both scans in drain_workqueue() using the existing emptiness check in place of pwq_is_empty(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 50 ++++++++++++++++++++++++++++++++--------------
 1 file changed, 35 insertions(+), 15 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index e467eb2488e76..8286c30acbe92 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -234,6 +234,7 @@ struct pool_workqueue {
 	int			refcnt;		/* L: reference count */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
+	unsigned long		nr_started;	/* L: see drain_workqueue() */
 
 	/*
 	 * nr_active management and WORK_STRUCT_INACTIVE:
@@ -2625,6 +2626,7 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id);
 
+	pwq->nr_started++;
 	pwq->stats[PWQ_STAT_STARTED]++;
 	raw_spin_unlock_irq(&pool->lock);
 
@@ -3362,8 +3364,10 @@ EXPORT_SYMBOL(__flush_workqueue);
  */
 void drain_workqueue(struct workqueue_struct *wq)
 {
+	unsigned long started[2];
 	unsigned int flush_cnt = 0;
 	struct pool_workqueue *pwq;
+	int pass;
 
 	/*
 	 * __queue_work() needs to test whether there are drainers, is much
@@ -3379,28 +3383,44 @@ void drain_workqueue(struct workqueue_struct *wq)
 
 	mutex_lock(&wq->mutex);
 
-	for_each_pwq(pwq, wq) {
-		bool drained;
-
-		raw_spin_lock_irq(&pwq->pool->lock);
-		drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
-		raw_spin_unlock_irq(&pwq->pool->lock);
-
-		if (drained)
-			continue;
+	/*
+	 * A pass isn't atomic across pwqs, so a chained work item can land on
+	 * a pwq it already found empty. Anything slipping past the second pass
+	 * needs a work item that was in flight at its pwq's first check, or
+	 * that started between its pwq's two checks. The first makes the first
+	 * pass fail, the second changes nr_started. wq->mutex keeps the set of
+	 * pwqs stable across both passes.
+	 */
+	for (pass = 0; pass < 2; pass++) {
+		started[pass] = 0;
+		for_each_pwq(pwq, wq) {
+			bool drained;
 
-		if (++flush_cnt == 10 ||
-		    (flush_cnt % 100 == 0 && flush_cnt <= 1000))
-			pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
-				wq->name, __func__, flush_cnt);
+			raw_spin_lock_irq(&pwq->pool->lock);
+			drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
+			started[pass] += pwq->nr_started;
+			raw_spin_unlock_irq(&pwq->pool->lock);
 
-		mutex_unlock(&wq->mutex);
-		goto reflush;
+			if (!drained)
+				goto busy;
+		}
 	}
 
+	if (started[0] != started[1])
+		goto busy;
+
 	if (!--wq->nr_drainers)
 		wq->flags &= ~__WQ_DRAINING;
 	mutex_unlock(&wq->mutex);
+	return;
+
+busy:
+	if (++flush_cnt == 10 || (flush_cnt % 100 == 0 && flush_cnt <= 1000))
+		pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
+			wq->name, __func__, flush_cnt);
+
+	mutex_unlock(&wq->mutex);
+	goto reflush;
 }
 EXPORT_SYMBOL_GPL(drain_workqueue);
 
-- 
2.53.0



