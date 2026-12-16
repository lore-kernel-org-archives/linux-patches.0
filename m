Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440777;
	b=VKPNDokYbsDKGMtkOxqtP1xc57TNssNm3PUW1WQK2xZ08EQIzMpxy20nFLGo/RuKD5wk
	 9RS3sTdoIzFWaQ4DrSubMxIyMuewMdS+L8BRJQBPl0owjwN0CItNr1ctIoRNtoxVWWS1u
	 jyyAPn7+0QjQseyVCzTpkAH2DFhAigzXozjEri63i6kHd0/+HAx2XMpGaj1KvZzBwMt57
	 c06ZNEz7PeWWvRew7ic5wrkQkG5g+g0nEhY6Oa8JMfNXcPfNfZfQPNsIIxmBPsOF61gy+
	 xeXL80WfY8NJ0lmozUoqGXky2Y5eQ1Tz4qFMianht0KpyVfZnBiV9J2B/AU6mrmBZ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mr4YDAJx+vtsFj7h1aRJ9MOYlUzVNWd0OvybrwE3DOU=;
	b=qCCM05RFhIGJ0QZzCh9Ll5uc3rybm7aETavYXzpTxOvp/7iodvgb63r/IPDR+QpeoUaT
	 Ysv1bJ4+Sn+xj1wWiWvlhi0M8Zyx8+6BjnhQXFN2Ba3d4I4L26i0bjGsWP0G0i4eUGcQc
	 n0+P1hE4b+MAp9gLxmHc6sDryKCuxRv0cbBX8jIrMls69M5wstPdnComNh00gl/0TmweV
	 XA+kSjCoBlWdqV0Hk19cdsI10UHBeOl7oc38zSzlVCuWJQ9ISHgrp/n+tCS1LOYpPH+7S
	 /9jEVQAEAQNdYoPuLOTM8VUyLYm9OKOyQgswesQoXdOMMMHRCI+IJx5zESN5PyEec0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AQ+Q5iBI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA4C2606A322;
	Wed, 16 Dec 2026 17:06:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AQ+Q5iBI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BBD81F01565;
	Wed, 16 Dec 2026 17:06:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440777;
	bh=Mr4YDAJx+vtsFj7h1aRJ9MOYlUzVNWd0OvybrwE3DOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AQ+Q5iBIvcfI7jPlQqmRFAC3TNw6W6O2dTtAWy/GHCMrLC3rbQKEa77GkiCCaUXjM
	 51wvcaw2c8YaJWsYCDrvHobaCHpBj0jMeqblc1CKtvBRdOqqdaXGtVGsh3adqnYyX/
	 VbK6MRaVDTSA1TIGx9HPNQ7Aigdge1Bm4C8q9Fok=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Kwonyong Lee (Null2Root)" <larips950@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 190/747] perf: Fix use-after-free read of ctx->task in event_function_call()
Date: Wed, 16 Dec 2026 15:44:20 +0100
Message-ID: <20261216145310.838600723@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 6e61a619a7cc0..e5f7ecd0b9697 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -318,6 +318,7 @@ static void event_function_call(struct perf_event *event, event_f func, void *da
 		.func = func,
 		.data = data,
 	};
+	int ret;
 
 	if (!event->parent) {
 		/*
@@ -337,28 +338,31 @@ static void event_function_call(struct perf_event *event, event_f func, void *da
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



