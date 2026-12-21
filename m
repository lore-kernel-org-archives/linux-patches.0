Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874870;
	b=ii0/AI3rhN+cKOJVIVSa/I8yiQkBeHq1HgdazQH7ZvSsSDHkY8sOrjTXr+60jK3iWOwo
	 benJJo3Y8H4lghMKOWrvucLIweDkFL+QP/bGDyrmbonbn8zW7GlTbp+pwRyVK/NAC0hBt
	 CJz+OQkBdCWIGUYaNpL4gvwS+1CP2JK4dEoqqSaZP1JPGTTUShIZHZVmiE0Y/VAx1+JGD
	 3Ay++Ooe34GWhVxiDf2TKjMZX1LLJXMutJ3ry8qBgsC0C4Lh0r+3+BRzjTjYIiuVvW5sL
	 tUZ68uLMIct5lnF0OBr/eL12HNtDJRkdwBB5XjqK/055nck/6LZYmK1FM1czoGLRpuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=skCoOJTdEEGRP9MjohNq/9AdPYvF4lRXUcQQn68TPZM=;
	b=N9EoMY7rdkDuU9Il+4HWQAzzCtIMpDzxOqSiJtFpGMDHR3XL4PrdAlYFbV4Ucim8r1WD
	 rMd0FLk2esP12bjHL4VNk2+7lZPM96YojFXGqSJju3/lNQLNdpxeLOk1DCxUVtYM1Dq+7
	 J3JJgP/sVFJCpPE/K5V5VzXnA6UDVz+62y40bmSorbiR21nkXt5IB/1qUW2O0T+nJrAl0
	 okMBRo77ZL7/prfW94M5BWrdmX3lIL8GnzhJfwPZWe+UN3dVUc5UkxKhEqkHPqJErvpNk
	 jVtrg/SitHDUcXUcL3K/1ykPe2kwyJkeACiJ0Ibt3gYmsYCTUy6LGz+jlqAwa9nZ6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE8yQF32;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE5046084E99;
	Mon, 21 Dec 2026 17:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kE8yQF32
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C75AF1F000DB;
	Mon, 21 Dec 2026 17:41:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874870;
	bh=skCoOJTdEEGRP9MjohNq/9AdPYvF4lRXUcQQn68TPZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kE8yQF325EKJMu3y0vt+zKtuSwIeAClribiu2n9gtPGT3if6m7db122xK7Gy1QARV
	 3QB1VIRRXJ5DQL1VA6Evdlbz/MZwPfXksPpP7qShvIwdRoIM2g2gIcAKeSSFFQI59v
	 BbxL6r1l78SFb6RHsyInE+9jJ1KpDdxYmqDcyvgxVRI9zvVSfPttJr2tfEHfrYPctA
	 c88Pedl2B1ysAjRLaQHDL2QZrtHtGg+/FLGOXkuZFJPVtheE1LdzNEeKZck67uGuJM
	 49wreE7TEW+AbiuPYMUCXQwrPTv5kZx9Lt/+qlTXLiGu+UHEocwp+lJ6jY/km5j2YD
	 sD9MuThHGIZ6w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Wood <d01.devel@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] media: em28xx: add StarTech.com SVID2USB23 with working audio capture
Date: Mon, 21 Dec 2026 12:03:44 -0500
Message-ID: <20261221171316.1184659-909-sashal@kernel.org>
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

From: David Wood <d01.devel@gmail.com>

[ Upstream commit afb527c549db7435685e0973d79a2cc2b86ee491 ]

The StarTech.com SVID2USB23 is an EM2860 + TVP5150AM1 + EMP202 capture
dongle that ships with the generic eb1a:5051 USB ID, so it is picked up
as the EM2860/TVP5150 reference design. Video works, but analog audio
capture is silent: the ALSA device yields a flat noise floor of about
-85 dBFS whether or not anything is connected.

