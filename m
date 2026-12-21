Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875195;
	b=XfM0+sWZ9t7GKfKAleZqx6PFt/o8xXTXKCu/KZELHaP5862hssEn6GCXa39y/IWCmmJE
	 QnDHJ3V1MV4ByddQ+XMK81dldRw+/3J9cW/4FiATzLWmUyAxAUFziGkFkrrwAG4e1TemU
	 w2IxcpKMcFxbScDnysSBTompIDFBxEThVJvFSP4wzD4OkXI+Fwhj+SbQPnAc2T/RHJcCP
	 vH8aWwoLwEtQFoIUwXqbbkqkU9rk8knTTg/1HwRg461osthRBpZBKOKCG5xiZECDAUeAy
	 vhhffLuIoslsJ/92oahevy5FLQJuaRGwP859nn5AHrDWCqsm5IhcFkZdPMrXP+zAU+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875195;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gMVgsJfNYLigRsmiX4sI2BLnHYwr4eTsa39N5NFUNYA=;
	b=Oc/Swl6DLzXu0okKc/gEMQ7EjCZ5pqmDZL64iTOYOJ+OF8GnaThoYMpdFUY9I4qZYAXf
	 reuD5SPoh3FF2g7WFQmu4xg9VSpJ3/T5u99VEOCU2v/QJShWDuFUXS74C/GwLRcL71c2e
	 1mVsk9WK8e2wCevK+2KuS62YGoaQ9IqJrZ+Bed0YT6oxetkBt8Ml1w3sdLCA0gDNTA1tL
	 owmKwb6ygDj8NKy2jCP8IM/rRidvANAOtskYl3aeK9BZPTyB0xC2bWUD/hXnKCt8gYXJE
	 3eucchYqtK9xI7MHCXkKnTIFPjRIcs9H/vnaLg9GZkqxZ3F5caPvdZO/2lTbZA10mvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAkLmQIQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0086F6189286;
	Mon, 21 Dec 2026 17:46:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAkLmQIQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC17D1F000D9;
	Mon, 21 Dec 2026 17:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875194;
	bh=gMVgsJfNYLigRsmiX4sI2BLnHYwr4eTsa39N5NFUNYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GAkLmQIQ9mpjSWKkH6jhWzH1zZ2AwNAt+lLEsS1iUW8ltms/S14mI9VQ1pfAUbTtx
	 kQn6BwRVITm9yzVQpbTd9I7ELK1kcg0mSNgrhuOTBwrpgxbtQZa37hr+zsw7+X3uHU
	 fvNBFKoDksckzCsX5TbxikZVSMoGpCfXPm6T6ReqY9ByO14LWwCh+u7babdDQgSMmJ
	 XvenT3qAZTq88ljuPKE60z/Aeam/2vrBGZygzZ+9L8xFG+MX1D/VnYSyKI4952H+Xm
	 lgzOJo9wv3D/xOKsIPBi8FR7u2UYs2xXEM3KmjpCt1bweDUb0mf/H0WfdTNiml4NFu
	 xGeQYasgxejIw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ARM: 9493/1: asid: Do not replace active_asids if already 0
Date: Mon, 21 Dec 2026 12:06:48 -0500
Message-ID: <20261221171316.1184659-1093-sashal@kernel.org>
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

From: Catalin Marinas <catalin.marinas@arm.com>

[ Upstream commit c2bbeff6952a84282333ebcff59f9fde449f60dd ]

Under some uncommon timing conditions, a generation check and
xchg(active_asids, A1) in check_and_switch_context() on P1 can race with
an ASID roll-over on P2. If P2 has not seen the update to
active_asids[P1], it can re-allocate A1 to a new task T2 on P2. P1 ends
up waiting on the spinlock since the xchg() returned 0 while P2 can go
through a second ASID roll-over with (T2,A1,G2) active on P2. This
roll-over copies active_asids[P1] == A1,G1 into reserved_asids[P1] and
active_asids[P2] == A1,G2 into reserved_asids[P2]. A subsequent
scheduling of T1 on P1 and T2 on P2 would match reserved_asids and get
their generation bumped to G3:

