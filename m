Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875086;
	b=BsA8l0muhxlh4zJMxfvQ84qN8GPJtNv3H154xmLDCRVSjdYAGsMFna1oGMmx1AMbS00v
	 Ibd4m4Xe7sK0M/Q47B30ZVcxJTqJ8yMkm80TVVWrC64HgwtVPaBJUkUWqQPqHvGIKdFGI
	 7xNyuH4IFUhHGi4afotrbCf51KO6VnVGVzIFzI30LitDz0b6oLgUByh+2f42WtZI0bLa3
	 PbOgm/qK3g0gf+ngeZRvID1BvRGSOGbPp0bIfDmG4cdSzur71cNbJhrXAjSKKJQGAiKVd
	 gcPGmeOxbHxQiPzXtJVd61k/Fu/Xu/nTSfZb8XsyJjLNgyLxaO/G4b5q+B+ido8GGSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875086;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GPcusFgcowe6HgDtE3flrjXP8epqUYbK+weFHCUL8JE=;
	b=A9berYTpsnKLTG8s5qIyYc9H9ylmAjrqwdSQihzz3cSiAuOzeq4k+pleo4yKnwAatQlN
	 yew6IKHs+FscVbIUQD9Z81RkAYyiFEwf9UV3n0UAMGnKBB7r7z2kMZlioJ5eawZhPeNC5
	 KXkRCoqPLyKkKm2zQrs2dDrPugVF/i1CWLL3S8cj/h44VBRrmSegIanGodJhX/apEdIYo
	 ppeAP1AqQo/u+YvPJLhldwaD+7t8SIOZs5FnxLHKCVe749FZ60R80NJFDC5XUgPSspugR
	 +bWqRSIoAtNqu6ZBeNb/IOUvaXW+gsAl838PolIBWbSNscYyjdZF/hUOyTBTwMX7z2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6Qxl1Cf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127076073D3E;
	Mon, 21 Dec 2026 17:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f6Qxl1Cf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDCBD1F000D9;
	Mon, 21 Dec 2026 17:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875085;
	bh=GPcusFgcowe6HgDtE3flrjXP8epqUYbK+weFHCUL8JE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f6Qxl1Cfojm4LOjJo2yYYGUa6KQjbZD5DmsL+wocLOBkzy3lmT44E3al3EfjFRnuT
	 ffVPQHci4tfJvMixxrZM/AewVVIWhp0O/ZW6SHmLY6OsY9QYpDc7LWGr7EtUA5L4lA
	 GonPQhzTS193xeQk+AfCNNEdGrJmV1F73yiXwHHhKaeU5hQVcGCne2lJ8sik6vtYsP
	 q2s+AnqkLOjBqbg7ksXyGf3/I0/RBnf+LHie1iDUs6y9KzwDW0pfqsL7u3VUkNMTfg
	 x/YXdiOvIAMjW/bQLkCYQHLyuLwPiUHPx9S2Pv32p7mOUiNMRJWxZC2j//HJd5/3LZ
	 KYEAhVo6rKPyg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Juerg Haefliger <juerg.haefliger@canonical.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: Add AUO 0x0db3 panel
Date: Mon, 21 Dec 2026 12:05:48 -0500
Message-ID: <20261221171316.1184659-1033-sashal@kernel.org>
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

From: Juerg Haefliger <juerg.haefliger@canonical.com>

[ Upstream commit 34081b8bbbbfb9adbe04f764f718de04df23a84a ]

Add an entry for the AUO 0x0db3 eDP panel used in the HP EliteBook 6 G1q.

The EDID does not contain a product name descriptor nor detailed timings,
so list as "Unknown" and use the standard AUO power sequence delay which
works fine.

FWIW, this is likely a panel from the B140UAN series.

Raw EDID:

00 ff ff ff ff ff ff 00 06 af b3 0d 01 01 00 00
1b 22 01 04 a5 1e 13 78 03 f4 75 91 56 58 93 2a
20 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 0e 3d 80 a4 70 b0 32 40 30 20
35 00 2d bc 10 00 00 18 b4 28 80 a4 70 b0 32 40
30 20 35 00 2d bc 10 00 00 18 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 02
00 10 3c ff 0f 3c 96 0d 0c 1e 96 00 00 20 01 e8

