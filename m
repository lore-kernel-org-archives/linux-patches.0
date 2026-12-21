Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875349;
	b=iMsywjrOtN9vIiwBlrADnAq9ax7NCmcrv4j/C6Wqf50fHAJFKq5v3ywxABtBpmJlIJkB
	 Br8Xmg6T7uSU27km9+Y+vVbteXrNjR1s3jSKpYvDZeRKuEcFW0RRb+aLtEeoS5LuazYtf
	 hRjsctnplQk8u8OI3QSlV+TYAjBHoXW/Rkl28qQSO3VQR0MvmDmxTAebqt6D53ILugiyI
	 kOUdmvKcv0O8ElpjA9R47EygXrnUgk+T3yB2idnT6+uZvrB5yoj5B17d/nAJhY+w4KhsW
	 KaPEK+xIGPa4mrf54qUXM7u66e5BoFOivnI2DCGheBLEu6iH4qdwxxu9pX81oZbEYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZPVr1oQ29/1+vXA9kJ5k9+yed6iMWeMYz1OKBbC2igI=;
	b=iSIxHWOqJDO1XF05qUL6dtBvt0XyXy3ZbSoge9QglHKrDneCMr9bInPKGeyuut87hjM+
	 C3UvgPvmWm6qN/uwar8DdunC36pn1ZLq0IjazBYJZ41dNFt39M/gg6sx9YUYMUCsL5Zcd
	 LG+DZc2LQF2Aqn7P8/x0NmoAKBEWm3xB+9kUPRsUvMeuF9dW/jUjVZ8AGxZbblSlPd/FX
	 VFH4PZ4UHiC9tH7xH5pceCdfyCE6IiKv+/Tyi/WyXBNGkUE5dudMtcMDEVzGYHvg3CDvy
	 xOf+AslDWEGAqoEQKbPd9qJdQtTw229gnEJ3cmjSC/8eOukq1XVvR+FxFoS0d8ZgiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BExlkNb0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1CB5608DFD9;
	Mon, 21 Dec 2026 17:49:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BExlkNb0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6813C1F000DD;
	Mon, 21 Dec 2026 17:49:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875349;
	bh=ZPVr1oQ29/1+vXA9kJ5k9+yed6iMWeMYz1OKBbC2igI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BExlkNb0XqIzOkrdBKUAeJBtdVC0vwUcHHEB7GaWjhvAaWlASpfuXT4tjjD2OZMeU
	 8QC3Vl6MMeCjD/mf77I4iSZ6xjZcsbbc2LgAlzhVTTpSOENTEswMzfIii8fv9TenLD
	 ptvaXsVitu+jCeRznxUAfKDKlaoe9WxCsx4SHKm4iepVEZI62rfN1pCa37bT9GK4U0
	 z0dJw+AJgmcehPF9dLS7SHA+xSLHarsba5MCkG78GsbRfITmANRv+dB++YIb25gCw3
	 T2C9C1KnQ1+5GtLKtUc1g2wuYmjJ36JYxZhnfWFgeHOrlg6dSl3w9z0BMVtyUTI9bB
	 /ablGGNAdSIuA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dustin Tacy <tacydustin@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add mute LED quirk for HP OMEN 15t-ek000
Date: Mon, 21 Dec 2026 12:08:07 -0500
Message-ID: <20261221171316.1184659-1172-sashal@kernel.org>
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

From: Dustin Tacy <tacydustin@gmail.com>

[ Upstream commit 83fb5e67c75cd27ca673121b02bf7491849bbbf4 ]

HP OMEN 15t-ek000 with PCI subsystem ID 103c:878a uses an ALC245 codec.
The mute LED requires a quirk to work.
Enabling ALC245_FIXUP_HP_MUTE_LED_COEFBIT on this SSID.
Verified on my HP Omen 15t-ek000.

