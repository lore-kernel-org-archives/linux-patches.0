Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873565;
	b=qwOJ7anC/l5zlIlnOxI+dE4cbJ5DfkWnk3LDmuqc/v3BJknU9BoiQQfKI/d4IjTXW2Q6
	 SBal25qs71hpiqVSGiXU7PNWNyFoZgiNSQsqHUkFU2eYRckfYYboBYA++ZKw28XiJDT8K
	 wpzEUjhcB6oPHJ0xhjqzngvdNcSXSi51kuf4xktGqGZm0yGvrFXGXf7+fQDZAZB5yJIJu
	 TzjNkb+rjrb2Yo/WDgNneVKz2mykGywieoJdjKQKBlNrVc2sg7Gp1yGdjUlUf9JgxWXkP
	 f+8j4KraF7kjxdbkQ/0Vclfzd5lbYE3Not0ECkSz1E1dhQmAci6VBWtxpY8gLo02tXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=XjcdM6YOf1xNJD6kxNyp1u5B7/JwEeXGZA0z7CgbxGw=;
	b=HRqKFgi/WMalxbdAWbX24/a/0X9/4gOH9WGTu6VMQP6kNOANoAqzZmn7lwBVcWWsDqeE
	 KadKewnTSmSIbm/4yRS1WsDQ6qczmWDH1JnZ0raNlDUUPHrxTDGDDqgiibrd7PhZ+55kP
	 HnIZ4Ijg8zGe77YbLNmAKwSU+kPW+DjUAYofOK9kaL70udB/IFRSwIBLPO3kISyg/3wEy
	 Y01O8URLJ0XI96O2jSTf1O4WhhDB1OUW78O6ywYmCG9X+NBNEre/BvXJ14A5KGbeHrwSN
	 iMxhGgvYi44OuVPFVYTvtaFP28vzQOQLmxO0+LDsHyhTBzo1ap5WyIoz7k6J8OBXOlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdP+8zRv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B91A606CB93;
	Mon, 21 Dec 2026 17:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdP+8zRv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A35C1F000D9;
	Mon, 21 Dec 2026 17:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873565;
	bh=XjcdM6YOf1xNJD6kxNyp1u5B7/JwEeXGZA0z7CgbxGw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KdP+8zRvwPUszhkENku7Br26hTjw+mH2fZ6H8yCarIDPoBH45ewlfG/k+1lYS5pgP
	 aFMizK7qgwyROB8jg8P7U8fIYblevsmqkgktmXNRM++nbCohDyWTFDjhnfSN0YAN4+
	 c4j5CUYOT4E7jvmyLfmtUGJt+s6QQOaF5RJHy2E0OPsMhVCDVYwnxGkQJ+f1Dd07MN
	 9Mg+GLIm9uhZFJ25AhbmtQKZlGIWnfTzHR1hYO0ZIrQ2FIUvN4j0l6K87RiklKE4LC
	 pWcjRiB6ky3qkgi7nDE+ZmkxXqh5+BxZEDmYxUxK8tMNBnLIHfGpeHfeGKlcaw5ERi
	 4k6jT6dt3wIvA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: Add support for BOE panel used in KD116N36-30NB-A001
Date: Mon, 21 Dec 2026 11:51:52 -0500
Message-ID: <20261221171316.1184659-197-sashal@kernel.org>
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

From: Yongxing Mou <yongxing.mou@oss.qualcomm.com>

[ Upstream commit e7dee5c0ff819034092befc1cdba2e008a5c5ee3 ]

Add the BOE 0x0b21 panel entry used in the K&D Technology
KD116N36-30NB-A001 eDP LCM, place the EDID here for subsequent
reference. Timing values come from the KD116N36-30NB-A001 spec.

00 ff ff ff ff ff ff 00 09 e5 21 0b 00 00 00 00
01 1e 01 04 a5 1a 0e 78 0a 24 10 97 59 54 8e 27
1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 b2 39 80 d4 70 38 4b 40 30 20
36 00 04 8c 10 00 00 1a 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 1a 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fe
00 51 56 31 31 36 46 48 42 2d 4e 38 31 0a 00 b3

Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20260901-edp-id-boe-v1-1-f5e2c44255f7@oss.qualcomm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line panel ID for hardware that this tree already drives.
It should be backported to Linux 7.3.6.

