Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875338;
	b=AuTnPSd8W8Sk1Ke9fOAEoH1x6DJGl6OiexRswvivzJ+bZw/dL+r+o67lQ4TaAKO1ohJR
	 pJu+Q23d/ZtvZQARNOav3I4MFpwO6ojEEnCCNDZzAwizn4I/zwomYSHicSr5Lp6eJfzfA
	 B/p19hTbsAIjHW09yGsuV0KNSZWaro0kJMv7N0HLrM/fviWl9UjJcoEE5v2TCb/ETXkYI
	 YP72GeCg0ofsBqz3giJzzKMinwLrBF+rZI4Yz8DuM5/HKGPSJxBO9n8coZQ8S5hWLQKXq
	 +LYfjx1Sn3laFsm3IfnKPecXbvgi2XQIUekbqxERR8J1HEpdrPzILKx2V+1i/KrW6zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875338;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GREPZteq8zzUIBteG3SIoiMKZHQG/jyKJc/NaYchQ+k=;
	b=3lzPbRjbWiG7RCPTBTmnIba3HWjogwVbRRK2rGybKiXRMHpnU76t+bWBLkAepzU0R1m0
	 BqVF/eHgbPIh2UKOIOzHlI4sF0p7a1WkmWmC1NG0SI+HPjulQ112OE/S5ID/Wn5ZinAg6
	 AQqlLJeZzH/LveCSUljYw7RXWnfIVrnvVAcGMGO0cU3idxHu8uPdUqpS6MRHE0uAvmXpo
	 sfCBsKq5SdcA6ZHNLJYaZ5UI23Y456kGw+TZXSDBwY1aAVP2vjKjuzXS3PMlgKs+ekb+d
	 rv6GyVPH3KwiogL+Xb1wya6vl75rPxMqtAmdyeiSkEGFBgLqlo+0saYWFAsS74QXuAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZZMZIfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286B461A39FE;
	Mon, 21 Dec 2026 17:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IZZMZIfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CB431F000D9;
	Mon, 21 Dec 2026 17:48:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875338;
	bh=GREPZteq8zzUIBteG3SIoiMKZHQG/jyKJc/NaYchQ+k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IZZMZIfjWV+tRo4wXNQmaTvDd92qWTWyd+7/qbLDsF4YZhofKo9o/ZSG021e7o5tJ
	 TlipU5pTQYZCgrVogApUl96Qao6/11/eVRxYVsqVPJKV07kVdotuMdwq5EvurZcyc0
	 4wccBTsE9JcH4VYFnQREeq/yzlf8K24xgvWyM2OeZ6evQCTc5yTeEzzaRohSWbcq0C
	 DxQNO/O2wBmKObUrMmY2TdxgiSXus7wkoY8j64X6L0nU6rUFYkejsH6UVzqqeWH03a
	 uI3zGjuG8Wm9LeNsQH92gDikShIdZVvfwkEgIMNhxuSPK/yI6I2ZGs1I+YriEyt3cj
	 QJIiqD/LQlGOw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Derin Eryilmaz <derineryilmaz0@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable mic-mute LED on HP OmniBook X 16-bg0xxx
Date: Mon, 21 Dec 2026 12:08:00 -0500
Message-ID: <20261221171316.1184659-1165-sashal@kernel.org>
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

From: Derin Eryilmaz <derineryilmaz0@gmail.com>

[ Upstream commit 44a441dbb431a9a15f5ed4e6ed6f6269d66b59b4 ]

The HP OmniBook X Laptop 16-bg0xxx has an ALC245 codec and reports PCI
SSID 103c:8e60. That SSID is already listed for the HP OmniBook 7
Laptop 16-bh0xxx. The current entry sets up the speaker mute LED
through COEF 0x0b, but it does not configure the microphone mute LED.
There is no micmute entry in /sys/class/leds and the LED never lights.

This fix makes the microphone LED work properly, confirmed on my device.
The same SSID is shared with the 16-bh0xxx, which I do not have.

Signed-off-by: Derin Eryilmaz <derineryilmaz0@gmail.com>
Link: https://patch.msgid.link/20261210174324.153032-1-derineryilmaz0@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mic-mute LED on HP machines with PCI SSID `103c:8e60` stays dark on
this 7.3.6 tree because the existing quirk only programs the speaker
mute LED. The one-line switch to the already-present mic-mute fixup is a
hardware quirk that belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ALSA hda/realtek] [Enable] [mic-mute LED on HP
OmniBook X 16-bg0xxx (SSID 103c:8e60)].

