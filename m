Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874562;
	b=oZl6fW696/pIBZDqaSscDxFXZi0guV+8yA5rtFFEvmTdww1x67NJk1RqJ3ClF3MLTDCN
	 NVSW2Jub+5Z6Yc8UJNO2s2tDP7Vxo3XeT6m5UNOhtQ+AAEyKs58CRjClo9Pl/VcfQFaZg
	 xXHkSJVIyTTl6rP8DEjB4vuKjfvdJI3dGfHKWXGJLtA52R3NNUwsz4Fb1jUzkXCdYVo4Q
	 VaLV3YkdXDQT6GOxBdoRKZ/5N0L5e1gudj/HcEXC8yeTQtlM1Vw1kVSUlIrkewvcRKxuN
	 NqMpi0ZkemGg7eqiCmJhWTIze3vbJmSprgACbCVwLKA5QjevrCOVqv6OdFtsY63Spog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yh+t9QksyBkr5lbUsFJ6i7Z1yIHrxfqQ62x+DxfZq1I=;
	b=kUjSed9fe2BJi4bL+rJf5zDVneyEbFNZiCwGIKSkgIY8/incS76Yi/+xo7/4uJoGvMS8
	 uS0bMPzYt5kljBAD4ikIpF+ULmbcEa5pAppPgoVZfGRMm4BpO1CE3JKEarX2Nt/hQ5xPW
	 D84Vk/kKMngEmSp5rtAmC7j7yZxwPqmCFkt+FJix6euM/bmOq/2CURm8zMkX9epVqwQzI
	 0aHIWMz5890S70K/LTkEAOWNoBmAdWCUQHpBHLoSxXG0zCRneBWt18zPwhBiFOeH9nwVz
	 04PnFxhr5HiaWZFllrItMvVFZ8W3+IepWqGU29c3s3BpQyRTcjyGbLG/7IYRwbv3+3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0K5vXby;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AB5612A723;
	Mon, 21 Dec 2026 17:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l0K5vXby
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2B71F000DE;
	Mon, 21 Dec 2026 17:36:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874562;
	bh=yh+t9QksyBkr5lbUsFJ6i7Z1yIHrxfqQ62x+DxfZq1I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l0K5vXbyZNGEk0UR/8af8d0cIRj07cu9EazjJINlT+frtQrmYVLm4FoewTYf1bB1U
	 h1CgBMq6BEQxjPELFkt7IE98aG3/NFeB5IpJKwDN2c0zTlwyIPrffeivTMJ8aZbCnS
	 imfWFzZKa0lZ5EwtU6jcla4rjXHWCQOrrO+ejp48+W1Ooe+b5WLy5kaqcUYFPVg4GJ
	 jtkVrRBgv32xfKQMTPZSpM2qbYo86WLNSRWe9L2YLzzca/ylA9KqX4j6HQDHmZwtDU
	 qy9UIJv2L5itl1Le5Po0svZ5ab4VXPc+kHCiI9KvsVVUCVf3IE/O0VBopaHwx7pbmw
	 WWahct7rIo+mg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Imtiaz Chowdhury <imtiazc56@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add HP ENVY Laptop 13-ba1xxx quirk
Date: Mon, 21 Dec 2026 12:00:52 -0500
Message-ID: <20261221171316.1184659-737-sashal@kernel.org>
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

From: Imtiaz Chowdhury <imtiazc56@gmail.com>

[ Upstream commit e05347e54ae3dd0f44cf332d7cb4e29e027e170c ]

On the HP ENVY Laptop 13-ba1xxx, the F5 and F8 key's LED were not
working at all.

Add a quirk for subsystem ID 0x8820 so it uses the existing
ALC245_FIXUP_HP_X360_MUTE_LEDS fixup, as done for the 13-ba0xxx.

Tested on HP ENVY Laptop 13-ba1063cl: F5 and F8 LED lights work as
intended. Checked the audio systems both with headphones and no
headphones, and there were no issues.

Signed-off-by: Imtiaz Chowdhury <imtiazc56@gmail.com>
Link: https://patch.msgid.link/20261015232210.35946-1-imtiazc56@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ALSA: hda/realtek: Add HP ENVY Laptop 13-ba1xxx quirk" go into
this tree (v7.3.6)?

