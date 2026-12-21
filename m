Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874609;
	b=FQCwLT3NoXh/hqN8IeIQ5NhzRQQfENIZVNz+HMUbHMMotgaC8USK15Cz+4axvoVFPFJi
	 MP8UB1f4wkBfkkZolS/h3RNPtaL7YeEX5+kkIS9u/bim/NsF6PKeKNf3gn43sZX8nyz+4
	 cfWC1XUkt8QF18rpLlGu4+A+ccuJRvPtORU4n2XCj7gGjP/uTCY5MIpj205UyBO6gJNWP
	 Tu16HaxbSL/VwijmyufaMM191XqubxigKeK7CRYq+Sh8Kglp+IxjFP1muAknSS0zDMeRH
	 PBgHA0ecbwdE/rtL896UQpti24B3OI5yLYL+TOgkVXr348bRi1KUOXQUou3EzyXqOLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874609;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dsu3xtkEqWrpNoz0o6aXVG/de8bIQbf3BzLNY5OFzH4=;
	b=g5SeUGbgvhXmwDKZvcsV0gOAHBiu2owfKCVrux1E5Vhu+U3sv07X74waflCaWrwknUET
	 jjnyZ0m1Z4d2iKYR+3PwaPBDQFPeM/kkbPgmAkD0h5iFJLexDGszk8W4N3gJD28CSkRH5
	 e//RFU9vyFWXW3N8qRWBALryPbTcUUNDTgxxXbh//kKWyhMWibO0QA9gS9fbSCd1cciV/
	 SK79s/u0v8GyGija5qV84roawJl/L1AlGIIT8D9DC+fyixqvaMdF2cgL5hrqCNEmE9+zN
	 ZrY3iUgUY6PMRIIMqMbGubrOlX2LeFWXc72bYEuail1Te/7yzC74bkB78YtTJwVh21A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f/8zPW6+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C343607FD73;
	Mon, 21 Dec 2026 17:36:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f/8zPW6+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4691F000DB;
	Mon, 21 Dec 2026 17:36:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874609;
	bh=dsu3xtkEqWrpNoz0o6aXVG/de8bIQbf3BzLNY5OFzH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f/8zPW6+uVW2eCbJZOMz6cRGZGevfojp1cDJpGaicAUwxwGYmHDKlHQd+B+NCBVQl
	 934yRdKg/Ah/wS77k7LymOIZ9L8Y5I3t/1oSlGAYeoJj2Lx+vVdCJtBWLZcZdi3x5M
	 XJ/Pxw6f16Z0jDFmFe4vldPwZyUBfkuk06RIlcE3tnd8Qn6feSRmvTgB9jI9OiDwvJ
	 V+t8lv+GLEYDqGtxclJlOSwPIwyQlU6gcxKSmrwImFSu643XhYVeeEVoxZdSkL0G6r
	 7UY4D+/jUXVG29jE3+0YzKFt19brES1gOHPYL0hkjgzntVt63JAz1/tMto7piBrh9+
	 A6Kz7BmqmKPuA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Philip Yang <Philip.Yang@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Fix GMC v12.1.0 MID1 page fault vmhub selection
Date: Mon, 21 Dec 2026 12:01:17 -0500
Message-ID: <20261221171316.1184659-762-sashal@kernel.org>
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

From: Philip Yang <Philip.Yang@amd.com>

[ Upstream commit 71ad3f6d66e9d0ce85aa969788f4f8ac1e1d13ab ]

For GMC v12.1.0, the IH cookie NodeID spacing is 8 (MID0=0x0, MID1=0x8),
not 4. The wrong divisor caused NPA page faults (node_id=8) to select
mmhub2 instead of the correct mmhub1.

Fix the divisor from 4 to 8, and add a comment documenting the NodeID
to DIE mapping for reference.

Warn once if page fault from the vmhub but vmhub print fault status
function not initialized because not all hubs are initialized.