**Step 1.2.** Tags on upstream
`44a441dbb431a9a15f5ed4e6ed6f6269d66b59b4`:
- Signed-off-by: Derin Eryilmaz <derineryilmaz0@gmail.com>
- Link: https://patch.msgid.link/20261210174324.153032-1-
  derineryilmaz0@gmail.com
- Signed-off-by: Takashi Iwai <tiwai@suse.de> (ALSA maintainer, who
  applied it)
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable. Absence of those tags is expected for this review.

**Step 1.3.** Record: The OmniBook X 16-bg0xxx (ALC245, PCI SSID
`103c:8e60`) shares the quirk already listed for the OmniBook 7
16-bh0xxx. That entry programs the speaker mute LED through coefficient
`0x0b` and does not create a mic-mute LED. Symptom: no `micmute` entry
under `/sys/class/leds`, and the LED never lights. The author confirmed
the LED works after the change on their machine, and noted they do not
have the 16-bh0xxx that shares the SSID. No kernel version range is
stated.

**Step 1.4.** Record: This is an explicit hardware-quirk fix, not a
cleanup disguised as one.

## Phase 2: Diff analysis

**Step 2.1.** Record: `sound/hda/codecs/realtek/alc269.c`, one line in
`alc269_fixup_tbl[]`. Scope: single-file quirk substitution.

**Step 2.2.** Record: Before, SSID `103c:8e60` selects
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED`. After, it selects
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED`. The path is codec probe
on that PCI ID.

**Step 2.3.** Record: Hardware quirk. In this tree both fixups chain to
`ALC287_FIXUP_CS35L41_I2C_2` (`cs35l41_fixup_i2c_two()`, which only
binds the two CS35L41 amps). The new function
`alc245_fixup_cs35l41_mute_micmute()` calls
`alc245_fixup_hp_mute_led_coefbit()` (same COEF `0x0b` speaker mute LED
as before) and then `alc245_fixup_hp_gpio_led()`, which sets mic-mute
polarity and registers a GPIO `0x04` mic-mute LED through
`alc_fixup_hp_gpio_led(codec, action, 0, 0x04)`. Speaker mute behavior
is kept; the mic-mute classdev is added. `cs35l41_fixup_i2c_two()` does
not touch GPIO.

**Step 2.4.** Record: The change is one identifier, and the destination
fixup is already used in this file for HP Envy 16 (`103c:8be5`).
Regression surface is the shared SSID: GPIO bit `0x04` becomes an output
and toggles with mic mute on the untested 16-bh0xxx as well. That is the
usual HP ALC245 mic-mute wiring, and the speaker-mute path is unchanged.
No new API, no locking, no cross-subsystem edit. After the switch,
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED` has no remaining quirk user in
this file; leaving that table entry in place is harmless.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on the quirk line names the candidate
change itself. The buggy assignment was introduced by `73ff3916d803f`
(Zhang Heng, 2026-03-27, “change quirk for HP OmniBook 7 Laptop
16-bh0xxx”), which replaced `ALC287_FIXUP_CS35L41_I2C_2` with
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED` so the speaker mute LED would work
(bugzilla 221214). That commit is an ancestor of tag `v7.3.6`. The SSID
itself first appeared in `29951021367f3` (Stefan Binding, 2025-03-22) as
an “HP Trekker” CS35L41 entry, also an ancestor of `v7.3.6`.

**Step 3.2.** Record: No Fixes: tag. The incomplete LED setup comes from
`73ff3916d803f`, which is in this tree. `git log -S '0x8e60'` on this
file shows only that change and this mic-mute change afterward. No
intermediate fix for the mic LED.

**Step 3.3.** Record: `ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED` and
`alc245_fixup_cs35l41_mute_micmute()` were added by `40ce3ee67f232`
(2026-11-23, HP ENVY 16 `103c:8be5`). That commit is an ancestor of
`v7.3.6`, so the fixup this patch points at is already in the 7.3.6
baseline. Standalone; not a numbered series.

**Step 3.4.** Record: Derin Eryilmaz has this one change under
`sound/hda`. Takashi Iwai applied it. Zhang Heng wrote the earlier mute-
only quirk for the same SSID.

