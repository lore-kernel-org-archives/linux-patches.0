Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874450;
	b=3p8amtASWlpsP+Qx8E5Zdy0l0Uammvriohc6yuSWgzMi+qphBKSzEDeUU9gOA5XllXFM
	 pKyRSSzeKWLnB+iV0OI7NFC2z3bafajqos7O7lEZeyq2xbXZU0K/ySCJ+t39EfB6bkD/1
	 62GlcB668uso7aLiDG9LttvwwqNj+BbB9mM3Pc++P+eOLn2HsM306wCG3GB0Uwa/3CDti
	 MiP6ltkO11A0MKGdl61roUS+AyYnswfxcg28ue9AKvaVCBJz8unMBgzH+Vkw8g0iiLzyY
	 djDXuFSXfW3tIczfCqnCC6w3cBNQRMrGgpTNA081F8Mheg7duEHW62fUiG//MTnE6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WNcnm3H0AJmj3dfpvd35tgUQiMNeBdCpOSBTErEYaS8=;
	b=bgeSIrH30UqQVb+6WpqBpK0r7HgMfYqxkOyDkqCFdDHeG901/JK1Xx1OyxVJUU/3gc4b
	 hTVLAD4SMtDrUu41jet/1Mx+5w4doeUdGYwpDla8sDYXym6qoaz53WRYYvjZl2Nf8E5j/
	 zAiKIpY/JBMosMGZgb0wnqT3pSp/oCZ45iqxv5b3xd1i6hmuBh9475bMd9LGGPLDdvF2O
	 GafYbBGeDMbzlt1mpAuXowY8KfvQmRzL7fMjpGUlao8fQx/iMpe32/gSvzL+6P3USZsM7
	 mwWVT2PaVEYnKCC+adh0HLzEn30zE/D4/Av+ibrIulvxH2p0C7raMzyNjuwYFt0o+yQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OV3DhYU4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99482606F16C;
	Mon, 21 Dec 2026 17:34:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OV3DhYU4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080591F000DD;
	Mon, 21 Dec 2026 17:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874450;
	bh=WNcnm3H0AJmj3dfpvd35tgUQiMNeBdCpOSBTErEYaS8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OV3DhYU4LnBCX/X6taOuPSp0AVdteRlhzQZ8UbJrS8EykHgsLFBKRNKcP09rPjlde
	 pl+deytDhJEonLWTHaSSZ51dP4EQlZzC13UdsAWaQqmeyGZ+GOLGgU4ogQ2AXgaDyK
	 LLAkxUQH4z2xQpQW1u3ZW1LNpMH/sZlQ3Krb7RQYQzOIm0nHtN4HM/DFAGCLFuCPg3
	 qpEZIw4CeYlkkib3o/HW4aKOqOLXmulT31H/oX3igxGOze5JwYoGqfHCG+gIKharSd
	 icFOz/7oC1ZnAxt+eP2tTvM2XCqW0YoIFVPBEompWhtmAJqeCqpd3RTj9Xpad2iMVw
	 mGYwn+HWSnYiw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hawking Zhang <Hawking.Zhang@amd.com>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Horatio Zhang <hongkun.zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Enable translate further for gc v12_1 v3
Date: Mon, 21 Dec 2026 11:59:45 -0500
Message-ID: <20261221171316.1184659-670-sashal@kernel.org>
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

From: Hawking Zhang <Hawking.Zhang@amd.com>

[ Upstream commit e37e02f74b46fa8f382ea6b4f8212724500d762e ]

Enable translate further for gc v12_1 to resolve
the tlb reach issue

v2: ensure PTE.P is set to 1 for leaf PTE

v3: Do not clear the P bit when it has been set
on a PDB0 entry by the common VM update code

Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>
Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Horatio Zhang <hongkun.zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6, and GC 12.1 still programs a 57-bit,
5-level GPU VM without translate-further. This commit turns that mode on
and keeps the PDE P bit the common VM code already sets, which is the
configuration this driver was written for.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu] [Enable] [turn on translate-further
for GC 12.1 to fix a TLB reach failure]. The subject verb is “Enable”;
the body states the purpose is to resolve a TLB reach issue. “v3” is a
patch revision, not “patch 3/N”.