Signed-off-by: Philip Yang <Philip.Yang@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The GMC v12.1.0 page-fault handler in this 7.3.6 tree still divides the
interrupt NodeID by 4. On a second memory die that selects an
uninitialized VM hub and can oops in the fault IRQ. The fix belongs in
this tree.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdgpu] [Fix] GMC v12.1.0 MID1 page-fault VM-
hub selection. The subject is an explicit bug fix in the AMD GPU memory
controller.

**Step 1.2:** Record: Tags present:
- Signed-off-by: Philip Yang \<Philip.Yang@amd.com\> (author)
- Reviewed-by: Felix Kuehling \<felix.kuehling@amd.com\> (KFD
  maintainer)
- Signed-off-by: Alex Deucher \<alexander.deucher@amd.com\> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
  Fixes/Cc stable is expected for this review and is not a negative
  signal.
- No syzbot report.

**Step 1.3:** Record: For GMC v12.1.0 the IH cookie NodeID spacing is 8
(MID0 = 0x0, MID1 = 0x8), not 4. Dividing by 4 makes a node_id 8 fault
select mmhub2 instead of mmhub1. The patch changes the divisor to 8,
documents the NodeID-to-die map, and warns once instead of calling a
missing per-hub fault-status printer, because not every hub slot is
initialized. No stack trace, version range, or reproducer steps are in
the message. The author states the root cause as the wrong divisor.

**Step 1.4:** Record: This is not a hidden bug fix. The subject and body
describe a wrong hardware index and a missing function pointer.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c`. About +23/−1. Functions
touched: `gmc_v12_1_process_interrupt` only. Scope: single-file surgical
fix. Most of the added lines are a comment.

**Step 2.2:** Record:
- Hunk 1: VMC (MMHUB) faults used `AMDGPU_MMHUB0(node_id / 4)`. After
  the change they use `node_id / 8`. This is the normal page-fault IRQ
  path, not an error path. GFX-hub faults are unchanged.
- Hunk 2: After the fault-status register is read, cleared, and cached,
  the code called `hub->vmhub_funcs->print_l2_protection_fault_status()`
  unconditionally. It now returns after `dev_warn_once()` if
  `vmhub_funcs` or the print callback is NULL.

**Step 2.3:** Record: Logic bug plus NULL-pointer dereference.
`AMDGPU_MMHUB0(x)` is `8 + x` (`amdgpu_vm.h`). node_id 8 therefore
becomes hub index 10 (`AMDGPU_MMHUB0(2)`, the third MMHUB0 instance)
instead of index 9 (`AMDGPU_MMHUB0(1)`). GMC 12.1 only initializes
`AMDGPU_MMHUB0(i)` for `i < hweight32(adev->aid_mask)`
(`gmc_v12_0_sw_init`). `mmhub_v4_2_0_mid_init` sets `vmhub_funcs` only
for those instances. `adev` comes from `devm_drm_dev_alloc`, so an
unused slot stays zeroed: register offsets are 0 and `vmhub_funcs` is
NULL. The handler then does `RREG32`/`WREG32_P` through those zero
offsets and, if the read is non-zero, calls a NULL function pointer.

The existing IH v7.1 decoder in this tree already documents the real
encoding: `node_id >> 3` is the MID index
(`ih_v7_0_node_id_to_die_name`). That is a divide by 8. MID0 stays on
hub 0 either way (`0/4 == 0/8`).

**Step 2.4:** Record: The divisor change matches the NodeID map already
implemented for this IH version. The NULL check only skips the printer;
it does not change hub programming on an initialized hub. GFX-hub
selection is untouched. Regression risk is low. Residual limitation: the
new check is after the status-register read and the `WREG32_P` clear, so
a still-uninitialized hub can still touch MMIO offset 0 before the warn.
The node_id 8 case no longer selects that hub.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` shows `vmhub = AMDGPU_MMHUB0(node_id /
4)` and the unchecked print call introduced by `4c5f7d73883355`
(“drm/amdgpu: Add interrupt handler for GFX 12.1.0”, Mukul Joshi,
committed 2025-12-10). `git merge-base --is-ancestor 4c5f7d73883355
HEAD` is true. The `/4` was copied from older GMC code
(`gmc_v9_0_process_interrupt` still uses `node_id / 4`, which matches
that generation’s spacing). GMC v12.1’s spacing is 8.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The introducing
commit is in this tree, as checked above.

