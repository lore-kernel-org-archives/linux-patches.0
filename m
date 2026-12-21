Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874809;
	b=VCe3OuXA1Dr1rqjix3Pq7UrUcpUTb8QbW8GXD9AABjcz+Tu27cXIlmEJG81hDKRNwjyj
	 tjt7psBq/C7Zwp96I/oWCZFV/l9vMNk9/znysVK+rmLTgJPXNtPbOVnV+Zln+kMbte0Gy
	 nv0id0fR05BVZ6cbDt1qI7CPVJv8GldoYQTSzuZKcTopYU1rZKyKPrGilqlRh0qluikiO
	 tlUV7aP2fpK7lXog2xO1HcZnDOQdejLa5dHZllyZqciojKZB8Rq49RXA6tuxTYTk/fzVP
	 uL4KJJ1+GSBnKuyHP5JPJ9eN5OysQm4Y8FJdM6QJ3V6jdYrED13xLBvfra1J+v4ybLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874809;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6Dh5fC09Yqxoco/nzxP2az8ZvKTtGtpSmI+AH4Z9cqE=;
	b=evXYzXiuCu7Ex5wUrVsYZwyOC0Bi/xaF/JBsgiJx2pSC4d0LL+jTF/aQrErCIIhx2ChZ
	 CpGnNIXnFLvl8yLo1pxjB4gSHl5bCC+tFOoY4nmFlzo1paPTxCKRgHCzYX74nxT0aHSJX
	 r7YvSDTD/+S/tzpvAgzW+28aAvSmpB/ecaJP3bvitrA0Y6Hi/ENEE8iP4L4CHBQdMvUG3
	 /I/zs0IVgai57jOlSY9u3NnXunzWPWqqsFcSJz5P0K8zTr+kJmPdZ1NtuYbkLjOOx4Kfy
	 Dqag5441h2TrLXrBZN7Rtmy2vr9TYU6ZsAoWj4We5GgT+umB+8OHnRQFG+Ixa0UH7bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOox54X6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B991F614D4CE;
	Mon, 21 Dec 2026 17:40:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DOox54X6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB0CA1F000D9;
	Mon, 21 Dec 2026 17:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874809;
	bh=6Dh5fC09Yqxoco/nzxP2az8ZvKTtGtpSmI+AH4Z9cqE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DOox54X64LS8QHddh1S1ZeBWaQtyLpo8C6c1zoofIErcb20bCH6YGMRmD6bWXjLnx
	 lLTklevaA6cxsXjIbtKw7idy3Ojmazf8q1trruICSgS1te5HnQgxO8nAiXvC8rp46f
	 ERfdqwLfT2kz+pX1BIK5CQ57yohNzPAQ+uXb8Kqm17hgMeZAqqj5mzNd4cC2TvEhZ3
	 C68ScH8TjgMZEVcFs3Zov3X92ZKYTGb/xgFbazKB8P4rA78u7WOLU9BjkTtqWFV9LV
	 2CgyLaUOs1roA5aH629GgEB0thAgj4QTznPIxbt+Zjqs0p4fOaQD6y4NS1V6TFmEG1
	 RWqbanxv5B8cw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sridevi Arvindekar <sridevi.arvindekar@amd.com>,
	Wenjing Liu <wenjing.liu@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fixes for HPO test regressions
Date: Mon, 21 Dec 2026 12:03:07 -0500
Message-ID: <20261221171316.1184659-872-sashal@kernel.org>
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

From: Sridevi Arvindekar <sridevi.arvindekar@amd.com>

[ Upstream commit fc01ce8c85af4f78da448b4d54dd69e17d917c15 ]

[Why&How]
Updates and fixes to HPO functionality, initialization, encoder
configuration and platform-specific behavior.