Audio on this board is not on the em28xx vendor path. Chip config
register 0x00 reads 0x50, so the board exposes a USB Audio Class
interface, claimed by snd-usb-audio, that is fed by the EMP202 ADC.
The ADC record source is selected by AC97_REC_SEL, which
em28xx_audio_analog_set() only programs when EM28XX_AOUT_PCM_IN is set
in the input's .aout. With .amux alone only the mixer volume registers
are written, and the record source stays at its reset value (Mic, not
wired on this board), so the ADC captures nothing.

Add a board entry for the SVID2USB23 with .aout selecting the PCM
record path from Line In, and identify the board by its EEPROM hash,
leaving the reference design entry untouched. Boards with this USB ID
that do not match a hash keep the reference design as before, without
any extra log output. card=114 also selects the entry by hand.

Verified on the SVID2USB23: the board is identified as card=114 and the
driver programs AC97_REC_SEL to 0x0404 on its own at probe. Toggling
that register alone with everything else held constant is what
separates working (-22 dBFS, line level) from silent (-85 dBFS)
capture. AC97_POWERDOWN reads 0x420d (ADC, analog and reference all
ready) throughout, so this is not a power or GPIO problem.

The V4L2 mute control still defaults to 1 and gates the bridge audio
path, so clearing it remains necessary to hear anything; that is a
separate issue.

Signed-off-by: David Wood <d01.devel@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'd backport this to v7.3.6, though it's a judgment call. It adds a new
board entry rather than fixing a regression. In effect it is a hardware
quirk: on one retail capture dongle, audio capture records nothing.

## Phase 1: Commit message

- **1.1 Subject:** `media: em28xx:`, verb "add". It adds a board entry
  for the StarTech.com SVID2USB23 so that its analog audio capture
  works.
- **1.2 Tags:** Only the author's SoB (David Wood) and the media
  maintainer's SoB (Hans Verkuil). No Fixes:, Reported-by:, Tested-by:,
  Reviewed-by:, Link: or Cc: stable tags.
- **1.3 Body:**
  - The dongle (EM2860 + TVP5150AM1 + EMP202) uses the generic USB ID
    eb1a:5051, so the driver binds it as the "EM2860/TVP5150 Reference
    Design" (card=29).
  - Video works. Audio capture is a flat noise floor around -85 dBFS
    whether or not a cable is connected.
  - The cause: `AC97_REC_SEL` is only written when `EM28XX_AOUT_PCM_IN`
    is set in the input's `.aout`. That never happens for this board, so
    the ADC stays on Mic, which isn't wired.
  - The author tested on the hardware: toggling only that register
    switches between -22 dBFS (working) and -85 dBFS (silent).
  - The commit says the V4L2 mute control still defaults to on and must
    be cleared by hand. It calls that a separate issue.
- **1.4 Hidden fix?** Yes. It is worded as "add a board", but it is a
  hardware workaround for a real symptom: no audio on a shipping
  product.

## Phase 2: Diff

- **2.1 Scope:** 3 files, about 43 lines added, none removed. `em28xx-
  cards.c` gets a board table entry, an EEPROM hash entry and a new
  switch case in `em28xx_card_setup()`. `em28xx.h` gets one define, and
  the cardlist .rst gets 4 lines. Single driver.
- **2.2 What changes:**
  - New `em28xx_boards[114]` entry: the same as the reference design
    plus `.aout = EM28XX_AOUT_PCM_IN | EM28XX_AOUT_PCM_LINE`.
  - New hash entry `{0x11b79572, …SVID2USB23}`.
  - New `case EM2860_BOARD_TVP5150_REFERENCE_DESIGN:`. It walks
    `em28xx_eeprom_hash[]`, switches the model on a match, then calls
    `em28xx_set_model()`. Before, this model just took `default:
    em28xx_set_model(dev)`.
- **2.3 Category:** Hardware quirk, board identification by EEPROM hash.
  This is the mechanism the driver already uses for boards that share a
  generic USB ID.
- **2.4 Quality:**
  - Boards with eb1a:5051 that don't match the hash behave exactly as
    before: the loop finds nothing and `em28xx_set_model()` runs as it
    used to.
  - The `dev->tuner_type` the loop sets is overwritten later from
    `em28xx_boards[dev->model].tuner_type`, so it has no side effect.
  - The define sits oddly in the header, after `EM28XX_BOARD_VALIDATED`,
    but that is cosmetic.
  - Regression risk is very low.

