Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875115;
	b=0m+giXOpkp4yHhfskT4QeBKLHUINLf4itrvDB53KNNWGa+yQRz2VaT5rauDkAXGrqbVl
	 kSdEQzLrvLzJ4dC8tHSj3QtI49J5GKXAk5CCVMKSJgPvR6PFoaNokit8070yq4aB7jcku
	 HOg57JTxPf/MjZnIYOSYqHVenmKKKy+IY6ToCW0RUGLgeDLEr0KWoXI0UDjicryOtmD7L
	 GBkQ9fd2HmX2nea1pWr8dlbGurKfqG1JBJVHHV4vKbAYnhE7SkqD+L+dMIvSZzGxeVwHc
	 v8rQ2dbbfOtomVrEjWYkI83yYZpdcSgSh6kWwbwuiV9j2ER5ULZGTtRnTMNdJYOeSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=FBYqGOxtYCs9pXO/PnxR0Ym3b1P5YIZ2DFl9aT1sgVo=;
	b=VTSrKAUe8UJA+0agN1xPv0iV7WbZONgK8iZTA17V8KRAmF+GIVZdybxIeNeknTio4QHf
	 YL7NCW8qyFtglxo0YrTcDWsdLwTr+zVaG2D6yWjPjgatkEDD/71jfVpaYXnXjRtk29ACY
	 Fzq9oM0GYl69pT2Wx6eSaJzFBc3GNvt3ncO/f9lAOBk/pItpMdp13Bol2AVa9kun3yc7B
	 Ff7NZwlFHgY4Hapm/z9TGg9YjMTsh1YRuPcASl4x4rQ4EW4T06TTeMj/iqA0z4/HPfAWm
	 X5g9yKPsxG/s1FmJUx15feXCGj2difWdTIVAVyoTsy/MAqBSydxlGlyZKlqprG4nV1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m34B9Eee;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E305760895D1;
	Mon, 21 Dec 2026 17:45:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m34B9Eee
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 037091F000DB;
	Mon, 21 Dec 2026 17:45:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875114;
	bh=FBYqGOxtYCs9pXO/PnxR0Ym3b1P5YIZ2DFl9aT1sgVo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m34B9EeezfNKO3MCeJNyaMxxLSFmvk1Ikds4RnkXW64CveFwLXPPV2ohdW8+Yc9sk
	 7lgShHQ6XPKRZQxA0DxGQq3KCGXp8vQLRt0ROWLQe8dCQEPqvDDZLkdLt3tjmRWRI9
	 KKoBmpYWLhGJgyTdK3anXKPX8NorhT/S4XFlOP5ezJ2iouG3kPTwLv0tQGXjmfSFVm
	 Om7Vfi5ytfrHJ24bvAQuqANcPcM7K/aOzNN4nd5I2Ar3hTzU+jVYwpjWbfv5Zt3LKh
	 GoGolh8kO30qwdRjTZqshWd0mqz0lty6dy23diQpCniIFRrM6zVD6pqDEFf32yxgX0
	 l5v2NOzwxzYAg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Austin Zheng <Austin.Zheng@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Fix Order Of Operation In Calculate Flip Schedule
Date: Mon, 21 Dec 2026 12:06:04 -0500
Message-ID: <20261221171316.1184659-1049-sashal@kernel.org>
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

From: Austin Zheng <Austin.Zheng@amd.com>

[ Upstream commit fbb1f99de47c948c2b1df36cb240cfd9d69f3a30 ]

[WHY/HOW]
Tno_bw_flip is a time so it should be a part of the denominator in
the bandwidth calculation.
Fix order of operation so Tno_bw_flip is properly accounted for
when calculating the lower bandwidth bound.

Reviewed-by: Dillon Varone <dillon.varone@amd.com>
Signed-off-by: Austin Zheng <Austin.Zheng@amd.com>
Signed-off-by: Alex Hung <alex.hung@amd.com>
Tested-by: Dan Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checkout is v7.3.6. The flip-schedule formula in that tree still
subtracts a time from a bandwidth, and the correction belongs in this
tree.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/amd/display] [Fix] order of operations in the DCN flip-
schedule bandwidth floor so `Tno_bw_flip` is treated as a time.

**Step 1.2**
Record: Reviewed-by: Dillon Varone <dillon.varone@amd.com>. Signed-off-
by: Austin Zheng, Alex Hung, Alex Deucher (Sasha Levin ignored). Tested-
by: Dan Wheeler. No Fixes:, Reported-by:, Cc: stable, or Link: tag.
Absence of Fixes/Cc stable is expected for this review and is not a
negative signal.