**Step 3.5.** Record: No prerequisite commit beyond symbols already in
`v7.3.6`. Upstream `44a441dbb431` is not an ancestor of `v7.3.6`
(`merge-base --is-ancestor` exit 1). The `v7.3.6` line is still
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED`.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c 44a441dbb431` found https://patch.msgid
.link/20261210174324.153032-1-derineryilmaz0@gmail.com. `b4 dig -a`
lists v2 as the matched series. Lore search also shows v1
(`20261209162558.858772-1-derineryilmaz0@gmail.com`, subject without
“16-bg0xxx”). Takashi’s v1 reply (`87qzfp8q5k.wl-tiwai@suse.de`) says
only that the mailer broke the diff and asks for a resend. The diff text
is the same one-line quirk swap. v2 was applied (`87wlph6lvu.wl-
tiwai@suse.de`: “Applied now. Thanks.”). No NAK and no technical
objection. An automated review note asked whether the now-unused
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED` entry should be deleted; the
applied patch leaves it.

**Step 4.2.** Record: To Takashi Iwai; Cc Jaroslav Kysela, linux-sound,
linux-kernel. The subsystem maintainer applied it.

**Step 4.3.** Record: No separate bug tracker link. The report is the
author’s device: missing sysfs LED, LED never lights, confirmed fixed on
that laptop. The earlier speaker-mute bug for the shared SSID is
bugzilla 221214, fixed by `73ff3916d803f` (that commit carried `Cc:
stable` and `Tested-by: Artem S. Tashkinov`).

**Step 4.4.** Record: v1 and v2 are the same functional change. No
companion patches.

**Step 4.5.** Record: A lore.kernel.org/stable search for this subject
finds no thread. No stable nomination and no recorded rejection.

## Phase 5: Code semantics

**Step 5.1.** Record: No function body is edited. The changed data is
`alc269_fixup_tbl[]`. The selected callback becomes
`alc245_fixup_cs35l41_mute_micmute()`.

**Step 5.2.** Record: `alc269_fixup_tbl` is passed to
`snd_hda_pick_fixup()` from the ALC269 codec probe path in `alc269.c`
(around the call at line 9733). That runs when the HDA codec is probed,
which is every boot of a machine with this PCI SSID. It is not a syscall
hot path.

**Step 5.3.** Record: `alc245_fixup_cs35l41_mute_micmute()` calls
`alc245_fixup_hp_mute_led_coefbit()` and `alc245_fixup_hp_gpio_led()`.
The fixup entry chains to `cs35l41_fixup_i2c_two()` →
`comp_generic_fixup()` for the amps. GPIO setup goes through
`alc_fixup_hp_gpio_led()` → `alc_setup_gpio()` and
`snd_hda_gen_add_micmute_led_cdev()`.

**Step 5.4.** Record: Reachable on boot for PCI `103c:8e60`. Users of
the OmniBook X 16-bg0xxx (and the 16-bh0xxx that shares the ID) hit it.
An unprivileged user does not trigger it separately from plugging in or
booting that hardware.

**Step 5.5.** Record: The same
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED` entry is already bound to
HP Envy 16 `103c:8be5` in `v7.3.6`. No second copy of the `8e60` bug
remains in this file.

## Phase 6: This tree

Local tree: `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
Makefile is `VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. Tag
`v7.3.6` is “Linux 7.3.6” (2026-11-23).

**Step 6.1.** Record: The bug is in this tree. At
`v7.3.6:sound/hda/codecs/realtek/alc269.c:7901` the quirk is still
`ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED`.
`alc245_fixup_cs35l41_mute_micmute()` in that tag is the same two-call
function as HEAD. The mute-only behavior has been in the 7.3 baseline
since `73ff3916d803f`.

**Step 6.2.** Record: Minor context fuzz against the upstream diff. In
`v7.3.6` the neighbors are “HP Agusta” for `8e3b` and there is no
`HDA_CODEC_QUIRK(0x103c, 0x84ee)` immediately above `8e60`. The replaced
line is byte-for-byte the old side of the patch, and the new fixup name
exists, so the backport is a one-line substitution.

**Step 6.3.** Record: `git log --grep=8e60 --
sound/hda/codecs/realtek/alc269.c` shows only `73ff3916d803f` and this
mic-mute change. No other fix for the missing mic LED is in the 7.3.6
baseline.

## Phase 7: Subsystem

**Step 7.1.** Record: Sound subsystem, Realtek HDA codec quirks.
Criticality: PERIPHERAL (one PCI subsystem ID), but it is a user-visible
hardware defect on shipping HP laptops.

**Step 7.2.** Record: `alc269.c` is actively receiving quirk updates
(many 2026 HP/ASUS/Lenovo LED and model quirks on this file). The quirk
mechanism itself is long-standing.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific. Machines whose HDA codec reports
PCI SSID `103c:8e60`: HP OmniBook X 16-bg0xxx and HP OmniBook 7
16-bh0xxx.

**Step 8.2.** Record: Every boot/probe of that SSID. Common for owners
of these laptops, absent for everyone else. Not an unprivileged-user
security trigger.

