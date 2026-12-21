Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873613;
	b=Qr8UBvfom4J2zXk2gmyi60huisY4oFj77KB8Ho5ioCyono6uTN6QDAR4gHIXLRwCfKHe
	 DPLaPHrdsjbmu/zdy4Xo4TJ7UFC5AiOilkqdqHPdeyFzVYy0xEZAxByu88+1vCJfge/Yi
	 JdkCLgJh60GcTPImeHypZuhfTm72B09gk2I9w0RmRY9eaRwRV8Afm1S6zShDZFhbjE7Kd
	 UuEVafWgoqBbKrAcJJ3yqxmRQmW68AtW5UAH0dUatbaE4Z4Cdn5c67P5GROcbsgo8aETp
	 GxHZQ124oyU0em6Pb5z9k+W12aIvhy3Y2EhjfjO+lbrjEv0HrcjHmb6BqFq8ddmsgWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=DbqpSVVwS9gqADPY4wE72yKKghM1h0ToHgEq6z/mIzk=;
	b=R+6y6TuUyWyVPearNjHAm5wYWAczCgYDWWIe0KnS4qbSvXPSAYBbJZqFY7oJ31NBeVLD
	 0PlhaGCb4kWZmeQU0tNKALFTN5WyS6uB6THpYwHJo4gE/hCHm4P1zDnd+N61JzKEO0koM
	 8o90tXPT7WFQp4GVW5LAZh/l7HiF0MrYiOcGlK+X6mwLNfWAaq9XsbfQN6GPgJV+Nkn7z
	 jST4p95/99EHTsvso9rHhTxlhDwDM2QqYx/kEKzzhmc449EreW4z9eGrcZPC6Gx755En0
	 mweC+zaadzUkDMPBvaIsDT9neoaYFAjRGgQWDNd7ftZMQJGT7IWDVgPZi9cOz8w1WlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGaseDdb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 672D06079636;
	Mon, 21 Dec 2026 17:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YGaseDdb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC4821F008B4;
	Mon, 21 Dec 2026 17:20:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873613;
	bh=DbqpSVVwS9gqADPY4wE72yKKghM1h0ToHgEq6z/mIzk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YGaseDdb3otSg8ksUAEjXOo337URolzOc+YtQHxgoaNze2UgYaOCGDI4eO8XFfLKe
	 LUAgNeKaxbxdmOsyOdUwy1wAhoI7gQjkHwDEsQGYNA4jq7gXQHcmPow8VAdV1zEY0x
	 /SvzbT9Boen7lDiOR1A2ssV0PgW9ZvZF4Ec3Lse3CvCDskJIAYQzZVI4xLg9xoPJkS
	 ICzldkS6diqAOZcapi2bynnMh6Q2ZKprZHtW961dzOpQxXS3QJNdql49NG2pNqWoAt
	 vD8bu2vrmiM06Cn6MF+tWi3sdxY89tnbzaTBXxTwuTYdDo6gjzi4kFCwbA+DIWz6hR
	 FtjQSkst6EZdg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Timur=20Krist=C3=B3f?= <timur.kristof@gmail.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu/vm: Use init PTE flags in amdgpu_vm_handle_fault()
Date: Mon, 21 Dec 2026 11:52:20 -0500
Message-ID: <20261221171316.1184659-225-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Timur Kristóf <timur.kristof@gmail.com>

[ Upstream commit c00116825f2bfd7a7751549f3589c430ee37653e ]

PTE_IS_PTE seems necessary for handling retry faults on GFX12.

For reference see:
amdgpu_vm_pte_update_flags() that explains the problem
svm_range_get_pte_flags() that uses the flag on GFX12

Signed-off-by: Timur Kristóf <timur.kristof@gmail.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, v7.3.6. It
corrects GFX12 leaf PTEs written by the existing VM fault handler, and
on every other ASIC it leaves the PTE flags unchanged.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu/vm] [Use] [init PTE flags in
`amdgpu_vm_handle_fault()`]. The verb is not "fix", but the body
describes a missing hardware PTE bit.

