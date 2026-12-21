Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874954;
	b=GiVS6OSLLcH8ja6+JZ82rTgu6L5mZWlg6+dOeTTYG56lCmPORDhgwOu298Gmjm1zDlgv
	 +V90DLJQi6KwW0AhVdGjym65TTOW0JJbf8czbaGgJyduBu+cgGMh60P9jXjJQfHfAS75Y
	 yBe6kSewq4vety3oBt+7AXuZsJRSyuKN8V7VnRA/6wLMO0so/7SFMTwxoPhKwazT65dng
	 w9/kxscEVpADLvYyiVAOhoB5hHOpHIj9Ic9MycviTO3eOT7lOG1VOjdGElgvS2BKn1ZDW
	 kFjmtzKQPQCuWuLkQI3EmdFgRsTPCZ34dCd647Qn56Fm3eW6cHgvC7D0dZofOudzrpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=qCGSQBwTPfZ4IH1dPwk4+qu/2omI4vKFiz3q8jkp0cw=;
	b=nzf1L4iYIEK/8l+UJzveJ8po5ReAy7G2qLLlp6YbbHQX/TwR293kY+81bZ8cemjzVaF1
	 9FhtvBQ2/ZgXJcU6rqAI54qSBOPVyvdqqctExZ28VR+kczjCoLZfCp5vZAJ3me3MZeaQn
	 3wIyL7FpSzYMLYQegzeIg9XeHqqaSQkGYhwM0cdpVbws/hnBsbqGR16r3mf0/K8eTD9pG
	 VbGnld4hioZF/hiwaekiZWY4Qw4AWTwMiILYsZihIlm7m82gmsCDyGIBa71F2Daa6adJ8
	 QrqPllpfTyIwscRS/24eDK1IY9OBh73HsnkWYZrtQypAaH+QPPPGCLc8FtJrYgJ57LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K32Yki0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8218461673C4;
	Mon, 21 Dec 2026 17:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K32Yki0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C0321F000DA;
	Mon, 21 Dec 2026 17:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874954;
	bh=qCGSQBwTPfZ4IH1dPwk4+qu/2omI4vKFiz3q8jkp0cw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K32Yki0Jm3n5j82YgmXpvGtusLzzb8QN0vrebZYZRtYOReNJaUfMj5m9Tf24whJd2
	 Dm1hQvAgoF2FVyxz+J6SyQPZoTtAxdts0i0uBEXVHOJTDZn51rNgFNOEvNFpwUdZh+
	 uL0WxISR15q3uKilJFlfglSTsJ1QJBCGMv2UpLBo7AFWh4G2DwU0W7dxh1O7g6E3yg
	 47Uib8mwWg3IF5YrJ751DvazZDP4Z+2nidQGq4BCzrzYklxFV+7CFmvQ8Mq+DYikuH
	 VP0ZSzBtpwgFAhuELUPYeupUHnTIAL5lG9CVBkZkoOdpoEwqD/lqPLmYbXpr1BdAXz
	 WIVS4zrPi5r6g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zqiang <qiang.zhang@linux.dev>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	dave@stgolabs.net,
	josh@joshtriplett.org,
	frederic@kernel.org,
	quic_neeraju@quicinc.com,
	linux-kernel@vger.kernel.org,
	rcu@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] rcutorture: Synchronously wait for all rcu_torture_irq() callbacks to complete
Date: Mon, 21 Dec 2026 12:04:33 -0500
Message-ID: <20261221171316.1184659-958-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Zqiang <qiang.zhang@linux.dev>

[ Upstream commit 704e59c721d9156201705860c5d0a5e85415f8cc ]

The rcu_torture_reader() drives RCU readers from interrupt context via
smp_call_function_single(cpu, rcu_torture_irq, NULL, 0) with wait=0, to
runs rcu_torture_irq() on a remote CPU. this is async, nothing waits for
the remote handler to run.

