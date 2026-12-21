Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874105;
	b=KTMbQuQsUFJUhkdGPI+3gATnFqnLj3tvrlJ4YnIxI6zN7zPoUxwVIqLhtFBsIa6HRSs2
	 zD0MCbcTsZH0cGWpVBSJg9RXNCqINWsc4hEWtKulfCvzcknUvWotvIV1gc0+PWANd+pil
	 0qkwxeedZiJSO7TiER/g1nQY99EGJD1m5JW7jvepLBE+WG4aYNPYy8rXM47aFcCYNcT2K
	 5fe7VYaDI27YFNu/U1+QWMT+6F0NCpVh4lWZyiPehWp8ZJ3SSFDoYPjWb8AJVfT2kfn2Q
	 grQbUGCaHnL8ZEJvp9MmJt28tdQjqpKvKI2zoD8M8TbguaH+gKcuNH7OEzvo7qh5onw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UzmMm/UZ4RkJPOm4AoxZanzxPHuAGUaq8ZCgfPss4cA=;
	b=lk5QhXgj/ryMO020iBPIWNJX3q+wuH7dxqhfoupbCi6SF2JNfps3Z3qLsWG3yMTaQhBc
	 Y/AVvnkjt8yCvlSqKv+mILWLlGrH3ciHamQ8PK4MNxdNy2lyGUhrVGPgNUwe9lmT5/Vcp
	 BZ2rt6IDxz2sPC5cw710a+pLZjcp6LQiCY+r3a30qxCDtlCzSBs7dWGzKri9eHqcEDmIJ
	 LsyBRau4UR4qIOzIP0HP208Cwo9e/EfPqSLc7+ezdnzBgQOwas50P+dmSTysl4yBD3HyH
	 Yc90hYCHghTQ4CPAF//4u/JHkmxEadHKhWuoIktH1hpWfQDI4NS01VgvoDpLw5PFcFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCBfE9+z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C563960A2633;
	Mon, 21 Dec 2026 17:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fCBfE9+z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC2CE1F000DA;
	Mon, 21 Dec 2026 17:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874105;
	bh=UzmMm/UZ4RkJPOm4AoxZanzxPHuAGUaq8ZCgfPss4cA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fCBfE9+zNTAnlJaEcPXYGiDnOp+xxNYYpz+kTD1ihufCvsDCEQq8QWLvbkdtR8Xf2
	 0gVuX4LEBgg4ETov9/VPNhCIw4o9WfnAcRcTwAXEAb4MMHtTK6Irx8dTCqSjrCu9/Z
	 Ov4B09/yfPiW6w1oijS6lmrU8z3z0FHRXi6gm7MN4cRCJTn4GWhxqudpL/FoDWWR/D
	 6dXQKWq8omVyK830/TL6hLpgmjrPlxeC4ofKqkvUfmT1+nKECCZihnqpxzky6vv4J8
	 mtiALACZbjegUJz9ltgL+WEzrW0+ZEX7AVi3Mk/cnbtkuY9QhiFVRsI+Zd0+NOCgJh
	 o/W/txyO+4dMw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Volodymyr Lurin <volodymyr.iurin@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda/realtek: Add mute LEDs quirk for HP Pavilion Plus 14-EW1XXX.
Date: Mon, 21 Dec 2026 11:56:38 -0500
Message-ID: <20261221171316.1184659-483-sashal@kernel.org>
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

From: Volodymyr Lurin <volodymyr.iurin@gmail.com>

[ Upstream commit 75bed736620f70f7a719da5637191f9d7b745b99 ]

The HP Pavilion Plus 14-ew1xxx with subsystem ID 103c:0x8c31 needs the
ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT bit LED quirk to control speaker
mute LED and ALC245_FIXUP_HP_GPIO_LED quirk to control mic mute LED.

Define new ALC245_FIXUP_HP_PAVILION_14_EW1XXX_LEDS fixup that combine
existing COEF(ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT) and
GPIO (ALC245_FIXUP_HP_GPIO_LED) fixups. Add the missing quirk entry.

Tested on the affected hardware: both the mute and mic-mute key
LEDs respond correctly to the keyboard hotkeys after this change.

Based on tests, to control mute LED, it is sufficient to
flip coef bit #3. While ALC245_FIXUP_HP_X360_MUTE_LEDS works too
(combines ALC245_FIXUP_HP_MUTE_LED_COEFBIT and ALC245_FIXUP_HP_GPIO_LED),
it also flip coef bit #2, and side effect of this "flip" is not clear.
So separate chained quirk introduced to be of safe side.

Signed-off-by: Volodymyr Lurin <volodymyr.iurin@gmail.com>
Link: https://patch.msgid.link/20261022023839.504841-1-volodymyr.iurin@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Upstream commit 75bed736620f7 (in v7.4-rc5) should go into this 7.3.6
tree: it is a quirk-table entry for one HP laptop, it adds 8 lines, and
it applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem "ALSA: hda/realtek", verb "Add", a mute-LED
  quirk for the HP Pavilion Plus 14-ew1xxx (SSID 103c:8c31).
  Record: [ALSA hda/realtek] [Add] [make the mute and mic-mute LEDs work
  on 103c:8c31]
