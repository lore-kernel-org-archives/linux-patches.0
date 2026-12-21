Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874705;
	b=WMJ7y4eE4+CxRa/QwnJEPVv0L+qe3N5m4C0auOQJ1ewt4NEaMjlWEoEAs2b1Q0+uM/wR
	 L750kZtd/Gjqnowqy+WYsjoulBEHzTi54zCq0ods0sK5lTgxerAOE0I2WWrQo1bVKrLLk
	 e76n/9w+WwxOkCowQywZ0WxekIcdpIlalSWSA76J953mcReVkFDtoy8IoHFpTschQFZ5y
	 LkM6EOEPY92nc+LHZX2HmzcPBjZRgp1s3LxLoxIFo0ucIkKNIbeMnOMhzcuGy4yyYa/jE
	 aONtjPDr0yRv1saO1n/yboTCDppiGz4QrQKW42hK5dy19jeZPXhF3SG8XlpscbFYkCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874705;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yJtzwcRHiVdzHrSbPGcWZkDahenL/1kc8zT+hUSniUY=;
	b=R1JsN9I2AyfzQ6FoFyGWCiAVgSqozZZx67XAgq78e1EKKDbPAmioaGK/T9FUsREDHZx8
	 WQzROxyWIOABhUPlIAHJDPeI8HwwnlpyxFdus7E0FvSKZLbnK+jscoiSZu5FnJgzJ8QTY
	 5fKVnJ1zq33mZ8pLHwa8zUArrNYfXM2tw6/xqh9ShnzaT7BY5Q9ZLLSVzuv5/O2vvd/f0
	 0NIUSuj8Tv3jv5mva9aun6GIbXqFIh3NzUtiyLjGbUISyk/NXU+HoWPWDDYWZCH8cqkxS
	 6ia+pSckK7Tk5IqZOT/T7Hjf7AFkmhkEHxRZovH3NAAevAYSKwE6MPyW+kxyeY1eTEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSOrEEIB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4686460B6221;
	Mon, 21 Dec 2026 17:38:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oSOrEEIB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97E401F000DC;
	Mon, 21 Dec 2026 17:38:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874705;
	bh=yJtzwcRHiVdzHrSbPGcWZkDahenL/1kc8zT+hUSniUY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oSOrEEIB2NaC5C4ZdGrVqzy1vqudbHCwflxpEKgrpK4kmroEOrx4A/XsAWyD2wCpp
	 W23naJfa6tXh2bWHusb1m3JbN41L2WSNAJStRngXNpuErj+LkZgM+ShXrIAMTE21LS
	 jyaFVDzdlY8RcS/0Zl2wY6XOkhWn89A387So5Q2Re9ulnz7buCdaYzNfJ5umvuUv8m
	 JlhjwymKlChl8caqDwF/PopmrtK/Zz47cwgosjWzHKUx8Sib3Qjw+XwyQBLjMoxi3j
	 ZQ2K5MwDQf9RRmMq544BWZwAnTW1RuqEOSGLdb3Y5Nwhp/8KRohs3PFpnomA7JQbHd
	 cLop7Xd6Y+4+A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Andi Kleen <ak@linux.intel.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>,
	mingo@redhat.com,
	acme@kernel.org,
	tglx@linutronix.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] perf/x86: Activate back-to-back NMI detection for arch-PEBS induced NMIs
Date: Mon, 21 Dec 2026 12:02:10 -0500
Message-ID: <20261221171316.1184659-815-sashal@kernel.org>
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

From: Dapeng Mi <dapeng1.mi@linux.intel.com>

[ Upstream commit c34db2f950940fe8732899a8cc9ba12942be3ba9 ]

When two or more identical PEBS events with the same sampling period are
programmed on a mix of PDIST and non-PDIST counters, multiple
back-to-back NMIs can be triggered.

The Linux PMI handler processes the first NMI and clears the
GLOBAL_STATUS MSR. If a second NMI is triggered immediately after
the first, it is recognized as a "suspicious NMI" because no bits are set
in the GLOBAL_STATUS MSR (cleared by the first NMI).

This issue does not lead to PEBS data corruption or data loss, but it
does result in an annoying warning message.

The current NMI handler supports back-to-back NMI detection, but it
requires the PMI handler to return the count of actually processed events,
which the PEBS handler does not currently do.

Thus, modify the PEBS handlers to return the count of actually processed
events, thereby activating back-to-back NMI detection and avoiding the
"suspicious NMI" warning.

