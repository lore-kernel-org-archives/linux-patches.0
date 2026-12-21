Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873902;
	b=eTYeXQln13WMC7/84C6wXhjKlM9TS7hv6Fk26WIWPSmWIveTqIuk/n6oKP8FPA/dzS2z
	 i4Yhw9d+ufRyfoEiDg2HSD3TD+pUeV+QqBtnf4byh2B1OBH+Sxo74UBsgMREDF5NX1puE
	 WOLnTJhmbSZtlN/FMx0HLYaSz8OumfPAXaC9LV7PSHptspPSxBpupaPmcCyalP6lp6BD5
	 NKLIAxgac1Z3fB/DZwhe43OZgOV1AddWFzHDKSTEjjf7OJQJVv/Tl+Fk7vq94Lw2p0K2c
	 jqH4Ogcs06ai0fP7soOzh+Xiaq2iAipkYY8sbmNmOp28jCDq1BuEeK/+DEVSQSUPW/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eJiLy3epsCbsxcYiB1heUNlnZEtDEyqQKdy0TLPFDoo=;
	b=l34pNGnHC51tW4VhJSXj4b58b4vIq6pccyuAcojgARhE057OVCHQt9H7tuATTScJKwF/
	 vG1+BHyx/rFcb3i67Jv7RhiCsDHEIS7G0EJ4MBNxOKpFMWLQ28nuCsg90tm7Z/Rn/DLxC
	 fWf6YKXaUsPKeGI2F7dOC/rkTSvlVJom+LfCTQ860f64YljCxkmnHJoql0CIvPWatfpTA
	 MBc+M/nr+zxADHgI5xP+jufvJtVP5wER0NnprzintxDX/4JOvyt97EzdDKzrjWB7lTNz8
	 fAi5yuRiKDTAO36OeDsTXtgEcFIeBXs7erubjAxsHa2A+CX6VhoABPgoNyihbKRK26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DajSzKIe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 177816073D07;
	Mon, 21 Dec 2026 17:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DajSzKIe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 756341F008B5;
	Mon, 21 Dec 2026 17:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873901;
	bh=eJiLy3epsCbsxcYiB1heUNlnZEtDEyqQKdy0TLPFDoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DajSzKIeZrHzXD/x22FLs1t8UHGR9+5X0iPj+xbeEmYtj1YghYKLIV2co5ZlRFvnO
	 pEUUYSBF6lzezvHlovtpCLlJq7ip8hNzsuW+wQgrl+lzCEtiKq7vS8EHIbkN9lg2Ym
	 v0ErPb34/kPBwHpcWOJcR1Q9/rQSC5xuuUqzC94m4Iq7ZHkbnL+yvd039er2CIXnuz
	 MD/S8cUi7szmLdCN9xXMt7kwaV9RjpA9AOjgfk0ogAkEeBzBH3RJIKEut/ktcho/uq
	 CkvVVlodLZPFUPHtbyCKMMNr5PRgWKawucemOLt0fYCgsCHMQK4nFAnVYmgOhSum0b
	 ylO9OEjpxi6OQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shuming Fan <shumingf@realtek.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	oder_chiou@realtek.com,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: rt722: enable mono speaker on Dell SKU 0EBA
Date: Mon, 21 Dec 2026 11:54:56 -0500
Message-ID: <20261221171316.1184659-381-sashal@kernel.org>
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

From: Shuming Fan <shumingf@realtek.com>

[ Upstream commit ad45d5369c566d1ae332fb52e8d9ffabe85465fc ]

Dell SKU 0EBA uses only the left audio channel and a single speaker.
Add the corresponding settings to support this configuration.

Signed-off-by: Shuming Fan <shumingf@realtek.com>
Link: https://patch.msgid.link/20261021090929.2135891-1-shumingf@realtek.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ASoC: rt722: enable mono speaker on Dell SKU 0EBA" go to
7.3.6?

Yes. It is a board quirk matched on DMI (the firmware's machine-identity
table) for one shipping Dell machine. The driver it changes has been in
the tree since v6.5. It applies cleanly to this tree and cannot affect
any other system.

