Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875400;
	b=kSHThkQQJVgomHmOI7cT93NaCOk3raG+NaUhfL7G8D5OxVVPXG5vcBX2cONVQzojg7UJ
	 gYSa/Ip09TOcZscTRQ6nau4Osmg1+BhGoVHbbfKUwXZX2NRgJc8Nx5uySFUtBjzRuStDZ
	 mv4oJHRgOLpXs6BYlORmi0A3lpv8wLY/aQsUghRu1N1X5gwGOVbdewI9vZ1wGQKFMUpub
	 PDlM/Y2kw8nVHnCyXTOgGVcYTUX7qRYMhz3VQRtX7fI6ld31Xw0chHsN+O8DMUXhcywsa
	 1hDj6Y390jhx0dNfHSucK07uMhU/RNiskZ8r3BMt71qmUiZy1BCLoCHKjCM46lEKR0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875400;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=NnrMLB75lLFC7Cd1bk1Km29zWLiOFnThq4XddchK85I=;
	b=vaRdsyoWV2nBXzcALFLpTwfU7lUHCHzN90riRTWuKqhLHCw6QiRKGnaqC7JZaw5rSDvt
	 DKciOsAnKWFGLNppZpsUS8rVn42XsuM8h3IeRqB/xcoGu4HFJXzDiSj6ydst3tGVP/Vdz
	 a5f7D3ypiXdkSi7OOi6lON7zHgx+N/hhmBEd67JZTAA4I4VqItE2U9638rfEKk0XXZrbT
	 m7REEfxbKb0rOA4v5Ua7xhPtzZ1aBH+FnPsqW+tbKeqg/MJ6fqHSQt9bV+5WL31P4splW
	 LsX9VIEdQqtMyXEIH+6NZzPG/t3+r6ZiYR3yCAu5onjUBq3hGqMr6xLHrJkKAu6eF/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MABSemXl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A529606BA70;
	Mon, 21 Dec 2026 17:50:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MABSemXl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AAA01F000D9;
	Mon, 21 Dec 2026 17:49:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875400;
	bh=NnrMLB75lLFC7Cd1bk1Km29zWLiOFnThq4XddchK85I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MABSemXl5f0HWK6RxwXMV8gt62R6XsXTtmODxfUwe6sfozQ+OUJv/EFwaV0a8oqaI
	 29UmD+cMvNTtKRkQkPwX2u64RNMB/yYLgFx3zy2Gxybt53V3dEIrYzNyS7Oe8/LcN4
	 QK0irn1LgoV7Aq4gs2bs5yq1Jcyww++vz9BhBc8l+IXinv2jH67dckVlejIktjMNWf
	 P+98PZuxaAf60/JLfSPQQPUmMYC0lPtpbtjB/sI3NSnhXldzfYyKl/h+hCsoHR+lIm
	 0IipJkJLq8LWnwv6tvX+DX+jW9QNrVZJkJ7jPOJc6nQ8dT6wyYAI2qEr8OMeI6e6Ct
	 h/B4nQjwm8gpg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Fix mute LEDs on HP 255 G10 Notebook PC
Date: Mon, 21 Dec 2026 12:08:34 -0500
Message-ID: <20261221171316.1184659-1199-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit 6d26ab8551001ce0e6b9f8e916c4847226e76234 ]