Suggested-by: Andi Kleen <ak@linux.intel.com>
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20260824082731.1013973-23-dapeng1.mi@linux.intel.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 tree already has architectural PEBS, and its PMI handler
still counts every PEBS drain as one event. That is what turns a second,
empty back-to-back NMI into a false unknown-NMI report. This commit
fixes that accounting and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [perf/x86] [Activate] back-to-back NMI detection
for architectural-PEBS NMIs. The verb is “activate”: turn on an existing
NMI mechanism that the PEBS path does not currently feed.

**Step 1.2:** Record: Suggested-by: Andi Kleen <ak@linux.intel.com>.
Signed-off-by: Dapeng Mi <dapeng1.mi@linux.intel.com>. Signed-off-by:
Peter Zijlstra (Intel) <peterz@infradead.org> (subsystem maintainer; he
committed it). Link: https://patch.msgid.link/20260824082731.1013973-23-
dapeng1.mi@linux.intel.com. No Fixes:, Reported-by:, Tested-by:,
Reviewed-by:, Acked-by:, or Cc: stable. Absence of Fixes: and Cc: stable
is expected for this review.

**Step 1.3:** Record: Two or more identical PEBS events with the same
period, placed on a mix of PDIST and non-PDIST counters, raise multiple
back-to-back NMIs. The first PMI drains the records and clears
`GLOBAL_STATUS`. The latched second NMI then sees a clear status MSR and
is reported as an unknown NMI. The author states there is no PEBS data
loss or corruption; the user-visible failure is the warning. No kernel
version range is given. Root cause: back-to-back detection in
`default_do_nmi()` only arms when the PMI handler returns a handled
count greater than 1, and the PEBS drain functions return void, so the
PMI path always counts one event.

**Step 1.4:** Record: Not a hidden bug fix. The message describes a
concrete false unknown-NMI and the missing return count that prevents
the existing swallow logic from running.

## Phase 2: Diff analysis

**Step 2.1:** Record: `arch/x86/events/core.c` (+1/−1),
`arch/x86/events/intel/core.c` (~+20/−11), `arch/x86/events/intel/ds.c`
(~+28/−15), `arch/x86/events/perf_event.h` (+1/−1). Upstream stat is 51
insertions, 27 deletions. Functions: `x86_pmu_handle_guest_pebs`,
`handle_pmi_common`, `intel_pmu_drain_pebs_core`,
`intel_pmu_drain_pebs_nhm`, `intel_pmu_drain_pebs_icl`,
`intel_pmu_drain_arch_pebs`, and the `x86_pmu.drain_pebs` callback type.
Scope: one subsystem, signature change plus return counts. No new user
ABI.

**Step 2.2:** Record:
- `drain_pebs` changes from `void (*)(...)` to `int (*)(...)`. The
  static call changes from `DEFINE_STATIC_CALL_NULL` to
  `DEFINE_STATIC_CALL_RET0`, so a NULL target returns 0 instead of an
  undefined value once callers use the return.
- Guest PEBS returns 0 when it does nothing and 1 when it injects the
  one fake overflow.
- Legacy PEBS (status bit 62) and arch-PEBS (status bit 54) add the
  guest and drain counts into `handled`. If both return 0, `handled` is
  forced to 1 so an empty buffer does not itself become an unknown NMI.
- Core PEBS (PMC0 only) returns 0 or 1. NHM/HSW, ICL, and arch-PEBS
  return `hweight64()` of the counters that actually produced records.

**Step 2.3:** Record: Logic fix on the NMI path. `default_do_nmi()` sets
`swallow_nmi` only when a local NMI handler returns greater than 1.
`nmi_handle()` sums handler return values. Today every PEBS PMI
contributes exactly 1, even when several counters were drained and the
hardware latched a second NMI. After the change, that second NMI is
swallowed when it is back-to-back and unclaimed, which is the same rule
non-PEBS multi-counter overflows already follow (`handled++` per counter
in the status loop).

**Step 2.4:** Record: The fix is small and matches the existing NMI
design. The empty-buffer `handled++` preserves today’s “this PMI was
real” behavior. Regression surface: any PEBS drain that saw more than
one counter now sets `swallow_nmi`. That flag only swallows a following
NMI when the RIP matches (true back-to-back) and no handler claims it. A
non-back-to-back NMI clears the flag first. That is the tradeoff already
documented in `arch/x86/kernel/nmi.c`. The third `x86_pmu_drain_pebs()`
call, inside the per-counter loop, correctly keeps ignoring the new
return value because that loop already counts the counter.

## Phase 3: Git history

**Step 3.1:** Record: The buggy `handled++` plus void `drain_pebs()`
call is in this tree at `handle_pmi_common()`
(`arch/x86/events/intel/core.c`). Architectural PEBS record processing
arrived in `d21954c8a0ff` (2025-11-07, “perf/x86/intel: Process arch-
PEBS records or record fragments”), which is an ancestor of v7.3.6.
PDIST versus non-PDIST counter masks are already read from arch-PEBS
CPUID in `intel_pmu_check_dyn_constr()`.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The upstream commit
is `c34db2f95094`. `git merge-base --is-ancestor` shows it is not in
this tree. Its parent `00cf8daabe2b` is not in this tree either.

