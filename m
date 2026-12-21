Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873999;
	b=n8EYKmFdq3T40+Zp35IMN60NOyiOHXkbskYSPAtFxBRhRReM1bR2zFR8q0keQT4RDyvi
	 UUZAPFIPpDMv5GKQdFxm3g0hazf6I4VW3XDLO/prPFoSX0+BphEvxbmCjNg0e5jTFocU5
	 O4EqKLYs07ANXSrfXw64f/6gWN08ukYPlomaSyWiskHDCpa3niz8eY2I5sOyI1/WhegN9
	 +TnKvfj19IaJOKoXha4FStZrJvT8JIJ00aHbDzKYihQC3S2k+dj8AQwQoexPE/qoXup3D
	 6prRfZbgaVGeSyJMiPD1PFISk+k8Uf7U+bfPjZVAyoFdlVj220IX+Gn4eLDaBQhSy9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+oKZAfrXY+/pdyK1Rt0hKfNbEWqDfrwGyKvQFNKOTkM=;
	b=EdEebFpCrOwMVj62eTym5a4OI29AOJoZoR32lI3SZ6XkyLDgmvLoW4uGGe6cP2fh81lZ
	 qp2C+NWFMUBLFRIVNtk0pAsatlNBBNGED4HFnMSPDqS2ldsulpYfDF9kXhZv8WxmIxC1O
	 bS6ZWI3YoMK4gbUIxaQeo8xTR3j0qKGq6NuMYmvEsnCMsEMyuGVSSoHXqnxQPhv9EtKC/
	 Kcb/+ctS8rdNDbRJtoESCUDwVJLzJnSUu9TVkLTg7wPzIWiSufJ33JaSGGGdcgGeZpBDn
	 24QGGOAYRUyKKJEOIOnHX/f7v1F9YLtz3tFI0www7jPWwncAT8LD+Tbxh40mYJl3bkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgG9AKOp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E5F6075403;
	Mon, 21 Dec 2026 17:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VgG9AKOp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2711F000DD;
	Mon, 21 Dec 2026 17:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873999;
	bh=+oKZAfrXY+/pdyK1Rt0hKfNbEWqDfrwGyKvQFNKOTkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VgG9AKOpiPo9kQt8V/5QhvOI9IHu8Z5ODyhjRGJlgL1xqmCQ6jCEZRFuR3X5WzbQf
	 KkZOT6m+LaYq6J36fSRUbbTvJ0b2D9MX1aox0xASevKK4N+UlD8loge9cBXJchrGLa
	 bjIumtKSHkoIw8akJAzZ0OpRAn/GeggdUAq3tybnXNPHgLoBJPgfGE+CBdA5a12nay
	 nKW8BqPDg4wqvQFNSAdA18Z7Pep7AEJrmxltfjNBFF5cbSEtq2C7vPWOElXdC1JNIq
	 yxk7ECxAgcYY9H8XDzJJz9VYOP8wuZHMZ93o5LPPm7/606YY5XN3ZcYI2tZx4g6Hgm
	 qGlunAUvXJl5A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Wayne Lin <Wayne.Lin@amd.com>,
	Tom Chung <chiahsuan.chung@amd.com>,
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
Subject: [PATCH AUTOSEL 7.3] drm/amd/display: Extend DMUB wait for DIG PHY programming commands
Date: Mon, 21 Dec 2026 11:55:41 -0500
Message-ID: <20261221171316.1184659-426-sashal@kernel.org>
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

From: Wayne Lin <Wayne.Lin@amd.com>

[ Upstream commit e92d0314f31bd2bc3ab99138a8b5a3c4fef4c195 ]

[Why]
DIG transmitter ENABLE and voltage/pre-emphasis VBIOS commands can
take longer than the default inbox timeout after amdgpu reload, while
DMCUB runs extended DPPHY polling before advancing INBOX1 RPTR.

[How]
Extend the waiting time to 500ms

