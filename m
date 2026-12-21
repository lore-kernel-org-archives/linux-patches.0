Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874858;
	b=f6qiOg0ZqtghCjrgq5JEZUVAt6Wkt2oRVbMGAHcPxCbz9ldGQwMrV49oIqtiAXCGNkmP
	 u8c40oW+ZykKoLe16fVNRyJsYgEUkOZW+R4ImNQNSP3pIM9CvYu2dUZdZu1X/xa07MS5Y
	 zIXn1s45+Fi0gTq3og+sRxJh/pmoRhxaqNSkio+bhFwVuLdm/rujUVdb2pCwtwGexxiE1
	 Qel8bPVwEiBWTkjZSRpZZegkbtmHpeuSqaU0y7wy7rYgufGERyDy0GFkxMBEht2cqGsRz
	 L6a7FWA4DeL3irQQEY+oVFViYbv1Bff1E4IpFLNkEP9Uckhqvy7CxlD6Tx2xocAmcPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WYX3l8maHVP1gq+Of+jpiOjlPhvxKxkHQlvHWYtF66M=;
	b=xsTLZ98zxmj8V208y1OByFFnL0hQjKpX0OWIvrO3HRikmTMh4Bvvt5qnZTFWvHJmXxuy
	 OkSnD+lab+WL3HhgMMo/QI+O1ev4DgZIVdqkIUrIrC2pycJnpusrs0k1aln3PW7wUCdtE
	 9gjeiBQ7MyA2fq2oLDgkjWokcIaaGDjYaGVxdCK53VSYRP8MxT2UTwEK+6Lqae88jAw+S
	 1V+v4ta4b64ddIhtV1IYC0hZ27CIegaNx5r/B3AdAsjFZEuH7hqBPgo/CHZfTEtZYNnfQ
	 uxgS4mQ5dMg5jHJ/IEIo6jMzFzeN2+6JMuEfOGkuM+wNG//Y/06GJ+dr1eFTCg+igPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVujvF9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14F2A60726D2;
	Mon, 21 Dec 2026 17:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DVujvF9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B881F000DC;
	Mon, 21 Dec 2026 17:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874857;
	bh=WYX3l8maHVP1gq+Of+jpiOjlPhvxKxkHQlvHWYtF66M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DVujvF9dCM7QO//hZRNuGIZ9s1Z5eaSW2radW47YeJkN5HZI7leVctHfklXtZ630W
	 wHhqTjztPC1zEScuXz5/vUkbfSayJqh9tPQ9hR110OwYmBw7LbXGsDKyESm+U+7L6v
	 M0bPx37sVPNK4osvYTkKN35O3e2oT3sB3+7ELaaf+D4py8oXO5EoQufM9VHIUCjJgK
	 MVOo/LzE4vKehNBPCF7qQ022zPe7OckxgBd22yjs2yQi9DOnwQ0LYMZ55PS4g8rJCo
	 GsvovR4z02Xg3zoE+Fns7Oiq2PLReUJhM9MB2cMgWANyBij7Gb05NLpy6x1YU8u22r
	 YVbn7JWRJj8aw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hawking Zhang <Hawking.Zhang@amd.com>,
	Le Ma <le.ma@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amdgpu: Use discovered mmhub inst_mask for v4_2_0
Date: Mon, 21 Dec 2026 12:03:36 -0500
Message-ID: <20261221171316.1184659-901-sashal@kernel.org>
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

[ Upstream commit 1ad9d95665ca12cc08daff21c4dd399c7af7656a ]

mmhub v4_2_0 used adev->aid_mask as the mid_mask
when programming MMHUB instances. That assumption
is not valid for products with more AIDs than MIDs.

Track discovered MMHUB instances in mmhub.inst_mask
and use that mask for mmhub v4_2_0 programming paths.

Signed-off-by: Hawking Zhang <Hawking.Zhang@amd.com>
Reviewed-by: Le Ma <le.ma@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mmhub v4.2.0 programming path in this 7.3.6 tree walks
`adev->aid_mask` and treats every AID as an MMHUB instance. On parts
where there are more AIDs than MIDs, that walks instances that IP
discovery never recorded, and `SOC15_REG_OFFSET` then dereferences a
NULL `reg_offset[]` entry during GMC init. This commit programs only the
MMHUB instances discovery actually found. It applies cleanly here and is
a self-contained fix for that probe-time failure.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amdgpu] [Use] [program mmhub v4_2_0 from the
discovered MMHUB instance mask instead of `adev->aid_mask`].

**Step 1.2:** Record: No `Fixes:`, `Reported-by:`, `Tested-by:`,
`Link:`, or `Cc: stable`. `Reviewed-by: Le Ma <le.ma@amd.com>`. Author
sign-off Hawking Zhang. Maintainer sign-off Alex Deucher. Absence of a
stable tag is expected for this review and is not a negative signal.