P1					P2
--                                      --
TTBR0.BADDR = T0
TTBR0.ASID = A0
asid_generation = G1
check_and_switch_context(T1,A1,G1)
  generation match
					check_and_switch_context(T2,A0,G0)
					  new_context()
					    ASID roll-over
					    asid_generation = G2
					    flush_context()
					      active_asids[P1] = 0
					      asid_map[A1] = 0
					      reserved_asids[P1] = A0,G0
  xchg(active_asids, A1)
    active_asids[P1] = A1,G1
    xchg returns 0
  spin_lock_irqsave()
					    allocated ASID (T2,A1,G2)
					    asid_map[A1] = 1
					  active_asids[P2] = A1,G2
					...
					check_and_switch_context(T3,A0,G0)
					  new_context()
					    ASID roll-over
					    asid_generation = G3
					    flush_context()
					      active_asids[P1] = 0
					      asid_map[A1] = 1
					      reserved_asids[P1] = A1,G1
					      reserved_asids[P2] = A1,G2
					    allocated ASID (T3,A2,G3)
					    asid_map[A2] = 1
					  active_asids[P2] = A2,G3
  new_context()
    check_update_reserved_asid(A1,G1)
      matches reserved_asid[P1]
      reserved_asid[P1] = A1,G3
  updated T1 ASID to (T1,A1,G3)
					check_and_switch_context(T2,A1,G2)
					  new_context()
					    check_update_reserved_asid(A1,G2)
					      matches reserved_asids[P2]
					      reserved_asids[P2] = A1,G3
					  updated T2 ASID to (T2,A1,G3)

At this point, we have two tasks, T1 and T2 both using ASID A1 with the
latest generation G3. Any of them is allowed to be scheduled on the
other CPU leading to two different tasks with the same ASID on the same
CPU.

This patch changes the xchg to cmpxchg so that the active_asids is only
updated if non-zero to avoid a race with an ASID roll-over on a
different CPU.

Cc: Will Deacon <will@kernel.org>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Tested-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checks are finished. Here is the full analysis.

## Phase 1: Commit message forensics

**Step 1.1.** Record: subsystem is `ARM: asid` (arch/arm/mm, the 32-bit
ARM ASID allocator). The verb is "Do not replace", which means
preventing an incorrect state update. The claim is that a CPU's
`active_asids` must not be overwritten while a rollover on another CPU
has zeroed it, because that lets two tasks share one ASID.

**Step 1.2.** Record:
- Cc: Will Deacon
- Signed-off-by: Catalin Marinas (original author, arm64 maintainer, co-
  author of this allocator), Karl Mehltretter (resubmitter), Russell
  King (ARM maintainer, patch system 9493/1)
- Tested-by: Karl Mehltretter
- No Fixes:, Reported-by: or Link: tags, which is expected for this
  review.

**Step 1.3.** Record: the message has a full two-CPU interleaving.
- P1 passes the generation check. P2 then rolls over and zeroes
  `active_asids[P1]`, and P1's `xchg` writes the stale (A1,G1) back.
- P2 reallocates A1 to T2, and a second rollover copies both (A1,G1) and
  (A1,G2) into `reserved_asids`.
- After that, T1 and T2 both end up with (A1,G3).
- Symptom: two different mms run with the same ASID on the same CPU, so
  they share TLB entries. That means one process can use another
  process's translations (memory corruption or a cross-process data
  leak). No kernel versions are named. The trigger is described as
  "uncommon timing conditions".

**Step 1.4.** Record: this is an explicit correctness fix for a race,
not a hidden one. It is the ARM32 twin of arm64 a8ffaaa060b8, which went
upstream in 2018 (v4.16 cycle).

## Phase 2: Diff analysis

**Step 2.1.** Record: one file, `arch/arm/mm/context.c`, +12/-3 lines.
Only `check_and_switch_context()` changes. Surgical, single file.

**Step 2.2.** Record:
- Before: if the mm's ASID matches the current generation, the code does
  `atomic64_xchg(active_asids[cpu], asid)` unconditionally. It takes the
  fast path if the old value was non-zero. When the old value was 0, it
  has already stored the stale ASID before falling to the slow path.
