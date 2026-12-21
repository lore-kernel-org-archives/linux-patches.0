Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875399;
	b=QavTBlHijfsStkwRdhQI2jvAufhl8PIBup3PRMEKlZGOpUd224v/ag/Y/W8GDFqCwT6g
	 kAV11M4F1B1jtyofTh/JvKopCsBvwXWz2+Af2xyS5Q5Wrxjo0DWYaO++uO/jargAHafG1
	 QvLIApNP51Dx6AwgCZRL7ddHL47xSY2xR9lmKE8GSl704QdjZo+QIglZ6V6Ph9nNJ6r9V
	 tnXe6nUI3oLX4cuudrB2qRq44Kc+tRsX2781ZmGdcNI/E/OcH3JoK3vrJH1XJ9i0po6K5
	 9p8am/sheRfMyPdUX8YNp2f2qPbb4vDWcdoPiZ3eZ90UjHuiqqcS7saNiAxb1PFrqCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=cUykrEmNz0MQRtPpz3M4Gg//pm4XuZxrV/N7s2Khc3A=;
	b=2+r8n8bQNhjKDtmvE+oZCP7JpEzfMnfsGSkftm3osxfpbpi32B38xpCMhf5qTZBDNHZa
	 2UKc2IH7Yje+Ao236QnLt6EV5RWEhkt31nlV9pMN4X4y0BJ7Mvq17iazrUiCjQe7CHSZu
	 IRDWyPfxrjCYKoApU8iH8PoWlFaINUXd41pzv4Gu9bO67EnXNyqXQSONYNfH7wiSem4gm
	 5H/X2hmwobN7RmRKTGL5JDFgVUmf9OT15ggOvOOxaSgi3/3z/L/QHI0z4KXDoCIg5HEj+
	 aiH5VzOOKE2o9p2WCEE5D/o0dCulkQv2eYRYaePbwAHLsdwnnRmI6/Y3x58Q0E2cHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubb3bpgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B335608EBCD;
	Mon, 21 Dec 2026 17:49:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ubb3bpgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED8EA1F000DC;
	Mon, 21 Dec 2026 17:49:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875398;
	bh=cUykrEmNz0MQRtPpz3M4Gg//pm4XuZxrV/N7s2Khc3A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ubb3bpgwSO9q2g+o51JcpBp2u6AdrOejOyXqiGYUCc3G0KdbLSIvTVSDPXwqi/9Aq
	 xSDwU1w59YB5MN6B+098TAGppEs5YIAxJAXo/nygPK9Ait1mG2cb5ip7hk2QhMNiJg
	 v7Qa2GBsvnK/Y4AttrVPU2fDgO3rZa18CvMnKBoW7JmRtkQYCXtyVeArR0bS5SDLwX
	 Ky+Kh+TsSNqbpG+A0Uc1cTzcY5vhORbj6NUcvh/KMRacA0kA4uHlPN56AkmkVfdouR
	 FrNa1A/c4G75DgNzlHZB1uAfu6nvxJU/wzjCQ4F3aEOJu+ygBOrwjnN/2/lkbpBbUd
	 STfQsNHjfMKhw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nika Sommer <nika.sommer@mailbox.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable jack detection on Minisforum AI X1
Date: Mon, 21 Dec 2026 12:08:33 -0500
Message-ID: <20261221171316.1184659-1198-sashal@kernel.org>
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

From: Nika Sommer <nika.sommer@mailbox.org>

[ Upstream commit c739a2a548c84b515bb6a04ade8dfe7d1919961e ]

The firmware of the Minisforum AI X1 leaves the headphone jack detector
reset bit asserted on its ALC245 codec. As a result, pin sense on NID 0x21
always reports the jack as absent.

Enable the existing fixup ALC245_FIXUP_MINISFORUM_JACK_DETECT from
commit 6bd8a57c044f ("ALSA: hda/realtek: Enable jack detection on Minisforum AI X1 Pro")
to the Minisforum AI X1, which requires the same workaround.

Tested on a Minisforum AI X1 (AMD Ryzen 7 255),
using NixOS 26.11.20261014.55bfb4d and kernel 7.2.10.

Signed-off-by: Nika Sommer <nika.sommer@mailbox.org>
Link: https://patch.msgid.link/20261019183226.64985-1-nika.sommer@mailbox.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should be backported to the local tree, which is v7.3.6. It adds
one quirk table entry that turns on an existing workaround for one more
machine, so it falls under the hardware-quirk exception.