## Phase 3: Git history

- **3.1 Blame:** The reference design entry and the USB ID line ("Ion
  Video 2 PC MKII / Startech svid2usb23 / Raygo R12-41373") are old. So
  the silent-audio behaviour on this board has always been there. It
  isn't a regression.
- **3.2 Fixes: target:** None. Not a regression fix.
- **3.3 File history:** Recent em28xx commits in this tree are unrelated
  fixes. Commit bedd5ea6b7187 (SVID2USB232, board 113) is in the tree,
  so number 114 is free and the context matches.
- **3.4 Author:** An occasional contributor. They also wrote
  fb14bf6eaf13e (em28xx non-interlaced frames). It went in through Hans
  Verkuil.
- **3.5 Dependencies:** None. `git apply --check` of the upstream patch
  on v7.3.6 succeeds for all three files.

## Phase 4: Mailing list

- **4.1 Revisions** (found with `b4 dig -a`):
  - v1 (2026-09-13) changed the reference design entry directly.
  - Mauro Carvalho Chehab asked for a board-specific entry instead, and
    asked why three audio lines were needed.
  - v2 (2026-09-18) did exactly that: hash-based identification, and
    `AOUT_MASTER` dropped. v2 is the version that was committed.
- **4.2 Reviewers:** Mauro, the em28xx/media maintainer, reviewed v1 and
  shaped v2. Hans Verkuil applied v2. No NAKs.
- **4.3 Bug report:** The author's own hardware. Measurements are in the
  thread.
- **4.4 Series:** Standalone single patch.
- **4.5 Stable discussion:** None found.

## Phase 5: Code semantics

- **5.1 Functions:** `em28xx_card_setup()` (new case) plus static
  tables.
- **5.2 Caller:** `em28xx_card_setup()` is called once per probe from
  `em28xx_init_dev()`. That happens after `em28xx_i2c_register()`, which
  computes `dev->hash` in `em28xx-i2c.c`, so the hash is ready in time.
- **5.3 Audio path:** `em28xx_audio_analog_set()` writes `AC97_REC_SEL`
  only under `ctl_aoutput & EM28XX_AOUT_PCM_IN` (em28xx-core.c:476-486).
  With config register 0x50, `cfg & 0x30 == 0x10` is the AC97 case, so
  `int_audio_type` is AC97 and the write is reached. This matches the
  author's result.
- **5.4 Reach:** USB device probe, plus streaming and input changes for
  this one product.
- **5.5 Similar patterns:** Other boards already use `.aout =
  EM28XX_AOUT_PCM_IN | …` (cards.c:1907, 2104). The
  `em28xx_hint_board()` hash lookup is the same pattern.

## Phase 6: This tree (v7.3.6)

- **6.1** The reference design entry, the eb1a:5051 ID and the audio
  code are all present. The bug exists here.
- **6.2** The patch applies cleanly.
- **6.3** No earlier or alternative fix is in the tree.

## Phase 7: Subsystem

- **7.1** `drivers/media/usb/em28xx`. A peripheral USB capture driver
  with real consumer users.
- **7.2** It gets regular fixes but is not churning.

## Phase 8: Impact and risk

- **8.1 Who is affected:** Owners of the StarTech SVID2USB23. Other
  eb1a:5051 boards are unaffected unless their EEPROM hashes to the same
  value.
- **8.2 Trigger:** Every audio capture on that device.
- **8.3 Severity:** MEDIUM. Audio capture never works on a shipping
  retail device. No crash or corruption.
- **8.4 Risk vs benefit:** Moderate benefit for a niche device at very
  low risk. The added data is table entries, and the one new branch has
  no effect unless the hash matches.

## Phase 9: Synthesis

**For:**
- Fixes a real, measured hardware problem.
- Same quirk-style approach the driver already uses for generic-ID
  boards.
- The shape was requested by the maintainer.
- Applies cleanly, and nothing changes for boards that don't match.

**Against:**
- It is a new board entry with a new `card=114` value, closer to new
  hardware support than a one-line ID.
- Users still have to clear the mute control by hand.
- Tested on one unit only.
- Earlier em28xx board additions (MyGica UTV3, SVID2USB232) were not
  backported, judging by this tree's history.

**Stable rules:**
1. Obviously correct and tested: PASS. Hardware-verified, maintainer-
   shaped.
2. Fixes a real bug: PASS. Silent audio on a shipping device.
3. Important issue: borderline PASS. A hardware functionality failure,
   not a crash.
4. Small and contained: PASS. About 40 lines, one driver.
5. No new features or APIs: PASS in practice. It's a board quirk entry,
   though it adds a new card number.
6. Applies to this tree: PASS. Clean apply.

**Exception category:** Hardware quirk or workaround for a device that
already binds to the driver.

## Verification

- [Phase 1] Upstream commit afb527c549db7 has the same message and tags
  as the candidate. It is first in v7.4-rc1.
- [Phase 2] Read `em28xx_card_setup()` (cards.c:3420-3462) and
  `em28xx_hint_board()`: the new case follows the existing hash-lookup
  pattern, and `tuner_type` is reassigned afterwards.
- [Phase 3] `git apply --check` on v7.3.6 is clean. bedd5ea6b7187 (board
  113) is an ancestor of HEAD. The eb1a:5051 entry at cards.c:3073 maps
  to `EM2860_BOARD_TVP5150_REFERENCE_DESIGN`.
- [Phase 3] Precedent: ceac017e12929 (UTV3) dates from the v6.11 cycle
  and bedd5ea6b7187 from the v7.3 cycle, so both reached their trees
  through mainline merges. I found no stable backports of em28xx board
  additions.
- [Phase 4] `b4 dig -a` found v1
  (`20260913202312.1511971-1-d01.devel@gmail.com`) and v2
  (`20260918220732.2042033-1-d01.devel@gmail.com`). I read Mauro's
  review of v1 and the author's reply. There was no further discussion
  and no NAK.
- [Phase 5] `dev->hash` is set in em28xx-i2c.c:727 and :798, during
  `em28xx_i2c_register()`. That runs before `em28xx_card_setup()`
  (cards.c:3924-3954).
- [Phase 5] For config 0x50, the AC97 branch is taken
  (`EM28XX_CHIPCFG_AUDIOMASK` is 0x30 and `EM28XX_CHIPCFG_AC97` is
  0x10), so the `AC97_REC_SEL` write at core.c:485 is reached once
  `PCM_IN` is set.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- **Unverified:** whether every SVID2USB23 unit shares EEPROM hash
  0x11b79572. The hash covers the whole 256-byte EEPROM, which might
  contain per-unit data. If it does, the benefit is smaller, but other
  devices are still not affected.
- **Unverified:** whether other eb1a:5051 products (Ion Video 2 PC MKII,
  Raygo) have the same silent-audio problem. This patch doesn't change
  them either way.

**YES**

 .../admin-guide/media/em28xx-cardlist.rst     |  4 ++
 drivers/media/usb/em28xx/em28xx-cards.c       | 38 +++++++++++++++++++
 drivers/media/usb/em28xx/em28xx.h             |  1 +
 3 files changed, 43 insertions(+)

diff --git a/Documentation/admin-guide/media/em28xx-cardlist.rst b/Documentation/admin-guide/media/em28xx-cardlist.rst
index 741aa7f7c8822..df2595b439aa3 100644
--- a/Documentation/admin-guide/media/em28xx-cardlist.rst
+++ b/Documentation/admin-guide/media/em28xx-cardlist.rst
@@ -450,3 +450,7 @@ EM28xx cards list
      - StarTech SVID2USB232
      - em28281
      - eb1a:8286
+   * - 114
+     - StarTech.com SVID2USB23
+     - em2860
+     - eb1a:5051
diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/usb/em28xx/em28xx-cards.c
index b7c534fc8a213..8440eafad44eb 100644
--- a/drivers/media/usb/em28xx/em28xx-cards.c
+++ b/drivers/media/usb/em28xx/em28xx-cards.c
@@ -1194,6 +1194,28 @@ const struct em28xx_board em28xx_boards[] = {
 			.amux     = EM28XX_AMUX_LINE_IN,
 		} },
 	},