Yes. It is a one-line quirk entry that reuses a fixup already in this
tree, and it applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `ALSA: hda/realtek`, verb "Add". It adds a
  quirk entry for subsystem ID 103c:8820 (HP ENVY Laptop 13-ba1xxx).
- **1.2 Tags.**
  - Signed-off-by: Imtiaz Chowdhury (author).
  - Link: patch.msgid.link/20261015232210.35946-1-imtiazc56@gmail.com.
  - Signed-off-by: Takashi Iwai (the ALSA maintainer).
  - There is no Reported-by, Tested-by tag, Fixes or Cc: stable, which
    is expected for this pipeline.
- **1.3 Body.** The mute LED (F5) and mic-mute LED (F8) on this laptop
  "were not working at all". The patch points the model at the existing
  `ALC245_FIXUP_HP_X360_MUTE_LEDS` fixup, which the 13-ba0xxx (the
  previous generation) already uses. The author tested it on a
  13-ba1063cl: the LEDs work, and audio works with and without
  headphones.
- **1.4 Hidden fix?** No. It openly says it is a hardware quirk for
  broken LED behaviour.

## Phase 2: Diff

- **2.1 Scope.** One file, `sound/hda/codecs/realtek/alc269.c`, +1/-0.
  The only change is a new entry in `alc269_fixup_tbl[]`, placed in
  sorted order between 0x881e and 0x8846.
- **2.2 Behaviour change.**
  - Before: SSID 103c:8820 matches no quirk, so no LED handling is set
    up.
  - After: it matches `ALC245_FIXUP_HP_X360_MUTE_LEDS`.
- **2.3 What the fixup does.** It is category (h), a hardware quirk.
  - `alc245_fixup_hp_mute_led_coefbit` drives the mute LED through COEF
    0x0b bits 3:2.
  - It is chained to `ALC245_FIXUP_HP_GPIO_LED`, which drives the mic-
    mute LED through GPIO.
- **2.4 Quality and risk.** The change is plainly correct and minimal.
  It only runs on a machine whose PCI subsystem ID is 103c:8820, so
  other hardware cannot be affected.

## Phase 3: Git history

- **3.1 Blame.** The sibling entry `0x8756 "HP ENVY Laptop 13-ba0xxx"`
  came from commit 793b008cd3951 (in v7.0-rc6). It is an ancestor of
  HEAD, so it is in this tree. The fixup and its function have been in
  the file far longer.
- **3.2 Fixes: tag.** There is none to follow; this is a quirk addition.
- **3.3 File history.** Recent history of the file is a steady flow of
  similar one-line HP, ASUS and Lenovo quirk additions. This commit is
  standalone and not part of a series.
- **3.4 Author.** The author is a first-time contributor. The patch was
  applied by Takashi Iwai, the subsystem maintainer.