Reviewed-by: Wenjing Liu <wenjing.liu@amd.com>
Signed-off-by: Sridevi Arvindekar <sridevi.arvindekar@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. This commit is not in it, and the pre-
change code is. It should be backported: it repairs HDMI FRL link-
encoder programming, DisplayPort AUX on DCN6 I3C pads, and virtual-link
encoder assignment.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amd/display] [Fixes] HPO (High Performance
Output: HDMI FRL and DP UHBR) test regressions — initialization, encoder
configuration, and platform-specific behavior.

**Step 1.2:** Record: Reviewed-by: Wenjing Liu <wenjing.liu@amd.com>
(AMD display). Signed-off-by: Sridevi Arvindekar (author), Ivan Lipski
(submitter), Alex Deucher (amdgpu maintainer). Tested-by: Dan Wheeler
(AMD display CI). No Fixes:, Reported-by:, Cc: stable, or Link:. Sasha
Levin’s tag is absent. Missing stable tags are expected for this review
and are not a negative signal.

**Step 1.3:** Record: The body does not name a crash, oops, or user
report. It says HPO init, encoder setup, and platform behavior were
wrong in testing. The diff comments are more specific: virtual links are
not in `pool->link_encoders[]`, DPCD reads time out unless the I3C pad
receiver is enabled, and the HPO HDMI FRL link encoder is never set up.

**Step 1.4:** Record: Yes, this is a hidden bug fix. The subject says
“test regressions,” but the code changes missing hardware programming
and a wrong encoder lookup, not a new feature.

## Phase 2: Diff analysis

**Step 2.1:** Record: 7 files, about +46/−17. Functions:
`find_fixed_dio_link_enc`, `add_dio_link_enc_to_ctx`,
`acquire_aux_engine_without_ddc_pin`, `dal_hw_ddc_set_config_i3cpad`,
`dcn30_setup_hdmi_frl_link`, `dcn401_unblank_stream`,
`enable_hpo_dp_link_output`, `link_decide_link_settings`. Scope: one
subsystem (`drivers/gpu/drm/amd/display`), several call paths, still
small.

**Step 2.2:** Record:

- `find_fixed_dio_link_enc`: virtual connectors return −1 instead of
  `link->eng_id`.
- `add_dio_link_enc_to_ctx`: if no pool index is found, use
  `stream->link->link_enc` instead of leaving `dio_link_enc` untouched
  and failing when it is NULL.
- `acquire_aux_engine_without_ddc_pin`: if a DDC object exists, open it
  in AUX mode so the pad `set_config` hook runs; on engine-acquire
  failure, store `engine->ddc` before `release_engine()` so
  `dal_ddc_close()` closes the pin that was just opened.
- `dal_hw_ddc_set_config_i3cpad`: I2C and AUX both write
  `DC_I3CPAD_RXSEL = 0`. AUX used to return success without enabling the
  receiver.
- `dcn30_setup_hdmi_frl_link`: after PHY enable, call
  `setup_link_encoder()` with the FRL lane count.
- `dcn401_unblank_stream`: the same condition is stored in
  `unblank_required`. No behavior change.
- `enable_hpo_dp_link_output`: the same statements are wrapped in an
  extra block. No behavior change.
- `link_decide_link_settings`: `stream->signal == SIGNAL_TYPE_VIRTUAL`
  becomes `dc_is_virtual_signal()`, which is that same comparison, plus
  a comment.

**Step 2.3:** Record: Logic/hardware-init fixes.

- Virtual links are `kzalloc`’d in `dc.c` with `connector_signal =
  SIGNAL_TYPE_VIRTUAL` and a private virtual encoder. `eng_id` stays 0
  (`ENGINE_ID_DIGA`) and `is_dig_mapping_flexible` stays false. Fixed
  lookup therefore handed them `pool->link_encoders[0]`, a real DIG. The
  guard skips that, and the fallback uses `link->link_enc`.
- On DCN6, I3C pad AUX mode did not enable RX. The I2C case already
  documents that RX is disabled by default. Without RX, the sink reply
  is never seen and the AUX transaction times out.
