Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875430;
	b=WwjyKmKmL5343/O1Hn8YJRW7s7Cd3YvE7Z6YPzNUsF/BwbPChpo0M9vi+XPMYO6f/3vg
	 lyYzrnFsZP2aB3nmczQ2SpuPv8HdSENFqlcbL1btBsTXHKLMq0gP+km3XDyZgeW9xrl+Q
	 ySNYuT1jl6GbuxisJd9iBZbd83vUcEucdQ3YaDk8NVxp0Q3h9s/ReIC53DDJIzrhV2QQj
	 /U66RIT/erfbXsv8q+mcfWEOjAHs1WnUq9/18FmCYFnbZLhEcWbPDv2P4ICy1eGwrJfjK
	 AU6W/qvAVyN3GpFoK7oN5s8kwINSGkncvzfWwDEoepRGRApeV7CJnvwSN2tHfvA8erA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UKhr6SN8KhqQr4nr/X9YGyi5ZWlKQUjSyJ8V3T00dPk=;
	b=tO2tXYunOXcHsCsvtznjDYj2w7tQ+xefcGwZL1zRC8T/i9psTFJ//U7ZEeuJfags2xZn
	 JE2ajL4FeviRua1sWfW18GLDRGzSFxDnd0wCP3B7takWNNWf1LN02mat68zjAGq6zPwEF
	 xDCbCmOVYKTy/U9fJTO+OI1gLMdz8d7lz93rpNzb+9Lvaun26Hcgd7oCE5wzcmI/CnRVu
	 ByNp8t/tCuYYURj57GohNRI0BeAuTg8fQYjG2JRWNC7qUHnPzSUZrrw+u20OQtQ6U5EK1
	 dhAKF7JTkbs95bLt1jzkbJQu168UuzNcU5VX3RrDthizE0UAPtugYLyuJaU8eN+UlkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErGRAAFG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A38461AC68E;
	Mon, 21 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErGRAAFG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7EFD1F000E4;
	Mon, 21 Dec 2026 17:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875430;
	bh=UKhr6SN8KhqQr4nr/X9YGyi5ZWlKQUjSyJ8V3T00dPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ErGRAAFGbX1CS7mKEw8MLlYHxgam9entL1CyChO9qSgb2kPdFk+N7cEjiIpZqwCfl
	 zKLS3qPppwuJGwV2ZkTBUR+F/UX/vjKK8GzqrblSZmlTzQGZQjEtUYAsPw2CLFqfaJ
	 wnL2TTBr6bTFSsoD/jUtOBQ6IkSryoR3F6sdIBuHcoPI4esCReEhYXYIG5WOhtc6O2
	 NLOIuiLKyfsad9ZwkfQfIC4E4lzEL5pT0AQBuSGlgNLWYZjF20cbPnk/Vyhk2g4/24
	 917BmWRejn/5GmshkslWsoxAK2//vKC4UI+suTKl7kRxr1CzUflBoFIGb96NQI2r1f
	 273da8lPsPwbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ilya Bakoulin <Ilya.Bakoulin@amd.com>,
	Dillon Varone <Dillon.Varone@amd.com>,
	Ivan Lipski <ivan.lipski@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Clear HUBPREQ_DEBUG_DB on DCN6
Date: Mon, 21 Dec 2026 12:08:51 -0500
Message-ID: <20261221171316.1184659-1216-sashal@kernel.org>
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

From: Ilya Bakoulin <Ilya.Bakoulin@amd.com>

[ Upstream commit f6ac1de928fa45214d703df15562b545ee068bcb ]

[Why/How]
Make sure the HUBPREQ_DEBUG_DB register is cleared to prevent underflow
in some instances.

Reviewed-by: Dillon Varone <Dillon.Varone@amd.com>
Signed-off-by: Ilya Bakoulin <Ilya.Bakoulin@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree. Linux 7.3.6
already has DCN 6.0 hubp programming, and `hubp60_program_deadline()`
never takes the display requestor out of DLG test mode. The result is
display underflow on that hardware. The fix is a two-line register clear
on the normal modeset path, matching what DCN 4.2 already does in this
tree.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amd/display] [Clear] [write `HUBPREQ_DEBUG_DB` to 0 on DCN6
so DLG test mode is off and the hub does not underflow].

