Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875438;
	b=5AUA4Sc7xZeHhJA/LX30Iip11V6+58vmFV8boRWwt8Y8+pZ29z/n5vLRxqGQbCU0K19l
	 6dfK8DtA4AUp++Jo/+VGljECXobUv3gHGkqO+1yYwFAd77SeuwU9s4ER3a7O57T21O6N7
	 JnR0VNzcCfaOERWL7KLv8HogsMxjgY+P+r2yxkIAVPhF+ITFfKOyao8yy+RIP4qgTBWHb
	 W2LQi7kIiVTk9TPQ97RXhXK58pLaqPePorEYq3TqBBrecJN8TxgKoChdT13ObcHMR5EdU
	 NqpUD27CstCYejsPOor1ZFTY/ugF37E9M7u3qWDUUcUQxwEZQ/NEEJvztjkmjq8aScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1Kv9fMTNknQKScQKk1sSNAamVQuOysK8eY60KWnPSkE=;
	b=pLDHoqxVZrVDub6wZ+NXGMP+561XyiVuNL26MuhLVb7ebEAyxEz1HJbRrmngW/Z+ThFa
	 miQ319iH9eg80DJoW+ZDiNE625FR7kkwZBGyXt8thNXABK8Gdp2WhWhkjtcJcCm7e4pWc
	 kz3YRrNuYNWlV3kI85PXZX5ZKmZbGEkhH+08VRitVKvFHAPYgPS0nCMe3ZCdTG/mqnkRk
	 ZrEEWHOawxlykJOzcm4qZxSyab03A+ih1wruYXPqyUU/rZUEUKofXmVyBbLQIc823w9TR
	 z7gqKfpysyMKAdstNTdVHcOZoLSOvBJqUcIKzRhlnwczE14Oe7rqefm3Eeov1CiIP9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+pKvC4Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF51860DBC60;
	Mon, 21 Dec 2026 17:50:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+pKvC4Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0BE31F000D9;
	Mon, 21 Dec 2026 17:50:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875438;
	bh=1Kv9fMTNknQKScQKk1sSNAamVQuOysK8eY60KWnPSkE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W+pKvC4QFIqDW5AS5Vj0+LmV/vEYuPiw34rOeU7BjUHY9OS8OdqnuIssGuHTsN+TU
	 CY5B9/TJ9i70zgnT9eD/jL4RjUhCW3Zp5I5PLZOl5+CUirGLTQIzrEL2mz/ENH6A/D
	 eBefHujCKviGmGTINDM6Quot+bfqgZLayFZUj0DHbbm3AI66XgM2iHiVSDmDG0E3Yg
	 7pEYybb7DXkD1MZazpajv67HcKf72wJVbzut4Ynk+bAzESpZIwbwCxtA2nLc2k00ZU
	 BmdNhp+G60qqw61n5eXATmyY9Q6ROs26IRbF+6nYQ0Py18n7ufpRWMfm+78K1j4GPh
	 +PwgXiW09fVaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Roman Popov <ptrnt@ntdv.me>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add quirk for HP ProBook 455 G8 mute LED
Date: Mon, 21 Dec 2026 12:08:56 -0500
Message-ID: <20261221171316.1184659-1221-sashal@kernel.org>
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

From: Roman Popov <ptrnt@ntdv.me>

[ Upstream commit e30e5c4df9f941079acbb8e1450c0b607cb8c507 ]

The F5/F8 mute-LED keycap indicators do not light up on this model
(SSID 103c:8a91) because it is missing from the
ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF quirk table, even though sibling
ProBook/EliteBook models (G6 through G11) already use it.

Signed-off-by: Roman Popov <ptrnt@ntdv.me>
Link: https://patch.msgid.link/20261209141402.46797-1-ptrnt@ntdv.me
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The HP ProBook 455 G8 mute and mic-mute keycap LEDs stay dark because
PCI subsystem ID `103c:8a91` is missing from the Realtek quirk table.
This tree is Linux 7.3.6 (`v7.3.6`, 23 Nov 2026). The existing
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF` fixup is already in that
release, and the one-line table entry applies between the neighboring
`0x8a78` and `0x8aa0` entries.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ALSA hda/realtek] [Add] [one `SND_PCI_QUIRK` so
HP ProBook 455 G8 (`103c:8a91`) uses
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF`].

