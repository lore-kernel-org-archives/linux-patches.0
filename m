Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874502;
	b=HhIqg6fjsUmowwU0B/BZ65ScypxwtIZTcKyarDa4Byb3VYfcvZ22hAEfS8y0GycByKZy
	 W/97yIXMCJsBMqNFpM1yJQvuFzd5uxyuo1C7cJOEc9kfj2Kb/YT9WAQ5AUaMJKrJ0/2Mb
	 Pym9TIYYxRqEc3YTvKF5VvVAq4xqPVPpBkRnEx/sVEj8Ql/Cc/tDlHHVr7sh3qi+6LLeA
	 0NhsjMKnzg77cvYhBCtewNCg+yPMugjNtggRARyti8ved/A6htT4/pMpfcPSzqdj1r9Na
	 V4iexYZGDYv2jhwW07t/BUuUAsCnMUEBjRZbvKr3XnHoK6DhRaEDaNL2HTcHmDJp60g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7mf6zMStvySXPxR7uO1zBMLhYcLmr4feyr3+IIEFNLY=;
	b=EvMp1ntCwUFQ5P7hcSmycUrGR5dwyu2obfnNcpWq47fpVoiuXFnhC9Rjzqddd7NpUgRe
	 lDKZX46bL2a/boOF78cjCnzYvx1E+loI8uFspJRpZkPRWrULeMcNQ5pI9u57Yb19BX2qc
	 +ehrhfMIJDscSCe5aYdiNQ6X6f5lqTaymP3YSUIxmokUyDVTyOY8JZ9oTOZSUX9ROT+49
	 SmQo4VNbj0SijtIAnD46fljO8+GN4/nNscQFxlICY4tDlAbH3SAIOQrM4lRbBuwSU9OXS
	 T+aG/l6eECE4lxOtyHcXUgkWMrsSmjhn01Sq9akcWtGRSVs+XoXtg+MB+00ZIPYil/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rby4LkdC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F1A60AA82A;
	Mon, 21 Dec 2026 17:35:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rby4LkdC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9856D1F000D9;
	Mon, 21 Dec 2026 17:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874502;
	bh=7mf6zMStvySXPxR7uO1zBMLhYcLmr4feyr3+IIEFNLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rby4LkdCFX8woYaunnCwl3akyAKfsVWCmj7pK1+fvV5mr0Mds6xEnjtR2TIbKyz9a
	 KbjKdFbjloaiiNbH2RGcbyr/ABWAQVi8CfRsT4r+PhSsP9s08hfOV2f9B107HxVwyb
	 qLnLJV05TzFqejXYNO8CW8QYQ8W7DY1i2LROoLqHV/KZJv2U++S7F9tfTG00F+RQpV
	 uttPvchxG87D4W8r1HfDnladYiTKPZO12B+oroj/8mB6TZ/Jv5C598lFaqc9hdz2YS
	 6Qt1e/V+Z4CVse3oGtY/1Rf0kLARIKKO83CzkAggeVM9dnVsjVdr1lgyXGaRHZxd3w
	 KLFn8OiQ3roXA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexander Selishchev <alexanderselishchev@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add mute LED quirk for HP Pavilion 14-dv0xxx
Date: Mon, 21 Dec 2026 12:00:19 -0500
Message-ID: <20261221171316.1184659-704-sashal@kernel.org>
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

From: Alexander Selishchev <alexanderselishchev@gmail.com>

[ Upstream commit 8e7597b1fdca4ebb8cd95d840b83070c6b65f4d0 ]

Add a SND_PCI_QUIRK entry for HP Pavilion 14-dv0xxx (PCI SSID
103c:87c9) with ALC287_FIXUP_HP_GPIO_LED to enable the mute LED.

Signed-off-by: Alexander Selishchev <alexanderselishchev@gmail.com>
Link: https://patch.msgid.link/20261128215544.7127-1-alexanderselishchev@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mute LED on the HP Pavilion 14-dv0xxx stays off because PCI
subsystem ID `103c:87c9` is missing from the Realtek quirk table. This
tree is Linux 7.3.6, and that table, the `ALC287_FIXUP_HP_GPIO_LED`
fixup, and the neighboring HP entries are already present. One new table
line is enough.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ALSA: hda/realtek] [Add] [mute LED quirk for HP
Pavilion 14-dv0xxx, PCI SSID `103c:87c9`, fixup
`ALC287_FIXUP_HP_GPIO_LED`].