**Step 1.2**
Record: Tags on the commit under review:
- Reviewed-by: Dillon Varone <Dillon.Varone@amd.com>
- Signed-off-by: Ilya Bakoulin <Ilya.Bakoulin@amd.com> (author)
- Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
- Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
- Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
- No Fixes:, Reported-by:, Cc: stable, or Link: tag (expected for this
  review).

The lore submission (`[PATCH 14/82]`, Message-ID
`20260818202139.4172592-15-IVAN.LIPSKI@amd.com`) carries the same
Reviewed-by and the two author/committer SOBs. Dan Wheeler’s Tested-by
is on the series cover reply, not on the individual patch mail. No
syzbot report.

**Step 1.3**
Record: [If `HUBPREQ_DEBUG_DB` is left non-zero, DLG stays in test mode
and the hub can underflow.] [Symptom: display underflow on DCN6,
described as happening “in some instances.”] [No kernel version named.]
[Root cause given by the author: the debug register is not cleared when
deadlines are programmed.]

**Step 1.4**
Record: This is an explicit hardware workaround, not a hidden cleanup.
The comment added by the patch is “Make sure DLG test mode is disabled.”

## Phase 2: Diff analysis

**Step 2.1**
Record: [One file,
`drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c`, +3 lines.]
[Function: `hubp60_program_deadline()`.] [Single-file surgical change.]

**Step 2.2**
Record: Before, the function started straight into DLG deadline
`REG_SET*` writes (`BLANK_OFFSET_0` and the rest). After, it first does
`REG_WRITE(HUBPREQ_DEBUG_DB, 0)`. Affected path: normal hubp deadline
programming, not an error path.

**Step 2.3**
Record: [Hardware workaround / missing register programming.] Every
older hubp that programs this register forces a known value before
deadlines: DCN2/DCN3.2/DCN4.01 write `1 << 8`, DCN4.2 writes `0` (“put
DLG in mission mode”). DCN6’s `hubp60_program_deadline()` was added
without that write. `hubp401_init`, which DCN6 uses as `.hubp_init`,
only calls `hubp_reset()` and does not touch the register.
`hubp401_vready_at_or_After_vsync()`, called just before the deadline
program, only updates `DCHUBP_CNTL`.

The DCN 6.0 header defines the register as one 32-bit field
(`HUBP0_HUBPREQ_DEBUG_DB__HUBPREQ_DEBUG_MASK` = `0xFFFFFFFF`) at
`regHUBP0_HUBPREQ_DEBUG_DB` = `0x0606`, and `HUBP_REG_LIST_DCN60_RI`
includes `SRI_ARR(HUBPREQ_DEBUG_DB, HUBP, id)`, so the write targets a
real mapped register. Writing 0 matches DCN4.2 in this tree. The author
of this patch is the same engineer who added the original DCN2 “disable
dlg test mode” write.

**Step 2.4**
Record: [Obviously correct and minimal.] [Regression risk is low: one
debug-register store of 0 at the start of an existing programming
function, same value DCN4.2 already uses. No lock, no API, no structure
change.]

## Phase 3: Git history

**Step 3.1**
Record: [The unfixed function was introduced by `7f7d7ea1fa515`
(“drm/amd/display: Add new sources for DCN6”, Aurabindo Pillai,
2026-07-22, committed 2026-08-06).] `git blame` attributes every line of
`hubp60_program_deadline()` to that commit. It is an ancestor of HEAD.
Linux 7.3 was tagged 2026-10-18 (`c03c1a14507d`), so the bug has been in
this series since DCN6 landed.

**Step 3.2**
Record: No Fixes: tag. The omission is the missing mission-mode write
when `dcn60_hubp.c` was added. Not applicable as a SHA lookup.

**Step 3.3**
Record: [Only two commits touch this file in this tree: `7f7d7ea1fa515`
(add DCN6 sources) and `419514832589` (color manager / MCM blend LUT).]
[No prerequisite refactor.] [On the mailing list this was patch 14/82 of
the weekly “DC Patches August 17, 2026” dump. The hunk stands alone; the
surrounding lines in v7.3.6 match the patch context exactly.]

**Step 3.4**
Record: [Ilya Bakoulin is a long-time AMD display author. `git blame` on
`dcn20_hubp.c` shows he wrote the DCN2 `HUBPREQ_DEBUG_DB` disable (`1 <<
8`, comment “disable_dlg_test_mode”) in 2019. Dillon Varone reviewed
this patch. Alex Deucher committed the series.]