- `hpo_frl_link_enc3_setup_link_encoder()` enables the link clock, sets
  lane count, soft-resets, and sets `HDMI_LINK_ENC_ENABLE`.
  `disable_link_encoder()` clears those bits and is called from
  `disable_hpo_frl_link_output()`. Nothing in this tree calls
  `setup_link_encoder`. HDMI FRL training (`link_hdmi_frl.c`) calls
  `setup_hdmi_frl_link()` and then `disable_link_output()`, so a failed
  attempt leaves the digital encoder off for the retry.

**Step 2.4:** Record: The three functional edits are small and match
existing helpers. I2C behavior on the I3C pad is unchanged (fall-through
does the same register write). Both DCN3 and DCN6 HPO FRL vtables set
`setup_link_encoder`, and `dcn30_setup_hdmi_frl_link()` already rejects
a NULL `hpo_frl_link_enc`. The extra braces, the local bool, and
`dc_is_virtual_signal()` do not change behavior. Residual risk: the
`enc_index < 0` fallback is not limited to virtual links. In this tree
`is_dig_mapping_flexible` is set only for DPIA links, whose `link_enc`
is typically NULL, so that path still fails the `!= NULL` check. A
physical fixed link uses `eng_id >= 0` and does not take the fallback.

## Phase 3: Git history

**Step 3.1:** Record:

- `find_fixed_dio_link_enc` comes from `a1d79eae960ce1` (Peichen Huang,
  2024-12-23).
- `acquire_aux_engine_without_ddc_pin` comes from `6750a2316f3f3` (“Add
  no_native_i2c codepath”, Matthew Stewart, 2026-05-18). It explicitly
  ignored `ddc`.
- The I3C AUX case that skips RX comes from `992694ad28584` (“Enable
  DCN6 sources compilation”, Aurabindo Pillai, 2026-07-21).
- `dcn30_setup_hdmi_frl_link`’s body comes from `6cb49315791ec` (“Tie
  FRL programming together in HWSS”, Harry Wentland, 2026-04-24) and
  never called `setup_link_encoder`.
- `git log -S '->setup_link_encoder' -- drivers/gpu/drm/amd/display` is
  empty: this tree has never had a call site.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: Recent history on these files is DCN6 enablement,
the no-native-I2C AUX path, and the FRL HWSS tie-up. Those are the
commits that left the bugs. This patch does not depend on a later
refactor; its “before” context matches 7.3.6 line for line. It was sent
as `[PATCH 02/82]` in the 17 Aug 2026 weekly DC series. That index is
the weekly bundle, not a functional “2/3” dependency.

**Step 3.4:** Record: Sridevi Arvindekar is an AMD display contributor
(HPO encoder and test fixes). Wenjing Liu reviewed it. Alex Deucher
signed it off. Dan Wheeler tested it.

**Step 3.5:** Record: Callees already exist here: `dal_ddc_open`,
`dc_is_virtual_signal`, `setup_link_encoder` on both HPO FRL ops tables,
and `link->link_enc` for virtual links. No prerequisite commit is
required for it to build.

## Phase 4: Mailing list

**Step 4.1:** Record: No commit SHA is in this checkout, so `b4 dig -c`
could not be used. The submission is https://www.mail-archive.com/amd-
gfx@lists.freedesktop.org/msg149217.html (Ivan Lipski, 18 Aug 2026),
cover letter msg149215, later listed in the 10 Sep 2026 `drm-next-7.4`
pull. The mail-archive page shows the patch and no review replies, NAKs,
or stable nomination. linux-yocto-dev records the commit on 2026-08-25.
No revert showed up in search.

**Step 4.2:** Record: Sent to amd-gfx. Reviewed-by Wenjing Liu is in the
message. Recipients beyond that were not available without `b4 dig -w`.

**Step 4.3:** Record: No Reported-by, bugzilla, or syzbot link. The
failure modes are in the code comments (DPCD timeout, virtual encoder
not in the pool, HPO encoder left disabled), not in a public bug
tracker.

