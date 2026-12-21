Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874034;
	b=VZwgJGHQC7BWqjUbO61hicEY7RkfmD7N2mzSZ0gdxSBVCzhetVHLw1A4t4cuv3b+Nfa3
	 TEG2f6CfA5YFENh0e6feyBrM+QIpakTYQCP51p/0upT9vGGaFk7K90K2rqyNwcAYxMAfs
	 K2XqJh8vcjr/JwyrJ9TEdAM9YXRX8Rx7jC8NjRPYAqpEhQbbjvppkCGxNunByCxOb/apB
	 if3pOk9O09WD4fCRKXySFNZMHam7jCwcGVghwBdqpNF4BTjXAccgeQomUVh9xyumhnl6A
	 0am2TCQiZ1NO5LUCZiWcB4QB+4BlbQf94M6uqljhBKVdlxJnu6lSTuoXAqc4aaT5OvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2ED67FREOraN9znU86CoLyRlN8aGRegISCEyZYRCYsY=;
	b=kgM5RfyvklxLKNQ/dGuFmBshlD9Wl5Y+pjf1FgU3on5MzbE1NaxnrqfRLoeTJYwga6Zn
	 6jfSqWul95R44Y/odtENCRhwT8PUuvbDexMb4DZ0nWBmrAvtsqpa+UAnAUD8lBwyDYG8J
	 wGFwKZv9rryoojdQfNLu12r2v61DbEVtVpzAtjJlp+oB6GMpHpU2LUFJD70VuYohTr41A
	 eTmihDMAFS7iurn8YiWphvYp800f/yRSO5khtiJguWDRoYMEJSxAHOdO3EPmeQM5D0Wvo
	 hn9a+QJ9kg/0kwmgt5Lc5gM0nO9/6RbfMFPC8z/dC1ItvAVC4MvdOMrgt12/LTu225g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF2ijyOB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ECAD6075436;
	Mon, 21 Dec 2026 17:27:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LF2ijyOB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11C801F000D9;
	Mon, 21 Dec 2026 17:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874033;
	bh=2ED67FREOraN9znU86CoLyRlN8aGRegISCEyZYRCYsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LF2ijyOBaZL8DTXLa0P192KfJEXaCzUGRqf+p1E4CoI1WaEqafiy4Q3ok1JK1l8tb
	 pkKhqJZB+HNlgaS4lccUFJf2CBy0QL7ic+1e9c0W1Gl87kTxLHH395/K9FQDo3JdEj
	 taPQGkZZTAYUyW3xMikOHzst2gxS7Ge31YKAxRad0GQKdkrZc5lqRup5nJ4qF4q9ro
	 QFgpsl7PbHH//r+04tDAHjErHzZuksh4aVSG+h+LXdm7eUvHlkuDC5CUEI/raRJ2zs
	 c9znYHIq5P5+RUCL7+5HTde8UHBNeh48E82J+sclJqJt1+XxH2yMS1esusxH20vozi
	 i1xJ20IILYNDw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alvin Lee <Alvin.Lee2@amd.com>,
	Taimur Hassan <syed.hassan@amd.com>,
	Alex Hung <alex.hung@amd.com>,
	Dan Wheeler <daniel.wheeler@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	harry.wentland@amd.com,
	sunpeng.li@amd.com,
	Rodrigo.Siqueira@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix DPP PRE_GAM register offset on DCN60
Date: Mon, 21 Dec 2026 11:55:57 -0500
Message-ID: <20261221171316.1184659-442-sashal@kernel.org>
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

From: Alvin Lee <Alvin.Lee2@amd.com>

[ Upstream commit 75a139cb8bf1d8b6e2a7339f9ae320d8f71b1244 ]

[WHY]
dcn60 uses dpp50_set_pregam_state, which reads PRE_GAM through the
dcn50_dpp_registers layout. PRE_GAM sat at a different offset in
dcn50 (based on DCN401) vs dcn60 (based on DCN42), so the cast
landed on the wrong register which causes the wrong address to be
used

[HOW]
Rebase the DPP macro inheritance so PRE_GAM shares a common offset:
DCN50 lists now inherit from DCN42, and DCN60 lists inherit from
DCN50. The dcn60 struct layout is unchanged, so PRE_GAM aligns
between the two and dpp50_set_pregam_state programs the correct
address.

