Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874853;
	b=bb4BkPNxYf4ktZaRTfnFxvetynSIlOxDqhs4K0LipRoe95QfpmtiutoS+o3y5uiFDGK4
	 jx0+EBiUhi4/wDLUaiaDr0KA0ix/vq6CFaHbF9uprIBhm+gCGEDj/jKsb4YE9Ev4lcxVR
	 JgOjiesu2qn0A7fBqxIidP7vyciiaCADJouu5C7umo1e4mpsXny0M7O000iRI29BUegbv
	 iDuTdnVUlqUAND4GqmWNP8TEUbeMbdoL0ib3iGKtviSAH2wdjgnCkVzo4QGsjPTU+Qv7T
	 U7HPVQEhlcvoagaoTFKWcslCZIHa2tgZUncAMjHoG6iNTAEWPiG0OIi1VqyQ+RYgxHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mW9D6v7TiEsTEP0/e0/dAZn6PqRSPBNGqu5VksAWnpE=;
	b=KhDiV1Rqrq+lrXudsBFXLjA+KXgWi6BRyxdhvy3O05xRoXfeQ/WtuHFKuKSNmQ3wSPvE
	 4imqAJVVcc0zez45t8v68wniczgE7m0rJKlMRGqKvFneT4ysJYokmOPB/xJc+91ecNwhD
	 DKNLXk2nB0566cRRRMgMEtEAVASgARbUpjp/yIQq+s/qyR/HbZ9rMbnffCWgPX8jKN8co
	 pD5W8mMszb2G7SPkHSt+LTdOlZ/On9Vc5Bj86qLNSwhR9LwHtPXL32rcG5VwRHr9aHe2W
	 2Qlb9NJJy5NQSS4sC+WEFY+gLxHR15GaTXvFguKW9GLGf8W3rKSuzHJ0NWStSxBAEQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9oQZhic;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5718A60BE4D1;
	Mon, 21 Dec 2026 17:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B9oQZhic
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 291281F008B4;
	Mon, 21 Dec 2026 17:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874853;
	bh=mW9D6v7TiEsTEP0/e0/dAZn6PqRSPBNGqu5VksAWnpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B9oQZhicKbN4C3BkgkSTPw2N6ZGOYSOT73EsXmeEPaGjNsLwp3aTtZVjlPYvmFA/m
	 jq01Ov3vn/8SvIo2WscQoSm6PA6+9gHtaviEWgP+qMZjBLDTLsdWMM36Hq52pr8wso
	 /DewRzSuCvTh2aT+VHvdVWNAO3NjZNckEisfxn+2r765lmA0qJ5GWkYc0jGus0pFBq
	 Bnc0kogYCqdN6KcJ3WuCgaIkzXhbCvUmHtCFpxBFIf20ZRb96yvlzP+fCtOTI/HHmo
	 hL3nWff+UQvoooAdbF8lv5A9tALLhR8l+Mmy9fko15FaTTU9aYKWLTk0TznymZcgpA
	 uKu3D201dfwKg==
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
Subject: [PATCH AUTOSEL 7.3-6.18] drm/panel-edp: Support NV140WU2-M70 edp panel
Date: Mon, 21 Dec 2026 12:03:34 -0500
Message-ID: <20261221171316.1184659-899-sashal@kernel.org>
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

[ Upstream commit 37b346eab23aead52d17a8fa687056bfc651a416 ]

NV140WU2-M70 raw edid:
00 ff ff ff ff ff ff 00 09 e5 ae 38 00 00 00 00
14 24 01 04 a5 1e 13 78 07 7a 95 97 5d 59 95 29
20 50 54 00 00 00 01 01 01 01 01 01 01 01 01 01
01 01 01 01 01 01 24 31 80 a0 70 b0 3c 40 30 20
36 00 2d bc 10 00 00 1a 00 00 00 fd 00 28 3c 4c
4c 10 01 0a 20 20 20 20 20 20 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 fc
00 4e 56 31 34 30 57 55 32 2d 4d 37 30 0a 01 35

70 20 79 02 00 20 00 0c 9a 0e 00 ae 38 00 00 00
00 14 1a 00 21 01 1d c8 0b 5d 07 80 07 b0 04 88
74 b9 5d 99 85 95 97 42 20 02 35 54 b0 5c b0 5c
66 32 12 78 22 00 14 3f 66 02 85 7f 07 9f 00 2f
00 1f 00 af 04 3b 00 02 00 05 00 81 00 15 74 1a
00 00 03 01 28 3c 00 00 53 42 53 42 3c 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
00 00 00 00 00 00 00 00 00 00 00 00 00 00 8d 90

