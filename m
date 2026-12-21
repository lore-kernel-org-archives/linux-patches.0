Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874550;
	b=ViSDmUH7o6K7qoSFZ3KihCLZQglj0R2ZrwVjMSL1B3l1esWDpk2iPe6J9i9nomD7rRtf
	 WMCO5YGsd9sCOj/Kld4EYwv2AtFfb0UcbUpJCBZ44p03e2olGRDF93nSubRpRBz9eDkH/
	 4fEgUWm/yzYQM6OSRLKroPeYo5NnzioY2w1sKJsYYxVtn7EBmkmpYlGYupB6ypaXa5HBY
	 3s4iHcH2xXvNebfqXtO/aUwaGpbNaY+cvRwR52xpV/FPdn8knvwrmq4eHxRkkXOOHhLS1
	 cSxyjhcyhukfE4fZjxrXqeNnZSSnfDFa1ggK8Vun2oxaKek7uPjYTMQzXXBM4j8dpFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874550;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=izkSPbHptSf0QV6LzdQm7tjOtPXs+hkzoT0H1VeyCLc=;
	b=W2GxTX2106NCpegGtW+YdbHoC7yi11vTs65Kx+jRs/fg6IFuJBv9I1G6Uo8ooTxlpY16
	 EjmMQcF8JTDy/942O22/I4nlrZc5Rm3mDFq/BQ2kfTZSBWesnBsiUJwIJoarlqASdG2Fd
	 lLemGe64+SnFRKyMFPpQAGZfIyoF6Rfs0edQQirDnKF8itS/DUfvgHk5PwaRuw+AT/KoT
	 6Dv6XrWEOJxMELw3TDUigdsRgiCfecUb/cMqNeJPAv8m2th3awSNqKy9ZnFs5RTcPBeSw
	 6HujzLKSKmqbgUs7XnJ1YTrOiD4L6q5ct9wypNL3Pj4PzyKsvcdHgXv8wHjHrskPuRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHHZ9sS2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E55A4606A605;
	Mon, 21 Dec 2026 17:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AHHZ9sS2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D13E41F000E8;
	Mon, 21 Dec 2026 17:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874549;
	bh=izkSPbHptSf0QV6LzdQm7tjOtPXs+hkzoT0H1VeyCLc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AHHZ9sS2TTFF7lwTwA7M/axhIMaMpMUCNXFoyJG4KnY/Kal5tqMezQ7XVwMRaJLRX
	 C5d6u5O5uTqHNqYPiXr6uDzHIRhDPZK2MIrXsfiZAzmIywqlrUlzcTvIPDirArOco7
	 +K4HANNCSlm29T0YdmYe3aZyYM2fKbklMjuRUPD00H8F0IxEC2vAQGV1nGqBUoQfDh
	 2IdkjWwFZVQbuL37OPRsuJN7mDIRBsJHYPkp2c1qjtqBOoJlvc5kbrCBnECtXJUyYc
	 neZe11jYr/FLQyMCuEmL7TzaqIopytbk1Vj1OPcDVLy7f5F+y5AepVmt1cU0L7IaM7
	 w6cI/MNkdbpwA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Giovanni Maria Mazzone <giovannimariamazzone@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add quirk for HP 15s-eq3xxx mute LED
Date: Mon, 21 Dec 2026 12:00:45 -0500
Message-ID: <20261221171316.1184659-730-sashal@kernel.org>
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

From: Giovanni Maria Mazzone <giovannimariamazzone@gmail.com>

[ Upstream commit 2533eecf592c2d7434170bf9669a4270fd594ae2 ]

The HP Laptop 15s-eq3xxx (SSID 103c:89fc) uses the Realtek ALC236
codec. Its speaker mute LED is driven by COEF index 0x07 bit 0, which
is exactly what the existing ALC236_FIXUP_HP_MUTE_LED_COEFBIT2 quirk
implements. The sibling models 15s-eq1xxx (103c:8706) and 15s-eq2xxx
(103c:887a) already carry this quirk, but the eq3xxx SSID was never
added, so the LED never follows the mute state.

Add the missing SSID to the quirk table.