**Step 1.2:** Record:
- No `Fixes:` tag (expected for this review).
- No `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or `Cc:
  stable`.
- `Link: https://patch.msgid.link/20261128215544.7127-1-
  alexanderselishchev@gmail.com`
- `Signed-off-by: Alexander Selishchev <alexanderselishchev@gmail.com>`
- `Signed-off-by: Takashi Iwai <tiwai@suse.de>` (ALSA maintainer,
  applied the patch)

**Step 1.3:** Record: The Pavilion 14-dv0xxx mute LED is not wired up.
The failure is a dark mute LED, not a crash. The root cause is a missing
quirk entry. No kernel version is named in the message. The author
explains the fix (bind that SSID to the existing GPIO LED fixup). The
on-hardware test note is in the mailing-list copy, below the `---` line,
so it is not in the committed message.

**Step 1.4:** Record: This is a hardware quirk, not a disguised cleanup.
The subject matches the diff.

## Phase 2: Diff analysis

**Step 2.1:** Record: `sound/hda/codecs/realtek/alc269.c`, +1 line,
inside `alc269_fixup_tbl[]`. Single-file, one-line quirk addition.

**Step 2.2:** Record: Before, `103c:87c8` is followed directly by
`103c:87cb` / `103c:87cc`, all three using `ALC287_FIXUP_HP_GPIO_LED`.
After, `103c:87c9` ("HP Pavilion 14-dv0xxx") is inserted with that same
fixup. This runs at codec probe when the PCI subsystem ID matches. Other
IDs are unchanged.

**Step 2.3:** Record: Hardware quirk. `SND_PCI_QUIRK` matches vendor and
device with `subdevice_mask` `0xffff` (`include/sound/core.h`).
`alc269_probe()` calls `snd_hda_pick_fixup()` on `alc269_fixup_tbl`
first. `snd_hda_pick_fixup()` returns immediately once `codec->fixup_id`
is set, so this exact SSID wins over the later vendor-wide HP entry
`ALC269_FIXUP_HP_MUTE_LED`. That vendor fallback only programs a VREF
mute LED when a DMI string `HP_Mute_LED_%d_%x` names a pin in
`0x0a`–`0x0f`. This model uses GPIO bit `0x10`:
`alc287_fixup_hp_gpio_led()` calls `alc_fixup_hp_gpio_led(codec, action,
0x10, 0)`. There is no `SND_PCI_QUIRK_MASK(0x103c, ...)` in this file,
so no earlier mask swallows `0x87c9`. The same GPIO fixup is already
used for the adjacent Pavilion IDs and for `103c:8987` ("HP Pavilion
14-dv1001TU").

**Step 2.4:** Record: Obviously correct and minimal. It does not add a
fixup function, pin table, or API. The only machines affected are those
with PCI SSID `103c:87c9`. The fixup is not chained and does not
retarget pins, so playback paths stay on the generic parser. Regression
risk is limited to that one SSID, and the submitter tested mute-LED
toggling on that hardware.

## Phase 3: Git history

**Step 3.1:** Record: At tag `v7.3.6`, `0x87c8` is at line 7608 and
`0x87cb` at line 7609; `0x87c9` is absent. `ALC287_FIXUP_HP_GPIO_LED` is
present (enum, fixup entry, and `alc287_fixup_hp_gpio_led()`). Those
lines were brought into this file by `aeeb85f26c3bb` ("ALSA: hda: Split
Realtek HD-audio codec driver", Takashi Iwai, 2025-07-09). The missing
SSID is the bug, and it is still missing on the 7.3.6 base.

**Step 3.2:** Record: No `Fixes:` tag. Not applicable. The behavior
being corrected is the lack of an entry, not a single bad commit.

**Step 3.3:** Record: Recent history of `alc269.c` is a long series of
one-line HP/ASUS/Lenovo mute-LED quirks using existing fixups. This
change is standalone. No prerequisite patch is named, and none is
required: the fixup and the insertion point already exist at `v7.3.6`.

**Step 3.4:** Record: Alexander Selishchev has this one commit under
`sound/hda/codecs/realtek/alc269.c`. Takashi Iwai, the subsystem
maintainer, applied it.

**Step 3.5:** Record: No dependency on a new helper. `ALC287` is already
a bound codec ID (`HDA_CODEC_ID(0x10ec0287, "ALC287")`). The patch can
apply on its own.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` matched upstream
`8e7597b1fdca4ebb8cd95d840b83070c6b65f4d0` to patch-id
`441bed9b55892c9e00bdbefff0447c22bf99b0e5`.
- v2: https://patch.msgid.link/20261128215544.7127-1-
  alexanderselishchev@gmail.com (2026-11-29)
- v1 is cited from v2: https://lore.kernel.org/all/20261128211455.6085-
  1-alexanderselishchev@gmail.com
- v2 changelog: only adds the missing `Signed-off-by` requested in
  review. The diff is unchanged (same patch-id).
- Below the cut: "Tested on HP Pavilion Laptop 14-dv0087ur: mute LED
  toggles correctly with the F5/mute key."
- Takashi Iwai replied on 2026-12-01: "Applied now. Thanks." No NAKs or
  code changes requested.

