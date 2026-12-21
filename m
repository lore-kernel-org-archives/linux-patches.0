Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874129;
	b=s5L6HuBdpcVKNyGcGZSxueC9jdq5FhHsdZUGAbbY6fwrp2xVcMCWYvfDM38cLkEJC/2x
	 obDnMRDzEcLdEcCHI/KsymL0WXGV8GpDCJ2ndm+BliXZuo2adMYETEHSZGaAEMFKPAkKT
	 aVgQWW85uHxUjErN07JN2385vE3TtjB/756gu5OSB/+jNjCaaeAKNGDWqQP6IopUtcjbf
	 7QpXUN2xJIQCPCiWvis6nC8zW/AiqiXWPjQOTeon48dpH/pKAdhZ2wCU/M7Ax2mUOOjaA
	 n7+EKlXt0+YQp1h+gajuDmEFZ+Yqx9Vjj9xp7SAhpoS9ZodOBqIMcsTFTzITR8U6a9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+jj97Sjo0tGM6On069jyt+yIgYSFsVXaCK/qo66ZaLo=;
	b=Pi2kz/xRZi8nUzYAZn8sY7p+Zy79FOZ3yTpDSDt7nL5XlDziTPW8raMA6rFQ72/qf2jQ
	 qJA6ADiu1//O9oV10d3d3PhOa8e+4OrBwfazqfdeBjC+VqxCQFGUNCFm2IXqCmSSWOXpr
	 X6etPYBdSpxUJk34MpJ2zKwJPEiDhmT8zaQXRx2NEs5BSb63swtLDrowybzi5DWL1PIFs
	 tJDgBSo9P+yezeXy33lmcFRuBWXjGxFlahlG/ADL2FbtOHbpMHXSfd/WJho4WocfEj6OK
	 Hn6XNxCBug8cHDTFFNY41RnNNQN2wVN3BQAXsTrWNPxc8AswCpzqtkPKIs+QtYHr/xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTwVNJND;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F7F1606D408;
	Mon, 21 Dec 2026 17:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kTwVNJND
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F871F000D9;
	Mon, 21 Dec 2026 17:28:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874129;
	bh=+jj97Sjo0tGM6On069jyt+yIgYSFsVXaCK/qo66ZaLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kTwVNJNDU/uDPIR9Vnthq5VxCrlVVHC+1Wa+Sy5WFP988AxSLhDqmRzOXfZbScIvw
	 xscFmudOXkTBQel6SeZRvalKaj5CT/uOzRm83uw02hulzEnq8Z6ts9RktpbfkBAfbo
	 ivxJ3lHBbxrkkXtqjtW4ZIiitgepGraAJgWElY6Kxr2c+5LID6txhd1ufXbBQ3hzq2
	 Sy0iRAjhJar/nKvKviQ0zcSgPgKnP7dX2IHZaFDKLZrBd6/MXWgweBYp1mG3aW15jh
	 bQBQBJOmSKQZbBNrqa9PgT4fAVrzUGxuseBwLcOuOBZbn6vg/7Lt2qNVddUrieqjLp
	 IPO++/FG5o0fA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Relja Vojvodic <Relja.Vojvodic@amd.com>,
	Dillon Varone <dillon.varone@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Update HDMI link rate and DSC handling for DCN60
Date: Mon, 21 Dec 2026 11:56:49 -0500
Message-ID: <20261221171316.1184659-494-sashal@kernel.org>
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

From: Relja Vojvodic <Relja.Vojvodic@amd.com>

[ Upstream commit f7b1e1654e4d766bd7838e6f4777ca8aecd8c228 ]

[WHAT]
- Updated switch cases to handle new link rates
- Reverted set stream attribute behaviour to DCN401 version to unblock
  DSC on DCN 60

Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Relja Vojvodic <Relja.Vojvodic@amd.com>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out tree, Linux 7.3.6.
DCN60 HDMI Fixed Rate Link (FRL) support is already in this tree, and
the patch corrects two failures on that path: HDMI Display Stream
Compression (DSC) is programmed and then immediately undone, and 16/20
Gbps links are treated as 10 Gbps or as an unspecified encoding.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [drm/amd/display] [Update] HDMI link-rate switch
cases and DCN60 DSC stream-attribute handling.

**Step 1.2:** Record: Reviewed-by: Dillon Varone
<dillon.varone@amd.com>. Signed-off-by: Relja Vojvodic, Alex Hung, Alex
Deucher. Tested-by: Dan Wheeler. No Fixes:, Reported-by:, Cc: stable, or
Link: tags. That absence is expected for a candidate under review.

**Step 1.3:** Record: The body says the switch cases now cover new FRL
rates, and stream-attribute programming is put back on the DCN401
function to unblock DSC on DCN60. No stack trace, no affected version
list. The failure mode is HDMI DSC not working, and higher FRL rates
being handled with the wrong bit rate.