Signed-off-by: Dustin Tacy <tacydustin@gmail.com>
Link: https://patch.msgid.link/20261118030254.29314-1-tacydustin@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `83fb5e67c75c` to the checked-out Linux v7.3.6 tree.**
The HP OMEN 15t-ek000 owner verified the fix on the affected laptop.
This tree already has the ALC245 speaker-mute LED implementation, but
lacks the `103c:878a` entry that selects it. The one-line patch applies
cleanly and needs no prerequisite backport. [Original
submission](https://lore.kernel.org/linux-
sound/20261118030254.29314-1-tacydustin@gmail.com/) · [Local quirk
table](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7605)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: hda/realtek`. Action verb `Add`. The
stated intent is to select a mute-LED quirk for the HP OMEN 15t-ek000. |
| 1.2 Tags | `Signed-off-by: Dustin Tacy <tacydustin@gmail.com>` ·
`Link:
https://patch.msgid.link/20261118030254.29314-1-tacydustin@gmail.com` ·
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are the complete
trailers. The author records his hardware test in the body. |
| 1.3 Body | The author identifies an ALC245 codec and PCI subsystem ID
`103c:878a`, reports that the mute LED needs a quirk to work, and says
he verified it on his laptop. He gives no affected kernel version or
crash report. |
| 1.4 Hidden fix | “Add” describes the table edit. The user-visible
defect is explicit: the speaker-mute indicator does not work on this
model. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/hda/codecs/realtek/alc269.c`, **+1/−0**. One
hunk adds a row to `alc269_fixup_tbl[]`. No function changes. |
| 2.2 Before and after | During normal codec probe, the table previously
had no entry for `103c:878a`. The new row selects
`ALC245_FIXUP_HP_MUTE_LED_COEFBIT` before the driver considers pin-based
and vendor fallbacks. |
| 2.3 Mechanism | The missing board match is a hardware quirk. The
existing handler sets bits 3:2 of codec coefficient `0x0b` to binary
`10` for LED on and `01` for off. It registers the callback for the
speaker-mute LED. |
| 2.4 Quality and risk | The patch uses an exact subsystem ID and an
existing handler. The three nearby OMEN IDs use
`ALC285_FIXUP_HP_MUTE_LED`; the patch preserves all three mappings. The
owner’s test supports the choice of the ALC245 handler for this
particular board. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame attributes the adjacent OMEN rows in the
current file to driver split `aeeb85f26c3b`. Earlier history shows
`375f8426ed99` added neighboring ID `8788`. ALC245 codec support first
appeared in v5.7 (`7fbdcd8301a8`), and the coefficient fixup first
appeared in v6.6 (`93dc18e11b1a`). Neither establishes when an owner
first experienced the `878a` defect. |
| 3.2 `Fixes:` target | No `Fixes:` trailer. The history shows a missing
model entry and identifies no specific regression commit. |
| 3.3 Related changes | Local history includes HP ENVY mute-LED fix
`8eb707581c17` and Pavilion quirk `775aa96c310d`. The candidate is a
standalone table addition. |
| 3.4 Author | A path-limited author search found this submission as
Dustin Tacy’s only commit in the Realtek paths searched. He identifies
himself as the hardware owner. Takashi Iwai, listed as a SOUND
maintainer, signed off and committed it. |
| 3.5 Prerequisites | `93dc18e11b1a` is an ancestor of local `HEAD`. The
fixup, brightness callback, and coefficient-update helper have identical
bodies in v7.3.6 and the candidate’s parent. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the submitted diff by
patch ID. It found one revision, v1. The thread contains the patch and
Iwai’s acceptance reply, with no objection, requested change, or stable
nomination. [Original thread](https://lore.kernel.org/linux-
sound/20261118030254.29314-1-tacydustin@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87se0ywb6j.wl-tiwai@suse.de/)
|
| 4.2 Reviewers and recipients | Tacy sent the patch to `linux-
sound@vger.kernel.org` and copied SOUND maintainers Jaroslav Kysela and
Takashi Iwai, plus himself. Iwai replied. There is no separate
`Reviewed-by` or `Tested-by` trailer. |
| 4.3 Bug report | The original submission is the first-hand report and
test. The archive search located one reporting owner. He verified the
LED on the exact model and supplied no test-kernel version. |
| 4.4 Series | The submission is a single `[PATCH]`. The archive search
and `b4 dig -a` identified no companion patch or later revision. |
| 4.5 Stable discussion | Stable-list archive searches for `15t-ek000`
and `103c:878a` both returned “No results found.” |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed functions | None. The affected data is
`alc269_fixup_tbl[]`. |
| 5.2 Caller | `alc269_probe()` passes this table to
`snd_hda_pick_fixup()` at codec probe. The driver’s codec ID table
includes ALC245 (`0x10ec0245`). [Probe and fixup
selection](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9458)
|
| 5.3 Callees | `snd_hda_apply_fixup(..., HDA_FIXUP_ACT_PRE_PROBE)`
dispatches the selected `HDA_FIXUP_FUNC`.
`alc245_fixup_hp_mute_led_coefbit()` registers `coef_mute_led_set()`
through `snd_hda_gen_add_mute_led_cdev()`. The callback updates the
masked coefficient bits. [ALC245 handler](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:1629) |
| 5.4 User reachability | The HDA mixer marks its master playback switch
for speaker-LED updates. A permitted userspace mixer write can notify
the ALSA control-LED layer, which drives the `audio-mute` trigger and
the registered brightness callback. [Master playback
switch](/home/sasha/linux-cve/sound/hda/codecs/generic.c:5247) · [LED
trigger update](/home/sasha/linux-cve/sound/core/control_led.c:179) |
| 5.5 Similar patterns | HP Victus `103c:8a25` already selects this
exact fixup locally. The generic HP fallback instead looks for a
firmware DMI string and uses a pin-voltage callback. Which fallback the
unpatched laptop actually took is unverified. [Victus
entry](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7695) ·
[HP fallback](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:1303) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The local table goes directly from HP `8788` to `87b2`.
The ALC245 codec and fixup are both present. |
| 6.2 Apply check | `git apply --check --verbose` succeeded with both
standard context and the supplied 20-line context. The hunk moved by 188
lines and required no edit. Applying it to a temporary copy confirmed
that `878a` was the only HP mapping changed. |
| 6.3 Equivalent fix | Searches of the local HDA source and relevant
file history found no entry for this SSID or model and no earlier
equivalent model-specific fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** for this decision. The change is in
the ALSA Realtek HDA codec driver and targets one board ID. |
| 7.2 Activity | The last 20 local Realtek commits include multiple
model-specific speaker, microphone, and LED corrections, including HP
ENVY LED fixes dated November 17 and 23, 2026. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the affected HP board with the ALC245 codec
and the `CONFIG_SND_HDA_CODEC_ALC269` driver. |
| 8.2 Trigger | The driver selects the quirk at probe. The defect is
visible during ordinary speaker mute and unmute. A user with write
access to the ALSA mixer control can exercise it. |
| 8.3 Severity | **LOW.** The reported failure is loss of the physical
speaker-mute indication. The report describes no failure of audio muting
itself. |
| 8.4 Trade-off | The benefit is a working indicator on confirmed
hardware. Regression risk is very low because the change adds one exact
match and reuses the same implementation tested by the owner. |

### Phase 9 — Synthesis

**9.1 Record:** The owner’s hardware test, the exact ID match, the
existing local implementation, and the clean apply support backporting.
The limited severity and single reporting machine bound the benefit. The
precise first affected release and an independent hardware test on
v7.3.6 remain unverified.

**9.2 Record:** The local stable rules explicitly list hardware quirks
as qualifying fixes. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Exact board ID, existing
handler, owner verification on that model. |
| Fixes a real user-visible bug | **PASS** | The owner reported and
verified the speaker-mute LED correction. |
| Qualifying importance | **PASS** | Low-severity functional defect
covered by the hardware-quirk rule. |
| Small and contained | **PASS** | One insertion in one table. |
| No new feature or API | **PASS** | Selects an existing codec fixup
through the existing LED interface. |
| Applies to the local tree | **PASS** | Both patch-context checks
succeeded against v7.3.6. |

**9.3 Record:** Hardware-specific audio-codec quirk in an existing
driver.

**9.4 Record:** Backport the one-line patch as submitted to the checked-
out tree.

### Verification

- **Phase 1.** Located the commit by a date- and path-limited subject
  search on `origin/master`; `git show` confirmed the author, committer,
  message, and all trailers.
- **Phase 2.** Inspected the complete diff, numstat, local fixup
  definition, and `SND_PCI_QUIRK` macro. Confirmed one insertion, the
  `0xffff` subsystem-device mask, and the LED coefficient values.
- **Phase 3.** Ran line-limited blame, path-limited file and author
  histories, historical diff searches, and release-tag ancestry checks.
  The initial pre-split path lookup missed an intermediate rename;
  inspecting `aeeb85f26c3b` identified `sound/hda/codecs/realtek.c` and
  confirmed the older definitions.
- **Phase 4.** Ran `b4 dig` with `-c`, `-a`, `-w`, and `-m`, then read
  both messages in the matched mailbox. Direct HTML fetches failed;
  lore’s mailbox endpoint supplied the thread and search results,
  including both stable-list queries.
- **Phase 5.** Semcode was unavailable. Source searches and direct reads
  traced codec binding, exact-ID and fallback matching, fixup dispatch,
  mixer writes, LED notifications, and coefficient updates. An initial
  lookup used a nonexistent `quirks.c` path; the matching implementation
  was verified in [auto_parser.c](/home/sasha/linux-
  cve/sound/hda/common/auto_parser.c:962).
- **Phase 6.** Checked `HEAD`, Makefile version, source, file history,
  helper bodies, and both dry runs. A temporary table comparison
  initially omitted codec-specific quirk macros; the corrected
  comparison covered both macro forms and found only the new `878a`
  mapping. The checkout’s driver file was unmodified.
- **Phase 7.** Checked the local `MAINTAINERS`, Realtek Kconfig and
  Makefile, and 20 most recent Realtek directory commits.
- **Phase 8.** Checked the ALSA control write-permission path and
  speaker-LED trigger. The impact assessment uses the author’s reported
  symptom. I did not build or boot a patched kernel or independently
  test the laptop.
- **Phase 9.** Compared the verified change with the checked-out stable
  rules, including their explicit hardware-quirk provision.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 066e92a172a32..6c86ff5441cc4 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7770,6 +7770,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8786, "HP OMEN 15", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8787, "HP OMEN 15", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8788, "HP OMEN 15", ALC285_FIXUP_HP_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x878a, "HP OMEN 15t-ek000", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x87b2, "HP Pavilion Gaming Laptop 15-ec1xxx", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x87b7, "HP Laptop 14-fq0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
-- 
2.53.0

