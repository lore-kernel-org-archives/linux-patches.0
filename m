Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874068;
	b=dMFtQmUCM+Pov2rNzGA2uN2656atkqwah/FF45byj7FEuOINQu2FGoNyq5oGdPsoDV0g
	 gkwNMi0PNPRbTSOCHHMkEIRfs4WKNCyMixKVgRglRKwHV5kQ/ypPKf+e/VJqSpXnr4zS+
	 6gfZu/WTJZcu/BKnFN4GUZiZ6gheMHQzzJszWcetflD19O3xgstxBM67gkayH7c0Rj7+3
	 RDqJx+7kSEQM3FCms33qokaU6LMBPrz5N09K2sXqlPBMpe/X7hl1fbWsd8jJg9SEdX/Uw
	 hCq2d3U+YDTTp4/blVinp+HTlfZVsWEScD+J13j80ofHLl4XurR6dDjXJYqn8fnxJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=w4jmNfhrSg6r1P/lHadB/aw8o2Rv4adFlFupUApa/M8=;
	b=B9eTBJdy6FpZ/Okj/SYNHjEIZPYTC8Hs1iNJd3STL/tNwV+Zq3zKoYQ7/Iq612CbKJLu
	 hTJqfCDbTscLsizYeY3hh8fYnlzLXvDxQu2fY42YMUPyUlVcCF0eaD25qza8hiBTToAL6
	 kP71pbyydjJUWUf1F0BFGQbROlztU0bg+kIg1pWenrTU+D9jkig1MWjC/Opvh4jqmmcK9
	 IkXoEqJRe2OY6ShtPm9O7oaNM4DqXhQ9iS1cFSJYyD3D713ds+2yMq0Z7AH2IS1XZ9tCj
	 Z1VSdZT6+EzLezo3uCOLUKQaWXu/ykQ7ikjuH3eX4TAtFPXBglJitDr5IBgd3aHwxvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbF1MVz4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B975A606C8AE;
	Mon, 21 Dec 2026 17:27:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbF1MVz4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF3D21F000DE;
	Mon, 21 Dec 2026 17:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874068;
	bh=w4jmNfhrSg6r1P/lHadB/aw8o2Rv4adFlFupUApa/M8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbF1MVz4k4GdxuexJMuTuq9BY4lcR9UI0ogMeAEIR6KSY++W1ppeK+68VJrwQhT41
	 1U249UjnGa+HB562McMMD0FhSL67p2iJCS7+5wAWhnAH/sutqlZjhRHuA+sSvVTB0W
	 optGQIa84vaM/DUXelrelJIWWN4jgimjyTZH2V2JDATBnFzCQrH4oDw/xZdYmqHANM
	 5juDcrd7+1bVZNdiSXKFvn/I8KC0WQJLwloJ4x9WYWlrPKP+H1z73R6RWp2rfCrX07
	 aD0zVIp5uZoeMG3+dq021t9EmD5IKkEvh97s4jzxe99LLdS6mTRLiCgqmOQjkMoh/Q
	 BwFmwmGnR6XhA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ashwin Santhosh <Ashwin.Santhosh@amd.com>,
	Fangzhi Zuo <jerry.zuo@amd.com>,
	Dillon Varone <dillon.varone@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Program OPP formatter for plane-less ODM segments
Date: Mon, 21 Dec 2026 11:56:17 -0500
Message-ID: <20261221171316.1184659-462-sashal@kernel.org>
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

From: Ashwin Santhosh <Ashwin.Santhosh@amd.com>

[ Upstream commit c50a6195df2e10325dcaef273fcdb9d078684bce ]

why:
When a display is disabled the surviving DSC stream is committed with no
planes but the dynamic ODM policy still expands it to a four to one
combine. The added plane-less segments skip program_pipe so their OPP
formatter is never configured. The DPG blank then feeds an unprogrammed
formatter and the OPTC input underflows which flashes grey on screen.

how:
Program the OPP formatter for each plane-less OPP head in update_odm and
update_odm_sequence the same way program_pipe does for planed pipes. Both
function pointers are checked for null before calling. Every ODM segment
now feeds valid data to the OPTC so the four to one combine no longer
underflows.