**Step 1.2.** Record:
- No Fixes: tag (expected for this review)
- No Reported-by:, Tested-by:, Link:, or Cc: stable
- Reviewed-by: Mukul Joshi <mukul.joshi@amd.com>
- Reviewed-by: Horatio Zhang <hongkun.zhang@amd.com>
- Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com> (amdgpu
  maintainer)
- No Sasha Levin tag on the commit itself

**Step 1.3.** Record: GC 12.1’s TLB cannot cover the VM the driver
builds. v2 keeps PTE.P set on leaf PTEs (`AMDGPU_PTE_IS_PTE`). v3 stops
clearing the P bit on a PDB0 entry after the common VM update path has
set it. No stack trace, version range, or external bug URL. The failure
mode named by the author is a TLB reach failure, which on this hardware
shows up as GPU page-table walks and VM faults once the walker depth and
PDE flags disagree.

**Step 1.4.** Record: This is a hardware-programming bug fix written as
an enablement. The hub code already branches on
`adev->gmc.translate_further` for L2 bank and fragment size; the flag is
never set for GC 12.1, so that branch is dead and the TLB stays in the
small-fragment configuration.

## Phase 2: Diff analysis

**Step 2.1.** Record: Four files, about +16/−9 in the submitted patch.
- `gfxhub_v12_1.c`: `gfxhub_v12_1_xcc_setup_vmid_config()`
- `gmc_v12_0.c`: `gmc_v12_0_early_init()`, `gmc_v12_0_sw_init()`
- `gmc_v12_1.c`: `gmc_v12_1_get_vm_pde()`
- `mmhub_v4_2_0.c`: `mmhub_v4_2_0_mid_setup_vmid_config()`

Scope: single-subsystem, GC 12.1 VM init. Not a refactor.

**Step 2.2.** Record:
- GFXHUB and MMHUB VMID setup: if `translate_further` is set, program
  `PAGE_TABLE_DEPTH` as `num_level - 1` and leave block size alone;
  otherwise keep today’s `block_size - 9` and the full depth. Non-TF
  ASICs keep the old register values.
- `gmc_v12_0_sw_init()` for `IP_VERSION(12, 1, 0)`: set
  `adev->gmc.translate_further` when `num_level > 1`, and set
  `init_pte_flags = AMDGPU_PTE_IS_PTE` there. The same flag assignment
  is removed from `early_init`.
- `gmc_v12_1_get_vm_pde()`: delete the PDB0 path that clears
  `AMDGPU_PDE_PTE_GFX12`. PDB1 still gets block-fragment size 0x9 when
  the P bit is not already set.

**Step 2.3.** Record: Logic and hardware-configuration fix. GC 12.1 asks
for a 57-bit VM (`amdgpu_vm_adjust_size(..., 9, 4, 57)`, comment
“5-level page support”) but never sets translate-further. With the flag
clear, L2 uses `BANK_SELECT` 9 and big-K fragment 6. With the flag set,
the same function already programs bank 12 and fragment 9. Walker depth,
block size, L2 fragment, and the PDE P bit have to match. v3 is required
so a PDB0 entry that the common updater marked as a PTE stays a PTE. On
GFX12, bit 63 is `AMDGPU_PDE_PTE_GFX12` / `AMDGPU_PTE_IS_PTE`. Older GMC
versions clear that bit on PDB0 under translate-further; this patch
deliberately does not.

`GCVM_CONTEXT1_CNTL.PAGE_TABLE_DEPTH` on GC 12.1 is a 3-bit field (`mask
0xE`), so a depth of 4 fits. The walk is not truncated today. The defect
is TLB reach and PDE-bit agreement, not an overflow of the depth
register. `num_level > 1` also avoids decrementing a 0- or 1-level VM.

