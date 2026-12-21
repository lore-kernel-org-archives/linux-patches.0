Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875023;
	b=FfaboFMFivfx0MxfKUJ9MFqwdw/fRX4rRsJhUcB+OKTWTT6v4FQUTzCifNrzkGkbu2GA
	 fnPm7AaM6e6GK+01UffnauifOzLB4KcGE8pVyE1oQyQXlUBA3vvAxRciVsOVy+GR9O6eI
	 jn3OXwxtfutc1a782KaUwh/7qyBgT4gC+4uguy/X7wK6DCCMKV4rUiZb4jKkEeyiD85XG
	 URV0hto1PZJk6SMpxmEkzpMO8w9+fmTNm01oRXkTmFy0DROjPdXFhLyoDSZwaQr+Eyqee
	 q/KbAqs0Q/j5EkP/qQqovJ4Uq5I+v3LmMBhKoA/Uar5LNHYkztUmFQ7bfj1lOxKaKUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5z/1M8svulRF8ZRTzvz54Y8/jnapzP0iopG/8t1CGLw=;
	b=O7rPyttzWhF6kr3i4fA5/gi/0urxLVg27s+jDV+Wt5m6uikYsZUwLZcyCUk8e4PvOHYF
	 LADNm1rhCv05HZjBajylw07ff3HHeX7vDANtc4hc6ag3iQsSrsFSEqw5LFZpZhcbgxcMl
	 ol0pybxYWGNpL3bplmKEJd7dOuM9t1iJY+W9C8jkX4X4eCVZNTbGCNUIoOJlKyvLP12Mp
	 ztWVshPCflcnERJ3eJn1LLyPN6mQtbJpnQLZdvIu7nLQD+ujg3PqrnJ2MBfOkKlcP0Dnp
	 y5DcqXbDeUByj4RgNZ4Yi14vePk47fsp5nh8ldz7Njvc25C340CkIqEXqYnv/VEs5uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRI1xDM9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04E786087934;
	Mon, 21 Dec 2026 17:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oRI1xDM9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FE7D1F008B5;
	Mon, 21 Dec 2026 17:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875022;
	bh=5z/1M8svulRF8ZRTzvz54Y8/jnapzP0iopG/8t1CGLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oRI1xDM93oD8NmD+l8Fypfs7yOfxuYg1iKuJv/yJDBkcAW8bRorTPbK9Qvd0kzbuC
	 6xgMQkQcyqHXzWABbDP9z9fl1ei08BPjQyoXdWnzaAfLu9roJV5g77jJ0v62NCuiHB
	 jQflcMaINJQLPwEaB+vj6Woq85uWmFemrKmA0i4JBWSP4sDDfJYsmDVsJEPXyP07TI
	 FBzU7v13RqCEYg21NuVdK/qKndFHoQkQl6JRKK6GBnWnsPpj2uU7p8Kp9/4IfgXjtL
	 dl70amyDmXTm1Wp8pzdFrWVclI/XScfieVuY61BWPONpC0W9I+o4CQig5fJVt4cAqp
	 yM0G5dGwgiPSA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tomasz Siemek <tomasz.siemek@amd.com>,
	Alvin Lee <alvin.lee2@amd.com>,
	James Lin <pinglei.lin@amd.com>,
	Daniel Wheeler <daniel.wheeler@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Use mpcc_id instead of hubp instance
Date: Mon, 21 Dec 2026 12:05:12 -0500
Message-ID: <20261221171316.1184659-997-sashal@kernel.org>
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

From: Tomasz Siemek <tomasz.siemek@amd.com>

[ Upstream commit 8e4670efd6dd231967bcf19e52efc31c5b7c7d4f ]

[why]
Hubp pointer is not initialized for older asics.

[how]
Use mpcc_id field from plane resources instead of instance number
by dereferencing hupb pointer.