**Step 1.3**
Record: `Tno_bw_flip` is a time and must sit in the denominator of the
lower-bound bandwidth calculation. The message does not include a stack
trace, a user report, or a kernel version. Root cause as stated by the
author: operator grouping, so the time is subtracted from a bandwidth
instead of from the time budget.

**Step 1.4**
Record: Not a hidden bug fix. The subject and body both describe a real
arithmetic correction.

## Phase 2: Diff analysis

**Step 2.1**
Record: Two files, four changed lines of logic plus the matching debug
prints.

- `dml2_core_dcn5_calcs_dchub.c` in `dcn5_calculate_flip_schedule`
- `dml2_core_dcn6_calcs_dchub.c` in `dcn6_calculate_flip_schedule`

Scope: single-subsystem, surgical. No API or structure changes.

**Step 2.2**
Before, the VM register-limit candidate is:

`hvm_scaled_vm_bytes / (31 * LineTime) - Tno_bw_flip`

That is `(bytes / time) - time`. After, it is:

`hvm_scaled_vm_bytes / ((31 * LineTime) - Tno_bw_flip)`

That is `bytes / (time - time)`. The path is the immediate-flip lower
bound inside mode validation (`use_lb_flip_bw` on DCN5, `GPUVMEnable &&
flip_enable` on DCN6), not an error path.

**Step 2.3**
Record: Logic/correctness bug. `31 * LineTime` is the hardware line
budget for the VM fetch (the same function rejects `dst_y_per_vm_flip >=
32` on DCN6). The siblings in the same `math_max3` already subtract
`Tno_bw_flip` from a time before dividing. The old expression
underestimates that floor, and if `Tno_bw_flip` is larger than the
bandwidth number the term goes negative and `math_max3` drops it. The
corrected term is strictly larger whenever `0 < Tno_bw_flip < 31 *
LineTime`.

**Step 2.4**
Record: Obviously correct and minimal. It matches the other terms in the
same function. Regression risk is low: the floor can only go up, so a
mode that was accepted on an underestimated budget can now fail QoS or
request more bandwidth. That is the safe direction. No new lock, no
public API. A non-positive denominator is the same class of assumption
already made by `max_flip_time - Tno_bw_flip` a few lines above.

## Phase 3: Git history

**Step 3.1**
Record: `git blame` attributes both DCN5 and DCN6 sites to
`7f7d7ea1fa5151` ("drm/amd/display: Add new sources for DCN6", Aurabindo
Pillai, 2026-07-22). The same expression in DCN4 comes from
`70839da6360500` (2024-04-19). Both are ancestors of HEAD (`git merge-
base --is-ancestor` exit 0).

**Step 3.2**
Record: No Fixes: tag. Not applicable.

**Step 3.3**
Record: DCN5 history in this tree is the DCN6 import plus a bytes-per-
pixel fix. DCN6 history adds `84298acf1c8be` (redundant GPUVM checks)
and `2c1b4d2e2aeb4` (writeback plane index). Neither changes this
formula. The parenthesized form does not exist anywhere in the tree.
Standalone: the hunk context matches the current files exactly. The
later "Unify CalculateFlipSchedule" work is not in this tree and is not
required.

**Step 3.4**
Record: Austin Zheng is a regular DML author in
`drivers/gpu/drm/amd/display/dc/dml2_0/` (bandwidth, flip schedule,
watermarks). Dillon Varone reviewed it. Alex Deucher signed off.

**Step 3.5**
Record: No prerequisite commit. `dcn5_calculate_flip_schedule` and
`dcn6_calculate_flip_schedule` already exist. The patch applies on its
own. The identical wrong expression remains in the prefetch paths
(`dml2_core_dcn5_calcs_dchub.c` around lines 2969 and 3228, and the DCN4
copy). This commit does not claim to fix those.

## Phase 4: Mailing list and external research

**Step 4.1**
Record: The commit is not in this checkout, so `b4 dig -c <sha>` could
not be run. lore.kernel.org returned 403. Patchwork amd-gfx search
returned count 0. Web search places the change in linux-yocto-dev on
2026-09-02 and in Alex Deucher's amd-drm-next-7.4 pull (10 Sep 2026,
https://lists.freedesktop.org/archives/amd-
gfx/2026-September/152797.html). That pull also reverts a different
patch, "Fix CalculateFlipSchedule Calculation". It does not revert this
order-of-operations change. Full v1/v2 review thread: UNVERIFIED.

