Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433327;
	b=MMUZZFFDMMNiX+bPz4Y/QK8Aytaj2/t0qYJwrdPpM1VNmSbR0rKT5m7sloq1kycI2gnZ
	 s4DrcpuFiziZGvop13z8nJt/m0j5edxCdG5zWTPvWDGB8lzDjGkB48sFqv0lUATBHFJ19
	 77ruVUgEIN+b1uRDoYp4DnIfPx3Yh6XewX8Odlw2jxhxdfLKav02RyGii3issJqyKbjn9
	 q0UoVaVJc2pZNRrYH5q3Yku9vWphcDnnNKszB610G0yNvW0LHca1agnIG6nEEUN9SnYsi
	 7trGF8ui+SrrNrmIuHRMAlAhO7rffSbaafFLYFKBnEYd8elS080OOp5KwFuieUsWeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sISQS/EGP6Ucn0BBbpxIvCQ0xknqYgHMRMzOKBuxR0M=;
	b=kYmVGViiKxoK5ukMnQOMEwm4rcAPOXujXCizgrFW6cjx2mphCOZWygjzSbZFN6ZM2+oC
	 nGdbf2aQMn/qNxBdDUGXSXWuir6eMZzOcaIonYx8MDdFFr0b1fLIW672NIIsfhb6wszve
	 YyIqtfkqOn9vPGQVPDblJyZeb9Jj0PNATPBJKlAW2Zv8IljNdJmV5cwZ0ek3uLEHUttXJ
	 rqepxa452TC3yqNHZFKq28oWP2177ONBCzn7Tv0iZ5uf2zZMvUohSVzKE1eD2OSWD9WVk
	 eM45urn57BFFe9eRLVIsV/9EPmHLXtBObi96ySoXQCjkNcGI9L8gRvhno4g5PSQNrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RuuwZg0l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9C4606A333;
	Wed, 16 Dec 2026 15:02:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RuuwZg0l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DFA71F00936;
	Wed, 16 Dec 2026 15:02:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433326;
	bh=sISQS/EGP6Ucn0BBbpxIvCQ0xknqYgHMRMzOKBuxR0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RuuwZg0laZRFQYl8tl+kJzZVthMLxvzdjiSucn5nGvoRuVqX3HzcDKx14RLuOcFpH
	 9E+SceTjvh9Fs++tHJiLHu3rvcGzv8e3i6l2f8ykOPznB+ESMkBZCBMSVpSIQIvi6c
	 OM6s+faXLGYuxZmdCeBSrqZlK+0IbQUNtPytisQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Kwonyong Lee (Null2Root)" <larips950@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0166/1124] perf: Fix use-after-free read of ctx->task in event_function_call()
Date: Wed, 16 Dec 2026 15:38:27 +0100
Message-ID: <20261216145346.722674554@linuxfoundation.org>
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
index 91566db65000b..327066e931f5d 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -334,6 +334,7 @@ static void event_function_call(struct perf_event *event, event_f func, void *da
 		.func = func,
 		.data = data,
 	};
+	int ret;
 
 	if (!event->parent) {
 		/*
@@ -353,28 +354,31 @@ static void event_function_call(struct perf_event *event, event_f func, void *da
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