## Phase 1: Commit message

- **1.1 Subject.** `ASoC: rt722:`, verb "enable". It turns on the
  correct speaker configuration for one Dell SKU.
- **1.2 Tags.**
  - Author: Shuming Fan (Realtek, who maintains the rt7xx codec
    drivers).
  - Link: patch.msgid.link/20261021090929.2135891-1-shumingf@realtek.com
  - Applied by Mark Brown (ASoC maintainer).
  - There are no Reported-by, Tested-by, Reviewed-by, Fixes or Cc:
    stable tags.
- **1.3 Body.** Dell SKU 0EBA wires only the left channel to a single
  speaker, and the codec needs matching amp settings.
  - Without them the codec drives the class-D amp as a normal stereo
    pair while only the left output has a speaker.
  - The exact audible symptom (right-channel content lost, or wrong amp
    mode) is not stated.
- **1.4 Hidden fix?** This is a hardware workaround for one board's
  wiring, the same kind of change as HDA Realtek laptop speaker fixups.
  It is not a feature.

## Phase 2: The diff

- **2.1 Scope.** 20 lines added, none removed, in two files:
  - `rt722-sdca.c` (+18): a new `dmi_dell_mono_spk_quirk_table` and a
    conditional block in `rt722_sdca_amp_preset()`.
  - `rt722-sdca.h` (+2): register defines `RT722_MISC_CTRL2` (0x0d) and
    `RT722_CLSD_CTRL2` (0x38).
- **2.2 Behaviour change.** Before the patch, amp preset ran the same
  way on every machine. After it, on a machine matching `DMI_SYS_VENDOR
  "Dell Inc"` and an exact `DMI_PRODUCT_SKU "0EBA"`, the codec also
  writes CLSD_CTRL2=0x391a and sets bit 0x10 of MISC_CTRL2. This happens
  inside the existing `FUNCTION_NEEDS_INITIALIZATION || !first_hw_init`
  block.
- **2.3 Category.** (h) hardware workaround via a DMI quirk table.
- **2.4 Quality.** The change is minimal and uses existing helpers:
  - `rt722_sdca_index_write`
  - `rt722_sdca_index_update_bits` (rt722-sdca.c:66)
  - `<linux/dmi.h>`, already included (line 12)

  Any other machine sees one `dmi_check_system()` call that fails.
Regression risk is close to zero.

## Phase 3: Git history

- **3.1 Blame.** Most of `rt722_sdca_amp_preset()` comes from
  91f4ca732495e (v6.16 cycle). The driver itself is 7f5d6036ca005
  (v6.5-rc1). The `hw_vid == RT722_VB` context line comes from
  a27539810e1e6 (v6.18-rc1). All of these are in this tree.
- **3.2 Fixes: tag.** None, so not applicable.
- **3.3 Related commits.** On the upstream side, only 4dd10fbbeb9c3 (a
  treewide devm_kmalloc_obj conversion) has touched these files since.
  Nothing has reverted or fixed this commit. It is standalone, v1 only,
  with no series.
- **3.4 Author.** Shuming Fan wrote most of the rt722 tuning code in
  this file.
- **3.5 Dependencies.** None. All symbols it uses already exist in
  7.3.6.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found a single revision (v1, 2026-10-21). The only
  reply is Mark Brown's "Applied to … for-7.4" b4-ty. There was no
  review discussion, no objection and no stable nomination.
- **4.2** `b4 dig -w` lists the Realtek codec team, Mark Brown, Liam
  Girdwood, linux-sound, and two Dell engineers (Meenali.Gupta@dell.com,
  Deep.Harsora@Dell.com). That points to a Dell product-enablement
  request for a shipping machine.
- **4.3** There is no public bug report.
- **4.4** No series. Mainline has no other reference to `0EBA` under
  `sound/`, so no companion machine-driver change is needed.
- **4.5** Not checked against the stable list. It was applied to for-7.4
  (merge window, `v7.4-rc1~7^2^2~22`), not to the fixes branch.

## Phase 5: Code paths