On shutdown, torture_stop_kthread() only waits for each reader kthread to
return, and the reader's timer_delete_sync() only drains its timer. Neither
waits for a rcu_torture_irq() which still pending or executing on a remote
CPU, so it can run after all readers have exited and rcu_torture_cleanup()
has already advanced.

1. rcu_torture_irq() may issue cur_ops->call(rhp, rcu_torture_timer_cb)
   after cur_ops->cb_barrier() has been waiting for all outstanding
   callbacks complete. once the module is unloaded, fires into freed
   module text, a use-after-free happen.

2. rcu_torture_irq() may still be inside rcu_torture_one_read(), holding
   a read-side critical section, when cur_ops->cleanup() tears the flavor
   down (e.g. cleanup_srcu_struct()), triggering an active-reader warning
   or use-after-free of the torn-down structure.

This commit therefore issue a kick_all_cpus_sync() after all readers
kthread have returned and before cur_ops->cb_barrier(), synchronous IPI
round trip to every CPU guarantees that every rcu_torture_irq() which
previously issued by any reader has completed.

Signed-off-by: Zqiang <qiang.zhang@linux.dev>
Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm voting YES for 7.3.y. This is a 2-line fix for a use-after-free
during rcutorture teardown. The bug was introduced in v7.3-rc1, the
patch applies cleanly, and it can only affect systems that load the
rcutorture test module.

## Phase 1: Commit message forensics
- **1.1** Record: subsystem `rcutorture` (kernel/rcu). The verb is
  "Synchronously wait"; no "fix" appears, but it is a fix for a teardown
  race. It closes a race between a still-pending `rcu_torture_irq()` IPI
  and module cleanup.
- **1.2** Record: two tags, both Signed-off-by: Zqiang (author) and Paul
  E. McKenney (RCU maintainer). There are no Fixes:, Reported-by:,
  Tested-by:, Reviewed-by: or Link: tags.
- **1.3** Record: the reader kthread fires
  `smp_call_function_single(cpu, rcu_torture_irq, NULL, 0)` with wait=0.
  Cleanup only waits for the reader kthreads and their timers, so
  `rcu_torture_irq()` can still run on another CPU after cleanup has
  moved on. Two failure modes follow:
  - `rcu_torture_irq()` calls `cur_ops->call(rhp, rcu_torture_timer_cb)`
    after `cb_barrier()`. The callback then fires into freed module text
    after rmmod, which is a use-after-free.
  - `rcu_torture_irq()` is still inside a read-side critical section
    when `cur_ops->cleanup()` runs (e.g. `cleanup_srcu_struct()`). That
    gives an active-reader warning or a use-after-free.

  The message names no versions.
- **1.4** Record: this is a real use-after-free fix, even though the
  wording doesn't say "fix".

## Phase 2: Diff analysis
- **2.1** Record: `kernel/rcu/rcutorture.c` gains 2 lines and loses
  none. The only function touched is `rcu_torture_cleanup()`. It is a
  single-file surgical change.
- **2.2** Record: before, cleanup went straight from stopping the reader
  kthreads to `kfree(reader_tasks)`. After, it first calls
  `kick_all_cpus_sync()` when `irqreader && cur_ops->irq_capable`, the
  same condition under which readers send the IPIs.
- **2.3** Record: race / use-after-free, caused by asynchronous cross-
  CPU work not being drained before callback barrier and flavor
  teardown.
- **2.4** Record: the fix is minimal, but it does not fully close the
  race.
  - `kick_all_cpus_sync()` is `smp_call_function(do_nothing, NULL, 1)`
    (kernel/smp.c:1188).
  - In `__flush_smp_call_function_queue()` (kernel/smp.c:585-635), SYNC
    callbacks run and are unlocked before ASYNC ones in the same flush.
    If the pending async `rcu_torture_irq` and the kick are flushed
    together, the kick returns just before `rcu_torture_irq()` runs on
    the remote CPU.
  - It still closes the large window, which is a delayed IPI delivery
    (for example a preempted vCPU). What remains is the handler's own
    run time with IRQs off. Before `cb_barrier()` the cleanup path then
    has several sleeping `kthread_stop()` calls (fakewriters, stats,
    fqs).
  - The change cannot make anything worse. Regression risk is
    essentially nil: one extra synchronous IPI round at test teardown,
    and only in the rcutorture module.