Signed-off-by: Giovanni Maria Mazzone <giovannimariamazzone@gmail.com>
Link: https://patch.msgid.link/20261016174627.362872-1-giovannimariamazzone@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line HDA codec quirk that adds the HP 15s-eq3xxx (SSID
103c:89fc) to an existing mute-LED fixup. Everything it needs is already
in the 7.3.6 tree and it applies cleanly, so it should go to stable.

## Phase 1: Commit message
- **1.1 Subject:** `ALSA: hda/realtek:`, verb "Add quirk". It adds the
  missing SSID for the HP 15s-eq3xxx so its mute LED works.
- **1.2 Tags:** Author SoB (Giovanni Maria Mazzone); `Link:` to
  patch.msgid.link; maintainer SoB (Takashi Iwai). There is no Fixes:,
  Reported-by:, Tested-by: or Cc: stable, which is expected for a
  candidate.
- **1.3 Body:** The 15s-eq3xxx uses an ALC236 codec. Its speaker mute
  LED is driven by COEF 0x07 bit 0, which is what
  `ALC236_FIXUP_HP_MUTE_LED_COEFBIT2` already does. The sibling eq1xxx
  (103c:8706) and eq2xxx (103c:887a) already have the quirk. Without it,
  the LED never follows the mute state.
- **1.4 Hidden fix:** None. This is a plain hardware quirk in the "audio
  codec quirk" exception category.

## Phase 2: Diff
- **2.1:** One line added to `alc269_fixup_tbl[]` in
  `sound/hda/codecs/realtek/alc269.c`. No functions change.
- **2.2:** Before, 103c:89fc matched nothing, so no mute-LED classdev
  was registered. After, the PRE_PROBE fixup sets `mute_led_coef` (idx
  0x07, mask 1, on 1, off 0) and calls
  `snd_hda_gen_add_mute_led_cdev()`.
- **2.3:** Category (h), hardware quirk table entry.
- **2.4:** Obviously correct. The SSID-match code is not touched, so
  only this one machine is affected. The entry sits out of numeric order
  (between 0x887a and 0x887c), but `hda_quirk_lookup_id()` and
  `snd_hda_pick_fixup()` search the table linearly, so the order only
  matters for style. 0x89fc appears nowhere else in `sound/`, so it
  cannot shadow or be shadowed by another entry.

## Phase 3: Git history
- **3.1:** The fixup function and the eq2xxx entry came in together in
  0659400f18c0e ("Enable Mute LED on HP Laptop 15s-eq2xxx"), first
  released in v6.5-rc3. Both are present in this tree.
- **3.2:** No Fixes: tag. The bug is simply a missing SSID.
- **3.3:** The file sees steady quirk additions; the latest local change
  is aeeb85f26c3bb (the Realtek driver split). This patch is standalone.
- **3.4:** The author has no earlier commits in this area. It was
  applied by Takashi Iwai, the ALSA maintainer.
- **3.5:** No prerequisites. The enum value, the fixup table entry (line
  6137) and `alc236_fixup_hp_mute_led_coefbit2()` (line 1614) all exist
  locally.

## Phase 4: Mailing list
- **4.1:** `lei q` on the message-id found a two-message thread: the v1
  patch on 2026-10-16, and Takashi Iwai's reply on 2026-10-17, "Applied
  to for-next branch. Thanks." There were no objections. A subject
  search for "eq3xxx" found no other revisions, so v1 is what was
  applied.
- **4.2:** Sent to linux-sound, with Cc to Jaroslav Kysela and Takashi
  Iwai (both ALSA maintainers).
- **4.3:** There is no separate bug report. The author appears to own
  the hardware (unverified).
- **4.4 / 4.5:** Single patch, not part of a series. No stable-specific
  discussion found.

## Phase 5: Code semantics
- The fixup is picked by `snd_hda_pick_fixup()` during ALC269-family
  codec probe, and only on a 103c:89fc match.
- The callee `snd_hda_gen_add_mute_led_cdev()` is the same path dozens
  of existing HP entries already use.
- It runs on every boot of the affected laptop. The user sees the mute
  LED state.
- More than 10 sibling HP 14s/15s/250/255 entries use the same fixup, so
  this is an established pattern.