**Step 2.4.** Record: The final v3 diff is small and matches
`gfxhub_v1_0_setup_vmid_config()`, which has used this depth/block-size
split for years. Regression risk is limited to GC 12.1 VMs: other IPs
leave `translate_further` false and take the unchanged else branch. The
risky part is the GFX12-specific choice to keep the P bit; that is
exactly what v3 changed after v2, and it matches
`amdgpu_vm_pte_update_flags()` / `amdgpu_vm_pt_clear()`, which set
`AMDGPU_PDE_PTE_FLAG()` before calling `get_vm_pde()`.

## Phase 3: Git history

**Step 3.1.** Record: The unfixed lines are in this tree.
- `block_size -= 9` in `gfxhub_v12_1.c` comes from `e87bfaf55e7311`
  (Hawking Zhang, 2025-02-24), the original GFXHUB 12.1 bring-up.
- The PDB0 P-bit clear comes from `5056b75fedc01d` (Hawking Zhang,
  2025-02-24), “Add gmc v12_1 gmc callbacks”.
- `init_pte_flags = AMDGPU_PTE_IS_PTE` comes from `db29ddf6505f3e`
  (Mukul Joshi, 2025-04-24), “Add per-ASIC PTE init flag”, which is the
  v2 requirement and is already in 7.3.6.
- The 57-bit / 5-level VM comes from `6f744d7976e491` (Philip Yang,
  2025-04-25), “Enable 5-level page table for GFX 12.1.0”. That commit
  does not set `translate_further`.

**Step 3.2.** Record: No Fixes: tag. The gap is the 5-level VM
enablement without the matching TLB mode. That commit is an ancestor of
HEAD.

**Step 3.3.** Record: Recent history on these files is GC 12.1 VM flush,
TLB invalidation, and DMA-mask work. Nothing in this tree sets
`translate_further` for v12. The same pattern already exists for older
GC: `d728eda3c59da` (“Enable translate further for GC v9.4.3”, “To
extend UTCL2 reach”). This change is standalone relative to the code in
7.3.6.

**Step 3.4.** Record: Hawking Zhang wrote the GC 12.1 GMC and GFXHUB
code this patch corrects. Mukul Joshi, who reviewed it, wrote the GFX12
PTE-init and translate-further no-retry flag work (`37a0bad677a76`).
Alex Deucher applied it.

**Step 3.5.** Record: The patch uses `translate_further`, `num_level`,
`init_pte_flags`, `AMDGPU_PTE_IS_PTE`, and `AMDGPU_PDE_PTE_GFX12`, all
present here. It does not depend on later upstream cleanups (dropping
`BUG_ON` in PDE checks, `mmhub.inst_mask`, or global MMHUB register
accessors). Those only change hunk context. `init_pte_flags` is read
from SVM unmap and VM updates after init, not between `early_init` and
this `sw_init` assignment, so moving it is safe.
`gmc_v12_0_early_init()` already sets `noretry_flags` to
`AMDGPU_VM_NORETRY_FLAGS_TF`, which the VM code uses for both TF and
non-TF invalid PTEs.

## Phase 4: Mailing list

