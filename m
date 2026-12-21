Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873359;
	b=u+W+wjGfh+Z3ljobVRHT40UP0JcOpDEbeuEH1L8rTf5kHHFllU+KDbb7SqFjpNguSog/
	 WTi+Fy9PpjJ90JyFUUMvoIfziuHahSaCOnGrQGVr33bZyiZYaEESS1peowkseGipYQdrx
	 wqQ4qh5L6WbuzH7WTktQitrXKkOyljbYKOz8Z1JfZwCfEGLyktN83Qs8h1UtUSbir5kHF
	 I/EozlEWTXIF06pQ06F6XsHfs7Q7UpL+i9U+vieiu0Cx34HO3h0nMVepj0h5znqawVgig
	 OdmXoSZqBE+AaqrzDTlEvKj2kdWjNTkpGAemBdTu26QmVdzTq9MRTmVZEogY5Kjy52w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873359;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HlWSkqvOF3p+H292na0sc3HVt7xsE62ajaLcGiezHPY=;
	b=Q0dN6HiEMWlFMoNzThM1GXgz2BfW4o31kPRRc3F+fodur+O/+lUhDTll3ZVJYKEIV7e5
	 TCLCA5IySkOJLozftpy5Mto9HBAoJDSOwYK8eZKv6r1vW/5B/vo0PP88M3rGCSTgMI9l6
	 7AgWUGO4Z0gdFtkNdfX+xaEWY5ieW9/FSjw/xD0QQdQakZovvMAiTsBH/JlHYoe4d7JuP
	 Xpeg/ZuyV58ugkluT4zQIOyWAy13sgWklapgvVyh8wSmj+FQAujvswpmK+L+g+Tujd2LF
	 fNPI1PNLGhIqzK7wBnNBbheeLl6aAPK5BieLGA6mnhzMFF9J7G4o94Iu8p1Vqkc5PeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBiSYEyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB44E606BA6D;
	Mon, 21 Dec 2026 17:15:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KBiSYEyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061A61F000D9;
	Mon, 21 Dec 2026 17:15:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873359;
	bh=HlWSkqvOF3p+H292na0sc3HVt7xsE62ajaLcGiezHPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KBiSYEyTtkuSZI70+Z+Qfw8OtUZov8veTz6G5XGmCB3cIML4hXcyg1F7m5Md1D4bL
	 TYlkQrIVhPrtWMkj2bRp3zVdKBs2s1Kp5Z07BQqazr/RWdGDi0vI1mlvzOCCoxtIoD
	 SQW5pToXdrz1UX59kR8bXzCyl6+LuH9uUIG6ORV5LkgzDBmGfE3gxpMSmLYPuoPN4l
	 Q7s3sopvrwn4AAHmbGLMyD8URkVfrS8j65RM26qf7a8wh/SN+62rzfIlRoK62xn4RI
	 tTxZxZPwnNogZEg4odxU2LUONG2gQ6iN3LI7fKr0ux22khu6uVqJI9xvET012d67hN
	 Ue9mnTgCYWVWQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Wanwu Li <liwanwu@kylinos.cn>,
	Andrea Righi <arighi@nvidia.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] sched_ext: Reject NMI calls to lock-taking kfuncs
Date: Mon, 21 Dec 2026 11:50:04 -0500
Message-ID: <20261221171316.1184659-89-sashal@kernel.org>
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

[ Upstream commit c659e506f9a77d7a0e100d3555bccd5a44babf0e ]

commit e06ece82d7b0 ("sched_ext: Report NMI kicks with scx_error()") made
scx_bpf_kick_cpu() reject NMI calls, and its cover letter describes the
reachability: sched_ext kfuncs in the "any" category "are callable from
tracing progs that can attach to functions running in NMI", and an unlucky
call from there "could deadlock the machine". The fix in that series made
the error/exit path lock-free so scx_error() is safe to call from NMI. That
closes the *error* path of every kfunc, but not a kfunc's own
business-logic lock acquisition on its success path.