**Step 3.3:** Record: Recent history of `gmc_v12_1.c` in this tree is
TLB-flush and fault-address work (`e3e7fdece7069`, `5227c2c77c386`,
`cda6ab11c1a25`, `8efa1a11e160d`). None of them change the divisor. `git
log --grep="vmhub selection"` and `--grep="MID1"` on
`drivers/gpu/drm/amd/amdgpu/` do not contain this fix. Standalone
relative to this tree. A public cgit log of a newer tree dates this fix
to 2026-08-25 and shows later GMC 12.1 commits (including
`amdgpu_gmc_handle_retry_fault`) that are not in this checkout. The
patch context matches the pre-refactor handler that is still here.

**Step 3.4:** Record: Philip Yang already changed this function in-tree
(`8efa1a11e160d`, 57-bit fault addresses). Felix Kuehling reviewed. Alex
Deucher applied it. That is the normal amdgpu maintainer path.

**Step 3.5:** Record: The patch uses only symbols that exist here:
`AMDGPU_MMHUB0`, `SOC_V1_0_IH_CLIENTID_VMC` (`soc_v1_0_ih_clientid.h`),
`vmhub_funcs->print_l2_protection_fault_status` (set by `mmhub_v4_2_0`
and `gfxhub_v12_1`), and `dev_warn_once`. No prerequisite commit. It can
apply on its own.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` could not be run. `https://lore.kernel.org/amd-
gfx/?q=Fix+GMC+v12.1.0+MID1+page+fault+vmhub` returned HTTP 403. The
same patch text (blob index `5fe43f7eab29d..ecd17ee160194`, +23/−1)
appears in an Alex Deucher amd-gfx batch dated 2026-08-21, with
Reviewed-by Felix Kuehling and Signed-off-by Alex Deucher. It is listed
in the amd-drm-next-7.4-2026-09-10 pull
(https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html). A yocto cgit log of `gmc_v12_1.c` dates
the commit 2026-08-25. No v2/v3 and no NAK were found in the copies that
were readable. A scoop index labeled the message “[PATCH 02/13]”; the
other messages in that digest are unrelated (the first is a KFD CU-mask
check). That label is not a functional dependency.

**Step 4.2:** Record: Recipients from `b4 dig -w` are unverified (no
local SHA, lore 403). The tags that are in the patch show review by
Felix Kuehling and acceptance by Alex Deucher.

**Step 4.3:** Record: No Reported-by, bugzilla, or syzbot link. The
failure mode is described by the author: node_id 8 selects the wrong
hub.

**Step 4.4:** Record: The change does not depend on the UALink/NPA
series that sits next to it in the 7.4 pull. Those NPA commits show up
later (2026-09-02 on the cgit log) and are not required for this
divisor. node_id 8 is MID1 in the IH map that this tree already has.

**Step 4.5:** Record: No stable-list discussion was retrieved (lore
403). Unverified whether anyone asked for or rejected a stable backport.
Lack of a Cc: stable tag is not evidence against the fix.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Only `gmc_v12_1_process_interrupt` is modified. It
is wired as `.process` of `gmc_v12_1_irq_funcs` and installed for GC
12.1.0 by `gmc_v12_1_set_irq_funcs()` from `gmc_v12_0_early_init()`.

**Step 5.2:** Record: Callers are the AMDGPU IRQ core via
`adev->gmc.vm_fault.funcs->process`. GC 12.1 registers VMC fault, UTCL2
fault, UTCL2 retry, and VMC retry on that source (`gmc_v12_0_sw_init`).
Context: GPU interrupt handler, including the primary IH ring. Not
module init.

**Step 5.3:** Record: On the VMC path the function picks `hub =
&adev->vmhub[vmhub]`, may call `amdgpu_vm_handle_fault` for retry faults
(that path uses `node_id`, not `vmhub`), then
`RREG32(hub->vm_l2_pro_fault_status)`,
`WREG32_P(hub->vm_l2_pro_fault_cntl, ...)`,
`amdgpu_vm_update_fault_cache(..., vmhub)`, and the print callback.
`amdgpu_vm_handle_fault` returns true only when SVM restore succeeds;
otherwise the handler falls through to the status-register path.
`kgd2kfd_vmfault_fast_path` returns false on the primary IH ring, so the
first fault continues into that path.

**Step 5.4:** Record: Reachable from userspace. A GPU VM fault (unmapped
address, SVM miss, no-retry fault) on the VMC client with node_id 8
enters this function. IH decode stores `entry->node_id = (dw[3] >> 16) &
0xff` (`amdgpu_ih_decode_iv_helper`). No-retry faults skip the retry
block and, after the ratelimit check and the non-SR-IOV check, read the
selected hub’s fault status and call the printer. That is a normal,
user-triggerable GPU fault, not an init-only path.

**Step 5.5:** Record: `gmc_v9_0` still uses `node_id / 4`, which matches
that ASIC’s spacing and should not be changed by this patch. No other
GMC v12.1 copy of this divisor exists. The IH v7.1 helper is the sibling
that already uses `node_id >> 3`.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`. The buggy line is present at
`drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c:131` (`node_id / 4`) and the
unchecked call is at line 240. The bug was introduced with the GFX 12.1
interrupt handler (2025-12-10) and is still unfixed here. IH v7.1, which
is what GC 12.1 uses (`amdgpu_discovery_set_ih_ip_blocks` for OSSSYS
7.1.0), already documents MID index as `node_id >> 3` (commit
`ba82f2b9c12a4`, 2026-04-24, in this tree).

