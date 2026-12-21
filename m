Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873925;
	b=gr9xZrTPWXQar1LDKAtZ0OUdBEltZgt6X1/de0czLUEJ63EbVVBtJMPo5qMBXOK4NIDV
	 ZZam2Xsf4UB3nl+KUomfJud8jZsd02jM70hGQXnWu6Zhq8E6SrzCwDiYoXb+H/Dswd/jz
	 UWmw6eVhBPcH5qpIgNUttpHnq++azpfPdtMu4828jWML6y1iExKqWJdLZLaNP/Up7HTah
	 mzG+AfednxD+Chpn2mKNde36lS2xBdmSE30xrZp88pIWpc9BZfnfORtqVAKYh6Cf+j7PV
	 MkuVZRYXivTGNUssJct7IgpD54hbu4c0C9VYH316rbollA5bDP4p80Mjhc4V4LebddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ITYFIQf2mpUfkGpvvrYZquN46193A+VDC6rPDZ0gBOo=;
	b=H9KF2AbN4iYH3pF4GhxXhnJbd7IyJy/d9NUlZlt2Q3Gj0Uggy2d4UH+5YFVnRmmswtxN
	 4UohqmDfDoAz0gnDt/3QgLOJyGPWTzXESVt+DihW9g4vHbMdTOiFB2E1jZKXzuugg431g
	 av+dU5su5TEhSGmexvfVuuoGPlwtMpN6HENeBG/Qj3VcoyPVLUcgi1PLXKHsOd8flhwgP
	 HDu6Teg8zUO0mUYbW6QIMq3tNZtEfMcYGEjg2ANEWeFfRnVPD0p/fN+Km11f+h1Q0piIM
	 hYQUL907RfwweP/RwI8Ls5AhogEn5DFDstS/y9alL3RhJ1dvJ203xHCIlawyjYaAF2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOkGYHon;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCE7260894DA;
	Mon, 21 Dec 2026 17:25:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BOkGYHon
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 353371F000DB;
	Mon, 21 Dec 2026 17:25:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873925;
	bh=ITYFIQf2mpUfkGpvvrYZquN46193A+VDC6rPDZ0gBOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BOkGYHonMXEAJhVdO1gzuEw+P34VuqNdGGKc/ga2mmojASkPfT5RSFjFaNeUpFxnh
	 xW1q76HGmzfNCkKTZj3UVgz2zz4pa9OJEFoXc+eSXgwJlxKdm3Al33kcRxxo0Q60J+
	 4ucVQI9r/XLnoxILgTHG46C/zldOsPYwoj48vrcpuUlelWkRz+3xafO80DFaL7fehQ
	 Tn4nzTThTiW7ZjCHFxXwXbkgFHpzmHVYG77LAUrcDKKf9UK32UynpaaTePK28FtWyu
	 rAEfMCDZxtIt+czzoMo0YI9McYLk6s7sarmxpeF8BNZNLm7Re7dH75pKVtEpp7SByB
	 ZMhIn/Xo5heCw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Naman Jain <namjain@linux.microsoft.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Shradha Gupta <shradhagupta@linux.microsoft.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Wei Liu <wei.liu@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] x86/irq: Use irq_chip_retrigger_hierarchy() in fixup_irqs()
Date: Mon, 21 Dec 2026 11:55:07 -0500
Message-ID: <20261221171316.1184659-392-sashal@kernel.org>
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

From: Naman Jain <namjain@linux.microsoft.com>

[ Upstream commit 56aae8f478107bf325bf31f3b71c65933de2c57a ]

fixup_irqs() re-injects a pending interrupt on its new target CPU by
looking at the outermost domain chip and invoking its irq_retrigger()
callback directly. When the outermost chip does not implement
irq_retrigger(), the pending interrupt is silently dropped, which can
lead to lost interrupts on CPU hot-unplug.

Use irq_chip_retrigger_hierarchy() instead, which walks up the interrupt
hierarchy until it finds a chip that implements irq_retrigger(). This
fixes the issues for those chips which miss initializing irq_retrigger
callback.

While at it, use a scoped guard for desc->lock. VECTOR_RETRIGGERED is
now set only when the retrigger succeeds instead of unconditionally,
which is harmless today since apic_retrigger_irq() always returns 1.

Suggested-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Shradha Gupta <shradhagupta@linux.microsoft.com>
Reviewed-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Michael Kelley <mhklinux@outlook.com>
Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
Signed-off-by: Wei Liu <wei.liu@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is 7.3.6-based. `fixup_irqs()` still drops a pending
interrupt on CPU offline when the leaf irqchip has no `irq_retrigger()`
callback, and this commit fixes that path.