**Step 3.3:** Record: Recent history of these files in v7.3.6 is
unrelated PEBS data-source and scheduling fixes. Nothing here already
returns a drain count. The patch was submitted as part 22/23 of “Support
SIMD/eGPRs/SSP registers sampling for perf” (v10, resend). The cover
letter classifies parts 22–23 as an arch-PEBS bug fix and a sanity
check, separate from the new sampling ABI. The v4 series notes the
warning was observed on Panther Lake, Nova Lake P-core, and Diamond
Rapids.

**Step 3.4:** Record: Dapeng Mi is the Intel perf developer who added
arch-PEBS. Peter Zijlstra committed the patch. Andi Kleen suggested the
approach. This is maintainer-tree material, not a drive-by.

**Step 3.5:** Record: The committed diff context uses
`this_cpu_ptr(&x86_pebs_regs)`. That symbol does not exist anywhere
under `arch/x86` in v7.3.6 (`git log -S x86_pebs_regs --
arch/x86/events/intel/ds.c` is empty). It comes from an earlier patch in
the same series (“Convert x86_perf_regs to per-cpu variables”). The
return-count logic does not use that pointer. v7.3.6 keeps `struct
x86_perf_regs` on the stack in `intel_pmu_drain_pebs_icl()` and
`intel_pmu_drain_arch_pebs()`. Those two hunks need a context
adjustment. The core, NHM, guest, `handle_pmi_common()`, static-call,
and header hunks match this tree. No functional prerequisite is missing.

## Phase 4: Mailing list

**Step 4.1:** Record: Lore message
`20260824082731.1013973-23-dapeng1.mi@linux.intel.com`, subject “[RESEND
Patch v10 22/23]”. The series went through at least v1–v10; v10 is what
Peter merged into tip on 2026-09-08 as `c34db2f95094`. v5 changelog says
back-to-back detection was extended to every PEBS handler so they behave
the same. v7 changelog notes the guest-PEBS return path was added so
that path also reports a handled PMI. No NAK on this patch.

**Step 4.2:** Record: To/Cc includes Peter Zijlstra, Ingo Molnar, Thomas
Gleixner, Dave Hansen, Andi Kleen, Stephane Eranian, linux-perf-users,
and linux-kernel. The perf maintainer applied it.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The only
user-visible report in the discussion is the author’s hardware
observation of the suspicious-NMI warning on PTL, NVL P-core, and DMR.
Severity as written by the author: annoying warning, no sample loss.

**Step 4.4:** Record: The other 21 patches add SIMD/eGPR/SSP sampling
and a new `perf_event_attr` layout. Those are new ABI and are not stable
material. This patch does not call that ABI. Patch 23/23 is a separate
PEBS fragment-size sanity check and is not required for the return
count.

**Step 4.5:** Record: The cover letter says an earlier bug-fix series
was already merged and this resend was sent for review. Nothing in the
thread says this NMI fix should be kept out of stable. No stable-list
rejection was found.

## Phase 5: Code semantics

**Step 5.1:** Record: `x86_pmu_handle_guest_pebs`, `handle_pmi_common`,
`intel_pmu_handle_irq` (caller, unchanged),
`intel_pmu_drain_pebs_{core,nhm,icl}`, `intel_pmu_drain_arch_pebs`.

**Step 5.2:** Record: `perf_event_nmi_handler()` is registered as the
local NMI handler `"PMI"` and calls `x86_pmu.handle_irq`. On Intel that
is `intel_pmu_handle_irq()`, which calls `handle_pmi_common()`. Drain
also runs from `intel_pmu_drain_pebs_buffer()` on read and schedule
paths; those callers ignore the return value, which remains valid.
Reachable from any perf sampling session that uses PEBS (`precise_ip`),
in NMI context.

**Step 5.3:** Record: Drain walks the PEBS buffer, counts applicable
counters, and emits samples through the existing `__intel_pmu_pebs_*`
helpers. The new code only adds a bitmap and `hweight64()`. It does not
change which samples are recorded.

**Step 5.4:** Record: An unprivileged user who can open a perf event
(typically `perf_event_paranoid` allowing it, or root/CAP_PERFMON) can
program two identical-period PEBS events. The scheduler can place them
on a PDIST counter and a non-PDIST counter on arch-PEBS CPUs. That is a
normal `perf record` setup, not a new syscall.