Reviewed-by: Tom Chung <chiahsuan.chung@amd.com>
Signed-off-by: Wayne Lin <Wayne.Lin@amd.com>
Tested-by: Daniel Wheeler <daniel.wheeler@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 tree still caps every DMUB inbox wait at 100 ms. After an
amdgpu reload, DIG transmitter ENABLE and voltage/pre-emphasis commands
can sit in that window while DMCUB finishes DPPHY polling and only then
advances INBOX1 RPTR. The host gives up, and link programming continues
before the PHY command has been consumed. Raising that ceiling to 500 ms
is the fix that landed in 7.4.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Record: [drm/amd/display] [Extend] [DMUB wait for DIG PHY
programming commands]. The verb is a timeout increase for a hardware
sequence that overruns the current limit.

**Step 1.2:** Record:
- Reviewed-by: Tom Chung \<chiahsuan.chung@amd.com\> (AMD display)
- Signed-off-by: Wayne Lin \<Wayne.Lin@amd.com\> (author)
- Tested-by: Daniel Wheeler \<daniel.wheeler@amd.com\> (AMD display CI)
- Signed-off-by: Alex Deucher \<alexander.deucher@amd.com\> (amdgpu
  maintainer)
- No Fixes:, Reported-by:, Cc: stable, or Link: tag. That absence is
  expected for this review and is not a reason to reject the change.

**Step 1.3:** Record: After amdgpu reload, DIG transmitter ENABLE and
voltage/pre-emphasis VBIOS commands outlast the default inbox timeout
because DMCUB keeps polling DPPHY before it advances INBOX1 RPTR. The
host wait expires while the firmware is still in that poll. The stated
remedy is a 500 ms wait. No stack trace, oops, or kernel version range
is given.

**Step 1.4:** Record: This is a bug fix stated as a timeout extension.
The failure is a real inbox timeout on a PHY programming command, not a
cleanup.

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** Record: `drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c`,
one line changed (`MAX_WAIT_US` 100000 → 500000). No function body is
edited. Scope is a single-file constant change. Every wait that uses the
macro picks up the new ceiling: `dc_dmub_srv_wait_for_pending`,
`dc_dmub_srv_wait_for_inbox0_ack`,
`dc_dmub_srv_reg_cmd_list_queue_execute`,
`dc_dmub_srv_fb_cmd_list_queue_execute`, and
`dc_dmub_srv_wait_for_idle`.

**Step 2.2:** Record: Before, those waits poll at 1 µs steps and return
`DMUB_STATUS_TIMEOUT` after 100 ms. After, the same loops return as soon
as the inbox is idle, and they only declare timeout at 500 ms. The
success path is unchanged. The slow-PHY path and the true-hang path wait
longer.

**Step 2.3:** Record: Hardware timing workaround.
`dmub_srv_wait_for_idle()` copies the hardware INBOX1 RPTR and treats
the ring as idle only when it is empty. The commit says RPTR does not
move until DPPHY polling finishes, so a 100 ms cap expires during a
legitimate command. DIG ENABLE and
`TRANSMITTER_CONTROL_SET_VOLTAGE_AND_PREEMPASIS` are submitted from
`transmitter_control_dmcub()` and `transmitter_control_dmcub_v1_7()` in
`command_table2.c` via `dc_wake_and_execute_dmub_cmd(...,
DM_DMUB_WAIT_TYPE_WAIT)`.

**Step 2.4:** Record: The change matches the stated cause and is the
version AMD applied. It is not DIG-specific: the same ceiling covers
every DMUB command. `dm_execute_dmub_cmd()` holds `adev->dm.dmub_lock`
with `spinlock_irqsave` across `dc_dmub_srv_cmd_run()`, and the wait is
a `udelay(1)` loop. A command that now runs 100–500 ms keeps that CPU’s
interrupts off for the whole interval. That pattern already exists at
100 ms. Commands that finish sooner still return immediately. A genuine
hang is reported 400 ms later. `dc_dmub_srv_wait_for_idle()` logs at
debug level and returns false; the DIG callers ignore that return and
still return `BP_RESULT_OK`, so the driver continues either way. The
difference is whether it continues before or after RPTR advances.

## PHASE 3: GIT HISTORY

**Step 3.1:** Record: In this tree `MAX_WAIT_US` is still 100000,
introduced as a macro by `443c30f243a3f` (“drm/amd/display: Add DMU
crash recovery callback to DM”, author date 2026-01-08). That commit
only renamed the existing literal `100000`. The 100 ms inbox wait dates
from DMUB command support (`3a1627b07385a` and follow-ups), so the short
timeout is already in v7.3.6.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: Recent `dc_dmub_srv.c` history is unrelated
display work (DMU recovery, LSDMA, compiler fixes). Nothing else in this
file changes this timeout. The patch was sent as 21/34 in the weekly “DC
Patches Aug 10 2026” series. The hunk does not depend on the other 33
patches.