Signed-off-by: Ashwin Santhosh <Ashwin.Santhosh@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to v7.3.6: **YES**. It fixes a grey flash
on screen on AMD DCN4 hardware (RDNA4 cards), the patch applies cleanly
here, and it reuses code already in this file. Two things I couldn't
check: lore search failed, so there's no record of the review
discussion, and I didn't compile it.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `drm/amd/display` (dcn401 hardware
  sequencer); the verb is "Program". The claimed intent is to set up the
  OPP formatter for ODM segments that have no plane.
- **1.2 Tags.** Author Ashwin Santhosh (AMD). Signed-off by Fangzhi Zuo
  and Alex Deucher (the amdgpu maintainer). Reviewed-by Dillon Varone
  (AMD display). Tested-by Dan Wheeler (AMD display QA). There is no
  Fixes:, Reported-by:, Link: or Cc: stable tag.
- **1.3 Body.** When one display is turned off, the remaining DSC stream
  is committed with no planes. The dynamic ODM policy then widens it to
  a 4:1 combine. The new segments have no plane, so `program_pipe` skips
  them and their OPP formatter is never set up. The DPG blank pattern
  then feeds an unprogrammed formatter and the OPTC input underflows.
  The user sees a grey flash.
- **1.4 Hidden fix?** It isn't hidden. It is a plain bug fix: a missing
  hardware programming step causes a visible underflow.

## Phase 2: Diff

- **2.1 Scope.** One file, `dcn401_hwseq.c`, 30 lines added and none
  removed. The changes are in `dcn401_update_odm()` and
  `dcn401_update_odm_sequence()`.
- **2.2 Before and after.** Before, the per-OPP-head loop only turned on
  the pipe clock and set the left-edge extra pixel. After, for each OPP
  head with `!plane_state`, it also calls
  `opp_set_dyn_expansion(COLOR_SPACE_YCBCR601, …)` and
  `opp_program_fmt(bit_depth_params, clamping)`. The direct path calls
  them immediately; the sequence path adds them through `hwss_add_*`.
  Both are guarded by null checks on the function pointers.
- **2.3 Bug category.** A hardware programming omission. Setup that
  `program_pipe` normally does was never done for plane-less ODM
  segments.
- **2.4 Quality.**
  - The new code mirrors `dcn401_program_pipe` (lines 2306–2316) and
    `dcn401_program_pipe_sequence` (2465–2469), with the same arguments.
  - It also matches what `dce110_hwseq.c:1742-1760` does for ODM pipes
    when a stream is enabled.
  - It only runs for plane-less heads, so pipes that have planes behave
    exactly as before. Regression risk is low.

## Phase 3: Git history

- **3.1 Blame.** The OPP loop in `dcn401_update_odm` comes from
  176278d8bff2c2 and f9d48a88eba547 (Wenjing Liu, April 2024, DCN401
  bring-up). The sequence variant comes from f96012baa5d3b4 (September
  2025). Both are in this tree.
- **3.2 Fixes: tag.** None to follow.
- **3.3 Related changes.** Upstream c50a6195df2e1 is in v7.4-rc1. In
  `an/linus-next` up to v7.4-rc4, no later commit refers to c50a6195df2e
  and none touches the changed hunks, so there are no follow-up fixes.
- **3.4 Author.** This is the author's first commit under amd/display.
  It was reviewed and tested by established AMD display engineers.
- **3.5 Dependencies.** Everything the patch calls already exists here
  with the same signatures:
  - `hwss_add_opp_set_dyn_expansion` and `hwss_add_opp_program_fmt`
    (`hw_sequencer.h:2229-2235`)
  - the `opp_set_dyn_expansion` and `opp_program_fmt` callbacks
    (`dcn20_opp.c:432-433`)

  The patch stands alone.

## Phase 4: Mailing list

- **4.1 / 4.2.** `b4 dig` failed: lore returned "Server returned an
  error" for every match method. `lei` searches for the subject and body
  phrases found only Dave Airlie's "[git pull] drm for 7.4-rc1", which
  confirms the commit went upstream through drm-next. I could not find
  the original amd-gfx thread, so review comments and any stable
  nomination are unverified.
- **4.3.** There is no bug report link.
- **4.4.** It is a single standalone patch with no series dependency.
- **4.5.** I found no stable-specific discussion.

## Phase 5: Code semantics

- **5.1 Functions.** `dcn401_update_odm` and
  `dcn401_update_odm_sequence`.
