Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874102;
	b=J75TS7bF3wqp8G1rl2IUHhCkF2GqPFxCkXAcUJE4DUv48dhZo9E1R8iCZWV0NcXavzCL
	 47f1aDv3i4KBkl3NF+Dr//UlvOrwJuHZEWpzsh06iJdIwAiAILsZfGmh2J8tAOu1rPxIj
	 5iXd1yg/w25G+maP41HySUVqnyXX4l8ZtsPZghwjddO8zguR7+gSA+4DcPCEtFlNwhFT6
	 73+P4frVduLZMEMGQlovUkpdAy/DIOz5pXcmuSZDT0ET3lmL371YDVDL+znAcQAVOLXCg
	 +h+XFRrJ/KaQDb2+zE54sgPzLk6UMP/zBUVQH66+RzpJaqEhTa5/Z2dq/skfjizuBCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874102;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6bi3Euvn/S9nU3eo9X7tCJnvPaBDox0cDB0Ti3WImxs=;
	b=L9QAhb+HVTeI2Zg+jTY2eebQNvZ3egPHAB1vrLzg4/xTuf+S6YiCzV49Y3HRRee/Ar3a
	 DlaSIb2KUgwbcy/fzbWD1JdIeLCv2MJ8PmLDaOvXPFDAD/Gdc8Zqoy6nXtYplUoeALdo6
	 rBYiMVZp3KLj/n1Tw3FR/qfszVawrmH5Y6F17Wf6rZ4hlmSkEBb7bjebwz8ugAmlcTtlZ
	 d0L0v00xBIylBnt9JOR0peOC3It+S7VKn06xGfjcIsk1EbyEtxP3fquaExMUnSRL5n+gP
	 SB8k6LJNAp/VlQ+OhgmchwiGNxlJAYjXORiO9Wl4U48F8g9GVP6IWedspf4OSpP0mAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbGlqbXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8747A60E4F68;
	Mon, 21 Dec 2026 17:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbGlqbXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FFDE1F008B3;
	Mon, 21 Dec 2026 17:28:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874102;
	bh=6bi3Euvn/S9nU3eo9X7tCJnvPaBDox0cDB0Ti3WImxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZbGlqbXaF/f0Rd+Ldv0KI0pGQlzgLI/QNbAZoBUpFQ7LiaAyQnYVSAeuUPHsw5yz2
	 JMCN/tf2A1mcBu45l+x1qHusXMKFB/EI2aN5N9P7PgGT+W56nYzYQmswkYrEEorTE8
	 H2dyNNZJThA6TfR5ZskyotZtzX7aAf9zdDNA5XASGK2uyrhlNAbvWgDWhrY5cy6s9q
	 zL2CURhSRCcit0VxyqbLvsCdVuNr66KsLqO1HWlwICz70xJOzE/f2tZ2qRhY8MIjQz
	 6AcT2V9B17VwMkX9UPB+RH4IxgcA4VK0CUDbPeql96sX7bTBV1Z+bX+pH4a/FVQvDE
	 WHF+40vGdZneA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukul Joshi <mukul.joshi@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Update no-retry PTE flags for GFX12
Date: Mon, 21 Dec 2026 11:56:36 -0500
Message-ID: <20261221171316.1184659-481-sashal@kernel.org>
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

From: Mukul Joshi <mukul.joshi@amd.com>

[ Upstream commit 34e63f01ee8d94aebd9fdf82aacb1a9387d8c040 ]

The current combination of PTE flags to translate a retry
fault into a no-retry fault is not valid for GFX12. Use a
valid no-retry PTE flags combination that works for GFX 12.

Signed-off-by: Mukul Joshi <mukul.joshi@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree. That tree is
Linux 7.3.6, it already has GFX12, and it still programs the pre-GFX12
no-retry PTE encoding on the compute retry-fault path.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdgpu] [Update] [Replace the PTE flag
combination used to turn a retry fault into a no-retry fault on GFX12.]

**Step 1.2:** Record: Tags present:
- Signed-off-by: Mukul Joshi \<mukul.joshi@amd.com\> (author)
- Reviewed-by: Felix Kuehling \<felix.kuehling@amd.com\> (KFD
  maintainer)
- Signed-off-by: Alex Deucher \<alexander.deucher@amd.com\> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. Absence of
  Fixes:/Cc: stable is expected for this review and is not a negative
  signal.

**Step 1.3:** Record: The pre-GFX12 flag mix used to translate a retry
fault into a no-retry fault is not a valid encoding on GFX12. The patch
substitutes a combination that is valid there. No stack trace,
reproducer, or version range is in the message. The root cause is a PTE
bit-layout mismatch, not a logic error in the fault handler.