Reviewed-by: Taimur Hassan <syed.hassan@amd.com>
Signed-off-by: Alvin Lee <Alvin.Lee2@amd.com>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The DCN60 pre-gamma path programs the wrong DPP register. This 7.3.6
tree still has that layout mismatch, and the fix only realigns the
shared DCN50 view so the existing DCN60 tables are read at the right
offsets.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amd/display] [Fix] DPP `PRE_GAM` register
offset on DCN60. The subject is an explicit bug fix, not a feature or
cleanup.

**Step 1.2:** Record: Tags present:
- Reviewed-by: Taimur Hassan `<syed.hassan@amd.com>`
- Signed-off-by: Alvin Lee `<Alvin.Lee2@amd.com>` (author)
- Signed-off-by: Alex Hung `<alex.hung@amd.com>`
- Tested-by: Dan Wheeler `<daniel.wheeler@amd.com>`
- Signed-off-by: Alex Deucher `<alexander.deucher@amd.com>` (amdgpu
  maintainer)

No `Fixes:`, no `Cc: stable`, no `Reported-by`, no syzbot. Absence of
those tags is expected for this review. No Sasha Levin sign-off on the
patch itself.

**Step 1.3:** Record: DCN60 calls `dpp50_set_pregam_state`, which
indexes `PRE_GAM` through the `dcn50_dpp_registers` layout. DCN50
appends `PRE_GAM` after the DCN401 register list; DCN60 appends it after
the DCN42 list. The cast therefore uses the wrong member and the wrong
MMIO address. The fix rebases DCN50’s lists onto DCN42 and DCN60’s lists
onto DCN50 so the offsets match, and states that the DCN60 struct layout
itself does not change. No stack trace, no version range, no crash
description.

**Step 1.4:** Record: Not a hidden bug fix. The message describes a real
wrong-register programming bug directly.

## Phase 2: Diff analysis

**Step 2.1:** Record: Two headers only.
- `drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h`: include
  `dcn42/dcn42_dpp.h`; `DPP_REG_LIST_SH_MASK_DCN50_COMMON`,
  `DPP_REG_FIELD_LIST_DCN50`, and `DPP_REG_VARIABLE_LIST_DCN50` inherit
  from DCN42 instead of DCN401; trailing semicolon moves from the
  variable-list macro onto `struct dcn50_dpp_registers`.
- `drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h`:
  `DPP_REG_FIELD_LIST_DCN60` inherits `DPP_REG_FIELD_LIST_DCN50` instead
  of repeating DCN42 plus `PRE_GAM_MODE` / `PRE_REGAM_SELECT`;
  `DPP_REG_VARIABLE_LIST_DCN60` inherits `DPP_REG_VARIABLE_LIST_DCN50`
  instead of repeating DCN42 plus `PRE_GAM`.

Scope: single-subsystem, macro-inheritance fix. The large DCN60 hunk is
context; the UPSP field list is unchanged.

**Step 2.2:** Record:
- Before: `dcn50_dpp_registers.PRE_GAM` sits immediately after
  `DPP_REG_VARIABLE_LIST_DCN401`. `dcn60_dpp_registers.PRE_GAM` sits
  after `DPP_REG_VARIABLE_LIST_DCN42`, which is the DCN401 list plus 15
  extra `uint32_t`s (`ALPHA_2BIT_LUT01` through `CM_HIST_BIAS_SRC3`).
  Same split for the shift/mask structs: DCN42 inserts 23 `CM_HIST_*`
  fields before `PRE_GAM_MODE` / `PRE_REGAM_SELECT`.
- After: both structs place `PRE_GAM` (and those two fields) immediately
  after the DCN42 list. Expanding the new DCN60 macros yields the same
  member order as today: DCN42 fields, then `PRE_GAM` / `PRE_GAM_MODE` /
  `PRE_REGAM_SELECT`, then the DCN60-only scaler and UPSP members.
- Path affected: the shared pre-gamma programming path, not DCN60’s own
  register initializer.