## PHASE 1: COMMIT MESSAGE FORENSICS

**Step 1.1:** Record: [drm/panel-edp] [Add] [BOE 0x0b21 panel entry used
in the K&D KD116N36-30NB-A001 eDP module]

**Step 1.2:** Record:
- Reviewed-by: Douglas Anderson <dianders@chromium.org> (reviewer for
  `drivers/gpu/drm/panel/panel-edp.c` in `MAINTAINERS`)
- Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
- Signed-off-by: Douglas Anderson <dianders@chromium.org> (he also
  pushed it)
- Link: https://patch.msgid.link/20260901-edp-id-
  boe-v1-1-f5e2c44255f7@oss.qualcomm.com
- No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. Absence
  of Cc: stable is expected for this review.

**Step 1.3:** Record: The body adds the BOE panel ID 0x0b21 used in the
K&D Technology KD116N36-30NB-A001 LCM and pastes the EDID for reference.
Timing is taken from that module’s spec. The EDID decodes to vendor BOE,
product 0x0b21, monitor name `QV116FHB-N81`, which matches the string in
the new table row. No crash, version range, or stack trace is described.

**Step 1.4:** Record: This is a device-ID addition, which stable rules
accept on its own. It is also the fix the driver asks for: an
unrecognized panel ID hits `WARN_ON` and falls back to conservative
power delays.

## PHASE 2: DIFF ANALYSIS

**Step 2.1:** Record: `drivers/gpu/drm/panel/panel-edp.c`, +1/−0.
Function context is the `edp_panels[]` initializer. Single-file, one-
line table addition.

**Step 2.2:** Record: Before, `edp_panels[]` jumps from BOE 0x0b1e
(`NE140QDM-N6A`) to BOE 0x0b34 (`NV122WUM-N41`). After, BOE 0x0b21
(`QV116FHB-N81`) sits between them and points at the existing
`delay_200_500_e80` profile (`hpd_absent` 200, `unprepare` 500, `enable`
80). Only probe of that panel ID changes.

**Step 2.3:** Record: Hardware device-ID / quirk. `find_edp_panel()` is
a linear scan on `panel_id` (and EDID identity). A miss in
`generic_edp_panel_probe()` does `WARN_ON(!panel->detected_panel)`, logs
“Unknown panel … using conservative timings”, and sets `unprepare =
2000` and `enable = 200`. The new row supplies the spec delays and the
panel name. The EDID block in the message is documentation only; modes
still come from the panel EDID.

**Step 2.4:** Record: Obviously correct and minimal. `delay_200_500_e80`
and `EDP_PANEL_ENTRY` already exist. 0x0b21 is sorted between 0x0b1e and
0x0b34 and does not collide with another ID. Only this panel ID is
affected. Regression risk is confined to machines with this panel, and
the chosen profile is the same one already used by many BOE entries.
Douglas Anderson reviewed it and pushed it.

## PHASE 3: GIT HISTORY

**Step 3.1:** Record: There is no buggy line to blame. The neighboring
rows are long-standing: 0x0b1e is `1a304a2f8f7dbe` (Val Packett,
2025-07-06) and 0x0b34 is `1511d3c4d2bb30` (Langyan Ye, 2025-07-23).
Both are ancestors of HEAD. The generic unknown-panel `WARN_ON` path has
been in `generic_edp_panel_probe()` since the generic eDP panel support
landed. The missing ID is the gap.

**Step 3.2:** Record: No Fixes: tag. Not applicable.

**Step 3.3:** Record: Recent history of `panel-edp.c` is the same class
of one-line ID additions (`NE140QDM-NX2`, `NE160QDM-NY1`, Sharp
LQ120P1JX51, and others). This commit is standalone. Upstream shortlog
lists four other Yongxing Mou commits in the 7.4 drm pull; they are
`drm/msm/dp` changes and do not touch this file.