**Step 1.2.** Record: No `Fixes:`, `Reported-by:`, `Tested-by:`,
`Reviewed-by:`, `Acked-by:`, or `Cc: stable`. Tags that are part of the
patch itself:
- `Signed-off-by: Roman Popov <ptrnt@ntdv.me>` (author)
- `Link: https://patch.msgid.link/20261209141402.46797-1-ptrnt@ntdv.me`
- `Signed-off-by: Takashi Iwai <tiwai@suse.de>` (ALSA maintainer, who
  committed upstream `e30e5c4df9f941079acbb8e1450c0b607cb8c507` on 9 Dec
  2026)

**Step 1.3.** Record: On this laptop the F5/F8 mute-LED keycaps never
light. The author attributes that to the missing SSID. No stack trace,
oops, or version range is given. Upstream is not an ancestor of
`v7.3.6`.

**Step 1.4.** Record: This is not a disguised fix. The subject is an
explicit hardware-quirk addition.

## Phase 2: Diff analysis

**Step 2.1.** Record: `sound/hda/codecs/realtek/alc269.c`, +1 line,
inside `alc269_fixup_tbl[]`. Single-file quirk entry. No function body
changes.

**Step 2.2.** Record: Before, SSID `103c:8a91` does not match
`alc269_fixup_tbl[]`, so probe falls through to the HP vendor entry
`ALC269_FIXUP_HP_MUTE_LED` (DMI `HP_Mute_LED_%d_%x` only). After,
`snd_hda_pick_fixup()` matches this PCI SSID and selects
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF`. That runs only at codec pre-
probe on this machine. `snd_hda_pick_fixup()` returns immediately once
`fixup_id` is set, so the vendor fallback is not also applied.

**Step 2.3.** Record: [Hardware quirk] The fixup, already implemented as
`alc236_fixup_hp_mute_led_micmute_vref()`, drives the speaker mute LED
from coefficient `0x34` bit 5 and the mic-mute LED by VREF on nid
`0x1a`. The new line only points this SSID at that existing action.

**Step 2.4.** Record: The change is one table row using an existing
enum. It cannot affect any other PCI ID. Same-generation ProBook 440/450
G8 entries in this file use `ALC236_FIXUP_HP_GPIO_LED` instead, while
ProBook 455 G10 (`103c:8b65`), the G6/G7 ProBooks, and the G11
ProBook/EliteBook entries use this VREF fixup. The 455 G8 author chose
the VREF fixup used by the 455 line. A wrong LED method would affect
only this SSID, whose LEDs already do not work. Takashi Iwai applied the
v1 patch the same day.

## Phase 3: Git history

**Step 3.1.** Record: There is no buggy line to blame. The gap is a
missing row. `ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF` was introduced by
`75b62ab65d271` (16 Apr 2021, “fix mute/micmute LEDs for HP ProBook 445
G7”), and that commit is an ancestor of `v7.3.6`. The surrounding
`0x8a78` / `0x8aa0` rows are already in `v7.3.6`.

**Step 3.2.** Record: No `Fixes:` tag. The missing entry was never added
for this 2021-era laptop. Not applicable beyond that.

**Step 3.3.** Record: Recent history of `alc269.c` is a long series of
independent one-line laptop quirks. This patch is standalone. Its
submitted context is exactly the `0x8a76`–`0x8aa8` block, which is
unchanged in `v7.3.6`.

**Step 3.4.** Record: Roman Popov has this one change in this file.
Takashi Iwai is the HD-audio maintainer and both reviewed and committed
it.

**Step 3.5.** Record: No prerequisite commit. The enum, the function,
and the fixup-table slot all exist in `v7.3.6`. `git grep` of `v7.3.6`
shows no `103c:8a91` quirk in this driver.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` found a single revision, v1, at
https://patch.msgid.link/20261209141402.46797-1-ptrnt@ntdv.me (9 Dec
2026). Takashi Iwai replied “Applied now. Thanks.” No NAK, no requested
changes, no stable nomination in the thread.

**Step 4.2.** Record: Recipients were `linux-sound@vger.kernel.org`,
Jaroslav Kysela, Takashi Iwai, and `linux-kernel@vger.kernel.org`. The
subsystem maintainer applied it.