**Step 4.1.** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` cannot be used. Lore search found the submission as `[PATCH
13/13]` from Alex Deucher, 2026-08-21, containing Hawking Zhang’s v3
text and the same diff. It was merged via the amd-drm-next-7.4 pull
(2026-09-10). No NAK and no stable nomination showed up on that message.
v1 and v2 were not found as separate public posts; the changelog is the
only record of those revisions.

**Step 4.2.** Record: Reviewed-by Mukul Joshi and Horatio Zhang are in
the message. Alex Deucher sent and signed off. No extra public reviewer
thread was retrieved.

**Step 4.3.** Record: No bugzilla, syzbot, or user report is linked. The
only problem statement is the author’s “tlb reach issue”.

**Step 4.4.** Record: It was mailed as 13/13. The cover letter was not
retrieved. The diff does not call into anything those other patches add.
A later patch, “keep the address of cleared PDEs with translate further”
(Bob Zhou, 2026-11-26), fixes GMC9 cleared-PDE addresses
(`gmc_v9_0_get_vm_pde()` setting bit 12). It is not a follow-up to this
GC 12.1 change, and Christian König reviewed that other patch. It does
not have to land with this one.

**Step 4.5.** Record: No stable-list discussion of this commit was
found.

## Phase 5: Code paths

**Step 5.1.** Record: `gfxhub_v12_1_xcc_setup_vmid_config`,
`mmhub_v4_2_0_mid_setup_vmid_config`, `gmc_v12_0_early_init`,
`gmc_v12_0_sw_init`, `gmc_v12_1_get_vm_pde`.

**Step 5.2.** Record:
- GFXHUB setup is called from GFXHUB 12.1 GART enable, which
  `gmc_v12_0_set_gfxhub_funcs()` selects only for `IP_VERSION(12, 1,
  0)`.
- MMHUB setup is called from `mmhub_v4_2_0_mid_gart_enable()`. The new
  `if` preserves old depth and block size when `translate_further` is
  false, so other MMHUB 4.2 users do not change.
- `gmc_v12_1_get_vm_pde` is the `gmc_v12_1` callback, installed only for
  GC 12.1. Callers are `amdgpu_gmc_get_pde_for_bo()` (parent PDEs),
  `amdgpu_vm_pt_clear()`, and `amdgpu_vm_pte_update_flags()` (mappings
  above the leaf).

**Step 5.3.** Record: The hub functions program `GCVM_CONTEXT1_CNTL` /
`MMVM_CONTEXT1_CNTL` (depth, block size, fault defaults). `get_vm_pde`
adjusts the PDE address and flags. L2 fragment selection in
`gfxhub_v12_1` and `mmhub_v4_2_0` already switches on the same flag and
starts taking the large-fragment path once it is set.

**Step 5.4.** Record: Reachable from every GC 12.1 device init and from
every GPU VM map, unmap, and page-directory update, including KFD/SVM.
An unprivileged process with access to the DRM node can exercise the
page-table path. This is not a host syscall crash; it is the GPU’s
translation of that process’s VM.

**Step 5.5.** Record: The depth/block-size split is the same one in
`gfxhub_v1_0_setup_vmid_config()`. `gmc_v9_0_sw_init()` sets
`translate_further = num_level > 1` for several GC 9 IPs, including the
9.4.3 UTCL2-reach fix. GC 12.0 in this tree stays on a 48-bit, 4-level
VM and does not set the flag. Only the 57-bit GC 12.1 case is missing
it. `gmc_v12_0_get_vm_pde()` still has the old PDB0 clear, and this
patch does not change that function; GC 12.0 never sets the flag, so
that path stays dead.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The buggy code is present: unconditional
`block_size -= 9`, no `translate_further` assignment in the GC 12.1
`sw_init` case, and the PDB0 P-bit clear in `gmc_v12_1_get_vm_pde()`.
The 57-bit VM has been in the tree since the 2025 5-level enablement.

**Step 6.2.** Record: Backport needs minor context edits, not new
helpers. Upstream `gmc_v12_1_get_vm_pde()` replaced `BUG_ON` with a
`pte_addr_mask` check (“Drop BUG_ON in PDE address verification”,
2026-08-25, not in this tree). Upstream MMHUB/GMC context uses
`for_each_inst(adev->mmhub.inst_mask)` and `RREG32_MMHUB_OFFSET`; this
tree still uses `hweight32(adev->aid_mask)` and `RREG32_SOC15_OFFSET`.
The PDB0 deletion and the GFXHUB depth change match local lines. The
`sw_init` and MMHUB hunks need the same logic applied onto the local
accessors.

**Step 6.3.** Record: No other fix for this TLB configuration is in the
tree. `init_pte_flags` is already set, which is why v2 is a move rather
than a new flag.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM amdgpu GMC / VM hub. Criticality IMPORTANT:
every client of this GPU, not the whole kernel.

**Step 7.2.** Record: GC 12.1 GMC is actively changing (TLB flush, fault
handling, MTYPE). The missing flag is an omission next to the 5-level VM
support, not a bug in brand-new code that this tree does not have.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. GC 12.1 only. GC 12.0 and every
other ASIC keep `translate_further` false.

**Step 8.2.** Record: Every GC 12.1 boot programs the VMID walk with the
short TLB fragment. Any mapping in a multi-level VM (the default 57-bit
setup) hits `get_vm_pde()`. A process that can submit GPU work can
trigger it. It is not a one-time init leak.

**Step 8.3.** Record: Failure mode is a misprogrammed GPU page walker
and an undersized UTCL2 reach on the 57-bit VM the driver already
enables. The author describes that as the TLB reach issue. Once
translate-further is on, clearing PDE.P on PDB0 makes those entries not
leaf PTEs and the walk faults. Severity HIGH for users of this GPU. It
is not a host oops, and no public crash report was found.

**Step 8.4.** Record: Benefit is high for GC 12.1: the VM mode and the
TLB mode finally match, using code paths already compiled in. Risk is
low for every other GPU and low-to-medium for GC 12.1, because walker
depth and PDE flags change together and the v3 P-bit behavior differs
from Vega. The patch is the version that contains that correction. Net
benefit is in favor of taking it.

## Phase 9: Synthesis

**Step 9.1.** For: real TLB configuration bug on hardware this tree
supports; 57-bit VM already enabled here; L2 fragment, walker depth, and
PDE P bit must agree; v3 stops a PDB0 P-bit clear that would invalidate
entries the common VM code marks as PTEs; same pattern as long-standing
GFXHUB translate-further; about 25 lines; no new userspace API; reviewed
by the people who own this VM code; prerequisites are in 7.3.6.

Against: no public oops or syzbot report; the commit message is short;
the patch does not apply with `git am` without context edits; it was
mailed as 13/13 and the cover letter was not retrieved; enabling
translate-further changes GPU translation behavior, so a wrong P-bit
choice would fault the GPU.

Unresolved: full v1/v2 mail text and the 13-patch cover letter. Neither
is required to see that the v3 diff stands on symbols this tree already
has.

**Step 9.2.**
1. Obviously correct and tested? PASS. v3 matches the in-tree VM updater
   and the existing L2 branch; two AMD reviewers and the maintainer
   signed it. Testing is the v2/v3 iteration, not a separate Tested-by.
2. Fixes a real bug that affects users? PASS. GC 12.1 in this tree
   builds a 5-level VM and leaves the TLB in the non-TF programming.
3. Important? PASS. HIGH: GPU VM walks and TLB reach on that ASIC,
   including invalid PDB0 PTEs if the P bit is cleared under translate-
   further. Not a host panic.
4. Small and contained? PASS. Four files, about +16/−9, one IP.
5. No new features or APIs? PASS. Turns on an internal flag the hub code
   already implements.
6. Applies to this tree? PASS with a small backport. The logic fits; two
   hunks need context adjustment because later upstream cleanups are not
   in 7.3.6. No missing prerequisite commit.

**Step 9.3.** Record: Not a device ID, quirk table, DT, build, or docs
exception. It is a hardware-configuration bug fix for an existing
driver.

**Step 9.4.** Backport it to 7.3.6. GC 12.1 support and the 57-bit VM
are already in this tree, and the TLB side of that support was never
switched on. The v3 P-bit change is what makes that mode valid on GFX12.

Verification:
- [Phase 1] Commit body records the TLB reach issue, v2 leaf PTE.P, and
  v3 “do not clear the P bit” on PDB0. Tags are two Reviewed-by lines
  and author/maintainer Signed-off-by. No Fixes, Reported-by, Link, or
  Cc: stable.
- [Phase 2] Diff sets `translate_further` only for GC 12.1 when
  `num_level > 1`, moves `init_pte_flags = AMDGPU_PTE_IS_PTE`, reduces
  walker depth only in that mode, and deletes the PDB0
  `AMDGPU_PDE_PTE_GFX12` clear.
- [Phase 2] `GCVM_CONTEXT1_CNTL__PAGE_TABLE_DEPTH_MASK` in
  `gc_12_1_0_sh_mask.h` is `0xE` (3 bits). MMHUB 4.2 uses the same mask.
  Depth 4 fits; this is not a field truncation.
- [Phase 2] `gfxhub_v12_1` and `mmhub_v4_2_0` already select L2 bank 12
  / fragment 9 when `translate_further` is set, and bank 9 / fragment 6
  otherwise. The flag is never assigned in v12 `sw_init` today.
- [Phase 3] `git blame` puts the unfixed hub and PDE lines on
  `e87bfaf55e7311` and `5056b75fedc01d` (2025-02-24). 5-level VM is
  `6f744d7976e491`. `init_pte_flags` is `db29ddf6505f3e`. All are in
  HEAD.
- [Phase 3] `d728eda3c59da` is the same class of fix for GC 9.4.3 (“To
  extend UTCL2 reach”) and is in this tree. `37a0bad677a76` documents
  that invalid PTE flags must change when translate-further is on.
- [Phase 4] Lore search found `[PATCH 13/13]` (Alex Deucher, 2026-08-21)
  with the same body and diff, later listed in the 2026-09-10 drm-
  next-7.4 pull. No review NAK in that hit.
- [Phase 4] The 2026-11-26 “keep the address of cleared PDEs” patch
  cites `37a0bad677a7` and GMC9 bit 12. It is not a dependency of this
  commit.
- [Phase 4] UNVERIFIED: `b4 dig` was not run because the commit is not
  in this tree and no SHA was available. The 13-patch cover letter and
  v1/v2 mails were not retrieved.
- [Phase 5] `gmc_v12_1_get_vm_pde` is reached from
  `amdgpu_gmc_get_pde_for_bo`, `amdgpu_vm_pt_clear`, and
  `amdgpu_vm_pte_update_flags`. Those set `AMDGPU_PDE_PTE_FLAG()` for
  non-leaf levels before `get_vm_pde()`. GFX12’s flag is bit 63.
- [Phase 5] `init_pte_flags` is consumed at runtime in
  `svm_range_unmap_from_gpu()` and VM PTE updates, after `sw_init`.
  `gart_init` writes `AMDGPU_PTE_IS_PTE` directly.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Local `gfxhub_v12_1.c:419`
  is still `block_size -= 9`. Local `gmc_v12_0.c` GC 12.1 `sw_init` does
  not set `translate_further`. Local `gmc_v12_1_get_vm_pde()` still
  clears the PDB0 P bit and still uses `BUG_ON` rather than
  `pte_addr_mask`.
- [Phase 6] Local MMHUB still uses `RREG32_SOC15_OFFSET` and
  `adev->vm_manager.block_size - 9`. Local vmhub mask setup uses
  `hweight32(adev->aid_mask)`, not `mmhub.inst_mask`. Those are context
  conflicts, not missing symbols.
- [Phase 8] Affected population is GC 12.1 only. `translate_further`
  stays false for every other `gmc_v12_0_sw_init` case, so the new else
  branches are behavior-preserving.

**YES**

 drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c |  5 ++++-
 drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c    |  3 ++-
 drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c    |  4 ----
 drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c | 13 ++++++++++---
 4 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c
index 4c2fd1e6616e4..acb1daf922457 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfxhub_v12_1.c
@@ -416,7 +416,10 @@ static void gfxhub_v12_1_xcc_setup_vmid_config(struct amdgpu_device *adev,
 
 	num_level = adev->vm_manager.num_level;
 	block_size = adev->vm_manager.block_size;
-	block_size -= 9;
+	if (adev->gmc.translate_further)
+		num_level -= 1;
+	else
+		block_size -= 9;
 
 	for_each_inst(j, xcc_mask) {
 		hub = &adev->vmhub[AMDGPU_GFXHUB(j)];
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
index 1be0b9b4c6f2c..0c6aee2cd5bb8 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
@@ -645,7 +645,6 @@ static int gmc_v12_0_early_init(struct amdgpu_ip_block *ip_block)
 	case IP_VERSION(12, 1, 0):
 		gmc_v12_1_set_gmc_funcs(adev);
 		gmc_v12_1_set_irq_funcs(adev);
-		adev->gmc.init_pte_flags = AMDGPU_PTE_IS_PTE;
 		break;
 	default:
 		gmc_v12_0_set_gmc_funcs(adev);
@@ -855,6 +854,8 @@ static int gmc_v12_0_sw_init(struct amdgpu_ip_block *ip_block)
 		amdgpu_vm_adjust_size(adev, 128 * 1024 * 1024, 9, 4, 57);
 		pte_addr_mask = 0x000FFFFFFFFFF000ULL; /* 52 bit PA */
 		dma_addr_bits = 52;
+		adev->gmc.translate_further = adev->vm_manager.num_level > 1;
+		adev->gmc.init_pte_flags = AMDGPU_PTE_IS_PTE;
 		break;
 	default:
 		dev_warn(adev->dev, "Unrecognized GC IP version: 0x%08x\n",
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
index 4ce6a3b80aec6..efa3e17141930 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_1.c
@@ -591,10 +591,6 @@ static void gmc_v12_1_get_vm_pde(struct amdgpu_device *adev, int level,
 		/* Set the block fragment size */
 		if (!(*flags & AMDGPU_PDE_PTE_GFX12))
 			*flags |= AMDGPU_PDE_BFS_GFX12(0x9);
-
-	} else if (level == AMDGPU_VM_PDB0) {
-		if (*flags & AMDGPU_PDE_PTE_GFX12)
-			*flags &= ~AMDGPU_PDE_PTE_GFX12;
 	}
 }
 
diff --git a/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c b/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
index cb9d78a316d97..b61a078ca6550 100644
--- a/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
@@ -483,9 +483,17 @@ static void mmhub_v4_2_0_mid_setup_vmid_config(struct amdgpu_device *adev,
 					       uint32_t inst_mask)
 {
 	struct amdgpu_vmhub *hub;
+	u32 num_level, block_size;
 	uint32_t tmp;
 	int i, j;
 
+	num_level = adev->vm_manager.num_level;
+	block_size = adev->vm_manager.block_size;
+	if (adev->gmc.translate_further)
+		num_level -= 1;
+	else
+		block_size -= 9;
+
 	for_each_inst(j, inst_mask) {
 		hub = &adev->vmhub[AMDGPU_MMHUB0(j)];
 		for (i = 0; i <= 14; i++) {
@@ -494,7 +502,7 @@ static void mmhub_v4_2_0_mid_setup_vmid_config(struct amdgpu_device *adev,
 						  i * hub->ctx_distance);
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL, ENABLE_CONTEXT, 1);
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL, PAGE_TABLE_DEPTH,
-					    adev->vm_manager.num_level);
+					    num_level);
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL,
 					    RANGE_PROTECTION_FAULT_ENABLE_DEFAULT, 1);
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL,
@@ -511,8 +519,7 @@ static void mmhub_v4_2_0_mid_setup_vmid_config(struct amdgpu_device *adev,
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL,
 					    EXECUTE_PROTECTION_FAULT_ENABLE_DEFAULT, 1);
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL,
-					    PAGE_TABLE_BLOCK_SIZE,
-					    adev->vm_manager.block_size - 9);
+					    PAGE_TABLE_BLOCK_SIZE, block_size);
 			/* Send no-retry XNACK on fault to suppress VM fault storm. */
 			tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT1_CNTL,
 					    RETRY_PERMISSION_OR_INVALID_PAGE_FAULT,
-- 
2.53.0

