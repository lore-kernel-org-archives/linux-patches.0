Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874479;
	b=C6rcXoOmxxZSmueIMuXncnF3K4EXK04PjRx/arK3glzW4gGJriNo1YhpWLVJtb+QTQEE
	 SWzxggdtyPC+T6KEqtw5VXqO2YHdKwKCJZLaN6pZynnOdg4fm0HHqBJELCC3M0eq0bcMs
	 IM/0fyr016mLzI4tAJNrUZ8O9wTgRSmab+0RMWuefezcnoJl98EzZhH2oS08gV2L2wJ7B
	 ppBAVp8gduenZq9OcIgXNE+NyZly4Lo7UQJ7eCiPaR3pnzP7kA2ADD01mAttVVeHcnZU5
	 ESaeAiT1sxZk1RkUDkcbQ7eG+IQplwAMNBaXK6cZF/4jW2TkA/PnpvyF6YITOLjBTGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874479;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1odoVhd9ELlZ3J+IrEd1jn39gs2tUTU3r3lek17dO2U=;
	b=RcqU4miaThc4RUub8YFY5MQELQQwG8sUwXC9Ze1Fwp/I09EIH+uxQ4BFCKoXfyFmvQM8
	 04ddKAWGj3P2GzvlIWT10b6PC05XEr8tmFmHzoaMSaVyhwoJpIF3adcixzoRSlhYJSDrT
	 uiQDelmOdxySApzIFAGnl6neXfDYssJGmVQuRgUbiFGDFL5zfDDeBtyMaa3huX+h9CLv7
	 JElHyoycymZ5dWACW39MhVjLunfBVPF3hpo0w4uZBqnJGNgeExtE9SY+2+Hp1bzIZ0mli
	 2cC6q/bMWmdrTTqllAqvhTzeR0LH5lHN4goNS8IE6EH8/YjlB/EU4WyGaqrCjlnrCyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHbWpOP3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BA6E606F3A5;
	Mon, 21 Dec 2026 17:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHbWpOP3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07E761F000D9;
	Mon, 21 Dec 2026 17:34:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874479;
	bh=1odoVhd9ELlZ3J+IrEd1jn39gs2tUTU3r3lek17dO2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VHbWpOP3Msg5oK9y1NGm2HPx9DZOXWvIs6ypa/yd0XsxffpCv3pSKKfIzaDKa4Gzq
	 hTfxK/QVQaJH/DNu+uh1CEkQQsGH2HHuS+7QzOQeF8+/Jmxtv4TgC5ThI1BzaVUnDI
	 fK627YRtjDvSUn40yumpBP+xyXnzUeL+Dw2T6Wyvi1U99zK6QeEulZcIYTgld3+idg
	 NdvlxkqepljtOAy/ue+7h4wNMgftHvPLwIujH2hYxujc0s51phkyEHQfZWyK+BYkEm
	 5LStCOuCMTYWFUmPc36EDaTyrOZMI04nj0gv1G1bLvRpf8ltU5tnGAOjGYkGuQWRFE
	 OUIMWcxe+8TmQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Philip van der Matten <kernel@reeltoreel.nl>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Add mute LED quirk for HP OmniBook 5 16-ag1xxx
Date: Mon, 21 Dec 2026 12:00:04 -0500
Message-ID: <20261221171316.1184659-689-sashal@kernel.org>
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

From: Philip van der Matten <kernel@reeltoreel.nl>

[ Upstream commit 44223fae126a4bdc39fed9d4462d3da2ed0eb2e4 ]

The HP OmniBook 5 Laptop 16-ag1xxx (board 8DF4, ALC245, subsystem ID
103c:8df4) has no quirk entry, so the speaker mute LED (F5) and the
mic mute LED (F8) are not driven.

ALC245_FIXUP_HP_X360_MUTE_LEDS matches the hardware: the mute LED is
controlled by COEF 0x0b bits 3:2 and the mic mute LED by GPIO 0x04.