- After: it reads `old_active_asid` first. The fast path is taken only
  if that value is non-zero, the generation matches, and
  `atomic64_cmpxchg(old_active_asid -> asid)` succeeds. If
  `active_asids` is 0 (a rollover is in progress or just happened),
  nothing is written and the locked slow path runs. The slow path re-
  checks the generation and calls `new_context()`.

**Step 2.3.** Record: race condition (atomics). The cause is a lost-
update ordering bug between a CPU's fast path and `flush_context()` on
another CPU. Only two values can be in `active_asids[cpu]`: what this
CPU last wrote, or 0 from `flush_context()`. So the cmpxchg either
succeeds (and rollover will treat the ASID as reserved) or sees 0 and
goes to the locked path.

**Step 2.4.** Record: the fix is obviously correct when compared with
arm64. arm64 has carried exactly this logic since 2018, and per that
commit the algorithm was model-checked in TLA+. The only side effect is
one extra slow-path entry per CPU after each rollover, and that already
happens today because `xchg` returns 0 in the same case. Regression risk
is very low.

## Phase 3: Git history

**Step 3.1.** Record: blame shows the `xchg` fast path came from
8a4e3a9ead7e (Will Deacon, 2013, first in v3.9-rc2), building on
4b883160835f (v3.6 era). The bug has been in every tree since v3.9.

**Step 3.2.** Record: there is no Fixes: tag. The effective origin is
8a4e3a9ead7e, which is in this tree.

**Step 3.3.** Record: the file is nearly static here. The last changes
are d31e23aff011 (vmalloc_seq, 2022), fa191b711c32 and d2912cb15bdd
(SPDX). There are no prerequisites, and the fix is standalone (a single
patch, not a series).

**Step 3.4.** Record: Catalin Marinas co-wrote the ARM ASID allocator
and wrote the arm64 twin. The fix was merged through Russell King's ARM
patch system.

**Step 3.5.** Record: it only uses `atomic64_read` and
`atomic64_cmpxchg`, which have always been available on ARM. No
dependencies; it applies standalone.

## Phase 4: Mailing list research

**Step 4.1.** Record:
- `b4 dig -a` found v1 (Catalin, 2018-01-04, never answered or merged)
  and v2 (Karl, 2026-08-09, the version that was applied).
- In the 2026 v1 thread, Catalin asked Karl to test and resend.
- On v2 Catalin said: "The patch is still valid. It's safe to use the
  relaxed accessors here if you want." That is an optional optimisation,
  not a concern.
- No NAKs or objections, and no stable nomination. Karl sent it to the
  RMK patch system as 9493/1.

**Step 4.2.** Record: Russell King (ARM maintainer) and Will Deacon (who
wrote the existing allocator code) were Cc'd. Catalin endorsed it, and
Russell applied it.

**Step 4.3.** Record: there is no bug report. Karl tested on QEMU
vexpress-a9 with four Cortex-A9 CPUs and 4×320 processes to force
repeated rollovers. The race came from analysis and the model checker,
not a field crash.

**Step 4.4.** Record: single patch, no series.

**Step 4.5.** Record: a lore search for "active_asids" since 2026-08
found only the v1/v2 threads and no stable-list discussion.

## Phase 5: Semantic analysis

**Step 5.1.** Record: `check_and_switch_context()` is the only function
modified.

**Step 5.2.** Record: it is called from `switch_mm()`
(`arch/arm/include/asm/mmu_context.h:134`), which runs on every context
switch to a different mm, and from the EFI runtime mm switch
(`asm/efi.h:47`). That is the hottest scheduler path on ARM.