**Step 1.4:** Record: This is a bug fix written as an update. "Unblock
DSC" is a functional failure, and the new switch cases fill holes for
rates this tree already defines and trains.

## Phase 2: Diff analysis

**Step 2.1:** Record: Seven files. `dc_link_exports.c` drops the `<=
HDMI_FRL_LINK_RATE_12GBPS` cap. `dcn30_fpu.c` and `dml1_frl_cap_chk.c`
add 16 and 20 Gbps nominal rates. `dc_dsc.c` adds 64 Gbps and 80 Gbps
aggregate bandwidth cases. `dcn60_dsc.c` changes `max_image_width` from
5184 to 5760 and rounds slice width up, including `dsc_padding`.
`dcn60_hpo_frl_stream_encoder.c` deletes
`hpo_enc60_set_hdmi_stream_attribute` (about 130 lines) and points
`.hdmi_frl_set_stream_attribute` at
`hpo_enc401_set_hdmi_stream_attribute`. `link_detection.c` honors
`debug.skip_detection_link_training` on the HDMI FRL path. Scope: one
display subsystem, surgical, net deletion.

**Step 2.2:** Record:
- Encoding check: rates above 12 Gbps returned
  `DC_LINK_ENCODING_UNSPECIFIED`. After the change, any rate at or above
  3 Gbps, including 16, 20, and 24, is `DC_LINK_ENCODING_HDMI_FRL`.
- FRL validators: 16 and 20 Gbps fell into `default` and were given
  10.0e9. They now get 16.0e9 and 20.0e9. In `dcn30_fpu.c`, an unknown
  rate leaves `r_bit_nominal` untouched. In `dml1_frl_cap_chk.c`,
  unknown rates use 20.0e9.
- DSC bandwidth table: 64000000 and 80000000 kbps used to return false.
  They now map to 4 lanes at 16 Gbps and 20 Gbps.
- DCN60 DSC: slice width becomes `(pic_width + dsc_padding +
  num_slices_h - 1) / num_slices_h`, the same formula already used in
  `dcn20_dsc.c`.
- Stream attribute: the DCN60 function always writes
  `FIFO_PIXEL_ENCODING_TYPE = 0`. The DCN401 function does not touch
  that field, and it calls `audio_info_immediate_update` only when
  `enc->afmt` is set.
- Detection: with `skip_detection_link_training` set, HDMI FRL detection
  is non-destructive, matching the existing DisplayPort path.

**Step 2.3:** Record: Logic/correctness bug. DCN60 HDMI DSC is
clobbered, and already-supported 16/20 Gbps rates are mis-rated. Not a
leak, race, or refcount bug.

**Step 2.4:** Record: The DSC function-pointer swap and the 16/20 Gbps
cases match the code already in this tree. Older rates 3–12 Gbps keep
the same nominal values. `max_image_width` inside `dsc60_construct` is
overwritten later. The `default: break` in `dcn30_fpu.c` leaves a zero
bit rate for 24 Gbps, which this driver does not select as the encoder
cap. Regression risk for existing 3–12 Gbps links is low.

## Phase 3: Git history