**Step 4.2:** Record: Recipients were Takashi Iwai (`tiwai@suse.de`),
`alsa-devel@alsa-project.org`, and `linux-sound@vger.kernel.org`. The
maintainer applied the patch.

**Step 4.3:** Record: No separate bugzilla or syzbot report. The report
is the patch itself, from the owner of a 14-dv0087ur, with a positive
on-device test.

**Step 4.4:** Record: Single patch, not a series. v1 and v2 are the same
one-line change.

**Step 4.5:** Record: A lore stable search was not readable (HTTP 403).
No stable nomination or rejection was found in the linux-sound thread.
UNVERIFIED whether the stable list discussed it.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: No function body changes. Data added to
`alc269_fixup_tbl`. The runtime path is `alc269_probe()` →
`snd_hda_pick_fixup()` → `alc287_fixup_hp_gpio_led()` →
`alc_fixup_hp_gpio_led()`.

**Step 5.2:** Record: `alc269_fixup_tbl` is used only from
`alc269_probe()` (`alc269.c:9733`). `alc269_probe` is `.probe` of
`alc269_codec_ops` for the ALC215–ALC287 family, including ALC287. That
probe runs when the HDA codec driver binds. After probe, mute toggles
call `gpio_mute_led_set` through the LED class device registered by
`alc_fixup_hp_gpio_led()`.

**Step 5.3:** Record: `alc_fixup_hp_gpio_led()`
(`sound/hda/codecs/realtek/realtek.c`) calls `alc_fixup_gpio()` and, on
`HDA_FIXUP_ACT_PRE_PROBE`, `snd_hda_gen_add_mute_led_cdev()` when the
mute mask is non-zero. The mic-mute mask passed here is 0, so no mic-
mute LED is registered.

**Step 5.4:** Record: Reachable on machines whose HDA codec is driven by
this driver and whose PCI subsystem ID is `103c:87c9`. That is the
Pavilion 14-dv0xxx. It is not a general syscall path. The user-visible
effect is the mute key and the mute control updating the LED.

