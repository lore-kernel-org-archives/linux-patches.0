Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915088;
	b=NCXXkfON+7LlzNd0TWIxsWfPYDWAPbZ9wvB7h4GPKsG75+2Lkp7vZccJ4yfw5kYZdRev
	 tdWNOeidz7mdVFdDttOs2v7d9npofhNYJWAkA5RckFZItby8nYUWjW8UpI9FbthOkffkz
	 bJ98tjGviuICB61lnx0eCz92y9g4kwfAbWt2yCTU2Sbcui1whg8cyKdS42fjxp92a4TnV
	 hHs5cofXNAmsIn+5XMi0NOGqloHseY93lV9ty5cdXPDdmwqaUZq6x8X9uImi2PboM6nTV
	 PU13sx44iOL9Shw5zeMGE7asLU/OhHin5o7klGJ9FUdTxKk2/fifRS/c+CREIEf3cJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dbDjZMqaJZUrhgRQx+OvTvIamikJo3OFahYF/3Q6kMU=;
	b=CVFJKTF1Im3KJDhfrm/5enVhWULWRHFOa9gtw4OxJBS/45Vs4Fu+1wJE1gQnzqxJoZVp
	 VFJxorrj0hXGSHbchFlTPSkDMc1C/jsKoROCCWrVkFNlzbWD/47DxuGUM/oXcsgKu3z14
	 9yfVGKHzrKRKGX6TRR6E9ItdbNCtJKbf6FO+rdNDSunjnCdyN39s4xsH9Q2kXgGq/qGer
	 CeJh+UXlL0hCDIbMg5/IdAK6Dobm7iWWdK5aiNP8/J46L9Rn0sCgn75Z1XRZURvo1HJSa
	 p1iuzgaIP8ApOaRfBlr/voqspGtztVvZYh6ZtX+VsvW8zyBepsS5EuqC5OLZS3GGNGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLy28OlS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB82606A31A;
	Thu, 10 Dec 2026 15:04:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aLy28OlS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D01401F00A04;
	Thu, 10 Dec 2026 15:04:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915088;
	bh=dbDjZMqaJZUrhgRQx+OvTvIamikJo3OFahYF/3Q6kMU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aLy28OlS3eDFk/4XrkQJb9tqh+JJOGwWGxcnD854Omi2svFQ44m6aTVkObkOl6YOb
	 Yg69Q5dOJQrAjYTY0uyT6V4z0Rsk3ap0Kuh4BrAKSeIdA5/xPcVF0tLv5ftWcbXruG
	 jKE+mfECy3M+ryKR0Ua7wY1ywIZhF379GWp/AD2Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tejun Heo <tj@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 499/592] sched_ext: Fix this_rq() assumptions in dispatch kfuncs
Date: Thu, 10 Dec 2026 14:39:30 +0100
Message-ID: <20261210134044.901185006@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 3dd52416e44a70bc993adb96d2e0d71b9ea21359 ]

Under core scheduling, dispatch runs from within the core-wide pick and can
target a sibling rq, so ops.dispatch() may execute on a CPU different from
the dispatched rq's. Several kfunc paths assumed the two always coincide:

- scx_dsq_move() decided whether an rq lock is held by testing this_rq()'s
  rq flags and lock-danced accordingly. A dispatch for a sibling took the
  unlocked-context branch and acquired the source rq lock on top of the
  already held dispatched rq lock which could deadlock.

- scx_bpf_sub_dispatch() dispatched this_rq() with its stashed
  sub_dispatch_prev, which is NULL when dispatching for a sibling.

- finish_dispatch(), scx_bpf_dsq_reenq() and scx_bpf_dsq_nr_queued()
  resolved SCX_DSQ_LOCAL to this CPU's local DSQ rather than the dispatched
  rq's. The latter two are callable from other rq-locked operations too,
  where SCX_DSQ_LOCAL now likewise resolves to the op's rq. This changes
  behavior also without core scheduling, e.g. for ops.enqueue() running a
  remote wakeup on the waking CPU, and is intended: which CPU happens to
  execute an operation is incidental, the op's rq is what it is operating
  on, and the resolution now matches the insert side where SCX_DSQ_LOCAL
  dispatches land on the task's rq.

Use the rq tracked by scx_locked_rq(), which is set to the dispatched rq
around ops invocations and NULL in unlocked contexts.