- **1.2 Tags.** Signed-off-by Volodymyr Lurin (author) and Takashi Iwai
  (ALSA maintainer). Link:
  patch.msgid.link/20261022023839.504841-1-volodymyr.iurin@gmail.com.
  Record: no Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc:
  stable tags, which is expected for this kind of quirk.
- **1.3 Body.** On this laptop the mute LED and the mic-mute LED do not
  respond to their hotkeys. The fix combines the existing COEF V2 fixup
  (speaker mute LED, coef 0x0b bit 3) with the existing GPIO fixup (mic-
  mute LED). The author tested it on the real hardware.
  The author deliberately did not reuse ALC245_FIXUP_HP_X360_MUTE_LEDS.
  That fixup also flips coef bit 2, and its side effect on this machine
  is unknown, so they took the narrower option.
  Record: [Broken LED hotkeys on one HP model] [Symptom: LEDs never
  light] [Tested on the device]
- **1.4 Hidden bug fix?** Not hidden. This is plainly a hardware quirk.
  Record: hardware enablement quirk, an exception category.

## Phase 2: Diff analysis

- **2.1 Inventory.** One file, `sound/hda/codecs/realtek/alc269.c`,
  +8/-0. It adds one enum value, one entry in the `alc269_fixups[]`
  table and one SND_PCI_QUIRK line.
  Record: single-file, surgical change.
- **2.2 Before and after.** Before, 103c:8c31 matched no SSID quirk, so
  no LED classdev was registered. After, it gets
  `alc245_fixup_hp_mute_led_v2_coefbit` (PRE_PROBE: idx 0x0b, mask and
  on value both 1<<3), chained to ALC245_FIXUP_HP_GPIO_LED.
  Record: only machines with SSID 103c:8c31 are affected.
- **2.3 Mechanism.** Category (h), a hardware workaround / quirk table
  entry.
  Record: [Quirk] [New combination of two existing fixups]
- **2.4 Quality.** The fix is obviously correct. Both building blocks
  already exist and are already used together the same way:
  ALC245_FIXUP_HP_X360_MUTE_LEDS chains its COEF fixup to the same GPIO
  fixup.
  Record: regression risk is essentially zero outside this one SSID.

## Phase 3: Git history

- **3.1 Blame.** The prerequisites are all in this tree:
  - `alc245_fixup_hp_mute_led_v2_coefbit` at alc269.c:1669
  - `ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT` at alc269.c:4391
  - `[ALC245_FIXUP_HP_GPIO_LED]` at alc269.c:6695
  - 0x8c31 has no existing entry.

  Record: everything the patch builds on is present.
- **3.2 Fixes: tag.** None, so there is nothing to follow.
- **3.3 File history.** The recent 7.3.y history of this file is a run
  of LED and quirk backports of the same kind, for example 40ce3ee67f232
  (HP ENVY 16 8be5, upstream ed7995e4ec37) and 8eb707581c179 (HP ENVY
  17-cr1xxx, upstream dd83323e4d5e).
  Record: the patch stands alone and is not part of a series.
- **3.4 Author.** This is the author's only commit under `sound/` in
  mainline. Takashi Iwai, the subsystem maintainer, applied it.
- **3.5 Dependencies.** None.
  Record: the patch applies standalone.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds a single v1, "[PATCH 1/1]", dated
  2026-10-21. The thread also contains a reply from Takashi Iwai
  (87o6cka6f6.wl-tiwai@suse.de), presumably the "applied" note. I did
  not read its text.
- **4.2** `b4 dig -w` shows the patch went to Jaroslav Kysela, Takashi
  Iwai and linux-sound@vger.kernel.org, which are the right people and
  list.
- **4.3** There is no separate bug report. The author is the affected
  user.
- **4.4** No related series.
- **4.5** I did not search the stable list. For a single-ID quirk it is
  not needed.

## Phase 5: Code semantics

- **5.1–5.3** The fixup function runs at PRE_PROBE from the realtek
  codec probe, through `snd_hda_pick_fixup` and `snd_hda_apply_fixup`.
  It sets coef LED parameters and registers an LED classdev via
  `snd_hda_gen_add_mute_led_cdev`.
- **5.4** It is reached only when the codec's PCI SSID equals 103c:8c31.
- **5.5** The same COEF-plus-GPIO pattern is already used by
  ALC245_FIXUP_HP_X360_MUTE_LEDS, and the V2 COEF fixup is already used
  by 88eb, 8a3d and others.

## Phase 6: Local tree

- **6.1** `git describe` gives v7.3.6. The file and every referenced
  symbol exist here.
- **6.2** `git apply --check` succeeds, with all three hunks applying at
  offsets of -102, -144 and -162 lines.
  Record: clean apply.