+	/*
+	 * eb1a:5051 StarTech.com SVID2USB23
+	 * Ships with the generic EM2860/TVP5150 reference design USB ID and
+	 * is told apart by EEPROM hash. Audio leaves over a USB Audio Class
+	 * endpoint fed by the EMP202 ADC, so the record source must be set.
+	 */
+	[EM2860_BOARD_STARTECH_SVID2USB23] = {
+		.name          = "StarTech.com SVID2USB23",
+		.tuner_type    = TUNER_ABSENT,	/* Capture only device */
+		.decoder       = EM28XX_TVP5150,
+		.input         = { {
+			.type     = EM28XX_VMUX_COMPOSITE,
+			.vmux     = TVP5150_COMPOSITE1,
+			.amux     = EM28XX_AMUX_LINE_IN,
+			.aout     = EM28XX_AOUT_PCM_IN | EM28XX_AOUT_PCM_LINE,
+		}, {
+			.type     = EM28XX_VMUX_SVIDEO,
+			.vmux     = TVP5150_SVIDEO,
+			.amux     = EM28XX_AMUX_LINE_IN,
+			.aout     = EM28XX_AOUT_PCM_IN | EM28XX_AOUT_PCM_LINE,
+		} },
+	},
 	[EM2861_BOARD_PLEXTOR_PX_TV100U] = {
 		.name         = "Plextor ConvertX PX-TV100U",
 		.tuner_type   = TUNER_TNF_5335MF,
@@ -3093,6 +3115,7 @@ static const struct em28xx_hash_table em28xx_eeprom_hash[] = {
 	{0x4e913442, EM2882_BOARD_DIKOM_DK300, TUNER_XC2028},
 	{0x85dd871e, EM2882_BOARD_ZOLID_HYBRID_TV_STICK, TUNER_XC2028},
 	{0x8f597549, EM2860_BOARD_MYGICA_UTV3, TUNER_TENA_TNF_931D_DFDR1},
+	{0x11b79572, EM2860_BOARD_STARTECH_SVID2USB23, TUNER_ABSENT},
 };
 
 /* I2C devicelist hash table for devices with generic USB IDs */
@@ -3457,6 +3480,21 @@ static void em28xx_card_setup(struct em28xx *dev)
 			em28xx_pre_card_setup(dev);
 		}
 		break;