**Step 3.4:** Record: Yongxing Mou has no commits under
`drivers/gpu/drm/panel/` in this tree. Douglas Anderson is the listed
reviewer of the generic eDP panel driver and is the person who reviewed
and applied the patch.

**Step 3.5:** Record: No prerequisite commit. `delay_200_500_e80` is
defined at line 1801 of this tree. The patch applies at the existing
0x0b1e / 0x0b34 boundary (lines 2062–2063). `git log --grep=0x0b21 --
drivers/gpu/drm/panel/panel-edp.c` is empty.

## PHASE 4: MAILING LIST

**Step 4.1:** Record: Submitted 2026-09-01 as a single v1 patch,
Message-Id `20260901-edp-id-boe-v1-1-f5e2c44255f7@oss.qualcomm.com`.
Douglas Anderson replied 2026-09-02 with Reviewed-by and “Pushed to drm-
misc-next” as commit `e7dee5c0ff819034092befc1cdba2e008a5c5ee3`. No NAK,
no requested changes, no later revision. No reviewer added Cc: stable.

**Step 4.2:** Record: Original To/Cc included Douglas Anderson, Neil
Armstrong, Jessica Zhang, the drm-misc maintainers, dri-devel, and
linux-kernel. That is the generic eDP panel reviewer plus the DRM panel
maintainers.

**Step 4.3:** Record: No Reported-by and no bugzilla/syzbot link. The
report is the patch itself: this panel is in shipping K&D modules and is
unknown to the driver.

**Step 4.4:** Record: Not a multi-patch series. The other Yongxing Mou
commits in the 7.4 pull are unrelated MSM DP work.

**Step 4.5:** Record: No stable-list discussion found. The commit is in
mainline: Dave Airlie’s “drm for 7.4-rc1” pull (2026-10-22) lists
“panel-edp: Support … KD116N36-30NB-A001” and the shortlog line
“Yongxing Mou: drm/panel-edp: Add support for BOE panel used in
KD116N36-30NB-A001”. pr-tracker-bot recorded the merge into
torvalds/linux.git on 2026-10-24 as `5b0764a53235`.

`b4 dig -c` was not run: `e7dee5c0ff819` is not an object in this
checkout. The thread was recovered from lore search and the openwall
copy of Anderson’s reply.

## PHASE 5: CODE SEMANTIC ANALYSIS

**Step 5.1:** Record: No function body changes. The data change is one
`edp_panels[]` entry consumed by `find_edp_panel()`.

**Step 5.2:** Record: `find_edp_panel()` is called from
`generic_edp_panel_probe()`. That runs from `panel_edp_probe()` when the
node is compatible with `"edp-panel"`. `panel_edp_probe()` is the
platform and DP-AUX probe path. Trigger is panel probe during display
init, not a general syscall.

**Step 5.3:** Record: On a hit, probe copies `detected_panel->delay`
into the runtime descriptor and logs “Detected BOE QV116FHB-N81”. Modes
still come from EDID. On a miss, `panel_edp_set_conservative_timings()`
forces a 2000 ms unprepare and a 200 ms enable and stores
`ERR_PTR(-EINVAL)`, which debugfs reports as `UNKNOWN`.

**Step 5.4:** Record: Reachable on any board that probes this eDP panel
through the generic `edp-panel` compatible (typical AUX-bus
laptop/Chromebook path). An unprivileged user does not invoke it
directly; it runs at device probe and on later power cycles.

**Step 5.5:** Record: The file is a large table of the same
`EDP_PANEL_ENTRY` pattern, including many BOE rows that already use
`delay_200_500_e80`. No second copy of this ID exists.

## PHASE 6: LOCAL TREE

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`). `panel-edp.c`, `edp_panels[]`,
`delay_200_500_e80`, and the unknown-panel `WARN_ON` path are all
present. Grep finds no `0x0b21`, `QV116FHB-N81`, or `KD116N36`. The bug
(unknown panel → warning + conservative delays) exists in this tree.

**Step 6.2:** Record: Clean apply. Local context is identical to the
patch:

```2062:2063:drivers/gpu/drm/panel/panel-edp.c
        EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b1e, &delay_200_500_e80,
"NE140QDM-N6A"),
        EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b34, &delay_200_500_e80_d50,
