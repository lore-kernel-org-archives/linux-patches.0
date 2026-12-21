Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873331;
	b=ql+gsXWgz9gS8wsenVH+2sWz04F/EP2yp8KFQghd28Mwa2DqUuxjAyDr2vokD42NIhUQ
	 Ly5TRjjjVW3lxgRIVg+DBr4qVXpMLyGoXfCpED4kNzwMn9oqCjbCD1Pa551Owc1EeyBd9
	 rOD0XMK99vYcQ3feOaPH7QplEbFBCp69q4aLQPK29vhsBOpcMJk75W9WZJNaFs22aqpwz
	 C5vgITmBB0eQgPs/1KfrDXB9Acs78+3IrLEGs6AxtPKXsKBUC15gX/gCyMyDYae+hIACk
	 uKkSMxfGidvMEPCraHSNfIBbY7Pj1lRhdtrI7YMdN7OFeDcNVmhSPB5ODYPRvX41kpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Y3yqyT6/tCxnhbTX838CSONUiGzMz8IC2ZX9aCVb1aI=;
	b=4wZVCeRwMdaKKxmZMhAOSdPguZjc9mcJUvzrJyunnmmUh9Kv51lk4qrQVoEHbJck9X63
	 nmOB1lbSt3jO7k2vgQezLig7rXh0vhu5tf1ODQG4m0rjhzxsfR4+JN5FgRZzOEBz+pnLz
	 F2F9pZhBElHfhoL2lFQJ5KqBMxi7jXEJKildI88ABd8qGjeqCRg6F2gX2F8ZBl7I4zU/R
	 FEAKM6SuwqP6KGFLBrt4YjQwJOTAgt5jIAe/PwL3PbkV4h6CZ4Uhg7UeDJ9bbHAB9VIMK
	 ruPfNA+615UfjTTv5vt+NOhgMKBQngu0jHc7ilAc8TBuvoX9PSglwibb4fvmoelSc8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOcwSR2W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92330606F661;
	Mon, 21 Dec 2026 17:15:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOcwSR2W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8471C1F000D9;
	Mon, 21 Dec 2026 17:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873331;
	bh=Y3yqyT6/tCxnhbTX838CSONUiGzMz8IC2ZX9aCVb1aI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KOcwSR2WS00Bk4aS3JDap3jboTCCaKQuLWGp7zGMJRZb8AnGOcbkfjzsCRkzlUHbx
	 3ANTwOiaqCpbhK1vPyhP/26HiRrA51m3VXCrNi/soOfe3mtZwvs11hoh5W1byNKvu/
	 K3pBlQuy3LWpAbGpei7BS/BQqX8F4CK92u2pB79W4gHETHeb8vkcRly3oF9kt2n9jR
	 gXarMxcAqoXCKkWqy+OMsegFy4tn9vl55Q3pptvC7jS842IiJhrM0LNnqDjM8gpl4t
	 d47qsgvEPf8/HrrGMJjXgMD0QF6UbIxJ+i5QmhDq9n7H+6vJDWczpHlsQlucBBEsew
	 mPSDCcYTlbuWQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dillon Varone <Dillon.Varone@amd.com>,
	Austin Zheng <austin.zheng@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix mismatch number of OPP/DPP accounting
Date: Mon, 21 Dec 2026 11:49:48 -0500
Message-ID: <20261221171316.1184659-73-sashal@kernel.org>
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

From: Dillon Varone <Dillon.Varone@amd.com>

[ Upstream commit 875d9edba63daaff064d8f9d9c3dbbed077b56ff ]

[WHY&HOW]
For cases where number of OPP/DPP mismatch, like 4 planes, 1 stream on
a 3 OPP ASIC, mode support would previously fail citing lack of OPP's.
This is incorrect, as the configuration only needs 1 OPP but 4 DPP's.

Reviewed-by: Austin Zheng <austin.zheng@amd.com>
Signed-off-by: Dillon Varone <Dillon.Varone@amd.com>
Signed-off-by: Ivan Lipski <ivan.lipski@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. This commit should be backported. It
fixes a real modeset failure on DCN42B, which this tree already
supports: four planes on one stream are rejected even though that ASIC
has four DPPs and only needs one OPP.

## Phase 1: Commit message forensics