**Step 5.5:** Record: The non-PEBS half of `handle_pmi_common()` already
does `handled++` once per overflowed counter, which is what arms
`swallow_nmi`. AMD’s PMI handler has an explicit comment that it must
return a count or back-to-back support will not run and an unknown NMI
will be reported. This patch makes Intel PEBS follow that same contract.

## Phase 6: This tree (v7.3.6)

**Step 6.1:** Record: `git describe HEAD` is `v7.3`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. HEAD is `1a0388846138e`
(“Linux 7.3.6”, 2026-11-23). The void `drain_pebs` callback, the
unconditional `handled++` for both PEBS status bits, and
`intel_pmu_drain_arch_pebs()` are all present. The bug has been in this
series since arch-PEBS was merged, well before v7.3 (tag date
2026-10-18).

**Step 6.2:** Record: Backport difficulty is a minor context conflict,
not a rewrite. `intel_pmu_drain_pebs_icl()` and
`intel_pmu_drain_arch_pebs()` in this tree declare `struct x86_perf_regs
perf_regs` on the stack (`&perf_regs.regs`). The committed patch’s
context is `this_cpu_ptr(&x86_pebs_regs)` and `&perf_regs->regs`. The
added `events_bitmap` and `return hweight64()` lines drop in beside
that. The other files match the pre-change text.

**Step 6.3:** Record: `git log --grep="suspicious NMI" --
arch/x86/events/` and `--grep="back-to-back"` on the perf and NMI files
show no earlier fix for this PEBS return count. The only related comment
already in tree is the self-reload ACR path, which avoids enabling PMI
so that an empty status is not reported as a suspicious NMI. That is a
different workaround and does not cover this PEBS case.

## Phase 7: Subsystem

**Step 7.1:** Record: `arch/x86/events`, x86 performance monitoring.
Criticality: IMPORTANT. It is not used by every boot, but it runs in NMI
context on every CPU that has perf events active, and a false unknown
NMI is reported as a hardware fault.

**Step 7.2:** Record: The Intel PMU files are actively maintained in
this tree (PEBS data-source fixes, hybrid PMU fixes, arch-PEBS buffer
setup). Arch-PEBS itself is already a released feature here, not
something this patch introduces.

## Phase 8: Impact and risk

**Step 8.1:** Record: Platform-specific. Intel CPUs with architectural
PEBS (the commit cites Panther Lake, Nova Lake P-core, and Diamond
Rapids). The code change also corrects the handled count for older PEBS
formats so a multi-counter PEBS PMI participates in the same swallow
rule. Only kernels with `CONFIG_PERF_EVENTS` and an Intel PMU are
affected.

**Step 8.2:** Record: Trigger is two or more identical PEBS events, same
sample period, scheduled onto a mix of PDIST and non-PDIST counters.
That happens during `perf record` / `perf stat` sampling, not at every
boot. A user who can open perf events can trigger it. It is timing-
dependent only in the sense that the second NMI must still be latched
when the first handler finishes; the hardware behavior described is
repeatable enough that it was hit on those platforms.

**Step 8.3:** Record: Default failure is `pr_emerg_ratelimited()` in
`unknown_nmi_error()`: “Uhhuh. NMI received for unknown reason …” and
“Dazed and confused, but trying to continue”. `unknown_nmi_panic` and
`panic_on_unrecovered_nmi` are both zero unless set by boot parameter or
sysctl; if either is set, the same path calls `nmi_panic()`. No sample
corruption. Severity: HIGH as a false hardware-error NMI (emergency log,
and a panic on the unrecovered-NMI sysctls), not a silent data-loss bug.

**Step 8.4:** Record: Benefit is high for the machines this stable tree
actually enables arch-PEBS on: perf sampling stops looking like an
unknown NMI. Risk is low. The delta is a return code on an existing
callback, about 50 lines, no lock-order change, no new ABI. The extra
`swallow_nmi` arming matches behavior non-PEBS overflows already have,
and it only eats an NMI that is both back-to-back and unclaimed.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: bug is present in v7.3.6; false unknown NMI at KERN_EMERG; panic
  if the unrecovered-NMI sysctls are on; mechanism is the existing
  `handled > 1` swallow path; patch is small; maintainer committed it;
  seen on real arch-PEBS CPUs; does not depend on the SIMD sampling
  feature.
- Against: author says no data loss; default config only prints a
  ratelimited message; cherry-pick conflicts on two functions because
  `x86_pebs_regs` is not in this tree; the same series also adds new
  perf ABI that must not be pulled in with this fix.
- Unresolved: no public bugzilla count of affected users beyond the
  author’s platform report. Distro defaults for
  `panic_on_unrecovered_nmi` were not checked.