**Step 4.4:** Record: Standalone inside the 82-patch weekly dump. One
patch from this author in that series. It does not cite another patch as
a dependency.

**Step 4.5:** Record: No stable-list discussion found for this subject.
Absence of a stable nomination is expected here.

## Phase 5: Call chains

**Step 5.1:** Record: `find_fixed_dio_link_enc`,
`add_dio_link_enc_to_ctx`, `acquire_aux_engine_without_ddc_pin`,
`dal_hw_ddc_set_config_i3cpad`, `dcn30_setup_hdmi_frl_link`,
`dcn401_unblank_stream`, `enable_hpo_dp_link_output`,
`link_decide_link_settings`.

**Step 5.2:** Record:

- `add_dio_link_enc_to_ctx` is used from stream resource allocation in
  `dc_resource.c` (HDMI FRL, and whenever `unify_link_enc_assignment` is
  set). That flag is set in `amdgpu_dm.c` for DCN 4.2 and newer.
- `acquire_aux_engine_without_ddc_pin` is used by
  `dce_aux_transfer_raw_without_ddc_pin` and
  `dce_aux_transfer_dmub_raw`, reached from `link_aux_transfer_raw` /
  `dce_aux_transfer_raw` during DP detection and training.
- `dal_hw_ddc_set_config_i3cpad` is only the `set_config` op for I3C
  pads. Only DCN6’s GPIO factory uses `dal_hw_ddc_init_i3cpad`.
  `dal_ddc_open(..., MODE_AUX)` reaches it via `dal_gpio_set_config`.
  The normal AUX `acquire()` path already does that open when a pin
  exists.
- `dcn30_setup_hdmi_frl_link` is the HWSS hook for
  DCN30/31/314/32/35/351/401/42/60. Callers include `link_hdmi_frl.c`
  (training and fallback) and `link_dpms.c`.

**Step 5.3:** Record: FRL setup calls VBIOS `transmitter_control`
(`enable_frl_phy_output`) and, after the patch, the register sequence in
`hpo_frl_link_enc3_setup_link_encoder`. AUX open calls `dal_ddc_open` →
I3C `set_config` → `DC_I3CPAD_RXSEL`. Release calls
`dal_ddc_close(engine->ddc)`.

**Step 5.4:** Record: Reachable from userspace modeset and connector
detection. HDMI 2.1 FRL is a normal hotplug/modeset path. DP AUX is how
sinks are detected. Virtual links are the writeback connector created
for DCN 3.0+ (`num_virtual_links = 1`). Phantom streams also use
`SIGNAL_TYPE_VIRTUAL`, but they keep the physical link; the new check is
`link->connector_signal == SIGNAL_TYPE_VIRTUAL`, so SubVP phantoms are
not redirected.

**Step 5.5:** Record: The I2C arm of the same switch already enabled RX.
AUX was the missing twin. `disable_link_encoder` is the inverse of
`setup_link_encoder` and was already wired; setup was not.

One limitation verified in this tree: `force_to_use_aux` (set when
`dp_connector_no_native_i2c && no_ddc_pin`, which DCN42B and DCN60
enable) never creates `ddc_pin`. The new open is guarded by `ddc !=
NULL`, so the no-pin transfer still does not run `set_config`. DCN6
`dcn60_init_hw` also does not do the one-time `dal_ddc_open` that
`dcn401_init_hw` does. Connectors that do have an I3C DDC pin still take
normal `acquire()` → `dal_ddc_open(MODE_AUX)`, and the fall-through
fixes those DPCD timeouts. The new open is harmless when `ddc` is NULL.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `git log --grep` did not find this
subject. The comments and the new calls are absent. The pre-patch
functions are present and match the diff context, including DCN6 and the
no-native-I2C path that introduced the AUX bug.

**Step 6.2:** Record: Clean apply expected. Hunk context matches the
current files. No conflicting local edit in these functions.