## Phase 1: Commit message forensics

**Record (1.1):** [x86/irq] [Use] `irq_chip_retrigger_hierarchy()` in
`fixup_irqs()` instead of calling only the outermost chip's
`irq_retrigger()`.

**Record (1.2):** No `Fixes:` tag. No `Reported-by:`. No `Tested-by:`.
`Suggested-by: Thomas Gleixner <tglx@kernel.org>`. `Reviewed-by:`
Shradha Gupta, Thomas Gleixner, Michael Kelley. `Signed-off-by:` Naman
Jain, Wei Liu. No `Cc: stable`. Upstream commit is
`56aae8f478107bf325bf31f3b71c65933de2c57a` (author 2026-09-23, committed
by Wei Liu 2026-11-02).

**Record (1.3):** On CPU hot-unplug, `fixup_irqs()` re-injects an
interrupt still pending in the outgoing CPU's IRR by calling the
outermost chip's `irq_retrigger()`. If that callback is missing, the
interrupt is dropped. The series cover letter (v6) names the user-
visible result for the Hyper-V root-partition PCI/MSI chip: lost
interrupts, stalls, and "No irq handler for vector". Root cause: the
leaf chip never implements retrigger; the x86 vector domain does, via
`apic_retrigger_irq()`.

**Record (1.4):** Not a hidden bugfix. The subject and body describe a
lost-interrupt fix. It is patch 2/4 of "x86/irq: Fix lost interrupts on
CPU hot-unplug". The cover letter says patch 1 is the minimal stable fix
and that patches 2–4 "do not need to be backported." That is a scoping
note, not a claim that this change is incorrect.

## Phase 2: Diff analysis

**Record (2.1):** One file, `arch/x86/kernel/irq.c`, about +8/−10 in
`fixup_irqs()` only. Single-function change under `CONFIG_HOTPLUG_CPU`.

**Record (2.2):**
- Before: if the vector is pending, take `desc->lock`, and if the leaf
  chip has `irq_retrigger`, call it and always mark the vector
  `VECTOR_RETRIGGERED`.
- After: call `irq_chip_retrigger_hierarchy()` on the leaf `irq_data`
  and set `VECTOR_RETRIGGERED` only when that call returns non-zero. The
  lock is the same `raw_spinlock`, held with `guard()` for the same
  block. Vectors that were not retriggered are still marked
  `VECTOR_UNUSED`.

**Record (2.3):** Logic / lost-interrupt fix.
`irq_chip_retrigger_hierarchy()` starts at `parent_data` and walks to
the first chip that implements `irq_retrigger()`. On x86 that is
`lapic_controller.irq_retrigger` = `apic_retrigger_irq()`, which IPIs
the new target CPU and returns 1. Chips whose leaf callback is already
`irq_chip_retrigger_hierarchy` take the same path as before. Chips with
a NULL callback, which previously dropped the interrupt, now reach the
vector domain.

**Record (2.4):** The change matches the existing MSI migration path in
`msi_set_affinity()`, which already calls
`irq_chip_retrigger_hierarchy()` on the leaf. Lock order stays
`desc->lock` then `vector_lock` inside `apic_retrigger_irq()`, which is
the order already used when the leaf callback is the hierarchy helper.
No new API. Regression risk is limited to an outermost chip with a
custom `irq_retrigger` that is not the hierarchy helper and whose
descriptor sits in `vector_irq[]`. In this tree the x86 leaf callbacks
that exist are the helper itself (IO-APIC, PCI MSI, DMAR, HPET, AMD
IOMMU, guest `pci-hyperv`). Xen's `retrigger_dynirq()` is event-channel
based and is not installed through `arch/x86/xen` into `vector_irq`.

## Phase 3: Git history

**Record (3.1):** `fixup_irqs()` has existed since the CPU-hotplug
vector migration code (Suresh Siddha, 2009). The direct
`chip->irq_retrigger` call is the long-standing form.
`irq_chip_retrigger_hierarchy()` was added in 2014 (`85f08c17de26f`) and
still starts at `parent_data`.