**Step 9.2:** Checklist:
1. Obviously correct and tested? PASS. It returns the counter count the
   NMI core already documents, and the maintainer committed it after ten
   revisions. Hardware observation is in the series history, not a
   separate Tested-by tag.
2. Fixes a real bug that affects users? PASS. False unknown-NMI on arch-
   PEBS when multiple same-period PEBS events share PDIST and non-PDIST
   counters.
3. Important? PASS. Severity HIGH for a spurious emergency NMI that is
   treated as a hardware fault and panics when `unknown_nmi_panic` or
   `panic_on_unrecovered_nmi` is set. Not data corruption.
4. Small and contained? PASS. 51 insertions, 27 deletions, four files,
   all in x86 perf.
5. No new features or APIs? PASS. Callback return type stays inside the
   kernel. The SIMD `perf_event_attr` fields are other patches in the
   series and are not part of this commit.
6. Applies to this tree? PASS with a small context edit. The stack-
   allocated `x86_perf_regs` in the ICL and arch-PEBS drain functions
   replaces `x86_pebs_regs`. The behavior change does not need that
   refactor.

**Step 9.3:** Record: Not a device ID, quirk table, DT, build, or
documentation exception. It stands as a normal bug fix.

**Step 9.4:** Backport this commit to v7.3.6, and do not backport the
rest of the SIMD sampling series. The false unknown NMI is the bug users
of arch-PEBS on this tree will hit; the fix is the handled-count the NMI
handler has required all along.

Verification:
- [Phase 1] Parsed the message: no Fixes:, Reported-by:, Cc: stable, or
  Tested-by:. Suggested-by Andi Kleen, SOB Dapeng Mi and Peter Zijlstra,
  Link to msgid `20260824082731.1013973-23`.
- [Phase 1] Body claims a warning only, no PEBS data loss, caused by a
  handled count of 1 after `GLOBAL_STATUS` is cleared.
- [Phase 2] Diff is a `void` to `int` change on `drain_pebs` and guest
  PEBS, plus `hweight64()` of counters actually seen. Empty drain still
  forces `handled` to 1.
- [Phase 2] Confirmed in `nmi.c` that `handled > 1` sets `swallow_nmi`,
  and that a non-matching RIP clears it. `unknown_nmi_error()` prints
  the KERN_EMERG text and panics only if `unknown_nmi_panic` or
  `panic_on_unrecovered_nmi` is set. Both are BSS zeros unless
  configured.
- [Phase 3] `git describe HEAD` / Makefile: v7.3.6. `d21954c8a0ff`
  (arch-PEBS drain) is in history. `c34db2f95094` exists as an object
  but `git merge-base --is-ancestor` against HEAD fails, and its parent
  fails too.
- [Phase 3] `git log -S x86_pebs_regs -- arch/x86/events/intel/ds.c` is
  empty. Local ICL and arch-PEBS drains use a stack `struct
  x86_perf_regs`.
- [Phase 4] Fetched the v10 cover and patch 22 from lore. Series is
  SIMD/eGPR/SSP sampling; patch 22 is the NMI fix. v4 notes the warning
  on PTL/NVL/DMR. Tip-bot merged it as `c34db2f95094` on 2026-09-08.
  Review reply on this patch reported no issues. Peter Zijlstra
  committed it.
- [Phase 5] Call chain: local NMI `"PMI"` → `perf_event_nmi_handler` →
  `intel_pmu_handle_irq` → `handle_pmi_common` → `x86_pmu_drain_pebs`.
  `nmi_handle()` adds handler return values. AMD comment in
  `arch/x86/events/amd/core.c` documents the same unknown-NMI failure if
  the count is not returned.
- [Phase 6] Local `handle_pmi_common()` still has `handled++` and a void
  drain call for both bit 62 and
  `GLOBAL_STATUS_ARCH_PEBS_THRESHOLD_BIT`.
  `DEFINE_STATIC_CALL_NULL(x86_pmu_drain_pebs)` is still at
  `arch/x86/events/core.c`. No prior suspicious-NMI fix in
  `arch/x86/events/`.
- [Phase 6] PDIST masks are already programmed from arch-PEBS CPUID
  (`DYN_CONSTR_PDIST`), so the trigger does not need the SIMD series.
- [Phase 8] Failure mode verified in source: ratelimited emergency
  unknown-NMI log, optional `nmi_panic()`. No sample-drop path in the
  diff.
- UNVERIFIED: how many production users set `panic_on_unrecovered_nmi`,
  and any bug tracker count beyond the author’s PTL/NVL/DMR report.

**YES**

 arch/x86/events/core.c       |  2 +-
 arch/x86/events/intel/core.c | 31 +++++++++++++++++---------
 arch/x86/events/intel/ds.c   | 43 ++++++++++++++++++++++++------------
 arch/x86/events/perf_event.h |  2 +-
 4 files changed, 51 insertions(+), 27 deletions(-)