**Step 4.3.** Record: There is no separate bugzilla or syzbot report.
The report is the author’s description of dead F5/F8 LEDs on SSID
`103c:8a91`. The thread does not include a separate `Tested-by`.

**Step 4.4.** Record: Not a series. One patch, one file, one line.

**Step 4.5.** Record: A subject search on `lore.kernel.org/stable` for
“HP ProBook 455 G8” returned no messages.

## Phase 5: Code semantics

**Step 5.1.** Record: No function was added or edited. The only modified
object is `alc269_fixup_tbl[]`. The selected callback is
`alc236_fixup_hp_mute_led_micmute_vref()`.

**Step 5.2.** Record: `alc269_probe()` calls `snd_hda_pick_fixup()` with
`alc269_fixup_tbl`, then `snd_hda_apply_fixup(...,
HDA_FIXUP_ACT_PRE_PROBE)`. That runs when the Realtek HDA codec is
probed, which is normal boot on this laptop.

**Step 5.3.** Record: The callback calls
`alc236_fixup_hp_mute_led_coefbit()` (mute LED classdev, coefficient
`0x34` bit 5) and `alc236_fixup_hp_micmute_led_vref()`
(`cap_mute_led_nid = 0x1a`, mic-mute LED classdev, `led_power_filter`).

**Step 5.4.** Record: Reachable only for PCI subsystem ID `103c:8a91`
during codec probe. Users of that ProBook hit it on every boot. It is
not a general syscall path.

