Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874215;
	b=E7oHROjlBl+TCkoeDvLb/URh8as8ltHcTZzBIEKLWxmhOmZE2iZpe/oZ/ZaZdoIU4QUA
	 2RDsh0WC/u5bF70dlMsk3BTqmL3DejWM3EOykIxBe1cw2zE2wA7Y4/I2dl3HzIIVvcvWi
	 gBEabQElmyfKCbWGBIx8S413pYNmRHtQ23q6Ju41lrA9iG1GGBU0OZnfuH7p0AqB8qZGT
	 RJ3gna04zmEvUtPN+Q0O1B9PcVYJQviX70fiH/0JIYtDmi40/+6e3ubhmnYjXSYHAue+E
	 4Mqa95LuNRFkuTNSCYxx1XNPVWPYD0olNxBo1um53TeepbqgAuLGBOvGwrZY2LszVrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=NrLdXm6uleUUIiuTWjGCNu27bwp0xHYFREAvy8mGO1I=;
	b=MPptV30l0QF+RG3959a6aH5o0AkRGVe39f3x6sUMgG4m0NgMRVKu2DASOyXaLjugn/Ou
	 HVzAnsDsYzNuwoGlGj0WYHMAZtPKnqUvAhBG5Z4YAIXsY/smnopeJXcn9UAlhEJt/z/dq
	 Zyz6gYN0HtUyHGHcLC3ZLdJHs39ukdyiusLadHjxbG7ovFgnK5ecVlZ39fgGrqCGGB1Eh
	 MrMf9pZbbiwQQoDsDhZZ+sCSvy4QB8AWkyNIoQWMS/lmAgVzxu6o3cMg5HgrFFiKv1fI4
	 yF//ZRPpg5DwQe0GMerQ28XbJx9EwYsiSsPH+emK59hM9OYVEwLOKqeX4jVsOQ6xqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrYseDEJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9279B606CBB1;
	Mon, 21 Dec 2026 17:30:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FrYseDEJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B2C81F000D9;
	Mon, 21 Dec 2026 17:30:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874215;
	bh=NrLdXm6uleUUIiuTWjGCNu27bwp0xHYFREAvy8mGO1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FrYseDEJEjm8KNQO8TosTsBmfZSq8xS/Midyx2TLRbditMnfH9znTBNRrR+NCUaMO
	 +mxTs3gEyP+mK7VuI7iJHgXATDYSlH5Hx0oZ0232WxDPk/yeS4LuHuscvIKs+shBnj
	 z+lqLYb5//UNJ472Qy0nkq7ax8lY259urtF1Btxe2huqN6HOqJx9+kB4/XmrBuPad5
	 o/PL8T9RbrUqmwnl2R4Xed4zoOtsAJic2NrtJ5Fe8KLnd4WF8ILScbcgupmY0U3ria
	 FsjBoDcToY0XWq/WrFKRVz/RbXT0f/lP3mBPF9/BFom+ZTpr6ZarHIMNPFQFEbPqDC
	 Gu5MGUppNCA6g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Scardovi <scardracs@disroot.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: asus-armoury: add power limits quirk for FA608UP
Date: Mon, 21 Dec 2026 11:57:38 -0500
Message-ID: <20261221171316.1184659-543-sashal@kernel.org>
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

From: Marco Scardovi <scardracs@disroot.org>

[ Upstream commit 38146854b074a5f3f9b2bec6f6381f0c10b59840 ]

Add a power limits quirk entry for the ASUS FA608UP laptop. The limits
are extracted from the device's ThrottleGear XML configuration.

Signed-off-by: Marco Scardovi <scardracs@disroot.org>
Link: https://patch.msgid.link/20261021070948.19916-5-scardracs@disroot.org
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for 7.3.6: this is a data-only DMI quirk entry for
one laptop in a driver this tree already has, and it applies cleanly.

**Tree:** `git describe HEAD` gives v7.3.6. The asus-armoury driver
arrived in v6.19 with f99eb098090e4 and is present here. The upstream
commit is 38146854b074a.

## Phase 1: Commit message
- **1.1 Subject:** `platform/x86: asus-armoury:` with the verb "add". It
  adds a power-limits quirk for the ASUS FA608UP.
- **1.2 Tags:** author Marco Scardovi; Reviewed-by and Signed-off-by
  Ilpo Järvinen (pdx86 maintainer); Link to patch.msgid
  20261021070948.19916-5. There is no Fixes:, Reported-by:, Tested-by:
  or Cc: stable.