**Step 3.5**
Record: [No dependent commit. `REG_WRITE`, `hubp2`, and the
`HUBPREQ_DEBUG_DB` register member already exist. The patch applies as a
standalone addition.]

## Phase 4: Mailing list

**Step 4.1**
Record: [https://lore.kernel.org/amd-
gfx/20260818202139.4172592-15-IVAN.LIPSKI@amd.com/] [Single revision; no
v2.] [No replies on the patch itself, no NAK.] [Series-level Tested-by
from Dan Wheeler, not a per-patch stable nomination.]

`b4 dig -c` was not usable: the commit is not in this checkout, so there
is no local SHA. Lore search by subject found the submission. The series
was pulled for 7.4 (Dave Airlie’s drm pull, and Alex Deucher’s amdgpu
drm-next-7.4 pull both index this subject). Nothing later on amd-gfx
changes the DCN6 value.

**Step 4.2**
Record: [Cc list is the AMD display set: Harry Wentland, Leo Li,
Aurabindo Pillai, Roman Li, Wayne Lin, Tom Chung, Fangzhi Zuo, Dan
Wheeler, Ray Wu, Ivan Lipski, Alex Hung, plus the author and reviewer.
Sent to amd-gfx.]

**Step 4.3**
Record: [No separate bug report, syzbot, or bugzilla link. The failure
mode is stated by the display owner: underflow when the debug register
is not cleared. Dan Wheeler tested the whole 82-patch series on Ubuntu
26.04, GNOME Wayland (https://lore.kernel.org/amd-gfx/DS0PR12MB6534685A9
3A8792C41ED2FE39CA02@DS0PR12MB6534.namprd12.prod.outlook.com/).]

**Step 4.4**
Record: [Part of a weekly DC batch. This patch does not depend on the
other 81. No follow-up that replaces the `0` write.]

**Step 4.5**
Record: [No stable-list discussion of this DCN6 change. Stable hits for
`HUBPREQ_DEBUG_DB` are older, unrelated patches (seamless boot, hubp
cache reset on power-gating).]

## Phase 5: Call chain

**Step 5.1**
Record: [`hubp60_program_deadline()` only. It is static and called from
`hubp60_setup()`.]

**Step 5.2**
Record: [`hubp60_setup` is `.hubp_setup2` on `dcn60_hubp_funcs`. Callers
of `hubp_setup2`: `dcn50_update_dchubp_dpp()` and
`dcn50_update_dchubp_dpp_sequence()` (via `hwss_add_hubp_setup2` →
`hwss_hubp_setup2`). DCN6’s hwseq table sets `.update_dchubp_dpp =
dcn50_update_dchubp_dpp` and `.update_dchubp_dpp_sequence =
dcn50_update_dchubp_dpp_sequence`. `dcn401_program_pipe()`, which DCN6
uses as `.program_pipe`, calls `dc->hwss.update_dchubp_dpp()` on plane
updates. Trigger flag: `pipe_ctx->update_flags.bits.hubp_rq_dlg_ttu`.
Context: display commit / modeset, not interrupt context.]

**Step 5.3**
Record: [`hubp60_setup` calls `hubp401_vready_at_or_After_vsync`,
`hubp401_program_requestor`, then `hubp60_program_deadline`. The
deadline function writes DLG/TTU hubp registers through `REG_SET` /
`REG_WRITE`.]

**Step 5.4**
Record: [Userspace DRM atomic commit → `dcn60_apply_ctx_to_hw` /
`dcn50_program_front_end_for_ctx` → block sequence →
`dcn401_program_pipe` → `dcn50_update_dchubp_dpp` → `hubp60_setup` →
`hubp60_program_deadline`. Reachable from ordinary display use on
`AMDGPU_FAMILY_GC_13_0_1` (`DCN_VERSION_6_0` in `dc_resource.c`).]

**Step 5.5**
Record: [The same mission-mode write already exists for DCN4.01
(`dcn401_hubp.c`, value `1 << 8`) and DCN4.2 (`dcn42_hubp.c`, value
`0`). DCN5 uses `hubp401_setup`, so it gets the DCN4.01 write. DCN6 is
the generation that dropped it.]

## Phase 6: This tree

