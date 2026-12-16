Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440083;
	b=qFk7zSH270xfs5zpWAVh1Og054xZbbw976kA/Oi/VelXfCBqcCPE8c6cDU4NYxDrDjrT
	 b7e+xJX/3/rx5cUkGMvXNxpGSMeKts4gmc1+eL+ALdIXt6pAWaQvfUv8CHwWYk4yoWQHF
	 xBDoNiz/YPflopl16BFpfWzftVXat2wxUHrfB9AAYtKi6DQ725ry5jFuVA2F8YKthJZ9D
	 lHEAwpSjDunhW18knEba5yBeCH2vbh5ozmVqCTut1R0/Qc0hKnyRuez9AcxvyYXciOJSQ
	 Mr2+wgexySncUcnSXNq38qRtfIScXuRgxSrL5JKxXaR5ATg6xqV/NXZ/HrSuueun1aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440083;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gExJPfnal/66YT+ynK2TszFZhFTy42sBde4T7s0fGT0=;
	b=kbbcz4DRFq3VPS5xeDLDgSHTcUAHACE+uapySWCdDxtN+1YocQjVIuUixYjHE/o55aWI
	 wL22/DVa/aV055xUBThRHrVBazU5bArnc6N9Cd3Af5yMy9ypqb4zkUx3vK5F8QUHZxHx7
	 jl/hdGnbwSgN02VT6imrsVMZghGvU/vaNinCP//PSaCaPNHFXAJOvb5qdKtYBArMNhNru
	 9qxDqWQjWGpxONpslMcmtwcnk9t+KEZz8ZY1iTwNB1fLNS8kLYzH7+lUzLGdP5kTu87qa
	 xNpetGAP2F0QZ1xWPJOKM5r3oOsHKipcmVdbPKCrXK2L0AbBLdtEF164cgTc4hw84Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx16+di9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD23606A321;
	Wed, 16 Dec 2026 16:54:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vx16+di9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A47BA1F01568;
	Wed, 16 Dec 2026 16:54:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440083;
	bh=gExJPfnal/66YT+ynK2TszFZhFTy42sBde4T7s0fGT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vx16+di9fzFJ1/bcD/VxtpGZqpb/LbZIilwteHMl5zxfiavsQ7W8vETid2jm9sx0P
	 788HLx+MPiD40qyvFsIiabRTtyrBmV9du+0CnXM3FrUuHqf0So6o44i4yt5ToHryHW
	 RNVjPqwZwqFbM4Ys7g7snC5vKyJ+yCb72iR0itqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuba Piecuch <jpiecuch@google.com>,
	Andrea Righi <arighi@nvidia.com>,
	Tao Cui <cuitao@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 879/986] sched_ext: Dont route tasks to SCX before __scx_enabled is fully patched
Date: Wed, 16 Dec 2026 15:52:18 +0100
Message-ID: <20261216145350.016414916@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Kuba Piecuch <jpiecuch@google.com>

[ Upstream commit 8e156b9218f9f1f8b866d8e253145afdb01cf289 ]

scx_root_enable_workfn() sets scx_switching_all and calls
static_branch_enable(&__scx_enabled) before switching tasks, and
task_should_scx() gates only on scx_enabled(). static_branch_enable()
patches jump-label sites in address order rather than atomically:
task_should_scx() may be patched before __schedule().

If a concurrent fork or sched_setscheduler() runs in that window,
task_should_scx() observes scx_enabled() and moves the running task
from fair_sched_class to ext_sched_class, setting need_resched on the
class degradation. The following __schedule() can still observe
!scx_enabled() in next_active_class(), skip ext_sched_class, and pick
rq->idle while the runnable SCX task is still rq->donor:

  WARNING: kernel/sched/ext/ext.c:3840 at put_prev_task_scx+0x405/0x7a0
  Sched_ext: enq_select_cpu (enabling+all), task: runnable_at=+0ms
  Call Trace:
   __schedule+0x5cc/0x1100
   preempt_schedule_common+0x12/0x40
   preempt_schedule_thunk+0x16/0x40
   __sched_setscheduler+0x8d8/0x920

Gate task_should_scx() on a scx_task_switch_enabled flag that is set with
release semantics only after static_branch_enable(&__scx_enabled) has
finished patching all call sites and scx_switching_all is updated, and
cleared on disable alongside scx_switching_all.

This bug was found and the patch was written with the help of an AI
coding assistant.

Fixes: f0e1a0643a59 ("sched_ext: Implement BPF extensible scheduler class")
Cc: stable@vger.kernel.org # v6.12+
Signed-off-by: Kuba Piecuch <jpiecuch@google.com>
Reviewed-by: Andrea Righi <arighi@nvidia.com>
Tested-by: Tao Cui <cuitao@kylinos.cn>
Reviewed-by: Tao Cui <cuitao@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
[ sashal: adjusted context for the combined enabled and disabling checks in task_should_scx() ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/ext.c |   21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

--- a/kernel/sched/ext.c
+++ b/kernel/sched/ext.c
@@ -36,6 +36,7 @@ static atomic_t scx_enable_state_var = A
 static int scx_bypass_depth;
 static bool scx_aborting;
 static bool scx_init_task_enabled;
+static bool scx_task_switch_enabled;
 static bool scx_switching_all;
 DEFINE_STATIC_KEY_FALSE(__scx_switched_all);
 
@@ -3803,6 +3804,16 @@ bool task_should_scx(int policy)
 {
 	if (!scx_enabled() || unlikely(scx_enable_state() == SCX_DISABLING))
 		return false;
+
+	/*
+	 * static_branch_enable(&__scx_enabled) patches call sites one by one.
+	 * Wait until all sites are patched before routing tasks to SCX, so
+	 * __schedule() never sees !scx_enabled() when a task is on SCX. Pairs
+	 * with smp_store_release() in scx_root_enable_workfn().
+	 */
+	if (unlikely(!smp_load_acquire(&scx_task_switch_enabled)))
+		return false;
+
 	if (READ_ONCE(scx_switching_all))
 		return true;
 	return policy == SCHED_EXT;
@@ -4121,6 +4132,7 @@ static void scx_root_disable(struct scx_
 
 	static_branch_disable(&__scx_switched_all);
 	WRITE_ONCE(scx_switching_all, false);
+	WRITE_ONCE(scx_task_switch_enabled, false);
 
 	/*
 	 * Shut down cgroup support before tasks so that the cgroup attach path
@@ -4982,11 +4994,14 @@ static void scx_root_enable_workfn(struc
 	percpu_up_write(&scx_fork_rwsem);
 
 	/*
-	 * All tasks are READY. It's safe to turn on scx_enabled() and switch
-	 * all eligible tasks.
+	 * All tasks are READY. Finish patching all scx_enabled() sites before
+	 * opening task_should_scx() and switching eligible tasks.
 	 */
-	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
+	WARN_ON_ONCE(scx_task_switch_enabled);
 	static_branch_enable(&__scx_enabled);
+	WRITE_ONCE(scx_switching_all, !(ops->flags & SCX_OPS_SWITCH_PARTIAL));
+	/* pairs with smp_load_acquire() in task_should_scx() */
+	smp_store_release(&scx_task_switch_enabled, true);
 
 	/*
 	 * We're fully committed and can't fail. The task READY -> ENABLED