**Step 3.1:** Record: `dc_link_get_highest_encoding_format`'s 12 Gbps
ceiling came from `fdaf63d9a83ae` ("drm/amd/display: Add support for FRL
to DC core", Harry Wentland, 2026-04-24). The 16/20/24 Gbps enum values
came from `08d4acb07f6c5` the same day. DCN60 files were added by
`7f7d7ea1fa515` ("drm/amd/display: Add new sources for DCN6",
2026-08-06). All three commits are ancestors of HEAD.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: Recent history of these files is the DCN6 import
and earlier FRL enablement. This change is standalone. It does not say
"patch X/Y" and does not depend on the sibling "Update and revert FRL LT
Timeout behaviour" commit from the same author.

**Step 3.4:** Record: Author is Relja Vojvodic (AMD display). Reviewer
Dillon Varone and committer Alex Deucher are AMD display/GPU
maintainers. Dan Wheeler is the display tester named in Tested-by.

**Step 3.5:** Record: `hpo_enc401_set_hdmi_stream_attribute` is already
a non-static function, declared in `dcn401_hpo_frl_stream_encoder.h`,
and that header is already included by the DCN60 encoder file.
`dsc_config.dsc_padding` and `dc->debug.skip_detection_link_training`
already exist. The patch can apply on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: lore.kernel.org returned an Anubis challenge
(403), so the review thread itself was not readable. A public amd-gfx
pull for drm-next-7.4 (Alex Deucher, 10 Sep 2026) lists this exact
subject under Relja Vojvodic. Series revisions and any NAK could not be
read.

**Step 4.2:** Record: `b4 dig` needs a commit that is in the local git
object store. This commit is not in HEAD, so original recipients could
not be listed that way. The commit tags show AMD display review (Dillon
Varone), testing (Dan Wheeler), and maintainer sign-off (Alex Deucher).

**Step 4.3:** Record: No bugzilla or syzbot link. The failure is
described by the author and confirmed in this tree's call sequence, not
by an external report.

**Step 4.4:** Record: The same pull lists one other Relja Vojvodic
commit about FRL link-training timeout. The diff under review does not
touch that timeout code.

**Step 4.5:** Record: No stable-list discussion was retrieved. lore was
blocked.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `dc_link_get_highest_encoding_format`,
`hpo_fpu_enc3_validate_hdmi_frl_output_link`,
`calculate_compressed_active_time`, `convert_bandwidth_to_frl_params`,
`dsc60_construct`, `dsc60_prepare_config`,
`hpo_enc60_set_hdmi_stream_attribute` (removed),
`should_verify_link_capability_destructively`.

**Step 5.2:** Record:
- `dc_link_get_highest_encoding_format` feeds `frl_validate_mode_timing`
  and the bandwidth helpers in `link_validation.c`, `link_dpms.c`, and
  `link_dp_capability.c`.
- `hpo_fpu_enc3_validate_hdmi_frl_output_link` is called from
  `hpo_enc3_validate_hdmi_frl_output`. DCN30, DCN401, DCN42, and DCN60
  all use that validator.
- `calculate_compressed_active_time` is used by
  `frl_modified_pix_clock_for_dsc_padding`, which
  `dc_update_modified_pix_clock_for_dsc_with_padding` calls while
  building DSC padding.
- `convert_bandwidth_to_frl_params` is called from `setup_dsc_config`.
- `hdmi_frl_set_stream_attribute` runs from
  `setup_hpo_frl_stream_attribute` in `link/hwss/link_hwss_hpo_frl.c`.

**Step 5.3:** Record: The DCN60 attribute function writes
`FIFO_PIXEL_ENCODING_TYPE = 0` on every pixel format.
`hpo_enc401_hdmi_set_dsc_config` sets that same field to 1 when DSC is
enabled (`OPTC_DSC_ENABLED_444` or native subsampled). The DCN401
attribute function leaves the field alone.

**Step 5.4:** Record: Reachable from a normal HDMI modeset on DCN60.
`dcn60_init.c` sets `.enable_stream = dcn401_enable_stream`. Order in
`link_dpms.c`: `link_set_dpms_on_pre_enable_link` calls
`setup_stream_attribute` first; `link_set_dpms_on_post_enable_link` then
calls `link_set_dsc_on_stream` for HDMI FRL DSC, which programs the FIFO
for compression; then `hwss->enable_stream` calls
`setup_stream_attribute` again. The second call puts
`FIFO_PIXEL_ENCODING_TYPE` back to 0. That is the DSC unblock. Userspace
modesets hit this. Only DCN60 sets `IS_FRL_16G_CAPABLE` /
`IS_FRL_20G_CAPABLE` (`dcn60_dio_link_encoder.c`, including the fallback
that forces both bits to 1). Older encoders do not, so their negotiated
rate stays at or below 12 Gbps, where the shared switches are unchanged.

**Step 5.5:** Record: `dcn20_dsc.c` already uses the padded, rounded-up
slice-width formula. `frl_link_bandwidth_kbps` already returns 64000000
and 80000000 for 16 and 20 Gbps. `link_dpms.c` already programs the
symbol clocks for those rates. The missing pieces are the validator, the
DSC bandwidth table, and the encoding-format check.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. Every pre-change line
in the diff is present: the 12 Gbps ceiling, the 10 Gbps `default` arms,
`max_image_width = 5184`, `hpo_enc60_set_hdmi_stream_attribute`, and the
HDMI detection branch without the debug skip. The bug is in this tree.
It arrived with FRL in April 2026 and with DCN6 in August 2026, both
before 7.3.6.

**Step 6.2:** Record: Clean apply. The surrounding functions and symbols
the patch calls are already here. `dcn60_resource.c` sets
`dsc->max_image_width = 5760` immediately after `dsc60_construct`, so
that one line does not change runtime behavior. The encoder object is
allocated with `kzalloc_obj`, so `enc->afmt` is NULL and the extra audio
update in the DCN401 function does not run.

**Step 6.3:** Record: `git log` on these files shows no earlier fix for
the 16/20 Gbps nominal rates or for the DCN60 stream-attribute clobber.

## Phase 7: Subsystem

**Step 7.1:** Record: AMD GPU display driver
(`drivers/gpu/drm/amd/display`). Criticality: IMPORTANT for users of
DCN6 GPUs on HDMI. Peripheral relative to the whole kernel.

**Step 7.2:** Record: The DCN6 files were added in this release series
and are actively developed. The broken behavior shipped with that
initial DCN6 support.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. DCN6 HDMI FRL, especially modes
that need DSC or a 16/20 Gbps rate. DisplayPort and 3–12 Gbps links on
older DCN keep the same nominal-rate cases.

**Step 8.2:** Record: Trigger is a normal HDMI modeset on DCN60. DSC is
enabled, then `dcn401_enable_stream` reprograms stream attributes and
clears the compressed FIFO encoding. A 16 or 20 Gbps link, which this
encoder advertises, is validated and padded as if it were 10 Gbps, and
`setup_dsc_config` cannot map the 64/80 Gbps aggregates. An unprivileged
user with access to the DRM modeset interface can hit it.
`skip_detection_link_training` changes behavior only when
`DC_SKIP_DETECTION_LT` is set.

**Step 8.3:** Record: Failure mode is a bad HDMI picture: DSC left in
the uncompressed FIFO format, and high-rate modes rejected or timed with
the wrong bit rate. Severity HIGH for those displays. It is not a kernel
oops or a filesystem corruption bug.

**Step 8.4:** Record: Benefit is high for DCN6 HDMI users on this stable
tree, because the hardware support is already compiled in and the high-
rate/DSC path does not work. Risk is low: the shared switches do not
change 3–12 Gbps results, the deleted function is replaced by the DCN401
function DCN42 already uses, and the encoder's `afmt` pointer is NULL.
The 24 Gbps `default` arm is incomplete, and link-cap selection in
`hdmi_frl_retrieve_link_cap` never promotes the encoder to 24 Gbps.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: DSC programming is undone on the real DCN60 modeset path; 16/20
  Gbps rates are already trained and clocked but scored as 10 Gbps;
  encoding above 12 Gbps is reported as unspecified; the DSC bandwidth
  helper rejects the aggregates those rates produce; the slice-width
  formula matches DCN20; the patch is small, tested, and reviewed; it
  matches this tree.
- Against: the commit text says "new link rates"; 24 Gbps still has no
  explicit case; `max_image_width` is a no-op here; the detection change
  is debug-only; the mailing-list thread body could not be fetched.
- Unresolved: full lore discussion, and whether AMD's test hit 24 Gbps.

**Step 9.2:** Stable rules:
1. Obviously correct and tested? PASS. The FIFO clobber follows from the
   call order in this tree. Tested-by Dan Wheeler is in the commit. The
   3–12 Gbps cases are unchanged.
2. Fixes a real bug that affects users? PASS. DCN60 HDMI DSC and 16/20
   Gbps validation are wrong on hardware this tree already supports.
3. Important issue? PASS. Broken HDMI output and wrong DSC timing on a
   supported GPU. HIGH, not a panic.
4. Small and contained? PASS. Seven files in amdgpu display, mostly case
   labels, and a net deletion of a duplicate function.
5. No new features or APIs? PASS. No new ioctl, parameter, or driver.
   The rates are already in the enum and in the DCN60 encoder.
6. Can apply to the local tree? PASS. Pre-image matches v7.3.6 and the
   callees exist.

**Step 9.3:** Record: Not a device-ID, quirk, device-tree, build, or
documentation exception. It qualifies as a bug fix.

**Step 9.4:** The DCN60 HDMI path in 7.3.6 programs DSC and then clears
it, and it miscomputes every link above 12 Gbps that the same driver
already negotiates. The patch is the correction for that code, and it
does not depend on later 7.4 DSC sequencing rework.

Verification:
- [Phase 1] Parsed the supplied message: Reviewed-by Dillon Varone,
  Tested-by Dan Wheeler, SOB Relja Vojvodic / Alex Hung / Alex Deucher.
  No Fixes, Reported-by, or Cc: stable.
- [Phase 2] Diff matches the tree: 12 Gbps ceiling at
  `dc_link_exports.c:371-372`; 10 Gbps `default` in
  `dcn30_fpu.c:776-778` and `dml1_frl_cap_chk.c:682-684`;
  `convert_bandwidth_to_frl_params` ends at 48000000; `dcn60_dsc.c:63`
  is 5184 and slice width is integer division at line 184;
  `dcn60_hpo_frl_stream_encoder.c:37` defines
  `hpo_enc60_set_hdmi_stream_attribute` and line 324 installs it;
  `link_detection.c:978-998` has no HDMI `skip_detection_link_training`
  arm.
- [Phase 2] DCN401 attribute function
  (`dcn401_hpo_frl_stream_encoder.c:192`) does not write
  `FIFO_PIXEL_ENCODING_TYPE`. DSC config at lines 500-515 sets it to 1
  when DSC is on. DCN60 attribute function writes 0 at lines 55-70.
- [Phase 2] `dcn20_dsc.c:419` already has the padded ceiling slice-width
  formula.
- [Phase 3] `git blame` on the encoding check: `fdaf63d9a83ae`. Enum
  16/20/24 Gbps: `08d4acb07f6c5`. DCN60 file added by `7f7d7ea1fa515`
  (2026-08-06). `git merge-base --is-ancestor` was not required; those
  commits appear in `git log` of the files and HEAD is `1a0388846138e`
  Linux 7.3.6.
- [Phase 3] No Fixes: tag to follow.
- [Phase 4] Web search found the commit title in Alex Deucher's drm-
  next-7.4 pull (10 Sep 2026). lore fetch blocked by Anubis. `b4` 0.16.0
  is installed; `b4 dig` was not run because the commit object is not in
  this repository.
- [Phase 5] Call order verified in `link_dpms.c:2571`
  (`setup_stream_attribute`), `link_dpms.c:2711-2713`
  (`link_set_dsc_on_stream` for HDMI FRL DSC), `link_dpms.c:2736`
  (`enable_stream`). `dcn60_init.c:37` assigns `dcn401_enable_stream`,
  which calls `setup_stream_attribute` again at `dcn401_hwseq.c:935`.
- [Phase 5] `frl_params` is zero-initialized at
  `dcn30_hpo_frl_stream_encoder.c:842`, so the new `default: break`
  stores 0 rather than an uninitialized value. `IS_FRL_16G_CAPABLE` is
  set only in `dcn60_dio_link_encoder.c`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `dsc60_construct` is called
  only from `dcn60_resource.c:1799`, and line 1802 then sets
  `max_image_width = 5760`. Encoder allocation is `kzalloc_obj` at
  `dcn60_resource.c:1463`. `skip_detection_link_training` exists at
  `dc.h:1149` and is set from `DC_SKIP_DETECTION_LT` in
  `amdgpu_dm.c:675-676`.
- [Phase 8] Failure mode: HDMI DSC FIFO forced back to uncompressed
  after DSC programming, and 16/20 Gbps math uses 10 Gbps. Severity HIGH
  for DCN6 HDMI, not a panic.
- UNVERIFIED: Review-thread comments, NAKs, and any stable nomination
  beyond the tags in the commit message. Those did not drive the
  decision; the call order and the rate tables in this tree did.

**YES**

 .../drm/amd/display/dc/core/dc_link_exports.c |   3 +-
 .../drm/amd/display/dc/dml/dcn30/dcn30_fpu.c  |  18 ++-
 .../drm/amd/display/dc/dml/dml1_frl_cap_chk.c |   8 +-
 drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c   |   8 ++
 .../drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c  |   4 +-
 .../hpo/dcn60/dcn60_hpo_frl_stream_encoder.c  | 131 +-----------------
 .../drm/amd/display/dc/link/link_detection.c  |   2 +
 7 files changed, 37 insertions(+), 137 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
index 14fc4ef482f16..4a316ddd36dcc 100644
--- a/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
+++ b/drivers/gpu/drm/amd/display/dc/core/dc_link_exports.c
@@ -368,8 +368,7 @@ enum dc_link_encoding_format dc_link_get_highest_encoding_format(const struct dc
 
 		if (frl_link_settings->frl_link_rate == HDMI_FRL_LINK_RATE_DISABLE)
 			return DC_LINK_ENCODING_HDMI_TMDS;
-		else if (frl_link_settings->frl_link_rate >= HDMI_FRL_LINK_RATE_3GBPS &&
-				frl_link_settings->frl_link_rate <= HDMI_FRL_LINK_RATE_12GBPS)
+		else if (frl_link_settings->frl_link_rate >= HDMI_FRL_LINK_RATE_3GBPS)
 			return DC_LINK_ENCODING_HDMI_FRL;
 	}
 
diff --git a/drivers/gpu/drm/amd/display/dc/dml/dcn30/dcn30_fpu.c b/drivers/gpu/drm/amd/display/dc/dml/dcn30/dcn30_fpu.c
index 6f5a11d378992..b8e5985f93077 100644
--- a/drivers/gpu/drm/amd/display/dc/dml/dcn30/dcn30_fpu.c
+++ b/drivers/gpu/drm/amd/display/dc/dml/dcn30/dcn30_fpu.c
@@ -774,12 +774,19 @@ void hpo_fpu_enc3_validate_hdmi_frl_output_link(struct hpo_frl_stream_encoder *e
 		frl_params->r_bit_nominal = 8.0e9;
 		break;
 	case HDMI_FRL_LINK_RATE_10GBPS:
-	default:
 		frl_params->r_bit_nominal = 10.0e9;
 		break;
 	case HDMI_FRL_LINK_RATE_12GBPS:
 		frl_params->r_bit_nominal = 12.0e9;
 		break;
+	case HDMI_FRL_LINK_RATE_16GBPS:
+		frl_params->r_bit_nominal = 16.0e9;
+		break;
+	case HDMI_FRL_LINK_RATE_20GBPS:
+		frl_params->r_bit_nominal = 20.0e9;
+		break;
+	default:
+		break;
 	}
 
 	if (timing->flags.DSC &&
@@ -802,12 +809,19 @@ void hpo_fpu_enc3_validate_hdmi_frl_output_link(struct hpo_frl_stream_encoder *e
 			frl_params->r_bit_nominal = 8.0e9;
 			break;
 		case HDMI_FRL_LINK_RATE_10GBPS:
-		default:
 			frl_params->r_bit_nominal = 10.0e9;
 			break;
 		case HDMI_FRL_LINK_RATE_12GBPS:
 			frl_params->r_bit_nominal = 12.0e9;
 			break;
+		case HDMI_FRL_LINK_RATE_16GBPS:
+			frl_params->r_bit_nominal = 16.0e9;
+			break;
+		case HDMI_FRL_LINK_RATE_20GBPS:
+			frl_params->r_bit_nominal = 20.0e9;
+			break;
+		default:
+			break;
 		}
 	}
 
diff --git a/drivers/gpu/drm/amd/display/dc/dml/dml1_frl_cap_chk.c b/drivers/gpu/drm/amd/display/dc/dml/dml1_frl_cap_chk.c
index da2c92e5c02f5..bfbc64163d015 100644
--- a/drivers/gpu/drm/amd/display/dc/dml/dml1_frl_cap_chk.c
+++ b/drivers/gpu/drm/amd/display/dc/dml/dml1_frl_cap_chk.c
@@ -680,12 +680,18 @@ static double calculate_compressed_active_time(uint32_t h_active,
 		r_bit_nominal = 8.0e9;
 		break;
 	case FRL_LINK_RATE_10GBPS:
-	default:
 		r_bit_nominal = 10.0e9;
 		break;
 	case FRL_LINK_RATE_12GBPS:
 		r_bit_nominal = 12.0e9;
 		break;
+	case FRL_LINK_RATE_16GBPS:
+		r_bit_nominal = 16.0e9;
+		break;
+	case FRL_LINK_RATE_20GBPS:
+	default:
+		r_bit_nominal = 20.0e9;
+		break;
 	}
 
 	f_tb_average = pix_clk / (h_active + h_blank)
diff --git a/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c b/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c
index ba4988118c689..febb6af43827a 100644
--- a/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c
+++ b/drivers/gpu/drm/amd/display/dc/dsc/dc_dsc.c
@@ -1290,6 +1290,14 @@ static bool convert_bandwidth_to_frl_params(
 		*num_lanes = 4;
 		*frl_rate = 12000;
 		break;
+	case 64000000:
+		*num_lanes = 4;
+		*frl_rate = 16000;
+		break;
+	case 80000000:
+		*num_lanes = 4;
+		*frl_rate = 20000;
+		break;
 	default:
 		return false;
 	}
diff --git a/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c b/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c
index 0cfedd4268c67..5bb4ed1d1ba73 100644
--- a/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c
+++ b/drivers/gpu/drm/amd/display/dc/dsc/dcn60/dcn60_dsc.c
@@ -60,7 +60,7 @@ void dsc60_construct(struct dcn60_dsc *dsc,
 	dsc->dsc_shift = dsc_shift;
 	dsc->dsc_mask = dsc_mask;
 
-	dsc->max_image_width = 5184;
+	dsc->max_image_width = 5760;
 }
 
 static void dsc60_init_reg_values(struct dsc60_reg_values *reg_vals)
@@ -181,7 +181,7 @@ static bool dsc60_prepare_config(const struct dsc_config *dsc_cfg, struct dsc60_
 
 	// TODO: in addition to validating slice height (pic height must be divisible by slice height),
 	// see what happens when the same condition doesn't apply for slice_width/pic_width.
-	dsc_reg_vals->pps.slice_width = (u16)(dsc_cfg->pic_width / dsc_cfg->dc_dsc_cfg.num_slices_h);
+	dsc_reg_vals->pps.slice_width = (u16)((dsc_cfg->pic_width + dsc_cfg->dsc_padding + dsc_cfg->dc_dsc_cfg.num_slices_h - 1) / dsc_cfg->dc_dsc_cfg.num_slices_h);
 	dsc_reg_vals->pps.slice_height = (u16)(dsc_cfg->pic_height / dsc_cfg->dc_dsc_cfg.num_slices_v);
 
 	ASSERT(dsc_reg_vals->pps.slice_height * dsc_cfg->dc_dsc_cfg.num_slices_v == dsc_cfg->pic_height);
diff --git a/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c b/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c
index 3f3704b68021a..bded65896ef51 100644
--- a/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c
+++ b/drivers/gpu/drm/amd/display/dc/hpo/dcn60/dcn60_hpo_frl_stream_encoder.c
@@ -32,135 +32,6 @@
 
 #define VBI_LINE_0 0
 
-/* setup stream encoder in hdmi mode */
-/* Precondition: link is trained */
-static void hpo_enc60_set_hdmi_stream_attribute(
-	struct hpo_frl_stream_encoder *enc,
-	struct dc_crtc_timing *crtc_timing,
-	struct frl_borrow_params *borrow_params,
-	int odm_combine_num_segments)
-{
-	(void)odm_combine_num_segments;
-	uint32_t h_active;
-	uint32_t h_blank;
-	struct dcn401_hpo_frl_stream_encoder *enc401 = DCN401_HPO_FRL_STRENC_FROM_HPO_FRL_STRENC(enc);
-
-	DC_LOG_DEBUG("Entering [%s]\n", __func__);
-
-	/* Configure pixel encoding */
-	switch (crtc_timing->pixel_encoding) {
-	case PIXEL_ENCODING_YCBCR422:
-		REG_UPDATE(HDMI_TB_ENC_PIXEL_FORMAT,
-				HDMI_PIXEL_ENCODING, 1);
-		REG_UPDATE_2(HDMI_STREAM_ENC_CLOCK_RAMP_ADJUSTER_FIFO_STATUS_CONTROL0,
-				FIFO_PIXEL_ENCODING_TYPE, 0,
-				FIFO_UNCOMPRESSED_PIXEL_FORMAT, 0);
-		break;
-	case PIXEL_ENCODING_YCBCR420:
-		REG_UPDATE(HDMI_TB_ENC_PIXEL_FORMAT,
-				HDMI_PIXEL_ENCODING, 2);
-		REG_UPDATE_2(HDMI_STREAM_ENC_CLOCK_RAMP_ADJUSTER_FIFO_STATUS_CONTROL0,
-				FIFO_PIXEL_ENCODING_TYPE, 0,
-				FIFO_UNCOMPRESSED_PIXEL_FORMAT, 1);
-		break;
-	default:
-		REG_UPDATE(HDMI_TB_ENC_PIXEL_FORMAT,
-				HDMI_PIXEL_ENCODING, 0);
-		REG_UPDATE_2(HDMI_STREAM_ENC_CLOCK_RAMP_ADJUSTER_FIFO_STATUS_CONTROL0,
-				FIFO_PIXEL_ENCODING_TYPE, 0,
-				FIFO_UNCOMPRESSED_PIXEL_FORMAT, 0);
-		break;
-	}
-
-	/* Configure color depth */
-	switch (crtc_timing->display_color_depth) {
-	case COLOR_DEPTH_888:
-		REG_UPDATE_2(HDMI_TB_ENC_PIXEL_FORMAT,
-				HDMI_DEEP_COLOR_DEPTH, 0,
-				HDMI_DEEP_COLOR_ENABLE, 0);
-		break;
-	case COLOR_DEPTH_101010:
-		if (crtc_timing->pixel_encoding == PIXEL_ENCODING_YCBCR422) {
-			REG_UPDATE_2(HDMI_TB_ENC_PIXEL_FORMAT,
-					HDMI_DEEP_COLOR_DEPTH, 1,
-					HDMI_DEEP_COLOR_ENABLE, 0);
-		} else {
-			REG_UPDATE_2(HDMI_TB_ENC_PIXEL_FORMAT,
-					HDMI_DEEP_COLOR_DEPTH, 1,
-					HDMI_DEEP_COLOR_ENABLE, 1);
-		}
-		break;
-	case COLOR_DEPTH_121212:
-		if (crtc_timing->pixel_encoding == PIXEL_ENCODING_YCBCR422) {
-			REG_UPDATE_2(HDMI_TB_ENC_PIXEL_FORMAT,
-					HDMI_DEEP_COLOR_DEPTH, 2,
-					HDMI_DEEP_COLOR_ENABLE, 0);
-		} else {
-			REG_UPDATE_2(HDMI_TB_ENC_PIXEL_FORMAT,
-					HDMI_DEEP_COLOR_DEPTH, 2,
-					HDMI_DEEP_COLOR_ENABLE, 1);
-		}
-		break;
-	default:
-		break;
-	}
-
-	/* When compression active, CD/PP/Phase field shall be zero in GCP */
-	if (crtc_timing->flags.DSC) {
-		REG_UPDATE_2(HDMI_TB_ENC_PIXEL_FORMAT,
-				HDMI_DEEP_COLOR_DEPTH, 0,
-				HDMI_DEEP_COLOR_ENABLE, 0);
-	}
-
-	/* Configure horizontal active and blank size */
-	h_active = crtc_timing->h_addressable + crtc_timing->h_border_left + crtc_timing->h_border_right;
-	h_blank = crtc_timing->h_total - h_active;
-
-	if (crtc_timing->pixel_encoding == PIXEL_ENCODING_YCBCR420 ||
-			crtc_timing->pixel_encoding == PIXEL_ENCODING_YCBCR422) {
-		h_active /= 2;
-		h_blank /= 2;
-	}
-
-	REG_SET_2(HDMI_TB_ENC_H_ACTIVE_BLANK, 0,
-			HDMI_H_ACTIVE, h_active,
-			HDMI_H_BLANK, h_blank);
-
-	/* Configure borrow parameters */
-	REG_UPDATE(HDMI_TB_ENC_MODE,
-			HDMI_BORROW_MODE, borrow_params->borrow_mode);
-	REG_UPDATE(HDMI_TB_ENC_PACKET_CONTROL,
-			HDMI_MAX_PACKETS_PER_LINE, borrow_params->audio_packets_line);
-	REG_SET_2(HDMI_TB_ENC_HC_ACTIVE_BLANK, 0,
-			HDMI_HC_ACTIVE, borrow_params->hc_active_target,
-			HDMI_HC_BLANK, borrow_params->hc_blank_target);
-
-	/* Enable transmission of General Control packet on every frame */
-	REG_UPDATE_2(HDMI_TB_ENC_VBI_PACKET_CONTROL1,
-		HDMI_GC_CONT, 1,
-		HDMI_GC_SEND, 1);
-
-	/* Disable Audio Content Protection packet transmission */
-	/* TODO: review if this needs to be here */
-	REG_UPDATE(HDMI_TB_ENC_VBI_PACKET_CONTROL1, HDMI_ACP_SEND, 0);
-
-	/* Enable Audio InfoFrame packet transmission. */
-	REG_UPDATE(HDMI_TB_ENC_VBI_PACKET_CONTROL1, HDMI_AUDIO_INFO_SEND, 1);
-
-	/* update double-buffered AUDIO_INFO registers immediately */
-//	ASSERT(enc->afmt);
-//	enc->afmt->funcs->audio_info_immediate_update(enc->afmt);
-
-	/* Select line number on which to send Audio InfoFrame packets */
-	REG_UPDATE(HDMI_TB_ENC_VBI_PACKET_CONTROL1, HDMI_AUDIO_INFO_LINE,
-				VBI_LINE_0 + 2);
-
-	/* set HDMI GC AVMUTE */
-	REG_UPDATE(HDMI_TB_ENC_GC_CONTROL, HDMI_GC_AVMUTE, 0);
-
-	DC_LOG_DEBUG("Exiting [%s]\n", __func__);
-}
-
 static void hpo_enc60_audio_mute_control(
 	struct hpo_frl_stream_encoder *enc,
 	bool mute)
@@ -321,7 +192,7 @@ static const struct hpo_frl_stream_encoder_funcs dcn401_str_enc_funcs = {
 	.hdmi_frl_enable		= hpo_enc401_enable,
 	.hdmi_frl_unblank		= hpo_enc401_unblank,
 	.hdmi_frl_blank			= hpo_enc401_blank,
-	.hdmi_frl_set_stream_attribute	= hpo_enc60_set_hdmi_stream_attribute,
+	.hdmi_frl_set_stream_attribute	= hpo_enc401_set_hdmi_stream_attribute,
 	.validate_hdmi_frl_output	= hpo_enc3_validate_hdmi_frl_output,
 	.update_hdmi_info_packets	= hpo_enc401_update_hdmi_info_packets,
 	.stop_hdmi_info_packets		= hpo_enc401_stop_hdmi_info_packets,
diff --git a/drivers/gpu/drm/amd/display/dc/link/link_detection.c b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
index 24f9ecd2acb3b..699c5fff21831 100644
--- a/drivers/gpu/drm/amd/display/dc/link/link_detection.c
+++ b/drivers/gpu/drm/amd/display/dc/link/link_detection.c
@@ -995,6 +995,8 @@ static bool should_verify_link_capability_destructively(struct dc_link *link,
 					}
 				}
 			}
+		} else if (link->dc->debug.skip_detection_link_training) {
+			destrictive = false;
 		}
 	}
 
-- 
2.53.0