**Step 4.2**
Record: Recipients from `b4 dig -w`: UNVERIFIED. Commit tags show
display review (Dillon Varone) and maintainer sign-off (Alex Deucher).

**Step 4.3**
Record: No bugzilla, syzbot, or Reported-by. No separate user report
found.

**Step 4.4**
Record: It sits in the 7.4 amdgpu display series next to other flip-
schedule patches, including one that was reverted. This change does not
depend on the reverted unify/fix commits; its pre-image is what v7.3.6
still has.

**Step 4.5**
Record: No stable-list discussion retrieved (lore 403).

## Phase 5: Code semantic analysis

**Step 5.1**
Record: `dcn5_calculate_flip_schedule`, `dcn6_calculate_flip_schedule`.

**Step 5.2**
Record:
- DCN5: `dcn5_ms_calculate_flip_schedule` calls it with `use_lb_flip_bw
  = 1` from `dcn5_ms_validate_prefetch`. `dml2_core_factory.c` selects
  those funcs only for `dml2_project_dcn5x_utm`.
  `dml21_dcn_revision_to_dml2_project_id` never returns that id. No
  `DCN_VERSION_*` in this tree maps to DCN5. The DCN5 hunk is compiled
  but not selected for any ASIC here.
- DCN6: `dcn6_ms_calculate_flip_schedule` calls it from
  `dcn6_ms_validate_prefetch`, which
  `dml2_core_dcn6_funcs_validate_solution` uses. `DCN_VERSION_6_0`
  (`AMDGPU_FAMILY_GC_13_0_1` in `dc_resource.c`) maps to
  `dml2_project_dcn6x_soc_var_a`. That is a live mode-validation path.

**Step 5.3**
Record: The result is `*final_flip_bw`. On DCN6 it then drives
`Tvm_flip`, `Tr0_flip`, `dst_y_per_vm_flip`, and
`ImmediateFlipSupportedForPipe`, and is recomputed from those line
counts. Callers fold it into urgent bandwidth and
`bandwidth_upper_bound`, which `dcn6_ms_check_qos_bandwidth_support`
tests against the SOP table.

**Step 5.4**
Record: Reachable from userspace mode sets. `dml21_translation_helper.c`
sets `plane->immediate_flip = true` for every DAL plane. DCN6
`init_sys_ctx` is `dcn31_init_sys_ctx`, and `dc_setup_system_context`
sets `dc->dml2_options.gpuvm_enable = true`. The buggy block runs when
GPUVM is on and flip is enabled, which is the normal DCN6 scanout
validation path. DCN6 IP defaults are `max_flip_time_us = 80` and
`max_flip_time_lines = 32` (`dml2_core_dcn6_funcs_initialize.c`).

**Step 5.5**
Record: The same wrong grouping remains in DCN4 flip schedule and in the
DCN4/DCN5 prefetch bandwidth floors. This commit only corrects the two
flip-schedule register-limit sites.

The 31-line term changes `math_max3` only when it is the largest
candidate. With the 80 µs flip cap, that is when `31 * LineTime` is the
tighter VM window (short line time: high pixel clock / high refresh), or
when the other denominators are larger than that window. On ordinary 60
Hz timings, `31 * LineTime` is several times 80 µs, so the max-flip-time
terms already dominate and this term does not move the result. When it
does dominate, the old code keeps the floor too low. On DCN6 a too-small
floor inflates `dst_y_per_vm_flip`; `>= 32` clears
`ImmediateFlipSupportedForPipe`, and
`dcn6_ms_check_immediate_flip_support` then fails the whole mode with
`DML2_STATUS_VALIDATE_FAIL_MODE_SUPPORT_QOS_BANDWIDTH` because immediate
flip is required. If the line count still passes, the urgent-bandwidth
bound used for QoS is still too small, which is the underflow direction.

## Phase 6: Local tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`). Both files contain the unfixed expression (DCN5 lines
4105 and 4108, DCN6 lines 615 and 618). The bug arrived with DCN6
sources on 2026-07-22, which is in this tree. The 2026-09-02 fix is not.

**Step 6.2**
Record: Clean apply. The lines to replace are textually identical to the
patch's pre-image. No surrounding refactor in this tree.

