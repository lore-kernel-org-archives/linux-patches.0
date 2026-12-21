Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874632;
	b=y2dvItkbHYUEWZjwg9kd+pOAv/Pf61WD+/g4YypW8Nplas5hsO97bxu+9rPUx0z3HQRl
	 H12Pg50P2QhY6CgXrqvc2QgQaTyDFih0Bxi2+27yEF2JLChYaboH9q6DpdZXQ7wJyr4ns
	 S1p+c2lp4QFPeV8DJRPA5V/z8nOBkpWI61H+JyDVzSaHfxajux2F0Xap08q3URLQCbMG9
	 8DmFx+zJx/VkYbmnDZVwVWWmcYKAKACrZppyhJv8iCLK+R71mb0X+cS7Bluy92LUZ1fao
	 HsdSs/nGdcCAVcuvSB3O/XAEjrEQT2BUgRVamHJZ7IwiHZ9stEQf0Ron466MHN0tvCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874632;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NkdVGNkDfE2Z2gECberDpATydzMKxsXHUz0uB0lHTHA=;
	b=f7ohy8+wruf5dwN1muR3auuQzHXNv6fynAtPhfv7N3bdUmhzkBh77d4qT3UF06cojk72
	 MGnu4ryR/k+KUoVONn5B2LBX1QMm2td3YLaMu5TohifgCosOgJXTO7PbBUQkbhELl+9YG
	 aFRqUaGsfBlx7fsjtRoHdbNrQ6BmkcMe7JfNeT+V6Qtxe70O/Z7bluldqiAAeOmClG2cx
	 BxypK0B/hz81l+od5vo/B5G7ddjcViVJGugQjmg6QOEGQNr42fgyPf+xJi5oiBpnedMXw
	 Txp0fjGFOjX/2RH5vDC7lZ3DiU4XnqYGNoRBic/T2nmnfVXDSiKrLfgt/hl/u74uPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma2k3QoU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E34A360B139B;
	Mon, 21 Dec 2026 17:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ma2k3QoU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FB471F000D9;
	Mon, 21 Dec 2026 17:37:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874631;
	bh=NkdVGNkDfE2Z2gECberDpATydzMKxsXHUz0uB0lHTHA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ma2k3QoU+lXp+ES2scMcCCKvE89/zjC/JT1efPXsQmtkL4v4wQSi62EHrLwiAYqLp
	 iOzlDVvAwQI8DuRbECEfpxKxtE/33bMygJgOxp12F1gYQrBJdQV2CdnuTc8srCq4le
	 jEuL5TTJxRrqEKbVrGxtHbmsz9LiyhIQXqW8aPqaxupMRQPHv+uYGN5onSYQ2J9qsS
	 PB4HfmkwWlIloga2kQWte/5F20dlx1blIYMFeh8XN+yd/JDx/+aM6q7u9CPhZCWpot
	 o8E30d+agl8TyQ5yycebSLB24sUdELcZvobz5GhUD94M5uNufAV752a8kvdx0V7ZGE
	 q/21pTqw705VA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/panel-edp: Support MNE007QS3-F and TM140VDXP15 edp panel
Date: Mon, 21 Dec 2026 12:01:29 -0500
Message-ID: <20261221171316.1184659-774-sashal@kernel.org>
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

From: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>

[ Upstream commit ae3592a2b58a9acc6e6211440f0f638b79b96e9b ]

MNE007QS3-F raw edid:
00 ff ff ff ff ff ff 00 0e 77 87 14 00 00 00 00
0f 24 01 04 a5 1e 13 78 03 2c c5 94 5c 59 95 29
1e 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 35 30 80 a0 70 b0 24 40 30 20
66 00 2d bc 10 00 00 1a 00 00 00 fd 00 28 3c 4b
4b 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 3d
4c 20 20 20 20 20 20 20 20 20 20 ff 00 00 00 fc
00 4d 4e 45 30 30 37 51 53 33 2d 46 0a 20 01 41

70 20 79 02 00 21 00 1d c8 0b 5d 07 80 07 b0 04
80 3f 79 5c 9e 05 95 9c f2 1d 02 45 54 b0 5c b0
5c 00 42 12 78 22 00 14 8c 5a 02 85 7f 07 9f 00
2f 80 1f 00 af 04 23 00 05 00 05 00 2b 00 0c 27
00 28 3b 00 00 27 00 28 3b 00 00 2e 00 06 00 42
b0 5c b0 5c 81 00 1e 72 1a 00 00 03 01 28 3c 00
00 53 ff 53 ff 3c 00 00 00 00 e3 05 04 00 e6 06
01 01 53 53 ff 00 00 00 00 00 00 00 00 00 7e 90

