Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873868;
	b=B/hURGpBWHfcr+t4ts1N9WoLs78DWAUrioYZ0Fh7pcDjBm3aYqXgMYZ8SLOarhdgbPjP
	 mZWnwvKhdVcsi9Ek3hSf0RfGIp2fiPnOvuPDdbgyaJQ5Y/SybMr9dE/lShvmm0S2IQGIQ
	 LH4/XTK28eNjQOHwSnKN5c3pK1rzwTgOtUtC58rmGnqFgL0GvprR1/Zoq2EsFHQeG5c3V
	 OzmOUJMce5nhSQ81sYbmKhoqN2woO/7LtBIHoDxRGdCE1G9rSaLmNUh1ZZ6ewYoKSEN5g
	 XpmKLYLeN7tOtJUnSUGUPm/zPGcvchBYaGl/NPhB+Ro28jQY5mqYbUxWW1tZ8v3fBpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873868;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eKTy54hGAXlOMwU4Zp2u6hXpESnXP0QXy9ibsMQ4lso=;
	b=MqBzCqfMhCTJbkzbC8cb58zdyWNpdDO74wRSW0QHTX2cb6TYP+jXBowg6/cAS9dioBhh
	 v4icUJxcZMjg4H+LG19MTjEj64aoFrybNvPHHuiP2Zo3IjdKaaPFSFnqNEBmLhdMhxWyr
	 hIjMkBVoNPboede3LJIBmzi9Uhl0qPw7LDIyZZKGFW4j7zNhwMFs8OU0mKq6/x+l2BmIv
	 mFEor4S7A3aDmL+D4DhIZA/tUfuBv72+N/cbbuF27p2u6iH+5Lgbf1Q9IS9JdTe+F876n
	 k5uqZDSHlIXC3h7mk4blZQR7PRCqExEz6jcljnpb8qVSvg/LiGJUP+/2805MpJLieUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie8wdzR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 139736086810;
	Mon, 21 Dec 2026 17:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ie8wdzR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14D401F000D9;
	Mon, 21 Dec 2026 17:24:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873867;
	bh=eKTy54hGAXlOMwU4Zp2u6hXpESnXP0QXy9ibsMQ4lso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ie8wdzR3Fd/jQbohxCpkNVMnihYax+rvI1LLk6coMATvCcqs3w9CErokBfMtkK+9z
	 wKVIBUv8wcs4P1TAXbaROxnvKuLPxbHF24A/kvVBdKpmdT3k28W9DDFEnJajVrZlVF
	 ivbHdEqewUw1YU0voj58r+YNJB2OBSxpZS683OVjcxibbl28RnsOZ8eTPaDQmZ0egR
	 9xzGv4EPtnVJ8MjsUMH7oGmgRMzXNEZEY9NnipTfsnTKg+RuSSbxHIqaH1mtNnziAM
	 Qg5qb3lSKbJkM+Q2ubYDVYBLZK/rIslgbCC1I4WFTWKHlfQCk2uhE6NfRh7KqeCQv5
	 HbxktSebgXWSA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fudongwang <Fudong.Wang@amd.com>,
	Fangzhi Zuo <jerry.zuo@amd.com>,
	Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3-6.1] drm/amd/display: Change default SR z8 exit/enter value
Date: Mon, 21 Dec 2026 11:54:40 -0500
Message-ID: <20261221171316.1184659-365-sashal@kernel.org>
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

From: Fudongwang <Fudong.Wang@amd.com>

[ Upstream commit 72870daa7420dd5dc3368de9127aad037a27ff35 ]

[WHY+HOW]
According to HW, change default z8 enter/exist for dcn314.
SR Z8 exit = 268, change to 390.
SR Z8 enter = 393, change to 601.

Signed-off-by: Fudongwang <Fudong.Wang@amd.com>
Signed-off-by: Fangzhi Zuo <jerry.zuo@amd.com>
Reviewed-by: Nicholas Kazlauskas <nicholas.kazlauskas@amd.com>
Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I traced the full history and the review thread. My verdict is YES, but
it's a borderline case.

## Phase 1: Commit message

- **1.1 Subject:** drm/amd/display, "Change", "default SR z8 exit/enter
  value". The intent is to update the DCN 3.1.4 (dcn314) Z8 self-refresh
  latencies to the hardware team's numbers.
