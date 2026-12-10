Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913305;
	b=J7u516NvFvQLmDJ0tm5yu+ot/iZl3sV/xOWCQVPkjXJxX1ktYrBQr9q7fGm29fZtHekv
	 FmX0ABGzVVBpqhIfQtmPD5zO26GImdX5WbNA+zNvUWiy5FOSs40Isgp6110z5wqnYboj9
	 mV1/QsGfr0gqy3lPpA4V00J2OgB2kUnQzKg4zmFBQoUBa8viNV2IEYjQFXT4qSH4zLkGv
	 zqtROegbBZfDYZmCSqT7L5d5CzEqpKuxLtx0KuY2k+Ki1OGUXL66zUR7zl5lRLD7F+zU3
	 //c52OzSg86DhaPGxHsQuqr3TBshgHSQIHq16wlqdDj8pExkfdF4BML1LNp3aPz8fKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913305;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s2yDklzaQ0CH5b6twLSFpvp6JHj6PowV1GDarAmfJjQ=;
	b=iDeIDZ9XJ5gNWvnrP2J1OmbsUayc3Y0polmon3AZbTgM9RmAvze7HApSn0/cBTBS1ogZ
	 vRkelsGpEtlpNHQwGB3yZPBXcyKASk4oPIabNUds1kiekqWZjUGoLDcDPCSAyGw3Y8MyF
	 zh2WW36pazaoAVy7JcEliakPNCBWDUCnXzHxuk1z9sx96BjnL4c5wkG8s9XqsIKHBJ2rG
	 +l+JGCQqkG3B5KLZPDrnYfa8T3dvF6xWMFN7y7YHm0xZGDq01wlnNU8/c+Fu5kVQUS1VF
	 p4KGEYx1XTwgtDrs0qz+qXIeokc0Pe63ZV9QPBqzbM2YE9jYiFIHVg0k0AMCYHs1h4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DHP4CD0M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 755FB606A32E;
	Thu, 10 Dec 2026 14:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DHP4CD0M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788571F0092B;
	Thu, 10 Dec 2026 14:35:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913305;
	bh=s2yDklzaQ0CH5b6twLSFpvp6JHj6PowV1GDarAmfJjQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DHP4CD0MEBNh+PnQPa2IaXaW4QifOLza+vN8HzaOrTQ4TiASxIMkhiqnYcNCTEEbo
	 9EU9eh0zSNNSzhwfRpH7RKL+zgxaMkofwSJlO2192gwP7QNDcJT+pAxxn2UpaiOkPc
	 QdCIlfl9D9npiGdGWuKbFaU1re5MxUrPYlyRr4GQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <clm@meta.com>,
	Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>,
	Kuba Piecuch <jpiecuch@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 450/588] sched_ext: Save and restore scx_locked_rq across SCX_CALL_OP
Date: Thu, 10 Dec 2026 14:38:42 +0100
Message-ID: <20261210134043.364018862@linuxfoundation.org>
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

From: Tejun Heo <tj@kernel.org>

[ Upstream commit 7fb39e4eb4c3db52e4707a6a1cd45362f7e803f5 ]

SCX_CALL_OP{,_RET}() unconditionally clears scx_locked_rq_state to NULL on
exit. Correct at the top level, but ops can recurse via
scx_bpf_sub_dispatch(): a parent's ops.dispatch calls the helper, which
invokes the child's ops.dispatch under another SCX_CALL_OP. When the inner
call returns, the NULL clobbers the outer's state. The parent's BPF then
calls kfuncs like scx_bpf_cpuperf_set() which read scx_locked_rq()==NULL and
re-acquire the already-held rq.

Snapshot scx_locked_rq_state on entry and restore on exit. Rename the rq
parameter to locked_rq across all SCX_CALL_OP* macros so the snapshot local
can be typed as 'struct rq *' without colliding with the parameter token in
the expansion. SCX_CALL_OP_TASK{,_RET}() and SCX_CALL_OP_2TASKS_RET() funnel
through the two base macros and inherit the fix.

Fixes: 4f8b122848db ("sched_ext: Add basic building blocks for nested sub-scheduler dispatching")
Reported-by: Chris Mason <clm@meta.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
[ jpiecuch: Needed on 6.18.y as a prerequisite for commit 3dd52416e44a
  ("sched_ext: Fix this_rq() assumptions in dispatch kfuncs") because
  ops.core_sched_before() can nest inside ops.dispatch() via
  move_remote_task_to_local_dsq() -> activate_task() ->
  sched_core_enqueue() -> scx_prio_less(). Adapted SCX_CALL_OP*() macros in
  kernel/sched/ext.c while keeping the 6.18.y mask parameter and
  scx_kf_allow()/scx_kf_disallow() checks, and updated the comment to cite
  ops.core_sched_before() instead of scx_bpf_sub_dispatch(). ]

Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/sched/ext.c | 44 ++++++++++++++++++++++++++++----------------
 1 file changed, 28 insertions(+), 16 deletions(-)