**Step 1.4:** Record: This is an explicit hardware-correctness fix, not
a disguised cleanup. "Update" here means the existing flags do not have
the hardware meaning the caller relies on.

## Phase 2: Diff analysis

**Step 2.1:** Record: Two files, +3/−1.
- `drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h`: add
  `AMDGPU_VM_NORETRY_FLAGS_GFX12` (`AMDGPU_PTE_SYSTEM |
  AMDGPU_PTE_SNOOPED`, bits 1 and 2).
- `drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c`: `gmc_v12_0_early_init()`
  stores that value in `adev->gmc.noretry_flags` instead of
  `AMDGPU_VM_NORETRY_FLAGS_TF`.
Scope: single-subsystem, surgical.

**Step 2.2:** Record:
- Header hunk: new macro only. No behavior until something reads it.
- `gmc_v12_0_early_init()`: GFX12 GMC init (IP 12.0.0, 12.0.1, and
  12.1.0 all attach `gmc_v12_0_ip_block`) stops advertising
  `AMDGPU_VM_NORETRY_FLAGS_TF` (`AMDGPU_PTE_VALID | AMDGPU_PTE_SYSTEM |
  AMDGPU_PTE_PRT` = bits 0, 1, and 51). GFX9–GFX11 initializers are
  untouched.

**Step 2.3:** Record: Logic / hardware PTE-encoding fix.

The compute fault path in `amdgpu_vm_handle_fault()` plants the sentinel
`AMDGPU_VM_NORETRY_FLAGS` (`EXECUTABLE | PDE_PTE | TF`) and a page
address of 0, with the comment that this is an intentionally invalid
combination used to force a no-retry fault.
`amdgpu_vm_pte_update_noretry_flags()` then replaces that sentinel with
`adev->gmc.noretry_flags`.

GFX12’s PTE layout, documented in `gmc_v12_0.c`, is not the pre-GFX12
layout:

- bit 0 = valid
- bit 1 = system
- bit 2 = snooped
- bits 51:48 = reserved
- bit 56 = T, which this driver calls `AMDGPU_PTE_PRT_GFX12`

So the old value sets the valid bit and a reserved bit, and does not set
the GFX12 PRT bit. The same file’s PRT programming already clears
`AMDGPU_PTE_VALID` and sets `AMDGPU_PTE_PRT_GFX12 | SNOOPED | SYSTEM |
IS_PTE`. The new no-retry value keeps the valid bit clear.

**Step 2.4:** Record: The change is obviously limited to GFX12’s stored
flag word. Other ASICs still use `AMDGPU_VM_NORETRY_FLAGS_TF`.
Regression risk is low: only the PTE written after an unrepaired compute
retry fault on GFX12 changes. No lock, API, or data-structure change.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` on `gmc_v12_0.c:671` attributes the
current assignment to `00e08fb2e7ce88` (Mukul Joshi, “drm/amdgpu: Add
UTCL2 Retry fault interrupt for GFX 12.1”, authored 2025-04-16,
committed 2025-12-10). `git merge-base --is-ancestor` confirms that
commit is in this tree. The flag macros themselves come from
`e77673d14f2cec` (Mukul Joshi, 2023-06-09, “drm/amdgpu: Update invalid
PTE flag setting”), also an ancestor. GFX12 PTE bit definitions start at
`2d1d8756565f0d` (Hawking Zhang, 2023-03-08). The bug has been in the
GFX12 GMC block since retry-fault support landed, not in code added
after 7.3 branched.

**Step 3.2:** Record: No Fixes: tag. The introducing behavior is the
2023 flag scheme plus the GFX12 assignment in `00e08fb2e7ce88`. That
2023 commit says the TF-enabled mix must both stop the retry and make
the wavefront enter the trap handler; the older mix did not. That is the
contract this GFX12 update is restoring.

**Step 3.3:** Record: Recent `gmc_v12_0.c` history is aperture, VRAM,
and A+A work. None of it replaces `noretry_flags`.
`AMDGPU_VM_NORETRY_FLAGS_GFX12` does not exist in this tree. The “05/13”
numbering on the mailing list is a batch of independent amdgpu patches
(patch 1/13 is a CU-mask check), not a dependent series.

**Step 3.4:** Record: Mukul Joshi is the author of the original no-retry
flag scheme (`e77673d14f2cec`, `876552e5d5017`) and of the GFX12.1
retry-fault interrupt (`00e08fb2e7ce88`). Felix Kuehling reviewed this
patch; Alex Deucher applied it. This is the person who owns the flag
encoding, reviewed by the KFD maintainer.

**Step 3.5:** Record: No prerequisite commit. `AMDGPU_PTE_SYSTEM`,
`AMDGPU_PTE_SNOOPED`, `adev->gmc.noretry_flags`, and
`gmc_v12_0_early_init()` are all present. `git apply --check` of the
lore patch against this tree exited 0.

## Phase 4: Mailing list

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` could not be used. Lore search found the submission:

https://lore.kernel.org/amd-
gfx/20260821160958.753063-5-alexander.deucher@amd.com/

Sent 2026-08-21 by Alex Deucher, From: Mukul Joshi, as `[PATCH 05/13]`.
The diff matches the commit under review. The thread has no replies, no
NAK, and no newer revision. It was then listed in the drm-next-7.4 pull
(2026-09-10).

**Step 4.2:** Record: Recipients on the patch were amd-gfx, Mukul Joshi,
Felix Kuehling, and Alex Deucher. Felix’s Reviewed-by is in the message.
No separate public review thread beyond that tag.

**Step 4.3:** Record: No bugzilla, syzbot, or user report is linked. The
failure mode is established from the in-tree fault path and the GFX12
PTE comment, not from an external report.

**Step 4.4:** Record: The 13-patch batch is a set of independent
GFX12/KFD fixes. This patch does not depend on the others.

**Step 4.5:** Record: A 2026-11-13 sashiko-bot mail on a different patch
(“set the A+A VF SYSTEM bit…”) mentions `AMDGPU_VM_NORETRY_FLAGS_GFX12`.
That is an automated review of another change, written after this define
existed upstream. It is not independent confirmation and is not used as
evidence here. No stable-list discussion of this fix was found.

## Phase 5: Code semantics

**Step 5.1:** Record: Functions touched: new macro;
`gmc_v12_0_early_init()`. The consumer is the existing static helper
`amdgpu_vm_pte_update_noretry_flags()`.

**Step 5.2:** Record: Call chain, all in this tree:
- `gmc_v12_0_process_interrupt()` and `gmc_v12_1`’s retry path call
  `amdgpu_gmc_handle_retry_fault()` / `amdgpu_vm_handle_fault()` only
  when the IV is a retry fault.
- For a compute VM, if `svm_range_restore_pages()` fails,
  `amdgpu_vm_handle_fault()` sets `flags = AMDGPU_VM_NORETRY_FLAGS` and
  `value = 0`.
- `amdgpu_vm_update_range()` → `amdgpu_vm_pte_update_flags()` →
  `amdgpu_vm_pte_update_noretry_flags()` swaps the sentinel for
  `adev->gmc.noretry_flags`.

On GFX12 the sentinel includes bit 56 (`AMDGPU_PTE_TF`), which is the
same bit as `AMDGPU_PTE_PRT_GFX12`. The “add EXECUTABLE |
init_pte_flags” workaround is therefore skipped, and the sentinel
reaches the replacement intact. Graphics (non-compute) faults use `VALID
| SNOOPED | SYSTEM` and do not match the sentinel.

**Step 5.3:** Record: `gmc_v12_0_early_init()` only stores the flag
word, then returns. The later PTE update writes that word into the leaf
PTE with address 0.

**Step 5.4:** Record: Reachable from the GPU VM-fault IRQ when XNACK
retry is on and a KFD/compute fault cannot be repaired. Retry is off by
default for `gc_ver >= 10.1.0`, including GFX12.0, and on by default for
GFX12.1 B0 (`rev_id & 0xf == 0x1`) in `amdgpu_gmc_noretry_set()`. ROCm
SVM turns retry on with `amdgpu.noretry=0`. An unprivileged process
cannot program these PTEs directly; a GPU client that takes a retry
fault can.

**Step 5.5:** Record: GFX7–GFX11 still assign
`AMDGPU_VM_NORETRY_FLAGS_TF`, which matches their PRT bit (bit 51). Only
GFX12 moved PRT to bit 56. No sibling driver still needs the same one-
line change.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). The buggy assignment is
`gmc_v12_0.c:671`. GFX12.0.0, 12.0.1, and 12.1.0 all register
`gmc_v12_0_ip_block` in `amdgpu_discovery.c`. The bug is present.

**Step 6.2:** Record: Clean apply. The lore patch context (the private-
aperture if/else, then `noretry_flags`) matches this file, and `git
apply --check` succeeded. The define inserts immediately after
`AMDGPU_PDE_PTE_FLAG`, which is at the same place in `amdgpu_vm.h`.