**Step 5.3.** Record: it calls `new_context()`, `flush_context()` (which
zeroes every CPU's `active_asids`) and `check_update_reserved_asid()`.
These decide which ASIDs survive a rollover.

**Step 5.4.** Record: any user process can reach this by creating many
mms (fork/exec churn) to exhaust the 8-bit ASID space (255 usable) and
force rollovers. That is easy on 32-bit ARM. Hitting the exact
interleaving still needs tight timing.

**Step 5.5.** Record: arm64's `check_and_switch_context()` in this tree
already has the identical cmpxchg logic from a8ffaaa060b8. ARM32 was the
one remaining copy.

## Phase 6: Local tree cross-reference

**Step 6.1.** Record: the tree is v7.3.6. The buggy `xchg` fast path is
present verbatim at `arch/arm/mm/context.c:252-255`. `git merge-base
--is-ancestor` confirms the fix is not in HEAD. Mainline has it from
v7.4-rc1 onward.

**Step 6.2.** Record: `git apply --check` of the upstream patch on
v7.3.6 succeeds, so it applies cleanly.

**Step 6.3.** Record: no other fix for this race exists in this tree.
Between c2bbeff6952a and v7.4-rc5 there are no follow-ups or fixes-of-
fix to this file.

## Phase 7: Subsystem context

**Step 7.1.** Record: ARM32 MMU context management. It is core for every
ARMv6K/ARMv7 MMU system (CPU_V6, CPU_V6K and CPU_V7 select CPU_COPY_V6,
which builds `context.o`). It is IMPORTANT, and core for that
architecture.

**Step 7.2.** Record: very low churn. The allocator has been mature
since 2015 and this bug has existed for about 13 years.

## Phase 8: Impact and risk

**Step 8.1.** Record: platform-specific, covering all SMP ARMv6K/v7
systems with an MMU (Cortex-A7/A9/A15 boards, embedded, older
Android/automotive).

**Step 8.2.** Record: the trigger needs SMP plus ASID rollovers (common
under process churn, since there are only 255 ASIDs) plus a narrow
interleaving across two rollovers. Unprivileged users can drive
rollovers, but the window is hard to hit. It is a real, timing-dependent
race.

**Step 8.3.** Record: two mms share one ASID on one CPU, so stale TLB
entries from one address space are used by another. The result is silent
memory corruption or a cross-process data leak and crash. Severity:
CRITICAL when it hits.

**Step 8.4.** Record: benefit is moderate-high (rare trigger, but a
severe and silent consequence, plus a security angle). Risk is very low:
12 lines, logic identical to what arm64 has shipped since 2018, and the
slow path already handles the case it now diverts. The ratio is clearly
favourable.

## Phase 9: Synthesis

**Step 9.1.** Evidence:
- For: a real race with a precise interleaving and a severe failure (TLB
  aliasing between processes). The identical arm64 fix has been in
  production since 2018 and was model-checked. Catalin re-validated it
  in 2026, it was tested under forced rollovers, and the ARM maintainer
  applied it. It is tiny, applies cleanly, and the bug is present here.
- Against: no field report or reproducer of the actual corruption, and
  the race window is narrow.
- Unresolved: whether anyone has seen this in practice on ARM32.

**Step 9.2.**
1. Obviously correct and tested: PASS (mirrors arm64, Tested-by,
   maintainer endorsement).
2. Fixes a real bug: PASS (a concrete interleaving is shown).
3. Important issue: PASS (wrong ASID sharing, leading to memory
   corruption or leaks between processes).
4. Small and contained: PASS (+12/-3, one function).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (`git apply --check` clean on
   v7.3.6).

**Step 9.3.** Record: no exception category applies; it is a regular
race fix.

**Step 9.4.** Decision: backport.

## Explanation

The ARM32 ASID allocator's fast path writes the task's ASID into
`active_asids[cpu]` with an unconditional `xchg`. If another CPU's
rollover has just zeroed that slot, the write puts back a stale ASID
that the rollover has already freed and may hand to another task. A
second rollover then reserves both copies, and both tasks are promoted
to the same ASID in the new generation. From then on, two address spaces
can share TLB entries on one CPU, which can corrupt memory or leak data
between processes with no warning.

The fix uses cmpxchg against a non-zero snapshot, so the fast path never
resurrects a zeroed slot. arm64 has run this exact fix since 2018, after
it was formally model-checked. The ARM32 version was simply never merged
until 2026. It is small, obviously correct, applies cleanly to 7.3.6,
and the buggy code (since v3.9) is present here unchanged.

## Verification
- [Phase 1] Read the commit message and tags: SoB from Catalin, Karl and
  RMK; Tested-by from Karl; no Reported-by or Link.
- [Phase 2] Diff: +12/-3 in `check_and_switch_context()` only; the xchg
  becomes a read followed by cmpxchg, guarded by a non-zero check.
- [Phase 3] `git describe HEAD`: v7.3.6. Upstream commit is
  c2bbeff6952a8, first in v7.4-rc1. `git merge-base --is-ancestor`: not
  in HEAD.
- [Phase 3] `git blame`: the fast-path lines come from 8a4e3a9ead7e
  (v3.9-rc2) and 4b883160835f.
- [Phase 3] `git show a8ffaaa060b8d`: the arm64 twin with the same
  changelog, Reviewed-by Will Deacon, TLA+-verified. arm64 `context.c`
  in this tree has the cmpxchg logic.
- [Phase 3] File history in this tree: last real change d31e23aff011
  (2022). No prerequisites.
- [Phase 4] `b4 dig -a`: v1 from 2018 (never merged), v2 from 2026-08-09
  (applied).
- [Phase 4] Read the v2 thread mbox: Catalin says "The patch is still
  valid"; the only suggestion is optional relaxed accessors; no NAKs.
- [Phase 4] lei search of the 2018 thread's 2026 replies: Catalin asked
  for a retest and resend to the RMK patch system.
- [Phase 4] lei search for "active_asids" since 2026-08 and for patches
  to this file since 2026-07: nothing stable-related and no regression
  reports.
- [Phase 5] grep: `check_and_switch_context()` is called from
  `switch_mm()` (`mmu_context.h:134`) and the EFI mm switch
  (`efi.h:47`).
- [Phase 6] `git apply --check` of the upstream patch on v7.3.6: clean.
- [Phase 6] `git log c2bbeff6952a8..v7.4-rc5 -- arch/arm/mm/context.c`:
  empty, so no follow-up fixes.
- [Phase 7] Kconfig: CPU_V6, CPU_V6K and CPU_V7 select CPU_COPY_V6,
  which builds `context.o`.
- UNVERIFIED: no field report of actual corruption on ARM32. Severity is
  inferred from the code's semantics (same ASID used by two mms on one
  CPU), not from an observed crash.