- **5.1** Functions touched: `rt722_sdca_amp_preset()` plus the new
  static DMI table.
- **5.2 Callers.** `rt722_sdca_amp_preset()` is called from
  `rt722_sdca_io_init()` (rt722-sdca.c:1897). That is called from the
  SoundWire `update_status` path (rt722-sdca-sdw.c:278) on enumeration
  and re-attach.
- **5.3 Callees.** Codec vendor-register index writes over SoundWire
  regmap.
- **5.4 Reachability.** It runs at every codec init and resume re-init,
  but only matters on the quirked SKU.
- **5.5 Similar patterns.** This is the first DMI quirk in rt722. It
  matches the common ASoC/HDA pattern of laptop-specific quirks.

## Phase 6: This tree (7.3.6)

- **6.1** `git describe` gives v7.3.6. The rt722 driver and the exact
  `amp_preset` block exist here. The Intel ACPI match tables for MTL,
  LNL, ARL and PTL all carry rt722 entries, so recent Dell platforms
  with this codec probe on 7.3.
- **6.2** `git apply --check` of the upstream patch succeeds cleanly on
  HEAD.
- **6.3** No earlier or alternative fix for this SKU exists here (no
  `0EBA` anywhere in `sound/`).

## Phase 7: Subsystem

- **7.1** ASoC codec driver: peripheral, specific to SoundWire laptops
  and desktops with the rt722.
- **7.2** Actively maintained by Realtek, with steady tuning and fix
  commits.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Only owners of the Dell Pro 5 Micro P5M1270
  (SKU 0EBA).
- **8.2 Trigger.** Every boot and resume on that machine.
- **8.3 Severity.** Without the quirk the internal speaker runs in the
  wrong channel mode for its wiring. That is a functional audio problem
  on that machine: MEDIUM, not a crash or data issue. The exact symptom
  is unverified.
- **8.4 Balance.** The benefit is moderate for that machine's users. The
  risk is close to zero: an exact DMI match, 20 lines, no change for any
  other system.

## Phase 9: Decision

- **9.1 Evidence.**
  - For: a hardware-specific quirk with an exact DMI match; a tiny
    patch; written by the codec vendor at the OEM's request; a long-
    standing driver that is in this tree; applies cleanly.
  - Against: not marked as a fix; merged through the merge window;
    symptom not described in detail.
  - Unresolved: what the two register writes mean, the exact pre-patch
    symptom, and which CPU platform the machine uses.
- **9.2 Stable rules checklist.**
  1. Obviously correct and tested: PASS. Trivial, vendor-written, in
     mainline since v7.4-rc1 with no follow-up fixes.
  2. Fixes a real bug for users: PASS. Wrong speaker configuration on a
     shipping Dell SKU.
  3. Important issue: PASS under the quirk exception (hardware-
     enablement quirk).
  4. Small and contained: PASS (+20 lines, one driver).
  5. No new features or APIs: PASS. No user-visible API change.
  6. Applies to this tree: PASS (clean `git apply --check`).
- **9.3 Exception category.** Hardware quirk or workaround with a DMI
  match.

## Verification

- [Phase 1] Read the commit message and tags of ad45d5369c566 with `git
  show`; no Fixes, Reported-by or Cc: stable.
- [Phase 2] Diff: a DMI table plus a conditional block of two register
  writes, and two new defines that do not collide with any existing
  index define in `rt722-sdca.h`.
- [Phase 3] `git describe --contains`: driver 7f5d6036ca005 is v6.5-rc1,
  a27539810e1e6 is v6.18-rc1, and the patch itself is v7.4-rc1~7^2^2~22.
- [Phase 3] `git log ad45d5369c566..origin/master` on the files shows
  only the treewide devm conversion; no follow-up fix.
- [Phase 4] `b4 dig -a`: v1 only. `b4 dig -w`: the Dell engineers were
  Cc'd. The saved mbox has 2 messages, and the only reply is Mark
  Brown's applied-to-for-7.4 note.