**Step 6.1**
Record: [Yes. `git describe HEAD` is `v7.3.6` (Makefile `VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`).
`drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c` exists.
`hubp60_program_deadline()` starts at line 21 and does not write
`HUBPREQ_DEBUG_DB`. Bug introduced with DCN6 on 2026-08-06, before Linux
7.3.]

**Step 6.2**
Record: [Clean apply. The patch context (`struct dcn20_hubp *hubp2 =
TO_DCN20_HUBP(hubp);` then the `BLANK_OFFSET_0` `REG_SET_2`) matches
this file at lines 26–31. No later churn inside the function.]

**Step 6.3**
Record: [No other fix for this register in `dcn60_hubp.c`. `git log
--grep='Clear HUBPREQ_DEBUG_DB' --
drivers/gpu/drm/amd/display/dc/hubp/dcn60/` is empty.]

## Phase 7: Subsystem

**Step 7.1**
Record: [DRM AMD display, DCN 6.0 hubp. Criticality: IMPORTANT for users
of that GPU, peripheral relative to the whole kernel. Display underflow
is a functional failure of the screen.]

**Step 7.2**
Record: [DCN6 is new in this series (one follow-up commit after the
initial import) and actively developed upstream. The missing write is an
omission from the initial import, which is why 7.3.y still has it.]

## Phase 8: Impact and risk

**Step 8.1**
Record: [Driver-specific: AMD GPUs that select `DCN_VERSION_6_0`
(`AMDGPU_FAMILY_GC_13_0_1`). CONFIG_DRM_AMD_DC / the amdgpu display
path.]

**Step 8.2**
Record: [Runs whenever hubp DLG/TTU deadlines are programmed
(`hubp_rq_dlg_ttu`), which is a normal modeset and plane-update path.
Not a privilege boundary. The author limits the underflow to “some
instances,” consistent with a debug register whose reset value or
leftover contents is not always the bad value.]

**Step 8.3**
Record: [Display underflow: visible corruption, flicker, or dropped
frames on the pipe. The driver already has underflow status/clear
helpers (`hubp_clear_underflow`, `did_underflow_occur`). Severity: HIGH
for affected machines. It is not a kernel oops or filesystem
corruption.]

**Step 8.4**
Record: [Benefit: high for DCN6 display users; the screen can underflow
without it. Risk: very low, three lines, one register write of a value
already used on DCN4.2. Benefit outweighs risk.]

## Phase 9: Synthesis

**Step 9.1**
For backporting:
- Real, user-visible display bug on hardware this tree already supports.
- Same programming DCN4.2 already does, written by the engineer who owns
  this register sequence.
- Reviewed by Dillon Varone; the weekly series was tested by Dan
  Wheeler.
- Three lines, no new API, context matches v7.3.6, register offset is
  present (`0x0606`).
- Reachable from normal atomic commits.

Against:
- No public bug tracker or syzbot report; the failure is “in some
  instances,” not every frame.
- It shipped inside an 82-patch DC dump, but the change itself has no
  dependency on the rest.
- Underflow is visual, not a panic.

Unresolved: the public register header does not document which bit is
“DLG test mode” on DCN6 (the field mask is the whole register). The
value `0` is taken from the author’s patch and from the DCN4.2 precedent
in this tree, not from a bitfield comment in `dcn_6_0_0_sh_mask.h`.

**Step 9.2**
1. Obviously correct and tested? PASS. Matches the existing DCN4.2
   mission-mode write; series tested by AMD display validation; reviewer
   is an AMD display engineer.
2. Fixes a real bug that affects users? PASS. DCN6 hubp never clears
   `HUBPREQ_DEBUG_DB`; the author states that leaves DLG test mode
   enabled and can underflow.
3. Important issue? PASS. Display underflow on a supported GPU. Severity
   HIGH (functional display failure), not a crash.
4. Small and contained? PASS. +3 lines, one function, one file.
5. No new features or APIs? PASS. Forces an existing debug register to
   the mission-mode value.
6. Can apply to the local tree? PASS. Buggy function and register are
   present; hunk context matches.

**Step 9.3**
Record: [Hardware workaround for existing DCN6 display hardware. The
driver and the register are already in this tree; only the missing clear
is new.]

**Step 9.4**
v7.3.6 contains the DCN6 hubp and the bug. The fix is the same class of
display-register programming stable already carries for earlier DCN
generations, it is self-contained, and it applies cleanly here.