**Step 1.2.** Record: tags present are only `Signed-off-by: Timur
Kristóf <timur.kristof@gmail.com>` and `Signed-off-by: Alex Deucher
<alexander.deucher@amd.com>`. No `Fixes:`, `Reported-by:`, `Tested-by:`,
`Reviewed-by:`, `Link:`, or `Cc: stable`. Absence of those tags is
expected for this review and is not a negative signal.

**Step 1.3.** Record: On GFX12, retry-fault handling needs
`AMDGPU_PTE_IS_PTE` (bit 63). The message points at
`amdgpu_vm_pte_update_flags()`, which already documents that cleared
leaf PTEs must carry `init_pte_flags`, and at
`svm_range_get_pte_flags()`, which sets the bit for every GC version `>=
12.0.0`. No stack trace, reproducer, or version range is given. The
failure mode is implied: a fault PTE that the hardware does not treat as
a leaf PTE.

**Step 1.4.** Record: This is a bug fix written as a flag correction. It
does not add a feature or an API. The same change was first posted
inside "Implement retry faults on Navi 4" and later reduced to this hunk
after review.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c` only. One
functional change in `amdgpu_vm_handle_fault()` plus a whitespace
rewrap. Scope is a single-function, single-file fix.

**Step 2.2.** Record: Before, the fault PTE was built as
`AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED | AMDGPU_PTE_SYSTEM`. After, that
value is ORed with `adev->gmc.init_pte_flags`. The compute branch still
overwrites `flags` with `AMDGPU_VM_NORETRY_FLAGS`, so compute fault
handling is unchanged. The dummy-page path (`amdgpu_vm_fault_stop ==
AMDGPU_VM_FAULT_STOP_NEVER`, the default, because the module parameter
is 0) and the silent-retry path keep the new bits.

**Step 2.3.** Record: Hardware PTE correctness. `AMDGPU_PTE_IS_PTE` is
`(1ULL << 63)`. In this tree `adev->gmc.init_pte_flags` is set to that
bit only for GC 12.1.0 (`gmc_v12_0_early_init()`).
`amdgpu_vm_pte_update_flags()` ORs `init_pte_flags` only for invalid
leaf PTEs (`!(flags & AMDGPU_PTE_VALID)`). The non-compute fault paths
set `AMDGPU_PTE_VALID` first, so they skip that workaround and program a
leaf entry the GFX12 walker does not recognize as a PTE. GART and SVM
already set the bit on GFX12.

**Step 2.4.** Record: The change matches PTE encoding already used
elsewhere in this tree. `init_pte_flags` is 0 unless GC 12.1.0 set it,
because `adev` comes from `devm_drm_dev_alloc()` → `kzalloc()`. Pre-
GFX12.1 behavior does not change. Regression risk is low: the compute
overwrite is preserved, and bit 63 on a valid leaf PTE is the normal
GFX12 encoding.

## Phase 3: Git history

**Step 3.1.** Record: The flag assignment blamed to `ec671737f8edfb`
("drm/amdgpu: add graceful VM fault handling", Christian König, December
2018). `init_pte_flags` was introduced by `db29ddf6505f3e` (Mukul Joshi,
April 2025) and is set for GC 12.1.0 only. The in-tree explanation of
why invalid leaves need that bit is `9d47b2c36b9a6c` (Siwei He, April
2026): without `AMDGPU_PTE_IS_PTE`, GFX12 PTEs fault as no-retry and
bypass the SVM/XNACK handler.

**Step 3.2.** Record: No `Fixes:` tag. Not applicable.

**Step 3.3.** Record: Recent `amdgpu_vm.c` history is unrelated VM-
reset, fence, and debugfs work. This hunk is not already present. It is
standalone relative to this tree: it does not change the function
signature and does not depend on the fence argument from the earlier
series revision.

**Step 3.4.** Record: Timur Kristóf wrote the patch while enabling Navi
4 retry faults. Alex Deucher, the amdgpu maintainer, signed off and
included it in the drm-next-7.4 pull. It is not a maintainer-authored
patch.

**Step 3.5.** Record: The symbol `adev->gmc.init_pte_flags` exists here.
A companion commit in that same 7.4 pull, "drm/amdgpu/gmc12: Use
AMDGPU_PTE_IS_PTE flag for init_pte_flags on GFX12.0", is not in v7.3.6.
Without it, GFX12.0 (Navi 4) still has `init_pte_flags == 0`, so this
patch does not change Navi 4. It does change GC 12.1.0, where the field
is already `AMDGPU_PTE_IS_PTE`. The patch applies and behaves correctly
with the code that is here.

## Phase 4: Mailing list

**Step 4.1.** Record: The commit is not in this tree, so `b4 dig` had no
hash to resolve. The thread is on amd-gfx. First submission was `[PATCH
6/7]` of "Implement retry faults on Navi 4" (29 May 2026), which also
added `AMDGPU_PTE_NOALLOC`. A later revision (`[PATCH 10/14]`, July
2026) used the commit text that landed. Christian König objected to
setting raw PTE bits and to `NOALLOC` on the dummy page, and asked for
`amdgpu_gmc_get_vm_pte()`. Timur pointed out that
`gmc_v12_0_get_vm_pte()` does not set `PTE_IS_PTE` except for PRT, so
that callback would not fix the fault. The merged patch drops `NOALLOC`
and keeps `init_pte_flags`. Tvrtko Ursulin asked for an AMD review; Alex
Deucher merged it in the 10 Sep 2026 drm-next-7.4 pull. No NAK of the
`init_pte_flags` hunk survived into the merged commit. No stable
nomination was found.

**Step 4.2.** Record: Recipients included the amd-gfx list. Christian
König (VM maintainer) reviewed the approach. Alex Deucher pulled the
reduced patch.

**Step 4.3.** Record: No bugzilla, syzbot, or `Reported-by` report. The
author found it while making retry-fault mitigation work: without the
right PTE flags the VM update does not resolve the fault. That is author
testing, not a multi-user report.

**Step 4.4.** Record: The surrounding series enables retry CAM, soft-IH
sizing, and GFX12.0 `init_pte_flags`. This hunk does not depend on those
to compile. The GFX12.0 flag assignment is what would make the same one-
line change take effect on Navi 4; it is a separate commit and is absent
here.

**Step 4.5.** Record: No stable-list discussion found for this subject.

## Phase 5: Code semantics

**Step 5.1.** Record: Only `amdgpu_vm_handle_fault()` is modified.

**Step 5.2.** Record: Callers are `amdgpu_gmc_handle_retry_fault()`
(from `gmc_v9_0`, `gmc_v10_0`, `gmc_v11_0`, and `gmc_v12_0` interrupt
handlers) and `gmc_v12_1_process_interrupt()` directly. Context is the
VM-fault IRQ, bottom half after delegation off the primary IH ring.
Reachable whenever the hardware raises a retry fault.

**Step 5.3.** Record: The function locks the VM by PASID, and for
compute contexts calls `svm_range_restore_pages()` first. It then calls
`amdgpu_vm_update_range()` → `amdgpu_vm_ptes_update()` →
`amdgpu_vm_pte_update_flags()`. Flags are passed through. Because the
non-compute flags include `AMDGPU_PTE_VALID`,
`amdgpu_vm_pte_update_flags()` will not add `init_pte_flags` itself. The
new OR is what gets the bit into the PTE written to the GPU.

**Step 5.4.** Record: A userspace GPU client that takes a VM fault on a
non-compute VM reaches this path. Compute VMs
(`amdgpu_vm_make_compute()` sets `is_compute_context`) still replace the
flags, and the invalid-PTE workaround already ORs `init_pte_flags` for
them. Default `amdgpu_vm_fault_stop` is 0
(`AMDGPU_VM_FAULT_STOP_NEVER`), so the common non-compute outcome is a
dummy-page PTE. Retry is off by default for `gc_ver >= 10.1.0`, except
GC 12.1.0 rev B0, where `amdgpu_gmc_noretry_set()` turns retry on. On
that hardware the path runs without a module parameter.

**Step 5.5.** Record: The same missing bit was already fixed for invalid
leaf clears by `9d47b2c36b9a6c`, and SVM sets it for all GFX12 in
`svm_range_get_pte_flags()`. The fault handler was the remaining valid-
PTE writer that skipped it.

## Phase 6: This tree

**Step 6.1.** Record: Local tree is v7.3.6 (`git describe HEAD`,
Makefile `VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`).
`amdgpu_vm_handle_fault()` still uses the 2018 flag expression at lines
3061–3062. The bug is present. GC 12.1 support, `init_pte_flags`, and
the fault IRQ path are all in this tree.

**Step 6.2.** Record: The pre-change context matches the patch. Expected
to apply cleanly.

**Step 6.3.** Record: No other commit in this file changes these flags.
`git log --oneline -20 -- drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c` shows
no equivalent fix.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM amdgpu VM subsystem. Criticality is IMPORTANT:
it affects AMD GPU users, not every kernel user. GFX12.1 is the chip
where this tree's `init_pte_flags` is non-zero.

**Step 7.2.** Record: `amdgpu_vm.c` is actively changing in this tree
(VM reset, fences, debugfs). The fault-handler flag line itself has been
stable since 2018; the GFX12 requirement arrived with `init_pte_flags`
in 2025 and the April 2026 leaf-PTE fix.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and ASIC-specific. Behavior
changes only when `init_pte_flags` is non-zero, which in this tree is GC
12.1.0, and only for non-compute VMs. GFX12.0 and older GPUs keep
identical flags because the field stays 0.

**Step 8.2.** Record: Trigger is a retry VM fault on a non-compute VM.
On GC 12.1.0 B0 that is the default (`noretry_default = false`). Other
GFX10+ parts need `amdgpu.noretry=0`, and on those parts this patch is a
no-op until `init_pte_flags` is populated. An unprivileged GPU client
can cause the fault; it cannot escalate privilege. The outcome is a bad
GPU page-table entry, not a kernel memory-safety bug.

**Step 8.3.** Record: The hardware does not treat the fault PTE as a
leaf PTE, so the dummy-page redirect or silent retry does not resolve
the fault. That matches the author's report that the update never
resolves the fault, and Siwei He's description of GFX12 entries faulting
as no-retry. User-visible result is a stuck GPU client or a fault storm,
not a kernel oops. Severity HIGH for the affected GPU, not a host panic.

**Step 8.4.** Record: Benefit is real on GC 12.1, where retry faults are
already handled and, on B0, enabled by default. Risk is very low: one OR
of a value that is already the documented GFX12 leaf bit, zero
everywhere else, compute path unchanged. Navi 4 is not fixed by this
commit alone; that does not make the GC 12.1 fix unsafe.

## Phase 9: Synthesis

**Step 9.1.** For: the missing bit is a real GFX12 PTE programming bug
on a live IRQ path; the same bit is already required by code in this
tree; the patch is two lines and a no-op when `init_pte_flags` is 0; the
maintainer merged it after the objected `NOALLOC` hunk was removed.
Against: no external bug report; Christian König wanted the flags to go
through `amdgpu_gmc_get_vm_pte()` (that callback does not set
`PTE_IS_PTE` on GFX12, which is why the direct OR was kept); GFX12.0
still needs the separate `init_pte_flags` assignment, which is not in
v7.3.6; compute VMs do not observe the change. Unresolved: no public
reproducer beyond the author's Navi 4 bring-up, and no count of how
often GC 12.1 non-compute VMs fault.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. It copies an existing per-ASIC
   init flag onto the one PTE writer that skipped it. Author-tested;
   maintainer merged the reduced form.
2. Fixes a real bug that affects users? PASS. GC 12.1 fault PTEs lack
   the bit the hardware needs. The path runs in this tree.
3. Important? PASS. Unresolved GPU VM faults hang the client or flood
   the fault handler. Not a host panic, but that is the failure this
   function exists to prevent.
4. Small and contained? PASS. One function, one flag OR.
5. No new features or APIs? PASS. No new ioctl, parameter, or hardware
   enablement in this diff.
6. Applies to this tree? PASS. The surrounding function matches the
   patch context, and `init_pte_flags` already exists.

**Step 9.3.** Record: Not a device ID, quirk table, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it. v7.3.6 already services GFX12.1 retry faults
and, on B0, enables them by default. Those non-compute fault PTEs are
written without `AMDGPU_PTE_IS_PTE`, so the hardware does not accept
them as leaf entries and the fault is not resolved. The patch adds only
the per-ASIC init flags the rest of the driver already uses, and it does
not change any ASIC where those flags are zero.

## Verification

- [Phase 1] Parsed the supplied message: no `Fixes:`, `Reported-by:`,
  `Link:`, or `Cc: stable`. Body cites `PTE_IS_PTE` on GFX12 and names
  `amdgpu_vm_pte_update_flags()` and `svm_range_get_pte_flags()`.
- [Phase 2] Diff is the `init_pte_flags` OR in
  `amdgpu_vm_handle_fault()` plus a whitespace rewrap. Compute branch
  still assigns `flags = AMDGPU_VM_NORETRY_FLAGS`.
- [Phase 2] Read `amdgpu_vm_pte_update_flags()`: `init_pte_flags` is
  added only when the leaf is not `AMDGPU_PTE_VALID`. Fault-handler non-
  compute flags include `VALID`, so they skip it.
- [Phase 2] `AMDGPU_PTE_IS_PTE` is `(1ULL << 63)` in `amdgpu_vm.h`.
  `svm_range_get_pte_flags()` sets it for `gc_ip_version >=
  IP_VERSION(12, 0, 0)`. GART sets it in `gmc_v12_0_gart_init()`.
- [Phase 3] `git blame` of lines 3061–3062: `ec671737f8edfb` (2018).
  `init_pte_flags` assignment: `db29ddf6505f3e`, GC 12.1.0 only. Leaf-
  clear fix already in tree: `9d47b2c36b9a6c`.
- [Phase 3] `git log --oneline -20 --
  drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c`: no equivalent flag fix.
  Current source still has the old expression.
- [Phase 4] Web search and fetch of the May 2026 cover letter and patch
  6/7, the July review (Christian König on raw PTE bits and `NOALLOC`;
  Timur's reply that `gmc_v12_0_get_vm_pte()` does not set
  `PTE_IS_PTE`), and the 10 Sep 2026 drm-next-7.4 pull which lists this
  subject next to the separate GFX12.0 `init_pte_flags` commit.
- [Phase 4] `b4 dig` was not run: the candidate hash is not in this
  checkout. Lore was retrieved from the mailing-list copies instead.
- [Phase 5] Callers: `amdgpu_gmc_handle_retry_fault()` from
  `gmc_v9_0.c`, `gmc_v10_0.c`, `gmc_v11_0.c`, `gmc_v12_0.c`;
  `gmc_v12_1.c` calls `amdgpu_vm_handle_fault()` directly. Flags reach
  `amdgpu_vm_ptes_update()` unchanged.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is `7.3.6`. Buggy
  lines are present. GFX12.0 `init_pte_flags` assignment is absent (only
  the 12.1.0 case assigns it).
- [Phase 6] `adev` is allocated with `devm_drm_dev_alloc()` in
  `amdgpu_drv.c`, and `__devm_drm_dev_alloc()` uses `kzalloc()`, so
  `init_pte_flags` is 0 on every other ASIC.
- [Phase 8] `amdgpu_vm_fault_stop` defaults to 0, which is
  `AMDGPU_VM_FAULT_STOP_NEVER` (dummy page). `amdgpu_gmc_noretry_set()`
  defaults retry off for `gc_ver >= 10.1.0`, and on for GC 12.1.0 when
  `(rev_id & 0xf) == 0x1`.
- UNVERIFIED: No independent user crash report. Effect on Navi 4 remains
  theoretical in this tree because `init_pte_flags` is 0 there; that did
  not decide the verdict. The GC 12.1 behavior is fully determined by
  code in this checkout.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 622038e8b593c..b118f84436c0d 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3083,7 +3083,8 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 	}
 
 	addr /= AMDGPU_GPU_PAGE_SIZE;
-	flags = AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
+	flags = adev->gmc.init_pte_flags |
+		AMDGPU_PTE_VALID | AMDGPU_PTE_SNOOPED |
 		AMDGPU_PTE_SYSTEM;
 
 	if (is_compute_context) {
@@ -3096,8 +3097,7 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 		/* Redirect the access to the dummy page */
 		value = adev->dummy_page_addr;
 		flags |= AMDGPU_PTE_EXECUTABLE | AMDGPU_PTE_READABLE |
-			AMDGPU_PTE_WRITEABLE;
-
+			 AMDGPU_PTE_WRITEABLE;
 	} else {
 		/* Let the hw retry silently on the PTE */
 		value = 0;
-- 
2.53.0

