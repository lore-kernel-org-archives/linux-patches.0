Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873920;
	b=Z55KQ6w+S463pNb229OApwH9KfboCgJL85EmocXIqDXZidbBELZOTFkrtXt3Crw5qLE7
	 L0KXs/VVvAfH5evlHWphBXOi+OexEeORZYew6/QwUh+A7ywIvwJfAZBrvm0/7ibVGDcJp
	 G/bpdQn68A0KAoYLsw6QHCHn33//Zd9Xjy6d4W4kaXYtXq7ieRSgarQ6olTJDmOrUBXGY
	 N7vIPiNbnofaT/Q+U7uEJxluDlf+bOc3wSMuT5EH2myj2UzlntsNGWCutOHJAlXNdghn5
	 trgBNk7+YxuCPfoyHwI+DM8kFYoMrK86T6d1rUm6W8DErbJMJO8TMFZcbpHSYZZMYxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vcgboroXOuLD3XoxYnJPzJhUD0ooid9Ihn6vylVQZbU=;
	b=FhgVd/a16EYULnzAg7fPKsjHillwrSdbInnLbo7CQhaS3NR2g6yysF2stt9vjZezwgSA
	 KXD876vI+p9rg+Xd05QbaZPY3yLu2EavWDE0BVgillM9/wbhQso3oZtALu96S34wW8zGC
	 xtdGzh214QE3tNaJcYlW8yP275dZ/XFVlaZbk/WnUx6t61Qde3vIMl9SiSEXCTHFY7EjN
	 u7mnL1Jpy3dgpcp/7M0/RhHok6IcITYy0qGS+jFP5rnZ9qxkTNsLoDOsS2eCbYH5JwF2B
	 PO/UryhjP+cElfbEaIVRvm1TMZ3tAnUCst5gGKHFYUjj6kIpQZf+JI9diSofKgVryXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xx/YxG8A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8D260A2639;
	Mon, 21 Dec 2026 17:25:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xx/YxG8A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6B931F000D9;
	Mon, 21 Dec 2026 17:25:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873920;
	bh=vcgboroXOuLD3XoxYnJPzJhUD0ooid9Ihn6vylVQZbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xx/YxG8AgakmsmxRkWeI36oFd323TkYS4EQ8kD6pdhvy67v+5CaMhubHagVxbwtCQ
	 7ZnRum/00u7IvFkyDe+rIONzswe/XQ2IJcRAGmKnuf2KmWMKXhKvtqiI8QfK1DuRXm
	 63+7VfkZUa8dEtf3x610U4czkQBJoHL1dRKxJvfCt8lTksxchiKyDL1LwQD9xHlfaP
	 +uohvsd9vCNFPt0dnbsO1zngTxAVS2qJaVIsznDP28Jwm9ftYRE8TevNwt9g9Tpbcs
	 qNi1oe46HLx2mvQIY3SotvBZPr87Wz8FLEn5H2juL7J6ckNnAGye1biwq1crQJI/h1
	 VxqEwH9RpakGg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lijo Lazar <lijo.lazar@amd.com>,
	Hawking Zhang <Hawking.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Use partition switch shadow register
Date: Mon, 21 Dec 2026 11:55:04 -0500
Message-ID: <20261221171316.1184659-389-sashal@kernel.org>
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

From: Lijo Lazar <lijo.lazar@amd.com>

[ Upstream commit 6028808e373c2da6025c2a09403cb7f71bbf317c ]

Control register is access restricted. Use the read-only copy to read
the partition settings.

Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
Reviewed-by: Hawking Zhang <Hawking.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 tree still reads GC 12.1 partition state from an access-
restricted control register. The fix switches that read to the host-
visible shadow and should be backported here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [drm/amdgpu] [Use] [read the partition-switch
shadow register instead of the control register]. The verb is not “fix”,
but the body describes a hardware access restriction.