**Step 6.3:** Record: No earlier fix for “virtual links own their link
encoder”, I3C AUX `RXSEL`, or an existing `setup_link_encoder` call.
`git log --grep` on the subject found nothing.

## Phase 7: Subsystem

**Step 7.1:** Record: AMD display core (`drivers/gpu/drm/amd/display`).
Criticality: IMPORTANT (GPU display for AMD DCN3+ HDMI 2.1 and DCN6 DP).
Not core mm/scheduler, not staging.

**Step 7.2:** Record: Actively developed. The bugs sit in code added in
2026 (FRL HWSS tie-up, no-native-I2C, DCN6 compile enablement) that this
stable tree already contains.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. HDMI FRL users on every ASIC that
uses `dcn30_setup_hdmi_frl_link` (DCN3 through DCN6). DP AUX on DCN6 I3C
pads that have a DDC pin. Writeback/virtual connectors on DCN 4.2+ where
unified link-encoder assignment is on.

**Step 8.2:** Record: Triggered by HDMI 2.1 modeset and FRL rate
fallback, by DP AUX/DPCD on DCN6 I3C pads, and by modeset on the
virtual/writeback link. Not an unprivileged memory-safety bug. A normal
desktop user with that hardware hits it.

**Step 8.3:** Record: Failure mode is loss of display, not a panic. FRL
training leaves the link encoder disabled after `disable_link_output`,
so retries and the following enable run with the clock and
`HDMI_LINK_ENC_ENABLE` cleared. DPCD times out, so the sink is not
detected or does not train. A virtual link can be given DIG A. Severity:
HIGH for the two link-up failures, MEDIUM for the writeback encoder
steal.

**Step 8.4:** Record: Benefit is high for HDMI 2.1 and DCN6 DP, which
otherwise fail link setup. Risk is low: tens of lines, no new API, no-op
hunks are inert, I2C pad behavior stays the same, and the FRL call is
the documented pair of an existing disable. The untracked-encoder
fallback is only taken when lookup already failed, and the DPIA case
still returns failure if `link_enc` is NULL.

## Phase 9: Synthesis

**Step 9.1:** For: real link-up bugs already in 7.3.6; missing FRL
encoder enable against an existing disable; I3C AUX RX matches the I2C
workaround; virtual links stop consuming a physical DIG; reviewed,
tested, and maintainer-signed; small; context matches this tree; in drm-
next for 7.4 since August 2026 with no revert found.

Against: vague “test regression” wording; three hunks do nothing; the
no-pin AUX open does not run when `ddc_pin` was never created; the
encoder fallback is slightly broader than the virtual-link comment; FRL
register programming changes a path shared by all DCN3+ HDMI FRL.

Unresolved: whether VBIOS `transmitter_control` also sets
`HDMI_LINK_ENC_ENABLE` on older ASICs. The driver still owns a disable
of those bits with no matching enable, and the training loop disables
the link between attempts. No public bug count. `b4 dig` was not run (no
local SHA).

**Step 9.2:**

1. Obviously correct and tested? PASS. The functional edits are the
   missing pair of existing code. Dan Wheeler tested; Wenjing Liu
   reviewed. No-op hunks do not affect correctness.
2. Fixes a real bug that affects users? PASS. FRL encoder left disabled,
   DPCD timeout on DCN6 I3C AUX, virtual link assigned a real DIG.
3. Important? PASS. Display link failure (no HDMI 2.1, no DP detect),
   severity HIGH. Not a panic or CVE.
4. Small and contained? PASS. About 46 lines in AMD display only.
5. No new features or APIs? PASS. No new uAPI, parameter, or driver.
6. Applies to this tree? PASS. Preimage matches v7.3.6; required symbols
   exist.

**Step 9.3:** Record: The I3C `RXSEL` write is a hardware workaround for
a pad that ignores the sink until RX is turned on. Not a new device ID.
The rest are driver bug fixes, not an exception category.