- **1.3 Body:** the limits come from the laptop's ASUS ThrottleGear XML.
  No crash or trace is described.
- **1.4 Hidden fix?** It is a hardware enablement quirk, not a disguised
  bug fix. Without the entry the power-limit controls on this laptop
  don't work (see 5.4).

## Phase 2: Diff
- **2.1 Scope:** `drivers/platform/x86/asus-armoury.h`, 33 lines added,
  nothing removed. It adds one `dmi_system_id` entry to
  `power_limits[]`.
- **2.2 Behaviour change:**
  - Before: on board "FA608UP" no entry matches.
  - After: the AC/DC min/max/default bounds are filled in for PPT
    PL1/PL2/PL3 and for NV dynamic boost, temp target and TGP.
- **2.3 Category:** (h), a hardware quirk / DMI table entry.
- **2.4 Quality:** pure data, using the same struct fields as the
  FA608UM entry beside it. `init_rog_tunables()` only stores the values
  in memory and never writes them to firmware. Firmware is only touched
  when a user writes a value, and the new bounds limit what they can
  write. Regression risk is close to zero.

## Phase 3: Git history
- **3.1 Blame:** the table and its consumers come from f99eb098090e4
  (v6.19). The neighbouring entries FA608UM and FA608WI are in this
  tree.
- **3.2 Fixes: target:** none, as expected for a quirk.
- **3.3 File history:** the file only receives similar table additions
  (FA608WV, FX517ZR, G635LX, and so on). This commit is patch 4/7 of a
  v4 series. The siblings (G713QR, FA608PM, FA608UH, GA402NV, G533QS,
  GU605CM) each add their own entry and none depends on another.
- **3.4 Author:** a regular contributor who adds models in batches, as
  requested in asusctl issue #124.
- **3.5 Dependencies:** none. Upstream the context line before the new
  entry is the FA608UH entry, which this tree lacks. `git apply --check`
  still succeeds (hunk at line 749, offset -138) and puts the entry
  between FA608UM and FA608WI, which is the correct alphabetical place.

## Phase 4: Mailing list
- **4.1 Revisions:** `b4 dig -a` lists v1 (2026-09-19, single patch), v3
  and v4 (2026-10-21). The applied version is v4.
  - v3 added nv_tgp min/max.
  - v4 fixed indentation and added GU605CM.
- **4.2 Review:** Ilpo applied the series with a b4-ty reply. Hans de
  Goede, Luke Jones, Denis Benato and platform-driver-x86 were on Cc.
  There were no objections or NAKs, and nobody discussed stable.
- **4.3 Bug report:** the cover letter points to asusctl GitHub issue
  #124, where users asked for these models. I did not open the issue.
- **4.4 Series:** each patch stands alone; only patch 4/7 is evaluated
  here.
- **4.5 Stable history:** the stable-queue `releases/` directory has
  only two asus-armoury patches, both functional fixes (mini-LED mode in
  7.0.11, dGPU disable in 7.3.6). No power-limit table entry has gone to
  stable before. The queues have nothing for this driver.

## Phase 5: Code analysis
- **5.1 Touched code:** only the data table `power_limits[]`.
- **5.2 Consumer:** `init_rog_tunables()` calls
  `dmi_first_match(power_limits)` once at module init.
- **5.3 What reads the data:** `has_valid_limit()` decides which sysfs
  groups to create. The `__ROG_TUNABLE_RW` / `__ROG_TUNABLE_SHOW` macros
  read min, max and default from it.
- **5.4 Without the entry:** init prints "No matching power limits
  found" and `rog_tunables` stays NULL. The ppt_* and nv_* attributes
  are still created when the WMI devstate exists, but every store and
  every min/max/default read returns -ENODEV. So the firmware-attributes
  power controls are unusable on this laptop. They are reachable from
  userspace tools such as asusctl through sysfs (root writes).
- **5.5 Similar entries:** dozens of identical per-model entries. No
  existing entry is a substring of "FA608UP", so the new one hides
  nothing and is not hidden by anything earlier in the table.

## Phase 6: This tree
- **6.1** The driver and table exist in v7.3.6, and the struct has every
  field the entry uses.
- **6.2** It applies cleanly with an offset.
- **6.3** No FA608UP entry exists here yet.

## Phase 7: Subsystem
- **7.1** platform/x86 vendor driver: peripheral, one laptop model.
- **7.2** Active development, mostly table growth.

