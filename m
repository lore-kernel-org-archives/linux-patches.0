Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913307;
	b=1MGQrHPOoGKBf+LlC0P2118v/7VOhOyWLL9ha/+08lkePwx9ldpICAhgehNY7s6V9wQc
	 6kWEhjwKoX3vT2Zj1q+LvjMP7PFgBMLPkCjCn4otEk2RKyN09BSDs01vxYq8YLcJh0q3l
	 Av8HiFZAmIAAMj/if7EEkv9wO3xS+fj9p91oI2uegqsmooXSdW4+LZUHW/ob0WphAs2nm
	 JUSf/8v0LcmtfKi0tFsr+K3i70xUiec/xI1OR7ImUdro8HZzq9QLNECNnVIs0M5eyqcMo
	 uyFsm6qWbnSYDHXaEYM4tvuJo5TS4NKT2WzBDBb4IVz8J0kmzZaDLeH249w10A1bi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=chyS3KhfwYmaCFzPSlylNzL6SoxmjA+JbvkZzi5tyhs=;
	b=bm/xKAH+Su7rdAKkiIphmuxvXhqmjXCYpsxqER3msevAS29eL2U+OWDJe6Blm8NPm2sJ
	 MRWF5JGfzkWyZKD7r+yyJmk2stjA1ORv0vwTShXdWtvdq7nrs1/gHTtIK3vNnuMsMgU3s
	 GjWIufECpmMz5uFLySPR7AZBEOx8tup6GOixE4aXByUEcsmQI/9uN63z1AcBGGMFJWb/D
	 +UN6UcwJjqOoZwFsmX5c2i2viUEsqvpyq7kIKZYPOUWpfLEKXZd0YZ5XbklzM68u4Nfpy
	 TuVYqjWNsprEDGkbpGCITy1nk/ioOYHZmKnUOiy3ULEAjkA2S9J3XcNnEA96NdkD2ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5YgMP5x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF0B4606A31D;
	Thu, 10 Dec 2026 14:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q5YgMP5x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 419F21F00936;
	Thu, 10 Dec 2026 14:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913307;
	bh=chyS3KhfwYmaCFzPSlylNzL6SoxmjA+JbvkZzi5tyhs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q5YgMP5xru9Jc2zQnEgnLKV/kAenhdkEzoVaDq+vVIQnV8huOw91rajXB7BTqAv9N
	 KZz1fOCJ6rJJ/BTxpa2lT+x/AHn5u4tS39mPqeVW6Jn4HFKaf9s2tzuOVXJqPMipLc
	 x/4ccUX0A/55hkHHOZAhRALVF7ebdo/rPh5ynlDw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 451/588] sched_ext: Preserve rq tracking across local DSQ dispatch
Date: Thu, 10 Dec 2026 14:38:43 +0100
Message-ID: <20261210134043.388118189@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Andrea Righi <arighi@nvidia.com>

[ Upstream commit 18d62044cda7a2b40f59d910659c0b0d6accad37 ]

dispatch_to_local_dsq() can run from scx_bpf_dsq_move_to_local() while
ops.dispatch() has recorded the current rq. Moving a task to a local DSQ
may switch to the source or destination rq before synchronously invoking
ops.dequeue() through the following path:

  SCX_CALL_OP(dispatch, rq)
    ops.dispatch()
      scx_bpf_dsq_move_to_local()
        scx_flush_dispatch_buf()
          finish_dispatch()
            dispatch_to_local_dsq()
              scx_dispatch_enqueue()
                local_dsq_post_enq()
                  call_task_dequeue()
                    SCX_CALL_OP_TASK(dequeue, locked_rq, ...)

The nested callback saves the recorded rq and restores it on return. If
the rq tracking does not follow the lock switch, update_locked_rq() can
trigger the following lockdep assertion while restoring an rq which is
no longer held:

  WARNING: kernel/sched/sched.h:1641 at call_task_dequeue+0x160/0x170
  Call Trace:
    scx_dispatch_enqueue+0x2b0/0x460
    dispatch_to_local_dsq+0x138/0x230
    scx_flush_dispatch_buf+0x1af/0x220
    scx_bpf_dsq_move_to_local___v2+0xe2/0x1c0
    bpf__sched_ext_ops_dispatch+0x4b/0xa7
    do_pick_task_scx+0x3b6/0x910
    __pick_next_task+0x105/0x1f0
    __schedule+0x3e7/0x1980