**Record (3.2):** No `Fixes:` tag on this commit. The series' patch 1
names `4691db0704ac` ("x86/hyperv: Switch to
msi_create_parent_irq_domain()", v6.17-rc1). That commit is an ancestor
of this tree. It dropped `irq_retrigger` from the Hyper-V root PCI/MSI
chip. v7.3.6's `hv_pci_msi_controller` / `hv_init_dev_msi_info()` still
do not set it. Patch 1 (`a2288c27550f4`) is not an ancestor of HEAD.

**Record (3.3):** On the upstream side this is patch 2 of 4. It does not
depend on patch 1: it no longer needs the leaf callback. Patch 4
(dropping the now-redundant `irq_retrigger` initializers) depends on
this change, not the other way around. Between this commit and `v7.4`,
the only later touch of these files is that cleanup. `v7.4` still
contains this `fixup_irqs()` logic. No revert.

**Record (3.4):** Author is Naman Jain (Microsoft). Suggested and
reviewed by Thomas Gleixner, the x86 IRQ maintainer. Also reviewed by
Michael Kelley and Shradha Gupta. Merged by Wei Liu.

**Record (3.5):** Standalone. `irq_chip_retrigger_hierarchy()`,
`guard(raw_spinlock)`, `is_vector_pending()`, and `VECTOR_RETRIGGERED`
are all present in v7.3.6. The pre-change `fixup_irqs()` in v7.3.6
matches the diff's old side.

## Phase 4: Mailing list

**Record (4.1):** `b4 dig` matched [PATCH v6 2/4] at https://lore.kernel
.org/all/20260923043023.3150498-3-namjain@linux.microsoft.com/ and the
cover letter https://lore.kernel.org/all/20260923043023.3150498-1-
namjain@linux.microsoft.com/. Series went v2 through v6. v6 is what was
committed. v4→v5 discussion (Thomas Gleixner and Michael Kelley) dropped
the `if (chip->irq_retrigger)` fallback and replaced the call with
`irq_chip_retrigger_hierarchy()` outright. No NAK on the committed
version.

**Record (4.2):** `b4 dig -w` shows To/Cc including Thomas Gleixner, the
x86 maintainers, Wei Liu, Michael Kelley, and linux-hyperv / linux-
kernel. Gleixner reviewed the patch.

**Record (4.3):** No separate bugzilla or syzbot report. The failure
mode is in the v6 cover letter: Hyper-V root-partition CPU hot-unplug
drops a pending MSI, causing stalls and "No irq handler for vector". The
code path matches that description.

**Record (4.4):** Series context:
- Patch 1 restores `chip->irq_retrigger = irq_chip_retrigger_hierarchy`
  on the Hyper-V root chip (`Fixes:`, `Cc: stable`). Not in this tree.
- Patch 2 is this commit.
- Patch 3 does the same in `msi_set_affinity()`.
- Patch 4 deletes the redundant initializers.

The cover letter says patches 2–4 do not need to be backported once
patch 1 is. Patch 2 still fixes the same bug on its own, and also covers
any other leaf chip that never grew the callback.

**Record (4.5):** The only stable discussion in the thread is that
split: patch 1 was added, at Wei Liu's request, as the one-line
backport, and this commit was left without `Cc: stable`. No later
objection or revert shows up before `v7.4`.

## Phase 5: Code semantics

**Record (5.1):** Modified function: `fixup_irqs()`. Callee that
matters: `irq_chip_retrigger_hierarchy()`.

**Record (5.2):** `fixup_irqs()` is called from `cpu_disable_common()`
in `arch/x86/kernel/smpboot.c`, after the CPU is marked offline.
`native_cpu_disable()` and `xen_pv_cpu_disable()` both reach that. This
is the CPU-offline path, not a syscall hot path.

**Record (5.3):** The helper walks `parent_data` and calls the first
`irq_retrigger`. On x86 that is `apic_retrigger_irq()`, which takes
`vector_lock` and sends an IPI to `apicd->cpu` / `apicd->vector` (the
target already updated by `irq_migrate_all_off_this_cpu()`).
`is_vector_pending()` is LAPIC IRR or a posted-interrupt bit.

**Record (5.4):** Reachable whenever a CPU is offlined with a device
interrupt still pending in IRR. MSI and similar edge interrupts do not
reassert on their own, so dropping them loses the event. Unprivileged
users cannot call this directly; the trigger is CPU hot-unplug (admin,
VM orchestration, or suspend offline).

**Record (5.5):** In v7.3.6 these leaf chips already set `.irq_retrigger
= irq_chip_retrigger_hierarchy`: IO-APIC, IR-IO-APIC, PCI MSI
(`x86_init_dev_msi_info`), DMAR MSI, HPET MSI, AMD IOMMU, and guest
`pci-hyperv`. For those, old and new `fixup_irqs()` call the same
function. They do not: Hyper-V root `hv_pci_msi_controller` (parent is
`x86_vector_domain`) and `uv_irq_chip` (also parented on the vector
domain). Those are the cases this commit newly fixes in this tree.

## Phase 6: This tree

**Record (6.1):** `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
Makefile is 7.3.6. v7.3.6's `fixup_irqs()` is the old leaf-only call.
The Hyper-V root chip in v7.3.6 has no `irq_retrigger`. The bug-
introducing Hyper-V conversion (`4691db0704ac`, v6.17-rc1) is an
ancestor. Upstream `56aae8f47810` is `v7.4-rc1-3` and is not an ancestor
of this branch.

**Record (6.2):** Clean apply. The v7.3.6 function matches the diff
context. `guard(raw_spinlock)` and `irq_chip_retrigger_hierarchy()` are
already in v7.3.6. x86 selects `IRQ_DOMAIN_HIERARCHY`.

**Record (6.3):** No other fix for this `fixup_irqs()` path is in the
7.3.6 baseline. Patch 1, the one-line Hyper-V callback restore, is not
in this tree.

## Phase 7: Subsystem

**Record (7.1):** x86 interrupt core, CPU hotplug. Criticality:
IMPORTANT. It affects every x86 CPU offline, but the behavior change is
only for chips that do not already retrigger through the hierarchy
helper.

**Record (7.2):** `arch/x86/kernel/irq.c` is actively maintained
(posted-MSI and vector work are in this tree). The buggy Hyper-V shape
has been present since v6.17.

## Phase 8: Impact and risk

**Record (8.1):** Platform-specific. All x86 CPU offlines run this
function. User-visible change is for interrupts whose leaf chip has no
`irq_retrigger`, notably Hyper-V root-partition PCI/MSI, plus UV.
Ordinary IO-APIC and PCI MSI in this tree already retrigger correctly.

**Record (8.2):** Trigger is CPU offline with the interrupt pending in
the local APIC IRR (or posted-interrupt bitmap). Common for MSI during
vCPU hot-unplug and CPU hotplug on a Hyper-V root partition. Not an
unprivileged syscall.

**Record (8.3):** Failure mode is a dropped edge interrupt: device stall
and "No irq handler for vector", not a guaranteed oops. Severity HIGH
for the affected platforms.

**Record (8.4):** Benefit is high for Hyper-V root (and any other chip
missing the callback): pending interrupts are re-injected instead of
dropped. Risk is low: one function, equivalent to the existing helper
for every chip that already uses it, reviewed by the IRQ maintainer, and
present unchanged in v7.4.

## Phase 9: Synthesis

**For:** Real lost-interrupt bug on CPU offline; the broken Hyper-V root
chip is in this tree and patch 1 is not; the fix is the same helper MSI
affinity migration already uses; small; no new API; prerequisites are in
v7.3.6; maintainer-reviewed; shipped in v7.4 with no follow-up fix to
this function.

**Against:** The author explicitly preferred the one-line Hyper-V
callback (patch 1) for stable and said this commit did not need to be
backported. Most x86 chips in v7.3.6 are already correct, so this is
broader than the one reported regression. A custom leaf `irq_retrigger`
stored in `vector_irq[]` would be skipped; no such x86 chip showed up in
v7.3.6.

**Unresolved:** No separate user count beyond the cover letter's
description of Hyper-V root stalls. No evidence that UV CPU offline has
been reported.

Stable checklist:
1. Obviously correct and tested? **PASS** — reviewed by Gleixner, same
   helper as `msi_set_affinity()`, in v7.4.
2. Fixes a real bug that affects users? **PASS** — pending IRQ dropped
   on CPU offline when the leaf chip has no callback; that chip is in
   this tree.
3. Important? **PASS** — lost interrupts and stalls on CPU hot-unplug,
   not a cosmetic change.
4. Small and contained? **PASS** — one function, ~18 lines.
5. No new features or APIs? **PASS**.
6. Applies to this tree? **PASS** — v7.3.6 context matches; helper and
   `guard()` already exist.

Exception category: none. This is a bugfix, not a device-id, quirk, DT,
or build fix.

The cover letter's "do not backport" note assumes patch 1 is the stable
vehicle. Patch 1 is not in this tree. This commit fixes the same bug
without it, does not change chips that already call the hierarchy
helper, and is the change that actually belongs in `fixup_irqs()`.

Verification:
- [Phase 1] Parsed the commit body and tags from `git show
  56aae8f478107bf325bf31f3b71c65933de2c57a` (Reviewed-by
  Gleixner/Kelley/Gupta, Suggested-by Gleixner; no Fixes, no Cc:
  stable).
- [Phase 2] Compared the diff with `fixup_irqs()` and with
  `irq_chip_retrigger_hierarchy()` in `kernel/irq/chip.c` (walk starts
  at `parent_data`, returns 0 if none).
- [Phase 2] `apic_retrigger_irq()` in `arch/x86/kernel/apic/vector.c`
  sends an IPI and returns 1. Only x86 `.irq_retrigger` assignment in
  the current tree is `lapic_controller`.
- [Phase 3] `git merge-base --is-ancestor 4691db0704ac HEAD` succeeded;
  `git describe` of that commit is `v6.17-rc1-11-g4691db0704ac1`.
  `a2288c27550f4` (patch 1) is not an ancestor.
- [Phase 3] `git log 56aae8f47810..v7.4 -- arch/x86/kernel/irq.c` shows
  only the later "drop redundant irq_retrigger inits" commit. v7.4's
  `fixup_irqs()` still uses `irq_chip_retrigger_hierarchy()`.
- [Phase 4] `b4 dig -c 56aae8f47810` found v6 2/4; `b4 dig -a` listed
  v2–v5; `b4 dig -w` listed Gleixner and the x86/hyperv lists. Cover
  letter fetched from lore: patch 1 is the Cc: stable fix; patches 2–4
  "do not need to be backported."
- [Phase 5] Callers: `cpu_disable_common()` → `fixup_irqs()` in
  `arch/x86/kernel/smpboot.c`. `is_vector_pending()` is in
  `arch/x86/include/asm/apic.h`.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  `VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`. v7.3.6 `fixup_irqs()` is the pre-
  patch code. `irq_chip_retrigger_hierarchy` and
  `DEFINE_LOCK_GUARD_1(raw_spinlock` exist in v7.3.6.
- [Phase 6] v7.3.6 `git grep irq_retrigger` shows the helper already
  installed on IO-APIC, PCI MSI, DMAR, HPET, AMD IOMMU, and guest pci-
  hyperv. v7.3.6 Hyper-V root chip and `uv_irq_chip` do not set it.
- [Phase 8] Failure mode taken from the v6 cover letter and matched to
  the code: NULL leaf callback skips retrigger, vector becomes
  `VECTOR_UNUSED`, edge interrupt is not re-injected.
- UNVERIFIED: No bugzilla count of affected machines. Did not prove Xen
  PV `vector_irq[]` entries never use `retrigger_dynirq` during
  `fixup_irqs()`; no `vector_irq` references under `arch/x86/xen`, and
  v7.4 shipped this change without a Xen follow-up.

**YES**

 arch/x86/kernel/irq.c | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/arch/x86/kernel/irq.c b/arch/x86/kernel/irq.c
index 30122f0b3af96..acdc1145cce6d 100644
--- a/arch/x86/kernel/irq.c
+++ b/arch/x86/kernel/irq.c
@@ -469,7 +469,7 @@ void fixup_irqs(void)
 	unsigned int vector;
 	struct irq_desc *desc;
 	struct irq_data *data;
-	struct irq_chip *chip;
+	int ret;
 
 	irq_migrate_all_off_this_cpu();
 
@@ -490,21 +490,19 @@ void fixup_irqs(void)
 	 * nothing else will touch it.
 	 */
 	for (vector = FIRST_EXTERNAL_VECTOR; vector < NR_VECTORS; vector++) {
-		if (IS_ERR_OR_NULL(__this_cpu_read(vector_irq[vector])))
+		desc = __this_cpu_read(vector_irq[vector]);
+
+		if (IS_ERR_OR_NULL(desc))
 			continue;
 
 		if (is_vector_pending(vector)) {
-			desc = __this_cpu_read(vector_irq[vector]);
-
-			raw_spin_lock(&desc->lock);
+			guard(raw_spinlock)(&desc->lock);
 			data = irq_desc_get_irq_data(desc);
-			chip = irq_data_get_irq_chip(data);
-			if (chip->irq_retrigger) {
-				chip->irq_retrigger(data);
+			ret = irq_chip_retrigger_hierarchy(data);
+			if (ret)
 				__this_cpu_write(vector_irq[vector], VECTOR_RETRIGGERED);
-			}
-			raw_spin_unlock(&desc->lock);
 		}
+
 		if (__this_cpu_read(vector_irq[vector]) != VECTOR_RETRIGGERED)
 			__this_cpu_write(vector_irq[vector], VECTOR_UNUSED);
 	}
-- 
2.53.0