**Step 9.4:** Backport it to this 7.3.y tree. The bugs are in code 7.3.6
already ships. The useful parts are a missing encoder enable, a missing
pad-receiver enable, and a wrong encoder index for virtual links. The
no-op hunks do not add risk, and the patch does not need the rest of the
82-patch series.

Verification:

- [Phase 1] Parsed subject and tags from the supplied message: Reviewed-
  by Wenjing Liu, Tested-by Dan Wheeler, SOB Arvindekar/Lipski/Deucher;
  no Fixes, Reported-by, or Cc stable
- [Phase 2] Compared each hunk with the current functions; confirmed the
  unblank local, the extra braces, and `dc_is_virtual_signal()` (`signal
  == SIGNAL_TYPE_VIRTUAL` in `signal_types.h`) do not change behavior
- [Phase 2] `dc.c` virtual-link creation leaves `eng_id` 0 and sets
  `connector_signal = SIGNAL_TYPE_VIRTUAL`;
  `virtual_link_encoder_construct` sets `preferred_engine =
  ENGINE_ID_VIRTUAL` but that is not copied to `link->eng_id`
- [Phase 2] `hpo_frl_link_enc3_setup_link_encoder` writes clock, lane
  count, soft reset, and `HDMI_LINK_ENC_ENABLE`;
  `hpo_frl_link_enc3_disable` clears them
- [Phase 3] `git blame` on the four functional sites: `a1d79eae960ce1`,
  `6750a2316f3f3`, `992694ad28584`, `6cb49315791ec`
- [Phase 3] `git log -S '->setup_link_encoder' --
  drivers/gpu/drm/amd/display` returned no commits
- [Phase 3] `git log --grep='Fixes for HPO test regressions'` returned
  nothing
- [Phase 4] Web search found the amd-gfx posting (02/82, 18 Aug 2026)
  and the drm-next-7.4 pull (10 Sep 2026). Fetched the mail-archive
  patch; no replies on that page
- [Phase 4] `b4 dig` not run: commit is not in this clone, so there is
  no SHA. UNVERIFIED: full recipient list and any lore replies that
  mail-archive did not show
- [Phase 5] `disable_hpo_frl_link_output` in
  `dc/link/hwss/link_hwss_hpo_frl.c` calls `disable_link_encoder`; that
  file is what `dc/link/Makefile` builds
- [Phase 5] `unify_link_enc_assignment` is set only for DCN IP ≥ 4.2.0;
  `dp_connector_no_native_i2c` is set in DCN42B and DCN60 resource init
- [Phase 5] Only `dcn60` GPIO factory uses `dal_hw_ddc_init_i3cpad`.
  `force_to_use_aux` skips `ddc_pin` creation in
  `ddc_service_construct`, so the new open is skipped when `ddc` is NULL
- [Phase 6] `git describe HEAD` → `v7.3.6`; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Pre-patch source matches the
  diff
- [Phase 8] FRL training loop in
  `hdmi_frl_perform_link_training_with_fallback` calls
  `setup_hdmi_frl_link` then `disable_link_output` on every attempt,
  including success
- UNVERIFIED: no revert search beyond web results; no proof that VBIOS
  never programs `HDMI_LINK_ENC_ENABLE` on older DCN3

**YES**

 .../gpu/drm/amd/display/dc/core/dc_resource.c |  7 ++++++
 drivers/gpu/drm/amd/display/dc/dce/dce_aux.c  | 12 +++++++++-
 drivers/gpu/drm/amd/display/dc/gpio/hw_ddc.c  |  7 +++---
 .../amd/display/dc/hwss/dcn30/dcn30_hwseq.c   |  6 +++++
 .../amd/display/dc/hwss/dcn401/dcn401_hwseq.c |  5 +++-
 .../display/dc/link/hwss/link_hwss_hpo_dp.c   | 23 ++++++++++---------
 .../dc/link/protocols/link_dp_capability.c    |  3 ++-
 7 files changed, 46 insertions(+), 17 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