Reviewed-by: Alvin Lee <alvin.lee2@amd.com>
Signed-off-by: Tomasz Siemek <tomasz.siemek@amd.com>
Signed-off-by: James Lin <pinglei.lin@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is **v7.3.6**. This commit stops a NULL dereference
of `plane_res.hubp` when the MPCC id is filled in, which is the crash on
DCE (Vega and older) introduced by refactors already in this tree. It
should be backported here.

## Phase 1: Commit message

**Record:** [drm/amd/display] [Use] Replace `hubp->inst` with
`plane_res.mpcc_inst` because the HUBP pointer is not initialized on
older ASICs.

Tags present: `Reviewed-by: Alvin Lee`, `Signed-off-by: Tomasz Siemek`,
`Signed-off-by: James Lin`, `Tested-by: Daniel Wheeler`, `Signed-off-by:
Alex Deucher`. No `Fixes:`, no `Reported-by:`, no `Cc: stable`, no
`Link:`. Absence of those tags is expected for this review.

The body says the HUBP pointer is not initialized on older ASICs, so
reading `hubp->inst` is invalid. The fix reads `mpcc_inst` from plane
resources instead. No stack trace is in the message itself.

This is a bug fix written without the word “fix”: it removes a pointer
dereference that faults when `hubp` is NULL.

## Phase 2: Diff

**Record:** One file,
`drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c`. Six assignments
change, no other logic. Functions: `hwss_build_fast_sequence` (gamut
remap and output transfer function), `hwss_add_dpp_program_gamut_remap`,
`hwss_add_dpp_set_output_transfer_func`,
`hwss_set_output_transfer_func`, `hwss_program_gamut_remap`. Surgical,
single-file.

Before, those helpers set `mpcc_id` from `plane_res.hubp->inst`. After,
they set it from `plane_res.mpcc_inst`. In this tree,
`hwss_set_output_transfer_func` already has Timur Kristóf’s NULL check
(`hubp ? hubp->inst : 0`); the patch replaces that with `mpcc_inst`. The
visual-confirm and MPC memory-power lines in `hwss_build_fast_sequence`
still dereference `hubp->inst` and are not part of this commit.

**Bug class:** NULL pointer dereference. `struct plane_resource` has
both `struct hubp *hubp` and `uint8_t mpcc_inst`. DCE pipes never own a
HUBP. The same file already uses `mpcc_inst` for the input transfer
function and `dc_stream_set_gamut_remap`.

**Fix quality:** The substitution matches the field the neighboring code
already trusts. On DCN, pipe acquire stores `mpcc_inst` from
`dpps[pipe]->inst`, and hubp/dpp objects for that slot are constructed
with the same instance, so the value does not change when `hubp` is non-
NULL. On DCE, `dc_state` is `kvzalloc`’d and DCE resource setup never
writes `mpcc_inst`, so it stays 0. `dce110_set_output_transfer_func` and
DCE `program_gamut_remap` do not read `mpcc_id`. Regression risk is low.
The patch is not a new API or a feature.

## Phase 3: Git history

**Record:** The bad reads were introduced in this tree by Tomasz Siemek:

- `d5622bd3a7f81` “Refactor DPP_PROGRAM_GAMUT_REMAP to drop pipe_ctx
  param” (2026-07-07) — gamut helpers and `hwss_program_gamut_remap`
- `6bfca938471b1` “Refactor DPP_SET_OUTPUT_TRANSFER_FUNC to drop
  pipe_ctx” (2026-07-07) — output-TF helpers
- `86507b581fb74` “Use current mpc pipe in set output transfer func”
  (2026-07-15) — fast-sequence output TF

All three are ancestors of HEAD. There is no `Fixes:` tag to follow.

`6411a35690453` “Fix crash in hwss_set_output_transfer_func()” (Timur
Kristóf, 2026-08-03) is also in this tree. It only NULL-checks that one
function and documents the failure: `plane_res.hubp` is NULL on all DCE
hardware, and the dereference oopses Vega and older GPUs. It names
`6bfca938471b` as the commit that introduced it.