- **6.3** No entry for 8c31 exists in this tree.

## Phase 7: Subsystem

- **7.1** HDA Realtek codec driver. This is PERIPHERAL code in general,
  but it runs on very many laptops.
- **7.2** The file is very active, with 34 upstream commits to it
  between v7.3 and this one, most of them quirks.

## Phase 8: Impact and risk

- **8.1** Only owners of the HP Pavilion Plus 14-ew1xxx are affected.
- **8.2** Users see the problem every time they press the mute or mic-
  mute hotkey.
- **8.3** The failure is LOW to MEDIUM severity: the LEDs give no
  indication of mute state. It is a real hardware-usability bug.
- **8.4** The benefit is real for those users. The risk is close to nil
  because the change only matters on one SSID.

## Phase 9: Synthesis

- **For:**
  - It is a classic quirk addition that only reuses existing fixups.
  - It was tested on the hardware and applied by the maintainer.
  - It is 8 lines and applies cleanly.
  - Same-pattern LED quirks are routinely taken into 7.3.y.
- **Against:** it is not a crash or security fix, but quirks are an
  explicit exception.
- **Unresolved:** I did not read the text of Takashi Iwai's reply.

Stable rules checklist:
1. Correct and tested: PASS (the author tested it on the affected
   hardware).
2. Real bug: PASS (the LEDs do not work).
3. Important: PASS under the hardware-quirk exception.
4. Small: PASS (+8 lines).
5. No new features: PASS (it adds a quirk table entry, not an API).
6. Applies to this tree: PASS (checked with `git apply --check`).

Exception category: hardware quirk (audio codec SSID quirk).

## Verification
- [Phase 1] Read the commit message. Tags are author SoB, Iwai SoB and
  Link:; the body states it was tested on the hardware.
- [Phase 2] `git show --stat 75bed736620f7`: 1 file, 8 insertions.
- [Phase 3] grep of alc269.c: `alc245_fixup_hp_mute_led_v2_coefbit`
  (1669), the V2 enum (4391), the `[ALC245_FIXUP_HP_GPIO_LED]` entry
  (6695) and the X360 COEF+GPIO chain (6966) are all present; no 0x8c31
  entry.
- [Phase 3] `git log -- alc269.c`: 40ce3ee67f232 and 8eb707581c179 are
  LED-quirk backports already in 7.3.y.
- [Phase 3] `git log --author=Lurin origin/master -- sound/`: only this
  commit.
- [Phase 4] `b4 dig -a`: single v1 [PATCH 1/1], plus one reply from
  Iwai.
- [Phase 4] `b4 dig -w`: Kysela, Iwai and linux-sound were on the
  original recipients.
- [Phase 6] `git describe HEAD` = v7.3.6; `git apply --check`: all 3
  hunks apply.
- [Phase 6] `git describe --contains` = next-20261026; the commit is in
  origin/master (v7.4-rc5).
- UNVERIFIED: the exact wording of Takashi Iwai's reply in the thread.

**YES**

 sound/hda/codecs/realtek/alc269.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 91b7071006d2a..03f4f0fbe54b9 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4485,6 +4485,7 @@ enum {
 	ALC245_FIXUP_HP_MUTE_LED_V1_COEFBIT,
 	ALC245_FIXUP_HP_MUTE_LED_V2_COEFBIT,
 	ALC245_FIXUP_HP_X360_MUTE_LEDS,
+	ALC245_FIXUP_HP_PAVILION_14_EW1XXX_LEDS,
 	ALC287_FIXUP_THINKPAD_I2S_SPK,
 	ALC287_FIXUP_MG_RTKC_CSAMP_CS35L41_I2C_THINKPAD,
 	ALC287_FIXUP_CS35L41_I2C_4_THINKPAD_ACPI,
@@ -7102,6 +7103,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC245_FIXUP_HP_GPIO_LED
 	},
+	[ALC245_FIXUP_HP_PAVILION_14_EW1XXX_LEDS] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc245_fixup_hp_mute_led_v2_coefbit,
+		.chained = true,
+		.chain_id = ALC245_FIXUP_HP_GPIO_LED
+	},
 	[ALC287_FIXUP_THINKPAD_I2S_SPK] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc287_fixup_bind_dacs,
@@ -7939,6 +7946,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8c2d, "HP Victus 15-fa1xxx (MB 8C2D)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8c2f, "HP Victus 15-fb2xxx", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8c30, "HP Victus 15-fb1xxx", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
+	SND_PCI_QUIRK(0x103c, 0x8c31, "HP Pavilion Plus Laptop 14-ew1xxx", ALC245_FIXUP_HP_PAVILION_14_EW1XXX_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8c3f, "HP Victus 15-fa1xxx (MB 8C3F)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8c46, "HP EliteBook 830 G11", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8c47, "HP EliteBook 840 G11", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
-- 
2.53.0

