Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873606;
	b=YIPZqI6HF2ViSb3nDjZ4+YvYMshFI5U7KCPjmV4HaueSDmY+Lje4pVCmNTEAd+kpBwqz
	 gq2CcwqPwJB9+RFdIhUwGwRwTD4+2j7VFik4pDtPpZ1YSFMo+KO7Ia03pDPcxVmpkblnd
	 zeyLf6S6voYJ09+y4Ko6XMe0AXkzCAApenVgZGMZDchyoQnK/thixeZmFYt2fX0gg6R/4
	 QzU1vcv2ATBRM9s+09Wp4NxQqCkAO1Y8f2e6x4SL459/1EYR9jCbG0EkvzVKSAW0SU7Dm
	 n6NtbcHginpsHNWOb8ogQwiGjIclGrWJGrbNRZL/dcavxyHnJahJ38HvRineqPb0eFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aD+b6q9xZGE3NJ3erjCSQGFr31fpzy1Ky9hUmTqTSG0=;
	b=um+1zBLylnx6nEtJzoPMoKmZBwcLrgU46bD92VyruylmWU9Z1TSYXHbzGdljkKz6eSgV
	 QS8WkXDMM6gxcsvSbWejhxVPzy7XLwdEsbdwxQgTbNQIfFaPLm4U0FoXZW0c/xwSFz74t
	 vNzj0lUOaPHsYRLcpe/MjEtcLLzMzrFRej0qhCIOkjIpiTOABde6uyGcBwwWOyNLU1EPB
	 guZOES9g/hGOs1ThOe9fmCIM34ZdoxxUPKxlFVwCTqyMaJh5FpUV+teyYG2kEDPD11PSx
	 LOcVkGZNK3DxpKc0xukXeUNca3hn+MxFlIfFNQ8VlJPE9suhuYJBOYrDdbGIr9RUULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWKFl5F2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83C516079618;
	Mon, 21 Dec 2026 17:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWKFl5F2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 499101F000D9;
	Mon, 21 Dec 2026 17:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873606;
	bh=aD+b6q9xZGE3NJ3erjCSQGFr31fpzy1Ky9hUmTqTSG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QWKFl5F2GTvbHlkkdaOUh0EUjdf3HLhbZQlU84zAOLsMS3AoEozMrdVwR0yoMgC1D
	 fhThgmIky0w75OkxTdQlDx3QNwYVVv1JtPW+8i447iCt4utr8WyENS19/u470hTjZp
	 fzADzGdgbFyRvnVAfDXZImjWWJMVcwH0Lr8QOJFbgPmHJNPlEt4ZsQpWlShlxp6I/T
	 4FcmOAFA0OjaW2lcjnrJ7vOmegxpSoDVxTxSPQcWyAQaYvadngMk42E5hg8LoGYLcF
	 kY85Cn/ByN9k8LKxWD0zz0mgXFSdpNGrTNkeretFEc52cGWtbUj0zrWVWwXWJqDX2N
	 8E3SRcHn3Ms4A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Wanwu Li <liwanwu@kylinos.cn>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] sched_ext: Make scx_locked_rq() return NULL from NMI
Date: Mon, 21 Dec 2026 11:52:16 -0500
Message-ID: <20261221171316.1184659-221-sashal@kernel.org>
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

From: Wanwu Li <liwanwu@kylinos.cn>

[ Upstream commit 8848333264b73cb6617fc04e11c245ab1bd22b28 ]

scx_locked_rq() reads the per-CPU scx_locked_rq_state, which tracks the
rq locked by the context running on the CPU. Tracing progs can call
kfuncs from NMI, and an NMI interrupts - rather than replaces - the
context that set scx_locked_rq_state, so a non-NULL read from NMI
falsely tells the caller that it holds the interrupted context's rq
lock.

Three "any"-category kfuncs read scx_locked_rq() on their success path
and take an unsafe fast path on a non-NULL return:

 - scx_bpf_task_set_slice() writes p->scx.slice directly, racing
   update_curr_scx()'s non-atomic read-modify-write of the same field.
 - scx_bpf_dsq_nr_queued() resolves %SCX_DSQ_LOCAL to
   (scx_locked_rq() ?: this_rq()) and can report the interrupted
   context's local DSQ length instead of the caller's.
 - scx_bpf_locked_rq() hands the interrupted context's rq to the BPF
   program, which may then operate on it as if it owned the rq lock.