Fixes: 4c95380701f5 ("sched/ext: Fold balance_scx() into pick_task_scx()")
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: The bug affects 6.12.y because balance_scx() runs
  balance_one() for SMT sibling rqs under core scheduling since commit
  7b0888b7cc19 ("sched_ext: Implement core-sched support"). Adapted path
  to kernel/sched/ext.c and scx_dispatch_from_dsq(), replaced
  switch_rq_lock() with raw_spin_rq_unlock()/raw_spin_rq_lock(), and
  dropped the scx_bpf_sub_dispatch() and scx_bpf_dsq_reenq() hunks which
  do not exist in 6.12.y. 6.12.y lacks scx_locked_rq(), so resolve the
  dispatched rq from scx_dsp_ctx->rq when SCX_KF_DISPATCH is set
  (balance_one() is its sole caller and always initializes dspc->rq);
  non-dispatch rq-locked ops such as remote-wakeup ops.enqueue() keep
  using this_rq() in scx_bpf_dsq_nr_queued(SCX_DSQ_LOCAL). ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 50 +++++++++++++++++++++++++++-------------------
 1 file changed, 30 insertions(+), 20 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index fc2a77fc06b21..b460a15796d89 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -2756,7 +2756,7 @@ static void finish_dispatch(struct rq *rq, struct task_struct *p,
 
 	BUG_ON(!(p->scx.flags & SCX_TASK_QUEUED));
 
-	dsq = find_dsq_for_dispatch(this_rq(), dsq_id, p);
+	dsq = find_dsq_for_dispatch(rq, dsq_id, p);
 
 	if (dsq->id == SCX_DSQ_LOCAL)
 		dispatch_to_local_dsq(rq, dsq, p, enq_flags);
@@ -6442,9 +6442,8 @@ static bool scx_dispatch_from_dsq(struct bpf_iter_scx_dsq_kern *kit,
 				  u64 enq_flags)
 {
 	struct scx_dispatch_q *src_dsq = kit->dsq, *dst_dsq;
-	struct rq *this_rq, *src_rq, *locked_rq;
+	struct rq *p_rq, *src_rq, *locked_rq;
 	bool dispatched = false;
-	bool in_balance;
 	unsigned long flags;
 
 	/*
@@ -6459,26 +6458,31 @@ static bool scx_dispatch_from_dsq(struct bpf_iter_scx_dsq_kern *kit,
 		return false;
 
 	/*
-	 * Can be called from either ops.dispatch() locking this_rq() or any
-	 * context where no rq lock is held. If latter, lock @p's task_rq which
-	 * we'll likely need anyway.
+	 * Can be called from either ops.dispatch() holding the dispatched rq's
+	 * lock or any context where no rq lock is held. If latter, lock @p's
+	 * task_rq which we'll likely need anyway.
 	 */
 	src_rq = task_rq(p);
 
 	local_irq_save(flags);
-	this_rq = this_rq();
-	in_balance = this_rq->scx.flags & SCX_RQ_IN_BALANCE;
 
-	if (in_balance) {
-		if (this_rq != src_rq) {
-			raw_spin_rq_unlock(this_rq);
+	/*
+	 * Under core scheduling, dispatch can run for a sibling rq, so the
+	 * locked rq is not necessarily this CPU's.
+	 */
+	locked_rq = (current->scx.kf_mask & SCX_KF_DISPATCH) ?
+		    this_cpu_read(scx_dsp_ctx->rq) : NULL;
+
+	if (locked_rq) {
+		if (locked_rq != src_rq) {
+			raw_spin_rq_unlock(locked_rq);
 			raw_spin_rq_lock(src_rq);
 		}
 	} else {
 		raw_spin_rq_lock(src_rq);
 	}
 
-	locked_rq = src_rq;
+	p_rq = src_rq;
 	raw_spin_lock(&src_dsq->lock);
 
 	/*
@@ -6494,7 +6498,7 @@ static bool scx_dispatch_from_dsq(struct bpf_iter_scx_dsq_kern *kit,
 	}
 
 	/* @p is still on $src_dsq and stable, determine the destination */
-	dst_dsq = find_dsq_for_dispatch(this_rq, dsq_id, p);
+	dst_dsq = find_dsq_for_dispatch(locked_rq ?: this_rq(), dsq_id, p);
 
 	/*
 	 * Apply vtime and slice updates before moving so that the new time is
@@ -6507,16 +6511,16 @@ static bool scx_dispatch_from_dsq(struct bpf_iter_scx_dsq_kern *kit,
 		p->scx.slice = kit->slice;
 
 	/* execute move */
-	locked_rq = move_task_between_dsqs(p, enq_flags, src_dsq, dst_dsq);
+	p_rq = move_task_between_dsqs(p, enq_flags, src_dsq, dst_dsq);
 	dispatched = true;
 out:
-	if (in_balance) {
-		if (this_rq != locked_rq) {
-			raw_spin_rq_unlock(locked_rq);
-			raw_spin_rq_lock(this_rq);
+	if (locked_rq) {
+		if (locked_rq != p_rq) {
+			raw_spin_rq_unlock(p_rq);
+			raw_spin_rq_lock(locked_rq);
 		}
 	} else {
-		raw_spin_rq_unlock_irqrestore(locked_rq, flags);
+		raw_spin_rq_unlock_irqrestore(p_rq, flags);
 	}
 
 	kit->cursor.flags &= ~(__SCX_DSQ_ITER_HAS_SLICE |
@@ -6894,6 +6898,9 @@ __bpf_kfunc void scx_bpf_kick_cpu(s32 cpu, u64 flags)
  *
  * Return the number of tasks in the DSQ matching @dsq_id. If not found,
  * -%ENOENT is returned.
+ *
+ * %SCX_DSQ_LOCAL resolves to the local DSQ of the rq being dispatched for in
+ * ops.dispatch(), or the calling CPU's otherwise.
  */
 __bpf_kfunc s32 scx_bpf_dsq_nr_queued(u64 dsq_id)
 {
@@ -6903,7 +6910,10 @@ __bpf_kfunc s32 scx_bpf_dsq_nr_queued(u64 dsq_id)
 	preempt_disable();
 
 	if (dsq_id == SCX_DSQ_LOCAL) {
-		ret = READ_ONCE(this_rq()->scx.local_dsq.nr);
+		struct rq *rq = (current->scx.kf_mask & SCX_KF_DISPATCH) ?
+				this_cpu_read(scx_dsp_ctx->rq) : this_rq();
+
+		ret = READ_ONCE(rq->scx.local_dsq.nr);
 		goto out;
 	} else if ((dsq_id & SCX_DSQ_LOCAL_ON) == SCX_DSQ_LOCAL_ON) {
 		s32 cpu = dsq_id & SCX_DSQ_LOCAL_CPU_MASK;
-- 
2.53.0