**Step 6.2:** Record: Clean apply. The pre-change lines match this file,
including the surrounding `SOC_V1_0_IH_CLIENTID_VMC` branch and the
`amdgpu_vm_update_fault_cache` call immediately above the missing NULL
check. No conflicting edit of those lines in this tree.

**Step 6.3:** Record: No other fix for this divisor is in this tree
(`git log --grep` on the amdgpu directory, and the current source still
divides by 4).

## Phase 7: Subsystem context

**Step 7.1:** Record: DRM amdgpu, GMC/VM fault handling for GC/GMC
12.1.0. Criticality: IMPORTANT for that GPU, not core kernel. Multi-die
parts (more than one AID/MID) are the ones that hit node_id 8.
`soc_v1_0_init_soc_config` builds `aid_mask` from the XCC mask, 4 XCCs
per AID, and GMC init creates one MMHUB0 instance per set AID bit.

**Step 7.2:** Record: The file is actively maintained in this tree
through 2026-10-01 (`e3e7fdece7069`). The buggy handler itself has been
stable since it was added.

## Phase 8: Impact and risk

**Step 8.1:** Record: Device-specific. Affected users are systems with a
GMC v12.1.0 / GC 12.1.0 GPU that has a second MID (node_id 8). Single-
MID parts keep the same hub index for node_id 0.

**Step 8.2:** Record: Trigger is an MMHUB/VMC page fault whose IH cookie
node_id is 8 (MID1). GPU page faults are ordinary (bad GPU address, SVM
migration miss, no-retry fault) and can be caused by an unprivileged
process that can submit GPU work. The logging path is ratelimited, but
the first fault in the window still takes it. SR-IOV VFs return before
the register read.

**Step 8.3:** Record: Failure mode is a NULL dereference of
`hub->vmhub_funcs` in the fault interrupt handler when the selected hub
was never initialized, after a possible RMW of MMIO offset 0. That is a
kernel oops. Even when the status read is zero and the oops is avoided,
the real hub’s fault status is not read or cleared, and
`amdgpu_vm_update_fault_cache` records the wrong vmhub for userspace.
Severity: HIGH (oops on a user-triggerable GPU fault). Exact damage from
an MMIO offset-0 RMW was not verified beyond “the offsets are zero on an
uninitialized hub.”