## Phase 6: Local tree
- **6.1:** The tree is v7.3.6. The table and fixup are present, and
  0x89fc is absent.
- **6.2:** `git apply --check` succeeds on this tree: hunk #1 at line
  7637, offset 135 lines, no conflicts.
- **6.3:** No competing fix exists locally.

## Phase 7: Subsystem
- Sound, HDA Realtek codec. This is a peripheral driver, but a very
  common one on consumer laptops.
- Very active file with routine quirk additions, which stable takes
  regularly.

## Phase 8: Impact and risk
- **Who is affected:** owners of the HP Laptop 15s-eq3xxx, a mass-market
  consumer model.
- **Trigger:** every boot on that hardware.
- **Failure mode:** the mute LED doesn't work. Severity is LOW–MEDIUM
  (functional hardware, no crash).
- **Risk:** very low. One table entry matched only by an exact SSID,
  using a fixup that has been in the tree since v6.5.
- **Balance:** a small, clear benefit at essentially no risk.

## Phase 9: Synthesis
- **For:** a hardware quirk in an existing driver, using an existing
  fixup, one line, applied by the maintainer, applies cleanly, follows
  the sibling SSIDs exactly.
- **Against:** the effect is cosmetic (LED only). That is normal for
  codec quirks, which stable takes routinely.
- **Unresolved:** I could not independently confirm that 103c:89fc is an
  ALC236 using COEF 0x07 bit 0; that rests on the author's description.

Stable rules checklist:
1. Obviously correct and tested: PASS (trivial table entry; the
   maintainer applied it).
2. Fixes a real bug: PASS (the mute LED doesn't work on a shipping
   laptop).
3. Important issue: PASS through the quirk exception.
4. Small and contained: PASS (+1 line).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (clean, with offset).

Exception category: audio codec hardware quirk (`SND_PCI_QUIRK` in the
Realtek table).

## Verification
- [Phase 1] Parsed tags: author SoB, Link:, Takashi Iwai SoB. No
  Reported-by or Tested-by.
- [Phase 2] Diff: one `SND_PCI_QUIRK` line added, no function changes.
- [Phase 2] Read `alc236_fixup_hp_mute_led_coefbit2()` (alc269.c:1614):
  COEF idx 0x07, mask 1, matching the commit text.
- [Phase 2] Read `hda_quirk_lookup_id()` and `snd_hda_pick_fixup()`
  (auto_parser.c:934, 962): linear search, so the out-of-order entry has
  no functional effect.
- [Phase 3] `git log -S`: the fixup and the eq2xxx entry were added in
  0659400f18c0e, contained in v6.5-rc3.
- [Phase 3] grep: the eq1xxx (0x8706, line 7585) and eq2xxx (0x887a,
  line 7639) entries exist locally with the same fixup.
- [Phase 4] lei: thread found; Takashi Iwai's reply was "Applied to for-
  next branch". The subject search found no other revisions.
- [Phase 4] Recipients: linux-sound, Jaroslav Kysela, Takashi Iwai.
- [Phase 6] `git describe HEAD` = v7.3.6. grep: 0x89fc is absent from
  `sound/`.
- [Phase 6] `git apply --check` on this tree: succeeded at line 7637,
  offset 135.
- UNVERIFIED: the hardware details (SSID, codec, COEF bit) rest on the
  author's statement; there is no third-party Tested-by.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 11ff703ab5711..a9de50430f1c8 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7738,6 +7738,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8870, "HP ZBook Fury 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x8873, "HP ZBook Studio 15.6 Inch G8 Mobile Workstation PC", ALC285_FIXUP_HP_GPIO_AMP_INIT),
 	SND_PCI_QUIRK(0x103c, 0x887a, "HP Laptop 15s-eq2xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
+	SND_PCI_QUIRK(0x103c, 0x89fc, "HP Laptop 15s-eq3xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x887c, "HP Laptop 14s-fq1xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x888a, "HP ENVY x360 Convertible 15-eu0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x888d, "HP ZBook Power 15.6 inch G8 Mobile Workstation PC", ALC236_FIXUP_HP_GPIO_LED),
-- 
2.53.0