70 20 79 02 00 22 00 14 8b 62 02 85 7f 07 a3 00
2f 80 1f 00 af 04 31 00 02 00 04 00 25 01 09 8b
62 02 8b 62 02 28 3c 80 2b 00 0c 27 00 28 3b 00
00 27 00 28 3b 00 00 81 00 15 74 1a 00 00 03 01
28 3c 00 00 53 51 53 51 3c 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 8e 90

Signed-off-by: Juerg Haefliger <juerg.haefliger@canonical.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20261013-panel-edp-add-auo-v1-1-c04bfe6cd9ba@canonical.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The tree is v7.3.6 and the context lines match, so I'm writing up the
verdict now.

## Phase 1: Commit message forensics
- **1.1** Record: subsystem `drm/panel-edp`; verb "Add"; adds an EDID
  panel-ID table entry for the AUO 0x0db3 panel used in the HP EliteBook
  6 G1q.
- **1.2** Record: tags are the author's Signed-off-by (Juerg Haefliger,
  Canonical), Reviewed-by and Signed-off-by from Douglas Anderson
  (panel-edp maintainer who applied it), and Link:
  patch.msgid.link/20261013-panel-edp-add-auo-v1-1-…. There is no
  Reported-by, Fixes: or Cc: stable.
- **1.3** Record: the EDID has no product-name descriptor, so the entry
  is listed as "Unknown". It uses the standard AUO power sequence
  (`delay_200_500_e50`), which the author says "works fine" on the
  hardware. The raw EDID is included.
- **1.4** Record: this is a hardware-enablement / quirk-table entry,
  which works like a device-ID addition. It is not a hidden fix of a
  code bug.

## Phase 2: Diff analysis
- **2.1** Record: one line added to the `edp_panels[]` table in
  `drivers/gpu/drm/panel/panel-edp.c`. It is a single-file data-only
  change.
- **2.2** Record: before the change, `generic_edp_panel_probe()` finds
  no match for AUO 0x0db3. It then hits
  `WARN_ON(!panel->detected_panel)`, which prints a kernel WARN splat
  with a backtrace, logs "Unknown panel … using conservative timings",
  and falls back to `panel_edp_set_conservative_timings()` (unprepare
  2000 ms, enable 200 ms). After the change, the panel is matched and
  gets the AUO standard delays (hpd_absent 200, unprepare 500, enable
  50).
- **2.3** Record: category (h), a hardware ID/quirk table entry. It
  removes a boot-time WARN (which panics on `panic_on_warn` systems) and
  gives correct power-sequencing delays.
- **2.4** Record: the fix is obviously correct. The entry is sorted
  correctly between 0x0ba4 and 0x105c, and it reuses an existing delay
  struct that most AUO entries already use. It can only affect panels
  whose EDID ID is AUO 0x0db3, so regression risk is close to zero.

## Phase 3: Git history
- **3.1** Record: the neighbouring entry (0x0ba4, B140QAX01.H) came from
  bcd752c706c35 (2025-12-06). The table and the WARN-on-unknown fallback
  have been there for a long time.
- **3.2** Record: no Fixes: tag. Not applicable.
- **3.3** Record: recent history of the file in this tree includes
  several similar "Add <panel>" commits (354b9c43d36ce BOE NE140QDM-NX2,
  35b6cf07851a2 CMN N116BCP-EA2, 6ed8d820cea9c Sharp LQ120P1JX51).
  Adding panel entries is routine stable traffic for this file. This
  commit is standalone.
- **3.4** Record: the author is a Canonical engineer (Ubuntu hardware
  enablement) and has no other commits to drm/panel in this tree. The
  reviewer/committer is the panel-edp maintainer.