diff --git a/kernel/sched/ext.c b/kernel/sched/ext.c
index 5856ae05d7322..1e4cbe9d82ad7 100644
--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -261,10 +261,19 @@ static inline void update_locked_rq(struct rq *rq)
 	__this_cpu_write(scx_locked_rq_state, rq);
 }
 
-#define SCX_CALL_OP(sch, mask, op, rq, args...)					\
+/*
+ * SCX ops can nest (e.g. ops.core_sched_before() via sched_core_enqueue()
+ * during ops.dispatch()) - the inner call must not clobber the outer's
+ * scx_locked_rq_state. Save it on entry, restore on exit.
+ */
+#define SCX_CALL_OP(sch, mask, op, locked_rq, args...)				\
 do {										\
-	if (rq)									\
-		update_locked_rq(rq);						\
+	struct rq *__prev_locked_rq;						\
+										\
+	if (locked_rq) {							\
+		__prev_locked_rq = scx_locked_rq();				\
+		update_locked_rq(locked_rq);					\
+	}									\
 	if (mask) {								\
 		scx_kf_allow(mask);						\
 		(sch)->ops.op(args);						\
@@ -272,16 +281,19 @@ do {										\
 	} else {								\
 		(sch)->ops.op(args);						\
 	}									\
-	if (rq)									\
-		update_locked_rq(NULL);						\
+	if (locked_rq)								\
+		update_locked_rq(__prev_locked_rq);				\
 } while (0)
 
-#define SCX_CALL_OP_RET(sch, mask, op, rq, args...)				\
+#define SCX_CALL_OP_RET(sch, mask, op, locked_rq, args...)			\
 ({										\
+	struct rq *__prev_locked_rq;						\
 	__typeof__((sch)->ops.op(args)) __ret;					\
 										\
-	if (rq)									\
-		update_locked_rq(rq);						\
+	if (locked_rq) {							\
+		__prev_locked_rq = scx_locked_rq();				\
+		update_locked_rq(locked_rq);					\
+	}									\
 	if (mask) {								\
 		scx_kf_allow(mask);						\
 		__ret = (sch)->ops.op(args);					\
@@ -289,8 +301,8 @@ do {										\
 	} else {								\
 		__ret = (sch)->ops.op(args);					\
 	}									\
-	if (rq)									\
-		update_locked_rq(NULL);						\
+	if (locked_rq)								\
+		update_locked_rq(__prev_locked_rq);				\
 	__ret;									\
 })
 
@@ -305,31 +317,31 @@ do {										\
  * scx_kf_allowed_on_arg_tasks() to test whether the invocation is allowed on
  * the specific task.
  */
-#define SCX_CALL_OP_TASK(sch, mask, op, rq, task, args...)			\
+#define SCX_CALL_OP_TASK(sch, mask, op, locked_rq, task, args...)		\
 do {										\
 	BUILD_BUG_ON((mask) & ~__SCX_KF_TERMINAL);				\
 	current->scx.kf_tasks[0] = task;					\
-	SCX_CALL_OP((sch), mask, op, rq, task, ##args);				\
+	SCX_CALL_OP((sch), mask, op, locked_rq, task, ##args);			\
 	current->scx.kf_tasks[0] = NULL;					\
 } while (0)
 
-#define SCX_CALL_OP_TASK_RET(sch, mask, op, rq, task, args...)			\
+#define SCX_CALL_OP_TASK_RET(sch, mask, op, locked_rq, task, args...)		\
 ({										\
 	__typeof__((sch)->ops.op(task, ##args)) __ret;				\
 	BUILD_BUG_ON((mask) & ~__SCX_KF_TERMINAL);				\
 	current->scx.kf_tasks[0] = task;					\
-	__ret = SCX_CALL_OP_RET((sch), mask, op, rq, task, ##args);		\
+	__ret = SCX_CALL_OP_RET((sch), mask, op, locked_rq, task, ##args);	\
 	current->scx.kf_tasks[0] = NULL;					\
 	__ret;									\
 })
 
-#define SCX_CALL_OP_2TASKS_RET(sch, mask, op, rq, task0, task1, args...)	\
+#define SCX_CALL_OP_2TASKS_RET(sch, mask, op, locked_rq, task0, task1, args...)	\
 ({										\
 	__typeof__((sch)->ops.op(task0, task1, ##args)) __ret;			\
 	BUILD_BUG_ON((mask) & ~__SCX_KF_TERMINAL);				\
 	current->scx.kf_tasks[0] = task0;					\
 	current->scx.kf_tasks[1] = task1;					\
-	__ret = SCX_CALL_OP_RET((sch), mask, op, rq, task0, task1, ##args);	\
+	__ret = SCX_CALL_OP_RET((sch), mask, op, locked_rq, task0, task1, ##args); \
 	current->scx.kf_tasks[0] = NULL;					\
 	current->scx.kf_tasks[1] = NULL;					\
 	__ret;									\
-- 
2.53.0