TM140VDXP15 raw edid:
00 ff ff ff ff ff ff 00 51 a1 37 21 00 00 00 00
0b 24 01 04 a5 1e 13 78 03 2b a5 97 5b 57 8c 28
20 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 24 31 80 a0 70 b0 3c 40 30 20
a6 00 2d bc 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 fe 00 3d
4c 20 20 20 20 20 20 20 20 20 20 ff 00 00 00 fc
00 54 4d 31 34 30 56 44 58 50 31 35 0a 20 01 dd

70 20 79 02 00 21 01 1d c2 0b 58 07 80 07 b0 04
80 71 69 5b 79 d5 8c 87 82 20 02 45 54 b0 5c b0
5c 00 42 12 78 22 00 14 3f 66 02 85 7f 07 9f 00
2f 80 1f 00 af 04 3b 00 05 00 05 00 2b 00 0c 27
00 28 3b 00 00 27 00 28 3b 00 00 2e 00 06 00 42
b0 5c b0 5c 81 00 17 72 1a 00 00 03 01 28 3c 00
00 53 ff 53 ff 3c 00 00 00 00 e3 05 04 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 0a 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20260820012554.4038893-1-zhouhaikun5@huaqin.corp-partner.google.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. These two panel IDs are missing from
`edp_panels[]`, and the two-line addition belongs in this tree: without
it, those panels hit a boot-time warning and run the slow fallback power
sequence.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [drm/panel-edp] [Support] [add CSW MNE007QS3-F (0x1487) and TMA
TM140VDXP15 (0x2137) to the generic eDP panel delay table]

**Step 1.2**
Tags present:
- Signed-off-by: Haikun Zhou \<zhouhaikun5@huaqin.corp-
  partner.google.com\> (author; Huaqin ChromeOS partner)
- Reviewed-by: Douglas Anderson \<dianders@chromium.org\>
- Signed-off-by: Douglas Anderson \<dianders@chromium.org\> (applier)
- Link: https://patch.msgid.link/20260820012554.4038893-1-
  zhouhaikun5@huaqin.corp-partner.google.com

No Fixes:, Reported-by:, Tested-by:, Acked-by:, or Cc: stable. Absence
of Fixes: and Cc: stable is expected for this review. No syzbot report.

**Step 1.3**
Record: The body is the two raw EDIDs and nothing else. No crash, oops,
or version range is described. The EDIDs identify the panels the table
must recognize. Failure mode is implied by the driver, not stated in the
message: an unrecognized panel ID takes the unknown-panel path.

**Step 1.4**
Record: This is a hardware ID / power-sequence entry, the panel-edp form
of a device ID. The subject verb is "Support", and the change is the
entry that stops the unknown-panel fallback for these two IDs.

## Phase 2: Diff analysis

**Step 2.1**
Record: `drivers/gpu/drm/panel/panel-edp.c`, +2/−0. Functions touched:
the `edp_panels[]` initializer only. Scope: single-file, two table rows.

**Step 2.2**
Hunk 1: before, CSW product IDs jump from 0x1486 (MNE001BS6-2) to
0x1519. After, 0x1487 is MNE007QS3-F with `&delay_200_500_e50`.
Hunk 2: before, TMA jumps from 0x2094 (TL140VDMS03-01) to 0x2139
(TM156VDXP25). After, 0x2137 is TM140VDXP15 with the same delay profile.
Both rows sit on the normal probe path inside
`generic_edp_panel_probe()`, which copies `detected_panel->delay` when
`find_edp_panel()` hits.

**Step 2.3**
Record: [hardware quirk / panel ID] The IDs match the EDIDs. CSW 0x1487:
manufacturer bytes `0e 77` decode to C/S/W, product `87 14` is 0x1487,
name descriptor is `MNE007QS3-F`. TMA 0x2137: bytes `51 a1` decode to
T/M/A, product `37 21` is 0x2137, name is `TM140VDXP15`.
`delay_200_500_e50` is hpd_absent 200 ms, unprepare 500 ms, enable 50
ms. Sibling rows MNE007QS3-6 (0x143f) and MNE007QS3-7 (0x1448) already
use that profile in this file. Sort order is preserved (0x1486 < 0x1487
< 0x1519, and 0x2094 < 0x2137 < 0x2139).