**Step 6.3**
Record: `git log --grep='flip schedule'` on these files shows only
`84298acf1c8be`, which does not touch the formula. No earlier fix is
present.

## Phase 7: Subsystem

**Step 7.1**
Record: AMD display DML, driver-specific. Criticality: IMPORTANT for DCN
6.0 (GC 13.0.1) mode validation, peripheral relative to the whole
kernel. DCN5 project code in this tree is not bound to a shipping ASIC.

**Step 7.2**
Record: Active. These files were added in July 2026 and have had follow-
up fixes since.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. DCN 6.0 mode validation. DCN4 users are not
helped; DCN5 hardware is not selected by this tree's version map.

**Step 8.2**
Record: Every DCN6 mode validation with GPUVM and immediate flip
evaluates the expression. The numeric result changes only when the
31-line VM term is the binding lower bound (short line times, or a flip
window longer than 31 lines). Not an unprivileged memory-safety trigger.
It is a display timing/bandwidth calculation, timing-independent once
the mode is chosen.

**Step 8.3**
Record: Wrong lower bound. Failure mode is a rejected mode
(`VALIDATE_FAIL_MODE_SUPPORT_QOS_BANDWIDTH`) or an understated urgent
bandwidth that QoS can accept. Severity HIGH for the modes where the
term binds (failed mode set or display underflow). Not a panic, UAF, or
disk corruption. For 60 Hz timings where the 80 µs cap already wins
`math_max3`, the user-visible delta is zero.

**Step 8.4**
Record: Benefit is high on the DCN6 configs where the register limit is
binding, and zero otherwise. Risk is very low: two parentheses, same
pattern as the adjacent terms, tested in AMD's display pass (Dan
Wheeler) and carried in drm-next-7.4 without being reverted. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: unambiguous unit error; the fixed form matches the other
denominators in the same function; the value feeds DCN6 immediate-flip
admissibility and the QoS bandwidth bound; DCN6 is a real ASIC in this
tree (`GC_13_0_1`); immediate flip is forced on in the DML21 translator;
the patch is four lines and matches this tree; maintainer sign-off;
included in drm-next for 7.4 and not reverted.

Against: no user report and no stated symptom; the `math_max3` often
hides the bad term behind the 80 µs cap; the same grouping is still
present on the prefetch path and on DCN4; the DCN5 half is not wired to
hardware here.

Unresolved: the original lore thread (403 / no patchwork hit / no local
SHA for `b4 dig`).

**Step 9.2**
1. Obviously correct and tested? PASS. Parentheses match the surrounding
   formulas; Tested-by Dan Wheeler; Reviewed-by Dillon Varone.
2. Fixes a real bug that affects users? PASS. On DCN6 the bad floor is
   an input to mode validation and urgent bandwidth.
3. Important? PASS. Binding cases fail the mode or under-reserve flip
   bandwidth (underflow). Not a crash, but it is a display-mode failure
   on hardware this tree supports.
4. Small and contained? PASS. Two functions, expression-only.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Pre-image is present and unchanged.

**Step 9.3**
Record: No device-id, quirk, DT, build, or documentation exception. It
qualifies as a normal bug fix.

**Step 9.4**
The bad expression is in v7.3.6 and is on the DCN6 validation path. The
correction is the same grouping this function already uses for every
other flip time budget. It should be backported here.

Verification:
- [Phase 1] Parsed subject and tags from the provided message: Reviewed-
  by Dillon Varone, Tested-by Dan Wheeler, SOB Austin Zheng / Alex Hung
  / Alex Deucher; no Fixes, Reported-by, or Cc stable
- [Phase 2] Diff is the denominator change in
  `dcn5_calculate_flip_schedule` and `dcn6_calculate_flip_schedule`;
  confirmed the current tree still has `hvm_scaled_vm_bytes / (31 *
  LineTime) - Tno_bw_flip` and that sibling terms already use
  `(max_flip_time - Tno_bw_flip)`
- [Phase 3] `git blame`: DCN5/DCN6 lines from `7f7d7ea1fa5151`
  (2026-07-22); DCN4 copy from `70839da6360500` (2024-04-19); both
  ancestors of HEAD
- [Phase 3] No Fixes: tag to follow. `git log` on the two files shows no
  later edit of this formula. Grep found no parenthesized `/( (31 *
  LineTime) - Tno_bw_flip )` anywhere