index 2c2da00138c8e..697929cc7fa0f 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_resource.c
@@ -3010,6 +3010,11 @@ static inline int find_acquired_dio_link_enc_for_link(
 
 static inline int find_fixed_dio_link_enc(const struct dc_link *link)
 {
+	/* virtual links own their link encoder directly and are never
+	 * registered into pool->link_encoders[]. */
+	if (link->connector_signal == SIGNAL_TYPE_VIRTUAL)
+		return -1;
+
 	/* the 8b10b dp phy can only use fixed link encoder */
 	return link->eng_id;
 }
@@ -3155,6 +3160,8 @@ static bool add_dio_link_enc_to_ctx(const struct dc *dc,
 
 	if (enc_index >= 0)
 		pipe_ctx->link_res.dio_link_enc = pool->link_encoders[enc_index];
+	else
+		pipe_ctx->link_res.dio_link_enc = stream->link->link_enc;
 
 	return pipe_ctx->link_res.dio_link_enc != NULL;
 }
diff --git a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
index 6cb5e8152cf10..4abf51c8ab52c 100644
--- a/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
+++ b/drivers/gpu/drm/amd/display/dc/dce/dce_aux.c
@@ -432,14 +432,24 @@ static bool acquire_aux_engine_without_ddc_pin(
 	struct dce_aux *engine,
 	struct ddc *ddc)
 {
-	(void)ddc;
 	if ((engine == NULL) || !is_engine_available(engine))
 		return false;
 
+	/* Open the DDC in AUX mode so the I3C PAD set_config hook runs and
+	 * enables the PAD RX (disabled by default); otherwise DPCD reads time
+	 * out even though the connector has no native I2C/DDC pin. */
+	if (ddc != NULL &&
+		dal_ddc_open(ddc, GPIO_MODE_HARDWARE,
+			GPIO_DDC_CONFIG_TYPE_MODE_AUX) != GPIO_RESULT_OK)
+		return false;
+
 	if (!acquire_engine(engine)) {
+		engine->ddc = ddc;
 		release_engine(engine);
 		return false;
 	}
+
+	engine->ddc = ddc;
 	return true;
 }
 
diff --git a/drivers/gpu/drm/amd/display/dc/gpio/hw_ddc.c b/drivers/gpu/drm/amd/display/dc/gpio/hw_ddc.c
index cf9c7a2089a18..c7c98a03ba7f2 100644
--- a/drivers/gpu/drm/amd/display/dc/gpio/hw_ddc.c
+++ b/drivers/gpu/drm/amd/display/dc/gpio/hw_ddc.c
@@ -469,10 +469,11 @@ static enum gpio_result dal_hw_ddc_set_config_i3cpad(
 	switch (config_data->config.ddc.type) {
 	/* For ASICs with i3cpad module there is no dual pad mode for i3cpads */
 	case GPIO_DDC_CONFIG_TYPE_MODE_I2C:
-		/* Enable the RX for the PAD (it is disabled by default). */
-		REG_UPDATE(dc_i3cpad_control1, DC_I3CPAD_RXSEL, 0);
-		return GPIO_RESULT_OK;
 	case GPIO_DDC_CONFIG_TYPE_MODE_AUX:
+		/* Enable the RX for the PAD (it is disabled by default). Required for
+		 * both I2C (EDID) and AUX (DPCD); without it the sink reply is never
+		 * received and the transaction times out. */
+		REG_UPDATE(dc_i3cpad_control1, DC_I3CPAD_RXSEL, 0);
 		return GPIO_RESULT_OK;
 
 	case GPIO_DDC_CONFIG_TYPE_POLL_FOR_CONNECT:
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c
index a6144da65254c..79f40b483caf9 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn30/dcn30_hwseq.c
@@ -961,6 +961,12 @@ enum dc_status dcn30_setup_hdmi_frl_link(
 		frl_phy_clock_source_id,
 		link->frl_link_settings.frl_link_rate);
 	link->phy_state.symclk_state = SYMCLK_ON_TX_ON;
+
+	/* Enable HPO link encoder */
+	link->hpo_frl_link_enc->funcs->setup_link_encoder(
+			link->hpo_frl_link_enc,
+			link->frl_link_settings.frl_num_lanes);
+
 	return status;
 }
 
diff --git a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
index 6d839f45b0854..addcf410edf14 100644
--- a/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
+++ b/drivers/gpu/drm/amd/display/dc/hwss/dcn401/dcn401_hwseq.c
@@ -1843,7 +1843,10 @@ void dcn401_unblank_stream(struct pipe_ctx *pipe_ctx,
 	}
 
 	if (dc_is_hdmi_frl_signal(pipe_ctx->stream->signal)) {
-		if (link->link_status.link_active && link->frl_link_settings.frl_link_rate != 0)
+		bool unblank_required =
+			link->link_status.link_active && link->frl_link_settings.frl_link_rate != 0;
+
+		if (unblank_required)
 			pipe_ctx->stream_res.hpo_frl_stream_enc->funcs->hdmi_frl_unblank(
 					pipe_ctx->stream_res.hpo_frl_stream_enc,
 					pipe_ctx->stream_res.tg->inst);
diff --git a/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_dp.c b/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_dp.c
index 04df75114dd5b..8110481234012 100644
--- a/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_dp.c
+++ b/drivers/gpu/drm/amd/display/dc/link/hwss/link_hwss_hpo_dp.c
@@ -117,16 +117,18 @@ void enable_hpo_dp_link_output(struct dc_link *link,
 		return;
 	}
 
-	if (link->dc->res_pool->dccg->funcs->set_symclk32_le_root_clock_gating)
-		link->dc->res_pool->dccg->funcs->set_symclk32_le_root_clock_gating(
-				link->dc->res_pool->dccg,
-				link_res->hpo_dp_link_enc->inst,
-				true);
-	link_res->hpo_dp_link_enc->funcs->enable_link_phy(
-			link_res->hpo_dp_link_enc,
-			link_settings,
-			link->link_enc->transmitter,
-			link->link_enc->hpd_source);
+	{
+		if (link->dc->res_pool->dccg->funcs->set_symclk32_le_root_clock_gating)
+			link->dc->res_pool->dccg->funcs->set_symclk32_le_root_clock_gating(
+					link->dc->res_pool->dccg,
+					link_res->hpo_dp_link_enc->inst,
+					true);
+		link_res->hpo_dp_link_enc->funcs->enable_link_phy(
+				link_res->hpo_dp_link_enc,
+				link_settings,
+				link->link_enc->transmitter,
+				link->link_enc->hpd_source);
+	}
 }
 
 void disable_hpo_dp_link_output(struct dc_link *link,
@@ -231,4 +233,3 @@ const struct link_hwss *get_hpo_dp_link_hwss(void)
 {
 	return &hpo_dp_link_hwss;
 }
-
diff --git a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
index 8ff364d465de0..c487c5b87dfd7 100644
--- a/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
+++ b/drivers/gpu/drm/amd/display/dc/link/protocols/link_dp_capability.c
@@ -997,7 +997,8 @@ bool link_decide_link_settings(struct dc_stream_state *stream,
 		 * TODO: add MST specific link training routine
 		 */
 		decide_mst_link_settings(link, link_setting);
-	} else if (stream->signal == SIGNAL_TYPE_VIRTUAL) {
+	} else if (dc_is_virtual_signal(stream->signal)) {
+		/* virtual signals skip link training; use a valid dummy setting. */
 		link_setting->lane_count = LANE_COUNT_FOUR;
 		link_setting->link_rate = LINK_RATE_HIGH3;
 	} else if (link->connector_signal == SIGNAL_TYPE_EDP) {
-- 
2.53.0