- **3.5 Prerequisites.** The only dependency is the
  `ALC245_FIXUP_HP_X360_MUTE_LEDS` enum and its table entry, and both
  are in this tree (lines 4392 and 6966).

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` could not match it. `lei q` found the thread:
  the v1 patch (2026-10-15) and Takashi Iwai's reply of 2026-10-16,
  "Applied to for-next branch. Thanks." There was only one revision and
  no objections.
- **4.2 Reviewers.** The maintainer applied it himself.
- **4.3 Bug report.** None separate from the patch; the author found the
  problem on their own laptop.
- **4.4 Related patches.** None. It is a single standalone patch.
- **4.5 Stable discussion.** None found in the thread.

## Phase 5: Code semantics

- **5.1 Functions.** No function changes, only table data. The fixup it
  uses is `alc245_fixup_hp_mute_led_coefbit`, chained to
  `alc245_fixup_hp_gpio_led`.
- **5.2–5.4 Reachability.** The table is checked when the HDA codec
  probes. The entry only matters on this one laptop model.
- **5.5 Similar entries.** The same fixup is already used by 103c:8756
  (13-ba0xxx), 876e, 888a, 8c21, 8cbc and 8cbd, so it is a well-proven
  fixup for HP ALC245 machines.

## Phase 6: This tree (v7.3.6)

- **6.1 Code present?** Yes. The file, the quirk table, the fixup and
  the 13-ba0xxx sibling entry all exist. 0x8820 has no entry yet (grep
  count 0).
- **6.2 Will it apply?** `git apply --check` succeeds, with a -70 line
  offset and no conflicts.
- **6.3 Already fixed?** No. There is no existing or conflicting entry
  for 0x8820.

## Phase 7: Subsystem

- **7.1** HDA Realtek codec driver. It matters to many laptop users, but
  this change is model-specific.
- **7.2** The file is very active, mostly with quirk additions of
  exactly this kind, which are routinely taken into stable.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Owners of the HP ENVY Laptop 13-ba1xxx (SSID
  103c:8820).
- **8.2 Trigger.** Every boot on that machine: the mute and mic-mute
  LEDs never work.
- **8.3 Severity.** Low to medium. It is a functional hardware defect
  (wrong mute status shown to the user) rather than a crash.
- **8.4 Risk vs benefit.** Benefit: working LEDs for real hardware
  owners. Risk: almost none, since the entry is one line and only
  matches one subsystem ID. The balance clearly favours backporting.

## Phase 9: Decision

- **9.1 For:**
  - It is an explicit exception category (audio codec quirk).
  - It was tested on real hardware.
  - The maintainer applied it.
  - The fixup and the previous-generation entry are already in this
    tree.
  - It applies cleanly.
- **Against:** nothing significant.
- **Unresolved:** nothing material.

**9.2 Stable rules checklist:**

1. Obviously correct and tested: **PASS**. One table entry; the author
   tested it on a 13-ba1063cl.
2. Fixes a real bug: **PASS**. The LEDs do not work on shipping
   hardware.
3. Important issue: **PASS**, because hardware quirks are an explicitly
   accepted category even though this is low severity.
4. Small and contained: **PASS**. One line.
5. No new features or APIs: **PASS**. It reuses an existing fixup.
6. Applies to this tree: **PASS**. Clean apply with an offset.

**9.3 Exception category:** hardware quirk (audio codec quirk table).

**9.4 Verdict:** YES.

## Verification

- [Phase 1] Read the commit message: author SoB, Link:, and Takashi
  Iwai's SoB. No Reported-by or Fixes tag.
- [Phase 2] The diff adds exactly one `SND_PCI_QUIRK(0x103c, 0x8820,
  ...)` line to `alc269_fixup_tbl[]`.
- [Phase 2] Read the fixup definition at alc269.c:6966. It uses
  `alc245_fixup_hp_mute_led_coefbit` (COEF 0x0b mute LED), chained to
  `ALC245_FIXUP_HP_GPIO_LED`.
- [Phase 3] git blame on line 7594: the 13-ba0xxx entry is from
  793b008cd3951. `git describe --contains` gives v7.0-rc6~30^2~14, and
  `merge-base --is-ancestor` confirms it is in HEAD.
- [Phase 3] `git log -15` on the file shows only unrelated quirk
  additions; no prerequisites.
- [Phase 4] `b4 dig` found no match. `lei q` found the patch and the
  maintainer's "Applied to for-next branch" reply, with no objections
  and a single revision.
- [Phase 5] grep found 6 other users of `ALC245_FIXUP_HP_X360_MUTE_LEDS`
  in the table.
- [Phase 6] `git describe HEAD` = v7.3.6 and the Makefile says 7.3.6.
  grep shows no existing 0x8820 entry. `git apply --check` succeeds
  (hunk at 7626, offset -70).
- UNVERIFIED: I could not identify the upstream mainline SHA in the
  local `master`, which is older (7.2-era). This does not affect the
  verdict.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 6497bcefa6506..11ff703ab5711 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7726,6 +7726,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8812, "HP Spectre x360 15-eb1xxx", ALC285_FIXUP_HP_SPECTRE_X360_EB1),
 	SND_PCI_QUIRK(0x103c, 0x881d, "HP 250 G8 Notebook PC", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x881e, "HP Laptop 15s-du3xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
+	SND_PCI_QUIRK(0x103c, 0x8820, "HP ENVY Laptop 13-ba1xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8846, "HP EliteBook 850 G8 Notebook PC", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8847, "HP EliteBook x360 830 G8 Notebook PC", ALC285_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x884b, "HP EliteBook 840 Aero G8 Notebook PC", ALC285_FIXUP_HP_GPIO_LED),
-- 
2.53.0