**Step 1.2.** Tags present:
- Signed-off-by: Lijo Lazar \<lijo.lazar@amd.com\> (author)
- Reviewed-by: Hawking Zhang \<Hawking.Zhang@amd.com\>
- Signed-off-by: Alex Deucher \<alexander.deucher@amd.com\> (amdgpu
  maintainer)

No Fixes:, Reported-by:, Tested-by:, Link:, or Cc: stable. That absence
is expected for this review and is not treated as a negative signal. No
syzbot report.

**Step 1.3.** Record: The GFX IMU partition-switch control register
cannot be read by the host. The driver must read the read-only shadow to
obtain partition settings (`TOTAL_XCCS_IN_XCP`). No stack trace, no
version range, no reproducer. Root cause, as stated by the author: the
control register is access-restricted.

**Step 1.4.** Record: This is a bug fix written as a register
substitution, not a hidden cleanup. The driver is reading a register it
is not allowed to read, so the value used for XCC-per-XCP is not the
real partition setting.

## Phase 2: Diff analysis

**Step 2.1.** Record:
- `drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c`: drop four local macros;
  change one MMIO read and the `REG_GET_FIELD` name in
  `gfx_v12_1_get_xccs_per_xcp`
- `drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h`: add
  `regGFX_IMU_PARTITION_SWITCH_SHADOW` (`0x40f8`) and its `BASE_IDX` (1)
- `drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h`: add
  `TOTAL_XCCS_IN_XCP` shift `0x2` and mask `0x0000003C`

Scope: single-subsystem, surgical. Net change is a handful of lines. The
field shift and mask are identical to the macros being removed.

**Step 2.2.** Record:
- Before: `RREG32_SOC15(GC, GET_INST(GC, 0),
  regGFX_IMU_PARTITION_SWITCH)` at locally defined offset `0x5f8c`, then
  `REG_GET_FIELD(..., GFX_IMU_PARTITION_SWITCH, TOTAL_XCCS_IN_XCP)`.
- After: the same read and field extract against
  `regGFX_IMU_PARTITION_SWITCH_SHADOW` at `0x40f8`.
- Path: device init / partition query, not an error path.

`0x5f8c` sits in the PSP-decode block in `gc_12_1_0_offset.h`
(`CHIP_XCD_..._gfx_imu_pspdec`, between `regGFX_IMU_RLC_BOOTLOADER_SIZE`
at `0x5f83` and `regGFX_IMU_I_RAM_ADDR` at `0x5f90`). `0x40f8` sits in
the host GFX IMU block, between `regGFX_IMU_FUSE_CTRL` (`0x40e0`) and
`regGFX_IMU_D_RAM_ADDR` (`0x40fc`), the same block the driver already
writes while loading IMU firmware.

**Step 2.3.** Record: Logic/correctness fix (wrong MMIO target).
`RREG32_SOC15` expands to `reg_offset[GC_HWIP][inst][reg_BASE_IDX] +
reg`. The patch supplies both the offset and `BASE_IDX`, so the accessor
stays valid. `REG_GET_FIELD` only needs the matching `SHIFT`/`MASK`
names, which are copied unchanged.

**Step 2.4.** Record: Obviously correct and minimal. No locking, no API,
no behavior change beyond which address is read. Regression risk is low:
a wrong shadow offset would leave partition detection broken in the same
way the restricted read already does. The bitfield is unchanged. Header
edits are hand-added macros, not a regenerated register dump. The mask
comment is placed under the pspdec section while the offset is in the
other block; that is comment placement only.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on `gfx_v12_1.c` lines 839–851
attributes the local macros and the read to `a0702a514f68f`
(“drm/amdgpu: Switch to gfx_v12_1_get_xccs_per_xcp”, Hawking Zhang,
author date 2025-08-19, commit date 2026-04-24). The function wrapper is
`7ce7234189a84` (same author, 2025-12-08). `git merge-base --is-ancestor
a0702a514f68f HEAD` succeeds, so the buggy read is in this tree.
`gfx_v12_1.c` itself starts at `ad5f1ee0a9b03` (“Add initial support for
gfx v12_1”).