- **3.5** Record: no dependencies. `EDP_PANEL_ENTRY` and
  `delay_200_500_e50` both exist here (`delay_200_500_e50` is at line
  1787).

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -c <msgid>` failed with "Cannot find a commit
  matching…" because the upstream commit is not in the local object
  store. The thread was not fetched (UNVERIFIED). The msgid suffix
  "v1-1" points to a single-patch v1 that was applied as posted, with
  Doug Anderson's Reviewed-by.
- **4.2–4.5** Record: not investigated further. For a one-line ID entry
  with a maintainer review, the mailing-list history would not change
  the verdict.

## Phase 5: Semantic analysis
- **5.1–5.4** Record: the affected path is `generic_edp_panel_probe()` →
  `find_edp_panel()`, which runs at probe for every generic "edp-panel"
  DT node. The lookup is a table scan by panel ID, and only a matching
  EDID ID changes behaviour. It runs at every boot on affected hardware.
- **5.5** Record: many AUO "Unknown" entries already use the same
  pattern (0x125c, 0x1999, 0x435c).

## Phase 6: Local tree cross-reference
- **6.1** Record: `git describe` reports v7.3.6. The table, the macros
  and the delay struct are all present, and there is no AUO 0x0db3 entry
  yet (the only 0x0db3 match is BOE's, a different vendor).
- **6.2** Record: the context lines (AUO 0x0290 … 0x405c) are identical
  to the patch context, so it should apply cleanly.
- **6.3** Record: no existing entry for this panel.
- Note: this tree has no `hp-elitebook-6-g1q` DTS (only `x1e80100-hp-
  elitebook-ultra-g1q.dts`). Distribution DTBs (the author is from
  Canonical) or a later DT backport would use the generic edp-panel
  path. The table entry helps whatever DT is used.

## Phase 7: Subsystem
- **7.1** Record: DRM panel driver, PERIPHERAL/IMPORTANT. It is the
  generic eDP panel driver used by Arm laptops (Snapdragon X,
  Chromebooks).
- **7.2** Record: active development, with steady panel-ID additions.

## Phase 8: Impact and risk
- **8.1** Record: only users of laptops with this AUO panel are affected
  (HP EliteBook 6 G1q).
- **8.2** Record: triggers at every boot and every panel power cycle on
  that hardware.
- **8.3** Record: without the entry, every boot prints a WARN backtrace
  (fatal with `panic_on_warn`), and every panel power-off/on uses a 2000
  ms unprepare and a 200 ms enable instead of 500/50 ms. Severity is
  MEDIUM: a functional nuisance and slower display power cycling, not a
  crash.
- **8.4** Record: benefit is moderate for affected users. Risk is
  negligible: one data line, matched only by this exact panel ID.

## Phase 9: Synthesis
- **For backporting:** this falls in the device-ID/quirk exception
  class. It is one line and data-only, reviewed by the maintainer,
  removes a boot WARN and gives correct timings, applies cleanly, and
  similar entries routinely go to stable.
- **Against:** no crash fix. The board DTS for this laptop is not in
  this tree.
- **Unresolved:** the lore thread was not read (b4 dig failed).
- **Stable rules:**
  1. Correct: PASS
  2. Real issue: PASS (boot WARN plus conservative timings)
  3. Importance: PASS under the quirk/ID exception
  4. Small: PASS (1 line)
  5. No new API: PASS
  6. Applies: PASS (context verified)
- **Exception category:** device/panel ID addition to an existing
  driver.

## Verification
- [Phase 1] Parsed tags: Reviewed-by and Signed-off-by from Douglas
  Anderson (maintainer); no Reported-by or Fixes.
- [Phase 2] Read `generic_edp_panel_probe()` lines 820–836: an unknown
  panel triggers `WARN_ON` and conservative timings. Read
  `panel_edp_set_conservative_timings()` lines 755–772: unprepare 2000
  ms, enable 200 ms.
- [Phase 2] `delay_200_500_e50` exists at line 1787 (200/500/50).
- [Phase 3] `git log -8` on panel-edp.c shows several panel-ID additions
  in this tree. The neighbouring entry came from bcd752c706c35.
- [Phase 6] `git describe HEAD` = v7.3.6. Lines 1958–1985 match the
  patch context exactly. No AUO 0x0db3 entry exists.
- [Phase 6] DTS search: no EliteBook 6 G1q DTS in this tree; the
  EliteBook Ultra G1q DTS exists.
- [Phase 4] `b4 dig` failed (commit not in the local repo).
- UNVERIFIED: lore review discussion; whether the EliteBook 6 G1q DTS
  exists upstream.

This one-line panel-ID entry falls under the device-ID/quirk exception.
It removes a boot-time WARN and the overly conservative fallback timings
for real shipping hardware, with essentially zero regression risk, and
it applies cleanly to this tree.

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 3d002d75ad73f..e850fa0741470 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -1958,6 +1958,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x0290, &delay_200_500_e50, "B140XTN07.5"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x04a4, &delay_200_500_e50, "B122UAN01.0"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x0ba4, &delay_200_500_e50, "B140QAX01.H"),
+	EDP_PANEL_ENTRY('A', 'U', 'O', 0x0db3, &delay_200_500_e50, "Unknown"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x105c, &delay_200_500_e50, "B116XTN01.0"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x1062, &delay_200_500_e50, "B120XAN01.0"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x125c, &delay_200_500_e50, "Unknown"),
-- 
2.53.0