- UNVERIFIED: did not build-test. The change uses only `atomic64_read`
  and `atomic64_cmpxchg`, which this tree's ARM atomics already provide.

**YES**

 arch/arm/mm/context.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/arch/arm/mm/context.c b/arch/arm/mm/context.c
index 4204ffa2d104f..7c4e1e4ba77bb 100644
--- a/arch/arm/mm/context.c
+++ b/arch/arm/mm/context.c
@@ -238,7 +238,7 @@ void check_and_switch_context(struct mm_struct *mm, struct task_struct *tsk)
 {
 	unsigned long flags;
 	unsigned int cpu = smp_processor_id();
-	u64 asid;
+	u64 asid, old_active_asid;
 
 	check_vmalloc_seq(mm);
 
@@ -250,8 +250,17 @@ void check_and_switch_context(struct mm_struct *mm, struct task_struct *tsk)
 	cpu_set_reserved_ttbr0();
 
 	asid = atomic64_read(&mm->context.id);
-	if (!((asid ^ atomic64_read(&asid_generation)) >> ASID_BITS)
-	    && atomic64_xchg(&per_cpu(active_asids, cpu), asid))
+
+	/*
+	 * If our active_asids is zero, we are racing with an ASID roll-over
+	 * on a different CPU, so skip the update (using cmpxchg if non-zero)
+	 * and take the slow path.
+	 */
+	old_active_asid = atomic64_read(&per_cpu(active_asids, cpu));
+	if (old_active_asid &&
+	    !((asid ^ atomic64_read(&asid_generation)) >> ASID_BITS) &&
+	    atomic64_cmpxchg(&per_cpu(active_asids, cpu),
+			     old_active_asid, asid))
 		goto switch_mm_fastpath;
 
 	raw_spin_lock_irqsave(&cpu_asid_lock, flags);
-- 
2.53.0