diff --git a/arch/x86/events/core.c b/arch/x86/events/core.c
index 8b3ea0adb9655..13167fc3346b2 100644
--- a/arch/x86/events/core.c
+++ b/arch/x86/events/core.c
@@ -93,7 +93,7 @@ DEFINE_STATIC_CALL_NULL(x86_pmu_stop_scheduling,   *x86_pmu.stop_scheduling);
 
 DEFINE_STATIC_CALL_NULL(x86_pmu_sched_task,    *x86_pmu.sched_task);
 
-DEFINE_STATIC_CALL_NULL(x86_pmu_drain_pebs,   *x86_pmu.drain_pebs);
+DEFINE_STATIC_CALL_RET0(x86_pmu_drain_pebs,   *x86_pmu.drain_pebs);
 DEFINE_STATIC_CALL_NULL(x86_pmu_pebs_aliases, *x86_pmu.pebs_aliases);
 
 DEFINE_STATIC_CALL_NULL(x86_pmu_filter, *x86_pmu.filter);
diff --git a/arch/x86/events/intel/core.c b/arch/x86/events/intel/core.c
index 3ef80882843eb..d243bb843f766 100644
--- a/arch/x86/events/intel/core.c
+++ b/arch/x86/events/intel/core.c
@@ -3770,8 +3770,8 @@ static void intel_pmu_reset(void)
  *
  * The contents and other behavior of the guest event do not matter.
  */