Record: [drm/amd/display] [Fix] Correct OPP versus DPP accounting in DML
mode support so a configuration that needs more DPPs than OPPs is not
rejected.

Tags present:
- Reviewed-by: Austin Zheng
- Signed-off-by: Dillon Varone (author), Ivan Lipski, Alex Deucher
  (amdgpu maintainer)
- Tested-by: Dan Wheeler (AMD display validation)
- No Fixes:, Reported-by:, Cc: stable, or Link: tag. Absence of those
  tags is expected for this review.

The body describes a concrete failure: 4 planes and 1 stream on a 3-OPP
ASIC fail mode support for lack of OPPs. The configuration only needs 1
OPP and 4 DPPs. No stack trace and no version range. This is a direct
bug fix, not cleanup language.

## Phase 2: Diff analysis

Files:
- `dcn42b_soc_bb.h` — designated-initializer reorder, and upstream adds
  `urgent_out_of_order_return_per_channel_pixel_only_bytes = 4096`
- `dml2_core_dcn4_calcs.c` — drop the OPP half of the ODM pipe check;
  count OPPs per stream instead of per plane
- `dml2_core_dcn5_funcs_initialize.c` — `max_num_opp` from `otg_count`
  rather than `pipe_count`
- `dml2_core_dcn5_funcs_mode_support.c` — set `NoOfOPP` from ODM mode
  and enforce the OPP limit
- `dml2_core_dcn6_funcs_initialize.c` — same `max_num_opp = otg_count`,
  plus a base value of 4
- `dml2_core_dcn6_funcs_mode_support.c` — same per-stream OPP accounting
  as DCN5

Scope: one logic correction copied across the DCN4, DCN5, and DCN6 mode-
support paths. The diff is larger than 100 lines with context because of
signature plumbing and a large header hunk.

Before, DCN4 sums `NoOfOPP[k]` over every plane, and `NoOfOPP` is 1 even
when several planes share a stream. After, OPP count for a stream is the
max `NoOfOPP` among planes on that stream, then those per-stream values
are summed. DPP count stays a sum over planes. `ValidateODMMode` stops
comparing `NumberOfDPPRequired` against the OPP budget. During the per-
plane loop `TotalNumberOfActiveOPP` is never incremented (it stays 0),
so that clause was only `NumberOfDPPRequired > MaxNumOPP` for the
current surface. The final check still rejects ODM 4:1 on a 3-OPP part
because `NoOfOPP` is set from the same ODM mode.

Category: logic/correctness. `NoOfOPP` is 1 per plane unless ODM combine
sets it to 2, 3, or 4, and MPC combine raises DPP count without raising
OPP count. Summing OPPs per plane over-counts whenever more than one
plane feeds a stream.

Quality: the model matches the hardware (OPPs belong to the stream/OTG,
DPPs belong to planes). It allows configs the old check rejected. A
single surface that needs more OPPs than the ASIC has is still rejected
later. Regression risk is low on DCN4. The header reorder does not
change values under designated initializers. This tree already sets
`urgent_out_of_order_return_per_channel_pixel_only_bytes` to 4096, so
that hunk is not a behavior fix here.

## Phase 3: Git history

