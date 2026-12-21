Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873231;
	b=O8QySSzFZFvbHJszUr7yRukshq0RYuP1nYVTji9P26by4a2I7WWDXxmO3bMXSTW2IDE8
	 l+4AGEFPdVWlVPc/EzPpwts/DeBsZrYUTfBV38dUCgdfLuy80x2WESM2wVON78m55S6Vr
	 +kD/nE3NtJzF5uYZzOTJvWxzPd9p4av5thk+bO1Go8x5lz79o7JaLMVsZQXWAkW8E043h
	 Ju8ukfsuONwW52dZwxdDc7YD471ZgtgXXHj2m0pPGPsQTqs5LVhHlIdFHFCNX+9KBoeFj
	 H/yNbftVx3N3m4oBRPKcWMjnmBisNz+Jx9dZZq8fNG5BCvX0cf1bG2jt6HPx/EELxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873231;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PVZIc3PsFBn300g9PpkNfSdmTarOeevp5xat3fcOkAU=;
	b=RcL9WOfhKyYUzYa5KI64WkEyD9qimDnVZSmOQqjE4W/cqj/jjNEFiPhCi3ff4+b/lF5E
	 CvKCznOcG65y5K1kDNXLZSRljSVUyn1qTzCniDx5XP4moUuSsgp0J5Swc+7SBzA2nCz22
	 jW0BypmSH1hx/ACUcQp+Pj1kYNioqtmmLG5OsL+jgNkUWoHj7jnYroUIIBVSyAU+4Dmge
	 thW+EH+7jpz78zLRbZfbBEDIrdUz5nwA2gfm3DXp+9V1jH7aqGhAodB/y3KAwwA/TuHS4
	 r86D/OwEosHQeae8+L8D0lh1HV/PfyP0a+ZDy6MD2lUi7vph+ymgZ+ZWsauZkQaLnnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSiMcqh6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11CBE606A33F;
	Mon, 21 Dec 2026 17:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SSiMcqh6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B464F1F00AE9;
	Mon, 21 Dec 2026 17:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873230;
	bh=PVZIc3PsFBn300g9PpkNfSdmTarOeevp5xat3fcOkAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SSiMcqh6cqwOTugk06804Ib2b2d7Pb1B/Bk/6k18pPJ/XQfCeX7K6x3QwlUdw5j5I
	 Mw+9HmS/F+D5q+FU8Cc5MQDGgqGv8wZHe2wfyauyIASjl6PDrKomrGzExpzEZLcMww
	 Y0F/Z0fSUiJO7UaZ5Iu47T23asd21FMTKBvezSqQHVEpj9gpeYCBi+PIUe7llk9dJD
	 urhHR78ImolsCzsKQWLPDTmWV36Zkv4nYY0rOAjLBLKJleIk0wEs3LVt8mDrY6ylrt
	 M2sk+ZOWS/00JXYv+7BbmrUUBSr9S3vDrVzVrVgjwp7BgQb4/DXI6q6xU2RJn3sY0g
	 Q6M31rKZ9aheg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jasper Korten <jja2000@gmail.com>,
	Luca Weiss <luca.weiss@fairphone.com>,
	Douglas Anderson <dianders@chromium.org>,
	Sasha Levin <sashal@kernel.org>,
	thierry.reding@gmail.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: Add AUO B140HAN04.0 panel entry
Date: Mon, 21 Dec 2026 11:48:54 -0500
Message-ID: <20261221171316.1184659-19-sashal@kernel.org>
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

From: Jasper Korten <jja2000@gmail.com>

[ Upstream commit 9125232bc2a5020710db1eadd21973757f740648 ]

Add an entry for the B140HAN04.0 eDP panel. It is found on the Samsung
Galaxy Book2 Go.

$ edid-decode /sys/class/drm/card0-eDP-1/edid

00 ff ff ff ff ff ff 00 06 af a9 65 00 00 00 00
28 20 01 04 a5 1f 11 78 02 9b 85 92 56 59 90 29
20 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 14 37 80 b8 70 38 24 40 10 10
3e 00 35 ae 10 00 00 18 00 00 00 0f 00 00 00 00
00 00 00 00 00 00 00 00 00 20 00 00 00 fe 00 41
55 4f 0a 20 20 20 20 20 20 20 20 20 00 00 00 fe
00 42 31 34 30 48 41 4e 30 34 2e 30 20 0a 00 ed