**Step 1.3:** Record: mmhub v4_2_0 uses `adev->aid_mask` as `mid_mask`
when programming MMHUB instances. That is wrong when a product has more
AIDs than MIDs. The fix records discovered MMHUB instances in
`mmhub.inst_mask` and uses that mask on the v4_2_0 programming paths. No
stack trace, no version range, and no user-visible symptom string in the
message. Upstream commit is `1ad9d95665ca12cc08daff21c4dd399c7af7656a`
(author 2026-07-03, committed 2026-08-25).

**Step 1.4:** Record: This is an explicit hardware-correctness fix, not
a cleanup disguised as one. The `soc_v1_0_get_aid_mask()` extraction in
the same commit is behavior-preserving (`(1U << n) - 1` vs `GENMASK`,
`(1 << i)` vs `BIT(i)`).

## Phase 2: Diff analysis

**Step 2.1:** Record: Five files. Upstream stat: `amdgpu_discovery.c`
+11, `amdgpu_mmhub.h` +3, `mmhub_v4_2_0.c` +40/−54, `soc_v1_0.c` +15/−7,
`soc_v1_0.h` +1. Functions touched: `amdgpu_discovery_reg_base_init`,
the v4_2_0 `mid_*` helpers plus `setup_vm_pt_regs`, `gart_enable`,
`gart_disable`, `set_fault_enable_default`, `init`, and the new
`soc_v1_0_get_aid_mask`. Scope: single-driver, surgical. Most of the
mmhub diff is renaming the `mid_mask` parameter to `inst_mask`.

**Step 2.2:** Record:
- Discovery zeros `adev->mmhub.inst_mask` and, for each `MMHUB_HWID`
  with `instance_number < 4`, sets `BIT(inst)`. Above that it logs an
  error and does not set the bit.
- v4_2_0 init, GART enable/disable, fault-default, and VM page-table
  setup pass `adev->mmhub.inst_mask` into the existing `for_each_inst()`
  loops instead of `adev->aid_mask`.
- `soc_v1_0_init_soc_config` still computes `adev->aid_mask` the same
  way, via the new helper. Nothing in this commit calls that helper
  except `soc_v1_0_init_soc_config`.

**Step 2.3:** Record: Logic/correctness fix for hardware instance
selection. `reg_offset[MMHUB_HWIP][instance]` is filled only for
instances present in the IP discovery table (`amdgpu_discovery.c`).
`SOC15_REG_OFFSET` / `RREG32_SOC15` index that pointer directly. An AID
bit with no discovered MMHUB is a NULL register base. `AMDGPU_MMHUB0(i)`
for `i` 0..3 stays inside `vmhub[13]` (`AMDGPU_MMHUB0_START` is 8).
`xcc_mask` is `uint16_t` with 4 XCCs per AID, so the AID loop yields at
most instances 0..3. This is not an out-of-bounds `vmhub[]` walk. It is
a NULL `reg_offset` dereference, or programming of hubs that are not
there.