The HP 255 15.6 G10 (ALC236, subsystem 103c:8b2f) needs the
ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO quirk for its mute LEDs, like
the 15-fc0xxx (8dc9).

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222044
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261207073444.127420-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The HP 255 15.6 G10 (PCI subsystem `103c:8b2f`) already has a Realtek
ALC236 quirk in this 7.3.6 tree, but it only drives the speaker mute
LED. The mic-mute LED stays dark. This commit points that one ID at an
existing quirk that keeps the speaker-mute coefficient behavior and also
programs the GPIO mic-mute LED. The reporter tested that exact change on
this board.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ALSA: hda/realtek] [Fix] [mute LEDs on the HP 255
G10 by switching SSID `103c:8b2f` to
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO`].

**Step 1.2.** Tags on the upstream commit
`6d26ab8551001ce0e6b9f8e916c4847226e76234`:

- Link: https://bugzilla.kernel.org/show_bug.cgi?id=222044
- Signed-off-by: Zhang Heng \<zhangheng@kylinos.cn\>
- Link:
  https://patch.msgid.link/20261207073444.127420-1-zhangheng@kylinos.cn
- Signed-off-by: Takashi Iwai \<tiwai@suse.de\> (sound maintainer; he
  applied it)

No `Fixes:`, no `Reported-by:`, no `Cc: stable`, no `Tested-by` in the
commit text. The bugzilla thread is the report and the test record.
Absence of a stable tag is expected for this review.

**Step 1.3.** Record: The HP 255 15.6 G10 (ALC236, `103c:8b2f`) needs
the same mute-LED quirk as the HP 15-fc0xxx (`103c:8dc9`). Symptom is
mute LEDs that do not follow mute state. The author treats the root
cause as the wrong existing quirk, not a new fixup. No kernel version
range is stated in the message.

**Step 1.4.** Record: This is a direct bug fix, not a hidden one. The
subject says "Fix", and the body names the wrong quirk and the
replacement.

## Phase 2: Diff analysis

**Step 2.1.** Record: `sound/hda/codecs/realtek/alc269.c`, 1 insertion,
1 deletion. One entry in `alc269_fixup_tbl[]`. Single-file, surgical
quirk-table change.

**Step 2.2.** Record: Before, SSID `103c:8b2f` selects
`ALC236_FIXUP_HP_MUTE_LED_COEFBIT2`, which only programs coefficient
index `0x07` bit 0 as the speaker mute LED. After, it selects
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO`. That function still calls
`alc236_fixup_hp_mute_led_coefbit2()`, then sets `micmute_led_polarity =
1` and calls `alc_fixup_hp_gpio_led(codec, action, 0x00, 0x01)`.
Affected path is codec probe fixup selection for this one PCI ID. The
neighboring HP 250 G10 entry (`103c:8b34`) is left on `COEFBIT2`.

**Step 2.3.** Record: [Hardware quirk] The speaker mute LED was already
wired through the coefficient bit. The mic-mute LED is GPIO 0, active-
low, and was never configured, so `/sys/class/leds/` had `hda::mute` and
no `hda::micmute`.

**Step 2.4.** Record: Obviously correct and minimal. It reuses a fixup
that is already used for `103c:8dc9` and several other HP ALC236 boards.
Speaker-mute behavior is preserved because the new fixup calls the old
one. Regression risk is limited to this SSID. A wrong GPIO could disturb
another pin on this board; the reporter checked polarity on the hardware
and it was not inverted.

## Phase 3: Git history

**Step 3.1.** Record: The `103c:8b2f` / `COEFBIT2` line was added by
`b944aa9d86d5f` ("ALSA: hda/realtek: Enable Mute LED on HP 255 G10",
Matus Malych, 2023-11-14) in `sound/pci/hda/patch_realtek.c`, with `Cc:
stable`. It is an ancestor of `v7.3.6` and of HEAD. Blame on the pre-fix
line attributes the current file location to the Realtek codec split
`aeeb85f26c3bb` (2025-07-11), also an ancestor of `v7.3.6`. The wrong-
quirk behavior has been in this series since the 2023 enablement.

**Step 3.2.** Record: No `Fixes:` tag. The 2023 commit is the entry this
patch corrects. It enabled the speaker mute LED only. It did not claim
to cover the mic-mute LED.

**Step 3.3.** Record: Recent history of `alc269.c` is other per-model
quirks. `git log -S '0x8b2f'` between `v7.3.6` and HEAD shows no other
change to this ID. The parent of the fix still has
`ALC236_FIXUP_HP_MUTE_LED_COEFBIT2`. Standalone, not part of a numbered
series.

**Step 3.4.** Record: Zhang Heng has a run of ALSA Realtek quirk fixes
in this file (HP, Lenovo, ASUS). Takashi Iwai applied this one. The
original 2023 quirk author, Matus Malych, was on the patch's recipient
list.

**Step 3.5.** Record: No prerequisite commit.
`ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO` already exists at `v7.3.6` and
calls `alc236_fixup_hp_mute_led_coefbit2()` plus
`alc_fixup_hp_gpio_led()`. The patch can apply by itself.

## Phase 4: Mailing list and bug report

**Step 4.1.** Record: `b4 dig` matched a single v1,
https://patch.msgid.link/20261207073444.127420-1-zhangheng@kylinos.cn
(2026-12-07). Takashi Iwai replied the same day: "Applied now. Thanks."
No NAK, no requested changes, no stable nomination in the thread.
WebFetch of lore.kernel.org returned HTTP 403; the thread was read from
the `b4` mbox instead.

**Step 4.2.** Record: Recipients were Zhang Heng, `tiwai@suse.com`,
`matus@malych.org`, `sboglione@gmail.com`, and `linux-
sound@vger.kernel.org`. The subsystem maintainer applied it.

**Step 4.3.** Record: Bug 222044 started as an HP 15-fc0xxx
(`103c:8dc9`) mute/mic-mute LED report. Comment 19 (2026-12-01) is a
second machine, board 8B2F / `103c:8b2f`: `hda::mute` exists,
`hda::micmute` does not, GPIO is unconfigured, and driving GPIO 0 low
lights the mic LED. Comment 21 (2026-12-07) tests attachment
`222044-8b2f.patch` on kernel 7.3.8 with only `alc269` rebuilt: after
the patch, `hda::micmute` exists, unmuted is brightness 0 / LED off,
muted is brightness 1 / LED on, and reboot preserves that state.
Importance P3. One confirmed machine, with a before/after test.

**Step 4.4.** Record: Not a multi-patch series. The earlier `8dc9`
change is already in this tree; this commit only retargets `8b2f`.

**Step 4.5.** Record: lore.kernel.org stable search could not be fetched
(HTTP 403). Nothing in the saved thread says the patch was rejected for
stable.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: The only modified symbol is the
`alc269_fixup_tbl[]` entry. The behavior change is inside the already-
present `alc236_fixup_hp_mute_led_micmute_gpio()`.

**Step 5.2.** Record: `alc269_probe()` calls `snd_hda_pick_fixup()` with
`alc269_fixup_tbl`. That runs when the Realtek HDA codec driver probes
the device, which is every boot on this laptop. Not a general syscall
path.

**Step 5.3.** Record: The selected fixup calls
`alc236_fixup_hp_mute_led_coefbit2()` (coefficient mute LED, index
`0x07`, mask 1) and `alc_fixup_hp_gpio_led()` (GPIO mask `0x00`,
direction/data bit `0x01`), and sets `micmute_led_polarity = 1`.

**Step 5.4.** Record: Reachable on machines whose HDA codec probe
matches PCI subsystem `103c:8b2f`. A user of that laptop hits it at
boot. Other machines do not match this table slot.

**Step 5.5.** Record: The same GPIO fixup is already bound to
`103c:8dc9` (15-fc0xxx) and other HP ALC236 IDs in this file.
`103c:8b34` (HP 250 G10) stays on `COEFBIT2`; this patch does not
generalize to it.

## Phase 6: This tree

**Step 6.1.** Record: `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`. Makefile is `VERSION = 7`, `PATCHLEVEL =
3`, `SUBLEVEL = 6`. At tag `v7.3.6`, `sound/hda/codecs/realtek/alc269.c`
line 7729 is:

`SND_PCI_QUIRK(0x103c, 0x8b2f, "HP 255 15.6 inch G10 Notebook PC",
ALC236_FIXUP_HP_MUTE_LED_COEFBIT2)`

The bug is in this tree. The 2023 commit that introduced it is an
ancestor of `v7.3.6`.

**Step 6.2.** Record: Clean apply. The `v7.3.6` neighbors are the same
lines the patch uses as context (`0x8b0f` above, `0x8b34` below). The
GPIO fixup function body at `v7.3.6` matches current HEAD.

**Step 6.3.** Record: No other fix for `103c:8b2f` is in this tree. The
pre-change line is still `COEFBIT2`.

## Phase 7: Subsystem

**Step 7.1.** Record: [sound / HD-audio Realtek codec] [PERIPHERAL]. One
laptop model. The driver itself is widely used; the change is not.

**Step 7.2.** Record: `alc269.c` is actively receiving quirk fixes. The
table and the GPIO fixup are long-standing, not new infrastructure.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and model-specific. Users of the
HP 255 15.6 G10 with subsystem `103c:8b2f`.

**Step 8.2.** Record: Every boot of that laptop. Mute and mic-mute keys
work; the mic-mute LED does not. Not a privilege or security boundary.

**Step 8.3.** Record: Mic-mute LED never lights and no `hda::micmute`
LED class device is registered. Speaker mute LED already works. Severity
is a real hardware defect on that model, not a crash, hang, or data
corruption. Stable rules list a hardware quirk as a bug that bothers
users.

**Step 8.4.** Record: Benefit is high for owners of this laptop (LED
works, verified on hardware) and zero for everyone else. Risk is very
low: one table line, existing function, speaker-mute path kept,
maintainer applied it, reporter confirmed polarity.

## Phase 9: Synthesis

**Step 9.1.** For: real user report; tested before and after on
`103c:8b2f`; one-line switch to an existing quirk; speaker-mute behavior
retained; maintainer applied it; buggy entry and replacement fixup are
both in this 7.3.6 tree; context matches, so it applies cleanly.

Against: not a crash or security bug; only one confirmed model; the
bugzilla title is about a different board (`8dc9`), and the `8b2f`
evidence is later comments in that bug. That does not weaken the
hardware test in comments 19 and 21.

Unresolved: stable-list search page was not readable (lore returned
403). `b4` did retrieve the linux-sound thread.

**Step 9.2.** Stable-rules checklist:

1. Obviously correct and tested? PASS. One existing quirk swapped for
   another; reporter verified LED polarity; maintainer applied it.
2. Fixes a real bug that affects users? PASS. Mic-mute LED dead on the
   HP 255 G10.
3. Important issue? PASS as a hardware quirk (stable rules explicitly
   include hardware quirks). Not a crash or corruption.
4. Small and contained? PASS. One line, one SSID.
5. No new features or APIs? PASS. No new fixup, ID, or userspace API.
6. Can apply to this tree? PASS. The `COEFBIT2` entry and
   `ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO` are both in `v7.3.6`, with
   matching context.

**Step 9.3.** Record: Audio codec quirk for an existing driver and an
existing fixup. This is the hardware-quirk exception.

**Step 9.4.** Backport it to this tree. The wrong quirk has been here
since 2023, the replacement is already implemented and used by the
sibling HP model, and the change does not alter any other machine.

Verification:

- [Phase 1] Upstream commit `6d26ab8551001` message matches the subject,
  bugzilla link, and Takashi Iwai sign-off. No `Fixes:` or `Cc: stable`
  tag.
- [Phase 2] Diff is one line in `alc269_fixup_tbl[]`:
  `ALC236_FIXUP_HP_MUTE_LED_COEFBIT2` to
  `ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO` for `103c:8b2f`.
- [Phase 2] `alc236_fixup_hp_mute_led_micmute_gpio()` sets
  `micmute_led_polarity = 1`, calls
  `alc236_fixup_hp_mute_led_coefbit2()`, then
  `alc_fixup_hp_gpio_led(..., 0x00, 0x01)`.
- [Phase 3] `b944aa9d86d5f` added the `COEFBIT2` entry in 2023; `git
  merge-base --is-ancestor` shows it is in `v7.3.6` and HEAD. Split
  commit `aeeb85f26c3bb` is also in `v7.3.6`.
- [Phase 3] `git log -S '0x8b2f'` from `v7.3.6` to HEAD shows no other
  edit of this ID. Parent of the fix still has `COEFBIT2`.
- [Phase 4] `b4 dig -c 6d26ab8551001`: single v1, applied by Takashi
  Iwai. `b4 dig -w`: maintainer and linux-sound were recipients. `b4 dig
  -a`: no v2.
- [Phase 4] Bugzilla 222044 comment 19 describes `103c:8b2f` with no
  mic-mute LED; comment 21 confirms the patch fixes it and polarity is
  not inverted.
- [Phase 4] UNVERIFIED: lore.kernel.org stable search (WebFetch HTTP
  403). Thread content came from the `b4` mbox, not from the web page.
- [Phase 5] `snd_hda_pick_fixup(..., alc269_fixup_tbl, ...)` is called
  from `alc269_probe()`.
- [Phase 6] `git describe HEAD` is `v7.3.6-9106-gd1461b6bd0c5b`.
  Makefile is 7.3.6. At `v7.3.6` the `8b2f` line is `COEFBIT2`, and the
  GPIO fixup function is identical to HEAD. Surrounding quirks `8b0f`
  and `8b34` match the patch context.

**YES**

 sound/hda/codecs/realtek/alc269.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index c2c4e3bfb1412..5cce6302cafe9 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7938,7 +7938,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8ad2, "HP EliteBook 860 16 inch G9 Notebook PC", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8ad8, "HP 800 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8b0f, "HP Elite mt645 G7 Mobile Thin Client U81", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
-	SND_PCI_QUIRK(0x103c, 0x8b2f, "HP 255 15.6 inch G10 Notebook PC", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
+	SND_PCI_QUIRK(0x103c, 0x8b2f, "HP 255 15.6 inch G10 Notebook PC", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x8b34, "HP 250 15.6 inch G10 Notebook PC", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x8b3a, "HP Envy 15", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8b3f, "HP mt440 Mobile Thin Client U91", ALC236_FIXUP_HP_GPIO_LED),
-- 
2.53.0