**Step 8.3.** Record: Failure mode is a dead microphone mute LED and no
LED class device. Severity MEDIUM: real, confirmed, user-visible
hardware bug. It does not oops, corrupt data, or hang.
`Documentation/process/stable-kernel-rules.rst` in this tree lists a
hardware quirk as a problem stable accepts.

**Step 8.4.** Record: Benefit is high for owners of this SSID (the LED
starts working; speaker mute LED programming stays). Risk is low: one
line, existing fixup, speaker-mute path preserved. Residual risk is GPIO
`0x04` on the untested 16-bh0xxx that shares the SSID; the maintainer
applied the patch with that caveat in the message.

## Phase 9: Synthesis

**Step 9.1.** For: confirmed missing mic-mute LED; one-line switch to a
fixup already in `v7.3.6`; speaker mute COEF setup and CS35L41 amp chain
preserved; same pattern already used for another HP machine in this
file; ALSA maintainer applied v2; the bug-introducing quirk is in this
tree and was itself a stable-tagged LED fix. Against: shared SSID was
not retested on the 16-bh0xxx; the defect is an LED, not a crash; the
old fixup enum becomes unused. Unresolved: no stable-list thread; no
second-machine test of GPIO `0x04`.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Author verified the LED on the
   OmniBook X; the new callback is a superset of the old one; Takashi
   Iwai applied it.
2. Fixes a real bug that affects users? PASS. Mic-mute LED never lights
   on this SSID.
3. Important issue? PASS as a hardware quirk (the category named in this
   tree’s stable rules). Severity of the symptom itself is MEDIUM.
4. Small and contained? PASS. One line, one table entry.
5. No new features or APIs? PASS. Reuses an existing fixup id.
6. Can apply to the local tree? PASS. The old line and the new fixup
   both exist in `v7.3.6`; only surrounding context differs from the
   upstream diff.

**Step 9.3.** Record: Audio codec hardware quirk for an existing driver.
That is an accepted stable exception.

**Step 9.4.** The 7.3.6 baseline has the incomplete quirk, the
replacement fixup, and the same amp chain. Backporting turns on the mic-
mute LED without changing speaker mute or amplifier setup.

Verification:
- [Phase 1] Parsed upstream `44a441dbb431`: author Derin Eryilmaz,
  applier Takashi Iwai, Link to the v2 msgid; no Fixes/Reported-by/Cc
  stable.
- [Phase 2] Diff is one `SND_PCI_QUIRK` line for `103c:8e60`. Read
  `alc245_fixup_cs35l41_mute_micmute()` (calls coef mute then GPIO mic-
  mute), both fixup table entries (same `chain_id`
  `ALC287_FIXUP_CS35L41_I2C_2`), `alc245_fixup_hp_gpio_led()` (mask `0`,
  micmute `0x04`), and `cs35l41_fixup_i2c_two()` (amp bind only).
- [Phase 3] `73ff3916d803f` introduced `MUTE_LED` for this SSID and is
  an ancestor of `v7.3.6`. `40ce3ee67f232` added `MUTE_MICMUTE_LED` and
  is an ancestor of `v7.3.6`. `29951021367f3` added the SSID and is an
  ancestor of `v7.3.6`.
- [Phase 3] `git merge-base --is-ancestor 44a441dbb431 HEAD` exit 1.
  `v7.3.6` still has `ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED` at line 7901.
- [Phase 4] `b4 dig -c 44a441dbb431` → v2 lore thread. `b4 dig -a` shows
  v2. `b4 dig -w`: Iwai, Kysela, linux-sound, linux-kernel. Mbox:
  Takashi applied v2; v1 reply was a mailer reject only.
- [Phase 4] Stable search for the subject: no matching thread. WebFetch
  to lore returned 403; curl and `b4` were used instead.
- [Phase 5] `snd_hda_pick_fixup(codec, alc269_fixup_models,
  alc269_fixup_tbl, alc269_fixups)` in the ALC269 probe function.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  7.3.6. `v7.3.6` function body matches HEAD. Neighboring quirk lines
  differ from the upstream diff context.
- [Phase 8] Failure mode from the commit message and the code: missing
  mic-mute LED classdev, LED stays off. Severity MEDIUM, category
  hardware quirk.
- UNVERIFIED: Behavior of GPIO `0x04` on the 16-bh0xxx was not tested by
  the author and cannot be checked from this tree.

**YES**

 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 9f42aa1361071..3c691304bc9fe 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8119,7 +8119,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e43, "HP Laptop 15-fd2xxx", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
 	HDA_CODEC_QUIRK(0x103c, 0x84ee, "HP Pavilion AiO 24", ALC225_FIXUP_HP_AIO_SPK),
-	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED),
+	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e75, "HP Trekker G7JC", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