Recent history of this file is the block-sequence refactor by the same
author. This commit is a standalone follow-up to that refactor, not
patch N of a series that must be applied together. `mpcc_inst` already
exists and is already written on DCN pipe acquire (`dc_resource.c`) and
DCN hwseq init. No missing prerequisite.

Tomasz Siemek authored the refactor that introduced the bug and this
follow-up. Alvin Lee reviewed it. Alex Deucher is the amdgpu maintainer
who committed it.

## Phase 4: Mailing list

**Record:** The commit is not in this checkout, so `b4 dig -c <sha>`
cannot be run. Lore search returned HTTP 403.

Web search places the subject in the September 2026 amdgpu `drm-
next-7.4` pull, in a Tomasz Siemek display series. Surrounding refactors
from that series (`HUBP_WAIT_FOR_DCC_META_PROP`,
`DPP_SET_INPUT_TRANSFER_FUNC`) are already in v7.3.6; this one is not.

A related patch, “[PATCH] drm/amd/display: avoid NULL hubp deref when
filling mpcc_id on DCE” (Honglei Huang, 2026-08-05, dri-devel), reports
the same bug with a trace:

- `BUG: kernel NULL pointer dereference, address: 0000000000000088`
- RIP `hwss_set_output_transfer_func`
- Call chain: `dce110_program_front_end_for_pipe` →
  `dce110_apply_ctx_for_surface` → `commit_planes_for_stream` → atomic
  commit, triggered by `plymouthd` on the first modeset of a Vega20
  (DCE)
- “HUBP only exists on DCN. On DCE, `pipe_ctx->plane_res.hubp` stays
  NULL.”
- “DCE never uses `mpcc_id`, so 0 is fine. On DCN the MPCC id matches
  the HUBP instance.”

That patch NULL-checks every `mpcc_id` assignment, including visual
confirm and MPC power-on, which this commit leaves alone. No NAK of the
Tomasz change showed up in what could be fetched. Stable-list discussion
was not found (lore 403). **UNVERIFIED:** the full review thread of the
Tomasz submission itself.

## Phase 5: Call paths

**Record:** Modified functions are the six above. No new functions.

Callers in this tree:

- `hwss_set_output_transfer_func`: `dce110_hwseq.c` (front-end program,
  the oops path), `dce60_hwseq.c`, `dcn10_hwseq.c`,
  `dcn20_program_pipe`, `dcn401_hwseq.c`. Userspace modeset and plane
  commits reach this through `amdgpu_dm_atomic_commit_tail`.
- `hwss_program_gamut_remap`: `dcn10`, `dcn20`, and `dcn50` plane
  programming only. Those functions already use `hubp` before the call,
  so `hubp` is non-NULL there. DCE programs gamut through its own
  callback and does not call this wrapper. The userspace gamut path in
  `dc.c` (`dc_stream_set_gamut_remap`) already passes `mpcc_inst`.
- `hwss_build_fast_sequence`: only `commit_planes_for_stream_fast`. That
  runs only when `enable_legacy_fast_update` is false. Every `dce*`
  resource file sets that flag true, so DCE does not enter it. DCN30 and
  later do.
- `hwss_add_dpp_program_gamut_remap`: only
  `commit_planes_do_stream_update_sequence`, and only if
  `dc->debug.enable_block_sequence_programming` is set. Nothing in the
  tree sets that flag; `struct dc` is `kvzalloc`’d, so it stays false.
- `hwss_add_dpp_set_output_transfer_func`: `dcn401` only.

DCE `dce110_set_output_transfer_func` uses `xfm` and `stream` only.
DCN30’s output TF and gamut remap do pass `mpcc_id` into the MPC. On DCN
that id is the DPP instance either way.