- [Phase 4] `b4 dig` not run: commit is not in this tree and no SHA was
  available. lore 403; patchwork count 0. Web search: commit dated
  2026-09-02 in linux-yocto-dev and listed in amd-drm-next-7.4
  (lists.freedesktop.org, 10 Sep 2026). That pull reverts a different
  flip-schedule patch, not this one
- [Phase 5] Callers: DCN6 `dcn6_ms_calculate_flip_schedule` from
  `dcn6_ms_validate_prefetch`; DCN5 caller exists but
  `dml21_translation_helper.c` never selects `dml2_project_dcn5x_utm`.
  `DCN_VERSION_6_0` is `AMDGPU_FAMILY_GC_13_0_1`. `immediate_flip`
  forced true at `dml21_translation_helper.c:793`. `gpuvm_enable` set in
  `dc_setup_system_context`. DCN6 `max_flip_time_us = 80`. Failed
  immediate flip returns
  `DML2_STATUS_VALIDATE_FAIL_MODE_SUPPORT_QOS_BANDWIDTH`
- [Phase 6] `git describe HEAD` = v7.3.6. Buggy lines present. No
  conflicting local fix
- [Phase 8] Failure mode when the 31-line term binds: mode rejected or
  urgent flip bandwidth understated. Often masked by `math_max3` when
  the 80 µs cap is tighter
- UNVERIFIED: full mailing-list review thread and any stable@ discussion

**YES**

 .../dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c   | 4 ++--
 .../dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c
index 3e074e1e8173b..12a8329f02d69 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn5_calcs_dchub.c
@@ -4102,10 +4102,10 @@ void dcn5_calculate_flip_schedule(
 					DML_LOG_VERBOSE("DML::%s: Tvm_trips_flip_rounded + 2*Tr0_trips_flip_rounded = %f\n", __func__, (Tvm_trips_flip_rounded + 2 * Tr0_trips_flip_rounded));
 				}
 				l->lb_flip_bw = math_max3(l->lb_flip_bw,
-						l->hvm_scaled_vm_bytes / (31 * LineTime) - Tno_bw_flip,
+						l->hvm_scaled_vm_bytes / ((31 * LineTime) - Tno_bw_flip),
 						(l->dpte_row_bytes * HostVMInefficiencyFactor + meta_row_bytes) / (15 * LineTime));
 
-				DML_LOG_VERBOSE("DML::%s: lb_flip_bw for vm reg limit = %f\n", __func__, l->hvm_scaled_vm_bytes / (31 * LineTime) - Tno_bw_flip);
+				DML_LOG_VERBOSE("DML::%s: lb_flip_bw for vm reg limit = %f\n", __func__, l->hvm_scaled_vm_bytes / ((31 * LineTime) - Tno_bw_flip));
 				DML_LOG_VERBOSE("DML::%s: lb_flip_bw for row reg limit = %f\n", __func__, (l->dpte_row_bytes * HostVMInefficiencyFactor + meta_row_bytes) / (15 * LineTime));
 			}
 
diff --git a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
index 60e873edf13c3..6c444fcf7de2b 100644
--- a/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
+++ b/drivers/gpu/drm/amd/display/dc/dml2_0/dml21/src/dml2_core/dml2_core_dcn6_calcs_dchub.c
@@ -612,10 +612,10 @@ void dcn6_calculate_flip_schedule(
 				DML_LOG_VERBOSE("DML::%s: Tvm_trips_flip_rounded + 2*Tr0_trips_flip_rounded = %f\n", __func__, (Tvm_trips_flip_rounded + 2 * Tr0_trips_flip_rounded));
 			}
 			l->lb_flip_bw = math_max3(l->lb_flip_bw,
-				l->hvm_scaled_vm_bytes / (31 * LineTime) - Tno_bw_flip,
+				l->hvm_scaled_vm_bytes / ((31 * LineTime) - Tno_bw_flip),
 				l->dpte_row_bytes * HostVMInefficiencyFactor / (15 * LineTime));
 
-			DML_LOG_VERBOSE("DML::%s: lb_flip_bw for vm reg limit = %f\n", __func__, l->hvm_scaled_vm_bytes / (31 * LineTime) - Tno_bw_flip);
+			DML_LOG_VERBOSE("DML::%s: lb_flip_bw for vm reg limit = %f\n", __func__, l->hvm_scaled_vm_bytes / ((31 * LineTime) - Tno_bw_flip));
 		}
 
 		*final_flip_bw = l->lb_flip_bw;
-- 
2.53.0