The bad sum was added by `610cf76e9453b7` ("drm/amd/display: Add opp
count validation to dml2.1", Dmytro Laktyushkin, 2025-10-28). `git
merge-base --is-ancestor` confirms it is in HEAD. DCN4 already sets
`max_num_opp = ip_caps->otg_count` (`2c5f15ee2c7605`, also in HEAD).
DCN42B resource and bounding box are in HEAD (`a3d3758b2ee1`,
`eb778d928b7b6`, 2026-06-03).

No Fixes: tag. There is no intermediate fix of this accounting in this
tree: `git log --grep` on `drivers/gpu/drm/amd/display` does not contain
this subject, and the current DCN4 code still sums `NoOfOPP` per plane.

Dillon Varone is a regular DML contributor in this tree (fill-latency
fix, DWB validation, and others). The change is standalone. It was patch
70/82 of the 17 Aug 2026 DC weekly bundle, not patch N of a dependent
series. `dml_core_mode_support` already declares `unsigned int k, m, n`,
so the new loop compiles. `num_planes`, `num_streams`, `NoOfOPP`, and
`TotalNumberOfActiveOPP` already exist.

## Phase 4: Mailing list

No commit SHA in this checkout, so `b4 dig` was not run. The submission
is the 18 Aug 2026 amd-gfx mail, later pulled for drm-next-7.4 and
present in linux-yocto-dev history dated 2026-08-25. Later history of
`dml2_core_dcn4_calcs.c` through 2026-10-27 does not revert it. Review
tags match the commit message. No NAK and no stable nomination were
visible in the fetched thread text.

## Phase 5: Call chain

Functions touched: `ValidateODMMode`, `CalculateODMMode`,
`dml_core_mode_support`, `patch_ip_params_with_ip_caps` (DCN5 and DCN6),
`dcn5_ms_calculate_num_of_dpp_required`,
`dcn5_ms_check_total_available_pipes_support`,
`dcn6_ms_calculate_num_of_dpp_required`,
`dcn6_ms_check_total_available_pipes_support`.

`dml2_project_dcn42` (DCN 4.2 and 4.2B) uses `core_dcn4_mode_support`,
which calls `dml_core_mode_support`. `TotalAvailablePipesSupport` is
required for `ModeSupport` (`dml2_core_dcn4_calcs.c` around line 9695).
A false result fails the mode. That path is the atomic modeset check for
those GPUs. Cursor is a field on the plane, not an extra DML plane, so
the trigger is real overlay/MPO planes, not the cursor.

## Phase 6: This tree

`git describe HEAD` is v7.3.6 (`VERSION = 7`, `PATCHLEVEL = 3`,
`SUBLEVEL = 6`). The buggy DCN4 sum is present. DCN42B caps in this tree
are `pipe_count = 4`, `otg_count = 3`, and `res_cap_dcn42b` is `num_dpp
= 4`, `num_opp = 3`. `dcn42b_get_ip_caps` copies those caps, and DCN4
init sets `max_num_opp = otg_count`, so the limit is 3. Four planes at
`NoOfOPP = 1` sum to 4 and fail. The driver still advertises `max_planes
= pipe_count` (4).

DCN42 and DCN401 have equal DPP and OPP counts, so the OPP sum cannot
fail unless the DPP sum also fails (`NoOfOPP[k] <= NoOfDPP[k]`). The
user-visible extra failure is DCN42B. DCN 6.0 is mapped to the DCN6
mode-support path, but `dcn6_test_initialize_ip_caps` zeroes the caps,
so `max_num_dpp` is already taken from `pipe_count == 0` before this
patch. The new OPP check does not newly break a working DCN6 path. No
DCE version in `dml21_dcn_revision_to_dml2_project_id` selects DCN5.

The C hunks match this tree. The `dcn42b_soc_bb.h` hunk does not: this
file already initializes `pixel_only_bytes` to 4096, and the rest is
field order. Drop that hunk. No other fix for this accounting is in the
tree.

## Phase 7: Subsystem

AMD display DML, inside drm/amd. Important for users of that GPU, not
core kernel. The DML files are actively changing on this branch.

## Phase 8: Impact and risk

Affected users: DCN42B (`AMDGPU_FAMILY_GC_11_5_0` with
`ASICREV_IS_DCN4A_SOC_VAR_B`), which this tree already probes. Trigger:
a modeset whose plane count on one stream makes the per-plane OPP sum
exceed 3 while the DPP sum still fits. The stated case is 4 planes, 1
stream. Same failure for two planes in ODM 2:1 (4 DPPs, OPP sum 4, real
OPP need 2). Reachable by a user who can modeset. Not an unprivileged
security bug.

Failure: `ModeSupport` is false, so the atomic commit is rejected. The
4th plane the driver advertises cannot be used on one display. Severity
is HIGH for that hardware (broken advertised capability), not a panic or
corruption.

Benefit is high for DCN42B. Risk is low: the accounting matches OPP-per-
stream, the stricter single-surface ODM limit remains, and the header
change should not be applied here.

## Phase 9: Synthesis

For: real modeset failure on hardware this tree supports; fix matches
the hardware; tested and reviewed; buggy commit and DCN42B support are
both in 7.3.6; C changes apply to the current functions.

Against: diff is over the 100-line-with-context guideline because the
same change is repeated for DCN5 and DCN6 and the header hunk is bulky;
header hunk conflicts and is unnecessary here; not a crash, leak, or
CVE; DCN6 caps in this tree are still the zeroed test initializer.

Stable checklist:
1. Obviously correct and tested? PASS. Accounting matches stream OPPs
   versus plane DPPs, and Dan Wheeler tested it.
2. Fixes a real bug that affects users? PASS. DCN42B mode support
   rejects a valid 4-plane, 1-stream config.
3. Important? PASS as an "oh, that's not good" hardware failure (modeset
   rejected). Not a crash or security bug.
4. Small and contained? FAIL on the strict 100-line-with-context count.
   The logic itself is one contained correction, not a refactor.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS for the C files. The bounding-box hunk
   should be dropped.

Not a device-ID, quirk, DT, build, or docs exception. It is a display
validation bugfix for hardware already enabled in this tree.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message. No
  Fixes:, Reported-by:, or Cc: stable.
- [Phase 2] Compared each hunk with the checked-out functions. DCN4
  still sums `NoOfOPP` per plane at `dml2_core_dcn4_calcs.c` lines
  8683–8692 and fails `ModeSupport` when `TotalAvailablePipesSupport` is
  false (line 9695).
- [Phase 2] Confirmed `TotalNumberOfActiveOPP` is zeroed before the
  plane loop and not incremented inside it, so the removed ODM clause is
  not a running OPP total.
- [Phase 3] `git blame` on that sum: `610cf76e9453b7`. `git merge-base
  --is-ancestor 610cf76e9453b7 HEAD` succeeded. Same for
  `2c5f15ee2c7605` and `eb778d928b7b6`.
- [Phase 3] `git log --grep='mismatch number of OPP'` and
  `--grep='OPP/DPP'` under `drivers/gpu/drm/amd/display` returned
  nothing.
- [Phase 4] Web search found the 18 Aug 2026 amd-gfx submission and the
  drm-next-7.4 pull. linux-yocto-dev log (page generated 2026-11-14)
  shows the commit on 2026-08-25 and no revert of it through 2026-10-27.
  `b4 dig` not run: commit is not in this checkout.
- [Phase 5] `dml2_core_factory.c`: `dml2_project_dcn42` uses
  `core_dcn4_mode_support`. `dml21_translation_helper.c` maps
  `DCN_VERSION_4_2` and `DCN_VERSION_4_2B` to that project.
- [Phase 6] `git describe HEAD` is v7.3.6. `res_cap_dcn42b` is 4 DPP / 3
  OPP. `dml2_dcn42b_max_ip_caps` is `pipe_count = 4`, `otg_count = 3`.
  Header already has `pixel_only_bytes = 4096`.
- [Phase 6] DCN6 `dcn6_test_initialize_ip_caps` memsets caps to zero.
  DCN5 is not selected by any `dce_version` in the translation helper.
- [Phase 8] `dc->caps.max_planes = pool->base.pipe_count` in
  `dcn42b_resource.c`, so 4 planes are advertised.
- UNVERIFIED: exact upstream SHA. UNVERIFIED: whether any commit after
  2026-11-14 reverted the fix. Neither changes the 7.3.6 decision; the
  bug is present in this checkout and the fix matches it.

**YES**

 .../dml21/inc/bounding_boxes/dcn42b_soc_bb.h  | 10 +++----
 .../src/dml2_core/dml2_core_dcn4_calcs.c      | 30 ++++++++++---------
 .../dml2_core_dcn5_funcs_initialize.c         |  2 +-
 .../dml2_core_dcn5_funcs_mode_support.c       | 23 ++++++++++++--
 .../dml2_core_dcn6_funcs_initialize.c         |  2 ++
 .../dml2_core_dcn6_funcs_mode_support.c       | 24 +++++++++++++--
 6 files changed, 67 insertions(+), 24 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h
index c21563888beab..46455e59069c4 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/inc/bounding_boxes/dcn42b_soc_bb.h
@@ -53,7 +53,6 @@ static const struct dml2_soc_qos_parameters dml_dcn42b_variant_a_soc_qos_params
 	},
 	.qos_params = {
 		.dcn32x = {
-			.loaded_round_trip_latency_fclk_cycles = 106,
 			.urgent_latency_us = {
 				.base_latency_us = 4,
 				.base_latency_pixel_vm_us = 4,
@@ -61,8 +60,9 @@ static const struct dml2_soc_qos_parameters dml_dcn42b_variant_a_soc_qos_params
 				.scaling_factor_fclk_us = 0,
 				.scaling_factor_mhz = 0,
 			},
-			.urgent_out_of_order_return_per_channel_pixel_and_vm_bytes = 4096,
+			.loaded_round_trip_latency_fclk_cycles = 106,
 			.urgent_out_of_order_return_per_channel_pixel_only_bytes = 4096,
+			.urgent_out_of_order_return_per_channel_pixel_and_vm_bytes = 4096,
 			.urgent_out_of_order_return_per_channel_vm_only_bytes = 4096,
 		},
 	},
@@ -170,7 +170,6 @@ static const struct dml2_soc_bb dml2_socbb_dcn42b = {
 		},
 		.qos_params = {
 			.dcn32x = {
-				.loaded_round_trip_latency_fclk_cycles = 106,
 				.urgent_latency_us = {
 					.base_latency_us = 4,
 					.base_latency_pixel_vm_us = 4,
@@ -178,8 +177,9 @@ static const struct dml2_soc_bb dml2_socbb_dcn42b = {
 					.scaling_factor_fclk_us = 0,
 					.scaling_factor_mhz = 0,
 				},
-				.urgent_out_of_order_return_per_channel_pixel_and_vm_bytes = 4096,
+				.loaded_round_trip_latency_fclk_cycles = 106,
 				.urgent_out_of_order_return_per_channel_pixel_only_bytes = 4096,
+				.urgent_out_of_order_return_per_channel_pixel_and_vm_bytes = 4096,
 				.urgent_out_of_order_return_per_channel_vm_only_bytes = 4096,
 			},
 		},
@@ -211,8 +211,8 @@ static const struct dml2_soc_bb dml2_socbb_dcn42b = {
 	.return_bus_width_bytes = 64,
 	.hostvm_min_page_size_kbytes = 4,
 	.gpuvm_min_page_size_kbytes = 4,
-	.gpuvm_max_page_table_levels = 1,
 	.hostvm_max_non_cached_page_table_levels = 2,
+	.gpuvm_max_page_table_levels = 1,
 	.phy_downspread_percent = 0.38,
 	.dcn_downspread_percent = 0.38,
 	.dispclk_dppclk_vco_speed_mhz = 3000,
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c
index 0ee385e8ba5f5..25aeb2de9bf1e 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn4_calcs.c
@@ -4117,9 +4117,7 @@ static bool ValidateODMMode(enum dml2_odm_mode ODMMode,
 	bool UseDSC,
 	unsigned int NumberOfDSCSlices,
 	unsigned int TotalNumberOfActiveDPP,
-	unsigned int TotalNumberOfActiveOPP,
 	unsigned int MaxNumDPP,
-	unsigned int MaxNumOPP,
 	double DISPCLKRequired,
 	unsigned int NumberOfDPPRequired,
 	unsigned int MaxHActiveForDSC,
@@ -4135,7 +4133,7 @@ static bool ValidateODMMode(enum dml2_odm_mode ODMMode,
 
 	if (DISPCLKRequired > MaxDispclk)
 		return false;
-	if ((TotalNumberOfActiveDPP + NumberOfDPPRequired) > MaxNumDPP || (TotalNumberOfActiveOPP + NumberOfDPPRequired) > MaxNumOPP)
+	if ((TotalNumberOfActiveDPP + NumberOfDPPRequired) > MaxNumDPP)
 		return false;
 	if (are_odm_segments_symmetrical) {
 		if (HActive % (NumberOfDPPRequired * pixels_per_clock_cycle))
@@ -4181,9 +4179,7 @@ static noinline_for_stack void CalculateODMMode(
 	double MaxDispclk,
 	bool DSCEnable,
 	unsigned int TotalNumberOfActiveDPP,
-	unsigned int TotalNumberOfActiveOPP,
 	unsigned int MaxNumDPP,
-	unsigned int MaxNumOPP,
 	double PixelClock,
 	unsigned int NumberOfDSCSlices,
 
@@ -4253,9 +4249,7 @@ static noinline_for_stack void CalculateODMMode(
 			UseDSC,
 			NumberOfDSCSlices,
 			TotalNumberOfActiveDPP,
-			TotalNumberOfActiveOPP,
 			MaxNumDPP,
-			MaxNumOPP,
 			DISPCLKRequired,
 			NumberOfDPPRequired,
 			MaxHActiveForDSC,
@@ -8483,7 +8477,6 @@ static bool dml_core_mode_support(struct dml2_core_calcs_mode_support_ex *in_out
 	CalculateSwathAndDETConfiguration(&mode_lib->scratch, CalculateSwathAndDETConfiguration_params);
 
 	mode_lib->ms.TotalNumberOfActiveDPP = 0;
-	mode_lib->ms.TotalNumberOfActiveOPP = 0;
 	mode_lib->ms.support.TotalAvailablePipesSupport = true;
 
 	for (k = 0; k < mode_lib->ms.num_active_planes; ++k) {
@@ -8519,9 +8512,7 @@ static bool dml_core_mode_support(struct dml2_core_calcs_mode_support_ex *in_out
 			mode_lib->ms.max_dispclk_freq_mhz,
 			false, // DSCEnable
 			mode_lib->ms.TotalNumberOfActiveDPP,
-			mode_lib->ms.TotalNumberOfActiveOPP,
 			mode_lib->ip.max_num_dpp,
-			mode_lib->ip.max_num_opp,
 			((double)display_cfg->stream_descriptors[display_cfg->plane_descriptors[k].stream_index].timing.pixel_clock_khz / 1000),
 			mode_lib->ms.support.NumberOfDSCSlices[k],
 
@@ -8540,9 +8531,7 @@ static bool dml_core_mode_support(struct dml2_core_calcs_mode_support_ex *in_out
 			mode_lib->ms.max_dispclk_freq_mhz,
 			true, // DSCEnable
 			mode_lib->ms.TotalNumberOfActiveDPP,
-			mode_lib->ms.TotalNumberOfActiveOPP,
 			mode_lib->ip.max_num_dpp,
-			mode_lib->ip.max_num_opp,
 			((double)display_cfg->stream_descriptors[display_cfg->plane_descriptors[k].stream_index].timing.pixel_clock_khz / 1000),
 			mode_lib->ms.support.NumberOfDSCSlices[k],
 
@@ -8680,12 +8669,25 @@ static bool dml_core_mode_support(struct dml2_core_calcs_mode_support_ex *in_out
 #endif
 	}
 
+	// TotalNumberOfActiveDPP is the sum of all planes
 	mode_lib->ms.TotalNumberOfActiveDPP = 0;
-	mode_lib->ms.TotalNumberOfActiveOPP = 0;
 	for (k = 0; k < mode_lib->ms.num_active_planes; ++k) {
 		mode_lib->ms.TotalNumberOfActiveDPP += mode_lib->ms.NoOfDPP[k];
-		mode_lib->ms.TotalNumberOfActiveOPP += mode_lib->ms.NoOfOPP[k];
 	}
+
+	// TotalNumberOfActiveOPP is the sum of the per stream max of all planes
+	mode_lib->ms.TotalNumberOfActiveOPP = 0;
+	for (k = 0; k < display_cfg->num_streams; ++k) {
+		unsigned int NoOfOppPerStream = 0;
+		for (m = 0; m < display_cfg->num_planes; ++m) {
+			if (display_cfg->plane_descriptors[m].stream_index == k) {
+				NoOfOppPerStream = NoOfOppPerStream < mode_lib->ms.NoOfOPP[m] ? mode_lib->ms.NoOfOPP[m] : NoOfOppPerStream;
+			}
+		}
+
+		mode_lib->ms.TotalNumberOfActiveOPP += NoOfOppPerStream;
+	}
+
 	if (mode_lib->ms.TotalNumberOfActiveDPP > (unsigned int)mode_lib->ip.max_num_dpp)
 		mode_lib->ms.support.TotalAvailablePipesSupport = false;
 	if (mode_lib->ms.TotalNumberOfActiveOPP > (unsigned int)mode_lib->ip.max_num_opp)
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_initialize.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_initialize.c
index 31681c7f655e9..5907cc155505a 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_initialize.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_initialize.c
@@ -33,7 +33,7 @@ static void patch_ip_caps_with_explicit_ip_params(struct dml2_ip_capabilities *i
 static void patch_ip_params_with_ip_caps(struct dml2_core_ip_params *ip_params, const struct dml2_ip_capabilities *ip_caps)
 {
 	ip_params->max_num_dpp = ip_caps->pipe_count;
-	ip_params->max_num_opp = ip_caps->pipe_count;
+	ip_params->max_num_opp = ip_caps->otg_count;
 	ip_params->max_num_otg = ip_caps->otg_count;
 	ip_params->num_dsc = ip_caps->num_dsc;
 	ip_params->max_num_dp2p0_streams = ip_caps->max_num_dp2p0_streams;
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c
index 9d68c9dd0a1de..2e86a134e074e 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_funcs_mode_support.c
@@ -795,22 +795,26 @@ static void dcn5_ms_calculate_num_of_dpp_required(
 		const struct dml2_display_cfg *display_cfg,
 		struct dml2_core_internal_display_mode_lib *mode_lib)
 {
-	unsigned int k;
+	unsigned int k, m;
 	const struct dml2_plane_parameters *plane;
 
 	for (k = 0; k < mode_lib->ms.num_active_planes; ++k) {
 		plane = &display_cfg->plane_descriptors[k];
 		mode_lib->ms.MPCCombine[k] = false;
 		mode_lib->ms.NoOfDPP[k] = 1;
+		mode_lib->ms.NoOfOPP[k] = 1;
 		if (mode_lib->ms.ODMMode[k] == dml2_odm_mode_combine_4to1) {
 			mode_lib->ms.MPCCombine[k] = false;
 			mode_lib->ms.NoOfDPP[k] = 4;
+			mode_lib->ms.NoOfOPP[k] = 4;
 		} else if (mode_lib->ms.ODMMode[k] == dml2_odm_mode_combine_3to1) {
 			mode_lib->ms.MPCCombine[k] = false;
 			mode_lib->ms.NoOfDPP[k] = 3;
+			mode_lib->ms.NoOfOPP[k] = 3;
 		} else if (mode_lib->ms.ODMMode[k] == dml2_odm_mode_combine_2to1) {
 			mode_lib->ms.MPCCombine[k] = false;
 			mode_lib->ms.NoOfDPP[k] = 2;
+			mode_lib->ms.NoOfOPP[k] = 2;
 		} else if (plane->overrides.mpcc_combine_factor == 2) {
 			mode_lib->ms.MPCCombine[k] = true;
 			mode_lib->ms.NoOfDPP[k] = 2;
@@ -832,12 +836,27 @@ static void dcn5_ms_calculate_num_of_dpp_required(
 		DML_LOG_VERBOSE("DML::%s: k=%d, NoOfDPP = %d\n", __func__, k,
 				mode_lib->ms.NoOfDPP[k]);
 	}
+
+
+	// TotalNumberOfActiveOPP is the sum of the per stream max NoOfOPP of all planes driving that stream
+	mode_lib->ms.TotalNumberOfActiveOPP = 0;
+	for (k = 0; k < display_cfg->num_streams; ++k) {
+		unsigned int NoOfOppPerStream = 0;
+
+		for (m = 0; m < mode_lib->ms.num_active_planes; ++m) {
+			if (display_cfg->plane_descriptors[m].stream_index == k)
+				NoOfOppPerStream = NoOfOppPerStream < mode_lib->ms.NoOfOPP[m] ? mode_lib->ms.NoOfOPP[m] : NoOfOppPerStream;
+		}
+
+		mode_lib->ms.TotalNumberOfActiveOPP += NoOfOppPerStream;
+	}
 }
 
 static bool dcn5_ms_check_total_available_pipes_support(
 		struct dml2_core_internal_display_mode_lib *mode_lib)
 {
-	return mode_lib->ms.TotalNumberOfActiveDPP <= (unsigned int) mode_lib->ip.max_num_dpp;
+	return mode_lib->ms.TotalNumberOfActiveDPP <= (unsigned int) mode_lib->ip.max_num_dpp
+			&& mode_lib->ms.TotalNumberOfActiveOPP <= (unsigned int) mode_lib->ip.max_num_opp;
 }
 
 static void dcn5_ms_calculate_total_num_of_single_dpp_surfaces(
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c
index 23fd6edeb0cf2..5abce647da0a1 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_initialize.c
@@ -24,6 +24,7 @@ struct dml2_core_ip_params core_dcn6_ip_caps_base = {
 	.writeback_interface_buffer_size_kbytes = 90,
 	//Number of pipes after DCN Pipe harvesting
 	.max_num_dpp = 4,
+	.max_num_opp = 4,
 	.max_num_otg = 4,
 	.max_num_wb = 1,
 	.zero_size_buffer_entries = 512,
@@ -111,6 +112,7 @@ static void patch_ip_caps_with_explicit_ip_params(struct dml2_ip_capabilities *i
 static void patch_ip_params_with_ip_caps(struct dml2_core_ip_params *ip_params, const struct dml2_ip_capabilities *ip_caps)
 {
 	ip_params->max_num_dpp = ip_caps->pipe_count;
+	ip_params->max_num_opp = ip_caps->otg_count;
 	ip_params->max_num_otg = ip_caps->otg_count;
 	ip_params->TDLUT_33cube_count = ip_caps->TDLUT_33cube_count;
 	ip_params->num_dsc = ip_caps->num_dsc;
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
index d83c7eea462b7..e9e22a3c8702b 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_funcs_mode_support.c
@@ -988,12 +988,16 @@ static void dcn6_ms_calculate_num_of_dpp_required(
 	for (k = 0; k < display_cfg->num_planes; k++) {
 		plane = &display_cfg->plane_descriptors[k];
 		outputs->NoOfDPP[k] = 1;
+		outputs->NoOfOPP[k] = 1;
 		if (inputs->ODMMode[k] == dml2_odm_mode_combine_4to1) {
 			outputs->NoOfDPP[k] = 4;
+			outputs->NoOfOPP[k] = 4;
 		} else if (inputs->ODMMode[k] == dml2_odm_mode_combine_3to1) {
 			outputs->NoOfDPP[k] = 3;
+			outputs->NoOfOPP[k] = 3;
 		} else if (inputs->ODMMode[k] == dml2_odm_mode_combine_2to1) {
 			outputs->NoOfDPP[k] = 2;
+			outputs->NoOfOPP[k] = 2;
 		} else if (plane->overrides.mpcc_combine_factor == 2) {
 			outputs->MPCCombine[k] = true;
 			outputs->NoOfDPP[k] = 2;
@@ -1027,12 +1031,28 @@ static bool dcn6_ms_check_total_available_pipes_support(
 	struct dml2_core_internal_mode_support *inputs = states;
 	struct dml2_core_internal_mode_support *outputs = states;
 	unsigned int totalNumOfActiveDPP = 0;
-	unsigned int k;
+	unsigned int k, m;
 
 	DML_LOG_FUNC_ENTER();
 	for (k = 0; k < display_cfg->num_planes; k++)
 		totalNumOfActiveDPP += inputs->NoOfDPP[k];
-	outputs->support.TotalAvailablePipesSupport = totalNumOfActiveDPP <= (unsigned int)ip->max_num_dpp;
+
+
+	// TotalNumberOfActiveOPP is the sum of the per stream max NoOfOPP of all planes driving that stream
+	outputs->TotalNumberOfActiveOPP = 0;
+	for (k = 0; k < display_cfg->num_streams; k++) {
+		unsigned int NoOfOppPerStream = 0;
+
+		for (m = 0; m < display_cfg->num_planes; m++) {
+			if (display_cfg->plane_descriptors[m].stream_index == k)
+				NoOfOppPerStream = NoOfOppPerStream < inputs->NoOfOPP[m] ? inputs->NoOfOPP[m] : NoOfOppPerStream;
+		}
+
+		outputs->TotalNumberOfActiveOPP += NoOfOppPerStream;
+	}
+
+	outputs->support.TotalAvailablePipesSupport = totalNumOfActiveDPP <= (unsigned int)ip->max_num_dpp
+			&& outputs->TotalNumberOfActiveOPP <= (unsigned int)ip->max_num_opp;
 
 	DML_LOG_DEBUG_BOOL(outputs->support.TotalAvailablePipesSupport);
 	DML_LOG_FUNC_EXIT();
-- 
2.53.0