-static void x86_pmu_handle_guest_pebs(struct pt_regs *regs,
-				      struct perf_sample_data *data)
+static int x86_pmu_handle_guest_pebs(struct pt_regs *regs,
+				     struct perf_sample_data *data)
 {
 	struct cpu_hw_events *cpuc = this_cpu_ptr(&cpu_hw_events);
 	u64 guest_pebs_idxs = cpuc->pebs_enabled & ~cpuc->intel_ctrl_host_mask;
@@ -3779,11 +3779,11 @@ static void x86_pmu_handle_guest_pebs(struct pt_regs *regs,
 	int bit;
 
 	if (!unlikely(perf_guest_state()))
-		return;
+		return 0;
 
 	if (!x86_pmu.pebs_ept || !x86_pmu.pebs_active ||
 	    !guest_pebs_idxs)
-		return;
+		return 0;
 
 	for_each_set_bit(bit, (unsigned long *)&guest_pebs_idxs, X86_PMC_IDX_MAX) {
 		event = cpuc->events[bit];
@@ -3793,9 +3793,14 @@ static void x86_pmu_handle_guest_pebs(struct pt_regs *regs,
 		perf_sample_data_init(data, 0, event->hw.last_period);
 		perf_event_overflow(event, data, regs);
 
-		/* Inject one fake event is enough. */
-		break;
+		/*
+		 * Inject one fake event is enough.
+		 * Returning 1 to inform PMI is handled.
+		 */
+		return 1;
 	}
+
+	return 0;
 }
 
 static int handle_pmi_common(struct pt_regs *regs, u64 status)
@@ -3844,9 +3849,11 @@ static int handle_pmi_common(struct pt_regs *regs, u64 status)
 	if (__test_and_clear_bit(GLOBAL_STATUS_BUFFER_OVF_BIT, (unsigned long *)&status)) {
 		u64 pebs_enabled = cpuc->pebs_enabled;
 
-		handled++;
-		x86_pmu_handle_guest_pebs(regs, &data);
-		static_call(x86_pmu_drain_pebs)(regs, &data);
+		handled += x86_pmu_handle_guest_pebs(regs, &data);
+		handled += static_call(x86_pmu_drain_pebs)(regs, &data);
+		/* Ensure no "suspicious NMI" warning for empty PEBS buffer. */
+		if (!handled)
+			handled++;
 
 		/*
 		 * PMI throttle may be triggered, which stops the PEBS event.
@@ -3873,8 +3880,10 @@ static int handle_pmi_common(struct pt_regs *regs, u64 status)
 	 */
 	if (__test_and_clear_bit(GLOBAL_STATUS_ARCH_PEBS_THRESHOLD_BIT,
 				 (unsigned long *)&status)) {
-		handled++;
-		static_call(x86_pmu_drain_pebs)(regs, &data);
+		handled += static_call(x86_pmu_drain_pebs)(regs, &data);
+		/* Ensure no "suspicious NMI" warning for empty PEBS buffer. */
+		if (!handled)
+			handled++;
 
 		if (cpuc->events[INTEL_PMC_IDX_FIXED_SLOTS] &&
 		    is_pebs_counter_event_group(cpuc->events[INTEL_PMC_IDX_FIXED_SLOTS]))
diff --git a/arch/x86/events/intel/ds.c b/arch/x86/events/intel/ds.c
index d0329a7eb8a56..eda5ddc7aa37f 100644
--- a/arch/x86/events/intel/ds.c
+++ b/arch/x86/events/intel/ds.c
@@ -2952,7 +2952,7 @@ __intel_pmu_pebs_events(struct perf_event *event,
 	__intel_pmu_pebs_last_event(event, iregs, regs, data, at, count, setup_sample);
 }
 
-static void intel_pmu_drain_pebs_core(struct pt_regs *iregs, struct perf_sample_data *data)
+static int intel_pmu_drain_pebs_core(struct pt_regs *iregs, struct perf_sample_data *data)
 {
 	struct cpu_hw_events *cpuc = this_cpu_ptr(&cpu_hw_events);
 	struct debug_store *ds = cpuc->ds;
@@ -2961,7 +2961,7 @@ static void intel_pmu_drain_pebs_core(struct pt_regs *iregs, struct perf_sample_
 	int n;
 
 	if (!x86_pmu.pebs_active)
-		return;
+		return 0;
 
 	at  = (struct pebs_record_core *)(unsigned long)ds->pebs_buffer_base;
 	top = (struct pebs_record_core *)(unsigned long)ds->pebs_index;
@@ -2972,22 +2972,25 @@ static void intel_pmu_drain_pebs_core(struct pt_regs *iregs, struct perf_sample_
 	ds->pebs_index = ds->pebs_buffer_base;
 
 	if (!test_bit(0, cpuc->active_mask))
-		return;
+		return 0;
 
 	WARN_ON_ONCE(!event);
 
 	if (!event->attr.precise_ip)
-		return;
+		return 0;
 
 	n = top - at;
 	if (n <= 0) {
 		if (event->hw.flags & PERF_X86_EVENT_AUTO_RELOAD)
 			intel_pmu_save_and_restart_reload(event, 0);
-		return;
+		return 0;
 	}
 
 	__intel_pmu_pebs_events(event, iregs, data, at, top, 0, n,
 				setup_pebs_fixed_sample_data);
+
+	/* PMC0 only */
+	return 1;
 }
 
 static void intel_pmu_pebs_event_update_no_drain(struct cpu_hw_events *cpuc, u64 mask)
@@ -3010,7 +3013,7 @@ static void intel_pmu_pebs_event_update_no_drain(struct cpu_hw_events *cpuc, u64
 	}
 }
 
-static void intel_pmu_drain_pebs_nhm(struct pt_regs *iregs, struct perf_sample_data *data)
+static int intel_pmu_drain_pebs_nhm(struct pt_regs *iregs, struct perf_sample_data *data)
 {
 	struct cpu_hw_events *cpuc = this_cpu_ptr(&cpu_hw_events);
 	struct debug_store *ds = cpuc->ds;
@@ -3019,11 +3022,12 @@ static void intel_pmu_drain_pebs_nhm(struct pt_regs *iregs, struct perf_sample_d
 	short counts[INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS] = {};
 	short error[INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS] = {};
 	int max_pebs_events = intel_pmu_max_num_pebs(NULL);
+	u64 events_bitmap = 0;
 	int bit, i, size;
 	u64 mask;
 
 	if (!x86_pmu.pebs_active)
-		return;
+		return 0;
 
 	base = (struct pebs_record_nhm *)(unsigned long)ds->pebs_buffer_base;
 	top = (struct pebs_record_nhm *)(unsigned long)ds->pebs_index;
@@ -3039,7 +3043,7 @@ static void intel_pmu_drain_pebs_nhm(struct pt_regs *iregs, struct perf_sample_d
 
 	if (unlikely(base >= top)) {
 		intel_pmu_pebs_event_update_no_drain(cpuc, mask);
-		return;
+		return 0;
 	}
 
 	for (at = base; at < top; at += x86_pmu.pebs_record_size) {
@@ -3103,6 +3107,7 @@ static void intel_pmu_drain_pebs_nhm(struct pt_regs *iregs, struct perf_sample_d
 		if ((counts[bit] == 0) && (error[bit] == 0))
 			continue;
 
+		events_bitmap |= BIT_ULL(bit);
 		event = cpuc->events[bit];
 		if (WARN_ON_ONCE(!event))
 			continue;
@@ -3124,6 +3129,8 @@ static void intel_pmu_drain_pebs_nhm(struct pt_regs *iregs, struct perf_sample_d
 						setup_pebs_fixed_sample_data);
 		}
 	}
+
+	return hweight64(events_bitmap);
 }
 
 static __always_inline void
@@ -3177,7 +3184,7 @@ __intel_pmu_handle_last_pebs_record(struct pt_regs *iregs,
 
 }
 
-static void intel_pmu_drain_pebs_icl(struct pt_regs *iregs, struct perf_sample_data *data)
+static int intel_pmu_drain_pebs_icl(struct pt_regs *iregs, struct perf_sample_data *data)
 {
 	short counts[INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS] = {};
 	void *last[INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS];
@@ -3187,10 +3194,11 @@ static void intel_pmu_drain_pebs_icl(struct pt_regs *iregs, struct perf_sample_d
 	struct pt_regs *regs = &perf_regs.regs;
 	struct pebs_basic *basic;
 	void *base, *at, *top;
+	u64 events_bitmap = 0;
 	u64 mask;
 
 	if (!x86_pmu.pebs_active)
-		return;
+		return 0;
 
 	base = (struct pebs_basic *)(unsigned long)ds->pebs_buffer_base;
 	top = (struct pebs_basic *)(unsigned long)ds->pebs_index;
@@ -3203,7 +3211,7 @@ static void intel_pmu_drain_pebs_icl(struct pt_regs *iregs, struct perf_sample_d
 
 	if (unlikely(base >= top)) {
 		intel_pmu_pebs_event_update_no_drain(cpuc, mask);
-		return;
+		return 0;
 	}
 
 	if (!iregs)
@@ -3218,6 +3226,7 @@ static void intel_pmu_drain_pebs_icl(struct pt_regs *iregs, struct perf_sample_d
 			continue;
 
 		pebs_status = mask & basic->applicable_counters;
+		events_bitmap |= pebs_status;
 		__intel_pmu_handle_pebs_record(iregs, regs, data, at,
 					       pebs_status, counts, last,
 					       setup_pebs_adaptive_sample_data);
@@ -3225,10 +3234,12 @@ static void intel_pmu_drain_pebs_icl(struct pt_regs *iregs, struct perf_sample_d
 
 	__intel_pmu_handle_last_pebs_record(iregs, regs, data, mask, counts, last,
 					    setup_pebs_adaptive_sample_data);
+
+	return hweight64(events_bitmap);
 }
 
-static void intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
-				      struct perf_sample_data *data)
+static int intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
+				     struct perf_sample_data *data)
 {
 	short counts[INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS] = {};
 	void *last[INTEL_PMC_IDX_FIXED + MAX_FIXED_PEBS_EVENTS];
@@ -3237,13 +3248,14 @@ static void intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
 	struct x86_perf_regs perf_regs;
 	struct pt_regs *regs = &perf_regs.regs;
 	void *base, *at, *top;
+	u64 events_bitmap = 0;
 	u64 mask;
 
 	rdmsrq(MSR_IA32_PEBS_INDEX, index.whole);
 
 	if (unlikely(!index.wr)) {
 		intel_pmu_pebs_event_update_no_drain(cpuc, X86_PMC_IDX_MAX);
-		return;
+		return 0;
 	}
 
 	base = cpuc->pebs_vaddr;
@@ -3282,6 +3294,7 @@ static void intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
 
 		basic = at + sizeof(struct arch_pebs_header);
 		pebs_status = mask & basic->applicable_counters;
+		events_bitmap |= pebs_status;
 		__intel_pmu_handle_pebs_record(iregs, regs, data, at,
 					       pebs_status, counts, last,
 					       setup_arch_pebs_sample_data);
@@ -3301,6 +3314,8 @@ static void intel_pmu_drain_arch_pebs(struct pt_regs *iregs,
 	__intel_pmu_handle_last_pebs_record(iregs, regs, data, mask,
 					    counts, last,
 					    setup_arch_pebs_sample_data);
+
+	return hweight64(events_bitmap);
 }
 
 static void __init intel_arch_pebs_init(void)
diff --git a/arch/x86/events/perf_event.h b/arch/x86/events/perf_event.h
index fab9da78a5c75..f674d6107163e 100644
--- a/arch/x86/events/perf_event.h
+++ b/arch/x86/events/perf_event.h
@@ -948,7 +948,7 @@ struct x86_pmu {
 	int		pebs_record_size;
 	int		pebs_buffer_size;
 	u64		pebs_events_mask;
-	void		(*drain_pebs)(struct pt_regs *regs, struct perf_sample_data *data);
+	int		(*drain_pebs)(struct pt_regs *regs, struct perf_sample_data *data);
 	struct event_constraint *pebs_constraints;
 	void		(*pebs_aliases)(struct perf_event *event);
 	u64		(*pebs_latency_data)(struct perf_event *event, u64 status);
-- 
2.53.0