- [Phase 5] Call path: `rt722_sdca_update_status` (rt722-sdca-sdw.c:278)
  → `rt722_sdca_io_init` (:1856) → `rt722_sdca_amp_preset` (:1897).
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` is
  clean. `git grep 0EBA` under `sound/` finds nothing locally, and only
  this commit in mainline.
- [Phase 6] rt722 is present in the arl, lnl, mtl and ptl match tables
  in 7.3.6.
- UNVERIFIED: the meaning of CLSD_CTRL2=0x391a and MISC_CTRL2 bit 4, the
  exact symptom without the quirk, and which Intel platform the P5M1270
  uses.
- NOT DONE: a compile test. All helpers and headers it uses are
  confirmed present, so a build risk is unlikely.

**YES**

 sound/soc/codecs/rt722-sdca.c | 18 ++++++++++++++++++
 sound/soc/codecs/rt722-sdca.h |  2 ++
 2 files changed, 20 insertions(+)

diff --git a/sound/soc/codecs/rt722-sdca.c b/sound/soc/codecs/rt722-sdca.c
index 149cb6617126f..1dad8012d904e 100644
--- a/sound/soc/codecs/rt722-sdca.c
+++ b/sound/soc/codecs/rt722-sdca.c
@@ -1652,6 +1652,17 @@ int rt722_sdca_init(struct device *dev, struct regmap *regmap, struct sdw_slave
 			&soc_sdca_dev_rt722, rt722_sdca_dai, ARRAY_SIZE(rt722_sdca_dai));
 }
 
+static const struct dmi_system_id dmi_dell_mono_spk_quirk_table[] = {
+	{
+		.ident = "Dell Pro 5 Micro P5M1270",
+		.matches = {
+			DMI_MATCH(DMI_SYS_VENDOR, "Dell Inc"),
+			DMI_EXACT_MATCH(DMI_PRODUCT_SKU, "0EBA"),
+		}
+	},
+	{}
+};
+
 static void rt722_sdca_dmic_preset(struct rt722_sdca_priv *rt722)
 {
 	unsigned int mic_func_status;
@@ -1741,6 +1752,13 @@ static void rt722_sdca_amp_preset(struct rt722_sdca_priv *rt722)
 		if (rt722->hw_vid == RT722_VB)
 			regmap_write(rt722->regmap, 0x2f54, 0x00);
 
+		/* This Dell machine only uses the mono speaker */
+		if (dmi_check_system(dmi_dell_mono_spk_quirk_table)) {
+			rt722_sdca_index_write(rt722, RT722_VENDOR_REG, RT722_CLSD_CTRL2, 0x391a);
+			rt722_sdca_index_update_bits(rt722, RT722_VENDOR_REG,
+				RT722_MISC_CTRL2, 0x0010, 0x0010);
+		}
+
 		/* clear flag */
 		regmap_write(rt722->regmap,
 			SDW_SDCA_CTL(FUNC_NUM_AMP, RT722_SDCA_ENT0, RT722_SDCA_CTL_FUNC_STATUS, 0),
diff --git a/sound/soc/codecs/rt722-sdca.h b/sound/soc/codecs/rt722-sdca.h
index b654b14334d43..dd245ae9bd445 100644
--- a/sound/soc/codecs/rt722-sdca.h
+++ b/sound/soc/codecs/rt722-sdca.h
@@ -68,9 +68,11 @@ struct rt722_sdca_dmic_kctrl_priv {
 #define RT722_ANALOG_BIAS_CTL3			0x04
 #define RT722_MISC_CTRL1			0x07
 #define RT722_JD_CTRL1				0x09
+#define RT722_MISC_CTRL2			0x0d
 #define RT722_LDO2_3_CTL1			0x0e
 #define RT722_LDO1_CTL				0x1a
 #define RT722_HP_JD_CTRL			0x24
+#define RT722_CLSD_CTRL2			0x38
 #define RT722_CLSD_CTRL6			0x3c
 #define RT722_COMBO_JACK_AUTO_CTL1		0x45
 #define RT722_COMBO_JACK_AUTO_CTL2		0x46
-- 
2.53.0

