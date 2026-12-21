Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874474;
	b=yaDQQTURXy9WsImuuUdGAyLRHSUd1OgtYms09ZudptcGKV6sS6TU4kjezzlLB3Yfq9LW
	 9sWmDfbgCuWBFEGvlLIR3LJHCQmrDeJGCKDuJu7d/3+X38O6NShH6Mq3saiNFD8FKHdCx
	 NFatS4AIng33iqxF6UBiGrM1D2MZKkAb6zZ2i++jHQkWLsMx2UEEQRmx34D99dNbmLj1q
	 IlX+xHzQiTzV1zbfBSsnIFyqk+y59N+vQMM6hsiS3Tch5Wn7vOjkwm2Sucue4CG3y7h1n
	 sAeZ7WGym5xmaxJtRFfnMULaaE6+nwivnQ9YFkUFXPpet0DkqiR0FH3c8qnS2XGA2jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874474;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=PwvhpjjtqdYHd8Vc9Z3szWuoXCiRoqUBzzYn45j+7r0=;
	b=yU8FAhTLktXTXJsQxaxXAKFaSo5HBzwlpLZnBSom+zf2s88L2AQ2Kpge9a1CmvorHHcg
	 o9zxN4sTxZVb+W40v99w+B4A8jLSSM4cOV4ukJ3m8SUhxKDhDzCeROT1S+F1kTnsMg1ir
	 4bgnLYwAKuLZxVvHC+rN6KvTq/jIB60f+TfJJzoeOtilnEcESeR1j3fp/8t34MJ9ixZGT
	 hPLsEICAdGyOGtM7tU/WE5mM4AU8Dz5jhUVfp94ndxBeOkbRQUSCaukOPty39gd2As/yf
	 R2wkHMX1YnqTaH8YHyiNLc0I0saDCgNASprkAplu/zh4PtB0jxcOxd4NjwdC9JAKwmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZWG5s1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F1360A8D35;
	Mon, 21 Dec 2026 17:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZWG5s1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365CD1F000D9;
	Mon, 21 Dec 2026 17:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874474;
	bh=PwvhpjjtqdYHd8Vc9Z3szWuoXCiRoqUBzzYn45j+7r0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lZWG5s1WNt8fF/Alnyi8cQ24X54SNxc69S2vOqT3vFjkAlyIhGCfSO2Hk3rdZAGme
	 xDs5Y4+ev5fD15WSfHSB9WdNMaqWnPCurj+Vz8h/RFcQ/GQqUd4g+SVtajH+I8sP8A
	 IyWjenlMGDAafnz9pb1k2RNYkVOiMu1bTMqHgmZYRRDkuwYcmphTJHYuu9q+5E4iqO
	 /xzP7kIDM4ox8Pdl3gsXQdidmZ0pEyg5+iNnnpBua+52Tyi0t9MZmDVtGOF7oAw5UZ
	 3A5TFDCTBaFmn0pPvNPxdk9ZmhBXxUxrvTpNpTNnVGAQAHiVP6nM46IZJ7nJofFS8w
	 G4ujjJkeVmt9w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aayush Kumar <aayushkmx@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Fix speaker and mic mute LEDs on IdeaPad Pro 5 14IAH10
Date: Mon, 21 Dec 2026 12:00:01 -0500
Message-ID: <20261221171316.1184659-686-sashal@kernel.org>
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

From: Aayush Kumar <aayushkmx@gmail.com>

[ Upstream commit 9e4b51e048d2c402ae8954080bc45576d23a20dd ]

The speaker and microphone mute LEDs on the IdeaPad Pro 5 14IAH10
do not follow the ALSA mute state. This machine has an ALC287 codec
with SSID 17aa:3914, but shares PCI SSID 17aa:3843 with the Yoga
Book 9i and currently gets its fixup.

Add a codec SSID quirk that runs the IdeaPad ACPI LED fixup. Chain
the existing bass speaker amp fixup so the audio setup is retained.