The remaining lock-taking kfuncs that scx_kfunc_context_filter() exposes to
BPF_PROG_TYPE_TRACING have the same hazard: if an NMI lands on a CPU whose
interrupted context already holds the lock, the kfunc's raw spinlock
acquisition spins forever and hard-locks the CPU:

 - scx_bpf_destroy_dsq()                    -> dsq->lock
 - scx_bpf_dsq_reenq()                      -> rq's deferred_reenq_lock
 - scx_bpf_cpuperf_set() / scx_bpf_cidperf_set() -> rq->lock
 - scx_bpf_sub_grant() / scx_bpf_sub_revoke()     -> pshard lock
   (via the shared sub_cap_preamble())
 - bpf_iter_scx_dsq_next() / bpf_iter_scx_dsq_destroy() -> dsq->lock
   (the reject is placed in bpf_iter_scx_dsq_new(), which is otherwise
    lockless, so next() and destroy() are no-ops while it leaves kit->dsq
    NULL)

As things stand, there is no scenario for reenqueueing, iterating a DSQ,
setting a performance target or granting sub-caps from NMI. The guards
defend against a buggy or malicious BPF program turning an "any"-category
kfunc into a machine-wide hard-lockup through the door that
scx_kfunc_context_filter() already opens. This matches the intent of
scx_bpf_kick_cpu()'s NMI check, which the commit cited above added not to
enable an NMI use case but to surface such a bug as a clean abort.