**Step 2.4**
Record: Obviously correct for the match itself. No new API, lock, or
structure. The only behavioral change is for these two IDs: they leave
the fallback (unprepare 2000 ms, enable 200 ms, plus `WARN_ON`) and use
the named profile. Douglas Anderson accepted it and asked whether a
disable delay was needed because some neighbors have one. The author
replied that the hardware meets the vendor spec after testing.
MNE007QS3-6 and MNE007QS3-7 in this tree also have no disable delay.
Regression surface is limited to boards that actually have these two
panels.

## Phase 3: Git history

**Step 3.1**
Record: The missing rows sit between lines introduced by `1f223eb221ee`
(Haikun Zhou, 2026-07-06, MNE001BS6-2) and `e3e411061067` (CSW 0x1519),
and between `518867b09394` (TMA 0x2094, 2025-07-31) and `c8d3d795dd40`
(TMA 0x2139). `delay_200_500_e50` has been in the file since
`5540cf8f3e8d` (Douglas Anderson, 2021-09-14). The generic unknown-panel
fallback and `edp_panels[]` lookup are long-standing in this driver.

**Step 3.2**
Record: No Fixes: tag. Nothing to follow. The behavior being corrected
is the absence of these IDs from a table that already exists here.

**Step 3.3**
Record: Recent history of this file is the same class of change
(`Support MNE001BS6-2 and MNF601BS4-1`, `Add Sharp LQ120P1JX51`, `Add
BOE NE140QDM-NX2`, `Add CMN N116BCP-EA2`). The Sharp commit in this tree
states the user-visible result of a missing row: a `WARN_ON` in probe
and conservative timings. `1f223eb221ee`, `6ed8d820cea9`,
`354b9c43d36c`, and `35b6cf07851a` are all ancestors of `v7.3`. This
patch is standalone. No "patch X/Y".

**Step 3.4**
Record: Haikun Zhou already landed the same style of CSW panel entries
in this tree (`1f223eb221ee`). Douglas Anderson is the listed reviewer
for `drivers/gpu/drm/panel/panel-edp.c` in MAINTAINERS and is the person
who applied this patch.

**Step 3.5**
Record: No prerequisite commit. The macros, the delay object, and both
insertion points exist. The patch does not depend on code added after
7.3.

## Phase 4: Mailing list

`b4 dig -c` needs an object this checkout does not contain (upstream id
cited by the maintainer is `ae3592a2b58a`). The msgid thread was fetched
directly.

**Step 4.1**
Record: https://lore.kernel.org/dri-
devel/20260820012554.4038893-1-zhouhaikun5@huaqin.corp-
partner.google.com/
One revision only (v1). Douglas Anderson, 2026-08-21: "Looks OK and I've
pushed the change" with Reviewed-by, and noted the lack of a disable
delay, asking for a follow-up if one is required. Author, 2026-08-24:
"The hardware meets the vendor specifications after testing." No NAK. No
Cc: stable in the thread.

**Step 4.2**
Record: To: Douglas Anderson, Neil Armstrong, Sam Ravnborg. Cc: dri-
devel, linux-kernel, Daniel Vetter, David Airlie. The panel-edp reviewer
was on To: and reviewed it.

**Step 4.3**
Record: No separate bugzilla or syzbot report. The EDIDs are the
hardware evidence. Dave Airlie's `[git pull] drm for 7.4-rc1`
(2026-10-22) lists `panel-edp: Support MNE007QS3-F, TM140VDXP15, and
KD116N36-30NB-A001`, so the change is in mainline 7.4 and missed 7.3
(tagged 2026-10-18).

**Step 4.4**
Record: Single patch, not a series. The 7.4 pull line also names
KD116N36-30NB-A001; that is a separate panel entry and is not required
for these two rows.

**Step 4.5**
Record: A lore stable query for this subject returned HTTP 404 from this
host, so no stable-list discussion was retrieved. Nothing in the dri-
devel thread explains a decision to keep it out of stable.

## Phase 5: Code semantics

**Step 5.1**
Record: No function body changes. Data added to `edp_panels[]`, consumed
by `find_edp_panel()` and `generic_edp_panel_probe()`.

**Step 5.2**
Record: `generic_edp_panel_probe()` is called from `panel_edp_probe()`
when the node is compatible `"edp-panel"` (the generic AUX-bus panel,
`panel-edp.c` around lines 931 and 1666). That runs at device probe for
the built-in panel. `find_edp_panel()` has that one caller.

**Step 5.3**
Record: On a hit, probe copies `*panel->detected_panel->delay`
(hpd_absent, unprepare, enable). On a miss,
`panel_edp_set_conservative_timings()` sets unprepare to 2000 ms and
enable to 200 ms and `WARN_ON(!panel->detected_panel)` logs `Unknown
panel %s %#06x`. `panel_edp_disable()` sleeps only when `delay.disable`
is non-zero, so a zero disable field is an omitted extra wait.