"NV122WUM-N41"),
```

**Step 6.3:** Record: No earlier or alternate fix for 0x0b21 in this
file’s history.

## PHASE 7: SUBSYSTEM

**Step 7.1:** Record: DRM generic eDP panel driver
(`drivers/gpu/drm/panel/panel-edp.c`). Criticality: IMPORTANT for users
of that panel, peripheral for everyone else. `MAINTAINERS` lists Douglas
Anderson as reviewer of “DRM DRIVER FOR GENERIC EDP PANELS”.

**Step 7.2:** Record: Actively maintained. The last 15 commits on this
file in 7.3.6 are panel-ID and timing fixes, several from 2026, so this
tree already carries the same class of change.

## PHASE 8: IMPACT AND RISK

**Step 8.1:** Record: Driver-specific. Users of the BOE QV116FHB-N81
cell in the K&D KD116N36-30NB-A001 11.6" FHD eDP module. Every other
panel ID keeps its current row.

**Step 8.2:** Record: Triggers on every probe of this panel, and again
whenever power sequencing runs (blank, suspend, resume). Common for
owners of the hardware. Not an unprivileged-user attack surface.

**Step 8.3:** Record: Without the row the driver emits a `WARN_ON` and a
dev_warn on probe (kernel warning taint) and waits 2000 ms to unprepare
and 200 ms to enable instead of the spec’s 500 ms and 80 ms. The panel
still lights up from EDID. Severity is MEDIUM for the warning and the
multi-second power delay, and the change is in the explicit “add a
device ID” stable category. Failure mode is not a panic or data
corruption.

**Step 8.4:** Record: Benefit is real for that hardware: the warning
goes away and power sequencing matches the spec the maintainer accepted.
Risk is very low (one line, existing delay struct, no API or behavior
change for any other ID). Benefit outweighs risk.

## PHASE 9: SYNTHESIS

**Step 9.1:** For: one-line ID in an existing driver; stable rules allow
device IDs; it removes a deliberate `WARN_ON` and replaces overly long
fallback delays with spec delays; reviewed and applied by the subsystem
reviewer; in mainline since the 7.4-rc1 drm merge (2026-10-24);
dependencies and insertion context are already in 7.3.6; no effect on
other panels. Against: no Cc: stable (not a negative signal); no
separate user bug report; the display still works via the conservative
fallback, so this is hardware enablement rather than a crash fix.
Unresolved: no follow-up correction showed up in the 7.4 pull shortlog
or in searches for `QV116FHB-N81` / `0x0b21`; a later timing tweak after
7.4-rc1 was not found.

**Step 9.2:**
1. Obviously correct and tested? PASS. One sorted table row, existing
   delay object, maintainer Reviewed-by and push, in mainline since
   2026-10-24.
2. Fixes a real bug that affects users? PASS. Unknown ID warns on every
   probe and uses 2000/200 ms delays instead of the spec’s 500/80 ms.
   Stable rules also accept a device ID by itself.
3. Important issue? PASS as a device ID and a hardware quirk. The
   concrete symptom is a `WARN_ON` plus slow panel power cycles,
   severity MEDIUM, limited to this panel.
4. Small and contained? PASS. +1 line, one file.
5. No new features or APIs? PASS. No new function, sysfs, parameter, or
   uAPI. The name string is only the existing debugfs/log label.
6. Can apply to this tree? PASS. Neighboring rows and
   `delay_200_500_e80` match.

**Step 9.3:** Record: Device-ID addition to an existing driver, which
`Documentation/process/stable-kernel-rules.rst` allows (“fix a real bug
that bothers people or just add a device ID”). It is also the hardware-
quirk entry the driver’s unknown-panel path exists to collect.

**Step 9.4:** Backport to this 7.3.6 tree. The generic eDP driver is
already here, the delay profile is already here, and machines with this
panel currently warn and wait on the conservative fallback. The change
cannot affect any other panel.

## Verification

- [Phase 1] Parsed subject and tags from the supplied message: Reviewed-
  by and Signed-off-by Douglas Anderson, Link to msgid `20260901-edp-id-
  boe-v1-1-f5e2c44255f7@oss.qualcomm.com`. No Fixes, Reported-by, or Cc:
  stable.
- [Phase 1] Decoded the pasted EDID: product bytes `21 0b` → 0x0b21;
  descriptor `51 56 31 31 36 46 48 42 2d 4e 38 31` → `QV116FHB-N81`.
- [Phase 2] Diff is a single `EDP_PANEL_ENTRY('B','O','E', 0x0b21,
  &delay_200_500_e80, "QV116FHB-N81")` between 0x0b1e and 0x0b34.
- [Phase 2] Read `delay_200_500_e80` at lines 1801–1805: hpd_absent 200,
  unprepare 500, enable 80.
- [Phase 2] Read `generic_edp_panel_probe()` lines 820–839 and
  `panel_edp_set_conservative_timings()` lines 755–771: miss path is
  `WARN_ON`, dev_warn, unprepare 2000, enable 200.
- [Phase 3] `git blame -L 2030,2080` on `panel-edp.c`: 0x0b1e is
  `1a304a2f8f7dbe`, 0x0b34 is `1511d3c4d2bb30`. `git merge-base --is-
  ancestor 1a304a2f8f7dbe HEAD` succeeded.
- [Phase 3] `git log --oneline -15 -- drivers/gpu/drm/panel/panel-
  edp.c`: recent commits are the same style of panel-ID additions.
- [Phase 3] `git log --author="Yongxing Mou" -- drivers/gpu/drm/panel/`:
  empty in this tree.
- [Phase 3] `git log --grep=0x0b21 -- drivers/gpu/drm/panel/panel-
  edp.c`: empty.
- [Phase 4] Lore search found the v1 posting (2026-09-01) and Anderson’s
  reply (2026-09-02). Openwall copy confirms Reviewed-by and push of
  `e7dee5c0ff819034092befc1cdba2e008a5c5ee3`. No v2 and no NAK.
- [Phase 4] Direct lore URL fetch returned 403; content was taken from
  the lore search hit and https://lists.openwall.net/linux-
  kernel/2026/09/02/2555.
- [Phase 4] `b4 dig -c` not run: that SHA is not in this checkout.
- [Phase 4] drm 7.4-rc1 pull shortlog (https://lists.openwall.net/linux-
  kernel/2026/10/22/45) line 4208 names this commit; pr-tracker-bot
  (2026-10-24) says the pull merged as `5b0764a53235`. Other Yongxing
  Mou commits in that pull are `drm/msm/dp`, not this driver.
- [Phase 5] `find_edp_panel()` at lines 2211–2232 is a linear `panel_id`
  compare. Callers: `generic_edp_panel_probe()` ← `panel_edp_probe()`
  when compatible is `edp-panel` (line 931), from platform and DP-AUX
  probe.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Grep for `0x0b21` /
  `QV116FHB-N81` / `KD116N36` in `panel-edp.c`: no matches. Insertion
  context verified at lines 2062–2063.
- [Phase 7] `MAINTAINERS` “DRM DRIVER FOR GENERIC EDP PANELS”: reviewer
  Douglas Anderson, file `drivers/gpu/drm/panel/panel-edp.c`.
- [Phase 8] Failure mode taken from the probe code above, not from an
  external crash report. No follow-up timing fix for this ID was found
  in the 7.4 pull shortlog or in a search for `QV116FHB-N81`.
- UNVERIFIED: Whether a timing correction landed in mainline after the
  7.4-rc1 merge. Nothing in the searches indicated one, and that did not
  change the verdict.

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 96783d5e27fc7..bfb49b647b961 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2060,6 +2060,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0af2, &delay_200_500_e50_p2e80, "NE140QDM-NX2"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b09, &delay_200_500_e50_po2e200, "NV140FHM-NZ"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b1e, &delay_200_500_e80, "NE140QDM-N6A"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b21, &delay_200_500_e80, "QV116FHB-N81"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b34, &delay_200_500_e80_d50, "NV122WUM-N41"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b43, &delay_200_500_e200, "NV140FHM-T09"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x0b56, &delay_200_500_e80, "NT140FHM-N47"),
-- 
2.53.0