- **5.2 Callers.**
  - `.update_odm` is used by the dcn401, dcn42 and dcn60 init tables;
    `.update_odm_sequence` by dcn401 and dcn60.
  - `dcn20_hwseq.c:2150-2156` ("update ODM for blanked OTG master
    pipes") is the path where a stream has no planes.
  - `dcn20_program_pipe` (line 1951) and `dc_hw_sequencer.c:896` (the
    sequence path) also call it.
- **5.3 Why the bug happens.** `dcn20_hwseq.c:2165` calls `program_pipe`
  only when `pipe->plane_state && !pipe->top_pipe`. A plane-less OPP
  head never reaches the formatter setup in `program_pipe`, which
  confirms the commit's explanation.
- **5.4 Reachability.** DML21 gives plane-less streams a dummy plane
  (`dml21_translation_helper.c:934-941`), so it can still choose ODM
  combine for a blanked stream. A normal user action triggers this:
  turning off one display in a multi-display setup where the remaining
  display uses DSC.
- **5.5 Similar code.** The same formatter programming already exists
  for planed pipes and for ODM pipes at stream enable. This fix fills
  the one remaining gap: ODM changes on plane-less streams.

## Phase 6: This tree

- **6.1.** The tree is v7.3.6 (Makefile 7.3.6). The buggy code is
  present, and the function bodies match the patch context exactly.
- **6.2.** `git apply --check` succeeds: both hunks apply with a −70
  line offset and no fuzz.
- **6.3.** Nothing related is already applied; c50a6195df2e1 is not an
  ancestor of HEAD.

## Phase 7: Subsystem

- **7.1.** AMD display, DCN 4.0.1 (RDNA4 / Radeon RX 9000), plus DCN42
  and DCN60. These are widely used current discrete GPUs, so the
  importance is IMPORTANT.
- **7.2.** The area is very actively developed, with lots of hwseq
  refactoring. That doesn't matter here because the patch applies
  cleanly.

## Phase 8: Impact and risk

- **8.1 Who.** Users of RDNA4 (DCN401) and newer AMD GPUs.
- **8.2 Trigger.** Turning off one display while another display uses
  DSC and a high-bandwidth mode that leads to 4:1 ODM. This is an
  ordinary desktop action, not a security issue.
- **8.3 Severity.** OPTC underflow and a grey flash on screen: visible
  display corruption, MEDIUM. It is not a crash.
- **8.4 Risk vs benefit.** Benefit is moderate: it removes a visible
  glitch on current hardware in a common multi-monitor action. Risk is
  very low: 30 additive lines, guarded by null checks, the same calls
  already made elsewhere, and only plane-less OPP heads are affected.

## Phase 9: Decision

**For:**
- A real, user-visible underflow on current AMD hardware.
- A small, additive fix that repeats code already in the same file.
- Reviewed and tested at AMD.
- Applies cleanly here.
- No follow-up fixes upstream up to v7.4-rc4.

**Against:**
- The visible symptom is a grey flash rather than a crash or data loss.
- There is no outside bug report.

**Unresolved:** the lore review thread (lore errors) and a compile test
(not run).

**Stable rules:**

| # | Rule | Result | Basis |
|---|------|--------|-------|
| 1 | Obviously correct and tested | PASS | Tested-by Dan Wheeler;
matches program_pipe |
| 2 | Real bug | PASS | Confirmed `program_pipe` skips plane-less pipes
|
| 3 | Important issue | PASS (moderate) | Visible display underflow on
current hardware |
| 4 | Small | PASS | 30 lines, one file |
| 5 | No new features | PASS | |
| 6 | Applies to this tree | PASS | Clean apply |

**Exception category:** effectively a hardware programming workaround;
no formal exception applies.

## Verification

- [Phase 1] Parsed the tags: Reviewed-by Dillon Varone, Tested-by Dan
  Wheeler, SoB Alex Deucher; no Reported-by, Link or Fixes.
- [Phase 2] Diff: 30 lines added in two functions, mirroring
  `dcn401_hwseq.c:2306-2316` and `2465-2469`.
- [Phase 3] `git blame`: the loop lines come from 176278d8bff2c2,
  f9d48a88eba547 and f96012baa5d3b4, all in this tree.
- [Phase 3] `git describe --contains`: upstream c50a6195df2e1 is in
  v7.4-rc1; there are no later commits on the file or citing the SHA in
  `an/linus-next`.
- [Phase 3] `hw_sequencer.h:2229-2235` and `dcn20_opp.c:432-433`: the
  helper and callback signatures match.
- [Phase 4] `b4 dig -c c50a6195df2e1 -a`: lore server errors, no match.
- [Phase 4] `lei` search: only the drm 7.4-rc1 pull mail matched; the
  original thread was not found.
- [Phase 5] `dcn20_hwseq.c:2165`: `program_pipe` only runs for pipes
  with a plane.
- [Phase 5] `dcn20_hwseq.c:2150-2156`: `update_odm` is called for
  blanked OTG masters.
- [Phase 5] `dml21_translation_helper.c:934`: a plane-less stream gets a
  dummy plane, so ODM can still be chosen.
- [Phase 5] `git grep`: `dcn401_update_odm` is used by the dcn401, dcn42
  and dcn60 init tables.
- [Phase 6] `git describe HEAD` gives v7.3.6; `git apply --check`
  succeeds with offset −70.
- [Phase 6] `git merge-base --is-ancestor`: the fix is not yet in this
  tree.
- UNVERIFIED: reviewer discussion and stable nominations, because lore
  was unreachable.
- UNVERIFIED: compile test, not run. The identical calls already compile
  in the same file, so the risk is low.
- UNVERIFIED: how often 4:1 ODM on a plane-less DSC stream happens in
  practice; this rests only on the commit message.

**YES**

 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index addcf410edf14..d9eebf48b1b0c 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -1670,6 +1670,22 @@ void dcn401_update_odm(struct dc *dc, struct dc_state *context,
 				opp_heads[i]->stream_res.opp,
 				opp_heads[i]->stream->timing.pixel_encoding,
 				resource_is_pipe_type(opp_heads[i], OTG_MASTER));
+
+		// Plane-less OPP heads are skipped by program_pipe, where the OPP
+		// formatter is normally configured, so set it up for them here.
+		if (!opp_heads[i]->plane_state &&
+				opp_heads[i]->stream_res.opp->funcs->opp_set_dyn_expansion &&
+				opp_heads[i]->stream_res.opp->funcs->opp_program_fmt) {
+			opp_heads[i]->stream_res.opp->funcs->opp_set_dyn_expansion(
+					opp_heads[i]->stream_res.opp,
+					COLOR_SPACE_YCBCR601,
+					opp_heads[i]->stream->timing.display_color_depth,
+					opp_heads[i]->stream->signal);
+			opp_heads[i]->stream_res.opp->funcs->opp_program_fmt(
+					opp_heads[i]->stream_res.opp,
+					&opp_heads[i]->stream->bit_depth_params,
+					&opp_heads[i]->stream->clamping);
+		}
 	}
 
 	update_dsc_for_odm_change(dc, context, otg_master);