## Phase 3: Git history
- **3.1** Record: `git blame` shows the IRQ-reader code (lines
  2738-2760) comes from 5ac693414b51a "rcutorture: Test RCU readers from
  hardware interrupt handlers". `git describe --contains` gives
  v7.3-rc1~69^2^5~10, so the bug first appears in v7.3.
- **3.2** Record: there is no Fixes: tag; the effective culprit is
  5ac693414b51a. `git merge-base --is-ancestor` confirms it is in this
  tree.
- **3.3** Record: the fix is standalone. Upstream neighbours include
  813f2ad270032 "Exercise ->call() from NMI context". It is not in this
  tree and is what adds the `rcu_torture_nmi_cleanup()` context line
  seen in the diff, but it is not needed by this fix.
- **3.4** Record: Zqiang is a regular RCU contributor, and the patch was
  applied by the RCU maintainer Paul McKenney.
- **3.5** Record: no dependencies. `kick_all_cpus_sync()` exists and is
  exported in this tree (include/linux/smp.h:169/218,
  kernel/smp.c:1188).

## Phase 4: Mailing list
- **4.1** Record: `b4 dig` found v1 only, at
  https://patch.msgid.link/20260824092427.31303-1-qiang.zhang@linux.dev.
  Paul replied "Good catch! Queued for further review and testing, thank
  you!". There were no NAKs, no concerns and no stable nomination.
- **4.2** Record: Paul's reply Cc'd frederic, neeraj.upadhyay,
  joelagnelf, urezki, boqun, rcu@ and lkml.
- **4.3** Record: there is no separate bug report; the author found the
  race by code analysis.
- **4.4** Record: it is a single patch, not part of a series.
- **4.5** Record: lei searches for stable discussion returned nothing,
  so this is UNVERIFIED.

## Phase 5: Semantic analysis
- **5.1** Record: `rcu_torture_cleanup()` is the only function touched.
- **5.2** Record: it runs at rcutorture module exit, and also at test
  end or shutdown via the torture framework.
- **5.3** Record: it calls `cur_ops->cb_barrier()` (rcu_barrier,
  srcu_barrier and so on) and `cur_ops->cleanup()` (e.g.
  `cleanup_srcu_struct`). These are the two operations the race defeats.
- **5.4** Record: the path is reached on every rcutorture run.
  `irqreader` defaults to 1 (line 113), and most flavors set
  `.irq_capable = 1`. It needs root to load and unload the module.
- **5.5** Record: in this tree, the IRQ-reader IPI is the only
  `smp_call_function_single()` user in the reader path.

## Phase 6: Local tree (v7.3.6)
- **6.1** Record: the buggy code is present. The
  `smp_call_function_single()` call is at line 2757, and the reader-stop
  loop is at 4321-4327 in `rcu_torture_cleanup()`.
- **6.2** Record: `git apply --check` succeeds at offset -169 with no
  conflicts. The missing `rcu_torture_nmi_cleanup()` context line is not
  inside the hunk's required lines.
- **6.3** Record: the only rcutorture change since v7.3 is the divide-
  by-zero fix; this race is unaddressed in the tree.

## Phase 7: Subsystem
- **7.1** Record: RCU torture test module (`CONFIG_RCU_TORTURE_TEST`,
  needs DEBUG_KERNEL). It is test infrastructure for a core subsystem
  and peripheral for production users.
- **7.2** Record: very active development, with 5ac693414b51a and the
  follow-ups all landing in 2026.