- **1.2 Tags:** SoB Fudongwang (author), SoB Fangzhi Zuo (series
  submitter), Reviewed-by Nicholas Kazlauskas and Dillon Varone (AMD DC
  developers), Tested-by Dan Wheeler (AMD's DC promotion tester), SoB
  Alex Deucher (amdgpu maintainer). There is no Fixes:, Reported-by:,
  Link: or Cc: stable, which is expected for this review.
- **1.3 Body:** "According to HW": Z8 exit goes from 268 to 390 µs, and
  Z8 enter+exit from 393 to 601 µs. No symptom, report or trace is
  given.
- **1.4 Hidden fix?** Probably. In the DML these fields become the Z8
  stutter watermarks that the hubbub programs. If a watermark is below
  the real exit latency, the display buffer can underflow while the chip
  leaves Z8. On this same ASIC, this kind of error has caused visible
  flicker before (see 3.3).

## Phase 2: Diff

- **2.1** One file, 2 lines changed, both data values in the static
  `dcn3_14_soc` bounding box. No functions change.
- **2.2** Before: DML uses SRExitZ8Time=268 and
  SREnterPlusExitZ8Time=393. After: 390 and 601. They are copied in at
  `display_mode_vba.c:341-342` and used at
  `display_mode_vba_314.c:6074-6075` as `Z8StutterExitWatermark =
  SRExitZ8Time + ExtraLatency + 10/DCFCLKDeepSleep`, plus the same
  formula for enter+exit.
- **2.3** Category: hardware timing correction (watermark and latency
  parameters). The Z8 watermarks rise so the hardware allows enough time
  to exit Z8 before data runs out.
- **2.4** The change is obviously what it says. It moves in the
  conservative direction: higher watermarks mean less underflow risk,
  and the possible cost is somewhat less Z8 residency (power). For
  enter+exit, `dcn31_calculate_wm_and_dlg` (`dcn31_fpu.c:513-516`) still
  raises the value to minimum_z8_residency_time (2100 µs on dcn314) when
  the stutter period is short, so that path does not change. Mode-
  support validation does not use these values; they only feed the
  watermarks and the efficiency report.

## Phase 3: Git history

- **3.1 Blame:** the current 268/393 values come from 9749a42db74c3,
  "drm/amd/display: Change default Z8 watermark values" (v6.5,
  2023-04-13).
- **3.2** No Fixes: tag to follow.
- **3.3** dcn314 Z8 value history:
  - fa24e116f1ce3 (v6.2): first Z8 watermark update for DCN314.
  - 9b0f51e8449f6 (v6.3): updated to the newly measured latencies at the
    hardware team's request.
  - 9749a42db74c3 (v6.5): carried **Cc: stable**, with the text
    "Previous Z8 watermark values were causing flickering and OTC
    underflow".

  Wrong values for this parameter on this ASIC have already caused a
user-visible bug that went to stable. This commit is the next hardware-
measured correction of the same parameter.
- **3.4** The author is an AMD DC engineer. The patch came through the
  weekly DC promotion series and was reviewed by the DC leads.
- **3.5** No prerequisites. Since v7.3 nothing else in dcn314 dml,
  resource or clk_mgr has touched this area. c3abe2366e5e9 ("Decide
  zstate_support based off Z8 global support") is DML2.1/DCN4 only and
  doesn't affect dcn314.

## Phase 4: Mailing list

- `b4 dig` failed because lore returned server errors. A lei body search
  found the submission: `[PATCH 08/34] drm/amd/display: Change default
  SR z8 exit/enter value`, Message-ID
  `<20260924184824.596894-9-jerry.zuo@amd.com>`, sent to amd-gfx on
  2026-09-24.
- The 00/34 cover letter is a routine DC promotion and mentions
  "improved self-refresh timing".
- Patch 08 got no replies (the only replies in the thread are on 09/34).
  There was no NAK and no stable nomination.
- Lore has no messages citing the SHA, so I found no regression reports.
  There is also no revert in origin/master.
- The patch stands alone; nothing else in the series touches dcn314 Z8.

## Phase 5: Semantic analysis

- Data flow: `dcn3_14_soc` → `display_mode_vba.c` (soc into vba) →
  `CalculateWatermarksAndDRAMSpeedChangeSupport` in vba_314 →
  `get_wm_z8_stutter_exit` / `get_wm_z8_stutter_enter_exit` in
  `dcn31_calculate_wm_and_dlg` (wired into dcn314 at
  `dcn314_resource.c:1928`) → `hubbub31_program_stutter_watermarks`
  programs `cstate_exit_z8_ns` and `cstate_enter_plus_exit_z8_ns`.
- This runs on every mode set or validation on DCN314 hardware and is
  reached through normal display use (atomic commits).
- Z8 is used when `decide_zstate_support` allows it, for example a
  single eDP with a long stutter period. That is the normal laptop idle
  desktop case.

## Phase 6: Local tree

- `git describe HEAD` gives v7.3.6. Lines 153-154 hold 268.0/393.0, the
  exact pre-image.
- `git apply --check` of 72870daa7420d passes cleanly.
- Upstream it first appears in v7.4-rc1 (checked with `merge-base --is-
  ancestor`). Mainline is at v7.4-rc4+ and there is no 7.4.y yet, so no
  newer stable tree is missing it.

## Phase 7: Subsystem

The amdgpu display core is an important driver. DCN 3.1.4 is the display
engine in AMD's mainstream mobile APUs, so many laptops use it (I didn't
check exact SKUs in the tree). The area is under heavy active
development.

## Phase 8: Impact and risk

- **Who is affected:** systems with DCN314 hardware.
- **Trigger:** idle screen states where Z8 is allowed. That is frequent
  on laptops, and no special privileges are needed.
- **Failure mode if the old values are too low:** display underflow and
  flicker on Z8 exit. That symptom is documented for this ASIC in
  9749a42db74c3. Severity is MEDIUM; it's visible display corruption
  with no crash or data loss.
- **Risk:** very low. Two constants change, in the safe direction, and
  only on DCN314. The worst case is slightly less time in Z8.

## Phase 9: Synthesis

**For:**
- It's a hardware-measured correction of latencies that were too low.
- The same parameter on this same ASIC caused flicker and underflow
  before, and that fix went to stable.
- It's 2 lines of data, reviewed by two DC leads, tested by AMD, applies
  cleanly, and has no dependencies.
- No regressions or reverts have been reported since it was merged.

**Against:**
- The commit names no user-visible symptom and no bug report.
- It came from a large promotion series and nobody nominated it for
  stable.

**Unresolved:** whether any user has actually seen flicker that this
fixes on 7.3.

**Stable rules:**
1. Obviously correct and tested: PASS (Tested-by, two reviews).
2. Real bug: PASS, but weakly. Watermarks set below the real hardware
   latency are a known underflow mechanism on this ASIC, but this commit
   has no specific report.
3. Important: PASS, at MEDIUM (display underflow/flicker).
4. Small: PASS (2 lines).
5. No new features: PASS.
6. Applies: PASS (clean).

**Exception category:** effectively a hardware timing fix, close to a
quirk.

The bug isn't proven, but the change is tiny, carries almost no risk,
and corrects values the hardware team says are too low. Values that were
too low here have already caused visible problems on this ASIC. The
benefit outweighs the risk.

## Verification

- [Phase 1] Read the full message of upstream 72870daa7420d. The tags
  are as listed above; there is no Reported-by, Link or Fixes.
- [Phase 2] Diff: 2 constant changes in `dcn3_14_soc`. Use traced at
  `display_mode_vba.c:341-342` and `display_mode_vba_314.c:6074-6075`.
- [Phase 2] `dcn31_fpu.c:513-531`: the Z8 watermarks are computed from
  DML and raised to the minimum residency when the stutter period is
  short. `dcn31_hubbub.c:406-435` programs them.
- [Phase 3] `git log -G` on dcn314 found fa24e116f1ce3, 9b0f51e8449f6
  and 9749a42db74c3. 9749a42db74c3 has Cc: stable and cites "flickering
  and OTC underflow".
- [Phase 3] stable/linux-6.1.y has all three. The first two came in only
  as Stable-dep-of the flicker fix (v6.1.29).
- [Phase 3] `git log v7.3..origin/master` on the dcn314 paths shows no
  related z8 prerequisite. c3abe2366e5e9 only touches DML2.1 files.
- [Phase 4] `b4 dig` failed (lore server error). `lei q` on the body
  found the [PATCH 08/34] submission dated 2026-09-24. The thread fetch
  shows no replies to 08/34, and I read the cover letter.
- [Phase 4] `lei q '"72870daa7420"'` returned 0 matches (no regression
  reports or revert threads). No revert in origin/master.
- [Phase 5] `dcn314_resource.c:1928` uses `dcn31_calculate_wm_and_dlg`.
  `decide_zstate_support` (`dcn20_fpu.c:1060`) gates Z8 for single-eDP.
- [Phase 6] `git describe HEAD` = v7.3.6. Pre-image present at lines
  153-154. `git apply --check` is clean. `merge-base` shows the commit
  is in v7.4-rc1 and not in HEAD.
- UNVERIFIED: that real users of 7.3.y see flicker or underflow with the
  268/393 values. The commit gives no symptom.
- UNVERIFIED: the size of any power cost from the higher Z8 watermarks.

**YES**

 drivers/gpu/drm/amd/display/dc/dml/dcn314/dcn314_fpu.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml/dcn314/dcn314_fpu.c b/drivers/gpu/drm/amd/display/dc/dml/dcn314/dcn314_fpu.c
index 2f9ae79da7311..1854137d5b9e8 100644
--- a/drivers/gpu/drm/amd/display/dc/dml/dcn314/dcn314_fpu.c
+++ b/drivers/gpu/drm/amd/display/dc/dml/dcn314/dcn314_fpu.c
@@ -150,8 +150,8 @@ static struct _vcs_dpi_soc_bounding_box_st dcn3_14_soc = {
 	.num_states = 5,
 	.sr_exit_time_us = 16.5,
 	.sr_enter_plus_exit_time_us = 18.5,
-	.sr_exit_z8_time_us = 268.0,
-	.sr_enter_plus_exit_z8_time_us = 393.0,
+	.sr_exit_z8_time_us = 390.0,
+	.sr_enter_plus_exit_z8_time_us = 601.0,
 	.writeback_latency_us = 12.0,
 	.dram_channel_width_bytes = 4,
 	.round_trip_ping_latency_dcfclk_cycles = 106,
-- 
2.53.0

