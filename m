Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873989;
	b=BypB2zEY2DzWAPHSh5SBfPLfagDalLO/Fe+ffy/uT/8VDBFJ3GsR6ay5oNOIsvMC4I05
	 SIeWGSbOHkuiq6gX/goupz2ksILLBpMWGShirX9zDK9Wh+mj+axrT72JHb0Hv2rwn08bX
	 lviAPHzbxoE6Kn/EzEywBfFuG5UosqQnmljEU41r/pd0nNPF7rm9g3h375rTPcvhVbZ2K
	 mH/tXNL/Aky7Jpp0hz/E5Aa42waqEQRzk8rED/sjcb1WS3P3/0wcvJxN2XccJltEmiQ7W
	 RpvzJJBRPdA4qMxN2n/n0DRT9n0ZL2uoOb9mnv4+RVGivf+z3yWWJOyzAAkqi2ZoDaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873989;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=2iIe8qNMmEXW9FBCu+MXS4/NaolMkcvbWysuNSQ+0cM=;
	b=wpQOevJOwjDOFR/2e6P1BEQj865Mq4IqNwFrOJFAjwRaZ+DRzRuEHCWAhzbll3xRGgRJ
	 iqmfXL813l4v7rkiXZTD17zNZmAhAxisvNjeKe8OfhvaAX0ZtzgnJug5cozSzwTaYLjW7
	 Z0dVLY6f6Z5WLcwkkKTfYD7EsaqXipDXGwOL9DGkeGQhY/qbL9TGOPGy+k2P/Oq6VdIEY
	 A4aAvXh6CnWPq8Fj/OojUiCv7AyV5Adv+oofJmf5C2rxbJa4CSQ+fMAF3BTmbRPhP6Nti
	 0T/oEItRDLZEMSJt4hRlFPf4JftEmAQS6OWLD0g4CmmrtRCm4giQJUfLkqf6xW4d59w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4KmUAns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C8056074F8B;
	Mon, 21 Dec 2026 17:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a4KmUAns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9ED21F000D9;
	Mon, 21 Dec 2026 17:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873989;
	bh=2iIe8qNMmEXW9FBCu+MXS4/NaolMkcvbWysuNSQ+0cM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a4KmUAnsrwMeTQCUD8H4osG8NcYcbTAcDK53JsHARWwccdyCFiu6bPM70AOel2YDc
	 +vke6W5BdD4UEsyvBkMLvNOFcTMv8uRS7MY9K46IwNSKlY2oKPUAp6YLkjtX0MFV/+
	 yMTcTz6wXVmhUR0GuwusO13YS5gPm/TKkJkAXJCEV6wEFY5944Cv2h+pGp63M8I1s1
	 vT+l4LYAzVdpG46wfXcZsbPUYCQ7QJQXcVPF3/3QzNNJN3cesV0S7ANGauyJmVajr4
	 Y8hJFygpLVJ2etRRLyX2YHiWDq/GCEQi3+6vfCWov0XQG1ldhlsY8bynbAmaqCNKB6
	 i7ZM0KC9lHRuQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cymirk <Cymirk@icloud.com>,
	Denis Benato <denis.benato@linux.dev>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add support for GX651AR
Date: Mon, 21 Dec 2026 11:55:36 -0500
Message-ID: <20261221171316.1184659-421-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Cymirk <Cymirk@icloud.com>

[ Upstream commit c58bd28e12ee1398cd44134d8b24ddbd69fc66e3 ]

Add power limit data for the ASUS ROG Zephyrus Duo GX651AR.

The GX651AR uses the following limits:
- CPU PL1: 30-75 W
- CPU PL2: 38-80 W
- NVIDIA Dynamic Boost: 5-25 W
- NVIDIA TGP: 80-115 W
- NVIDIA temperature target: 75-87 C

The same CPU limits and temperature target are available on DC power.

Signed-off-by: Cymirk <Cymirk@icloud.com>
Signed-off-by: Denis Benato <denis.benato@linux.dev>
Link: https://patch.msgid.link/20260910205032.153165-1-denis.benato@linux.dev
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES.** The commit adds one DMI power-limit entry for the ASUS
ROG Zephyrus Duo GX651AR to `asus-armoury`, a driver that already exists
in this tree. It applies cleanly to v7.3.6, can only affect machines
whose board name is GX651AR, and makes that laptop's power-tuning
controls usable.

## Phase 1: Commit message

- **1.1** Subsystem is `platform/x86: asus-armoury`; verb "add support".
  It adds a per-model power-limit table entry. This is a hardware-data
  addition, not a refactor.
- **1.2** Tags:
  - Author: Cymirk.
  - Submitted by Denis Benato (asus-armoury contributor), with his SoB.
  - Reviewed-by and SoB from Ilpo Järvinen (pdx86 maintainer).
  - Link:
    patch.msgid.link/20260910205032.153165-1-denis.benato@linux.dev
  - No Fixes:, Reported-by: or Tested-by: tags. Missing Fixes:/Cc:
    stable is expected and not counted against it.