Signed-off-by: Jasper Korten <jja2000@gmail.com>
Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20261012-book2go-v1-1-7188e7ea7a15@fairphone.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It is a one-line panel ID
addition to an existing driver: no risk, and a real but small benefit.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `drm/panel-edp`; verb "Add". The commit
  adds a timing-table entry for the AUO B140HAN04.0 eDP panel.
- **1.2 Tags.** Signed-off-by Jasper Korten (author), Signed-off-by Luca
  Weiss (who submitted it), Reviewed-by and Signed-off-by Douglas
  Anderson, Link to the lore thread. There are no Reported-by, Fixes or
  Cc: stable tags.
- **1.3 Body.** The panel ships in the Samsung Galaxy Book2 Go. The EDID
  dump in the message gives manufacturer bytes `06 af` (AUO) and product
  bytes `a9 65`, which is 0x65a9 little-endian. That matches the new
  entry. The body describes no failure mode.
- **1.4 Hidden fix?** Not a disguised fix. It is a hardware-enablement
  table entry. Without it the driver still works, but it fires a
  `WARN_ON` and falls back to conservative timings (Phase 2).

## Phase 2: Diff analysis

- **2.1 Scope.** One line added in `drivers/gpu/drm/panel/panel-edp.c`,
  in the static `edp_panels[]` table: `EDP_PANEL_ENTRY('A','U','O',0x65a
  9,&delay_200_500_e50,"B140HAN04.0")`.
- **2.2 Behaviour change.**
  - Before: in `generic_edp_panel_probe()`, `find_edp_panel()` finds no
    match. The driver hits `WARN_ON(!panel->detected_panel)` (a
    backtrace), logs "Unknown panel AUO 0x65a9, using conservative
    timings", and sets unprepare to 2000 ms and enable to 200 ms.
  - After: the panel is recognised and uses the standard
    `delay_200_500_e50` timings.
- **2.3 Category.** Device ID / hardware table entry.
- **2.4 Quality.** Obviously correct. The only matching criterion is AUO
  product ID 0x65a9, and there is no existing 0x65a9 entry. Only this
  exact panel is affected. One caveat from review: the timings were
  copied from neighbouring AUO entries rather than taken from a
  datasheet. The reviewer accepted that.

## Phase 3: Git history

- **3.1 Blame.** The table and the generic `edp-panel` probe have been
  in place for years. The neighbouring AUO 0x403d "B140HAN04.0" line
  dates from 4d53cf8147950 (2023). There is no buggy commit as such.
- **3.2 Fixes tag.** None, as expected for a table entry.
- **3.3 File history.** Mainline v7.2..v7.3 took several similar entries
  for this file (BOE NE140QDM-NX2, CMN N116BCP-EA2, Sharp LQ120P1JX51).
  The commit itself is self-contained.
- **3.4 People.** Author Jasper Korten and submitter Luca Weiss work on
  postmarketOS / Qualcomm laptop support. Douglas Anderson, who reviewed
  and applied it, maintains panel-edp.