Route all of them through a new scx_kf_allowed_ctx() helper and reuse
scx_bpf_kick_cpu()'s existing in_nmi() check - now shared with its cid
equivalent scx_bpf_kick_cid() through scx_kick_cpu() - so the rule is
stated once and the coverage is auditable from one place. scx_error() is
already NMI-safe (commit f883dbb64ca5 ("sched_ext: Make exit claiming
lock-free")), so the reject-abort cannot deadlock the lock acquisition.
Kfuncs with an error return report -EDEADLK, the situation being avoided.

Read-only members of the reachable sets (dsq_peek, dsq_nr_queued,
cpuperf_cur/cap, sub_caps, the idle cpumask helpers and the cid lookups)
take no scheduler lock on the path a tracing program reaches them, and were
audited to that effect; they are correctly left unguarded. The select_cpu
kfuncs do take pi_lock, but scx_kfunc_context_filter() only exposes the
any/idle/cid sets to BPF_PROG_TYPE_TRACING, and struct_ops programs never
run in NMI, so no lock-taking path here is reachable from NMI.

Link: https://lore.kernel.org/r/20260901095652.1009104-1-liwanwu@kylinos.cn
Signed-off-by: Wanwu Li <liwanwu@kylinos.cn>
Acked-by: Andrea Righi <arighi@nvidia.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is Linux 7.3.6. This commit closes a real NMI hard-lockup
in sched_ext kfuncs that tracing programs can still call here, and it
should be backported.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [sched_ext] [Reject] NMI calls into lock-taking BPF kfuncs, so a
tracing program cannot spin forever on a scheduler raw spinlock.

**Step 1.2**
Record: No Fixes: tag. No Reported-by, Tested-by, Reviewed-by, or Cc:
stable. Link:
https://lore.kernel.org/r/20260901095652.1009104-1-liwanwu@kylinos.cn.
Acked-by: Andrea Righi <arighi@nvidia.com>. Signed-off-by: Wanwu Li
<liwanwu@kylinos.cn>, Tejun Heo <tj@kernel.org>. The cited parents are
e06ece82d7b0 and f883dbb64ca5. Absence of a Fixes: or Cc: stable tag is
expected for this review.

**Step 1.3**
Record: A BPF_PROG_TYPE_TRACING program can call "any"-set sched_ext
kfuncs, including from a function that runs in NMI. If that NMI
interrupts a context that already holds the kfunc's raw spinlock, the
kfunc spins forever and hard-locks the CPU. scx_bpf_kick_cpu() already
rejects this. The error path is NMI-safe after f883dbb64ca5, but the
success path of the other lock-taking kfuncs is not. There is no
legitimate NMI use of these operations; the guard turns the lockup into
an scx_error() abort (-EDEADLK where the kfunc returns an errno).

**Step 1.4**
Record: Not a hidden fix. The subject and body describe a deadlock/hard-
lockup directly.

## Phase 2: Diff analysis

**Step 2.1**
Record: Three files. kernel/sched/ext/ext.c (guards in scx_kick_cpu,
scx_bpf_destroy_dsq, bpf_iter_scx_dsq_new, scx_bpf_dsq_reenq,
scx_bpf_cpuperf_set, scx_bpf_cidperf_set), kernel/sched/ext/internal.h
(new __scx_kf_allowed_ctx() / scx_kf_allowed_ctx()),
kernel/sched/ext/sub.c (guard in sub_cap_preamble(), covering
scx_bpf_sub_grant() and scx_bpf_sub_revoke()). Roughly 40 lines, one
helper plus early returns. Single-subsystem, surgical.

**Step 2.2**
Record:
- scx_kick_cpu(): the existing in_nmi() reject moves into the shared
  helper. Non-NMI kicking is unchanged. scx_bpf_kick_cid() is covered
  because it calls scx_kick_cpu().
- scx_bpf_destroy_dsq(): returns before destroy_dsq() if in NMI.
  destroy_dsq() takes dsq->lock with raw_spin_lock_irqsave().
- bpf_iter_scx_dsq_new(): returns -EDEADLK before kit->dsq is set.
  next() and destroy() already no-op when kit->dsq is NULL, and those
  two take dsq->lock.
- scx_bpf_dsq_reenq(): returns before schedule_dsq_reenq(), which takes
  rq->scx.deferred_reenq_lock. scx_bpf_reenqueue_local___v2() calls this
  and is covered.
- scx_bpf_cpuperf_set() / scx_bpf_cidperf_set(): return before
  scx_cpuperf_set(), which takes the target rq lock when scx_locked_rq()
  is NULL. cidperf_set returns -EDEADLK.
- sub_cap_preamble(): returns -EDEADLK before the pshard-lock section in
  grant/revoke. Callers are only those two kfuncs.

**Step 2.3**
Record: [Deadlock / hard lockup] NMI does not honor irqsave. A raw
spinlock held by the interrupted context is taken again from NMI and
never released. The fix bails out before the lock acquisition and
reports through the already NMI-safe scx_error() path.

**Step 2.4**
Record: The check is the same unlikely(in_nmi()) test already used by
scx_kick_cpu(). On every non-NMI path it is a false branch and behavior
is unchanged. The abort cannot itself take the scheduler locks:
scx_claim_exit() is lock-free and documented as NMI-safe, and the kick
path already calls scx_error() from NMI. No new API, no data-structure
change. Regression risk is low.

## Phase 3: Git history

**Step 3.1**
Record: The kick NMI reject was introduced by 8b75c71f23e52 (2026-07-13)
and switched to scx_error() by e06ece82d7b0 (2026-07-27).
destroy_dsq()'s kfunc body dates to 2024–2026 and still calls
destroy_dsq() with no NMI test. bpf_iter_scx_dsq_new() dates to
650ba21b131e (2024-07-08). scx_bpf_dsq_reenq() dates to 9c34c5074d1b
(2026-03-07). All of that code is in this tree.

**Step 3.2**
Record: No Fixes: tag. The two commits the message depends on are both
ancestors of HEAD: e06ece82d7b078b511d36fbaca46df231c647e16 and
f883dbb64ca53f75d9006d1e73180c9d9ecfc9a2. scx_claim_exit() in this tree
is explicitly "Lock-free and safe to call from any context including
NMI."

**Step 3.3**
Record: This tree already has two related but different fixes:
e62ca4fcc7148 ("Reject rq-lock-taking kfuncs in tracing programs") and
008b4e9bb2976 ("Reject scx_bpf_sub_grant/revoke() in tracing programs").
They add scx_kfunc_ids_no_tracing so the verifier refuses
scx_bpf_cpuperf_set, scx_bpf_cidperf_set, scx_bpf_sub_grant, and
scx_bpf_sub_revoke from BPF_PROG_TYPE_TRACING. They do not list
scx_bpf_destroy_dsq, scx_bpf_dsq_reenq, or the DSQ iterator. Those three
stay in scx_kfunc_ids_any, which is registered for
BPF_PROG_TYPE_TRACING, and the filter allows them. Standalone relative
to those commits; not a "patch X/Y" series.

**Step 3.4**
Record: Author Wanwu Li has other sched_ext fixes in this tree (for
example 0a85182723b65). Tejun Heo is the sched_ext maintainer and
applied the patch. Andrea Righi, who reviewed the NMI-safe exit work,
acked it.

**Step 3.5**
Record: Depends on NMI-safe scx_error() and on the existing kick helper.
Both are present. The patched function bodies match this tree.
scx_kf_allowed_ctx() is new and has no prior dependency. Can apply
standalone.

## Phase 4: Mailing list

**Step 4.1**
Record: b4 retrieved the thread
20260901095652.1009104-1-liwanwu@kylinos.cn (13 messages). v1 (1 Sep
2026) used scx_kfunc_nmi_safe() and -EBUSY, and put iterator checks on
next/destroy. Andrea asked whether the mutating kfuncs should be removed
from the tracing set entirely. Tejun rejected a full ban because kicking
or reenqueueing from a trace event is useful. v2/v3 incorporated his
review: one scx_kf_allowed_ctx() helper, the iterator reject only in
bpf_iter_scx_dsq_new(), unlikely(!sch) in destroy_dsq. Tejun applied v3
to sched_ext/for-7.4 on 2 Sep 2026, restoring the inline-plus-macro form
that matches the committed diff, and corrected the commit text to say
struct_ops never runs in NMI (ops.tick() runs from the tick interrupt).
No NAK. Lore HTML itself was blocked by the site's bot check; the mbox
from b4 is the source.

**Step 4.2**
Record: Reviewers on the thread are Andrea Righi and Tejun Heo. Tejun is
the maintainer and applied it.

**Step 4.3**
Record: No syzbot or bugzilla report. The reachability argument is the
same one already accepted for scx_bpf_kick_cpu() in e06ece82d7b0. A
later bot note on v2 pointed at a separate, non-lockup bug in
scx_bpf_task_set_slice() (an NMI seeing the interrupted context's
scx_locked_rq() and writing p->scx.slice directly). Tejun scoped that
out of this patch: make scx_locked_rq() return NULL in NMI in a follow-
up. That follow-up is not in this tree (scx_locked_rq() is still a plain
__this_cpu_read). It is a data race, not the hard lockup this commit
fixes, and it does not make this commit incorrect.

**Step 4.4**
Record: Single patch, three revisions, applied version is v3 plus the
maintainer's two edit notes. The author said a follow-up would cover
scx_locked_rq() and a preempt-only idle-mask scratch buffer. Tejun
treated the scratch-buffer case as out of scope ("as long as the machine
doesn't crash"). This commit does not depend on those follow-ups.

**Step 4.5**
Record: No stable-list discussion was retrieved. The public-inbox web UI
returned an Anubis challenge, so a stable-archive search could not be
read. That absence is not used as a reason to reject the fix.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: Modified or newly guarded: scx_kick_cpu, scx_bpf_destroy_dsq,
bpf_iter_scx_dsq_new, scx_bpf_dsq_reenq, scx_bpf_cpuperf_set,
scx_bpf_cidperf_set, sub_cap_preamble. Added: __scx_kf_allowed_ctx /
scx_kf_allowed_ctx.

**Step 5.2**
Record: These are __bpf_kfunc entry points. scx_kfunc_set_any is
registered for BPF_PROG_TYPE_STRUCT_OPS, BPF_PROG_TYPE_TRACING, and
BPF_PROG_TYPE_SYSCALL. For a non-struct_ops program the filter allows a
kfunc when it is in the any/idle/cid sets and not in
scx_kfunc_ids_no_tracing. Tracing callers are the NMI-relevant ones.
sub_cap_preamble() is called only from scx_bpf_sub_grant() and
scx_bpf_sub_revoke().

**Step 5.3**
Record: destroy_dsq() takes dsq->lock. schedule_dsq_reenq() takes
rq->scx.deferred_reenq_lock. bpf_iter_scx_dsq_next/destroy take
dsq->lock. scx_cpuperf_set() takes the rq lock. grant/revoke take pshard
locks. scx_error() goes through scx_vexit() to scx_claim_exit() and
irq_work_queue().

**Step 5.4**
Record: Reachable from userspace by loading a tracing program
(fentry/tp_btf and similar) that calls these kfuncs and attaching it to
a function that runs in NMI. That requires BPF privileges, not an
unprivileged syscall, but it is the same door the maintainer already
closed for kick_cpu. Struct_ops callbacks do not run in NMI, so the new
branches stay false for normal scheduler ops.

**Step 5.5**
Record: In this tree the October tracing bans already stop cpuperf_set,
cidperf_set, sub_grant, and sub_revoke at load time. The runtime guards
on those four are redundant here and harmless. The hole that remains is
destroy_dsq, dsq_reenq / reenqueue_local, and the DSQ iterator. Read-
only helpers that were spot-checked (scx_bpf_dsq_peek,
scx_bpf_dsq_nr_queued, scx_bpf_get_possible_cpumask) do not take those
locks. scx_bpf_sub_kill_bstr() uses the NMI-safe exit path rather than a
scheduler spinlock. scx_bpf_task_set_slice() still has the separate NMI
data-race noted in review; this commit does not claim to fix it.

## Phase 6: This tree

**Step 6.1**
Record: git describe HEAD is v7.3.6 (VERSION 7, PATCHLEVEL 3, SUBLEVEL
6). The buggy kfuncs and their locks are present. scx_kf_allowed_ctx()
is not. The bug was introduced when these kfuncs were exposed to
BPF_PROG_TYPE_TRACING, which this tree still does for the DSQ destroy,
reenqueue, and iterator kfuncs. CONFIG_SCHED_CLASS_EXT exists in
kernel/Kconfig.preempt.

**Step 6.2**
Record: Clean apply expected. The pre-change bodies of scx_kick_cpu,
destroy_dsq, bpf_iter_scx_dsq_new, scx_bpf_dsq_reenq,
scx_bpf_cpuperf_set, scx_bpf_cidperf_set, sub_cap_preamble, and the
scx_error() macro site in internal.h match the diff context. sub.c
includes internal.h. The no_tracing set lives elsewhere in ext.c and
does not overlap these hunks.

**Step 6.3**
Record: No earlier copy of this NMI helper. The kick_cpu check is the
only in_nmi() reject, and this patch generalizes it. The no_tracing bans
are a different fix (recursive rq lock from a normal tracepoint such as
sched_switch) and do not cover dsq->lock or deferred_reenq_lock.

## Phase 7: Subsystem

**Step 7.1**
Record: kernel/sched/ext, the BPF extensible scheduler. Criticality
IMPORTANT: it is the active scheduler class when configured, not a
peripheral driver, and a locked CPU in the scheduler path stalls tasks
and can stall RCU.

**Step 7.2**
Record: Actively developed through 2026. The NMI-safe exit work and the
tracing bans both landed in this series, so the surrounding context this
patch assumes is already here.

## Phase 8: Impact and risk

**Step 8.1**
Record: Config-specific. Only kernels built with CONFIG_SCHED_CLASS_EXT,
and only when a tracing program calls the still-exposed mutating kfuncs.
That is the sched_ext user base, which includes production BPF
schedulers.

**Step 8.2**
Record: Trigger is a tracing program running in NMI while the
interrupted context holds dsq->lock or deferred_reenq_lock. Those locks
are taken on ordinary DSQ destroy/iteration/reenqueue paths, so the
window is real whenever sched_ext is running. It is not a hot-path
accident for struct_ops code. A privileged BPF program can aim at it; an
unlucky tracing attachment can hit it. Not an unprivileged syscall.

**Step 8.3**
Record: Failure mode is a CPU stuck in NMI spinning on a raw spinlock.
The hard-lockup watchdog itself runs in NMI, so this wedge is not a
clean WARN. If the interrupted context held a lock other CPUs need, the
stall spreads. Severity CRITICAL for the CPU, and potentially system-
wide.

**Step 8.4**
Record: Benefit is high for sched_ext systems: the same class of bug
already fixed for kick_cpu, still open for DSQ destroy, reenqueue, and
iteration. Risk is low: one unlikely branch, no behavior change outside
NMI, abort path already used from NMI. The redundant guards on kfuncs
this tree already bans from tracing do not change load-time rejection.

## Phase 9: Synthesis

**Step 9.1**
For: hard lockup on kfuncs this tree still exports to tracing; same
remedy the maintainer already shipped for kick_cpu; scx_error() is NMI-
safe here; patch is small; Tejun applied it and Andrea acked it; context
matches v7.3.6.
Against: needs CONFIG_SCHED_CLASS_EXT and a tracing program in NMI; four
of the guarded kfuncs are already unreachable from tracing because of
the October verifier bans; a lesser NMI data race in
scx_bpf_task_set_slice() remains for a follow-up; no syzbot report.
Unresolved: stable-archive search could not be read through the lore web
UI. Not used in the decision.

**Step 9.2**
1. Obviously correct and tested? PASS. Same in_nmi() pattern as the in-
   tree kick path; maintainer applied it after review.
2. Fixes a real bug that affects users? PASS. destroy_dsq, dsq_reenq,
   and the DSQ iterator are still tracing-callable and take raw
   spinlocks.
3. Important issue? PASS. CPU hard lockup, not a warning.
4. Small and contained? PASS. One helper and early returns in three
   files.
5. No new features or APIs? PASS. -EDEADLK is returned only on a path
   that previously deadlocked.
6. Can apply to this tree? PASS. Preconditions are ancestors; hunk
   context matches.

**Step 9.3**
Record: No device-id, quirk, DT, build, or documentation exception. It
qualifies as a deadlock fix.

**Step 9.4**
The October bans do not make this obsolete. They stop cpuperf and sub-
cap updates from tracing because those deadlock on the rq lock even
outside NMI. Tejun kept kick and reenqueue available to tracing on
purpose, and destroy_dsq plus the DSQ iterator were left in the tracing
set. Those still hard-lock the CPU if an NMI hits them while the
interrupted context holds the lock. This patch is the missing half of
the protection that v7.3.6 already has for kick_cpu.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message. Link
  message-id 20260901095652.1009104-1-liwanwu@kylinos.cn. No Fixes:,
  Reported-by, or Cc: stable.
- [Phase 2] Read destroy_dsq() at kernel/sched/ext/ext.c:5367:
  raw_spin_lock_irqsave(&dsq->lock). schedule_dsq_reenq() takes
  rq->scx.deferred_reenq_lock. bpf_iter_scx_dsq_next/destroy return
  immediately when kit->dsq is NULL, otherwise take dsq->lock.
  scx_cpuperf_set() takes the rq lock when scx_locked_rq() is NULL.
  sub_cap_preamble() is only called from sub_grant and sub_revoke, which
  take pshard locks later.
- [Phase 3] git merge-base --is-ancestor: e06ece82d7b0 and f883dbb64ca5
  are ancestors. git blame: kick NMI check is e06ece82d7b0 /
  8b75c71f23e52; destroy/iter/reenq bodies predate this patch and have
  no in_nmi() test. git log --grep=NMI -- kernel/sched/ext found no
  existing "Reject NMI calls" commit.
- [Phase 3] git log -1 e62ca4fcc7148 and 008b4e9bb2976: verifier ban
  covers only cpuperf_set, cidperf_set, sub_grant, sub_revoke. Confirmed
  by reading scx_kfunc_ids_no_tracing and the filter at ext.c:11365.
- [Phase 4] b4 mbox on that message-id: 13 messages. Andrea proposed
  banning the kfuncs from tracing; Tejun kept them for trace events.
  Tejun applied v3 to sched_ext/for-7.4 with the helper form in the
  committed diff. Follow-up for scx_locked_rq() was explicitly deferred.
- [Phase 4] WebFetch and curl of lore.kernel.org returned 403 / Anubis.
  Thread content came from b4. Stable-archive page not read.
- [Phase 5] scx_kfunc_ids_any includes destroy_dsq, dsq_reenq,
  reenqueue_local, and the iterator. scx_init() registers that set for
  BPF_PROG_TYPE_TRACING. sub.c includes internal.h.
- [Phase 5] scx_claim_exit() comment and body: atomic_try_cmpxchg, RCU
  walk, irq_work_queue, no scx_sched_lock. scx_locked_rq() has no
  in_nmi() test, so the slice follow-up is absent.
- [Phase 6] git describe HEAD: v7.3.6. Makefile
  VERSION/PATCHLEVEL/SUBLEVEL = 7.3.6. Grep found no scx_kf_allowed_ctx.
  CONFIG_SCHED_CLASS_EXT is in kernel/Kconfig.preempt.
- [Phase 8] Failure mode verified from the lock sites: raw_spin_lock
  from NMI while the interrupted context holds the same lock spins
  forever. Severity CRITICAL.
- UNVERIFIED: Whether anyone posted this to stable@ after it was
  applied. Not used for the verdict.

**YES**

 kernel/sched/ext/ext.c      | 30 +++++++++++++++++++++---------
 kernel/sched/ext/internal.h | 16 ++++++++++++++++
 kernel/sched/ext/sub.c      |  3 +++
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index b1114d6403fa6..105ba52382315 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -10143,14 +10143,8 @@ void scx_kick_cpu(struct scx_sched *sch, s32 cpu, u64 flags)
 	struct rq *this_rq;
 	unsigned long irq_flags;
 
-	/*
-	 * The per-cpu kick list is guarded only by local_irq_save(), which does
-	 * not mask NMIs, so kicking from NMI could corrupt it and is unsupported.
-	 */
-	if (unlikely(in_nmi())) {
-		scx_error(sch, "scx_bpf_kick_cpu() called from NMI");
+	if (!scx_kf_allowed_ctx(sch))
 		return;
-	}
 
 	local_irq_save(irq_flags);
 
@@ -10318,8 +10312,13 @@ __bpf_kfunc void scx_bpf_destroy_dsq(u64 dsq_id, const struct bpf_prog_aux *aux)
 
 	guard(rcu)();
 	sch = scx_prog_sched(aux);
-	if (sch)
-		destroy_dsq(sch, dsq_id);
+	if (unlikely(!sch))
+		return;
+
+	if (!scx_kf_allowed_ctx(sch))
+		return;
+
+	destroy_dsq(sch, dsq_id);
 }
 
 /**
@@ -10356,6 +10355,9 @@ __bpf_kfunc int bpf_iter_scx_dsq_new(struct bpf_iter_scx_dsq *it, u64 dsq_id,
 	if (unlikely(!sch))
 		return -ENODEV;
 
+	if (!scx_kf_allowed_ctx(sch))
+		return -EDEADLK;
+
 	if (flags & ~__SCX_DSQ_ITER_USER_FLAGS)
 		return -EINVAL;
 
@@ -10494,6 +10496,9 @@ __bpf_kfunc void scx_bpf_dsq_reenq(u64 dsq_id, u64 reenq_flags,
 		return;
 	}
 
+	if (!scx_kf_allowed_ctx(sch))
+		return;
+
 	/* not specifying any filter bits is the same as %SCX_REENQ_ANY */
 	if (!(reenq_flags & __SCX_REENQ_FILTER_MASK))
 		reenq_flags |= SCX_REENQ_ANY;
@@ -10914,6 +10919,9 @@ __bpf_kfunc void scx_bpf_cpuperf_set(s32 cpu, u32 perf, const struct bpf_prog_au
 	if (unlikely(!sch))
 		return;
 
+	if (!scx_kf_allowed_ctx(sch))
+		return;
+
 	scx_cpuperf_set(sch, cpu, perf);
 }
 
@@ -10939,6 +10947,10 @@ __bpf_kfunc s32 scx_bpf_cidperf_set(s32 cid, u32 perf,
 	sch = scx_prog_sched(aux);
 	if (unlikely(!sch))
 		return -ENODEV;
+
+	if (!scx_kf_allowed_ctx(sch))
+		return -EDEADLK;
+
 	cpu = scx_cid_to_cpu(sch, cid);
 	if (cpu < 0)
 		return cpu;
diff --git a/kernel/sched/ext/internal.h b/kernel/sched/ext/internal.h
index 86a8567a5170a..f12d15b059f41 100644
--- a/kernel/sched/ext/internal.h
+++ b/kernel/sched/ext/internal.h
@@ -2243,6 +2243,22 @@ extern struct scx_sched *scx_enabling_sub_sched;
 #define scx_error(sch, fmt, args...)						\
 	scx_exit((sch), SCX_EXIT_ERROR, 0, fmt, ##args)
 
+/*
+ * Tracing progs can call kfuncs from NMI. Kfuncs that take scheduler locks or
+ * touch the kick lists, which are only protected by irq masking, can't run
+ * there, so abort the scheduler instead. scx_error() is NMI-safe.
+ */
+static __always_inline bool __scx_kf_allowed_ctx(struct scx_sched *sch, const char *who)
+{
+	if (unlikely(in_nmi())) {
+		scx_error(sch, "%s called from NMI", who);
+		return false;
+	}
+	return true;
+}
+
+#define scx_kf_allowed_ctx(sch)	__scx_kf_allowed_ctx((sch), __func__)
+
 /**
  * scx_root_protected_live - Root sched for paths that only run while live
  *
diff --git a/kernel/sched/ext/sub.c b/kernel/sched/ext/sub.c
index 8321a79d7d00e..76a7743a56232 100644
--- a/kernel/sched/ext/sub.c
+++ b/kernel/sched/ext/sub.c
@@ -2533,6 +2533,9 @@ static s32 sub_cap_preamble(u64 cgroup_id, u64 caps, const struct bpf_prog_aux *
 	if (unlikely(!parent))
 		return -ENODEV;
 
+	if (!scx_kf_allowed_ctx(parent))
+		return -EDEADLK;
+
 	if (!scx_is_cid_type()) {
 		scx_error(parent, "sub-cap kfuncs require a cid-form scheduler");
 		return -EOPNOTSUPP;
-- 
2.53.0