**Step 8.4:** Record: Benefit is high for these GPUs: stops a wrong-hub
selection that oopses the fault handler and mis-reports the fault. Risk
is very low: one arithmetic change that does not affect MID0, plus a
NULL guard and a comment, confined to one interrupt callback. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record:

For backporting:
- Real wrong-hub bug, confirmed against the IH v7.1 NodeID layout
  already in this tree.
- Uninitialized hub slot leads to a NULL function-pointer call on a
  userspace-reachable GPU fault path.
- Small, obviously correct, no new API or feature.
- Reviewed by Felix Kuehling and applied by Alex Deucher; in drm-next
  for 7.4 (2026-08-25) and absent from this 7.3.6 tree.
- Introducing commit is an ancestor of HEAD. Patch context matches this
  file.

Against:
- Only multi-MID GMC 12.1 parts hit it.
- The NULL check does not cover the earlier MMIO access on a still-wrong
  hub.
- No public user report or syzbot crash was found; the author’s
  description is the evidence of the trigger.

Unresolved:
- Full lore thread and any stable-list discussion (lore returned 403;
  commit SHA is not in this repo, so `b4 dig` was not run).
- Whether an MMIO read of offset 0 is typically non-zero on this
  hardware. The NULL call itself does not depend on that if status is
  non-zero; if status is zero the oops is skipped and the remaining bug
  is wrong fault reporting.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. Divisor matches the in-tree IH
   map; maintainer review and sign-off. No separate Tested-by tag.
2. Fixes a real bug that affects users? PASS. MID1 faults select MMHUB0
   instance 2, which this driver does not initialize on a 2-AID part.
3. Important issue? PASS. NULL dereference in the VM-fault IRQ path
   (HIGH). Also wrong fault-status hub and wrong userspace fault cache.
4. Small and contained? PASS. One function, roughly 23 lines, mostly a
   comment.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. Buggy code and all callees are present;
   context matches.

**Step 9.3:** Record: No exception category. This is a normal bug fix,
not a device ID, quirk, DT update, build fix, or documentation-only
change.

**Step 9.4:** This 7.3.6 tree contains the GFX 12.1 fault handler and
the IH v7.1 NodeID encoding, and it still divides by 4. The fix is
small, matches hardware this tree already describes, and prevents an
oops on MID1 page faults. It should be backported here.

## Verification

- [Phase 1] Parsed the supplied message: Fix subject; SOB Philip Yang;
  Reviewed-by Felix Kuehling; SOB Alex Deucher; no Fixes, Reported-by,
  Link, or Cc: stable.
- [Phase 2] Diff is one file. `node_id / 4` becomes `node_id / 8`. NULL
  check added before `print_l2_protection_fault_status`.
- [Phase 2] `AMDGPU_MMHUB0(x)` is `8 + x`; `AMDGPU_MAX_VMHUBS` is 13
  (`amdgpu_vm.h`). node_id 8 with `/4` is hub 10, in range but the third
  MMHUB0 instance.
- [Phase 2] `gmc_v12_0_sw_init` sets `AMDGPU_MMHUB0(i)` only for `i <
  hweight32(aid_mask)`. `mmhub_v4_2_0_mid_init` assigns `vmhub_funcs`
  only inside that mask. `devm_drm_dev_alloc` zeroes `adev`.
- [Phase 2] `ih_v7_0_node_id_to_die_name` uses `mid_id = node_id >> 3`
  for IH 7.1.0, with MID0 = 0 and MID1 = 8.
- [Phase 3] `git blame`: divisor and print call from `4c5f7d73883355`
  (2025-12-10). `git merge-base --is-ancestor` exit 0.
- [Phase 3] `git log --grep="vmhub selection"` and `--grep="MID1"` on
  `drivers/gpu/drm/amd/amdgpu/` did not find this fix. File tip in this
  tree is `e3e7fdece7069` (2026-10-01).