- **3.5 Dependencies.** None. It uses the existing macro and the
  existing `delay_200_500_e50`.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` found v1 [PATCH 1/3] of the series "Support
  for the Samsung Galaxy Book2 Go (SC7280)". The other two patches add
  the dt-binding and the DTS. There is only one revision.
  - Doug Anderson gave Reviewed-by and applied it to drm-misc-next.
  - He asked whether the timings came from a datasheet. Luca said they
    were copied from the surrounding entries.
  - No NAKs and no stable discussion.
- **4.2 Recipients.** The dri-devel and panel maintainers and the linux-
  arm-msm and devicetree lists were included.
- **4.3 Bug report.** None. It is a hardware-enablement submission.
- **4.4 Series.** Patches 2/3 and 3/3 (binding and DTS) are separate.
  The panel entry does not depend on them.
- **4.5 Stable discussion.** None found in the thread.

## Phase 5: Code semantics

- **5.1–5.3.** The entry is consumed by `find_edp_panel()`, called from
  `generic_edp_panel_probe()` during probe of `edp-panel`-compatible
  nodes on the DP AUX bus.
- **5.4 Reachability.** Boot-time probe on DT-based machines with this
  panel. It is not reachable from userspace.
- **5.5 Similar patterns.** This is the routine pattern for this file;
  many sibling entries have been added the same way.

## Phase 6: This tree (v7.3.6)

- **6.1 Code present?** Yes. The table, the `WARN_ON` fallback and
  `delay_200_500_e50` are all present, and 0x65a9 is absent. The
  upstream commit 9125232bc2a50 is not in HEAD (it went in through drm-
  next-2026-10-21).
- **6.2 Applies?** `git apply --check` and `patch --dry-run` both
  succeed cleanly.
- **6.3 Already fixed?** No. There have been no panel-edp changes in
  v7.3..v7.3.6.
- **Caveat:** the Galaxy Book2 Go DTS (`sc7280-samsung-galaxy-
  book2-go.dts`) is not in this tree, and was not in the linus-next ref
  I checked. In 7.3.y the entry only helps users with an out-of-tree DT
  for this laptop, or other machines using the same panel.

## Phase 7: Subsystem

- **7.1** DRM panel driver: peripheral, but widely used on
  ARM/Chromebook/WoA laptops.
- **7.2** Very active, with frequent table additions.

## Phase 8: Impact and risk

- **8.1 Who:** users with an AUO 0x65a9 panel on DT-based systems.
- **8.2 Trigger:** every boot on that hardware.
- **8.3 Severity:** LOW–MEDIUM.
  - A `WARN_ON` backtrace on every boot, which would panic a system
    running with `panic_on_warn`.
  - Slower panel power sequencing (2 s unprepare, 200 ms enable).
  - The display otherwise works.
- **8.4 Risk/benefit:** the risk is close to zero, since only one panel
  ID is affected and the change is a single data line. The benefit is
  small but real, so the trade-off is favourable.

## Phase 9: Synthesis

**For:**
- It falls in the device-ID / hardware-table exception.
- One line, data only.
- Reviewed and applied by the subsystem maintainer.
- Applies cleanly.
- Removes a boot-time `WARN_ON` splat and the conservative-timing
  fallback.

**Against:**
- No functional breakage without it.
- The timings are copied from neighbouring entries, not from a
  datasheet.
- The machine's DTS is not in 7.3.y.

**Stable rules:**
1. Obviously correct: PASS.
2. Real issue: PASS (`WARN_ON` and suboptimal timings on real hardware).
3. Importance: PASS through the device-ID exception, though it is not a
   crash fix.
4. Small: PASS (+1 line).
5. No new API: PASS.
6. Applies: PASS.

**Exception category:** device/panel ID addition to an existing driver.

## Verification
- [Phase 1] Decoded the EDID: bytes 8–11 are `06 af a9 65`, giving AUO
  and product 0x65a9, which matches the entry.
- [Phase 2] Read `generic_edp_panel_probe()`: an unknown panel triggers
  `WARN_ON`, `dev_warn` and `panel_edp_set_conservative_timings()`
  (unprepare 2000 ms, enable 200 ms).
- [Phase 2] `grep -c 0x65a9` returns 0, so there is no duplicate or
  conflicting ID.
- [Phase 3] `git show 9125232bc2a50`: one file, one line added. `git
  describe --contains` gives drm-next-2026-10-21. `merge-base --is-
  ancestor` shows it is not in HEAD.
- [Phase 3] `git log v7.2..v7.3.6` on the file shows the precedent of
  similar ID additions in mainline. There are none in v7.3..v7.3.6.
- [Phase 4] `b4 dig -a`: single v1, patch 1/3 of the Galaxy Book2 Go
  series. The saved mbox shows Doug Anderson's Reviewed-by and the
  "pushed to drm-misc-next" note, plus Luca confirming the timings were
  copied from nearby entries. No NAKs.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` and `patch
  --dry-run` succeed.
- [Phase 6] The Book2 Go DTS is absent from this tree and from the
  an/linus-next ref.
- UNVERIFIED: whether other shipping devices use AUO panel 0x65a9.
- UNVERIFIED: whether the copied 50 ms enable delay is within the
  panel's spec (no datasheet).

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index b9fe9a3c10fea..f83b93a1a414b 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -1987,6 +1987,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x635c, &delay_200_500_e50, "B116XAN06.3"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x639c, &delay_200_500_e50, "B140HAK02.7"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x643d, &delay_200_500_e50, "B140HAN06.4"),
+	EDP_PANEL_ENTRY('A', 'U', 'O', 0x65a9, &delay_200_500_e50, "B140HAN04.0"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x67a8, &delay_200_500_e200, "B140XTK02.4"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x723c, &delay_200_500_e50, "B140XTN07.2"),
 	EDP_PANEL_ENTRY('A', 'U', 'O', 0x73aa, &delay_200_500_e50, "B116XTN02.3"),
-- 
2.53.0