No second copy of this bug pattern was searched outside this file beyond
the sites the diff and Honglei’s patch already name. Visual confirm and
MPC mem-power in `hwss_build_fast_sequence` still use `hubp->inst`.

## Phase 6: This tree

**Record:** `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The pre-change lines are present and
still read `hubp->inst`, including the ternary at
`hwss_set_output_transfer_func`. The bug was introduced in the 7.3 cycle
(July 2026 refactors). The fix landed in the 7.4 drm-next pull and is
not in this checkout (`git log --grep` on this file is empty).

The minus side of the diff matches this file, including the ternary that
`6411a35690453` added, so it should apply cleanly. No other fix of the
remaining sites is in the file.

## Phase 7: Subsystem

**Record:** AMD display core (`drivers/gpu/drm/amd/display`), inside
amdgpu. Importance is driver-specific but high: it is the modeset path
for every AMD GPU this driver supports, including Vega and older DCE
parts. The file is under active refactor in this release; the bug is a
product of that refactor, not of ancient code.

## Phase 8: Impact and risk

**Record:** Affected users are AMD GPU owners, specifically DCE (Vega
and older) for the NULL deref, and all DCN parts for the id source.
Trigger for the reported oops is the first modeset (`plymouthd` / fbdev
restore), which is every boot on those machines. An unprivileged user
can also commit a modeset through DRM if they can open the device; the
reported trigger is the boot-time client.

Failure mode if `hubp` is dereferenced: kernel NULL-pointer oops in the
display commit path. Severity CRITICAL. In v7.3.6 the one function in
that oops trace is already guarded. The other assignments this commit
changes are the same bug in helpers that DCE’s default fast-update and
gamut paths do not call. DCN callers have a real HUBP, and `hubp->inst`
equals `mpcc_inst` because both objects are created with the same pipe
instance and acquire copies `dpp->inst` into `mpcc_inst`.

Benefit: closes the remaining unchecked `hubp->inst` reads from the
refactor, and replaces the one-site “use 0” workaround with the field
that is already 0 on DCE and already the MPCC id on DCN. Risk: very low.
Six lines, one file, no locking, no API, no behavior change on the paths
that run today. Benefit outweighs risk.

## Phase 9: Decision

For backporting: the NULL deref is real and oopses older AMD GPUs; the
introducing commits are in v7.3.6; the fix is the upstream change,
reviewed and tested at AMD; it is six lines and matches code already in
this file; on DCE `mpcc_inst` is 0 and ignored, which is what the in-
tree workaround already does; on DCN the two ids are the same instance.

Against: `6411a35690453` already stops the reported `plymouthd` oops in
`hwss_set_output_transfer_func`. DCE does not call
`hwss_build_fast_sequence` (`enable_legacy_fast_update` is true).
`hwss_program_gamut_remap` is only called from DCN paths that already
require `hubp`. Block-sequence helpers are behind a debug flag that
stays false. Visual confirm and MPC power-on in the fast sequence still
dereference `hubp`.

That partial mitigation does not make the rest of the refactor safe, and
it does not make this patch wrong. The patch is the small, tested
correction for every site it touches, and it applies to this tree as
written.

Stable rules:

1. Obviously correct and tested: PASS. Field swap to a value this file
   already uses; AMD `Tested-by` and maintainer sign-off. On DCN, hubp
   and dpp for a pipe index are constructed with the same `inst`.
2. Fixes a real bug: PASS. NULL deref of `hubp` on DCE, with an oops
   trace on modeset. Introducing commits are in this tree.
3. Important: PASS. Kernel oops during display commit. CRITICAL for the
   unguarded sites; the one reported site is already guarded, and this
   commit is still the complete form of that fix.
4. Small and contained: PASS. Six lines, one file.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. Current lines match the diff, including
   the existing ternary.

Not a device-id, quirk, DT, build, or documentation exception. It is a
straight crash fix.

## Verification

- [Phase 1] Parsed subject and body: HUBP pointer uninitialized on older
  ASICs; use `mpcc_inst`. Tags: Reviewed-by Alvin Lee, Tested-by Daniel
  Wheeler, SOB Tomasz Siemek, James Lin, Alex Deucher. No
  Fixes/Reported-by/Cc stable/Link.
- [Phase 2] Diff vs tree: six `hubp->inst` → `mpcc_inst` assignments in
  `dc_hw_sequencer.c`. Tree still has those reads at lines 1522, 1567,
  2295, 2341, 2358–2359, 4331. `mpcc_inst` is `struct plane_resource` in
  `core_types.h`. Input TF at line 1489 and `dc_stream_set_gamut_remap`
  already use `mpcc_inst`.
- [Phase 2] DCE consumers ignore `mpcc_id`:
  `dce110_set_output_transfer_func` uses only `xfm` and `stream`; DCE
  `program_gamut_remap` uses `xfm` and `stream`.
- [Phase 3] `git blame`: gamut reads from `d5622bd3a7f81`, output-TF
  reads from `6bfca938471b1` and `86507b581fb74`, ternary from
  `6411a35690453`. `git merge-base --is-ancestor` confirms all four are
  in HEAD.
- [Phase 3] `git show 6411a35690453`: DCE `hubp` NULL, oops on Vega and
  older, fixes `6bfca938471b`, one function only.
- [Phase 3] `git log --grep='mpcc_id instead of hubp'` on this file:
  empty. Author’s other commits on the file are the refactors, not this
  fix.
- [Phase 4] Web search: subject is in the Sept 2026 `drm-next-7.4`
  amdgpu pull. Honglei Huang’s dri-devel patch (2026-08-05) has the
  Vega20 NULL-deref oops at `hubp->inst` offset 0x88 during first
  modeset. Lore fetch returned 403. `b4 dig` not run: commit is not in
  this repo, so there is no local sha.
- [Phase 5] Callers grepped: DCE calls `hwss_set_output_transfer_func`
  from `dce110` and `dce60`. `hwss_program_gamut_remap` callers are
  dcn10/20/50 only. `hwss_build_fast_sequence` only from
  `commit_planes_for_stream_fast`, gated on
  `!enable_legacy_fast_update`. All `dce*` resource files set
  `enable_legacy_fast_update = true`.
  `enable_block_sequence_programming` has no assignment in the tree.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7/3/6. Buggy lines present.
  `dc_state_create` uses `kvzalloc_obj`, so untouched `mpcc_inst` is 0.
  DCE110 underlay setup sets `mi`/`xfm` and never `hubp` or `mpcc_inst`.
  DCN acquire sets `hubp = pool->hubps[pipe_idx]` and `mpcc_inst =
  dpps[pipe_idx]->inst`. `dcn10_resource.c` creates `hubps[j]` and
  `dpps[j]` with the same instance `i`.
- [Phase 8] Failure mode from the in-tree commit message and the Honglei
  trace: NULL deref → oops on modeset. Severity CRITICAL. Residual sites
  this commit does not touch: visual confirm and MPC mem-power in
  `hwss_build_fast_sequence` (lines 1577 and 1583).
- UNVERIFIED: the Tomasz patch’s own lore thread and any stable-list
  discussion (lore 403, no local sha for `b4 dig`). Not used for the
  verdict. The code, the introducing commits, and the oops report were
  verified locally or from the fetched dri-devel patch.

**YES**

 .../gpu/drm/amd/display/dc/core/dc_hw_sequencer.c   | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
index c98055364b8ea..c567b393a3f0d 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_hw_sequencer.c
@@ -1519,7 +1519,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 					params->dpp = current_mpc_pipe->plane_res.dpp;
 					params->mpc = dc->res_pool->mpc;
 					params->xfm = current_mpc_pipe->plane_res.xfm;
-					params->mpcc_id = current_mpc_pipe->plane_res.hubp->inst;
+					params->mpcc_id = current_mpc_pipe->plane_res.mpcc_inst;
 					params->plane = current_mpc_pipe->plane_state;
 					params->stream = current_mpc_pipe->stream;
 					params->is_top_pipe = current_mpc_pipe->top_pipe == NULL;
@@ -1564,7 +1564,7 @@ void hwss_build_fast_sequence(struct dc *dc,
 				otf_params->dpp = current_mpc_pipe->plane_res.dpp;
 				otf_params->xfm = current_mpc_pipe->plane_res.xfm;
 				otf_params->mpc = dc->res_pool->mpc;
-				otf_params->mpcc_id = current_mpc_pipe->plane_res.hubp->inst;
+				otf_params->mpcc_id = current_mpc_pipe->plane_res.mpcc_inst;
 				otf_params->is_top_pipe = resource_is_pipe_type(current_mpc_pipe, OPP_HEAD);
 				otf_params->stream = current_mpc_pipe->stream;
 				block_sequence[*num_steps].func = DPP_SET_OUTPUT_TRANSFER_FUNC;
@@ -2292,7 +2292,7 @@ void hwss_add_dpp_program_gamut_remap(struct block_sequence_state *seq_state,
 		params->xfm = pipe_ctx->plane_res.xfm;
 		params->dpp = pipe_ctx->plane_res.dpp;
 		params->mpc = pipe_ctx->stream->ctx->dc->res_pool->mpc;
-		params->mpcc_id = pipe_ctx->plane_res.hubp->inst;
+		params->mpcc_id = pipe_ctx->plane_res.mpcc_inst;
 		params->plane = pipe_ctx->plane_state;
 		params->stream = pipe_ctx->stream;
 		params->is_top_pipe = pipe_ctx->top_pipe == NULL;
@@ -2338,7 +2338,7 @@ void hwss_add_dpp_set_output_transfer_func(struct block_sequence_state *seq_stat
 			.xfm = pipe_ctx->plane_res.xfm,
 			.dpp = pipe_ctx->plane_res.dpp,
 			.mpc = dc->res_pool->mpc,
-			.mpcc_id = pipe_ctx->plane_res.hubp->inst,
+			.mpcc_id = pipe_ctx->plane_res.mpcc_inst,
 			.is_top_pipe = resource_is_pipe_type(pipe_ctx, OPP_HEAD),
 			.stream = pipe_ctx->stream,
 		};
@@ -2355,8 +2355,7 @@ void hwss_set_output_transfer_func(struct dc *dc, struct pipe_ctx *pipe_ctx)
 				.xfm = pipe_ctx->plane_res.xfm,
 				.dpp = pipe_ctx->plane_res.dpp,
 				.mpc = dc->res_pool->mpc,
-				.mpcc_id = pipe_ctx->plane_res.hubp ?
-						pipe_ctx->plane_res.hubp->inst : 0,
+				.mpcc_id = pipe_ctx->plane_res.mpcc_inst,
 				.is_top_pipe = resource_is_pipe_type(pipe_ctx, OPP_HEAD),
 				.stream = pipe_ctx->stream,
 			}
@@ -4328,7 +4327,7 @@ void hwss_program_gamut_remap(struct pipe_ctx *pipe_ctx)
 			.xfm = pipe_ctx->plane_res.xfm,
 			.dpp = pipe_ctx->plane_res.dpp,
 			.mpc = dc->res_pool->mpc,
-			.mpcc_id = pipe_ctx->plane_res.hubp->inst,
+			.mpcc_id = pipe_ctx->plane_res.mpcc_inst,
 			.stream = pipe_ctx->stream,
 			.plane = pipe_ctx->plane_state,
 			.is_top_pipe = pipe_ctx->top_pipe == NULL,
-- 
2.53.0

