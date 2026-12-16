Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444326;
	b=Ny26rl+X940tZg8qlLXmzFy++baDGnF0/zTnpqaUaYzrbO8Ym+9ubcUO/Ojn6ooASEf6
	 +HrZAkRvRdtGm6azNgA8f+XWSsOH2LA8yrvej6dBomN8kaXm/Ni/lyydQbE3+l5j+dHI7
	 k7vkaXUlc6BsNXzpxDA9UPNVRqDdLSuzhn/yyA9rf3J4NA/lhvi9VcuTLDTSxTw2OCVbj
	 1Qsvc8JtmTNOdA3wkgTMXEq4TS9S2nOEDH3s9BNDgT09a9hbf9k1tIZ9J/mExkKEyIoMD
	 UnOd4Gk2Sp6tSPm9xm5mxc1Oo5RjQakBQ7UhI5EB7k/B67LmmLLuHjB7wZxNghaO9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sZenVBblKNlXHNNvtthRFx9Q+KVNoGC1yq1/rYlayNc=;
	b=RAtPiqdTh8lKMRwFL7Kn4gvS5Z9lbuHAYnm5FQmeDkJnhzecFB+FFSXn1Yw6NJp0/U5k
	 ZkpFFrEFRf6q2hznHRc9Brkd9lzGcQ6AhfUaw9gvRdifINk2CbKKF37E78ZnYLQa83UiB
	 eM917ceQHpcUFOyAkUZCDPomrulQMHNxsEDpm361hm6QxqiR+kRtx5LTLbQXprkNM6NE0
	 BCzcdc9jkhOvQYhqpRQg+Ux6iaZeaMd+xzXHLE5O1UEQhz6nelKMIzYgZOxQqTVTrzPil
	 NQaULmQzL+4seLymbXkapiHCfVemI8M7ClNJtFoMQVbYdXNAZbp3fe/AG8NdQK6k/Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hvUwwiQr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD5C4606A6A5;
	Wed, 16 Dec 2026 18:05:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hvUwwiQr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDFAE1F00936;
	Wed, 16 Dec 2026 18:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444326;
	bh=sZenVBblKNlXHNNvtthRFx9Q+KVNoGC1yq1/rYlayNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hvUwwiQruR9+yuqtL8nt+jsTFKjpct6zs3YIF0NUae4082r/OkCXDyAf7h2IZXq1q
	 w4y4q2lZUUgzFcWfzekmjpD+x6GeXaSsd+ySWWoRl8CK+G8Aue/EuuZzyJis9gqG/6
	 9lbX0bi13pwY9cfs5GXAHaItAQalQYmgRW5zNKWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: [PATCH 6.1 072/540] workqueue: Fix drain_workqueue() missing work items chained across pwqs
Date: Wed, 16 Dec 2026 15:45:29 +0100
Message-ID: <20261216145248.106559520@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted both scans in drain_workqueue() to use the existing inline pool emptiness check. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/workqueue.c | 34 ++++++++++++++++++++++++++--------
 1 file changed, 26 insertions(+), 8 deletions(-)

diff --git a/kernel/workqueue.c b/kernel/workqueue.c
index 70d6e7779c2e6..3723b34c4ec29 100644
--- a/kernel/workqueue.c
+++ b/kernel/workqueue.c
@@ -206,6 +206,7 @@ struct pool_workqueue {
 	int			refcnt;		/* L: reference count */
 	int			nr_in_flight[WORK_NR_COLORS];
 						/* L: nr of in_flight works */
+	unsigned long		nr_started;	/* L: see drain_workqueue() */
 
 	/*
 	 * nr_active management and WORK_STRUCT_INACTIVE:
@@ -2262,6 +2263,7 @@ __acquires(&pool->lock)
 	 */
 	set_work_pool_and_clear_pending(work, pool->id);
 
+	pwq->nr_started++;
 	raw_spin_unlock_irq(&pool->lock);
 
 	lock_map_acquire(&pwq->wq->lockdep_map);
@@ -2965,8 +2967,11 @@ EXPORT_SYMBOL(__flush_workqueue);
  */
 void drain_workqueue(struct workqueue_struct *wq)
 {
+	unsigned long started[2];
 	unsigned int flush_cnt = 0;
 	struct pool_workqueue *pwq;
+	unsigned int pass;
+	bool drained;
 
 	/*
 	 * __queue_work() needs to test whether there are drainers, is much
@@ -2982,16 +2987,29 @@ void drain_workqueue(struct workqueue_struct *wq)
 
 	mutex_lock(&wq->mutex);
 
-	for_each_pwq(pwq, wq) {
-		bool drained;
-
-		raw_spin_lock_irq(&pwq->pool->lock);
-		drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
-		raw_spin_unlock_irq(&pwq->pool->lock);
+	/*
+	 * A pass isn't atomic across pwqs, so a chained work item can land on
+	 * a pwq it already found empty. Anything slipping past the second pass
+	 * needs a work item that was in flight at its pwq's first check, or
+	 * that started between its pwq's two checks. The first makes the first
+	 * pass fail, the second changes nr_started. wq->mutex keeps the set of
+	 * pwqs stable across both passes.
+	 */
+	drained = true;
+	for (pass = 0; pass < ARRAY_SIZE(started) && drained; pass++) {
+		started[pass] = 0;
+		for_each_pwq(pwq, wq) {
+			raw_spin_lock_irq(&pwq->pool->lock);
+			drained = !pwq->nr_active && list_empty(&pwq->inactive_works);
+			started[pass] += pwq->nr_started;
+			raw_spin_unlock_irq(&pwq->pool->lock);
 
-		if (drained)
-			continue;
+			if (!drained)
+				break;
+		}
+	}
 
+	if (!drained || started[0] != started[1]) {
 		if (++flush_cnt == 10 ||
 		    (flush_cnt % 100 == 0 && flush_cnt <= 1000))
 			pr_warn("workqueue %s: %s() isn't complete after %u tries\n",
-- 
2.53.0



