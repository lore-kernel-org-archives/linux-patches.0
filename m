Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911387;
	b=eS8SPhfFlZVR5dvlUFdVNNgriDYLkZKd6yVUTGZdp8rkNBLM6UVfT5VU8XAdVRePBMmp
	 8jog5KfYfa7HnwD/DEKJwpMeD2oycDAoKsW23UVCiV1mFQDkTxDtdRDdFWmJMSHLWZA6k
	 Q3vLwAzXmR5jQ7L9k/oMD66eiAcx7+sw3mZW+E+Sf93qT44r9YuxOXk/MqaoiNcw7D00O
	 geJtdwEGG1NZeQJeIyiuvSarO7WM6dtGaCadvk3OwuD6ZCQsSfrO8xwIPz7CSxSXtyxup
	 omjiA8diQjpK25fU1pbXXslJVWI34pcskhdMyDQAlj2I+hAgsG8JNSvTRZjaoyE0DLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911387;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=50gonPx7r4aH/b1pz5mR9Gf9jFNNE9cRU9AwY1BrJ1s=;
	b=CF3MefafVuOuit8iSt+098/adotVzp09uRs4KE5HRQCyq6oZPA4jklvKHlejrJEOeKQf
	 32BRHW9ZTuZb0swwVamEIuX06NHBpuGwHxRw7PI2vKPf7DDdrBWl80o4jI+6hwMIbI8Cn
	 ogZr1nfhQc9YGql+sqhIIt0ACI1TfcUjkQ9+1MFx7CYL/p3pPDjIe62OfoEGprmQbu07p
	 +YrsuUUSogX5FuNkFu++QvTX9mNg4j9BHLSh9nWxPDr3AaQhJZ++oeWzwAVhcvIfwjW+g
	 Vir62UzsrP59TP3A0f2P1tiRBbd4zvMbly+00r4yHdhDo5XmYf9x/f+VS11EYq3zvkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ca0nIOa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C02606A339;
	Thu, 10 Dec 2026 14:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ca0nIOa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1609B1F00A1C;
	Thu, 10 Dec 2026 14:03:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911387;
	bh=50gonPx7r4aH/b1pz5mR9Gf9jFNNE9cRU9AwY1BrJ1s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0ca0nIOaic7TfVgP5KomSx8FLvBEmlo+RMhc/vsK9cxrj6zYdii/kfsQvLWbwwUGL
	 wwGLpuimZBLxHX2V80jtDZ5y+lBtLRDvqGyBsVtQd9Qp6J4/HwnLEFp3/e/aMKZgMr
	 eqTtrz8co1HpZxGqvSJVSr5Gwae8FlyPp8kEr4Eo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Tejun Heo <tj@kernel.org>
Subject: [PATCH 7.3 446/509] sched_ext: Dont skip NONE tasks in sched_ext_dead()
Date: Thu, 10 Dec 2026 14:39:53 +0100
Message-ID: <20261210134035.162297787@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit e43576b42064a7ba6e706027ce08840ce1851df1 upstream.

sched_ext_dead() leaves p->scx.sched set if the task was punted by
scx_fail_parent(), which leads to a use-after-free of the parent sched.

Tasks hold no reference on their sched, so p->scx.sched has to be
cleared before the sched is freed. sched_ext_dead() doesn't do that
for a task at SCX_TASK_NONE, and scx_punt_task() leaves a live task at
NONE with p->scx.sched set:

    scx_sub_disable(sub)
      __scx_init_task(parent) fails
      scx_fail_parent()
        scx_punt_task(parent, p)      NONE, p->scx.sched = parent
    sched_ext_dead(p)
      list_del_init()                 p is off scx_tasks
      state is NONE                   p->scx.sched stays
    scx_root_disable(parent)
      scx_task_iter_next_locked()     doesn't visit p
    scx_sched_free_rcu_work()
      kfree(parent)
    scx_bpf_select_cpu_and(p)         a new root has a sub-sched
      scx_error(p->scx.sched)

sched_ext_dead() also reads the state without the rq lock, so it can
race with scx_rehome_task(), which transiently goes through NONE:

    scx_sub_disable(sub)              sched_ext_dead(p)
    ====================              =================
    task_rq_lock(p)
    scx_rehome_task(parent, p)
      scx_disable_and_exit_task()
        state = NONE
                                      state is NONE, skip
      p->scx.sched = parent

The fix used here is to drop the skip, so that every dead task is taken
off its sched and marked SCX_TASK_DEAD. The fast path for SCX_DISABLED
is from Andrea Righi.

Fixes: 337ec00b1d9c ("sched_ext: Implement cgroup sub-sched enabling and disabling")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Chris Mason <mason@kernel.org>
[tj: Converted the rq locking to scoped_guard(task_rq_lock).]
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext/ext.c |   26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -915,8 +915,9 @@ struct task_struct *scx_task_iter_next_l
 		 * cgroup_task_dead() removes the dead tasks from cset->tasks
 		 * after sched_ext_dead() and cgroup iteration may see tasks
 		 * which already finished sched_ext_dead(). %SCX_TASK_DEAD is
-		 * set by sched_ext_dead() under @p's rq lock. Test it to
-		 * avoid visiting tasks which are already dead from SCX POV.
+		 * set by sched_ext_dead() under @p's rq lock, or under
+		 * scx_tasks_lock while disabled. Test it to avoid visiting
+		 * tasks which are already dead from SCX POV.
 		 */
 		if (scx_get_task_state(p) == SCX_TASK_DEAD) {
 			__scx_task_iter_rq_unlock(iter);
@@ -4457,6 +4458,16 @@ void sched_ext_dead(struct task_struct *
 			rhashtable_remove_fast(&scx_tid_hash,
 					       &p->scx.tid_hash_node,
 					       scx_tid_hash_params);
+
+		/*
+		 * If disabled, @p is %NONE with no sched and, being off
+		 * scx_tasks, can't be picked up by a racing root enable. Skip
+		 * the rq lock.
+		 */
+		if (scx_enable_state() == SCX_DISABLED) {
+			scx_set_task_state(p, SCX_TASK_DEAD);
+			return;
+		}
 	}
 
 	/*
@@ -4464,23 +4475,16 @@ void sched_ext_dead(struct task_struct *
 	 * ENABLED transitions can't race us. Disable ops for @p.
 	 *
 	 * %SCX_TASK_DEAD synchronizes against cgroup task iteration - see
-	 * scx_task_iter_next_locked(). NONE tasks need no marking: cgroup
-	 * iteration is only used from sub-sched paths, which require root
-	 * enabled. Root enable transitions every live task to at least READY.
+	 * scx_task_iter_next_locked().
 	 *
 	 * %INIT_BEGIN means ops.init_task() is running for @p. Don't call
 	 * into ops; transition to %DEAD so the post-init recheck unwinds
 	 * via scx_sub_init_cancel_task().
 	 */
-	if (scx_get_task_state(p) != SCX_TASK_NONE) {
-		struct rq_flags rf;
-		struct rq *rq;
-
-		rq = task_rq_lock(p, &rf);
+	scoped_guard(task_rq_lock, p) {
 		if (scx_get_task_state(p) != SCX_TASK_INIT_BEGIN)
 			scx_disable_and_exit_task(scx_task_sched(p), p);
 		scx_set_task_state(p, SCX_TASK_DEAD);
-		task_rq_unlock(rq, p, &rf);
 	}
 }
 