@@ -1806,6 +1822,20 @@ void dcn401_update_odm_sequence(struct dc *dc, struct dc_state *context,
 		/* Add OPP program left edge extra pixel operation */
 		hwss_add_opp_program_left_edge_extra_pixel(seq_state, opp_heads[i]->stream_res.opp,
 			opp_heads[i]->stream->timing.pixel_encoding, resource_is_pipe_type(opp_heads[i], OTG_MASTER));
+
+		//Plane-less OPP heads are skipped by program_pipe, where the OPP
+		// formatter is normally configured, so set it up for them here.
+		if (!opp_heads[i]->plane_state &&
+				opp_heads[i]->stream_res.opp->funcs->opp_set_dyn_expansion &&
+				opp_heads[i]->stream_res.opp->funcs->opp_program_fmt) {
+			hwss_add_opp_set_dyn_expansion(seq_state, opp_heads[i]->stream_res.opp,
+				COLOR_SPACE_YCBCR601,
+				opp_heads[i]->stream->timing.display_color_depth,
+				opp_heads[i]->stream->signal);
+			hwss_add_opp_program_fmt(seq_state, opp_heads[i]->stream_res.opp,
+				&opp_heads[i]->stream->bit_depth_params,
+				&opp_heads[i]->stream->clamping);
+		}
 	}
 
 	/* Add DSC update operations to sequence */
-- 
2.53.0