- **1.3** The body lists the vendor limits for this model:
  - CPU PL1 30-75 W and PL2 38-80 W.
  - NVIDIA Dynamic Boost 5-25 W and TGP 80-115 W.
  - NVIDIA temperature target 75-87 C.
  - The same CPU and temperature limits apply on DC power.

  No crash or symptom is described.
- **1.4** It is not a hidden fix in the code sense. The practical effect
  is in Phase 2.3.

## Phase 2: Diff analysis

- **2.1** One file, `drivers/platform/x86/asus-armoury.h`, +27/-0. It
  adds one entry to the `power_limits[]` DMI table, between GX650RX and
  GZ302EA. No functions change.
- **2.2** Before: on a GX651AR, `dmi_first_match(power_limits)` returns
  NULL. `init_rog_tunables()` logs "No matching power limits found for
  this system" and leaves `rog_tunables[]` NULL. After: the board
  matches and `ac_data`/`dc_data` get populated.
- **2.3** Category is hardware quirk/data (h). Without an entry,
  `asus_fw_attr_add()` still creates every tunable group the firmware
  reports (`should_create = true` when `ac_rog_tunables` is NULL). But
  every `current_value` store, `default_value` show and min/max show
  returns `-ENODEV`, because the macros check `!tunables ||
  !tunables->power_limits`. The PPT and NVIDIA knobs are visible but
  unusable on this laptop. With the entry they work within the vendor
  bounds. Groups with no limit (pl3_fppt, apu_sppt, platform_sppt) are
  hidden by `has_valid_limit()` instead of being exposed but broken.
- **2.4** The change is static initializer data using fields that all
  exist in this tree's `struct power_limits` (`nv_tgp_min`/`nv_tgp_max`
  at lines 334-335). `init_rog_tunables()` only fills in-memory defaults
  and makes no WMI writes at load, so nothing changes in hardware until
  a user writes a value. The new block has one extra level of
  indentation, which is cosmetic only.

## Phase 3: Git history

- **3.1** The table and driver are in v7.3 (merge 5b05bb3f6c571 and
  earlier). GX651AR is not in this tree's table.
- **3.2** There is no Fixes: tag to follow.
- **3.3** Upstream there are many sibling commits of the same kind, each
  standalone: G614FM, GU605CM, G533QS, GA402NV and others. The upstream
  commit is c58bd28e12ee1 (in v7.4-rc via `platform-
  drivers-x86-v7.4-1`). It does not depend on the v7.4 attribute-
  visibility refactor (adf0e74e7cf19, f8f31d20ab352), since it is pure
  data.
- **3.4** Denis Benato is a regular asus-wmi/asus-armoury contributor
  (72dd918bbe008, a0bb64f3170ad, 0b38a42bf59fc, 841ff62aa5f85 and
  others).
- **3.5** No prerequisites. `git apply --check` of the upstream patch on
  v7.3.6 succeeds.

## Phase 4: Mailing list

- **4.1** b4 dig finds a single v1, and the applied version is that v1.
  The only reply is Ilpo's b4-ty applying it to review-ilpo-next. No
  objections and no stable discussion.
- **4.2** Recipients: Hans de Goede, Ilpo Järvinen, Luke D. Jones,
  Mateusz Schyboll, platform-driver-x86, LKML. The right maintainers
  were on Cc.
- **4.3** There is no bug report. The submitter appears to own the
  hardware (author tag), but I did not verify that.
- **4.4** Standalone single patch, not part of a series.
- **4.5** The stable list has only two asus-armoury threads (the mini-
  LED MODE2 fix for 7.0 and the dGPU fix for 7.3). No earlier AUTOSEL
  picks or stable requests for armoury power-limit entries showed up on
  lore. That is neutral: there is no precedent either way.

## Phase 5: Semantic analysis

- **5.1** No functions modified. The data is read by
  `init_rog_tunables()`, `has_valid_limit()` / `asus_fw_attr_add()`, and
  the `__ROG_TUNABLE_*` macros.
- **5.2** The single call to `dmi_first_match()` runs at module init
  (`asus_fw_init`).
- **5.3** The tunables reach firmware through
  `armoury_attr_uint_store()`, which clamps writes to the table's
  min/max before the WMI set.
- **5.4** This is user-reachable: root writes to `/sys/class/firmware-
  attributes/asus-armoury/attributes/*/current_value`.
- **5.5** `DMI_MATCH` is a substring match. No existing board-name
  string is a substring of "GX651AR", so no other machine's match
  changes.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6. The driver, table and every field the
  entry uses are present; the GX651AR entry is absent.
- **6.2** The upstream patch applies cleanly (verified with `git apply
  --check`).
- **6.3** No related entry is already present. The only 7.3.y change to
  this driver is 100c0e14fdbb2, which is unrelated.

## Phase 7: Subsystem