**Step 5.4**
Record: Reachable on every boot and every panel power cycle for a
machine whose eDP panel EDID is one of these two IDs and whose DT uses
`edp-panel`. That is the normal ChromeOS / DT laptop path
(`CONFIG_DRM_PANEL_EDP`, which depends on OF, backlight, and PM). It is
not a syscall an unprivileged user aims at; it is the display coming up.

**Step 5.5**
Record: The file is a long list of the same `EDP_PANEL_ENTRY` pattern.
MNE007QS3-6 and MNE007QS3-7 already use `delay_200_500_e50`. No second
copy of these two IDs exists in the file.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is VERSION 7,
PATCHLEVEL 3, SUBLEVEL 6 (`Linux 7.3.6`, 2026-11-23). `v7.3` is
2026-10-18. `panel-edp.c` and `edp_panels[]` are present. Grep finds no
`MNE007QS3-F`, `TM140VDXP15`, `0x1487`, or `0x2137`. The unknown-panel
bug exists here for those EDIDs. `git log --grep` on this file is empty
for both names.

**Step 6.2**
Record: Clean apply aside from line-number drift. Local context is
identical to the hunks: 0x1486 is immediately followed by 0x1519, and
0x2094 is immediately followed by 0x2139. `delay_200_500_e50` is already
defined at line 1787. Mainline's table is longer (lore hunk is around
line 2236; this tree is around 2145), which is offset, not a conflict.

**Step 6.3**
Record: No earlier or alternate fix for these two IDs is in this tree.

## Phase 7: Subsystem

**Step 7.1**
Record: DRM panel driver, `drivers/gpu/drm/panel/panel-edp.c`.
Criticality: IMPORTANT for machines with these panels, peripheral for
everyone else. The driver itself is the generic eDP panel driver, not a
staging driver.

**Step 7.2**
Record: Actively maintained. The last 25 commits on this file are mostly
new panel rows plus a few real bug fixes (i2c adapter leak, T8 timing
that caused flicker). The table has been the supported way to name a
panel since the identity match landed in 2024 (`bf201127c1b8`).

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific and board-specific. Users of laptops whose
internal panel is CSW MNE007QS3-F or Tianma TM140VDXP15, bound as `edp-
panel`.

**Step 8.2**
Record: Trigger is probe and every later prepare/unprepare of that panel
(boot, suspend/resume, display power). It does not require a special
userspace action. Timing is deterministic once the EDID matches.

**Step 8.3**
Record: Failure mode is a deliberate `WARN_ON` plus `dev_warn` on every
probe, and power sequencing stuck at the unknown-panel margins
(unprepare 2000 ms versus 500 ms, enable 200 ms versus 50 ms). That is a
boot warning and about 1.5 s extra on each panel power-off. Severity:
MEDIUM as a warning and a resume/interactivity delay, and it is the case
the stable rules call out as a device ID. The panel still comes up on
the fallback; the fallback is the bug the table exists to retire. HPD
wait on the fallback is the DT value or a 2 s poll timeout, so the new
200 ms hpd_absent is the tested panel value, not a shorter guess
invented here.

**Step 8.4**
Record: Benefit is high for those devices (warning gone, normal delays,
same profile as the rest of the MNE007QS3 family). Risk is very low: two
lines, existing delay object, maintainer-applied, author-tested. A too-
short enable would matter only on these two IDs, and the maintainer's
disable-delay question was answered with a vendor-spec test. Benefit
outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: real panels, IDs checked against the published EDIDs, two-line
device-ID change, driver and delay symbol already in 7.3.6, context
matches, reviewed and applied by the panel-edp maintainer, author tested
to the vendor spec, same delay already used by MNE007QS3-6/7, upstream
in the 7.4 drm pull, removes a per-boot `WARN_ON` and the 2 s unprepare
fallback.
Against: no crash, CVE, or data corruption; panels do light up on
conservative timings; maintainer wondered about a disable delay; no Cc:
stable in the thread.
Unresolved: stable-list search URL 404'd, so a prior stable rejection
was not found. No follow-up disable-delay patch showed up in the dri-
devel thread.

**Step 9.2**
1. Obviously correct and tested? PASS. ID math matches the EDIDs,
   maintainer pushed it, author reported vendor-spec testing.
2. Fixes a real bug that affects users? PASS. Unknown-panel `WARN_ON`
   and conservative timings on every boot for these panels. Stable rules
   also allow a device ID on its own.
3. Important? PASS as a device ID / hardware timing quirk. Severity of
   the fallback is a warning plus a large suspend delay, which is the
   issue this table is maintained to fix.