**Step 2.3:** Record: Logic / hardware-register correctness. `SRI_ARR`
and `TF_SF` are designated initializers (`REG_STRUCT[id].reg_name = ...`
and `.field_name = ...`), so the DCN60 object stores the real `PRE_GAM`
address and the real `PRE_GAM_MODE` shift/mask in the members of that
name. `dpp50_set_pregam_state` does `TO_DCN50_DPP()` and then
`REG_SET_2(PRE_GAM, ...)`, which reads those members through the DCN50
type. A 60-byte register-struct gap means that read returns
`ALPHA_2BIT_LUT01`’s address. A 23-byte shift-struct gap means
`PRE_GAM_MODE`’s shift is read from `CM_HIST_SEL`. The write hits the
2-bit alpha LUT register with the wrong bit positions, and the real
`CNVC_CFG0_PRE_GAM` register is left alone.

**Step 2.4:** Record: The fix is obviously correct and minimal. DCN60
member order is preserved, so every DCN60 function that uses the DCN60
type keeps the same offsets, and the designated initializers still fill
the same names. DCN50’s inner register/shift/mask structs grow. That is
safe here because nothing in this tree constructs a DCN50 DPP (see Phase
5). Regression risk is low: no new lock, no API, no change to the DCN60
initializer list `DPP_REG_LIST_DCN60_RI` or
`DPP_REG_LIST_SH_MASK_DCN60`. `dcn42_dpp.h` only includes
`dcn401_dpp.h`, so the new include is not a cycle.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` shows the mismatched macros were
introduced together by `7f7d7ea1fa515` (`drm/amd/display: Add new
sources for DCN6`, Aurabindo Pillai, committed 2026-08-06). `git merge-
base --is-ancestor 7f7d7ea1fa515 HEAD` succeeds. `git describe
--contains` reports `amd-drm-next-7.3-2026-08-06~67`. The bug has been
in this tree since DCN6 support landed in 7.3.

**Step 3.2:** Record: No `Fixes:` tag. Not applicable. The introducing
commit is the DCN6 addition above, and it is in this tree.

**Step 3.3:** Record: `git log --oneline -20` on the two headers shows
only `7f7d7ea1fa515`. `git log --grep=PRE_GAM --
drivers/gpu/drm/amd/display/dc/dpp/` is empty. The fix is not already in
this tree. It is standalone, not a “patch X/Y”.

**Step 3.4:** Record: Alvin Lee has other amdgpu display commits in this
tree (`518a368c57a0e`, `285a7054bf81f` under `dc/dpp/`). Alex Deucher is
the amdgpu maintainer and signed off. This is a subsystem author’s fix,
carried through the display and amdgpu trees.

**Step 3.5:** Record: No prerequisite commit. The patch only retargets
macros that already exist (`DPP_REG_*_DCN42` is in `dcn42_dpp.h`). It
can apply on its own. The current file text matches the pre-change side
of the diff.

## Phase 4: Mailing list and external research

**Step 4.1:** Record: No commit SHA was supplied and the patch is not in
HEAD, so `b4 dig -c` could not be run. `https://lore.kernel.org/amd-
gfx/?q=Fix+DPP+PRE_GAM+register+offset+on+DCN60` returned HTTP 403. A
web search found the subject in Alex Deucher’s amd-drm-next-7.4 pull of
2026-09-10 (`https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html`), listed under Alvin Lee. A yocto
`dcn60_dpp.h` snapshot already has the post-fix form
(`DPP_REG_FIELD_LIST_DCN50` / `DPP_REG_VARIABLE_LIST_DCN50`). No NAK, no
revision series, and no reviewer objection was visible in that pull
listing.

**Step 4.2:** Record: `b4 dig -w` could not be run without a SHA. The
committed tags show display review (Taimur Hassan), display sign-off
(Alex Hung), display testing (Dan Wheeler), and maintainer sign-off
(Alex Deucher).

**Step 4.3:** Record: No bugzilla, syzbot, or `Reported-by` link. The
bug is from code inspection of the layout mismatch, not a public user
report. Severity is still concrete: every DCN60 gamma program writes the
wrong register (Phase 5).

**Step 4.4:** Record: In the 7.4 pull it sits among other Alvin Lee DCN6
patches (clock manager, SOP, alt-ch, LSDMA). Those are separate
subjects. This diff does not depend on them; it only rewires the two DPP
headers that 7.3.6 already has.

**Step 4.5:** Record: No stable-list discussion found. The 7.4 pull is
mainline/drm-next, not a stable nomination. That does not weigh against
the fix.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: No function body is edited. The layouts consumed
by `dpp50_set_pregam_state` change. DCN60’s
`dpp_funcs.dpp_set_pregam_state` stays pointed at that function.

**Step 5.2:** Record: Call chain, verified in this tree:
- `dcn60_init.c` sets `.set_input_transfer_func =
  dcn32_set_input_transfer_func`
- `dc_hw_sequencer.c` queues `DPP_SET_INPUT_TRANSFER_FUNC` when
  `plane_state->update_bits.gamma_change` is set
- `dcn32_set_input_transfer_func` calls
  `dpp->funcs->dpp_set_pregam_state` unconditionally if the pointer is
  non-NULL
- `dcn60_dpp.c` sets that pointer to `dpp50_set_pregam_state`
- `dc_resource.c` selects `DCN_VERSION_6_0` for
  `AMDGPU_FAMILY_GC_13_0_1` and creates the DCN60 resource pool, which
  calls `dpp60_construct`

This is the normal plane color-management path (modeset and gamma
updates), not an error path and not module unload.

**Step 5.3:** Record: `dpp50_set_pregam_state` writes `PRE_GAM` with
`PRE_GAM_MODE` plus either `PRE_REGAM_SELECT` (source-linear scaling) or
`PRE_DEGAM_SELECT` (degamma for sRGB, gamma 2.2/2.4/2.6, BT.709, PQ,
HLG, or bypass). `PRE_DEGAM_SELECT` already lives in the shared DCN401
ancestor, so its offset matches. `PRE_GAM`, `PRE_GAM_MODE`, and
`PRE_REGAM_SELECT` do not.

**Step 5.4:** Record: Reachable from userspace atomic commits that
update plane gamma on GC 13.0.1. Not an unprivileged-security bug. It is
a wrong-register MMIO on a supported GPU.

**Step 5.5:** Record: `dpp50_construct` and
`DPP_REG_LIST_SH_MASK_DCN50_COMMON` have no callers outside the DCN50
header and `dcn50_dpp.c`. `dcn50_dpp_funcs` (which uses
`dpp50_dpp_setup`) is installed only by `dpp50_construct`. There is no
DCN50 resource pool. Changing the DCN50 layout does not retarget a live
DCN50 register table. Other DCN60 ops that cast to DCN401/DCN42 keep
working because the DCN60 layout does not move.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. Both headers exist and
still inherit DCN50 from DCN401 and DCN60 from DCN42, which is the buggy
state. The bug was introduced in 7.3 by `7f7d7ea1fa515` and is still
present at 7.3.6.

**Step 6.2:** Record: Clean apply expected. The pre-change lines match
the checkout. No later local edit of these macros.

**Step 6.3:** Record: No other `PRE_GAM` fix under `dc/dpp/`. The 7.4
form of the header is not in this tree.

## Phase 7: Subsystem context

**Step 7.1:** Record: `drivers/gpu/drm/amd/display` — AMD display core.
Criticality: IMPORTANT for GC 13.0.1 / DCN 6.0 users, peripheral for
everyone else. Not core mm/vfs/net.

**Step 7.2:** Record: DCN6 support is new in 7.3 (one commit owns these
headers) and still actively fixed in drm-next 7.4. The bug is from the
initial DCN6 import, not from later churn.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. Users of
`AMDGPU_FAMILY_GC_13_0_1` (display version DCN 6.0). Other DCN
generations do not call this function through the mismatched layout.

**Step 8.2:** Record: Trigger is a plane update with `gamma_change`,
which is how input transfer functions are programmed. That includes
modeset and color-management updates. Not every frame. Not triggerable
as a memory-safety bug by an unprivileged user; it is hardware
misprogramming once the display driver runs that path.

**Step 8.3:** Record: Failure mode is incorrect display programming, not
an oops. Pre-gamma (degamma/regamma before scale) is not applied, and
the 2-bit alpha LUT register is written with a shift taken from a
histogram field. Wrong colors, broken HDR/sRGB transfer, and possible
alpha corruption. Severity: HIGH for DCN 6.0 display correctness, not
CRITICAL panic/security.

**Step 8.4:** Record: Benefit is high for that GPU: the input transfer
function starts hitting `CNVC_CFG0_PRE_GAM`. Risk is low: two headers,
DCN60 layout unchanged, DCN50 DPP not instantiated, no new API. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record:

For: real wrong-register bug on a GPU this tree supports; triggered from
the normal gamma path; fix is a layout alignment that preserves DCN60;
maintainer sign-off and `Tested-by`; already merged for 7.4; applies to
7.3.6 as-is; introducing commit is in this tree.

Against: no public user report; not a crash or CVE; DCN50’s struct
layout does change (no live DCN50 DPP user in this tree).

Unresolved: original lore thread body and any stable@ discussion were
not readable (403 / no SHA for `b4 dig`). The pull-request listing and
the yocto post-fix header were readable. That gap does not affect the
code-level conclusion.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. Offset math matches the macros;
   Dan Wheeler tested it; Alex Deucher merged it for 7.4.
2. Fixes a real bug that affects users? PASS. DCN60 gamma programming
   writes `ALPHA_2BIT_LUT01` instead of `PRE_GAM`.
3. Important issue? PASS. Broken input transfer function and a stray
   write to another DPP register on every gamma update for GC 13.0.1.
   Not a panic, but it is user-visible display failure on supported
   hardware.
4. Small and contained? PASS. Two display headers, inheritance only,
   DCN60 order unchanged.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. Buggy code is present and matches the
   pre-image.

**Step 9.3:** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport to this 7.3.6 tree. The hardware support shipped
in 7.3 with the bad cast, and the repair is the small layout alignment
that 7.4 already took.

## Verification

- [Phase 1] Parsed the supplied message: Fix subject; Reviewed-by Taimur
  Hassan; Tested-by Dan Wheeler; SOB Alvin Lee, Alex Hung, Alex Deucher.
  No Fixes, Cc stable, or Reported-by.
- [Phase 2] Read `dcn50_dpp.h`, `dcn60_dpp.h`, `dcn42_dpp.h`
  (`DPP_REG_VARIABLE_LIST_DCN42` adds 15 `uint32_t`s after DCN401,
  including `ALPHA_2BIT_LUT01`; `DPP_REG_FIELD_LIST_DCN42` adds 23
  `CM_HIST_*` fields). Confirmed current tree matches the pre-change
  diff.
- [Phase 2] Read `SRI_ARR` in `dcn60_resource.c` (designated:
  `REG_STRUCT[id].reg_name = ...`) and `TF_SF` in `dcn10_dpp.h`
  (designated `.field_name = ...`). Confirmed `DPP_REG_LIST_DCN60_RI`
  contains `SRI_ARR(PRE_GAM, ...)` and `SRI_ARR(ALPHA_2BIT_LUT01, ...)`.
- [Phase 3] `git blame` on both headers: `7f7d7ea1fa515`. `git merge-
  base --is-ancestor` is true. `git describe --contains` is `amd-drm-
  next-7.3-2026-08-06~67`. `git log --grep=PRE_GAM --
  drivers/gpu/drm/amd/display/dc/dpp/` returned nothing.
- [Phase 4] Web search: subject is in the 2026-09-10 amd-drm-next-7.4
  pull. Yocto `dcn60_dpp.h` shows the post-fix inheritance. Lore search
  URL returned 403. `b4 dig` not run: commit is not in HEAD and no SHA
  was given.
- [Phase 5] `dcn60_dpp.c:318` assigns `dpp50_set_pregam_state`.
  `dcn60_init.c:134` uses `dcn32_set_input_transfer_func`.
  `dcn32_hwseq.c:549-550` calls it. `dc_hw_sequencer.c:1476` gates on
  `gamma_change`. `dc_resource.c:267-268` maps `AMDGPU_FAMILY_GC_13_0_1`
  to `DCN_VERSION_6_0`.
- [Phase 5] Grep: `dpp50_construct` and
  `DPP_REG_LIST_SH_MASK_DCN50_COMMON` are unused outside the DCN50
  header/source. No DCN50 resource pool instantiates these registers.
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`. Buggy
  inheritance is still in the checkout.