Make scx_locked_rq() return NULL from NMI so that all three take their
unlocked paths: scx_bpf_task_set_slice() stashes the request into the
atomic p->scx.slice_oob for application under the rq lock,
scx_bpf_dsq_nr_queued() falls back to this_rq(), and
scx_bpf_locked_rq() reports an error and aborts the scheduler through
the NMI-safe exit path.

The kfuncs that take scheduler locks reject NMI calls through
scx_kf_allowed_ctx() before reaching scx_locked_rq(), and the internal
callers only run from struct_ops callbacks, which never run in NMI, so
no other caller is affected.

Suggested-by: Tejun Heo <tj@kernel.org>
Link: https://lore.kernel.org/r/d84b31727f04e1ed0d40042ba1c09e61@kernel.org
Signed-off-by: Wanwu Li <liwanwu@kylinos.cn>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 tree still has the bug: an NMI tracing program can observe
another context’s runqueue lock and take the locked fast paths. The fix
is a four-line `in_nmi()` reject in `scx_locked_rq()` and is safe to
take on its own here.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [sched_ext] [Make] `scx_locked_rq()` return NULL from NMI so
callers stop treating the interrupted context’s rq lock as their own.

**Step 1.2**
Record: Tags present:
- Suggested-by: Tejun Heo <tj@kernel.org> (sched_ext maintainer)
- Link:
  https://lore.kernel.org/r/d84b31727f04e1ed0d40042ba1c09e61@kernel.org
- Signed-off-by: Wanwu Li <liwanwu@kylinos.cn>
- Signed-off-by: Tejun Heo <tj@kernel.org>

No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
stable. That absence is expected for this review and is not a reason to
reject the patch. No syzbot report.

**Step 1.3**
Record: Tracing BPF programs may call sched_ext kfuncs from NMI. NMI
nests on the context that wrote per-CPU `scx_locked_rq_state`, so a non-
NULL read falsely claims that rq lock. Three “any”-category kfuncs then
take an unsafe fast path:
- `scx_bpf_task_set_slice()` stores `p->scx.slice` directly and races
  `update_curr_scx()`’s non-atomic read-modify-write
- `scx_bpf_dsq_nr_queued()` reports the interrupted context’s local DSQ
  length for `%SCX_DSQ_LOCAL`
- `scx_bpf_locked_rq()` returns that rq to BPF as if the caller owned
  the lock

The intended result is the existing unlocked paths: stash the slice in
atomic `p->scx.slice_oob`, fall back to `this_rq()`, or `scx_error()`
and abort through the NMI-safe exit path. No kernel version range is
named.

**Step 1.4**
Record: This is an explicit bug fix, not a cleanup. The subject and body
describe a false lock claim and the races that follow.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `kernel/sched/ext/internal.h`. One function,
`scx_locked_rq()`. About +9/−0. Single-file surgical change.

**Step 2.2**
Record: Before, `scx_locked_rq()` always returned
`__this_cpu_read(scx_locked_rq_state)`. After, `unlikely(in_nmi())`
returns NULL first. Every caller, NMI or not, goes through this inline.
Non-NMI behavior is unchanged.

**Step 2.3**
Record: [Race / false lock ownership]. Mechanism: per-CPU lock tracking
does not distinguish the interrupted context from the NMI. Returning
NULL forces the unlocked paths that already exist for “no rq lock held.”

**Step 2.4**
Record: The change is obviously correct for the three kfuncs named in
the message. `in_nmi()` is the same test this tree already uses in
`scx_kick_cpu()` and `scx_finish_exit()`. Regression risk on the non-NMI
path is none. Risk is only if some caller that really runs in NMI
dereferences the result or takes a lock when it sees NULL. That was
checked in Phases 5–6: those callers are not reachable from NMI in this
tree.

## Phase 3: Git history

**Step 3.1**
Record: `scx_locked_rq()` was introduced by `0c2b8356e43022` (Tejun Heo,
2025-09-03) and is unchanged in this tree. The direct slice write that
makes a non-NULL result unsafe landed in `46a85ae6fe5b46` (2026-07-13,
“Tie cpu occupancy to SCX_CAP_BASE through the task slice”).
`%SCX_DSQ_LOCAL` resolution via `scx_locked_rq()` landed in
`3dd52416e44a70` (2026-08-11). Both are ancestors of HEAD. The bug is in
code this tree already has, not in something added after 7.3 branched.