- **7.1** `platform/x86` laptop driver: peripheral, limited to ASUS ROG
  laptops.
- **7.2** Actively developed, mostly through per-model table additions.

## Phase 8: Impact and risk

- **8.1** Affects only systems whose DMI board name contains "GX651AR".
- **8.2** Users on that laptop (via tools such as asusctl or a firmware-
  attributes UI) currently get `-ENODEV` from every power-limit knob.
  The entry makes them work.
- **8.3** Impact is functional only: no crash or corruption is involved.
  Severity is LOW-MEDIUM, a model-specific usability problem of the kind
  quirk entries address.
- **8.4** Benefit is moderate for owners of this model. Risk is near
  zero: static data behind an exact-model DMI match, no init-time
  hardware writes, and bounded user writes.

## Phase 9: Synthesis

**For:**
- It is a model-specific data/quirk entry for a driver already in this
  tree, the same category as device-ID and DMI-quirk additions that the
  stable rules allow.
- It fixes a real, user-visible failure on that hardware (tunables
  return `-ENODEV`).
- 27 lines of data, maintainer-reviewed, clean apply, no dependencies.
- No effect on any other system.

**Against:** it does not fix a crash or security issue, and no earlier
armoury power-limit entries have been taken into stable.

**Stable rules checklist:**
1. Obviously correct: PASS (static data; the fields exist).
2. Real bug: PASS (power controls are broken on this model without it).
3. Important: borderline, but PASS under the quirk/device-ID exception.
4. Small: PASS (+27 lines, one file).
5. No new API: PASS (the sysfs ABI already exists).
6. Applies: PASS (clean).

**Exception category:** hardware quirk / device-specific table entry for
an existing driver.

## Verification

- [Phase 1] Read the full upstream message of c58bd28e12ee1: tags as
  listed, no Fixes:/Reported-by:.
- [Phase 2] Checked the `struct power_limits` fields in this tree (lines
  310-336); all fields the entry uses exist.
- [Phase 2] Read `init_rog_tunables()`, `asus_fw_attr_add()`,
  `has_valid_limit()` and the `__ROG_TUNABLE_RW` /
  `__ROG_TUNABLE_SHOW_DEFAULT` macros. Without a match, tunables are
  created but return `-ENODEV`, and init makes no WMI writes.
- [Phase 3] `git describe HEAD` gives v7.3.6. GX651AR is absent from the
  table here. Upstream commit c58bd28e12ee1 is in v7.3..origin/master
  (v7.4-rc5).
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6: applies
  cleanly.
- [Phase 3] `git log v7.3..HEAD` on asus-armoury: only 100c0e14fdbb2
  (dGPU fix).
- [Phase 4] b4 dig: single v1 at
  20260910205032.153165-1-denis.benato@linux.dev. Saved the thread: two
  messages, the patch and Ilpo's apply notice. No stable discussion and
  no objections.
- [Phase 4] b4 dig -w: the pdx86 maintainers and Luke Jones were on Cc.
- [Phase 4] lei search of the stable list for "armoury": only the 7.0
  mini-LED fix and the 7.3 dGPU fix. The AUTOSEL+armoury search found
  nothing.
- [Phase 4] ~/stable-queue releases: only fix patches for asus-armoury,
  no power-limit table additions.
- [Phase 5] Checked the DMI board names in the table: none is a
  substring of "GX651AR".
- UNVERIFIED: I did not compile it locally. The fields exist and the
  patch applies cleanly, so a build failure is very unlikely.
- UNVERIFIED: I did not confirm the submitter owns the hardware or that
  these limits match ASUS's own values; that rests on the maintainer's
  review.

**YES**

 drivers/platform/x86/asus-armoury.h | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index 6dfe5ddfe4ac4..d605af2fdaa10 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -1895,6 +1895,33 @@ static const struct dmi_system_id power_limits[] = {
 			},
 		},
 	},
+		{
+			.matches = {
+				DMI_MATCH(DMI_BOARD_NAME, "GX651AR"),
+			},
+			.driver_data = &(struct power_data) {
+				.ac_data = &(struct power_limits) {
+					.ppt_pl1_spl_min = 30,
+					.ppt_pl1_spl_max = 75,
+					.ppt_pl2_sppt_min = 38,
+					.ppt_pl2_sppt_max = 80,
+					.nv_dynamic_boost_min = 5,
+					.nv_dynamic_boost_max = 25,
+					.nv_temp_target_min = 75,
+					.nv_temp_target_max = 87,
+					.nv_tgp_min = 80,
+					.nv_tgp_max = 115,
+				},
+				.dc_data = &(struct power_limits) {
+					.ppt_pl1_spl_min = 30,
+					.ppt_pl1_spl_max = 75,
+					.ppt_pl2_sppt_min = 38,
+					.ppt_pl2_sppt_max = 80,
+					.nv_temp_target_min = 75,
+					.nv_temp_target_max = 87,
+				},
+			},
+		},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "GZ302EA"),
-- 
2.53.0