Tested on the IdeaPad Pro 5 14IAH10: muting and unmuting the
headphone sink toggled the physical speaker mute LED. Muting both
microphone controls changed the ALSA mic LED state from 0 to 1.

Signed-off-by: Aayush Kumar <aayushkmx@gmail.com>
Link: https://patch.msgid.link/20261014072505.60358-1-aayushkmx@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this commit (upstream 9e4b51e048d2c) to v7.3.6.
It is a small hardware quirk for one Lenovo laptop, it applies cleanly,
and it cannot change behaviour on any other machine.

**Tree:** `git describe HEAD` gives v7.3.6 (Makefile 7.3.6). The
upstream commit first appears in next-20261015.

---

## Phase 1: Commit message

- **1.1 Subject:** `ALSA: hda/realtek:` with the verb "Fix". It fixes
  the speaker and mic mute LEDs on the IdeaPad Pro 5 14IAH10.
- **1.2 Tags:**
  - Signed-off-by: Aayush Kumar (author).
  - Signed-off-by: Takashi Iwai (the HDA maintainer, who applied it).
  - Link: patch.msgid.link/20261014072505.60358-1-aayushkmx@gmail.com.
  - There are no Reported-by, Fixes or Cc: stable tags, which is
    expected for this review.
- **1.3 Body:**
  - The machine has an ALC287 codec with codec SSID 17aa:3914. It shares
    PCI SSID 17aa:3843 with the Yoga 9i / Yoga Book 9i, so it currently
    gets their fixup, and that fixup does not wire up the IdeaPad ACPI
    LEDs.
  - Symptom: the physical mute and mic-mute LEDs don't follow the ALSA
    state.
  - The author tested it on the real hardware.
- **1.4 Hidden fix?** No. It is an explicit hardware quirk fix for a
  mis-matched machine.

## Phase 2: Diff

- **2.1** One file, +12 lines:
  - one new enum value;
  - one new `hda_fixup` entry (`alc_fixup_ideapad_acpi`, chained to the
    existing `ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP`);
  - one `HDA_CODEC_QUIRK(0x17aa, 0x3914, ...)` table entry.
- **2.2 Before:** the PCI SSID match on 0x3843 gives
  `ALC287_FIXUP_LENOVO_YOGA_BOOK_9I`. Its function,
  `alc287_fixup_lenovo_yoga_book_9i()`, picks
  `ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP` for any codec SSID other than
  0x17aa3881. That chain is s740 coef → THINKPAD_HEADSET_JACK → X1_GEN7
  → THINKPAD_ACPI. It has no ideapad LED hookup, and thinkpad_acpi
  doesn't exist on an IdeaPad.
- **2.2 After:** the codec SSID 0x17aa3914 matches first. It runs
  `hda_fixup_ideapad_acpi`, which registers the mute and micmute LED
  cdevs, then continues into exactly the same chain the machine ran
  before. Audio setup is unchanged.
- **2.3 Category:** hardware quirk / SSID-collision disambiguation
  (category h).
- **2.4 Quality and risk:**
  - The fix is obviously correct.
  - `hda_fixup_ideapad_acpi` is a no-op without `CONFIG_IDEAPAD_LAPTOP`,
    or when `is_ideapad()` fails (it requires vendor 0x17aa plus an
    LHK2019 or VPC2004 ACPI device).
  - Chaining ideapad_acpi in front of a thinkpad_acpi chain already
    exists in this tree: `ALC269_FIXUP_LENOVO_XPAD_ACPI`
    (alc269.c:5117).
  - Regression risk is limited to codec SSID 17aa:3914.

## Phase 3: Git history

- **3.1** The 0x3843 Yoga Book 9i quirk and the ideapad LED helper are
  both present in this tree. The helper has been unchanged since the
  codecs were moved into `sound/hda/codecs` (6014e9021b28e).
- **3.2** No Fixes: tag. The mis-match has existed for as long as the
  0x3843 PCI quirk has, and that quirk is in this tree.