**Step 3.2**
Record: No Fixes: tag. Not applicable. The introducing behavior is the
combination of per-CPU lock tracking (2025) and the locked fast paths
(July–August 2026), all present here.

**Step 3.3**
Record: Recent `kernel/sched/ext/` history is active bugfix work
(stalls, UAF, bypass). This change is patch 1/2 of “two more context-
safety fixes.” Patch 2/2 is a separate idle-nodemask irqsave fix and is
not a prerequisite. An earlier for-7.4 commit, “Reject NMI calls to
lock-taking kfuncs,” adds `scx_kf_allowed_ctx()`, which this message
cites. That symbol is not in this tree (`git log --grep` on
`kernel/sched/ext/` is empty). The patch does not depend on it for
correctness here; see Phase 6.

**Step 3.4**
Record: Author Wanwu Li has only comment/NULL-deref fixes in this tree.
Tejun Heo, the sched_ext maintainer, suggested the approach and signed
off. He applied the series to `sched_ext/for-7.4`.

**Step 3.5**
Record: The diff only needs `in_nmi()`, `scx_locked_rq_state`, and the
existing unlocked paths (`slice_oob`, `this_rq()`, `scx_error()`). All
of those exist. `scx_claim_exit()` is documented in this tree as lock-
free and safe from NMI (`f883dbb64ca53` is an ancestor). The patch can
apply standalone.

## Phase 4: Mailing list

**Step 4.1**
Record: lore.kernel.org returned 403. The submission is message-id
`20260903035719.721445-1-liwanwu@kylinos.cn` (Thu, 3 Sep 2026), patch
1/2. Tejun applied 1–2 to `sched_ext/for-7.4` (reply
`7567d46cf1bbae3377b0c84aa5e4a030@kernel.org`). The v7.4 pull (19 Oct
2026) lists this commit among NMI/IRQ nesting hardening that “could
hard-lock the CPU or pick a wrong idle CPU.” No NAK. No stable
nomination in the thread. The committed diff matches the submitted diff.

**Step 4.2**
Record: Recipients were Tejun Heo, Andrea Righi, David Vernet, Changwoo
Min, Emil Tsalapatis, `sched-ext@lists.linux.dev`, and `linux-kernel`.
The maintainer applied it. `b4 dig -c` was not run: the commit is not in
this checkout and no SHA was supplied.

**Step 4.3**
Record: No Reported-by, bugzilla, or syzbot link. The bug was found by
an NMI kfunc audit, not a user crash report. Severity is from the code,
not a reporter count.

**Step 4.4**
Record: Series mate is “Protect the idle-search scratch nodemask with
irqsave” (different bug). Prerequisite-by-narrative is “Reject NMI calls
to lock-taking kfuncs” (`20260902093611.52651-1`), which adds
`scx_kf_allowed_ctx()` and rejects NMI in `scx_bpf_destroy_dsq`,
`scx_bpf_dsq_reenq`, `scx_bpf_cpuperf_set` / `scx_bpf_cidperf_set`, DSQ
iterators, and sub-cap grant/revoke. That commit is for 7.4 and is not
in v7.3.6. This patch does not need it to compile or to be safe; see
Phase 6.

**Step 4.5**
Record: No stable-list discussion found. The v7.4 pull describes the NMI
series as lockup hardening, not as something deliberately kept out of
stable.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Only `scx_locked_rq()` is modified. Callers in this tree:
`switch_rq_lock()`, `scx_dsq_move()`, `scx_bpf_task_set_slice()`,
`scx_bpf_dsq_nr_queued()`, `scx_bpf_dsq_reenq()`, `scx_cpuperf_set()`,
`scx_bpf_locked_rq()`, the `SCX_CALL_OP*` macros,
`scx_bpf_sub_dispatch()`, and `select_cpu_from_kfunc()`.

**Step 5.2**
Record: `BPF_PROG_TYPE_TRACING` may call the “any”, “idle”, and “cid”
sets unless the kfunc is in `scx_kfunc_ids_no_tracing`
(`scx_kfunc_context_filter()`). Registered for tracing and calling
`scx_locked_rq()`:
- `scx_bpf_task_set_slice` — NULL takes `set_task_slice_oob()`
  (atomic64). No lock.