**What it fixes:** on the Minisforum AI X1 (PCI subsystem 1f4c:b022),
the firmware leaves the ALC245 codec's headphone-jack-detect reset bit
set. The kernel then always sees the headphone jack as empty, so
plugging in headphones does not switch audio away from the speakers. The
patch adds that subsystem ID to the quirk table so the existing fixup
`ALC245_FIXUP_MINISFORUM_JACK_DETECT` clears the bit at codec init. The
fixup came in with 6bd8a57c044f ("ALSA: hda/realtek: Enable jack
detection on Minisforum AI X1 Pro"), and that commit is in v7.3, so it
is in this tree.

## Phase 1: Commit message
- **1.1** Record: subsystem `ALSA: hda/realtek`; verb "Enable"; adds the
  Minisforum AI X1 to an existing jack-detect quirk.
- **1.2** Record: Signed-off-by from the author (Nika Sommer) and the
  ALSA maintainer (Takashi Iwai); Link to the patch.msgid; no Fixes:,
  Reported-by: or Tested-by: tags, but the body says it was tested on
  the real hardware.
- **1.3** Record: the bug is the jack-detect reset bit left set by
  firmware. The symptom is that pin sense on NID 0x21 always reports the
  jack as absent, so headphones are never detected.
- **1.4** Record: this is a hardware quirk that fixes broken behaviour
  on a specific machine.

## Phase 2: Diff
- **2.1** Record: one file, +1 line, in the `alc269_fixup_tbl[]` quirk
  table.
- **2.2** Record: before, 1f4c:b022 matched no quirk and jack detection
  stayed broken. After, it matches the same fixup as the AI X1 Pro
  (1f4c:b020).
- **2.3** Record: category (h), a hardware workaround (quirk table
  entry).
- **2.4** Record: obviously correct. It only affects machines with
  subsystem 1f4c:b022. The fixup clears a single bit (BIT(15) of
  coefficient 0x4a) at init and keeps the other bits.

## Phase 3: Git history
- **3.1** Record: the fixup function
  `alc245_fixup_minisforum_jack_detect()` is at
  `sound/hda/codecs/realtek/alc269.c:1456`. Its table entry is at line
  7085 and the AI X1 Pro quirk at 8542.
- **3.2** Record: there is no Fixes: tag. The only dependency is
  6bd8a57c044fa, and `git merge-base --is-ancestor` confirms it is in
  HEAD and in v7.3 (not in v7.2).
- **3.3** Record: this is a standalone one-line patch. 1f4c:b022 is not
  already in the table in this tree.
- **3.4** Record: the author is a first-time contributor and the
  maintainer applied the patch.
- **3.5** Record: the only prerequisite, the fixup enum and function, is
  present.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` found a single version (v1), posted
  2026-10-19. Takashi Iwai replied "Applied now. Thanks." with no
  objections.
- **4.2** Record: the patch was sent to the ALSA maintainers (perex,
  tiwai) and linux-sound.
- **4.3–4.5** Record: there is no separate bug report and I did not
  search the stable list. A quirk addition like this does not need
  either.

## Phase 5: Code reach
- Record: the table is used by the standard HDA fixup selection when the
  codec probes. ALC245 (0x10ec0245) is handled by this driver
  (`alc269.c:9535`). The change only takes effect on machines with this
  subsystem ID. It is the same pattern as the AI X1 Pro entry.

## Phase 6: Local tree
- **6.1** Record: `git describe` gives v7.3.6, and the fixup code is
  present.
- **6.2** Record: `git apply --check` applies cleanly at a −162 line
  offset.
- **6.3** Record: there is no existing entry for b022.

## Phase 7: Subsystem
- Record: HDA Realtek codec quirks, a peripheral driver area that is
  very active and gets a steady stream of quirk additions.

## Phase 8: Impact and risk
- Record: it affects Minisforum AI X1 owners, every boot, with no
  special trigger. Failure mode is broken headphone detection, MEDIUM
  severity. Benefit is a working headphone jack on real hardware; risk
  is close to zero (one table line for one subsystem ID).

## Phase 9: Synthesis
- **For:** it is a hardware quirk exception, a one-line fix tested on
  the hardware, uses a fixup already in this tree, applies cleanly, and
  the maintainer applied it.
- **Against:** none.
- **Stable rules:**
  1. Obviously correct and tested: PASS
  2. Fixes a real bug: PASS
  3. Important issue: PASS (quirk exception)
  4. Small: PASS (+1 line)
  5. No new features: PASS
  6. Applies to this tree: PASS

**Verification:**
- [Phase 1] Read the full upstream commit c739a2a548c84 with `git show`.
- [Phase 2] The diff is a single `SND_PCI_QUIRK` line.
- [Phase 3] `grep` found the fixup enum, table entry and function in the
  tree. `git merge-base --is-ancestor` showed 6bd8a57c044fa is in HEAD
  and v7.3 but not v7.2, and that c739a2a548c84 is not yet in HEAD.
- [Phase 4] `b4 dig -a` found a single v1. `b4 mbox` showed the
  maintainer reply "Applied now."
- [Phase 5] ALC245 codec ID is handled by `alc269.c`.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` succeeds
  with an offset. `grep` finds no existing b022 entry.
- UNVERIFIED: I did not search the stable list (step 4.5) and did not
  compile. A compile is not needed for a single table entry that uses an
  existing enum value.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index f5a7114675405..2bafd01b29d9b 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8711,6 +8711,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1ee7, 0x2081, "HONOR MRB-XXX M1020", ALC256_FIXUP_HONOR_MRB_XXX_M1020_AUDIO),
 	SND_PCI_QUIRK(0x1f4c, 0xb020, "Minisforum AI X1 Pro",
 		      ALC245_FIXUP_MINISFORUM_JACK_DETECT),
+	SND_PCI_QUIRK(0x1f4c, 0xb022, "Minisforum AI X1", ALC245_FIXUP_MINISFORUM_JACK_DETECT),
 	SND_PCI_QUIRK(0x1f4c, 0xe001, "Minisforum V3 (SE)",
 		      ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1f66, 0x0105, "Ayaneo Portable Game Player", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