## Phase 8: Impact and risk
- **8.1 Who is affected:** only ASUS FA608UP owners (DMI board-name
  match).
- **8.2 Trigger:** every boot on that hardware.
- **8.3 Severity:** missing functionality, not a crash; LOW-MEDIUM. The
  power-limit and GPU tuning knobs return -ENODEV.
- **8.4 Benefit vs risk:** a real gain for owners of this model, and
  near-zero risk because it is pure data scoped by DMI.

## Phase 9: Synthesis
- **For:** it is a hardware quirk / DMI table entry, the device-ID-style
  exception in the stable rules. It is data-only, reviewed by the
  maintainer, applies cleanly, and the driver is present here.
- **Against:** it fixes no crash, and stable has not taken this driver's
  power-limit entries before.
- **Unresolved:** I could not check the limit values against the vendor
  ThrottleGear XML. They do match the closely related FA608UM entry.

**Stable rules checklist:**
1. Obviously correct: PASS (data entry, maintainer-reviewed).
2. Real issue for users: PASS (controls return -ENODEV without it).
3. Important: borderline, but covered by the quirk exception.
4. Small: PASS (33 lines, data only).
5. No new feature or API: PASS (enables an existing interface on one
   more model).
6. Applies to this tree: PASS (`git apply --check` succeeds).

**Exception category:** hardware quirk / DMI match table entry for an
existing driver.

## Verification
- [Phase 1] `git show 38146854b074a`: tags as listed above; 33 lines
  added, 1 file.
- [Phase 3] `git log --diff-filter=A` on `asus-armoury.c` gives
  f99eb098090e4; `git describe --contains` gives platform-
  drivers-x86-v6.19-1~45.
- [Phase 3] `git log 38146854b074a~8..38146854b074a`: series siblings
  1d1efe6391263, 43e909d10d5d5, 8b2403c1a187f; none needed.
- [Phase 4] `b4 dig -c -a`: v1, v3, v4 found. `b4 dig -m`: the thread
  has Ilpo's applied reply and no objections or stable discussion.
- [Phase 4] stable-queue `releases/`: only two asus-armoury fixes; no
  power-limit entries.
- [Phase 5] Read `init_rog_tunables()`, `asus_fw_attr_add()`,
  `has_valid_limit()`, the `__ROG_TUNABLE_*` macros and
  `armoury_attr_uint_store()`: confirmed the -ENODEV behaviour without
  an entry and that init makes no firmware write.
- [Phase 6] `git describe HEAD` = v7.3.6. `grep` shows FA608UM and
  FA608WI present and no FA608UP. `git apply --check` and `patch --dry-
  run` both succeed at line 749.
- UNVERIFIED: whether the limit values match the vendor data (the
  asusctl issue #124 was not opened).

**YES**

 drivers/platform/x86/asus-armoury.h | 33 +++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asus-armoury.h
index c1e45adc718c8..8b4ff0a931386 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -749,6 +749,39 @@ static const struct dmi_system_id power_limits[] = {
 			},
 		},
 	},
+	{
+		.matches = {
+			DMI_MATCH(DMI_BOARD_NAME, "FA608UP"),
+		},
+		.driver_data = &(struct power_data) {
+			.ac_data = &(struct power_limits) {
+				.nv_dynamic_boost_max = 15,
+				.nv_dynamic_boost_min = 10,
+				.nv_temp_target_max = 87,
+				.nv_temp_target_min = 75,
+				.nv_tgp_max = 100,
+				.nv_tgp_min = 55,
+				.ppt_pl1_spl_max = 90,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_max = 90,
+				.ppt_pl2_sppt_min = 35,
+				.ppt_pl3_fppt_max = 90,
+				.ppt_pl3_fppt_min = 35,
+			},
+			.dc_data = &(struct power_limits) {
+				.nv_temp_target_max = 87,
+				.nv_temp_target_min = 75,
+				.ppt_pl1_spl_def = 45,
+				.ppt_pl1_spl_max = 65,
+				.ppt_pl1_spl_min = 15,
+				.ppt_pl2_sppt_def = 54,
+				.ppt_pl2_sppt_max = 65,
+				.ppt_pl2_sppt_min = 35,
+				.ppt_pl3_fppt_max = 65,
+				.ppt_pl3_fppt_min = 35,
+			},
+		},
+	},
 	{
 		.matches = {
 			DMI_MATCH(DMI_BOARD_NAME, "FA608WI"),
-- 
2.53.0