4. Small and contained? PASS. +2 lines, one file.
5. No new features or APIs? PASS. Two rows in an existing table,
   existing delay struct.
6. Applies to this tree? PASS. Neighbors and `delay_200_500_e50` are
   present; only the line numbers differ from 7.4.

**Step 9.3**
Record: Device ID addition to an existing driver, and a hardware power-
sequence quirk. Both are stable exceptions. The driver is already in
7.3.6.

**Step 9.4**
These two panels are shipping hardware that this tree already knows how
to drive, except their IDs were never added. Probe warns and then waits
2 s to unprepare. The fix is the same two-line table update this tree
has taken for the rest of the MNE007QS3 family, it applies as written,
and the maintainer already took it upstream.

Verification:
- [Phase 1] Parsed subject and tags from the supplied commit: author
  SOB, Douglas Anderson Reviewed-by and SOB, lore Link; no Fixes,
  Reported-by, or Cc: stable
- [Phase 2] Diff is two `EDP_PANEL_ENTRY` lines in `edp_panels[]`; local
  file has the same neighbors at lines 2145–2146 and 2205–2206
- [Phase 2] EDID decode: CSW 0x1487 name `MNE007QS3-F`; TMA 0x2137 name
  `TM140VDXP15`
- [Phase 2] `delay_200_500_e50` at lines 1787–1791 is hpd_absent 200,
  unprepare 500, enable 50; MNE007QS3-6/7 already use it (lines
  2137–2138)
- [Phase 2] Miss path: `generic_edp_panel_probe()` lines 829–833
  `WARN_ON` and `panel_edp_set_conservative_timings()` sets unprepare
  2000, enable 200
- [Phase 3] `git blame` on the insertion points and on
  `delay_200_500_e50` (`5540cf8f3e8d`, 2021-09-14)
- [Phase 3] `git merge-base --is-ancestor`: the similar panel commits
  `1f223eb221ee`, `6ed8d820cea9`, `354b9c43d36c`, `35b6cf07851a` are in
  `v7.3`
- [Phase 3] `git log --grep=MNE007QS3-F` and `TM140VDXP15` on this file:
  no hits
- [Phase 4] Lore thread fetched: maintainer applied it 2026-08-21, asked
  about disable delay; author said vendor-spec testing passed 2026-08-24
- [Phase 4] drm 7.4-rc1 pull lists `panel-edp: Support MNE007QS3-F,
  TM140VDXP15`
- [Phase 4] Stable lore query returned HTTP 404; no stable discussion
  read
- [Phase 5] Caller is `panel_edp_probe()` for compatible `edp-panel`
  (lines 931, 1666)
- [Phase 5] `panel_edp_disable()` sleeps only if `delay.disable` is set
  (lines 406–407)
- [Phase 6] `git describe HEAD` = `v7.3.6`; Makefile 7.3.6; `v7.3` dated
  2026-10-18
- [Phase 6] `CONFIG_DRM_PANEL_EDP` exists
  (`drivers/gpu/drm/panel/Kconfig:1248`), depends on OF, backlight, PM
- [Phase 7] MAINTAINERS reviewer for this file is Douglas Anderson
- UNVERIFIED: Could not run `b4 dig -c` on `ae3592a2b58a` because that
  object is not in this checkout; the lore msgid thread was used instead

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 2b455369ed700..96783d5e27fc7 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2143,6 +2143,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x146e, &delay_80_500_e50_d50, "MNE007QB3-1"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x147c, &delay_200_500_e50_d100, "MNE007QB3-1"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1486, &delay_200_500_e50_d100, "MNE001BS6-2"),
+	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1487, &delay_200_500_e50, "MNE007QS3-F"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1519, &delay_200_500_e80_d50, "MNF601BS1-3"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x1529, &delay_200_500_e80_d50, "MNF307QS3-2"),
 	EDP_PANEL_ENTRY('C', 'S', 'W', 0x153f, &delay_200_500_e200_d50, "MNF601BS4-1"),
@@ -2203,6 +2204,7 @@ static const struct edp_panel_entry edp_panels[] = {
 
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x0811, &delay_200_500_e80_d50, "TM140VDXP01-04"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2094, &delay_200_500_e50_d100, "TL140VDMS03-01"),
+	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2137, &delay_200_500_e50, "TM140VDXP15"),
 	EDP_PANEL_ENTRY('T', 'M', 'A', 0x2139, &delay_200_500_e80_pu100, "TM156VDXP25"),
 
 	{ /* sentinal */ }
-- 
2.53.0