## Phase 8: Impact and risk
- **8.1** Record: affected users are those running rcutorture on 7.3.y,
  such as CI and kernel testers validating stable releases.
- **8.2** Record: the trigger is the end of any rcutorture run with
  irqreader=1, if an IPI is still in flight. That is more likely under
  virtualization (vCPU preemption delays IPIs), which is how rcutorture
  usually runs. It requires root.
- **8.3** Record: failure modes are an oops in freed module text after
  rmmod, or an srcu active-reader WARN / use-after-free. Severity is
  HIGH for testers, but there is no production exposure.
- **8.4** Record: the benefit is moderate (it removes crashes and
  spurious failures in stable testing). The risk is essentially zero (2
  lines, in test code, executed only at teardown).

## Phase 9: Synthesis
**For:**
- It is a real use-after-free.
- The bug came in with v7.3-rc1, so it is a regression inside this exact
  series.
- It is 2 lines, applies cleanly and has no dependencies.
- The RCU maintainer accepted it.
- rcutorture fixes have gone to stable before: 0e6ce7a8c50ba "Fix
  divide-by-zero with fwd_progress_div=1" is in 7.3.y, 6.12.y and
  6.18.y.

**Against:**
- It is test-module code only.
- The fix narrows the race but does not strictly eliminate it (the SYNC-
  before-ASYNC flush order described above).
- There is no Tested-by or stable nomination.

**Stable rules:**
1. Obviously correct: PASS. It is trivially correct as a narrowing fix
   and was reviewed by the maintainer.
2. Real bug: PASS.
3. Important: PASS, marginally (a use-after-free or oops, but only in
   the test module).
4. Small: PASS (2 lines).
5. No new features or APIs: PASS.
6. Applies: PASS.

No exception category applies.

## Verification
- [Phase 1] Read the full commit message of 704e59c721d91; only two SoB
  tags.
- [Phase 2] Read `kernel/smp.c:1188` (`kick_all_cpus_sync` = sync
  `smp_call_function`) and 585-635 (SYNC callbacks flushed before
  ASYNC). This confirms the fix narrows the race rather than fully
  closing it.
- [Phase 3] `git blame` attributes the IRQ-reader code to 5ac693414b51a;
  `git describe --contains` gives v7.3-rc1; `merge-base --is-ancestor`
  puts it in HEAD.
- [Phase 3] 813f2ad270032 (NMI `->call`) is not in the tree; it only
  changes context, not the hunk.
- [Phase 4] `b4 dig -a` shows a single v1. The thread mbox has only
  Paul's "Good catch! Queued" reply.
- [Phase 5] `irqreader` defaults to 1 (line 113); most ops have
  `irq_capable = 1`.
- [Phase 6] `git describe` is v7.3.6; `git apply --check` succeeds at
  offset -169.
- [Phase 6] `git log v7.3..HEAD` shows only the divide-by-zero fix in
  this file; the same fix is also in 6.12.y and 6.18.y (precedent).
- UNVERIFIED: any stable-list discussion of this patch (lei returned no
  results).
- UNVERIFIED: no runtime reproduction of the use-after-free was
  attempted.

**YES**

 kernel/rcu/rcutorture.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/rcu/rcutorture.c b/kernel/rcu/rcutorture.c
index 83819424cf35d..4d5e33554daca 100644
--- a/kernel/rcu/rcutorture.c
+++ b/kernel/rcu/rcutorture.c
@@ -4322,6 +4322,8 @@ rcu_torture_cleanup(void)
 		for (i = 0; i < nrealreaders; i++)
 			torture_stop_kthread(rcu_torture_reader,
 					     reader_tasks[i]);
+		if (irqreader && cur_ops->irq_capable)
+			kick_all_cpus_sync();
 		kfree(reader_tasks);
 		reader_tasks = NULL;
 	}
-- 
2.53.0