**Step 6.3:** Record: No other fix for this encoding is in the tree.
`git grep AMDGPU_VM_NORETRY_FLAGS` shows only the pre-GFX12 macros, and
every GMC version including v12 still stores
`AMDGPU_VM_NORETRY_FLAGS_TF`.

## Phase 7: Subsystem

**Step 7.1:** Record: DRM amdgpu GMC / VM subsystem. Criticality:
IMPORTANT (users of GFX12 GPUs; the bad PTE is written on the compute
retry-fault path, not on every system).

**Step 7.2:** Record: `gmc_v12_0.c` is actively changing in this tree
(aperture, VRAM, A+A, flush). The no-retry assignment itself has not
been corrected here.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config/workload-specific.
Affected users are GFX12 (12.0.0, 12.0.1, 12.1.0) systems that take GPU
retry faults in a compute VM. That is the default on GFX12.1 B0 and the
ROCm SVM configuration (`amdgpu.noretry=0`) on the rest of GFX12.
Desktop GL/Vulkan faults that are not compute contexts do not use this
flag word.

**Step 8.2:** Record: Trigger is an unrepaired retry fault:
`svm_range_restore_pages()` fails, which is the illegal-access and
failed-migration path. Not every boot. It is the path the driver uses so
a fault stops retrying and the wavefront enters the trap handler. A GPU
submitter hits it; it is not a generic unprivileged CPU syscall bug.

**Step 8.3:** Record: Failure mode is a wrong leaf PTE on that path. The
documented GFX12 format makes `VALID | SYSTEM | bit 51` a valid-bit-set
encoding with a reserved bit, not a no-retry encoding. The page address
written with it is 0. The driver comment on this path says the whole
point is to force a no-retry fault; the 2023 commit says the wrong mix
does not deliver the trap. The hub setup comment says no-retry XNACK
exists to suppress a VM fault storm. Severity: HIGH for the affected
GFX12 compute configuration (GPU fault storm or a PTE the hardware
treats as valid, instead of a reported no-retry fault). Not a host
kernel oops.

**Step 8.4:** Record: Benefit is high for GFX12 compute with retry
enabled: the fault PTE matches the GFX12 encoding and stops using a bit
that this file documents as reserved. Risk is very low: three lines, one
ASIC family, no new API, applies cleanly, other GMC versions unchanged.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record:

For:
- Real bug, present in 7.3.6, in code that has been there since GFX12
  retry-fault support.
- Wrong bits versus the PTE map in the same file: valid bit set, PRT
  still at bit 51, GFX12 PRT at bit 56 unused.
- Effect is on the path that is supposed to end a retry fault and enter
  the shader trap. Getting that wrong is a GPU fault storm or a silently
  valid translation.
- Three lines, GFX12-only, reviewed by Felix Kuehling, applied by Alex
  Deucher, taken into the drm-next-7.4 pull.
- Applies cleanly; no missing helper or structure.

Against:
- No public user report or Tested-by in the commit.
- Trigger is limited to compute retry faults that page restore cannot
  fix. GFX12.0 leaves retry off unless `amdgpu.noretry=0` or the ASIC is
  GFX12.1 B0.
- The commit message does not spell out hang versus bad translation;
  that consequence is inferred from the in-tree PTE format and the
  existing fault-handler contract.

Unresolved: No hardware trace in this review showing a specific
address-0 access or a captured fault storm. The decision uses the
documented bit layout and the in-tree fault contract, not a reproduced
oops.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. The bit change matches the GFX12
   PTE comment and the existing PRT helper, which already clears VALID.
   Tested-by is absent; maintainer review and the drm-next pull are the
   review record.
2. Fixes a real bug that affects users? PASS. GFX12 in this tree
   programs a no-retry encoding that its own PTE map says is not that
   encoding.
3. Important? PASS. Unrepaired retry faults fail to become no-retry
   faults. That is the fault-storm / failed-trap path, severity HIGH for
   GFX12 compute with retry on.
4. Small and contained? PASS. +3/−1, two files, one assignment.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. `git apply --check` succeeded.

**Step 9.3:** Record: Not a device-ID, quirk-table, DT, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4:** Backport it. v7.3.6 has the GFX12 GMC block and still
stores the pre-GFX12 no-retry flags. The replacement is the encoding
this hardware can treat as an invalid no-retry PTE, it does not touch
other ASICs, and it applies as mailed.