Verification:
- [Phase 1] Parsed the provided commit message: Reviewed-by Dillon
  Varone, Tested-by Dan Wheeler, SOBs from Bakoulin, Lipski, Deucher. No
  Fixes: or Cc: stable.
- [Phase 1] Lore raw patch
  `20260818202139.4172592-15-IVAN.LIPSKI@amd.com` matches the diff (3
  lines, `REG_WRITE(HUBPREQ_DEBUG_DB, 0)` in `hubp60_program_deadline`).
- [Phase 2] Local file lines 21–48: `hubp60_program_deadline()` does not
  write `HUBPREQ_DEBUG_DB` before `BLANK_OFFSET_0`.
- [Phase 2] Sibling writes: `dcn401_hubp.c:329` writes `1 << 8`;
  `dcn42_hubp.c:164` writes `0`; `dcn20_hubp.c:178` writes `1 << 8` with
  the “disable_dlg_test_mode” comment.
- [Phase 2] `dcn60_hubp.c:435` sets `.hubp_init = hubp401_init`;
  `hubp401_init` only calls `hubp_reset()`, which does not touch the
  register.
- [Phase 2] `dcn_6_0_0_offset.h`: `regHUBP0_HUBPREQ_DEBUG_DB` =
  `0x0606`. Mask is the full 32-bit debug field. `dcn60_resource.h`
  lists the register.
- [Phase 3] `git describe HEAD` = `v7.3.6`. `git blame` of the function
  is entirely `7f7d7ea1fa515` (2026-08-06). `git merge-base --is-
  ancestor 7f7d7ea1fa515 HEAD` succeeded. Linux 7.3 tag is 2026-10-18.
- [Phase 3] `git log --oneline --
  drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c` shows only the
  import and one later color-manager commit. No clear of this register.
- [Phase 3] `git blame` of `dcn20_hubp.c` line 178 is Ilya Bakoulin,
  2019.
- [Phase 4] Lore thread has no reply on patch 14. Dan Wheeler’s cover
  reply gives Tested-by for the series on Ubuntu 26.04 / GNOME Wayland.
  No later amd-gfx patch changes the DCN6 value. No stable-list thread
  for this subject.
- [Phase 4] `b4 dig -c` not run: commit is not in this tree, so there is
  no local SHA. Lore subject search was used instead.
- [Phase 5] `dcn60_init.c` sets `.update_dchubp_dpp =
  dcn50_update_dchubp_dpp` and `.program_pipe = dcn401_program_pipe`.
  `dcn401_program_pipe` calls `dc->hwss.update_dchubp_dpp`.
  `dcn50_update_dchubp_dpp` calls `hubp_setup2` when `hubp_rq_dlg_ttu`
  is set. `dcn60_hubp.c` sets `.hubp_setup2 = hubp60_setup`, which calls
  `hubp60_program_deadline`.
- [Phase 6] `AMDGPU_FAMILY_GC_13_0_1` maps to `DCN_VERSION_6_0` in
  `dc_resource.c` and creates the DCN6 resource pool.
- [Phase 8] Failure mode is display underflow as stated by the author.
  No stack trace or oops was found, and none is claimed.
- UNVERIFIED: Which exact silicon stepping leaves `HUBPREQ_DEBUG_DB`
  non-zero, and how often underflow is visible. The patch text is the
  only source for “some instances.” That does not change the decision:
  the missing write is real, the register exists, and the fix matches
  the programming already used for DCN4.2.

**YES**

 drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c b/drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c
index d22fe26aae623..01b6b3ed5a998 100644
--- a/drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c
+++ b/drivers/gpu/drm/amd/display/dc/hubp/dcn60/dcn60_hubp.c
@@ -25,6 +25,9 @@ static void hubp60_program_deadline(
 {
 	struct dcn20_hubp *hubp2 = TO_DCN20_HUBP(hubp);
 
+	/* Make sure DLG test mode is disabled */
+	REG_WRITE(HUBPREQ_DEBUG_DB, 0);
+
 	/* DLG - Per hubp */
 	REG_SET_2(BLANK_OFFSET_0, 0,
 		REFCYC_H_BLANK_END, dlg_attr->refcyc_h_blank_end,
-- 
2.53.0