**Step 5.5.** Record: The same fixup is already bound to many HP SSIDs
in this file, including ProBook 430/440 G6, 435/445 G7, ProBook 455 G10,
and several G11 models. The pattern is the standard mute-LED quirk, not
a new mechanism.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`; `Makefile` is `VERSION 7, PATCHLEVEL 3,
SUBLEVEL 6`. On tag `v7.3.6`, `sound/hda/codecs/realtek/alc269.c`
exists, `ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF` is implemented, and
`103c:8a91` is absent. The behavior this commit fixes is present in this
tree.

**Step 6.2.** Record: Clean apply. In `v7.3.6` the lines for `0x8a78`
(HP Dev One) and `0x8aa0` (ProBook 440 G9) are adjacent at lines
7717–7718, which is the insertion point in the submitted patch. The
fixup function body matches upstream.

**Step 6.3.** Record: No other quirk for `103c:8a91` exists under
`sound/` on `v7.3.6`. Nothing else in this driver already covers that
SSID.

## Phase 7: Subsystem

**Step 7.1.** Record: [sound / HD-audio Realtek codec] [IMPORTANT for
owners of this laptop, peripheral for everyone else].

**Step 7.2.** Record: `alc269.c` is actively maintained; the recent
history is mostly per-model LED and pin quirks. The fixup itself has
been in tree since 2021.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and machine-specific. Only HP
ProBook 455 G8 with subsystem ID `103c:8a91`.

**Step 8.2.** Record: Every boot on that laptop. The LEDs stay off for
the life of the session. An unprivileged user cannot trigger anything
beyond owning the machine. This is not a security boundary bug.

**Step 8.3.** Record: [Mute and mic-mute keycap LEDs do not track mute
state] [Severity LOW as a crash/corruption issue, and explicitly a
hardware quirk in `Documentation/process/stable-kernel-rules.rst`].
Audio playback itself is not what the commit claims to fix.

**Step 8.4.** Record: Benefit is real for owners of this laptop and
matches the usual stable quirk class. Risk is one table row, an existing
callback, and a single SSID. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: dead mute LEDs on a shipping laptop; one line;
existing fixup present since 2021 and present in `v7.3.6`; maintainer
applied it; stable rules list hardware quirks; no other machine is
affected; the patch context matches this tree. Against: no separate
`Tested-by`, and several other G8 ProBooks use the GPIO LED fixup rather
than VREF. That concern stays inside one SSID whose LEDs already fail,
and the 455 G10 entry in this same table uses VREF. Unresolved: the mail
thread does not include a post-patch “LEDs now light” sentence beyond
the author’s report and the maintainer applying it.

**Step 9.2.**
1. Obviously correct and tested: PASS. One existing quirk ID, applied by
   the HD-audio maintainer; the author reported the failure on this
   SSID.
2. Fixes a real bug that affects users: PASS. Keycap mute LEDs do not
   work on this model.
3. Important issue: PASS as a hardware quirk, which stable rules list
   alongside oopses and build errors. It is not a crash or data
   corruption.
4. Small and contained: PASS. One line, one file.
5. No new features or APIs: PASS. No new callback, ioctl, or module
   parameter.
6. Applies to this tree: PASS. Fixup and insertion point are both in
   `v7.3.6`.

**Step 9.3.** Record: Audio codec hardware quirk (`SND_PCI_QUIRK` for an
existing driver and an existing fixup). That category is stable
material.

**Step 9.4.** Backport it to this 7.3.6 tree. The SSID is missing here,
the callback it needs is already here, and the change cannot reach any
other machine.

Verification:
- [Phase 1] Parsed the message: no `Fixes:`/`Reported-by:`/`Tested-by:`;
  author Roman Popov; maintainer SOB Takashi Iwai; link to msgid
  `20261209141402.46797-1-ptrnt@ntdv.me`.
- [Phase 1] Body describes dead F5/F8 LEDs on SSID `103c:8a91`.
- [Phase 2] Upstream `e30e5c4df9f9` and the submitted diff add exactly
  one `SND_PCI_QUIRK(0x103c, 0x8a91, "HP ProBook 455 G8",
  ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF)` in `alc269_fixup_tbl[]`.
- [Phase 2] Read `alc236_fixup_hp_mute_led_micmute_vref()`: coef mute
  LED plus VREF mic-mute on nid `0x1a`. Read `snd_hda_pick_fixup()`: a
  PCI SSID hit sets `fixup_id` and later calls return without applying
  the HP vendor fallback.
- [Phase 3] `75b62ab65d271` is an ancestor of `v7.3.6`. `git grep` on
  `v7.3.6` shows the fixup symbol and no `0x8a91` quirk. `git merge-base
  --is-ancestor e30e5c4df9f9 v7.3.6` is false.
- [Phase 3] `git log --oneline --author='Roman Popov' --
  sound/hda/codecs/realtek/alc269.c` shows this change only.
- [Phase 4] `b4 dig -c e30e5c4df9f9`, `-a`, and `-w`: one revision;
  To/Cc include linux-sound, Kysela, and Iwai. mbox reply is “Applied
  now. Thanks.”
- [Phase 4] Stable lore query `b:"HP ProBook 455 G8"` returned no
  entries.
- [Phase 5] Caller is `alc269_probe()` at the `snd_hda_pick_fixup(codec,
  alc269_fixup_models, alc269_fixup_tbl, alc269_fixups)` call, then
  `snd_hda_apply_fixup(..., HDA_FIXUP_ACT_PRE_PROBE)`.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  `7.3.6`. On `v7.3.6`, `0x8a78` and `0x8aa0` are adjacent. The fixup
  function text matches.
- [Phase 6] `git grep 0x89e9 v7.3.6 --
  sound/hda/codecs/realtek/alc269.c` is empty; that later row is outside
  the submitted 3-line context, so it does not block applying this
  patch.
- [Phase 7] File path is the Realtek HDA codec quirk table; recent `git
  log` on that file is other laptop quirks.
- [Phase 8] Failure mode verified from the commit text and from the
  vendor fallback `ALC269_FIXUP_HP_MUTE_LED`, which only honors a DMI
  mute-LED string and does not install the mic-mute VREF hook.
- UNVERIFIED: No independent confirmation in the mail thread that the
  LEDs were observed working after the patch, beyond the author
  reporting the bug and the maintainer applying the quirk.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d88d1a20227b2..9f42aa1361071 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7929,6 +7929,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8a76, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a77, "HP ProBook 450 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a78, "HP Dev One", ALC285_FIXUP_HP_LIMIT_INT_MIC_BOOST),
+	SND_PCI_QUIRK(0x103c, 0x8a91, "HP ProBook 455 G8", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8aa0, "HP ProBook 440 G9 (MB 8A9E)", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8aa3, "HP ProBook 450 G9 (MB 8AA1)", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8aa8, "HP EliteBook 640 G9 (MB 8AA6)", ALC236_FIXUP_HP_GPIO_LED),
-- 
2.53.0