**Step 3.2.** Record: No Fixes: tag. Not applicable. The introducing
commit is the one above, and it is in this checkout.

**Step 3.3.** Record: Recent history on `gfx_v12_1.c` is GC 12.1
enablement and follow-up fixes (clockgating, IP dump, poison handling).
`9987a6f34e4ed` (“Init partition_mode and xcc_mask for
GFX_IMU_PARTITION_SWITCH”) is already here and programs partition mode
through PSP (`psp_spatial_partition`), not through this MMIO read. `git
log --grep="partition switch shadow"` on the touched files is empty: the
fix is not in this tree. “Correct GFX_IMU_PARTITION_SWITCH value for gc
12_1” (listed next to this change in the 7.4 pull) is also absent. This
commit does not need that one; it only replaces the read site that
already exists.

**Step 3.4.** Record: Lijo Lazar is an active amdgpu author on this tree
(`bb6638ff33836`, `733c0e0b755f4`, both GC 12.1). Hawking Zhang, who
reviewed this change, wrote the function being fixed. Alex Deucher
committed it. Not a drive-by patch.

**Step 3.5.** Record: No prerequisite commit.
`gfx_v12_1_get_xccs_per_xcp`, `RREG32_SOC15`, and `REG_GET_FIELD`
already exist. The shadow macros are introduced by the patch itself. It
applies on its own.

## Phase 4: Mailing list and external research

**Step 4.1.** Record: The commit object is not in this repository, so
`b4 dig -c <sha>` cannot be run. lore.kernel.org returned an Anubis
challenge (403 / bot check), so the original thread was not fetched. The
change is listed under Lijo Lazar in the amd-gfx pull “[pull] amdgpu,
amdkfd, drm, UAPI drm-next-7.4” (Alex Deucher, 2026-09-10,
https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html), tag `amd-drm-next-7.4-2026-09-10`. No
v1/v2 revision list, no NAK, and no reviewer stable nomination were
available beyond the committed Reviewed-by.

**Step 4.2.** Record: From the commit tags, Hawking Zhang reviewed and
Alex Deucher signed off. `b4 dig -w` was not possible without a SHA.
UNVERIFIED: the original To/Cc list.

**Step 4.3.** Record: No Reported-by, bugzilla, or syzbot link. No
separate bug report found.

**Step 4.4.** Record: The 7.4 pull groups this with other Lijo GC 12.1 /
PSP / ualink work. Neighbor “Add workaround to enable GCv12.1 MGCG” is
already `733c0e0b755f4` in this tree. This patch does not depend on
those. It is standalone.

**Step 4.5.** Record: No stable-list discussion found.
lore.kernel.org/stable was not reachable (same Anubis block).
UNVERIFIED: whether anyone already asked for or rejected a stable
backport.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: Only `gfx_v12_1_get_xccs_per_xcp` is modified. It
remains the `get_xccs_per_xcp` callback in `gfx_v12_1_gfx_funcs`,
installed from `gfx_v12_1_early_init`.

**Step 5.2.** Record: Callers of the callback:
- `soc_v1_0.c` `__soc_v1_0_calc_xcp_mode`, used by
  `soc_v1_0_query_partition_mode`. On an SR-IOV VF, or when `psp.funcs`
  is absent, that derived mode is what the query returns. On bare metal
  with PSP, NBIO’s mode is returned and a mismatch is only a `dev_warn`.
- `gfx_v12_1_cp_resume`, which `gfx_v12_1_hw_init` calls. On a VF, after
  the query, it calls `get_xccs_per_xcp` again and does `num_xcp =
  num_xcc / num_xcc_per_xcp` with no zero check. `hw_init` is the IP
  block callback (`amdgpu_ip_block_version.hw_init`), so this runs on
  device init.
- `mes_v12_1_setup_coop_mode`, called from `mes_v12_1_kiq_hw_init` when
  `enable_uni_mes` is set and `NUM_XCC > 1`. DPX and QPX do `xcc_id /
  num_xcc_per_xcp` with no zero check.