Signed-off-by: Haikun Zhou <zhouhaikun5@huaqin.corp-partner.google.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Douglas Anderson <dianders@chromium.org>
Link: https://patch.msgid.link/20260930063856.183763-1-zhouhaikun5@huaqin.corp-partner.google.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line panel ID addition. It should go into this tree
(v7.3.6), but it needs `45c7da8b15f67` ("drm/panel-edp: Add BOE
NV140FHM-T0A") applied first. Without that commit the patch does not
apply. With it, both apply at fuzz 0.

## Phase 1: Commit message

- **1.1 Subject:** Record: [drm/panel-edp] [Support] adds a table entry
  so the BOE NV140WU2-M70 eDP panel is recognised.
- **1.2 Tags:** Record:
  - Signed-off-by Haikun Zhou (Huaqin, a Google corp-partner ODM, so
    most likely a Chromebook).
  - Reviewed-by and Signed-off-by Douglas Anderson (panel-edp
    maintainer, who applied it to drm-misc-next).
  - Link to the patch.msgid.link thread.
  - No Fixes:, Reported-by, Tested-by or Cc: stable.
- **1.3 Body:** Record: only the panel's raw EDID. Vendor bytes `09 e5`
  decode to "BOE", product `ae 38` is 0x38ae, and the name descriptor
  reads "NV140WU2-M70". No symptom is described.
- **1.4 Hidden fix:** Record: this is a hardware-enablement table entry,
  the panel-edp equivalent of a device ID. What happens without it is
  covered in Phase 2.

## Phase 2: Diff

- **2.1 Inventory:** Record: `drivers/gpu/drm/panel/panel-edp.c`, +1/-0,
  one entry in the `edp_panels[]` table. Single-line, surgical.
- **2.2 Before/after:** Record:
  - **Before:** `generic_edp_panel_probe()` finds no table match for
    this panel. It fires `WARN_ON(!panel->detected_panel)` and prints
    "Unknown panel BOE 0x38ae, using conservative timings".
    `panel_edp_set_conservative_timings()` then sets unprepare to 2000
    ms and enable to 200 ms.
  - **After:** the panel is detected and uses `delay_200_500_e50`
    (hpd_absent 200, unprepare 500, enable 50).
- **2.3 Category:** Record: hardware ID / quirk table entry. Without it,
  every boot on this panel produces a WARN splat (which also becomes a
  panic if `panic_on_warn` is set). Panel power sequencing also runs
  with the unoptimised conservative delays.
- **2.4 Quality:** Record: obviously correct. It is a static table entry
  keyed on a unique panel ID, it reuses an existing delay struct, and it
  cannot affect any other panel. Regression risk is close to zero.

## Phase 3: Git history

- **3.1 Blame:** Record: the WARN_ON fallback comes from
  `6ed19359d6bd62` (Douglas Anderson, 2022). The table and the generic
  probe have been in the tree since about v5.18.
- **3.2 Fixes: tag:** Record: none; not applicable to a table entry.
- **3.3 File history:** Record: upstream (origin/master), the previous
  panel-edp commit before this one is `8a43738e56d9e`, and before that
  `45c7da8b15f67`, which adds the BOE 0x38ea entry right after the line
  this patch's hunk inserts at. `45c7da8b15f67` (next-20260911) is not
  in this tree, so the patch's context does not match here.
- **3.4 Author:** Record: an ODM contributor; the committer is the
  subsystem maintainer.
- **3.5 Dependencies:** Record: there is no functional dependency.
  `EDP_PANEL_ENTRY` and `delay_200_500_e50` both exist in v7.3.6. The
  only dependency is on context: `45c7da8b15f67`, which is itself a one-
  line panel ID addition.

## Phase 4: Mailing list

- **4.1 Thread:** Record: `b4 dig` found a single v1 at https://patch.ms
  gid.link/20260930063856.183763-1-zhouhaikun5@huaqin.corp-
  partner.google.com. Doug Anderson replied "Pushed to drm-misc-next"
  with this commit. There were no objections and no NAKs.
- **4.2 Reviewers:** Record: dri-devel, Neil Armstrong, Sam Ravnborg,
  Daniel Vetter and Dave Airlie were on Cc. The maintainer reviewed it.
- **4.3 Bug report:** Record: none; this is a new-hardware enablement
  entry.
- **4.4 Series:** Record: standalone single patch.
- **4.5 Stable discussion:** Record: none found. Neither this commit nor
  `45c7da8b15f67` is in `~/stable-queue/queue-7.3` or the 7.3.*
  releases.

## Phase 5: Code semantics

- **5.1 Functions:** Record: none modified; only the `edp_panels[]` data
  table changes.
- **5.2–5.4 Callers and reachability:** Record: `find_edp_panel()` is
  called from `generic_edp_panel_probe()`, which runs at probe for every
  `edp-panel` compatible device. The path runs on every boot of any
  machine that has this panel.
- **5.5 Similar patterns:** Record: there are dozens of identical
  entries. Panel-edp ID additions are routinely taken into stable.

## Phase 6: This tree (v7.3.6)

- **6.1 Code present:** Record: the table, `delay_200_500_e50` (line
  1787) and the BOE section (ending at 0x388c, line 2085) all exist.
  0x38ae is absent.
- **6.2 Apply:** Record:
  - `git apply --check` fails on its own, and so does `patch` at the
    default fuzz, because the 0x38ea line is missing.
  - Applying `45c7da8b15f67` and then this commit to a copy of the file
    both succeed at `--fuzz=0`, with entries in the correct sorted
    order.
  - Without the prerequisite, a trivial context adjustment would also
    work.
- **6.3 Related fixes:** Record: none; v7.3..HEAD has no panel-edp
  commits.

## Phase 7: Subsystem

- **7.1 Subsystem:** Record: DRM panel driver, PERIPHERAL, affecting
  machines with this specific panel (likely Chromebooks).
- **7.2 Activity:** Record: very active, with frequent ID additions
  upstream.

## Phase 8: Impact and risk

- **8.1 Who is affected:** Record: driver- and hardware-specific; only
  systems with the BOE NV140WU2-M70.
- **8.2 Trigger:** Record: every boot on that hardware. No user action
  is needed.
- **8.3 Severity:** Record: MEDIUM. There is a WARN backtrace on every
  boot (a crash with `panic_on_warn`) and the panel runs with non-
  optimal power-sequencing delays.
- **8.4 Risk vs benefit:** Record: benefit is moderate for owners of the
  hardware. Risk is essentially zero, since a unique ID key cannot match
  any other panel. The ratio is clearly favourable.

## Phase 9: Synthesis

- **9.1 Evidence:**
  - **For:** this is the device-ID/quirk exception category, a one-line
    table entry, maintainer-reviewed. It removes a boot-time WARN and
    the conservative timings.
  - **Against:** it needs the one-line context prerequisite
    `45c7da8b15f67`. The benefit is limited to one panel model.
  - **Unresolved:** which shipping devices use this panel.
- **9.2 Stable rules:**
  1. Obviously correct and tested: PASS (maintainer-reviewed, trivial
     data).
  2. Fixes a real issue: PASS (WARN on every boot and unoptimised
     timings on real hardware).
  3. Important: PASS under the device-ID exception.
  4. Small and contained: PASS (+1 line).
  5. No new features or APIs: PASS (an ID entry for an existing driver).
  6. Applies to this tree: PASS, with `45c7da8b15f67` first (verified at
     fuzz 0).
- **9.3 Exception category:** Record: yes, a hardware ID / quirk table
  addition to an existing driver.
- **9.4 Decision:** backport, together with `45c7da8b15f67`.

## Verification
- [Phase 1] Decoded the EDID header: vendor BOE, product 0x38ae, name
  descriptor "NV140WU2-M70".
- [Phase 2] Read `generic_edp_panel_probe()` (lines 818–840): an unknown
  panel triggers `WARN_ON` plus `panel_edp_set_conservative_timings()`
  (unprepare 2000 ms, enable 200 ms).
- [Phase 3] `git blame`: the WARN_ON path comes from `6ed19359d6bd62`
  (2022).
- [Phase 3] `git show 45c7da8b15f67`: BOE 0x38ea entry from
  next-20260911; `git merge-base --is-ancestor` says it is not in this
  tree.
- [Phase 3] Upstream commit is `37b346eab23ae`, in next-20261001.
- [Phase 4] `b4 dig -a`: only v1 exists. Saved the thread: maintainer
  said "Pushed to drm-misc-next", no objections.
- [Phase 6] `git describe HEAD`: v7.3.6.
- [Phase 6] `git apply --check` and `patch --dry-run` fail standalone;
  applying `45c7da8b15f67` then `37b346eab23ae` at `--fuzz=0` to a copy
  of the file succeeds.
- [Phase 6] `grep` of `~/stable-queue` (queue-7.3 and the 7.3.*
  releases): neither commit is queued or released.
- UNVERIFIED: which specific shipping products use this panel, and
  whether any user has reported the WARN.

**YES**

 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 29f250e6e64dc..5d7d696b7725b 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2084,6 +2084,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3879, &delay_200_500_e80, "NT116WHM-N21"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388b, &delay_200_500_e80, "NV116FH1-M31"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x388c, &delay_200_500_e80, "NV116FH1-M30"),
+	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ae, &delay_200_500_e50, "NV140WU2-M70"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
 
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
-- 
2.53.0