- `scx_bpf_dsq_nr_queued` — `scx_locked_rq() ?: this_rq()` is a read.
- `scx_bpf_dsq_reenq` — uses `locked_rq ?: this_rq()`. NULL selects
  `schedule_deferred()` (irq_work) instead of
  `schedule_deferred_locked()`, which writes `rq->scx.flags` under the
  assumption the caller holds the rq lock. The `deferred_reenq_lock`
  acquisition is pre-existing and happens either way.
- `scx_bpf_locked_rq` — NULL calls `scx_error()` and returns NULL.
  `scx_claim_exit()` is lock-free and marked NMI-safe;
  `scx_finish_exit()` already skips `stack_trace_save()` when
  `in_nmi()`.

Not reachable from tracing, so not from an NMI BPF program:
- `scx_bpf_cpuperf_set` / `scx_cpuperf_set` are in
  `scx_kfunc_ids_no_tracing`. A NULL result would take the rq lock;
  tracing cannot call them.
- `scx_bpf_dsq_move` is only in the unlocked and dispatch sets.
- `scx_bpf_sub_dispatch` is dispatch-only. A NULL rq would be
  dereferenced (`cpu_of(rq)`), but tracing cannot call it.
- select_cpu kfuncs take `pi_lock` when `scx_locked_rq()` is NULL, and
  `idle.c` registers them only for `STRUCT_OPS` and `SYSCALL`, with a
  comment that they must stay out of tracing.

`SCX_CALL_OP*` and `switch_rq_lock()` run from scheduler ops while the
rq lock is held. Those ops are task, softirq, or hardirq context. The
NMI hardlockup path (`scx_hardlockup()` → `handle_lockup()` →
`scx_vexit()`) does not call `scx_locked_rq()`.

**Step 5.3**
Record: The inline itself only calls `in_nmi()` and `__this_cpu_read()`.
The unlocked callees are `set_task_slice_oob()` (`atomic64_set`),
`this_rq()` plus `READ_ONCE` of `local_dsq.nr`, and `scx_error()` →
`scx_vexit()` → `scx_claim_exit()` plus `irq_work_queue()`.

**Step 5.4**
Record: Reachable from userspace only as a privileged BPF tracing
program (`BPF_PROG_TYPE_TRACING` is explicitly allowed to call these
kfuncs) attached to a function that runs in NMI, and only when that NMI
interrupts an SCX section that has set `scx_locked_rq_state`. The rq
lock is taken with IRQs disabled, so hardirq cannot nest; NMI can. That
is a real window, not a hypothetical one, but it is config- and
workload-specific (`CONFIG_SCHED_CLASS_EXT` plus such a tracing
program).