**Step 5.3.** Record: The function only does `RREG32_SOC15` and
`REG_GET_FIELD`. No allocation, no locks.

**Step 5.4.** Record: Reachable from GC 12.1 device init
(`IP_VERSION(12, 1, 0)` selects `gfx_v12_1_ip_block` and
`soc_v1_0_common_ip_block` in `amdgpu_discovery.c`). Not a syscall hot
path. Every driver load of that ASIC reads this register. A bad count
feeds XCP mode, SR-IOV CP resume, and MES cooperative master-XCC
selection. `__soc_v1_0_calc_xcp_mode` refuses a zero count before
dividing; the VF resume path and the MES DPX/QPX paths do not.

**Step 5.5.** Record: `gfx_v9_4_3_get_xccs_per_xcp` reads a host-visible
`CP_HYP_XCP_CTL`, not a PSP-decode register. No second copy of the GC
12.1 bug. The same author previously switched NBIO partition reads from
a capability register to a status register for the same class of mistake
(2023, not this tree’s bug).

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`; Makefile is
`VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`; `make kernelversion` is `7.3.6`.
The buggy read is present at `gfx_v12_1.c:839-851`. The shadow macros
are absent from both headers. The bug has been in this series since
`a0702a514f68f` (April 2026).

**Step 6.2.** Record: The pre-change text matches this checkout: the
four local macros, the `RREG32_SOC15` line, the `FUSE_CTRL` /
`FUSE_CTRL_BASE_IDX` / `D_RAM_ADDR` sequence in the offset header, and
the `I_RAM_DATA` / blank / `GRBMH_CNTL` sequence in the mask header.
Expected to apply cleanly.

**Step 6.3.** Record: No later commit in this tree replaces this read.
`git log --grep="partition switch shadow"` on the touched paths is
empty.

## Phase 7: Subsystem context

**Step 7.1.** Record: DRM amdgpu, GC 12.1 / SOC v1.0 only. Criticality:
IMPORTANT for that GPU, PERIPHERAL relative to the whole kernel. Multi-
XCC partition setup is a core function of this ASIC (compute partitions,
SR-IOV, MES coop mode), not a debug-only path.

**Step 7.2.** Record: `gfx_v12_1.c` is actively changing (clockgating,
IP dump, partition init). The bug is in code added for this generation,
not in ancient shared code. It still matters: 7.3 already ships the
driver.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. Only GC 12.1.0 (`IP_VERSION(12,
1, 0)`), and only meaningful when there is more than one XCC. Single-XCC
MES setup returns before the read.

**Step 8.2.** Record: Trigger is driver init and resume
(`gfx_v12_1_hw_init` → `gfx_v12_1_cp_resume`, and MES KIQ init when
unified MES is on). Not an unprivileged-user attack. It happens on every
load of the affected GPU. VF partition mode is derived entirely from
this read.

**Step 8.3.** Record: Failure mode is wrong or unusable compute-
partition state. On a VF, an unusable count becomes
`AMDGPU_UNKNOWN_COMPUTE_PARTITION_MODE` and `gfx_v12_1_cp_resume`
returns `-EINVAL`, so the GPU does not finish init. On bare metal with
PSP, NBIO still supplies the mode and the bad GFX read is a mismatch
warning, but MES DPX/QPX still divides by the GFX read. A zero result on
those paths is an integer divide-by-zero in `mes_v12_1_setup_coop_mode`
and, if the query ever returned a non-unknown mode, in
`gfx_v12_1_cp_resume`. What a blocked MMIO read actually returns (0 vs
all-ones vs a fault) is UNVERIFIED; the commit only states that the
control register is access-restricted. Severity for users of this GPU:
HIGH (init failure or wrong XCP/MES topology). Not a universal crash.

**Step 8.4.** Record: Benefit is high for GC 12.1 multi-XCC systems on
7.3.y, because partition discovery is wrong until this lands. Risk is
very low: one register address changes, the bitfield is identical, no
new API, reviewed by the author of the broken function and by the
maintainer. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: real init-path bug already in v7.3.6; host cannot
read the register the code uses; shadow is the documented read-only copy
with the same field; tiny; reviewed by Hawking Zhang and Alex Deucher;
applies cleanly; no dependency on other 7.4 work. Against: narrow
hardware, no public bug report or Tested-by, exact fault behavior of the
restricted read is not spelled out. Unresolved: original lore thread and
any stable-list discussion (lore blocked; commit not in this repo).
Those gaps do not change the code-level conclusion.

**Step 9.2.** Stable checklist:
1. Obviously correct and tested? PASS. One-for-one register swap, same
   shift and mask, maintainer sign-off. No separate Tested-by tag.
2. Fixes a real bug that affects users? PASS. GC 12.1 init reads
   partition state from a register in the PSP-decode block.
3. Important? PASS. Wrong XCC-per-XCP breaks VF init and MES cooperative
   XCC assignment. Severity HIGH on that hardware, not kernel-wide.
4. Small and contained? PASS. One function plus four new register
   macros.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Pre-image matches v7.3.6.

**Step 9.3.** Record: Not a device-ID, quirk-table, DT, build, or
documentation exception. It is an ordinary correctness fix in a driver
this tree already has.

**Step 9.4.** Backport it to this tree. v7.3.6 contains the bad read,
the replacement is self-contained, and without it GC 12.1 cannot see the
partition settings the rest of XCP and MES init consume.

Verification:
- [Phase 1] Parsed subject and body from the provided commit. Tags: SOB
  Lijo Lazar, Reviewed-by Hawking Zhang, SOB Alex Deucher. No
  Fixes/Reported-by/Link/Cc stable.
- [Phase 2] Diff matches the three files. Old read is offset `0x5f8c`
  with shift `0x2` and mask `0x3C`. New read is `0x40f8` with the same
  field. Confirmed `0x5f8c` falls in the pspdec block and `0x40f8` in
  the host IMU block in `gc_12_1_0_offset.h`.
- [Phase 2] `RREG32_SOC15` in `soc15_common.h` uses `reg` and
  `reg_BASE_IDX`. The patch defines both for the shadow register.
- [Phase 3] `git blame -L 830,860
  drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c`: read introduced by
  `a0702a514f68f`. `git merge-base --is-ancestor a0702a514f68f HEAD` is
  true. `git show -s` confirms author Hawking Zhang.
- [Phase 3] `git log --grep="partition switch shadow"` on the touched
  paths: no match. `9987a6f34e4ed` is present and writes partition mode
  via PSP, not this read.
- [Phase 3] `git log -5 --format='%an %s' -- gfx_v12_1.c`: Lijo Lazar
  authored the latest GC 12.1 commits in this tree.
- [Phase 4] Web search found the change in the 2026-09-10 amd-drm-
  next-7.4 pull. `b4 dig` not run: commit is not in this repo.
  lore.kernel.org fetch blocked by Anubis.
- [Phase 5] Grep of `get_xccs_per_xcp`: callers in `soc_v1_0.c`,
  `gfx_v12_1_cp_resume`, `mes_v12_1_setup_coop_mode`.
  `gfx_v12_1_hw_init` calls `gfx_v12_1_cp_resume` at line 3136. MES
  divides by the result for DPX/QPX with no zero check.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `make kernelversion` =
  `7.3.6`. Local `gfx_v12_1.c:839-851` is the pre-change code. Header
  context around `FUSE_CTRL` and `GRBMH_CNTL` matches the diff.
- [Phase 7] `amdgpu_discovery.c` binds `IP_VERSION(12, 1, 0)` to
  `gfx_v12_1_ip_block` and `soc_v1_0_common_ip_block`.
- [Phase 8] VF query returns the value derived from this read
  (`soc_v1_0_query_partition_mode`). Unknown mode makes
  `gfx_v12_1_cp_resume` return `-EINVAL`. Exact hardware result of a
  blocked read is UNVERIFIED.
- UNVERIFIED: original mailing-list thread, stable@ discussion, and
  whether a restricted read returns 0, all-ones, or faults the GPU.

**YES**

 drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c                | 11 ++++-------
 .../drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h    |  2 ++
 .../drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h   |  4 +++-
 3 files changed, 9 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
index b26ba60ae00c0..1fd4db3116051 100644
--- a/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/gfx_v12_1.c
@@ -837,19 +837,16 @@ static void gfx_v12_1_select_me_pipe_q(struct amdgpu_device *adev,
 	soc_v1_0_grbm_select(adev, me, pipe, q, vm, GET_INST(GC, xcc_id));
 }
 
-#define regGFX_IMU_PARTITION_SWITCH		0x5f8c
-#define regGFX_IMU_PARTITION_SWITCH_BASE_IDX	1
-#define GFX_IMU_PARTITION_SWITCH__TOTAL_XCCS_IN_XCP__SHIFT	0x2
-#define GFX_IMU_PARTITION_SWITCH__TOTAL_XCCS_IN_XCP_MASK		0x0000003CL
-
 static int gfx_v12_1_get_xccs_per_xcp(struct amdgpu_device *adev)
 {
 	u32 reg_data;
 
 	/* the register data is expected to be the same on all instances */
-	reg_data = RREG32_SOC15(GC, GET_INST(GC, 0), regGFX_IMU_PARTITION_SWITCH);
+	reg_data = RREG32_SOC15(GC, GET_INST(GC, 0),
+				regGFX_IMU_PARTITION_SWITCH_SHADOW);
 
-	return REG_GET_FIELD(reg_data, GFX_IMU_PARTITION_SWITCH, TOTAL_XCCS_IN_XCP);
+	return REG_GET_FIELD(reg_data, GFX_IMU_PARTITION_SWITCH_SHADOW,
+			     TOTAL_XCCS_IN_XCP);
 }
 
 static int gfx_v12_1_ih_to_xcc_inst(struct amdgpu_device *adev, int ih_node)
diff --git a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h
index 025e5490e6f12..dbd497d9fac15 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_offset.h
@@ -7369,6 +7369,8 @@
 #define regGFX_IMU_TIMER1_VALUE                                                                         0x40d1
 #define regGFX_IMU_TIMER1_VALUE_BASE_IDX                                                                1
 #define regGFX_IMU_FUSE_CTRL                                                                            0x40e0
+#define regGFX_IMU_PARTITION_SWITCH_SHADOW                                                              0x40f8
+#define regGFX_IMU_PARTITION_SWITCH_SHADOW_BASE_IDX                                                     1
 #define regGFX_IMU_FUSE_CTRL_BASE_IDX                                                                   1
 #define regGFX_IMU_D_RAM_ADDR                                                                           0x40fc
 #define regGFX_IMU_D_RAM_ADDR_BASE_IDX                                                                  1
diff --git a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h
index 1cf890de35cbd..68dfafd8d027f 100644
--- a/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h
+++ b/drivers/gpu/drm/amd/include/asic_reg/gc/gc_12_1_0_sh_mask.h
@@ -23556,7 +23556,9 @@
 //GFX_IMU_I_RAM_DATA
 #define GFX_IMU_I_RAM_DATA__DATA__SHIFT                                                                       0x0
 #define GFX_IMU_I_RAM_DATA__DATA_MASK                                                                         0xFFFFFFFFL
-
+//GFX_IMU_PARTITION_SWITCH_SHADOW
+#define GFX_IMU_PARTITION_SWITCH_SHADOW__TOTAL_XCCS_IN_XCP__SHIFT                                             0x2
+#define GFX_IMU_PARTITION_SWITCH_SHADOW__TOTAL_XCCS_IN_XCP_MASK                                               0x0000003CL
 
 // addressBlock: CHIP_XCD_gfxip_xcc_gfx_se_gfx_se_grbmhdec
 //GRBMH_CNTL
-- 
2.53.0