- [Phase 8] Failure mode is a wrong DPP register write on gamma updates,
  not a crash. Severity HIGH for DCN 6.0 display correctness.
- UNVERIFIED: full lore review thread and any stable@ discussion (403 /
  no SHA). Not used as a reason to reject the patch.

**YES**

 drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h | 11 ++++++-----
 drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h |  7 ++-----
 2 files changed, 8 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h b/drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h
index efa76579dc9ba..7f5d3fa6bbeff 100644
--- a/drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h
+++ b/drivers/gpu/drm/amd/display/dc/dpp/dcn50/dcn50_dpp.h
@@ -11,28 +11,29 @@
 #include "dcn30/dcn30_dpp.h"
 #include "dcn32/dcn32_dpp.h"
 #include "dcn401/dcn401_dpp.h"
+#include "dcn42/dcn42_dpp.h"
 
 
 #define TO_DCN50_DPP(dpp)\
 	container_of(dpp, struct dcn50_dpp, base)
 
 #define DPP_REG_LIST_SH_MASK_DCN50_COMMON(mask_sh)\
-	DPP_REG_LIST_SH_MASK_DCN401_COMMON(mask_sh), \
+	DPP_REG_LIST_SH_MASK_DCN42_COMMON(mask_sh), \
 	TF_SF(CNVC_CFG0_PRE_GAM, PRE_GAM_MODE, mask_sh), \
 	TF_SF(CNVC_CFG0_PRE_GAM, PRE_DEGAM_SELECT, mask_sh), \
 	TF_SF(CNVC_CFG0_PRE_GAM, PRE_REGAM_SELECT, mask_sh)
 
 #define DPP_REG_FIELD_LIST_DCN50(type) \