**Step 3.4:** Record: Wayne Lin is an AMD display developer and is on
the series Cc list. `git log --author='Wayne Lin'` on this file in
v7.3.6 shows no prior commits from him here. Tom Chung sent the series
and is the Reviewed-by. Alex Deucher applied it.

**Step 3.5:** Record: No prerequisite commit. `MAX_WAIT_US`,
`dmub_srv_wait_for_idle()`, and the DIG transmitter DMUB commands are
all present. The patch applies on its own.

## PHASE 4: MAILING LIST

**Step 4.1:** Record: Original submission is [PATCH 21/34] on amd-gfx,
2026-08-05: https://lore.kernel.org/all/20260805063937.2145774-22-
chiahsuan.chung@amd.com/ The cover letter calls it out as a fix (“Fixes
on … DMUB DIG PHY wait”). The diff that was submitted is the same one-
line change. No v2 and no NAK turned up. Dave Airlie’s “[git pull] drm
for 7.4-rc1” (2026-10-22) lists this commit under Wayne Lin, so it is in
mainline 7.4 and not in this 7.3.6 tree.

**Step 4.2:** Record: Sent to amd-gfx and Cc’d to Harry Wentland, Leo
Li, Aurabindo Pillai, Roman Li, Wayne Lin, Tom Chung, Fangzhi Zuo,
Daniel Wheeler, Ray Wu, Ivan Lipski, Alex Hung. Tom Chung reviewed it.
Alex Deucher’s sign-off is on the applied commit.

**Step 4.3:** Record: No bugzilla, syzbot, or user report is linked.
Daniel Wheeler’s 2026-08-12 reply tested the whole 34-patch series on
Ubuntu 26.04 / GNOME Wayland and added Tested-by for the series. That is
series-level CI, not a published reproducer of this timeout.

**Step 4.4:** Record: Bundled in a weekly DC patchbomb. The other
patches are separate display fixes and features. This hunk stands alone.

**Step 4.5:** Record: No stable-list discussion showed up in the lore
search. Nobody nominated or rejected it for stable in the thread that
was retrieved.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Record: The macro is used by
`dc_dmub_srv_wait_for_pending`, `dc_dmub_srv_wait_for_inbox0_ack`,
`dc_dmub_srv_reg_cmd_list_queue_execute`,
`dc_dmub_srv_fb_cmd_list_queue_execute`, and
`dc_dmub_srv_wait_for_idle`. The DIG path enters through
`dc_dmub_srv_cmd_run` → `dc_dmub_srv_wait_for_idle`.

**Step 5.2:** Record: `dc_wake_and_execute_dmub_cmd()` has on the order
of a hundred call sites across link training, eDP, PSR/replay, ABM,
clocks, and BIOS command tables. `command_table2.c` has six, including
both DIG transmitter helpers. `dm_execute_dmub_cmd()` is the DM wrapper
and takes `dmub_lock` with IRQs disabled for the whole submit-and-wait.
This is process-context modeset and driver init, not a per-frame hot
path. The long poll is described only after amdgpu reload.

**Step 5.3:** Record: The wait calls `dmub_srv_update_inbox_status()`
(reads hardware INBOX1 RPTR) and `udelay(1)` until `dmub_rb_empty()` or
the timeout. On timeout, `dc_dmub_srv_handle_failure()` logs
diagnostics. `enable_dmu_recovery` is never set in this tree, and
`dm_helpers_dmu_timeout()` is an empty stub, so a timeout does not start
GPU recovery here.

**Step 5.4:** Record: Link encoder / BIOS transmitter control →
`transmitter_control_v1_6` or `_v1_7` → `transmitter_control_dmcub*` →
`dc_wake_and_execute_dmub_cmd` → `dm_execute_dmub_cmd` →
`dc_dmub_srv_cmd_run_list` → `dc_dmub_srv_wait_for_idle` →
`dmub_srv_wait_for_idle(MAX_WAIT_US)`. Reachable when the driver
programs a DIG PHY, which happens on modeset and on driver load. The
overrun itself is specified for the reload case. Reload is privileged.
The resulting failure is a broken display, not a privilege boundary.