Verification:
- [Phase 1] Parsed subject and body from the given commit; tags are
  Mukul Joshi SOB, Felix Kuehling Reviewed-by, Alex Deucher SOB. No
  Fixes, Reported-by, Tested-by, Link, or Cc: stable.
- [Phase 2] Diff is one new macro (`SYSTEM | SNOOPED`) and one
  assignment in `gmc_v12_0_early_init()`. Old value is `VALID | SYSTEM |
  PRT` (bits 0, 1, 51).
- [Phase 2] `amdgpu_vm.h` in this tree: `AMDGPU_PTE_VALID` bit 0,
  `SYSTEM` bit 1, `SNOOPED` bit 2, `PRT` bit 51, `PRT_GFX12` bit 56.
  `gmc_v12_0.c` PTE comment: bit 0 valid, bits 51:48 reserved, bit 56 T.
  PRT helper clears VALID and sets `PRT_GFX12 | SNOOPED | SYSTEM |
  IS_PTE`.
- [Phase 2] `amdgpu_vm_handle_fault()` sets the sentinel and `value = 0`
  only for compute contexts. `amdgpu_vm_pte_update_noretry_flags()`
  replaces that sentinel with `gmc.noretry_flags`.
- [Phase 3] `git blame` line 671 → `00e08fb2e7ce88`; macros →
  `e77673d14f2cec`. Both are ancestors of HEAD (`git merge-base --is-
  ancestor`).
- [Phase 3] `e77673d` message: TF-enabled flags must turn the retry into
  a no-retry fault and enter the trap handler.
- [Phase 3] `git log --oneline -20 -- gmc_v12_0.c` shows no later
  noretry-flag fix. Author log on these files shows Mukul Joshi owns
  this flag logic.
- [Phase 3] `git apply --check` of the lore patch: exit 0.
- [Phase 4] Lore: https://lore.kernel.org/amd-
  gfx/20260821160958.753063-5-alexander.deucher@amd.com/ . No replies.
  Listed in the 2026-09-10 drm-next-7.4 pull. `b4 dig` not run: commit
  is not in this repo.
- [Phase 4] Sashiko mail of 2026-11-13 is an automated review of a
  different patch. Not used as evidence.
- [Phase 5] Callers: `gmc_v12_0_process_interrupt()` and the GFX12.1
  retry handler call `amdgpu_vm_handle_fault()` only for retry faults.
  `amdgpu_vm_pte_update_flags()` is the only caller of the noretry
  helper.
- [Phase 6] `git describe HEAD` = v7.3.6. Discovery registers
  `gmc_v12_0_ip_block` for IP 12.0.0, 12.0.1, and 12.1.0.
  `noretry_flags` is still `AMDGPU_VM_NORETRY_FLAGS_TF`.
- [Phase 8] `amdgpu_gmc_noretry_set()`: retry off by default for gc ≥
  10.1.0, on by default for GFX12.1 when `(rev_id & 0xf) == 0x1`.
- UNVERIFIED: No captured fault storm or address-0 GPU access was
  reproduced in this review. Severity is from the PTE format comment and
  the in-tree fault contract.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h | 2 ++
 drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index 7fbd4b2aee841..2b4e4f88277c6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -141,6 +141,8 @@ struct amdgpu_bo_vm;
 #define AMDGPU_PDE_PTE_FLAG(adev)	\
 	((amdgpu_ip_version((adev), GC_HWIP, 0) >= IP_VERSION(12, 0, 0)) ? AMDGPU_PDE_PTE_GFX12 : AMDGPU_PDE_PTE)
 
+/* Flag combination to set no-retry on GFX 12 */
+#define AMDGPU_VM_NORETRY_FLAGS_GFX12	(AMDGPU_PTE_SYSTEM | AMDGPU_PTE_SNOOPED)
 /* How to program VM fault handling */
 #define AMDGPU_VM_FAULT_STOP_NEVER	0
 #define AMDGPU_VM_FAULT_STOP_FIRST	1
diff --git a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
index ba5b1a17af612..1be0b9b4c6f2c 100644
--- a/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/gmc_v12_0.c
@@ -668,7 +668,7 @@ static int gmc_v12_0_early_init(struct amdgpu_ip_block *ip_block)
 		adev->gmc.private_aperture_end =
 			adev->gmc.private_aperture_start + (4ULL << 30) - 1;
 
-	adev->gmc.noretry_flags = AMDGPU_VM_NORETRY_FLAGS_TF;
+	adev->gmc.noretry_flags = AMDGPU_VM_NORETRY_FLAGS_GFX12;
 
 	return 0;
 }
-- 
2.53.0