- **3.3** The commit is standalone, not part of a series. Codec-SSID
  quirks added around the same time are already in v7.3.y:
  - 04bdd085d674f ThinkBook X G2 IAH
  - 4d7046b68b9cb Acer AL16-31P
  - a7f0b47d4e5d9 Minisforum V3
- **3.4** This is the author's only sound/ commit. The patch went
  through the subsystem maintainer.
- **3.5** No dependencies. `alc_fixup_ideapad_acpi`,
  `ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP` and the `HDA_CODEC_QUIRK` /
  `match_codec_ssid` support all exist in this tree.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found two versions:
  - v1: 20261013183742.56071-1-aayushkmx@gmail.com. Takashi replied, and
    v2 was then posted.
  - v2: changelog "Add a comment about the conflicting PCI SSID; rebase
    onto sound.git for-next". Takashi replied "Applied to for-next
    branch now. Thanks."
  - The applied version is v2, the latest.
- **4.2** Reviewed and applied by Takashi Iwai, the HDA maintainer.
- **4.3** There is no separate bug report; the author owns the affected
  hardware.
- **4.4** Single patch, no series.
- **4.5** No stable-specific discussion found, and no objections in
  either thread.

## Phase 5: Code semantics

- **5.1** No functions change. Only a fixup table entry and a quirk
  table entry are added.
- **5.2 / 5.4 Matching:** `snd_hda_pick_fixup()` (auto_parser.c:1023)
  walks the quirk table in order. Entries flagged `match_codec_ssid` are
  compared against the codec SSID; the rest are compared against the PCI
  SSID. The first match wins, and the new entry sits before the 0x3843
  PCI entry. This only runs at codec probe.
- **5.3** `snd_hda_gen_add_mute_led_cdev` /
  `snd_hda_gen_add_micmute_led_cdev` bind the ALSA controls to the
  audio-mute / audio-micmute LED triggers. In this tree the LED
  classdevs come from `drivers/platform/x86/lenovo/wmi-hotkey-
  utilities.c`; its only difference from mainline is a 1-line change.
- **5.5** The same disambiguation pattern is already used in the table:
  0x38cf vs 0x3847, 0x38b1 vs 0x3852, and 0x38d5/0x3855 vs 0x3811.

## Phase 6: Local tree

- **6.1** The bug exists here. The 0x3843 PCI quirk is at alc269.c:8356,
  and the Yoga Book 9i dispatch is at lines 4473-4484.
- **6.2** `git apply --check` succeeds: all three hunks apply, with line
  offsets of -49, -59 and -74 and no fuzz.
- **6.3** This tree has no other fix for 17aa:3914.

## Phase 7: Subsystem

HDA Realtek codec driver. It matters to many laptop users, the quirk
tables change all the time, and quirk additions routinely go to stable.

## Phase 8: Impact and risk

- **8.1 Who is affected:** IdeaPad Pro 5 14IAH10 owners only.
- **8.2 Trigger:** every boot on that machine.
- **8.3 Severity:** low to medium. A hardware feature (the mute and mic-
  mute LEDs) doesn't work. Nothing crashes.
- **8.4 Benefit vs risk:** the benefit is moderate for that hardware,
  and the risk is near zero (12 lines, gated by codec SSID, the existing
  audio chain kept).

## Phase 9: Decision

- **For:** a hardware quirk for an existing driver, tested on the real
  machine, applied by the maintainer, applies cleanly, follows an
  established pattern, and comparable quirks are already in 7.3.y.
- **Against:** the bug is cosmetic and functional (LEDs) rather than a
  crash.
- **Stable rules:**

| Rule | Result |
|---|---|
| Correct and tested | PASS |
| Real bug | PASS |
| Important issue | PASS, under the quirk exception (severity itself is
low) |
| Small | PASS (+12 lines) |
| No new feature or API | PASS |
| Applies to this tree | PASS |

- **Exception category:** hardware quirk / codec SSID quirk entry.

## Verification

- [Phase 1] `git show 9e4b51e048d2c`: tags are the author SoB, the
  Takashi Iwai SoB and the Link: only.