**Step 5.5:** Record: DCN 3.5, 3.6, 4.2, and 4.2b set
`debug.disable_timeout = true`, so those ASICs already spin until the
inbox drains and do not depend on this ceiling. Every other DCN that
leaves the flag false uses the 100 ms cap, including the parts that
still ship the default.

## PHASE 6: THIS TREE

**Step 6.1:** Record: `git describe HEAD` is v7.3.6 (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`, tagged 2026-11-23). `MAX_WAIT_US` is
100000 at `drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c:44`. The DIG
DMUB command path in `command_table2.c` is present. The bug is in this
tree.

**Step 6.2:** Record: The patch context (`DC_LOGGER`, `GPINT_RETRY_NUM
20`, then the macro) matches this file. Expected to apply cleanly; the
only skew is the line number (44 here versus 41 in the upstream diff).

**Step 6.3:** Record: No other commit in this tree changes `MAX_WAIT_US`
to 500000 or otherwise lengthens the DIG inbox wait. `git log -S
MAX_WAIT_US` on this file only finds the macro introduction.

## PHASE 7: SUBSYSTEM

**Step 7.1:** Record: AMD DRM display (DC / DMUB). Criticality is
IMPORTANT: it is the display path for AMD GPUs, not core mm/scheduler,
and it affects every AMD GPU user whose DCN still uses the timeout.

**Step 7.2:** Record: `dc_dmub_srv.c` is actively changing in this tree
(DMU recovery, LSDMA, warning fixes). The 100 ms limit is older than
that churn.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Record: Driver-specific. AMD GPUs whose DC debug struct
does not set `disable_timeout`. DCN 3.5/3.6/4.2/4.2b already wait
without this cap.

**Step 8.2:** Record: Trigger is amdgpu reload, while DMCUB is in
extended DPPHY polling. That is driver re-init, not a steady-state
frame. An unprivileged user does not reload amdgpu. Once the driver is
reloading, the bad wait runs inside ordinary PHY enable.

**Step 8.3:** Record: The host stops waiting before INBOX1 RPTR moves,
logs a debug “No reply for DMUB command”, and the transmitter helper
still returns success. Later link programming runs while the PHY command
is still outstanding. Failure mode is a display that does not come up
cleanly after reload. Severity HIGH for that display path. It is not an
oops, deadlock, or memory-safety bug in this tree, because recovery-on-
timeout is a stub.

**Step 8.4:** Record: Benefit is high for the reload case: the driver
waits out the firmware poll (up to 500 ms) instead of racing it. Risk is
low-to-medium. One constant, early return on success, but the worst-case
IRQ-disabled hold of `dmub_lock` grows from 100 ms to 500 ms for every
DMUB command that actually runs that long, including unrelated hangs.
Fast commands are unaffected. The tradeoff is the one upstream accepted.

## PHASE 9: SYNTHESIS

**Step 9.1:** For: the short timeout is real and still in v7.3.6; the
DIG command path uses it; RPTR is the hardware read pointer; the fix is
one line and matches the lore patch; display CI tested the series; Tom
Chung reviewed it; Alex Deucher applied it; it is in the 7.4-rc1 drm
pull; it applies cleanly here. Against: no user report; the ceiling is
global rather than DIG-only; the wait holds a spinlock with IRQs off;
the DIG helper ignores the timeout return; some newer DCN ASICs already
disable the timeout. Unresolved: no public reproducer beyond the commit
text, and no measurement of how often the poll exceeds 100 ms.

**Step 9.2:**
1. Obviously correct and tested? PASS. One constant, same loop, series
   Tested-by on Ubuntu 26.04. The IRQ-off stretch is the existing
   mechanism with a longer bound.
2. Fixes a real bug that affects users? PASS. Reload can time out a PHY
   command before the firmware consumes it, and the driver proceeds.
3. Important? PASS. Hardware timing failure on display bring-up.
   Severity HIGH for the display, not a panic.
4. Small and contained? PASS. 1 line, one file.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The macro and call path are here; context
   matches.

**Step 9.3:** Record: Hardware timing workaround for DMCUB DPPHY
programming. Same class as a device-specific delay fix.

**Step 9.4:** Backport it to v7.3.6. The 100 ms cap is what this tree
runs, the DIG inbox path is here, and 500 ms is the bound that lets the
host see INBOX1 RPTR move before it continues. The extra wait happens
only when the firmware is still busy or actually hung.

Verification:
- [Phase 1] Parsed subject and tags from the supplied commit message:
  Reviewed-by Tom Chung, Tested-by Daniel Wheeler, SOB Wayne Lin and
  Alex Deucher. No Fixes, Reported-by, or Cc stable.
- [Phase 2] Diff is one line: `MAX_WAIT_US` 100000 → 500000 in
  `dc_dmub_srv.c`. Confirmed the five call sites in that file.
- [Phase 2] `dmub_srv_wait_for_idle()` polls until the inbox ring is
  empty or `timeout_us` elapses (`dmub_srv.c` around 1157–1180). RPTR is
  the hardware pointer via `get_inbox1_rptr` in
  `dmub_srv_update_inbox_status()`.
- [Phase 2] DIG ENABLE and voltage/pre-emphasis go through
  `transmitter_control_dmcub` / `transmitter_control_dmcub_v1_7`
  (`command_table2.c`) with `DM_DMUB_WAIT_TYPE_WAIT`. Both ignore the
  bool return and the v1.6/v1.7 callers return `BP_RESULT_OK`.
- [Phase 2] `dm_execute_dmub_cmd()` holds
  `spinlock_irqsave(&adev->dm.dmub_lock)` around the wait
  (`amdgpu_dm_dmub.c`).
- [Phase 3] `git blame` line 44: macro added by `443c30f243a3f`. `git
  show` of that commit shows it replaced literal `100000` with
  `MAX_WAIT_US`.
- [Phase 3] `git log --author='Wayne Lin'` on the touched files in this
  tree returned no commits.
- [Phase 4] `b4 dig` was not used: the commit object is not in this
  checkout, so there is no local SHA. Lore raw fetch found the patch at
  https://lore.kernel.org/all/20260805063937.2145774-22-
  chiahsuan.chung@amd.com/ and the same diff.
- [Phase 4] Cover letter https://lore.kernel.org/all/20260805063937.2145
  774-1-chiahsuan.chung@amd.com/ lists it as a DIG PHY wait fix inside a
  34-patch series.
- [Phase 4] Daniel Wheeler Tested-by reply, 2026-08-12, covers the whole
  series on Ubuntu 26.04 GNOME Wayland.
- [Phase 4] Dave Airlie’s 7.4-rc1 pull lists “drm/amd/display: Extend
  DMUB wait for DIG PHY programming commands”. No NAK and no stable
  discussion found.
- [Phase 5] `dc_wake_and_execute_dmub_cmd(` appears across link, BIOS,
  PSR, ABM, and clock callers. `enable_dmu_recovery` has no assignment
  in this tree. `dm_helpers_dmu_timeout()` is a stub.
- [Phase 5] `disable_timeout = true` only in `dcn35`, `dcn36`, `dcn42`,
  and `dcn42b` resource files.
- [Phase 6] `git describe HEAD` → v7.3.6. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Local `MAX_WAIT_US` is 100000.
  No later timeout fix in `git log -S MAX_WAIT_US --
  drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c`.
- [Phase 8] Failure mode taken from the wait/return path above: debug
  timeout, then the driver continues before RPTR advances. Not a panic
  in this tree.
- UNVERIFIED: No public bug report or measurement of how often the DPPHY
  poll exceeds 100 ms. Not verified that GPU reset, rather than module
  reload, takes the same extended-poll path.

**YES**

 drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
index 47fa3d4265e08..c65513867be75 100644
--- a/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
+++ b/drivers/gpu/drm/amd/display/dc/dc_dmub_srv.c
@@ -41,7 +41,7 @@
 #define DC_LOGGER CTX->logger
 #define GPINT_RETRY_NUM 20
 
-#define MAX_WAIT_US 100000
+#define MAX_WAIT_US 500000
 
 static void dc_dmub_srv_construct(struct dc_dmub_srv *dc_srv, struct dc *dc,
 				  struct dmub_srv *dmub)
-- 
2.53.0