Tested on kernel 7.3.5 with "options snd-hda-intel model=,103c:8756",
which selects the same fixup: both LEDs work. This patch itself has
not been build-tested.

The register layout was found and this patch was prepared with the help
of an AI assistant (Claude); the LEDs were verified on the machine by
the submitter.

Signed-off-by: Philip van der Matten <kernel@reeltoreel.nl>
Link: https://patch.msgid.link/20261128163641.135876-1-kernel@reeltoreel.nl
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mute and microphone LEDs on the HP OmniBook 5 16-ag1xxx stay dark
because this 7.3.6 tree has no quirk for subsystem ID `103c:8df4`. The
patch adds one line that selects an existing fixup, and that fixup is
already in this tree.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ALSA: hda/realtek] [Add] [mute LED quirk for HP
OmniBook 5 16-ag1xxx]. The verb is an ID-table addition, which for this
driver is a hardware quirk.

**Step 1.2.** Tags present:
- `Signed-off-by: Philip van der Matten <kernel@reeltoreel.nl>` (author)
- `Link:
  https://patch.msgid.link/20261128163641.135876-1-kernel@reeltoreel.nl`
- `Signed-off-by: Takashi Iwai <tiwai@suse.de>` (ALSA maintainer, who
  committed it upstream)
- No `Fixes:`, no `Reported-by:`, no `Tested-by:` from a second person,
  no `Reviewed-by:`, no `Cc: stable`. Absence of `Fixes:` and `Cc:
  stable` is expected for this review and is not a reason to reject.

**Step 1.3.** Record: On the OmniBook 5 Laptop 16-ag1xxx (board 8DF4,
ALC245, PCI subsystem `103c:8df4`) the speaker mute LED (F5) and the mic
mute LED (F8) are never driven, because `alc269_fixup_tbl[]` has no
entry. The author says `ALC245_FIXUP_HP_X360_MUTE_LEDS` matches the
hardware: mute LED on COEF `0x0b` bits 3:2, mic mute LED on GPIO `0x04`.
They verified both LEDs on kernel 7.3.5 by forcing that same fixup with
`options snd-hda-intel model=,103c:8756`. They state the patch itself
was not build-tested. The register map was found with an AI assistant;
the submitter checked the LEDs on the machine. No stack trace, no crash,
no version range beyond the 7.3.5 test.

**Step 1.4.** Record: This is not a hidden bug fix. It is an explicit
hardware-quirk entry for a laptop whose mute LEDs do not work.

## Phase 2: Diff analysis

**Step 2.1.** Record: `sound/hda/codecs/realtek/alc269.c`, +1 line, in
`alc269_fixup_tbl[]`. Single-file, one-line quirk. Upstream commit
`44223fae126a` has the same stat.

**Step 2.2.** Record: Before, PCI SSID `103c:8df4` misses every specific
entry and falls through. After, that SSID selects
`ALC245_FIXUP_HP_X360_MUTE_LEDS`. The path is codec probe, not an error
path.

**Step 2.3.** Record: Hardware quirk. The existing fixup, already in
this tree, does what the message claims:

```7172:7177:sound/hda/codecs/realtek/alc269.c
        [ALC245_FIXUP_HP_X360_MUTE_LEDS] = {
                .type = HDA_FIXUP_FUNC,
                .v.func = alc245_fixup_hp_mute_led_coefbit,
                .chained = true,
                .chain_id = ALC245_FIXUP_HP_GPIO_LED
        },
```

