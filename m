Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438653;
	b=VZHdRetJg2NbGUNFPpGTlR2ih1za7r8aIkgcn4M3DPHm6AlThKtDtfQ3Ps2k0BV8Oi2d
	 3VpbLc9merKl1CNliNP+oYhczFggQwq2RZ15lwFkpeSIithehFOfUsbW8JGKZfaBiw58E
	 YGPAvLHRWT/cWqqSP0S7ZOFH4FXfppY767qBYsTCW0BUA9+/CuegZoZJ3tFjXnJCU55rn
	 Z+oxWeUHBfjtKWChUzZdgUhD+2LSddT9wjCVMSiohhyskZ2JWmYH2OjsFsZ6Ov8hzbbVs
	 bG//GjBh2g7T7ppXj6xgcIINY/XIkaoTtiNQKNYBmxlk1HoLLVMA+mTHe+sVovGfWkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cRksZXReQlBI5HdHvWCUneVZOS/WotIgJCRsYSKUebA=;
	b=bWpDJm8BdRYeA5T1PBaGUDdWqPzd7yr1KZAH7ueKjexW4WolrVdCMFyR+WQyS+aCvObA
	 KtZJ/Kw/mYSqmF5xGnrzVZA3Fr6yUtrwNVsOjDsi/tevrfVzV9xMtTY1VoG3RtGA/paDh
	 EAuQmeZ1PEmSyQPNfxP8kgxNNr3ECpUwCE7aWUvscj/P7QZAjUdmSrFNCtopHbjDoNyjW
	 7FZiOJDa7ik4Dpqw5SpLmHQlG3auYB1TDnWEnmQN7P8M2DtHg/vuhfO/BJRZdUcdFXozI
	 fUwW5EQItyLDuUHaKiwW4O2dAf3NCqUCbHlOMN5iuLCM+RF4VDiCf7DfVxbfUpUz8Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b9451h7k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 225B8606A31D;
	Wed, 16 Dec 2026 16:30:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b9451h7k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77B551F00936;
	Wed, 16 Dec 2026 16:30:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438653;
	bh=cRksZXReQlBI5HdHvWCUneVZOS/WotIgJCRsYSKUebA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b9451h7khmd8qchblT1QJw8bQjHwgtrDdYR+c82V2oLnjzBT6nncIrzgIhJwFAq2x
	 PObeFH4OPcJW05L9L+vdgrlrDCvtS+eG24WNrykopcszeqkbM7MLLoZtCJrDftUvkc
	 9bmM5i13S8FhLKmnL94xPu7MQCpddDyBb0uzv5fk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Roman Kagan <rkagan@amazon.de>,
	Ibrahim Elshahed <lshahed@amazon.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>
Subject: [PATCH 6.18 392/986] sched/core: Dont take the idle fast path while the core is forced idle
Date: Wed, 16 Dec 2026 15:44:11 +0100
Message-ID: <20261216145338.582974633@linuxfoundation.org>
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

From: Ibrahim Elshahed <lshahed@amazon.de>

commit 029c90c449bfe0e200cdeb24c5b1a775764c0006 upstream.

Since v6.12, with commit 3dcac251b066 ("sched/core: Introduce SM_IDLE
and an idle re-entry fast-path in __schedule()"), an idle CPU with an
empty runqueue skips pick_next_task() when it is rescheduled. Under
core scheduling that pick also ends or re-examines the core's forced
idle.

A core-wide selection chooses a task for an idle sibling and reschedules
it. If the chosen task is migrated away before the sibling schedules
and it was the sibling's only task, the sibling goes back to idle
through the fast path. When that selection also forced the other
sibling idle, because its runnable tasks did not match the chosen
task's cookie, the core stays forced idle with nothing running on it,
and two things go wrong:

- Without the previous patch, the idle sibling's rq->core_pick keeps
  pointing at the migrated task, and with schedstats enabled the forced
  idle accounting keeps writing through it, even after the task and its
  cgroup are freed:

  BUG: unable to handle page fault for address: ffff8d6b205f7018
  #PF: supervisor write access in kernel mode
  #PF: error_code(0x0002) - not-present page
  RIP: 0010:__cgroup_account_cputime_field+0x3c/0x70
  Call Trace:
   __sched_core_account_forceidle+0xd8/0x140
   __schedule+0x1390/0x18d0
   schedule_idle+0x1a/0x30
   cpu_startup_entry+0x29/0x30
   start_secondary+0x11e/0x140

- The forced-idle sibling keeps waiting with runnable tasks until some
  unrelated event reschedules the core. Likewise, when the forced-idle
  CPU itself loses its last task, the reschedule that
  sched_core_dequeue() sends to end the forced idle also ends in the
  fast path.

Take the SM_IDLE fast path only when the core is not forced idle. A
pending rq->core_pick needs no check of its own: the previous patch
clears it when the picked task is dequeued, so a CPU with an empty
runqueue has none.

Fixes: 3dcac251b066 ("sched/core: Introduce SM_IDLE and an idle re-entry fast-path in __schedule()")
Co-developed-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Roman Kagan <rkagan@amazon.de>
Signed-off-by: Ibrahim Elshahed <lshahed@amazon.de>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261120105822.7770-3-lshahed@amazon.de
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/sched/core.c |   19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

--- a/kernel/sched/core.c
+++ b/kernel/sched/core.c
@@ -343,6 +343,15 @@ void sched_core_dequeue(struct rq *rq, s
 		resched_curr(rq);
 }
 
+/*
+ * An idle CPU with an empty runqueue must still call pick_next_task() while
+ * the core is forced idle. Only that pick ends or re-examines the forced idle.
+ */
+static inline bool sched_core_idle_needs_pick(struct rq *rq)
+{
+	return sched_core_enabled(rq) && rq->core->core_forceidle_count;
+}
+
 static int sched_task_is_throttled(struct task_struct *p, int cpu)
 {
 	if (p->sched_class->task_is_throttled)
@@ -542,6 +551,7 @@ void sched_core_put(void)
 static inline void sched_core_enqueue(struct rq *rq, struct task_struct *p) { }
 static inline void
 sched_core_dequeue(struct rq *rq, struct task_struct *p, int flags) { }
+static inline bool sched_core_idle_needs_pick(struct rq *rq) { return false; }
 
 #endif /* !CONFIG_SCHED_CORE */
 
@@ -6863,8 +6873,13 @@ static void __sched notrace __schedule(i
 	 */
 	prev_state = READ_ONCE(prev->__state);
 	if (sched_mode == SM_IDLE) {
-		/* SCX must consult the BPF scheduler to tell if rq is empty */
-		if (!rq->nr_running && !scx_enabled()) {
+		/*
+		 * SCX must consult the BPF scheduler to tell if rq is empty,
+		 * and core scheduling may need pick_next_task() to end forced
+		 * idle.
+		 */
+		if (!rq->nr_running && !scx_enabled() &&
+		    !sched_core_idle_needs_pick(rq)) {
 			next = prev;
 			goto picked;
 		}