- [Phase 3] Philip Yang’s prior commit on this file: `8efa1a11e160d`.
- [Phase 4] lore.kernel.org query returned 403. `b4 dig` not run: commit
  is not in this repo. Patch body matched the 2026-08-21 amd-gfx copy
  and the 2026-09-10 drm-next-7.4 pull. Yocto cgit lists the commit on
  2026-08-25. No NAK seen. `ecd17ee160194` in the diff index line is a
  blob id, not a commit SHA.
- [Phase 5] `.process = gmc_v12_1_process_interrupt`; installed from
  `gmc_v12_0_early_init` for `IP_VERSION(12, 1, 0)`. VMC/UTCL2 fault and
  retry IRQs registered in `gmc_v12_0_sw_init`.
- [Phase 5] `amdgpu_ih_decode_iv_helper` sets `node_id` from IH dword 3.
  `amdgpu_vm_handle_fault` returns false except on successful SVM
  restore, so the status path still runs. `kgd2kfd_vmfault_fast_path`
  returns false on the primary ring.
- [Phase 5] `SOC_V1_0_IH_CLIENTID_VMC` is 0x12. Discovery attaches
  `ih_v7_0_ip_block` for OSSSYS 7.0.0 and 7.1.0.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Line 131 is still `node_id /
  4`. Line 240 is still the unchecked call. Context matches the patch.
- [Phase 8] Unprivileged GPU work can raise a VM fault. Oops severity is
  from the NULL `vmhub_funcs` call on an uninitialized hub, verified in
  source. Harm of an MMIO offset-0 RMW is UNVERIFIED beyond the zeroed
  offsets.
- UNVERIFIED: lore thread URL, full reviewer list from `b4 dig -w`,
  stable-list discussion, and whether register 0 reads back non-zero on
  this GPU.

 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
index 5d0d316fa94e0..d1c279104d7eb 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
@@ -100,6 +100,23 @@ static int gmc_v12_1_vm_fault_interrupt_state(struct amdgpu_device *adev,
 	return 0;
 }
 
+/*
+ * NodeID definition in interrupt cookie for gmc v12.1.0
+ *
+ * DIE		IH Cookie NodeID
+ * MID0		0x0
+ * AID0		0x1
+ * AID0.XCD0	0x2
+ * AID0.XCD1	0x3
+ * AID0.XCD2	0x4
+ * AID0.XCD3	0x5
+ * MID1		0x8
+ * AID1		0x9
+ * AID1.XCD0	0xA
+ * AID1.XCD1	0xB
+ * AID1.XCD2	0xC
+ * AID1.XCD3	0xD
+ */
 static int gmc_v12_1_process_interrupt(struct amdgpu_device *adev,
 				       struct amdgpu_irq_src *source,
 				       struct amdgpu_iv_entry *entry)
@@ -128,7 +145,7 @@ static int gmc_v12_1_process_interrupt(struct amdgpu_device *adev,
 
 	if (entry->client_id == SOC_V1_0_IH_CLIENTID_VMC) {
 		hub_name = "mmhub0";
-		vmhub = AMDGPU_MMHUB0(node_id / 4);
+		vmhub = AMDGPU_MMHUB0(node_id / 8);
 	} else {
 		hub_name = "gfxhub0";
 		if (adev->gfx.funcs->ih_node_to_logical_xcc) {
@@ -237,6 +254,11 @@ static int gmc_v12_1_process_interrupt(struct amdgpu_device *adev,
 
 	amdgpu_vm_update_fault_cache(adev, entry->pasid, addr, status, vmhub);
 
+	if (!hub->vmhub_funcs || !hub->vmhub_funcs->print_l2_protection_fault_status) {
+		dev_warn_once(adev->dev, "vmhub %d print fault status func not defined\n", vmhub);
+		return 0;
+	}
+
 	hub->vmhub_funcs->print_l2_protection_fault_status(adev, status);
 
 	return 0;
-- 
2.53.0

