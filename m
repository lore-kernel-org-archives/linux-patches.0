Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873780;
	b=fodubaYF/rWXgOg4t7NvmGi6jqLh+6zb42Jvcv4fn8epUUTBEnOCmVNRBecg++LpdqUG
	 z+KNV+GpNdvDA0B1XQJc/0fxvqO9Qg4UusJW5F6oJHexffv6w9oKs8adwkuj13gK0ajX6
	 jlW1HasK4OSjLMa8PmG5RRKoeEdAu+OA4EdLCJsCEwq/kkm3wS3eyCGXwEflbO6D93jWn
	 zlWasmV6QrGBblqVhVFkGmEnYdL1WTIfLpUBvXQRKL0boWGVoJiS5eeKBrEaK3H2cBtAq
	 SVYdyclYXyW5ynUSBHl92ISK3MqeK/G33C5ShqLi5Jb8V7qAXWgFQN78FXd32B3hLsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=TwVWFSyW3Mmo1BayfekEXZSdHp9JGSzZdir0k+nRAkQ=;
	b=ASaiug6bn7McAZ85JkgnRgF5yTbcINopXtjx8Rp+NFocQhiU8uB9Ut2FYo6a4RNZlLFj
	 TmkVgv+Bfee6bYktFAzZLbVUOCP/aFrGFvXktMiqGtQGfUCSh+g6DZ0C8Qu6kReCkhgSQ
	 Qurh3gWMs9Bh79muD/SjmJI/5EsCnBVQDJSA5aCZ0Fv9My5+WCzLZ8mtqKsR1HGdbUDsc
	 sPO/K+FMiGUxUmf3TbOR208nNhrQoPn+fPiq2jGPjAftuPD/wEPtbClOpMrDHzpSEBlIr
	 Q1Gn5Tg+uSBWAoPn7w1IWSZtZn9sxa7o3TQWmDlEIvKJaZ9071Vk/SOIHx1KnWrRdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed5L8oVh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA337606B998;
	Mon, 21 Dec 2026 17:23:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ed5L8oVh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81E281F000DA;
	Mon, 21 Dec 2026 17:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873780;
	bh=TwVWFSyW3Mmo1BayfekEXZSdHp9JGSzZdir0k+nRAkQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ed5L8oVh89tEUygsTTijRzC3fFKp8SgTN54gmYVUtRHik0xBKcA76ZDxSIseuVt7I
	 Qbcwya9cx2YHHlvirYwApupyw08O94YAPJ2d54MkR8PahxXGmhVlcY4D6ycIs0waj2
	 /tc4a+dHxMCW7PYfkOSIIazlewcZ2upbzu5jLjuEDm50W9yKwhnKlo+iL/xvJ9TZXb
	 Ns6B/IhZi5v6VVCQ1YvQL0f9HMNeKCYUhTOoNLBe2S60jMnrIy3HqncIniysSGX6bc
	 n8urrLjwnJ4GyIrHekMKWYWfqIkehnoT9awixdxFFlrcDQX+i8whCvUROkKcZgEQ6H
	 uAW1XWVOlVZcQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Paul E. McKenney" <paulmck@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	frederic@kernel.org,
	quic_neeraju@quicinc.com,
	josh@joshtriplett.org,
	rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] rcu: Don't panic on already-ended RCU CPU stalls
Date: Mon, 21 Dec 2026 11:53:53 -0500
Message-ID: <20261221171316.1184659-318-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: "Paul E. McKenney" <paulmck@kernel.org>

[ Upstream commit e71035eb6e2d8af8bfde78938671695571e6d063 ]

The current RCU CPU stall-warning code can say "INFO: Stall ended before
state dump start" but then panic the system anyway.  This commit therefore
avoids panicking the system if the stall has already ended.

However, the sched_ext scheduler will still be ejected, as it might have
been the cause of the almost stall.  This can easily be changed if needed.