**Step 5.5**
Record: The same NMI rule already exists for `scx_bpf_kick_cpu()`
(`in_nmi()` → `scx_error()`). Lock-taking siblings (`destroy_dsq`, DSQ
iteration, cpuperf set, sub-cap grant/revoke) are still unguarded in
this tree; that is the other for-7.4 patch, not a hole this one opens.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`. `scx_locked_rq()` at
`kernel/sched/ext/internal.h:2326` is the unfixed read. All three fast
paths and `slice_oob` exist. The bug is in this tree.

**Step 6.2**
Record: Clean apply. The function body matches the patch context.
`internal.h` includes `../sched.h`, which includes `<linux/interrupt.h>`
and `<linux/sched.h>` (and thus `in_nmi()`). No backport edit needed.

**Step 6.3**
Record: No later commit in this tree adds an `in_nmi()` check to
`scx_locked_rq()`. `git log --grep='scx_kf_allowed_ctx' --
kernel/sched/ext/` is empty. Nothing else fixes this false-lock bug.

`scx_kf_allowed_ctx()` missing does not make this patch unsafe. In
v7.3.6 the kfuncs that would take a scheduler lock on a NULL
`scx_locked_rq()` are not registered for `BPF_PROG_TYPE_TRACING`, and
struct_ops callbacks do not run in NMI (Tejun’s note on the sibling
patch: `ops.tick()` is the tick interrupt, not NMI). The one tracing-
reachable caller that both reads `scx_locked_rq()` and takes a lock,
`scx_bpf_dsq_reenq()`, takes `deferred_reenq_lock` on both the old and
new paths; NULL only stops it from calling `schedule_deferred_locked()`
and writing rq flags it does not own.

## Phase 7: Subsystem

**Step 7.1**
Record: Scheduler class `kernel/sched/ext/`. Criticality IMPORTANT: it
is the sched_ext class, config-gated by `CONFIG_SCHED_CLASS_EXT`, not a
universal path, and not staging.

**Step 7.2**
Record: Active. The last 30 commits on these files are 7.3-rc fixes
(stalls, UAF, bypass, proxy exec). The buggy fast paths are recent
(July–August 2026) and already merged here.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific. Users running a sched_ext scheduler who also
run a tracing program that calls these kfuncs from NMI.

**Step 8.2**
Record: Trigger is an NMI while `scx_locked_rq_state` is set (normal
during rq-locked SCX ops; IRQs are off, so only NMI nests) and a tracing
program calls one of those kfuncs. Privileged BPF only. Not a syscall
any unprivileged user can hit. The window is realistic on machines with
an NMI watchdog or perf NMIs if a tracing program is attached to an NMI-
context function; it is not the common sched_ext path.

**Step 8.3**
Record: Failure mode is a data race on `p->scx.slice` against
`update_curr_scx()` (lost slice update; the July commit treats slice as
the CPU-occupancy grant, including `SCX_CAP_BASE` revocation), a wrong
local DSQ count, and a rq pointer the caller does not own.
`scx_bpf_dsq_reenq()` can also take `schedule_deferred_locked()` and set
`SCX_RQ_BAL_CB_PENDING` without the rq lock. That is scheduler-state
corruption and can stall or mis-schedule tasks. It is not, by itself, a
guaranteed oops. Severity HIGH.

**Step 8.4**
Record: Benefit is high for the sched_ext + tracing-from-NMI case and
zero for everyone else (the check is `unlikely(in_nmi())`). Risk is very
low: one predicate, existing unlocked paths, non-NMI behavior unchanged,
maintainer-applied. Ratio favors backport.

## Phase 9: Synthesis

**Step 9.1**
For: real false lock ownership; slice RMW race; rq handed out without
the lock; rq-flag update from `schedule_deferred_locked()`; tiny and
obviously correct; unlocked and NMI-safe exit paths already in this
tree; Tejun suggested and applied it; applies cleanly to v7.3.6.

Against: narrow trigger (privileged tracing BPF in NMI, not every
sched_ext user); no crash report; the hard-lockup of lock-taking kfuncs
is a different commit that this tree also lacks. That other bug is not
introduced or widened by this patch.

Unresolved: the git SHA of the for-7.4 commit was not in this checkout,
so `b4 dig` was not run. The submitted patch text was verified from the
mailing-list copy.

**Step 9.2**
1. Obviously correct and tested? PASS — one predicate; maintainer
   applied it to for-7.4; behavior outside NMI is unchanged.
2. Fixes a real bug that affects users? PASS — false rq-lock ownership
   on a path the kernel registers for tracing programs.
3. Important? PASS — scheduler-state race (slice and rq flags), severity
   HIGH, not a cosmetic wrong count alone.
4. Small and contained? PASS — one inline, about nine lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS — buggy code and the unlocked fallbacks
   are present; no context conflict.

**Step 9.3**
Record: Not a device-id, quirk, DT, build, or documentation exception.
It qualifies as a normal bugfix.

**Step 9.4**
Backport it to this 7.3.6 tree. The false lock claim is real, the repair
is the unlocked paths this tree already has, and callers that would take
a lock or dereference NULL when `scx_locked_rq()` is NULL cannot run
from NMI here.

Verification:
- [Phase 1] Parsed subject and tags from the given message: Suggested-by
  and Signed-off-by Tejun Heo; Link to lore; no Fixes/Reported-
  by/syzbot/Cc stable
- [Phase 2] Diff is the `in_nmi()` early return in `scx_locked_rq()`
  only
- [Phase 2] Confirmed current body at `kernel/sched/ext/internal.h:2326`
  is the bare `__this_cpu_read`
- [Phase 2] Confirmed `scx_bpf_task_set_slice()` (`ext.c:9944`) writes
  `p->scx.slice` only when `scx_locked_rq()` matches, else
  `set_task_slice_oob()`
- [Phase 2] Confirmed `update_curr_scx()` (`ext.c:1420`) does a non-
  atomic `curr->scx.slice -= ...`
- [Phase 2] Confirmed `scx_bpf_dsq_nr_queued()` (`ext.c:10131`) uses
  `scx_locked_rq() ?: this_rq()`
- [Phase 2] Confirmed `scx_bpf_locked_rq()` (`ext.c:10934`) returns that
  rq or calls `scx_error()`
- [Phase 3] `git blame`: `scx_locked_rq()` from `0c2b8356e43022`
  (2025-09-03); direct slice path from `46a85ae6fe5b46` (2026-07-13);
  DSQ local resolution from `3dd52416e44a70` (2026-08-11)
- [Phase 3] `git merge-base --is-ancestor` for those two later commits
  against HEAD: both ancestors
- [Phase 3] `git log --grep='scx_kf_allowed_ctx' -- kernel/sched/ext/`:
  no match. `git grep scx_kf_allowed_ctx`: no match
- [Phase 3] `git log --oneline --grep=NMI -- kernel/sched/ext/`:
  `e06ece82d7b07` and `f883dbb64ca53` are present (NMI kick error and
  lock-free exit claim)
- [Phase 4] lore.kernel.org fetch of the Link URL: 403. Patch and
  Tejun’s “Applied 1-2 to sched_ext/for-7.4” retrieved from lore mirrors
  / openwall / lkml archives. Message-ids `20260903035719.721445-1` and
  `7567d46cf1bbae3377b0c84aa5e4a030`
- [Phase 4] Sibling patch `20260902093611.52651-1` adds
  `scx_kf_allowed_ctx()` and is not in this tree. v7.4 pull text
  describes NMI nesting as a hard-lock hazard
- [Phase 4] `b4 dig` not run: commit is not in this checkout and no SHA
  was given
- [Phase 5] `scx_kfunc_context_filter()` (`ext.c:11341`) allows tracing
  only for any/idle/cid and rejects `scx_kfunc_ids_no_tracing`
- [Phase 5] `scx_kfunc_ids_any` contains `scx_bpf_task_set_slice`,
  `scx_bpf_dsq_nr_queued`, `scx_bpf_dsq_reenq`, `scx_bpf_locked_rq`.
  Registered for `BPF_PROG_TYPE_TRACING` at `ext.c:11526`
- [Phase 5] `scx_bpf_cpuperf_set` is in `scx_kfunc_ids_no_tracing`.
  select_cpu kfuncs are not registered for tracing (`idle.c:1566`).
  `scx_bpf_sub_dispatch` is dispatch-only
- [Phase 5] `scx_claim_exit()` comment at `ext.c:7025`: “Lock-free and
  safe to call from any context including NMI.” `scx_finish_exit()`
  skips the backtrace when `in_nmi()`
- [Phase 5] `scx_hardlockup()` does not call `scx_locked_rq()`
- [Phase 5] `schedule_deferred_locked()` writes `rq->scx.flags` and
  asserts the rq lock; `schedule_deferred()` queues irq_work
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`
- [Phase 6] `in_nmi()` is provided via `preempt.h` / `interrupt.h`
  included from `kernel/sched/sched.h`, which `internal.h` includes
- [Phase 8] Trigger and failure mode verified from the kfunc bodies
  above, not from a bug report
- UNVERIFIED: mainline commit SHA (not in this tree). No user or syzbot
  reproduction was found. Whether a given BPF program writes `struct rq`
  fields after `scx_bpf_locked_rq()` depends on that program; the kernel
  side of the false return was verified

**YES**

 kernel/sched/ext/internal.h | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index f12d15b059f41..baa02f88ca098 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -2349,6 +2349,15 @@ static inline void scx_schedule_reenq_local(struct rq *rq, u64 reenq_flags)
  */
 static inline struct rq *scx_locked_rq(void)
 {
+	/*
+	 * Tracing progs can call kfuncs from NMI. scx_locked_rq_state tracks
+	 * the rq locked by the interrupted context, so a non-NULL read from
+	 * NMI would falsely claim its lock. Return NULL from NMI so that
+	 * callers take their unlocked paths.
+	 */
+	if (unlikely(in_nmi()))
+		return NULL;
+
 	return __this_cpu_read(scx_locked_rq_state);
 }
 
-- 
2.53.0