**Step 2.4:** Record: The mask swap is obviously correct and matches how
VCN and SDMA already build `inst_mask` from `ip->instance_number`.
Products whose AID mask already equals the discovered MMHUB mask keep
the same loops. Regression risk on those parts is very low.
`AMDGPU_MAX_MMHUB_INSTANCES` is 4, which matches the four MMHUB0 slots
in `amdgpu_vm.h`.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` on `mmhub_v4_2_0.c` lines 159–169,
577–583, and 815–820. The `mid_mask = adev->aid_mask` assignments come
from `4af2e15c9bf24` ("drm/amdgpu: Add initial support for mmhub v4_2",
Likun Gao, committed 2025-12-08). That commit is in this tree. The bug
has been there since mmhub v4.2.0 was added.

**Step 3.2:** Record: No `Fixes:` tag. Not applicable. The introducing
commit is the one in step 3.1, and it is an ancestor of HEAD.

**Step 3.3:** Record: Recent history on these files is ordinary amdgpu
GC 12.1 / mmhub 4.2 work (client IDs, VCN instance config, clockgating).
No earlier `mmhub.inst_mask` in this tree. Standalone relative to this
checkout. Upstream later added companions, none of which are in 7.3.6:
`f8c035cfdb32` (use `inst_mask` when filling `vmhubs_mask` in
`gmc_v12_0.c`), `7f196a32451a` (clear harvested MMHUBs from the mask),
`958ac1732dfa` (global SMN addressing for v4.2 register access). This
commit does not need those to compile or to stop walking phantom
instances. `f8c035cfdb32` depends on this one.

**Step 3.4:** Record: Hawking Zhang is a regular amdgpu author. Le Ma
reviewed both this fix and the original v4.2 support. Alex Deucher
applied it.

**Step 3.5:** Record: No prerequisite commit. `MMHUB_HWID`,
`for_each_inst`, `BIT`, and `GENMASK` already exist. `soc_v1_0.c`
already uses `GENMASK` for the SDMA mask. `git apply --check` of the
upstream patch succeeded on this tree.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: The commit is not in this git checkout, so `b4 dig
-c` cannot hash-match it locally. `https://lore.kernel.org/amd-
gfx/?q=Use+discovered+mmhub+inst_mask+for+v4_2_0` returned HTTP 403. The
patch is listed in the amd-gfx pull "amdgpu, amdkfd, drm, UAPI drm-
next-7.4" (10 Sep 2026, https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html) among Hawking Zhang's patches,
immediately before "Use mmhub inst_mask for gmc v12_1 vmhub setup". No
NAK turned up in the pull listing. GitHub commit message matches the
candidate text, including the Le Ma review.

**Step 4.2:** Record: Reviewed by Le Ma, applied by Alex Deucher (amdgpu
maintainer). Full original To/Cc list was not available because lore
returned 403.

**Step 4.3:** Record: No bugzilla, syzbot, or `Reported-by` link. The
failure mode is from the commit text plus the follow-up commit text
("breaks when mmhub is represented by mid and mmhub inst_mask does not
match the aid_mask"). No public crash log was found.

**Step 4.4:** Record: Not marked `patch X/Y`. It is one commit in a
short AMD series. The gmc `vmhubs_mask` one-liner is a follow-up, not a
prerequisite. Harvest-bit clearing and global SMN addressing are
separate later fixes.

**Step 4.5:** Record: No stable-list discussion found. The lore stable
search was not useful after the 403 on the amd-gfx query. Nothing
indicates a maintainer rejected it for stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `amdgpu_discovery_reg_base_init`,
`mmhub_v4_2_0_init`, `mmhub_v4_2_0_gart_enable`,
`mmhub_v4_2_0_gart_disable`, `mmhub_v4_2_0_set_fault_enable_default`,
`mmhub_v4_2_0_setup_vm_pt_regs`, and the `mid_*` callees.
`soc_v1_0_get_aid_mask` is new.

**Step 5.2:** Record:
- `amdgpu_discovery_reg_base_init` runs from
  `amdgpu_discovery_set_ip_blocks`, called by
  `amdgpu_device_ip_early_init` (the `default` / `CHIP_IP_DISCOVERY`
  path at line 3363). That is before IP `sw_init`.
- `mmhub_v4_2_0_init` runs from `gmc_v12_0_sw_init` via
  `adev->mmhub.funcs->init`.
- `mmhub_v4_2_0_gart_enable` runs from `gmc_v12_0_hw_init` →
  `gmc_v12_0_gart_enable`.
- `gmc_v12_0_set_mmhub_funcs` installs `mmhub_v4_2_0_funcs` only for
  MMHUB IP version 4.2.0. GMC v12 is used for GC 12.0.0, 12.0.1, and
  12.1.0. `soc_v1_0_init_soc_config`, which is what fills `aid_mask`,
  runs only for GC 12.1.0.
- XCP suspend/resume already take an explicit `inst_mask` and are not
  changed.

**Step 5.3:** Record: The loops call `GET_INST(MMHUB, i)` (for MMHUB,
logical instance equals physical instance; `amdgpu_ip.c` does not remap
MMHUB), then `SOC15_REG_OFFSET` / `WREG32_SOC15` / `RREG32_SOC15`.
`GET_INST` does not invent a register base.

**Step 5.4:** Record: Reachable on every probe and resume of an MMHUB
4.2.0 GPU: early discovery, then GMC `sw_init` and `hw_init`. Not a
syscall hot path. An unprivileged user does not trigger it directly.
Loading the driver on the affected GPU does.

**Step 5.5:** Record: `gmc_v12_0_sw_init` still does `for (i = 0; i <
hweight32(adev->aid_mask); i++) set_bit(AMDGPU_MMHUB0(i), ...)`. That
sibling site is what `f8c035cfdb32` fixes. It is not updated here.
`mmhub_v4_1_0.c` does not use `aid_mask`.

## Phase 6: Local tree

**Step 6.1:** Record: This checkout is Linux 7.3.6 (`git describe HEAD`
→ `v7.3.6`, Makefile `VERSION=7 PATCHLEVEL=3 SUBLEVEL=6`). The buggy
`mid_mask = adev->aid_mask` sites are present in `mmhub_v4_2_0.c`.
`struct amdgpu_mmhub` has no `inst_mask`. `soc_v1_0_init_soc_config`
still derives `aid_mask` from `xcc_mask`. The bug is in this tree,
introduced with mmhub v4.2.0 in December 2025.

**Step 6.2:** Record: Clean apply. `git apply --check` on the upstream
patch `1ad9d95665ca` succeeded for all five files (discovery hunks
offset by 37 lines, several mmhub hunks offset by 1–9 lines, soc hunk
offset by 4). No manual rework.

**Step 6.3:** Record: No existing `mmhub.inst_mask`,
`AMDGPU_MAX_MMHUB_INSTANCES`, or `soc_v1_0_get_aid_mask` in this tree.
No alternate fix is already present.

## Phase 7: Subsystem context

**Step 7.1:** Record: DRM amdgpu, GMC/MMHUB for GC 12.1-class multi-die
GPUs. Criticality: IMPORTANT for owners of those GPUs, peripheral for
everyone else.

**Step 7.2:** Record: The mmhub v4.2 and soc v1.0 files are actively
changing (client IDs, VCN config, clockgating, MID1 register routing).
The bad mask was copied in with the initial v4.2 support and left as-is.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. Only devices whose discovery
table selects MMHUB 4.2.0 and whose AID mask does not match the MMHUB
instance set. `aid_mask` is filled only for GC 12.1.0.
`devm_drm_dev_alloc` zero-fills `adev`, so other GC 12.x parts leave
`aid_mask` at 0. A specific PCI ID or product name was not found in this
tree. UNVERIFIED which shipping board has more AIDs than MIDs. The code
path those boards hit is present.

**Step 8.2:** Record: Trigger is driver probe and GART/VM setup, not a
race and not a normal userspace syscall. Every boot of an affected GPU
hits `mmhub_v4_2_0_init` and `gart_enable`.

**Step 8.3:** Record: Failure mode is HIGH. `mmhub_v4_2_0_mid_init`
calls `SOC15_REG_OFFSET(MMHUB, GET_INST(MMHUB, i), ...)` for every bit
in `aid_mask`. That macro loads `adev->reg_offset[MMHUB_HWIP][inst]`,
which stays NULL for an instance discovery did not describe. That is a
NULL dereference in GMC `sw_init`, so the device does not come up. Even
if a base happened to be non-NULL, GART, TLB, and system-aperture
registers would be programmed on the wrong hubs. GPU virtual memory on
that part would be wrong. No public oops log was found. The severity is
from this call chain, not from a filed crash.

**Step 8.4:** Record: Benefit is high for those GPUs (probe no longer
walks missing hubs; real hubs still get programmed). Risk is low:
mechanical parameter rename plus a discovery bitmask, clean apply, no
userspace ABI, no behavior change when the two masks already match. The
exported `soc_v1_0_get_aid_mask()` helper is unused outside
`soc_v1_0_init_soc_config` and does not change the AID mask. Residual
gap: `gmc_v12_0.c` still sizes `vmhubs_mask` from `hweight32(aid_mask)`.
That is the follow-up, not a reason to keep the NULL walk.

## Phase 9: Synthesis

**Step 9.1:** For: real probe-time NULL dereference / wrong MMHUB
programming; bug is in this tree; fix is small, reviewed, and applies
cleanly; behavior unchanged when AID and MMHUB masks already match.
Against: narrow hardware set; no public reporter; `vmhubs_mask`,
harvest, and global SMN addressing were fixed by later commits that are
not in 7.3.6. Those later commits are not required for this one to be
correct. Unresolved: exact product name, and the original lore thread
(403).

**Step 9.2:**
1. Obviously correct and tested? PASS. Same discovery bitmask pattern as
   VCN/SDMA. Reviewed by Le Ma, applied by the amdgpu maintainer, in
   mainline since 2026-08-25.
2. Fixes a real bug that affects users? PASS. GC 12.1 / MMHUB 4.2.0
   parts whose AID count is not the MID count.
3. Important? PASS. Probe-time NULL dereference and broken GPU VM setup.
   Severity HIGH.
4. Small and contained? PASS. One driver, net logic is a mask source
   change. The large hunk count is a parameter rename.
5. No new features or APIs? PASS. Internal field and a static helper. No
   userspace change.
6. Can apply to this tree? PASS. `git apply --check` succeeded.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it to this 7.3.6 tree. The wrong mask is in the
code this release ships, the repair is limited to programming the hubs
discovery found, and it does not depend on the later gmc, harvest, or
SMN patches.

Verification:
- [Phase 1] Commit message tags recorded from the candidate text. GitHub
  commit `1ad9d95665ca12cc08daff21c4dd399c7af7656a` matches that
  message. No `Fixes:` or `Reported-by`.
- [Phase 2] Diff compared with this tree: `mid_mask = adev->aid_mask` at
  `mmhub_v4_2_0.c` lines 165, 581, 622, 687, 819. `struct amdgpu_mmhub`
  has no `inst_mask`. Discovery sets
  `reg_offset[hw_ip][ip->instance_number]` only for enumerated IPs.
- [Phase 2] `SOC15_REG_OFFSET` in `soc15_common.h` dereferences
  `adev->reg_offset[ip][inst]`. `GET_INST` for MMHUB returns the
  instance unchanged (`amdgpu_logical_to_dev_inst` default).
- [Phase 2] `AMDGPU_MAX_VMHUBS` is 13 and `AMDGPU_MMHUB0(x)` is `8+x`.
  `xcc_mask` is `uint16_t` (`amdgpu_gfx.h`). With 4 XCCs per AID the
  loop stays in instances 0..3.
- [Phase 3] `git blame` pins the bug to `4af2e15c9bf24`, which is in
  this tree. `git log -S 'adev->aid_mask' -- mmhub_v4_2_0.c` shows only
  that commit.
- [Phase 3] GitHub search found follow-ups `f8c035cfdb32`,
  `7f196a32451a`, and `958ac1732dfa`. None of those symbols exist in
  this tree.
- [Phase 4] Freedesktop amd-gfx pull for drm-next-7.4 lists this patch
  and the gmc follow-up. Lore search returned 403. `b4 dig` was not
  possible because the commit object is not local.
- [Phase 5] Call chain: `amdgpu_device_ip_early_init` → discovery
  `reg_base_init`; `gmc_v12_0_sw_init` → `mmhub.funcs->init`;
  `gmc_v12_0_hw_init` → `gmc_v12_0_gart_enable` →
  `mmhub.funcs->gart_enable`. Funcs selected only for MMHUB 4.2.0.
  `aid_mask` filled only for GC 12.1.0.
- [Phase 6] `git describe HEAD` is `v7.3.6`. `make kernelversion` is
  `7.3.6`. `git apply --check` of the upstream patch exited 0.
- [Phase 6] `adev` comes from `devm_drm_dev_alloc`, so `aid_mask` starts
  at 0.
- [Phase 8] NULL-deref failure mode is from the code path above. No
  external crash report was found. Specific SKU name UNVERIFIED.

**YES**

 drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c | 11 +++
 drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.h     |  3 +
 drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c     | 94 ++++++++-----------
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.c         | 22 +++--
 drivers/gpu/drm/amd/amdgpu/soc_v1_0.h         |  1 +
 5 files changed, 70 insertions(+), 61 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
index 6d9a3e3b35468..dfbf86965b2cb 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_discovery.c
@@ -1797,6 +1797,7 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 	adev->sdma.sdma_mask = 0;
 	adev->vcn.inst_mask = 0;
 	adev->jpeg.inst_mask = 0;
+	adev->mmhub.inst_mask = 0;
 	r = amdgpu_discovery_get_table_info(adev, &info, IP_DISCOVERY);
 	if (r)
 		return r;
@@ -1862,6 +1863,16 @@ static int amdgpu_discovery_reg_base_init(struct amdgpu_device *adev)
 				}
 				ip->revision &= ~0xc0;
 			}
+
+			if (le16_to_cpu(ip->hw_id) == MMHUB_HWID) {
+				if (inst < AMDGPU_MAX_MMHUB_INSTANCES)
+					adev->mmhub.inst_mask |= BIT(inst);
+				else
+					dev_err(adev->dev, "Too many MMHUB instances: %d vs %d\n",
+						inst + 1,
+						AMDGPU_MAX_MMHUB_INSTANCES);
+			}
+
 			if (le16_to_cpu(ip->hw_id) == SDMA0_HWID ||
 			    le16_to_cpu(ip->hw_id) == SDMA1_HWID ||
 			    le16_to_cpu(ip->hw_id) == SDMA2_HWID ||
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.h
index c5120ba51e248..bc25a13180690 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_mmhub.h
@@ -21,6 +21,8 @@
 #ifndef __AMDGPU_MMHUB_H__
 #define __AMDGPU_MMHUB_H__
 
+#define AMDGPU_MAX_MMHUB_INSTANCES 4
+
 struct amdgpu_mmhub_ras {
 	struct amdgpu_ras_block_object ras_block;
 };
@@ -53,6 +55,7 @@ struct amdgpu_mmhub {
 	const struct amdgpu_mmhub_funcs *funcs;
 	struct amdgpu_mmhub_ras  *ras;
 	struct amdgpu_mmhub_client_ids client_ids;
+	uint32_t inst_mask;
 };
 
 static inline void
diff --git a/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c b/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
index 5827c758b373d..cb9d78a316d97 100644
--- a/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/mmhub_v4_2_0.c
@@ -137,12 +137,12 @@ static u64 mmhub_v4_2_0_get_mc_fb_offset(struct amdgpu_device *adev)
 static void mmhub_v4_2_0_mid_setup_vm_pt_regs(struct amdgpu_device *adev,
 					      uint32_t vmid,
 					      uint64_t page_table_base,
-					      uint32_t mid_mask)
+					      uint32_t inst_mask)
 {
 	struct amdgpu_vmhub *hub;
 	int i;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		hub = &adev->vmhub[AMDGPU_MMHUB0(i)];
 		WREG32_SOC15_OFFSET(MMHUB, GET_INST(MMHUB, i),
 				    regMMVM_CONTEXT0_PAGE_TABLE_BASE_ADDR_LO32,
@@ -160,16 +160,13 @@ static void mmhub_v4_2_0_setup_vm_pt_regs(struct amdgpu_device *adev,
 					  uint32_t vmid,
 					  uint64_t page_table_base)
 {
-	uint32_t mid_mask;
-
-	mid_mask = adev->aid_mask;
 	mmhub_v4_2_0_mid_setup_vm_pt_regs(adev, vmid,
 					  page_table_base,
-					  mid_mask);
+					  adev->mmhub.inst_mask);
 }
 
 static void mmhub_v4_2_0_mid_init_gart_aperture_regs(struct amdgpu_device *adev,
-						     uint32_t mid_mask)
+						     uint32_t inst_mask)
 {
 	uint64_t pt_base;
 	int i;
@@ -179,9 +176,9 @@ static void mmhub_v4_2_0_mid_init_gart_aperture_regs(struct amdgpu_device *adev,
 	else
 		pt_base = amdgpu_gmc_pd_addr(adev->gart.bo);
 
-	mmhub_v4_2_0_mid_setup_vm_pt_regs(adev, 0, pt_base, mid_mask);
+	mmhub_v4_2_0_mid_setup_vm_pt_regs(adev, 0, pt_base, inst_mask);
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		if (adev->gmc.pdb0_bo) {
 			WREG32_SOC15(MMHUB, GET_INST(MMHUB, i),
 				     regMMVM_CONTEXT0_PAGE_TABLE_START_ADDR_LO32,
@@ -215,7 +212,7 @@ static void mmhub_v4_2_0_mid_init_gart_aperture_regs(struct amdgpu_device *adev,
 }
 
 static void mmhub_v4_2_0_mid_init_system_aperture_regs(struct amdgpu_device *adev,
-						       uint32_t mid_mask)
+						       uint32_t inst_mask)
 {
 	uint64_t value;
 	uint32_t tmp;
@@ -229,7 +226,7 @@ static void mmhub_v4_2_0_mid_init_system_aperture_regs(struct amdgpu_device *ade
 	if (amdgpu_sriov_vf(adev))
 		return;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		if (adev->gmc.pdb0_bo) {
 			/* Disable agp and system aperture
 			 * when vmid0 page table is enabled */
@@ -328,12 +325,12 @@ static void mmhub_v4_2_0_mid_init_system_aperture_regs(struct amdgpu_device *ade
 }
 
 static void mmhub_v4_2_0_mid_init_tlb_regs(struct amdgpu_device *adev,
-					   uint32_t mid_mask)
+					   uint32_t inst_mask)
 {
 	uint32_t tmp;
 	int i;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		/* Setup TLB control */
 		tmp = RREG32_SOC15(MMHUB, GET_INST(MMHUB, i),
 				   regMMMC_VM_MX_L1_TLB_CNTL);
@@ -354,7 +351,7 @@ static void mmhub_v4_2_0_mid_init_tlb_regs(struct amdgpu_device *adev,
 }
 
 static void mmhub_v4_2_0_mid_init_cache_regs(struct amdgpu_device *adev,
-					     uint32_t mid_mask)
+					     uint32_t inst_mask)
 {
 	uint32_t tmp;
 	int i;
@@ -365,7 +362,7 @@ static void mmhub_v4_2_0_mid_init_cache_regs(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev))
 		return;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		/* Setup L2 cache */
 		tmp = RREG32_SOC15(MMHUB, GET_INST(MMHUB, i), regMMVM_L2_CNTL);
 		tmp = REG_SET_FIELD(tmp, MMVM_L2_CNTL, ENABLE_L2_CACHE, 1);
@@ -425,12 +422,12 @@ static void mmhub_v4_2_0_mid_init_cache_regs(struct amdgpu_device *adev,
 }
 
 static void mmhub_v4_2_0_mid_enable_system_domain(struct amdgpu_device *adev,
-						  uint32_t mid_mask)
+						  uint32_t inst_mask)
 {
 	uint32_t tmp;
 	int i;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		tmp = RREG32_SOC15(MMHUB, GET_INST(MMHUB, i),
 				   regMMVM_CONTEXT0_CNTL);
 		tmp = REG_SET_FIELD(tmp, MMVM_CONTEXT0_CNTL,
@@ -448,7 +445,7 @@ static void mmhub_v4_2_0_mid_enable_system_domain(struct amdgpu_device *adev,
 }
 
 static void mmhub_v4_2_0_mid_disable_identity_aperture(struct amdgpu_device *adev,
-						       uint32_t mid_mask)
+						       uint32_t inst_mask)
 {
 	int i;
 
@@ -458,7 +455,7 @@ static void mmhub_v4_2_0_mid_disable_identity_aperture(struct amdgpu_device *ade
 	if (amdgpu_sriov_vf(adev))
 		return;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		WREG32_SOC15(MMHUB, GET_INST(MMHUB, i),
 			     regMMVM_L2_CONTEXT1_IDENTITY_APERTURE_LOW_ADDR_LO32,
 			     0xFFFFFFFF);
@@ -483,13 +480,13 @@ static void mmhub_v4_2_0_mid_disable_identity_aperture(struct amdgpu_device *ade
 }
 
 static void mmhub_v4_2_0_mid_setup_vmid_config(struct amdgpu_device *adev,
-					       uint32_t mid_mask)
+					       uint32_t inst_mask)
 {
 	struct amdgpu_vmhub *hub;
 	uint32_t tmp;
 	int i, j;
 
-	for_each_inst(j, mid_mask) {
+	for_each_inst(j, inst_mask) {
 		hub = &adev->vmhub[AMDGPU_MMHUB0(j)];
 		for (i = 0; i <= 14; i++) {
 			tmp = RREG32_SOC15_OFFSET(MMHUB, GET_INST(MMHUB, j),
@@ -539,12 +536,12 @@ static void mmhub_v4_2_0_mid_setup_vmid_config(struct amdgpu_device *adev,
 }
 
 static void mmhub_v4_2_0_mid_program_invalidation(struct amdgpu_device *adev,
-						  uint32_t mid_mask)
+						  uint32_t inst_mask)
 {
 	struct amdgpu_vmhub *hub;
 	unsigned int i, j;
 
-	for_each_inst(j, mid_mask) {
+	for_each_inst(j, inst_mask) {
 		hub = &adev->vmhub[AMDGPU_MMHUB0(j)];
 
 		for (i = 0; i < 18; ++i) {
@@ -559,37 +556,34 @@ static void mmhub_v4_2_0_mid_program_invalidation(struct amdgpu_device *adev,
 }
 
 static int mmhub_v4_2_0_mid_gart_enable(struct amdgpu_device *adev,
-					uint32_t mid_mask)
+					uint32_t inst_mask)
 {
 	/* GART Enable. */
-	mmhub_v4_2_0_mid_init_gart_aperture_regs(adev, mid_mask);
-	mmhub_v4_2_0_mid_init_system_aperture_regs(adev, mid_mask);
-	mmhub_v4_2_0_mid_init_tlb_regs(adev, mid_mask);
-	mmhub_v4_2_0_mid_init_cache_regs(adev, mid_mask);
+	mmhub_v4_2_0_mid_init_gart_aperture_regs(adev, inst_mask);
+	mmhub_v4_2_0_mid_init_system_aperture_regs(adev, inst_mask);
+	mmhub_v4_2_0_mid_init_tlb_regs(adev, inst_mask);
+	mmhub_v4_2_0_mid_init_cache_regs(adev, inst_mask);
 
-	mmhub_v4_2_0_mid_enable_system_domain(adev, mid_mask);
-	mmhub_v4_2_0_mid_disable_identity_aperture(adev, mid_mask);
-	mmhub_v4_2_0_mid_setup_vmid_config(adev, mid_mask);
-	mmhub_v4_2_0_mid_program_invalidation(adev, mid_mask);
+	mmhub_v4_2_0_mid_enable_system_domain(adev, inst_mask);
+	mmhub_v4_2_0_mid_disable_identity_aperture(adev, inst_mask);
+	mmhub_v4_2_0_mid_setup_vmid_config(adev, inst_mask);
+	mmhub_v4_2_0_mid_program_invalidation(adev, inst_mask);
 
 	return 0;
 }
 static int mmhub_v4_2_0_gart_enable(struct amdgpu_device *adev)
 {
-	uint32_t mid_mask;
-
-	mid_mask = adev->aid_mask;
-	return mmhub_v4_2_0_mid_gart_enable(adev, mid_mask);
+	return mmhub_v4_2_0_mid_gart_enable(adev, adev->mmhub.inst_mask);
 }
 
 static void mmhub_v4_2_0_mid_gart_disable(struct amdgpu_device *adev,
-					  uint32_t mid_mask)
+					  uint32_t inst_mask)
 {
 	struct amdgpu_vmhub *hub;
 	u32 tmp;
 	u32 i, j;
 
-	for_each_inst(j, mid_mask) {
+	for_each_inst(j, inst_mask) {
 		hub = &adev->vmhub[AMDGPU_MMHUB0(j)];
 		/* Disable all tables */
 		for (i = 0; i < 16; i++)
@@ -617,15 +611,12 @@ static void mmhub_v4_2_0_mid_gart_disable(struct amdgpu_device *adev,
 
 static void mmhub_v4_2_0_gart_disable(struct amdgpu_device *adev)
 {
-	uint32_t mid_mask;
-
-	mid_mask = adev->aid_mask;
-	mmhub_v4_2_0_mid_gart_disable(adev, mid_mask);
+	mmhub_v4_2_0_mid_gart_disable(adev, adev->mmhub.inst_mask);
 }
 
 static void
 mmhub_v4_2_0_mid_set_fault_enable_default(struct amdgpu_device *adev,
-					  bool value, uint32_t mid_mask)
+					  bool value, uint32_t inst_mask)
 {
 	u32 tmp;
 	int i;
@@ -636,7 +627,7 @@ mmhub_v4_2_0_mid_set_fault_enable_default(struct amdgpu_device *adev,
 	if (amdgpu_sriov_vf(adev))
 		return;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		tmp = RREG32_SOC15(MMHUB, GET_INST(MMHUB, i),
 				   regMMVM_L2_PROTECTION_FAULT_CNTL_LO32);
 		tmp = REG_SET_FIELD(tmp, MMVM_L2_PROTECTION_FAULT_CNTL_LO32,
@@ -682,10 +673,8 @@ static void
 mmhub_v4_2_0_set_fault_enable_default(struct amdgpu_device *adev,
 				      bool value)
 {
-	uint32_t mid_mask;
-
-	mid_mask = adev->aid_mask;
-	mmhub_v4_2_0_mid_set_fault_enable_default(adev, value, mid_mask);
+	mmhub_v4_2_0_mid_set_fault_enable_default(adev, value,
+						  adev->mmhub.inst_mask);
 }
 
 static uint32_t mmhub_v4_2_0_get_invalidate_req(unsigned int vmid,
@@ -752,12 +741,12 @@ static const struct amdgpu_vmhub_funcs mmhub_v4_2_0_vmhub_funcs = {
 };
 
 static void mmhub_v4_2_0_mid_init(struct amdgpu_device *adev,
-				  uint32_t mid_mask)
+				  uint32_t inst_mask)
 {
 	struct amdgpu_vmhub *hub;
 	int i;
 
-	for_each_inst(i, mid_mask) {
+	for_each_inst(i, inst_mask) {
 		hub = &adev->vmhub[AMDGPU_MMHUB0(i)];
 
 		hub->ctx0_ptb_addr_lo32 =
@@ -814,10 +803,7 @@ static void mmhub_v4_2_0_mid_init(struct amdgpu_device *adev,
 
 static void mmhub_v4_2_0_init(struct amdgpu_device *adev)
 {
-	uint32_t mid_mask;
-
-	mid_mask = adev->aid_mask;
-	mmhub_v4_2_0_mid_init(adev, mid_mask);
+	mmhub_v4_2_0_mid_init(adev, adev->mmhub.inst_mask);
 
 	amdgpu_mmhub_init_client_info(&adev->mmhub,
 				     mmhub_client_ids_v4_2_0,
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
index 7ae41592eba9c..4820171be1d2b 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.c
@@ -829,19 +829,27 @@ static int soc_v1_0_xcp_mgr_init(struct amdgpu_device *adev)
 	return ret;
 }
 
-int soc_v1_0_init_soc_config(struct amdgpu_device *adev)
+uint32_t soc_v1_0_get_aid_mask(uint16_t xcc_mask)
 {
-	int ret, i;
 	int xcc_inst_per_aid = 4;
-	uint16_t xcc_mask, sdma_mask = 0;
+	uint32_t aid_mask = 0;
+	int i;
 
-	xcc_mask = adev->gfx.xcc_mask;
-	adev->aid_mask = 0;
 	for (i = 0; xcc_mask; xcc_mask >>= xcc_inst_per_aid, i++) {
-		if (xcc_mask & ((1U << xcc_inst_per_aid) - 1))
-			adev->aid_mask |= (1 << i);
+		if (xcc_mask & GENMASK(xcc_inst_per_aid - 1, 0))
+			aid_mask |= BIT(i);
 	}
 
+	return aid_mask;
+}
+
+int soc_v1_0_init_soc_config(struct amdgpu_device *adev)
+{
+	int ret, i;
+	uint16_t sdma_mask = 0;
+
+	adev->aid_mask = soc_v1_0_get_aid_mask(adev->gfx.xcc_mask);
+
 	adev->sdma.num_inst_per_xcc = 2;
 	for_each_inst(i, adev->gfx.xcc_mask)
 		sdma_mask |=
diff --git a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
index ea05bd05d9717..ad3bec235ee36 100644
--- a/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
+++ b/drivers/gpu/drm/amd/amdgpu/soc_v1_0.h
@@ -52,6 +52,7 @@ void soc_v1_0_grbm_select(struct amdgpu_device *adev,
 			  u32 queue, u32 vmid,
 			  int xcc_id);
 int soc_v1_0_init_soc_config(struct amdgpu_device *adev);
+uint32_t soc_v1_0_get_aid_mask(uint16_t xcc_mask);
 bool soc_v1_0_normalize_xcc_reg_range(uint32_t reg);
 bool soc_v1_0_mid1_reg_range(uint32_t reg);
 uint32_t soc_v1_0_normalize_xcc_reg_offset(uint32_t reg);
-- 
2.53.0