**Step 5.5:** Record: The same `ALC287_FIXUP_HP_GPIO_LED` entry is
already used for many HP Pavilion SSIDs in this file, including `87c8`,
`87cb`, `87cc`, and `8987` (14-dv1001TU). `0x87c9` appears only in the
new line.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`. Makefile is `VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`. `sound/hda/codecs/realtek/alc269.c` exists at `v7.3.6`.
`git grep 0x87c9 v7.3.6 -- sound/hda/codecs/realtek/alc269.c` finds
nothing. The fixup and the `87c8`/`87cb` neighbors are in that tag. This
tree has the bug.

**Step 6.2:** Record: Clean apply. The insertion context (`87c8`
immediately followed by `87cb`) is the same at `v7.3.6`. No rework.

**Step 6.3:** Record: No other entry for `103c:87c9` in `sound/hda`.
Upstream `8e7597b1fdca4ebb8cd95d840b83070c6b65f4d0` is not an ancestor
of HEAD (`git merge-base --is-ancestor` exit 1). The 7.3.6 base does not
already contain this fix.

## Phase 7: Subsystem

**Step 7.1:** Record: ALSA HDA Realtek codec driver
(`sound/hda/codecs/realtek/`). Criticality: IMPORTANT for users of that
laptop, peripheral for everyone else. Audio still plays; the indicator
does not.

**Step 7.2:** Record: The file is actively receiving one-line quirk
additions. The quirk mechanism itself is long-standing (GPIO LED helpers
predate the 2025 file split).

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and machine-specific. Only HP
Pavilion 14-dv0xxx with PCI SSID `103c:87c9`, confirmed on the
14-dv0087ur.

**Step 8.2:** Record: Every boot of that laptop probes the codec and
misses the GPIO LED setup. Mute-key and mixer mute then leave the LED
unchanged. Not an unprivileged security trigger.

**Step 8.3:** Record: Mute LED does not track mute state. Severity for
stable is the hardware-quirk class in `Documentation/process/stable-
kernel-rules.rst` (a real bug that bothers people; hardware quirks are
explicitly accepted). It is not a panic, leak, or data corruption.

**Step 8.4:** Record: Benefit is high for owners of this laptop and
matches a pattern already shipped for the surrounding HP SSIDs. Risk is
very low: one line, existing fixup, exact SSID match, maintainer-
applied, tested on the hardware. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** Record:
- For: real user-visible hardware bug; existing fixup; one line; tested
  on a 14-dv0087ur; applied by the ALSA maintainer; stable rules list
  hardware quirks; the 7.3.6 tree has the table and the fixup and lacks
  this SSID; context applies cleanly.
- Against: no crash, corruption, or security impact; effect is limited
  to one laptop family. That is the normal scope of an HDA quirk, not a
  reason to exclude it.
- Unresolved: stable-list search returned HTTP 403, so a prior stable
  discussion could not be checked. Nothing in the linux-sound thread
  argues against backporting.

**Step 9.2:** Stable rules checklist:
1. Obviously correct and tested? PASS. One existing-fixup entry;
   submitter tested mute-LED toggle; maintainer applied it.
2. Fixes a real bug that affects users? PASS. Mute LED stays off on this
   Pavilion.
3. Important issue? PASS. Hardware quirk, named in `stable-kernel-
   rules.rst`.
4. Small and contained? PASS. +1 line in one table.
5. No new features or APIs? PASS. No new fixup, sysfs, or module
   parameter.
6. Can apply to this tree? PASS. `v7.3.6` has the file, the fixup, and
   the adjacent entries, and does not have `0x87c9`.

**Step 9.3:** Record: Hardware quirk for an existing driver. This is an
accepted stable exception.

**Step 9.4:** The 7.3.6 tree should get this commit. It turns on the
mute LED for one known laptop by reusing a fixup that adjacent HP
Pavilion IDs already use.

Verification:
- [Phase 1] Parsed subject and tags from the commit message: Link to
  msgid `20261128215544.7127-1-alexanderselishchev@gmail.com`; SOBs from
  Selishchev and Takashi Iwai; no Fixes, Reported-by, or Cc: stable.
- [Phase 2] Diff is one added `SND_PCI_QUIRK(0x103c, 0x87c9, "HP
  Pavilion 14-dv0xxx", ALC287_FIXUP_HP_GPIO_LED)` in `alc269_fixup_tbl`.
- [Phase 2] `include/sound/core.h`: `SND_PCI_QUIRK` uses
  `subdevice_mask` `0xffff`.
- [Phase 2] `snd_hda_pick_fixup()` returns if `fixup_id` is already set;
  the SSID table is consulted before `alc269_fixup_vendor_tbl`.
- [Phase 2] Vendor fallback is `SND_PCI_QUIRK_VENDOR(0x103c, "HP",
  ALC269_FIXUP_HP_MUTE_LED)`, which only handles a DMI
  `HP_Mute_LED_%d_%x` VREF pin.
- [Phase 2] `alc287_fixup_hp_gpio_led()` calls
  `alc_fixup_hp_gpio_led(codec, action, 0x10, 0)`.
- [Phase 2] No `SND_PCI_QUIRK_MASK(0x103c` in `alc269.c`. `0x87c9`
  appears only on the new line.
- [Phase 3] `v7.3.6` grep: fixup present at lines 4326 and 6440;
  `87c8`/`87cb`/`87cc` present; `0x87c9` absent.
- [Phase 3] `git blame` on the current file attributes the GPIO helper
  block to `aeeb85f26c3bb` (2025-07-09 file split). No `Fixes:` tag to
  follow.
- [Phase 3] `git log --oneline -30 -- sound/hda/codecs/realtek/alc269.c`
  shows sibling one-line LED quirks. Author log under that path shows
  only this commit.
- [Phase 5] `alc269_fixup_tbl` referenced only from `alc269_probe()`;
  ops `.probe = alc269_probe`; `HDA_CODEC_ID(0x10ec0287, "ALC287")`
  present.
- [Phase 6] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  `7.3.6`. `git merge-base --is-ancestor
  8e7597b1fdca4ebb8cd95d840b83070c6b65f4d0 HEAD` exit 1. Adjacent lines
  at `v7.3.6` match the hunk context.
- [Phase 4] `b4 dig -c 8e7597b1fdca` found v2 and saved the thread. v2
  states the 14-dv0087ur test. Takashi Iwai: "Applied now."
- [Phase 4] `b4 dig -a` shows v2 (2026-11-29); v2 changelog says v1 only
  lacked `Signed-off-by`. `b4 dig -w` lists tiwai, alsa-devel, linux-
  sound.
- [Phase 4] WebFetch of lore returned 403; curl of the stable search
  also returned 403. Stable-list discussion UNVERIFIED.
- [Phase 7–8] Failure mode confirmed from the fixup code and the
  submitter's test note: mute LED does not toggle until this SSID is
  bound to the GPIO fixup.
- [Phase 9] `Documentation/process/stable-kernel-rules.rst` lines 15–20:
  real bugs that bother people, including a hardware quirk, and patches
  must be obviously correct, tested, and not bigger than 100 lines.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 883a1afb7863f..c2c4e3bfb1412 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7810,6 +7810,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x87b2, "HP Pavilion Gaming Laptop 15-ec1xxx", ALC285_FIXUP_HP_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x87b7, "HP Laptop 14-fq0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x87c8, "HP", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x87c9, "HP Pavilion 14-dv0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cb, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87cc, "HP Pavilion 15-eg0xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x87d3, "HP Laptop 15-gw0xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
-- 
2.53.0