+	case EM2860_BOARD_TVP5150_REFERENCE_DESIGN:
+		/*
+		 * Retail boards shipping with the generic eb1a:5051 USB ID
+		 * land here. Pick out the ones that need a board-specific
+		 * setup by EEPROM hash; the rest keep the reference design.
+		 */
+		for (i = 0; i < ARRAY_SIZE(em28xx_eeprom_hash); i++) {
+			if (dev->hash == em28xx_eeprom_hash[i].hash) {
+				dev->model = em28xx_eeprom_hash[i].model;
+				dev->tuner_type = em28xx_eeprom_hash[i].tuner;
+				break;
+			}
+		}
+		em28xx_set_model(dev);
+		break;
 	default:
 		em28xx_set_model(dev);
 	}
diff --git a/drivers/media/usb/em28xx/em28xx.h b/drivers/media/usb/em28xx/em28xx.h
index 8eee639b09407..c916b159f73a7 100644
--- a/drivers/media/usb/em28xx/em28xx.h
+++ b/drivers/media/usb/em28xx/em28xx.h
@@ -162,6 +162,7 @@
 /* Params for validated field */
 #define EM28XX_BOARD_NOT_VALIDATED 1
 #define EM28XX_BOARD_VALIDATED	   0
+#define EM2860_BOARD_STARTECH_SVID2USB23          114
 
 /* Params for em28xx_cmd() audio */
 #define EM28XX_START_AUDIO      1
-- 
2.53.0