-	DPP_REG_FIELD_LIST_DCN401(type); \
+	DPP_REG_FIELD_LIST_DCN42(type); \
 	type PRE_GAM_MODE; \
 	type PRE_REGAM_SELECT
 
 #define DPP_REG_VARIABLE_LIST_DCN50 \
-	DPP_REG_VARIABLE_LIST_DCN401; \
-	uint32_t PRE_GAM;
+	DPP_REG_VARIABLE_LIST_DCN42; \
+	uint32_t PRE_GAM
 
 struct dcn50_dpp_registers {
-	DPP_REG_VARIABLE_LIST_DCN50
+	DPP_REG_VARIABLE_LIST_DCN50;
 };
 
 struct dcn50_dpp_shift {
diff --git a/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h b/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h
index 96ff26a5ed65b..a0cc57e79ff78 100644
--- a/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h
+++ b/drivers/gpu/drm/amd/display/dc/dpp/dcn60/dcn60_dpp.h
@@ -414,9 +414,7 @@
 	TF_SF(CNVC_CFG0_CNVC_UPSP_CLAMP, UPSP_CLAMP_MIN, mask_sh)
 
 #define DPP_REG_FIELD_LIST_DCN60(type) \
-	DPP_REG_FIELD_LIST_DCN42(type); \
-	type PRE_GAM_MODE; \
-	type PRE_REGAM_SELECT; \
+	DPP_REG_FIELD_LIST_DCN50(type); \
 	type AUTOCAL_FRAC_MODE; \
 	type SCL_BLACK_COLOR_RGB_Y; \
 	type SCL_BLACK_COLOR_CBCR; \
@@ -448,8 +446,7 @@
 	type UPSP_CLAMP_MIN
 
 #define DPP_REG_VARIABLE_LIST_DCN60 \
-	DPP_REG_VARIABLE_LIST_DCN42; \
-	uint32_t PRE_GAM; \
+	DPP_REG_VARIABLE_LIST_DCN50; \
 	uint32_t SCL_BLACK_COLOR; \
 	uint32_t UPSP_MODE; \
 	uint32_t UPSP_V_COEF_P0; \
-- 
2.53.0