- [Phase 2] Read `alc287_fixup_lenovo_yoga_book_9i()`: any codec SSID
  other than 0x17aa3881 gets `ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP`.
- [Phase 2] Read the chain: THINKPAD_HEADSET_JACK → X1_GEN7 →
  THINKPAD_ACPI. It contains no ideapad LED setup.
- [Phase 2] Read `ideapad_hotkey_led.c`: it is a no-op unless
  `CONFIG_IDEAPAD_LAPTOP` is set and LHK2019 or VPC2004 is present.
- [Phase 2] Confirmed the `ALC269_FIXUP_LENOVO_XPAD_ACPI` precedent
  (ideapad_acpi chained into thinkpad_acpi).
- [Phase 3] `git log` on the helper: only the directory move
  (6014e9021b28e).
- [Phase 3] Similar codec-SSID quirks are already in v7.3..v7.3.6:
  04bdd085d674f, 4d7046b68b9cb, a7f0b47d4e5d9.
- [Phase 4] `b4 dig -a`: v1 and v2 found, v2 applied. v2 changelog:
  comment added and rebased. Takashi replied "Applied to for-next".
- [Phase 5] Read the `snd_hda_pick_fixup` matching loop: table order,
  first match wins, codec SSID checked for `match_codec_ssid` entries.
- [Phase 5] `git grep`: LED cdevs are provided by `lenovo/wmi-hotkey-
  utilities.c`; its difference from mainline is a 1-line change.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` is clean
  (offsets only).
- [Phase 6] `git describe --contains` = next-20261015.
- UNVERIFIED: the LED behaviour on v7.3.6 specifically was not tested on
  hardware. The LED provider and HDA helpers here are essentially the
  same as mainline (differences of 1 line or none).

**YES**

 sound/hda/codecs/realtek/alc269.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 99d7c514281cc..6497bcefa6506 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4410,6 +4410,7 @@ enum {
 	ALC295_FIXUP_HP_OMEN,
 	ALC285_FIXUP_HP_SPECTRE_X360,
 	ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP,
+	ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP_LED,
 	ALC623_FIXUP_LENOVO_THINKSTATION_P340,
 	ALC255_FIXUP_ACER_HEADPHONE_AND_MIC,
 	ALC236_FIXUP_HP_LIMIT_INT_MIC_BOOST,
@@ -6635,6 +6636,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC285_FIXUP_THINKPAD_HEADSET_JACK,
 	},
+	[ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP_LED] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc_fixup_ideapad_acpi,
+		.chained = true,
+		.chain_id = ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP,
+	},
 	[ALC287_FIXUP_LENOVO_YOGA_PRO7] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc_fixup_yoga_pro7_audio,
@@ -8453,6 +8460,11 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	HDA_CODEC_QUIRK(0x17aa, 0x38cb, "Lenovo Legion 16IRX9H", ALC287_FIXUP_TAS2781_I2C),
 	HDA_CODEC_QUIRK(0x17aa, 0x38cd, "Lenovo Legion 16IRX9H", ALC287_FIXUP_TAS2781_I2C),
 	SND_PCI_QUIRK(0x17aa, 0x3842, "ThinkBook X G2 IAH", ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_4_THINKPAD),
+	/* IdeaPad Pro 5 14IAH10 shares PCI SSID 17aa:3843 with Yoga Book 9i;
+	 * use codec SSID to distinguish them
+	 */
+	HDA_CODEC_QUIRK(0x17aa, 0x3914, "Lenovo IdeaPad Pro 5 14IAH10",
+			ALC287_FIXUP_IDEAPAD_BASS_SPK_AMP_LED),
 	SND_PCI_QUIRK(0x17aa, 0x3843, "Lenovo Yoga 9i / Yoga Book 9i", ALC287_FIXUP_LENOVO_YOGA_BOOK_9I),
 	/* Yoga Pro 7 14IMH9 shares PCI SSID 17aa:3847 with Legion 7 16ACHG6;
 	 * use codec SSID to distinguish them
-- 
2.53.0

