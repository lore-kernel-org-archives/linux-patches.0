Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442752;
	b=oM2M0rHXE61SUZ6ABAr0mMKVbUEp2B+7Of/8zyNN+R4HqA7EOl7W2FKKtXIUG212NU4V
	 DoSEu6uZ8WmmH/ELYN/Q8Z8Y2TWEbqYsWVz8sxGlEWk8zVx0wf5LVHllI/yYjIee+LMmk
	 FfJqztpD6gfu3SR5Qj+qFXAeQ/YyGmem2YycVbL8lXyI9bUNrAkwzSpkhF01u8AHjs9Hx
	 VSrxYx4/YaJn3NLQckREbiis4K3O93Q4zRDZsTzCzgRrb20rPhRuBaj96AtJSJmQSccXM
	 vSWYwJdUNdxASSXGmWvgC4gHqgEpn1eLWdedGUOoOhy35dAmyekz1xQHsO0SvK5ZGXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0rAntyb61zBYVkH01C8dv8fNX8eIpHjpOatA8jS8g68=;
	b=g2aNzynkeOBUf91CzidIXJ99fxIB0Di+9RzELCqz5ntV1sruLMqfsoFZJMtSeBqAH922
	 ScdjahJ8aMUp6WbQygRdRO13xv/Jet2V0pntVavNpEpEFoDW823A+zLPN0385i40f4dJp
	 bxETqtumJRiHPO1P6XXy7V3lUvp0gjGAYjvPmw6C1k6XL5Q1P9zuFk6nKMcNcvnmUq4co
	 OBZQzcN+erB6tV3YSiBd2Eg+mP9mKGL3MtqzcYanUoAVh94CPbVj9IRdn8qT88Bc7Bksi
	 8RNUvHl1ADPPwkJvnf6sNK2Pi8FevPl4oz0YcGJyTu7L/+eNUhmGjD9bhY2vQ3aEcmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cYnyIXVX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21FFB606A320;
	Wed, 16 Dec 2026 17:39:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cYnyIXVX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EE8A1F00936;
	Wed, 16 Dec 2026 17:39:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442752;
	bh=0rAntyb61zBYVkH01C8dv8fNX8eIpHjpOatA8jS8g68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cYnyIXVXAp+ucv4h+bDzD3gtp7fWHQUu1rJVBOXEZduRdFX7zcVjQIQULH/X4pyqP
	 UWLtwyiVMab/iUT5UrcyRQQewSCJY01qOh2NtQqG7elYOt0hw6T/ebRFrCHg1gkx1R
	 Qps5X90INZmtKS4+FIjl0YwzWJlLDPPpx1/xqWP8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Kwonyong Lee (Null2Root)" <larips950@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 147/631] perf: Fix use-after-free read of ctx->task in event_function_call()
Date: Wed, 16 Dec 2026 15:45:23 +0100
Message-ID: <20261216145258.039033198@linuxfoundation.org>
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

From: Kwonyong Lee (Null2Root) <larips950@gmail.com>

[ Upstream commit 6f85bca6e8f038ddcd82e79e2b139e35a239446c ]

event_function_call() loads ctx->task without taking a reference and
passes the pointer to task_function_call(), which reads task_cpu() of
it on every round of its retry loop. remote_function() reads it once
more from the IPI.

ctx::mutex, which the callers hold, does not keep that task around.
perf_event_context_sched_out() hands a context to the next task without
taking ctx::mutex when the two contexts are clones of each other. The
task that was loaded then owns the other context, so it can exit, be
reaped and have its task_struct freed while event_function_call() is
still using the pointer. The reload of ctx->task under ctx::lock has
the same problem once the lock is dropped for the "goto again".

event_function_call() has used ctx->task this way since it was added,
and the open-coded loops it replaced did the same.

KASAN reports the stale read:

  BUG: KASAN: slab-use-after-free in event_function_call+0x32f/0x3a0
  Read of size 4 at addr ffff888103340014 by task poc/62

A second report for the same object comes from remote_function().

The context holds a reference on ctx->task and the pointer only changes
under ctx::lock. Take a reference under that lock, for the initial load
as well as for the reload, and drop it after task_function_call().

The problem was found by LLM-based code review and confirmed with a
KASAN reproducer. Tested with that reproducer on KASAN and on KASAN +
PROVE_LOCKING kernels: the reports are gone and lockdep stays quiet.

[peterz: cleanup patch]
Fixes: 0017960f38a2 ("perf/core: Collapse common IPI pattern")
Signed-off-by: Kwonyong Lee (Null2Root) <larips950@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261208152038.GT2883950@noisy.programming.kicks-ass.net
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 44 ++++++++++++++++++++++++--------------------
 1 file changed, 24 insertions(+), 20 deletions(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 6a791a5d73a37..1d0b835da658e 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -283,6 +283,7 @@ static void event_function_call(struct perf_event *event, event_f func, void *da
 		.func = func,
 		.data = data,
 	};
+	int ret;
 
 	if (!event->parent) {
 		/*
@@ -302,28 +303,31 @@ static void event_function_call(struct perf_event *event, event_f func, void *da
 		return;
 
 again:
-	if (!task_function_call(task, event_function, &efs))
-		return;
+	scoped_guard (irq) {
+		cpuctx = this_cpu_ptr(&perf_cpu_context);
+		guard(perf_ctx_lock)(cpuctx, ctx);
+		/*
+		 * Reload the task pointer, it might have been changed by
+		 * a concurrent perf_event_context_sched_out().
+		 */
+		task = ctx->task;
+		if (task == TASK_TOMBSTONE)
+			return;
+		if (ctx->is_active) {
+			/*
+			 * event_function() will double-check/validate
+			 * the task <-> ctx relation.
+			 */
+			get_task_struct(task);
+			break;
+		}
+		return func(event, NULL, ctx, data);
+	}
 
-	local_irq_disable();
-	cpuctx = this_cpu_ptr(&perf_cpu_context);
-	perf_ctx_lock(cpuctx, ctx);
-	/*
-	 * Reload the task pointer, it might have been changed by
-	 * a concurrent perf_event_context_sched_out().
-	 */
-	task = ctx->task;
-	if (task == TASK_TOMBSTONE)
-		goto unlock;
-	if (ctx->is_active) {
-		perf_ctx_unlock(cpuctx, ctx);
-		local_irq_enable();
+	ret = task_function_call(task, event_function, &efs);
+	put_task_struct(task);
+	if (ret)
 		goto again;
-	}
-	func(event, NULL, ctx, data);
-unlock:
-	perf_ctx_unlock(cpuctx, ctx);
-	local_irq_enable();
 }
 
 /*
-- 
2.53.0