`alc245_fixup_hp_mute_led_coefbit()` sets coefficient index `0x0b`, mask
`3 << 2` (bits 3:2). The chained `alc245_fixup_hp_gpio_led()` calls
`alc_fixup_hp_gpio_led(codec, action, 0, 0x04)`, and that helper treats
the last argument as the mic-mute GPIO mask. SSID `103c:8756` ("HP ENVY
Laptop 13-ba0xxx") already maps to this same fixup, so the module option
the author used selects this function. A closely related product, HP
Pavilion Laptop 16-ag0xxx (`103c:8cbc`), already uses it too.

**Step 2.4.** Record: The change is obviously correct for a one-SSID
quirk: it only names an existing enum in an existing sorted table,
between `0x8df1` and `0x8df7`. It does not change behavior for any other
machine. Regression risk is limited to this laptop if the fixup were
wrong; the author checked both LEDs on that machine with this fixup. A
one-line use of an existing symbol does not need a separate build test
to be safe to compile.

## Phase 3: Git history

**Step 3.1.** Record: In tag `v7.3.6` the file and the table exist, and
`0x8df4` is absent. Neighbors `0x8df1` and `0x8df7` are present, so the
insertion point is already there. `ALC245_FIXUP_HP_X360_MUTE_LEDS` is
present (definition and several users, including `0x8756` and `0x8cbc`).
The string first appears in this file's history in the Realtek codec
split `aeeb85f26c3bb`, then in the ENVY 13-ba0xxx quirk `793b008cd3951`.
The 16-ag0xxx entry was added by `7d1051ad68df` (2026-05-15).

**Step 3.2.** Record: No `Fixes:` tag. Nothing to follow. The missing
entry is an omission for a new board ID, not a regression from a single
earlier commit.

**Step 3.3.** Record: Recent history of this file in `v7.3.6` is a long
series of the same kind of one-line HP/Realtek LED and pin quirks. This
commit is standalone, not "patch X/Y".

**Step 3.4.** Record: No earlier commits by Philip van der Matten under
`sound/hda/codecs/realtek/` in `v7.3.6`. Takashi Iwai applied the patch
upstream on 2026-12-01 (`44223fae126a`). He is the subsystem maintainer.

**Step 3.5.** Record: No prerequisite commit.
`ALC245_FIXUP_HP_X360_MUTE_LEDS`, `alc245_fixup_hp_mute_led_coefbit()`,
and `alc245_fixup_hp_gpio_led()` are all in `v7.3.6`. The patch can be
applied on its own. `44223fae126a` is not an ancestor of `v7.3.6` (tag
date 2026-11-23, commit date 2026-12-01).

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` matched patch-id
`9de3ae35e9ee6d9df4b467cc814645c28bc524cf` to
https://patch.msgid.link/20261128163641.135876-1-kernel@reeltoreel.nl.
Only v1. The saved thread has two messages: the patch, and Takashi
Iwai's reply "Applied now. Thanks." (2026-12-01). No NAK, no requested
changes, no stable nomination in the thread.

**Step 4.2.** Record: Original recipients were `tiwai@suse.com`,
`perex@perex.cz`, `linux-sound@vger.kernel.org`, and `linux-
kernel@vger.kernel.org`. The maintainer who applies ALSA patches was the
To: address and applied it.

**Step 4.3.** Record: No separate bug tracker, syzbot report, or
`Reported-by`. The submitter is the user who hit the dead LEDs and
verified the fixup on the laptop.

**Step 4.4.** Record: Single patch, not a series. No dependent patches.

**Step 4.5.** Record: UNVERIFIED whether `stable@` discussed it.
`WebFetch` and `curl` to lore.kernel.org both returned 403. The patch
thread itself does not mention stable.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: No function body changes. The only modified object
is the static table `alc269_fixup_tbl[]`.

**Step 5.2.** Record: `alc269_probe()` passes that table to
`snd_hda_pick_fixup()`. `alc269_probe` is the codec `probe` callback. It
runs when the Realtek ALC269-family driver binds, which is normal boot
for this laptop. `snd_hda_pick_fixup()` returns immediately if a fixup
is already chosen, then matches PCI subsystem ID. The later vendor table
is only consulted if nothing matched. Today every HP machine with no
specific entry gets `ALC269_FIXUP_HP_MUTE_LED`, which only attaches a
VREF mute LED when DMI contains `HP_Mute_LED_<pol>_<pin>`. That path
does not program COEF `0x0b` or GPIO `0x04`. Adding the specific entry
selects the coef-plus-GPIO fixup first and stops the vendor fallback for
this SSID only.

**Step 5.3.** Record: The selected fixup calls
`alc245_fixup_hp_mute_led_coefbit()` and then
`alc245_fixup_hp_gpio_led()` → `alc_fixup_hp_gpio_led()` with mute mask
0 and mic-mute mask `0x04`, which registers the LED class devices. No
allocation, no new lock.

**Step 5.4.** Record: Reachable at probe for PCI ID `103c:8df4` when
`CONFIG_SND_HDA_CODEC_ALC269` is enabled (default `y`, depends on
`INPUT`). Not a syscall an unprivileged user invokes directly; it runs
automatically for owners of this laptop.

**Step 5.5.** Record: The same fixup is already bound to several HP
SSIDs in `v7.3.6`, including the previous 16-ag0xxx Pavilion (`0x8cbc`)
and the ENVY ID the author used as the model alias (`0x8756`). No second
`0x8df4` entry exists in `v7.3.6`.

## Phase 6: This tree

**Step 6.1.** Record: Checked-out tree is Linux 7.3.6 (`Makefile`
`VERSION=7`, `PATCHLEVEL=3`, `SUBLEVEL=6`; `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`; tag `v7.3.6` is `1a0388846138`,
2026-11-23). `sound/hda/codecs/realtek/alc269.c` exists at `v7.3.6`. The
fixup exists. The SSID `0x8df4` does not. The author tested on 7.3.5,
which is this series. The missing LEDs are present on this tree.

**Step 6.2.** Record: Clean apply. Context lines in the submitted diff
(`0x8da8`, `0x8dc9`, `0x8dd7`, `0x8de8`, `0x8df0`, `0x8df1`, `0x8df7`,
`0x8e0d`, `0x8e2c`) are all in `v7.3.6`. No rework.

**Step 6.3.** Record: `git grep 0x8df4 v7.3.6 --
sound/hda/codecs/realtek/alc269.c` finds nothing. No earlier fix for
this board is in this tree. `44223fae126a` is not an ancestor of
`v7.3.6`.

## Phase 7: Subsystem

**Step 7.1.** Record: ALSA HD-audio, Realtek codec driver. Important for
users of that hardware, peripheral for everyone else.
`CONFIG_SND_HDA_CODEC_ALC269` defaults to `y`.

**Step 7.2.** Record: The quirk table is actively maintained. The last
15 commits on this file in `v7.3.6` are almost all laptop-specific LED
and pin quirks.

## Phase 8: Impact and risk

**Step 8.1.** Record: One laptop model, HP OmniBook 5 16-ag1xxx,
subsystem `103c:8df4`, and only when the Realtek ALC269 codec driver is
built.

**Step 8.2.** Record: Trigger is driver probe on that SSID, so every
boot of that laptop. Not an unprivileged-user security trigger. The
failure is deterministic, not a race.

**Step 8.3.** Record: Speaker mute LED and mic mute LED stay off.
Severity is a real hardware-function bug, not a panic, hang, or data
corruption. Stable rules list a hardware quirk as a class of fix that is
accepted. It does not meet the crash/security bar, and it does meet the
quirk bar.

**Step 8.4.** Record: Benefit is those two LEDs working on that laptop,
using a fixup already shipped and already used by sibling HP models.
Risk is one line, one SSID, no API change, no locking change. The ratio
favors taking it.

## Phase 9: Synthesis

Evidence for backporting:
- One-line `SND_PCI_QUIRK` for an existing fixup, which stable rules and
  this driver's history treat as a hardware quirk.
- The fixup's coefficient and GPIO programming match the commit message,
  and that code is already in 7.3.6.
- The author verified both LEDs on a 7.3.5 kernel by selecting this
  exact fixup.
- Takashi Iwai applied it with no review objections.
- The insertion point and every symbol exist in `v7.3.6`; the SSID does
  not.

Evidence against:
- Not a crash, leak, or security bug. Impact is indicator LEDs on one
  new laptop.
- The patch file itself was not compiled by the author before
  submission.
- No second reporter and no `Cc: stable` in the thread.

Those do not outweigh the quirk. The uncompiled patch cannot fail to
build here: it only adds a use of `ALC245_FIXUP_HP_X360_MUTE_LEDS`,
which `v7.3.6` already defines. Nothing else in the file has to change.

Stable-rules checklist:
1. Obviously correct and tested? PASS. Existing fixup, maintainer
   applied it, LEDs verified on the machine via the SSID alias that
   selects this fixup.
2. Fixes a real bug that affects users? PASS. Mute and mic-mute LEDs are
   not driven on this laptop.
3. Important issue? PASS as a hardware quirk (the rules name that
   category explicitly). Not a crash or security fix.
4. Small and contained? PASS. One line, one file.
5. No new features or APIs? PASS. No new fixup, no new UAPI.
6. Can apply to this tree? PASS. Table, neighbors, and fixup are in
   `v7.3.6`; `0x8df4` is not.

Exception category: audio codec hardware quirk for an existing driver.

Verification:
- [Phase 1] Parsed the message from `git show 44223fae126a` and the
  local candidate. Tags are the two `Signed-off-by` lines and the msgid
  `Link`. No `Fixes:`, `Reported-by`, or `Cc: stable`.
- [Phase 2] `git show --stat 44223fae126a`:
  `sound/hda/codecs/realtek/alc269.c` +1. Read
  `ALC245_FIXUP_HP_X360_MUTE_LEDS`, `alc245_fixup_hp_mute_led_coefbit()`
  (coef `0x0b`, mask `3 << 2`), and `alc245_fixup_hp_gpio_led()` →
  `alc_fixup_hp_gpio_led(..., 0, 0x04)`. Confirmed `0x8756` uses the
  same fixup.
- [Phase 3] `git grep` on `v7.3.6`: fixup and neighbors
  `0x8df1`/`0x8df7` present; `0x8df4` absent. `git log --reverse -S
  ALC245_FIXUP_HP_X360_MUTE_LEDS v7.3.6 --
  sound/hda/codecs/realtek/alc269.c` starts at `aeeb85f26c3bb`. `git
  merge-base --is-ancestor 44223fae126a v7.3.6` is false. No commits by
  this author on that path in `v7.3.6`.
- [Phase 4] `b4 dig -c 2c13e1c0998bf -a/-w` and the mbox at
  `/tmp/omnibook-led.mbox`: v1 only; To/Cc includes Takashi and linux-
  sound; reply is "Applied now. Thanks."
- [Phase 4] UNVERIFIED: lore stable search returned HTTP 403.
- [Phase 5] `alc269_probe()` calls `snd_hda_pick_fixup()` on
  `alc269_fixup_tbl`. `snd_hda_pick_fixup()` bails out if a fixup is
  already set, then matches PCI SSID. Vendor fallback
  `ALC269_FIXUP_HP_MUTE_LED` only handles a DMI `HP_Mute_LED_*` VREF
  LED. `CONFIG_SND_HDA_CODEC_ALC269` defaults to `y`.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  `Makefile` is 7.3.6. Tag date 2026-11-23. Diff context IDs `0x8da8`,
  `0x8dc9`, `0x8dd7`, `0x8de8`, `0x8e0d`, `0x8e2c` are in `v7.3.6`.
- [Phase 8] Failure mode is dead mute and mic-mute LEDs on one SSID at
  probe, not an oops.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index fd728ff58075d..883a1afb7863f 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8088,6 +8088,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8def, "HP EliteBook 660 G12", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8df0, "HP EliteBook 630 G12", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8df1, "HP EliteBook 630 G12", ALC236_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x8df4, "HP OmniBook 5 Laptop 16-ag1xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8df7, "HP Z66 G6", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8dfb, "HP EliteBook 6 G1a 14", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8dfc, "HP EliteBook 645 G12", ALC236_FIXUP_HP_GPIO_LED),
-- 
2.53.0