Introduce switch_rq_lock() to update the tracking state together with
each rq lock handoff. Use it in dispatch_to_local_dsq(),
move_remote_task_to_local_dsq() and the in-balance paths of
scx_dsq_move(), ensuring that scx_locked_rq() consistently refers to the
rq whose lock is actually held throughout the lock dance.

Fixes: 7fb39e4eb4c3 ("sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP")
Cc: stable@vger.kernel.org # 7.1+
Signed-off-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ jpiecuch: Adapted path to kernel/sched/ext.c and placed switch_rq_lock()
  after update_locked_rq(). Needed on 6.18.y alongside commit 7fb39e4eb4c3
  ("sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP") so
  restoring the saved rq on exit from nested ops.core_sched_before() does
  not trigger lockdep_assert_rq_held() after a remote SCX_DSQ_LOCAL_ON
  lock switch. ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 36 ++++++++++++++++++++----------------
 1 file changed, 20 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 1e4cbe9d82ad7..031fa419ce4ba 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -261,6 +261,18 @@ static inline void update_locked_rq(struct rq *rq)
 	__this_cpu_write(scx_locked_rq_state, rq);
 }
 
+static void switch_rq_lock(struct rq *from, struct rq *to)
+{
+	bool tracked = scx_locked_rq() == from;
+
+	if (tracked)
+		update_locked_rq(NULL);
+	raw_spin_rq_unlock(from);
+	raw_spin_rq_lock(to);
+	if (tracked)
+		update_locked_rq(to);
+}
+
 /*
  * SCX ops can nest (e.g. ops.core_sched_before() via sched_core_enqueue()
  * during ops.dispatch()) - the inner call must not clobber the outer's
@@ -1610,8 +1622,7 @@ static void move_remote_task_to_local_dsq(struct task_struct *p, u64 enq_flags,
 	set_task_cpu(p, cpu_of(dst_rq));
 	p->scx.sticky_cpu = cpu_of(dst_rq);
 
-	raw_spin_rq_unlock(src_rq);
-	raw_spin_rq_lock(dst_rq);
+	switch_rq_lock(src_rq, dst_rq);
 
 	/*
 	 * We want to pass scx-specific enq_flags but activate_task() will
@@ -1967,9 +1978,8 @@ static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
 
 	/* switch to @src_rq lock */
 	if (locked_rq != src_rq) {
-		raw_spin_rq_unlock(locked_rq);
+		switch_rq_lock(locked_rq, src_rq);
 		locked_rq = src_rq;
-		raw_spin_rq_lock(src_rq);
 	}
 
 	/* task_rq couldn't have changed if we're still the holding cpu */
@@ -1997,10 +2007,8 @@ static void dispatch_to_local_dsq(struct scx_sched *sch, struct rq *rq,
 	}
 
 	/* switch back to @rq lock */
-	if (locked_rq != rq) {
-		raw_spin_rq_unlock(locked_rq);
-		raw_spin_rq_lock(rq);
-	}
+	if (locked_rq != rq)
+		switch_rq_lock(locked_rq, rq);
 }
 
 /**
@@ -5841,10 +5849,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	in_balance = this_rq->scx.flags & SCX_RQ_IN_BALANCE;
 
 	if (in_balance) {
-		if (this_rq != src_rq) {
-			raw_spin_rq_unlock(this_rq);
-			raw_spin_rq_lock(src_rq);
-		}
+		if (this_rq != src_rq)
+			switch_rq_lock(this_rq, src_rq);
 	} else {
 		raw_spin_rq_lock(src_rq);
 	}
@@ -5889,10 +5895,8 @@ static bool scx_dsq_move(struct bpf_iter_scx_dsq_kern *kit,
 	dispatched = true;
 out:
 	if (in_balance) {
-		if (this_rq != locked_rq) {
-			raw_spin_rq_unlock(locked_rq);
-			raw_spin_rq_lock(this_rq);
-		}
+		if (this_rq != locked_rq)
+			switch_rq_lock(locked_rq, this_rq);
 	} else {
 		raw_spin_rq_unlock_irqrestore(locked_rq, flags);
 	}
-- 
2.53.0