Signed-off-by: Paul E. McKenney <paulmck@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e71035eb6e2d` to the checked-out Linux v7.3.6 tree.** Its
normal RCU stall reporter can determine that the reported grace period
has ended, print that fact, and still panic the machine. The patch
rechecks the grace-period sequence before counting the warning toward a
panic. It applies without adjustment, the patched Tree RCU object
builds, and all seven isolated checks of the panic decision passed.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `rcu`. The action is “Don't panic.”
  The stated intent is to prevent a panic after the reported RCU CPU
  stall has ended.
- **1.2 Record:** The sole trailer is `Signed-off-by: Paul E. McKenney
  <paulmck@kernel.org>`. The commit carries no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, `Link`, or `Cc` trailer.
- **1.3 Record:** The author identifies a specific symptom: the kernel
  can print `INFO: Stall ended before state dump start` and then panic
  anyway. He explicitly preserves the opportunity for `sched_ext` to
  eject a BPF scheduler implicated in the delay. The message gives no
  affected version, stack trace, or reproduction procedure.
- **1.4 Record:** This is an explicit correctness fix. The faulty action
  is the system panic after RCU has already observed recovery.

## Phase 2 — Diff analysis

- **2.1 Record:** `kernel/rcu/tree_exp.h` changes by +1/−1 and
  `kernel/rcu/tree_stall.h` by +9/−3. The patch changes one private
  helper and its three callers, all within Tree RCU.
- **2.2 Record:** Each changed function has a distinct role:

  | Function | Behavior change |
  |---|---|
  | `panic_on_rcu_stall()` | After the existing `sched_ext` check,
  compare the current sequence with the reported sequence when a pointer
  is supplied. A mismatch logs the recovery and returns before
  `++cpu_stall` and the panic policy. |
  | `print_other_cpu_stall()` | Pass the sequence captured at detection
  and the address of the live normal grace-period sequence. This covers
  the path that can already print the ended-stall message. |
  | `print_cpu_stall()` | Pass the same pair for a self-detected normal
  stall, after diagnostics. |
  | `synchronize_rcu_expedited_wait()` | Pass `NULL, 0`. The expedited
  path skips the new comparison and retains its existing panic behavior.
  |

- **2.3 Record:** This is a timing-dependent decision based on stale
  state. The normal grace period can finish between stall detection and
  the panic decision. The existing diagnostic comparison could recognize
  completion, but its result did not govern the panic helper. [Local
  stall reporter](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:685)
- **2.4 Record:** The guard uses the existing `rcu_seq_current()`
  accessor, which performs a `READ_ONCE()`. It adds no lock or
  allocation. An unchanged sequence still reaches the existing threshold
  and panic checks. One limit remains: a grace period can finish after
  the final read. [Sequence accessor](/home/sasha/linux-
  cve/kernel/rcu/rcu.h:145)

## Phase 3 — Git history

- **3.1 Record:** Blame on the current lines leads through code moves
  and the later CPU-mask conversion. Following the logic back identifies
  `088e9d253d3a` as the introduction of the unchecked panic in both
  normal reporters. Its own source already contains the ended-stall
  diagnostic before the panic call. Release ancestry places the
  introduction in **v4.8**, and the introducing commit is an ancestor of
  this checkout.
- **3.2 Record:** There is no `Fixes` target to follow. The introducing
  commit above was established from the code history independently.
- **3.3 Record:** Relevant changes include `dfe564045c65` for the panic
  threshold, `cb444006a625` for `sched_ext` ejection, and `252891d03dfb`
  for reporting stalled CPU masks. `255019537cfd` addressed an
  **expedited diagnostic**. None supplies the missing normal-path panic
  guard.
- **3.4 Record:** Paul E. McKenney is a listed RCU maintainer. His path-
  limited history includes the expedited stall-end diagnostic and RCU
  stall-testing work. [RCU maintainers](/home/sasha/linux-
  cve/MAINTAINERS:22933)
- **3.5 Record:** The sequence accessor, captured sequence, CPU masks,
  and `sched_ext` hook all exist locally. Both affected files are byte-
  identical to the candidate’s upstream parent. The fix can be taken on
  its own.

## Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` could not retrieve the thread from lore. LKML
  mirrors yielded the September 18 submission, patch 3/9, and the
  October 7 revision, patch 03/10. Both mailed diffs have the same
  stable patch ID as the commit. I found no patch-specific objection or
  requested change in the accessible records. [Original lore message](ht
  tps://lore.kernel.org/rcu/20260919002900.3134117-3-
  paulmck@kernel.org/) · [Original submission
  mirror](https://lists.openwall.net/linux-kernel/2026/09/19/112) ·
  [Second revision](https://mail-archive.com/linux-
  kernel%40vger.kernel.org/msg2661965.html)
- **4.2 Record:** The original headers show the RCU list as the
  recipient, with LKML, `kernel-team`, Steven Rostedt, and McKenney
  copied. Rostedt is a listed RCU reviewer. I found no independent
  review endorsement on this patch. [Submission
  headers](https://lists.openwall.net/linux-kernel/2026/09/19/112) ·
  [Reviewer listing](/home/sasha/linux-cve/MAINTAINERS:22941)
- **4.3 Record:** There is no linked incident report or named reporter.
  The local RCU documentation independently describes this precise
  timing window as rare and observed in practice. It establishes that
  the warning can be stale. The subsequent panic follows from the local
  code when the policy is enabled. A count of affected users is
  unavailable. [RCU stall documentation](/home/sasha/linux-
  cve/Documentation/RCU/stallwarn.rst:291)
- **4.4 Record:** The series groups miscellaneous RCU updates. The
  neighboring changes cover a lazy-shrinker underflow and extra task-
  dump information. The candidate applies and compiles independently of
  them. [Series cover letter](https://www.mail-archive.com/linux-
  kernel%40vger.kernel.org/msg2661970.html)
- **4.5 Record:** Stable-list mirror searches for the subject phrase and
  new diagnostic each returned zero matches. I found no stable-specific
  nomination or objection. Direct lore access failed, so the archive
  search is incomplete.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** The four modified functions are the panic helper, the
  self- and other-CPU normal stall reporters, and the expedited wait
  function listed in Phase 2.
- **5.2 Record:** `check_cpu_stall()` calls both normal reporters with
  its validated snapshot `gs2`. Both run with local interrupts disabled.
  The expedited wait is called by `rcu_exp_wait_wake()`. These three
  paths account for every call to the private panic helper. [Normal
  dispatch](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:829) ·
  [Expedited caller](/home/sasha/linux-cve/kernel/rcu/tree_exp.h:691)
- **5.3 Record:** The normal reporters perform diagnostics before
  invoking the helper. Separately, the grace-period kthread runs
  `rcu_gp_cleanup()`, which advances `rcu_state.gp_seq` at completion.
  The `sched_ext` hook can queue scheduler disablement and return true,
  which bypasses the remaining panic decision. [Grace-period
  completion](/home/sasha/linux-cve/kernel/rcu/tree.c:2253) · [Scheduler
  hook](/home/sasha/linux-cve/kernel/sched/ext/ext.c:5898)
- **5.4 Record:** The normal call chain is scheduler tick →
  `update_process_times()` → `rcu_sched_clock_irq()` → `rcu_pending()` →
  `check_cpu_stall()` → normal reporter → panic helper. This is an
  operational kernel path. I found no evidence that an unprivileged user
  can deliberately produce the timing. [Timer entry](/home/sasha/linux-
  cve/kernel/time/timer.c:2469) · [RCU tick handler](/home/sasha/linux-
  cve/kernel/rcu/tree.c:2729) · [Stall check](/home/sasha/linux-
  cve/kernel/rcu/tree.c:3744)
- **5.5 Record:** `rcu_dump_cpu_stacks()` already stops backtracing when
  the sequence changes. The other-CPU reporter uses the same evidence to
  identify an ended stall. The candidate extends that established
  decision to the panic boundary. [Existing backtrace
  check](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:405)

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `HEAD` is `1a0388846138`, tagged **v7.3.6**. The local
  other-CPU reporter prints the recovery diagnostic at line 686 and
  reaches the unchecked helper at line 706.
  [Diagnostic](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:686) ·
  [Panic call](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:706)
- **6.2 Record:** `git apply --check --index` passed. Applying the patch
  to temporary copies produced both upstream postimage blob IDs exactly.
  The patched `kernel/rcu/tree.o` built with x86-64 SMP and
  `CONFIG_TREE_RCU=y`.
- **6.3 Record:** Inspection of all helper calls, the helper body, and
  path-limited history found no equivalent local fix. The existing
  expedited diagnostic and stack-dump check do not prevent this normal-
  path panic.

## Phase 7 — Subsystem context

- **7.1 Record:** **CORE** — Tree RCU. The changed decision runs during
  stall reporting on kernels built with `CONFIG_TREE_RCU`. [RCU build
  rule](/home/sasha/linux-cve/kernel/rcu/Makefile:16)
- **7.2 Record:** The last 20 local `kernel/rcu/` commits show active
  maintenance, including grace-period, SRCU, and torture-test changes.
  The history in Phase 3 establishes that this particular defect is
  longstanding.

## Phase 8 — Impact and risk

- **8.1 Record:** The false panic affects Tree RCU systems with
  `kernel.panic_on_rcu_stall` enabled. The local default is off. With
  the policy off, the patch can still log a stale warning and avoid
  adding it to the helper’s panic counter. [Local
  sysctls](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:19) · [Sysctl
  documentation](/home/sasha/linux-cve/Documentation/admin-
  guide/sysctl/kernel.rst:945)
- **8.2 Record:** A normal grace period crosses the warning deadline and
  ends before the final check. For the old code to panic, the scheduler
  hook must return false, the configured stall threshold must be
  reached, and panic-on-stall must be enabled. RCU documents this
  completion timing as rare.
- **8.3 Record:** **CRITICAL when triggered** — the kernel explicitly
  calls `panic("RCU Stall\n")` after the reported grace period has
  recovered. The verified impact is loss of availability. [Local panic
  decision](/home/sasha/linux-cve/kernel/rcu/tree_stall.h:162)
- **8.4 Record:** **High benefit for affected systems, low backport
  risk.** The patch prevents a machine-wide failure with one sequence
  read on the normal warning path. A persistent stall still counts
  toward panic, scheduler ejection retains priority, and expedited
  callers retain their prior behavior.

## Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting comprises the documented
  timing window, the local fall-through to `panic()`, a clean
  application, a successful object build, and passing branch tests. The
  limits are the rare timing, the opt-in panic policy, the residual
  interval after the final read, and the expedited path being outside
  the fix. An end-to-end runtime observation of this panic and
  independent patch-specific testing remain unverified.
- **9.2 Record:** The six requested stable criteria are assessed below.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Sequence semantics verified,
  patched object compiled, seven isolated helper decisions passed. |
  | Fixes a real user-affecting bug | PASS | RCU documents the timing,
  and the local code can panic after detecting recovery. |
  | Important issue | PASS | Avoids an unnecessary system panic. |
  | Small and contained | PASS | +10/−4 across two Tree RCU headers. |
  | No new feature or API | PASS | Changes a private helper and its
  callers. |
  | Applies to the local tree | PASS | Clean index check, exact
  postimages, successful build. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  runtime correctness fix.
- **9.4 Record:** The technical evidence supports taking the upstream
  commit as written for v7.3.6.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit by subject in path-limited history.
Read `git show --format=fuller` and verified the body, author, and sole
trailer. |
| 2 | Inspected the complete diff, `--numstat`, raw blob IDs, and `git
diff --check`. Confirmed all four function changes and the +10/−4 scope.
|
| 3 | Ran line-limited `git blame`, path-limited message and pickaxe
searches, and `git show` on the introducing and related changes. `git
merge-base --is-ancestor` placed `088e9d253d3a` outside v4.7, inside
v4.8-rc1 and v4.8, and in local `HEAD`. Checked the author’s RCU history
and `MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Lore returned server errors,
including HTTP 503 on retry and HTTP 403 for direct message and mbox
requests. Two alternate lore hosts timed out. Retrieved the LKML mirror
messages, inspected recipients, thread navigation and cover letters, and
independently computed the same patch ID `d6578b1f796d` for both
postings and the commit. Searched the stable-list mirror by subject and
diagnostic. |
| 5 | Used source search and function-body inspection for all callers,
the timer path, grace-period sequence writers, the `READ_ONCE()`
accessor, scheduler ejection, and the existing diagnostic guards. |
| 6 | Verified `git describe HEAD`, Makefile version fields, file
history, matching preimages, clean index application, and exact
postimages. Built the isolated patched object and confirmed that it
contains the new diagnostic. The temporary source copy produced a Git
attributes warning during application. Both resulting blob hashes
matched upstream. The tracked checkout remained clean. |
| 7 | Checked the RCU Kbuild rule, maintainer entry, and last 20 path-
limited subsystem commits. |
| 8 | Read the local sysctl and stall-warning documentation. Ran the
actual patched helper in an isolated harness with scheduler, logging,
and panic effects stubbed. Seven calls verified scheduler deferral,
stale-warning exclusion from the threshold, live-stall counting and
panic, disabled panic policy, and the expedited `NULL` argument. |
| 9 | Checked the six criteria against the local stable rules and the
results above. Full-kernel runtime behavior under this timing, an
incident count, an unprivileged trigger, and exhaustive lore review
history remain unverified. |

**YES**

 kernel/rcu/tree_exp.h   |  2 +-
 kernel/rcu/tree_stall.h | 12 +++++++++---
 2 files changed, 10 insertions(+), 4 deletions(-)

diff --git a/kernel/rcu/tree_exp.h b/kernel/rcu/tree_exp.h
index 81d42b6e2e312..01bdbd7e28cca 100644
--- a/kernel/rcu/tree_exp.h
+++ b/kernel/rcu/tree_exp.h
@@ -678,7 +678,7 @@ static void synchronize_rcu_expedited_wait(void)
 
 		nbcon_cpu_emergency_exit();
 
-		panic_on_rcu_stall(&rcu_exp_stall_cpumask);
+		panic_on_rcu_stall(&rcu_exp_stall_cpumask, NULL, 0);
 	}
 }
 
diff --git a/kernel/rcu/tree_stall.h b/kernel/rcu/tree_stall.h
index 091e7850ab6ec..93ba31a619b67 100644
--- a/kernel/rcu/tree_stall.h
+++ b/kernel/rcu/tree_stall.h
@@ -159,7 +159,8 @@ static int __init check_cpu_stall_init(void)
 early_initcall(check_cpu_stall_init);
 
 /* If so specified via sysctl, panic, yielding cleaner stall-warning output. */
-static void panic_on_rcu_stall(const struct cpumask *stalled_mask)
+static void panic_on_rcu_stall(const struct cpumask *stalled_mask,
+			       unsigned long *gsp, unsigned long gp_seq)
 {
 	static int cpu_stall;
 
@@ -170,6 +171,11 @@ static void panic_on_rcu_stall(const struct cpumask *stalled_mask)
 	if (scx_rcu_cpu_stall(stalled_mask))
 		return;
 
+	if (gsp && rcu_seq_current(gsp) != gp_seq) {
+		pr_err("INFO: Stall ended before panic check.\n");
+		return;
+	}
+
 	if (++cpu_stall < sysctl_max_rcu_stall_to_panic)
 		return;
 
@@ -703,7 +709,7 @@ static void print_other_cpu_stall(unsigned long gp_seq, unsigned long gps)
 
 	nbcon_cpu_emergency_exit();
 
-	panic_on_rcu_stall(&rcu_stall_cpumask);
+	panic_on_rcu_stall(&rcu_stall_cpumask, &rcu_state.gp_seq, gp_seq);
 
 	rcu_force_quiescent_state();  /* Kick them all. */
 }
@@ -758,7 +764,7 @@ static void print_cpu_stall(unsigned long gp_seq, unsigned long gps)
 
 	cpumask_clear(&rcu_stall_cpumask);
 	cpumask_set_cpu(smp_processor_id(), &rcu_stall_cpumask);
-	panic_on_rcu_stall(&rcu_stall_cpumask);
+	panic_on_rcu_stall(&rcu_stall_cpumask, &rcu_state.gp_seq, gp_seq);
 
 	/*
 	 * Attempt to revive the RCU machinery by forcing a context switch.
-- 
2.53.0

