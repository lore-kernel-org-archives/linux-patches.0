Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874167;
	b=w0Qtoj9RzYhlgErcAe4T1z8CorDaf8a2CJ2U1h0a/5sH5Q/hRDUNtZoAd4nphXybsDh2
	 AMj3MBytgxkRrrd1TJDjHqvGdP8Lp5Niis3U1BclvLU2MWCFEQPJTmvQjln9LTMNYlFAQ
	 kWDp5Ta7MjDzKLTNEzJ8TyNAC+cKjhdA8IpLmBM7Teri2p7r/al2dfJYIw0fALebeRKay
	 7dt3vkqgWl9zoIxskuUWE7Yc6tbXPkxD9QrL7LSElCpjbbqohz6yCB2xjmLVJWCJ3zKI7
	 9UepxJMcZF6ma3KvZiRLSCve0+IkQjHpL0Z3+Zodqfh1yo74J9TQhZcngm0Sc0FUCPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874167;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=UjqH9Ouf9EkmJrHOAF5Oxe5QI4hN9EEon1aMVtJvXPU=;
	b=mf93/tpasI54xoXyT2l2kQOYBS58quED4dKTSOrMrHtJgxi2eoxt+36a9rVOCAK+KlDi
	 8sJT3pAyqPJOwS/Fg8ihIuDiT/RWbiATRKqYqmb+17Ji+PrR9/F+c1x/AV1PgMrPGgXJ6
	 vlNvxcEp+onn6CKgdtok4XCGbPWcOmVd0wd270OlTy4E1yyjnatj/fhwINRegiwuNPERz
	 7i2vvJA73VtvEx0FncP4rFEsncHlSghOwLpQaDnoPSvSfBAoSpJ+KY660DAmw7q0lqKiX
	 IwIK+tG+A3AykMO7GkFBTVRwyfigPtVoAuoREdx1NXL1fHqReOEC4YuUqsyW/5gfJcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lA/6osnf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EC460EE572;
	Mon, 21 Dec 2026 17:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lA/6osnf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 469A11F000E7;
	Mon, 21 Dec 2026 17:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874167;
	bh=UjqH9Ouf9EkmJrHOAF5Oxe5QI4hN9EEon1aMVtJvXPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lA/6osnfJnixIPxeUXXdLZZRSCzfE08O+XsjfMWbXeBirhQcShwPEK9+fVAr1s2IW
	 SuAfSm24hnPy+QgqByqiPEOIFLVQKrjsght7B1fUGNvJ/WbsvISK33u7+pJXweVBvD
	 /ZDTDuW5lfoz5bpE1Nb3beprR3InTjj3UGi2kzrY/6Q6Jkdeg9sF1S8nYzW2y3czFO
	 pP+lEAwG6mX32MVOsK6cV0/WiHc4E+k2TtvNuT0uDg2sKA/RToxgFxK/zel5LdEFKD
	 8oI78MLi/ydILnVZJUAUXcC11U9f7FVrPzYJQPgJmJqcbjGrUVrI9+6CdC6lHZNpLP
	 Lfl58XEeoVlew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: wangdicheng <wangdicheng@kylinos.cn>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Limit Line In boost and ADC gain on DECENTA MATX03
Date: Mon, 21 Dec 2026 11:57:10 -0500
Message-ID: <20261221171316.1184659-515-sashal@kernel.org>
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

From: wangdicheng <wangdicheng@kylinos.cn>

[ Upstream commit 159294c01a0d7761a0530ede29b2c069251cf33e ]

The DECENTA MATX03 (ALC897, SSID 1e0b:1297) exposes a high gain
range on both the Line In pin boost and the ADC input amp. Pin 0x1a
reports nsteps=0x03 with stepsize=0x27, that is 0, 9.75, 19.5 and
29.25 dB. ADC 0x08 reports nsteps=0x3f with stepsize=0x02, that is
0 to 31.5 dB in 0.5 dB steps, and defaults to 0x3f (maximum). The
combined 60.75 dB analogue cascade overloads the front-end when the
source level is high, producing audible noise during Line In
monitoring.

Add a new fixup alc897_fixup_limit_linein_boost that overrides the
amp capabilities of pin 0x1a to nsteps=1 (max ~11.75 dB) and ADC
0x08 to nsteps=1 (max ~0.5 dB). The total gain drops from 60.75 dB
to ~12.25 dB, eliminating the clipping.

Signed-off-by: wangdicheng <wangdicheng@kylinos.cn>
Link: https://patch.msgid.link/20261015021210.106392-1-wangdich9700@163.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ALSA: hda/realtek: Limit Line In boost and ADC gain on DECENTA MATX03:
backport analysis for v7.3.6

**Upstream commit:** 159294c01a0d7. **Local tree:** v7.3.6.

## Phase 1: Commit message forensics

**Step 1.1, subject.** Record: [ALSA: hda/realtek] [verb "Limit"] It
caps excessive analogue gain on one board's Line In path. "Limit" here
means a hardware workaround, not a feature.

**Step 1.2, tags.** Record:
- Signed-off-by: wangdicheng (Kylin, the author)
- Signed-off-by: Takashi Iwai, the HDA/ALSA maintainer
- Link: patch.msgid.link/20261015021210.106392-1-wangdich9700@163.com
- No Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable. The
  missing Fixes: and Cc: tags are expected.

**Step 1.3, body.** Record: On the DECENTA MATX03 (ALC897, SSID
1e0b:1297):
- Line In pin 0x1a has 3 boost steps.
- ADC 0x08 has 0x3f gain steps and defaults to the maximum.
- The stacked gain is about 60 dB. It overloads the analogue front end
  and causes audible noise or clipping during Line In monitoring.

Failure mode: corrupted or noisy audio capture on one machine. No kernel
versions are mentioned.

**Step 1.4, hidden fix?** Record: This is an explicit hardware
workaround (a quirk), not a disguised fix. It fixes a real audio defect
on shipping hardware.

## Phase 2: Diff analysis

**Step 2.1, inventory.** Record: One file,
`sound/hda/codecs/realtek/alc662.c`, +24/-0 lines.
- New function `alc897_fixup_limit_linein_boost()`
- New enum value `ALC897_FIXUP_LIMIT_LINEIN_BOOST`
- New entry in the `alc662_fixups[]` table
- One `SND_PCI_QUIRK(0x1e0b, 0x1297, ...)` line

Scope: a single-file, single-board quirk.

**Step 2.2, flow.** Record: Before the patch, the board used the default
auto-parsed amp capabilities, so the full boost and ADC ranges were
exposed. After it, at `HDA_FIXUP_ACT_PROBE` and only when the PCI SSID
matches 1e0b:1297:
- `snd_hda_override_amp_caps()` limits pin 0x1a input to 2 steps.
- It limits ADC 0x08 input to 2 steps.

Every other machine takes exactly the same path as before.

**Step 2.3, mechanism.** Record: Category (h), a hardware workaround in
a quirk table. It overrides amp capabilities to cap gain.

**Step 2.4, quality.** Record: The change is simple and confined to one
SSID. Three points are worth noting:
- **Pin step size.** The pin override uses step size 0x2f, while the
  hardware reports 0x27. The kernel's dB reporting computes
  `(step+1)*0.25 dB` (`get_ctl_amp_tlv()`,
  `sound/hda/common/codec.c:1566-1567`). ALSA will therefore report
  about 12 dB for boost step 1, while the hardware actually applies
  about 10 dB. This only affects the reported dB value.
- **ADC override differs from v1.** v2 hard-codes ofs=0 and mute=0 on
  ADC 0x08. v1 kept the original offset and mute bit and changed only
  nsteps. Dropping the mute capability makes `parse_capvol_in_path()`
  (`generic.c:3516`) look further along the path for a mute amp, so the
  "Capture Switch" may move to another widget or disappear on this
  board.
- **Testing.** v1 carried a "Tested on the affected machine" paragraph;
  v2 dropped it.

All of these effects are limited to this one board.

## Phase 3: Git history

**Step 3.1, blame.** Record: The surrounding code (the ALC897 fixups and
the quirk table) is in v7.3. The file was created by aeeb85f26c3bb
("ALSA: hda: Split Realtek HD-audio codec driver"). This is a missing
quirk rather than a regression.

**Step 3.2, Fixes: tag.** Record: N/A, because there is no Fixes: tag.
The gain behaviour comes from the hardware itself.

**Step 3.3, file history.** Record: Upstream, the commit sits on top of
2ce1d17dcbb38 (Beelink SER6), which is already in v7.3. That is why the
enum and table context match. A later upstream commit, 81c4b0e354580
(ASUS PRIME B650M-K pop noise), is independent. The commit is standalone
and not part of a series.

**Step 3.4, author.** Record: wangdicheng (Kylin) is an occasional
contributor of HDA quirks, not a maintainer. The patch went in through
Takashi Iwai.

**Step 3.5, dependencies.** Record: It uses only
`snd_hda_override_amp_caps()` (declared in
`sound/hda/common/hda_local.h:517` and already used in `alc662.c:47`)
and the `AC_AMPCAP_*` macros. All of these exist locally, so it can
apply standalone.

## Phase 4: Mailing list

**Step 4.1, discussion.** Record: `b4 dig -a` found two revisions:
- v1 (2026-10-13) used a generic loop over the Line In and external Mic
  pins plus all ADCs, and added a model string.
- Takashi asked for hard-coded `snd_hda_override_amp_caps()` NIDs,
  correct sorting, and no model string.
- v2 (2026-10-15) did all of that. Takashi replied "Applied to for-next
  branch."

The applied version is the latest. There were no NAKs and no stable
nomination. It went to for-next rather than for-linus, so the maintainer
did not treat it as urgent.

**Step 4.2, reviewers.** Record: Takashi Iwai (maintainer), Jaroslav
Kysela, linux-sound and LKML were all on Cc.

**Step 4.3, bug report.** Record: There is no external report. The
author is apparently the vendor or distro engineer who hit it on the
machine.

**Step 4.4, series.** Record: Single patch.

**Step 4.5, stable list.** Record: A lore search for "DECENTA" returns
only the four linux-sound messages. There has been no stable discussion.

## Phase 5: Code semantics

**Step 5.1.** Record: `alc897_fixup_limit_linein_boost()` (new).

**Step 5.2, callers.** Record: The HDA fixup machinery calls it at the
PROBE action, and only when `alc662_fixup_tbl` matches SSID 1e0b:1297.

**Step 5.3, callees.** Record: `snd_hda_override_amp_caps()`, which
replaces the cached amp capabilities. The generic parser then builds the
mixer controls from them.

**Step 5.4, reachability.** Record: It runs on codec probe on that
machine only. The user hits the bug whenever they monitor or record Line
In with a strong source.

**Step 5.5, similar patterns.** Record: There is a well-established
family of "Limit mic boost" quirks, for example 786fb6b3f5139,
253010acfc8ad, 186d4adbb4013 and 7740c6cedb259. The 7.3.y stable series
regularly takes realtek audio-quality quirks, for example fad38a414337e
("Fix hiss/crackle on Lenovo Xiaoxin 14 GT"), which is in v7.3..HEAD.

## Phase 6: Local tree

**Step 6.1.** Record: `sound/hda/codecs/realtek/alc662.c` is present.
The context lines match exactly: `alc897_fixup_lenovo_headset_mode` at
line 190, `ALC897_FIXUP_BEELINK_SER6_AMP` at 328, and the quirk entries
at 859-861. The board is affected in this tree.

**Step 6.2.** Record: `git show 159294c01a0d7 | git apply --check`
succeeds, so it applies cleanly.

**Step 6.3.** Record: No commits touch `alc662.c` in v7.3..HEAD. There
is no existing quirk for 1e0b:1297.

## Phase 7: Subsystem

**Step 7.1.** Record: ALSA HDA Realtek codec quirks. PERIPHERAL
criticality: one board.

**Step 7.2.** Record: Very active subsystem, with a constant flow of
quirks into stable.

## Phase 8: Impact and risk

**Step 8.1.** Record: Only owners of the DECENTA MATX03 are affected.

**Step 8.2.** Record: It triggers on every Line In capture or monitor
session with a high-level source. Triggering it needs no privileges.

**Step 8.3.** Record: Audible noise or clipping on audio input, which is
functionally broken Line In. Severity is MEDIUM: no crash and no
security impact.

**Step 8.4.** Record:
- Benefit: low to medium, but real for that hardware.
- Risk: very low, because the code only runs on an SSID match. The worst
  case is the capture-control or dB-reporting oddities on that same
  board.
- Overall: favourable.

## Phase 9: Synthesis

**Evidence for:**
- It is a classic hardware quirk for one SSID.
- It fixes a real, audible defect on shipping hardware.
- It is 24 lines, has no dependencies and applies cleanly to v7.3.6.
- The maintainer shaped and accepted it.
- It matches the many boost-limit quirks that already go to stable.

**Evidence against:**
- The impact is cosmetic or quality-only.
- The maintainer applied it to for-next rather than for-linus.
- v2 drops the ADC mute capability and offset and has no stated test
  result.
- The pin step size override misreports dB.

**Unresolved:** Without a codec dump I can't confirm whether removing
the mute capability on ADC 0x08 loses the Capture Switch on this board.

**Stable rules:**
1. Obviously correct: PASS. It is trivially scoped. v1 was tested; v2
   was not stated as tested.
2. Real bug: PASS (Line In clipping on real hardware).
3. Important: PASS under the quirk exception. On its own merits this is
   a minor audio-quality defect.
4. Small: PASS (+24 lines, one file).
5. No new features or APIs: PASS. It is a quirk only.
6. Applies to the local tree: PASS (clean).

**Exception category:** Hardware quirk or workaround (an HDA codec quirk
table entry plus its fixup).

**Decision:** This is a standard, SSID-scoped Realtek quirk of the kind
stable routinely takes. It fixes a real problem for the board's users
and cannot affect any other system. Its rough edges, the mute-capability
drop and the dB reporting, are confined to the same board the quirk is
for.

## Verification
- [Phase 1] Read the upstream commit 159294c01a0d7 message. Tags are
  only two SoBs and Link:. Found it with `git log origin/master --
  alc662.c`.
- [Phase 2] Diff: +24 lines in one file. Read `get_ctl_amp_tlv()`
  (`codec.c:1555-1577`): dB step = (stepsize+1)*0.25 dB, which confirms
  the 12 dB vs 10 dB mismatch. Read `parse_capvol_in_path()`
  (`generic.c:3516-3550`), which confirms how capture mute is located.
- [Phase 3] `git merge-base --is-ancestor 2ce1d17dcbb38 HEAD`: the
  Beelink context commit is in this tree. `git log v7.3..HEAD --
  alc662.c` shows no stable changes.
- [Phase 3] `snd_hda_override_amp_caps` is declared at `hda_local.h:517`
  and already used in `alc662.c:47`.
- [Phase 4] `b4 dig -a` found v1 (2026-10-13) and v2 (2026-10-15). I
  read both threads: Takashi's v1 review asked for hard-coded NIDs,
  sorting and no model string. His v2 reply was "Applied to for-next
  branch."
- [Phase 4] Compared the v1 and v2 fixup bodies. v1 kept the ADC offset
  and mute bit; v2 hard-codes ofs=0 and mute=0. v1 had a test statement;
  v2 does not.
- [Phase 4] `lei q 's:DECENTA'`: only the linux-sound postings. No
  stable-list discussion.
- [Phase 5] Precedent: 786fb6b3f5139, 253010acfc8ad and 186d4adbb4013
  ("Limit ... boost") exist. fad38a414337e (a hiss/crackle quirk) went
  into v7.3.y stable.
- [Phase 6] `git describe HEAD` = v7.3.6. Context lines at
  `alc662.c:190/328/859-861` match. `git apply --check` is clean.
- UNVERIFIED: the board's real ADC 0x08 offset and mute capabilities,
  and whether the Capture Switch survives the v2 override. There is no
  codec dump available, so this does not drive the verdict.
- UNVERIFIED: that v2 itself was tested on hardware. Only v1 states
  testing.

**YES**

 sound/hda/codecs/realtek/alc662.c | 24 ++++++++++++++++++++++++
 1 file changed, 24 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc662.c b/sound/hda/codecs/realtek/alc662.c
index eff7c83b9c592..c1c7277b6754a 100644
--- a/sound/hda/codecs/realtek/alc662.c
+++ b/sound/hda/codecs/realtek/alc662.c
@@ -198,6 +198,24 @@ static void alc897_fixup_lenovo_headset_mode(struct hda_codec *codec,
 	}
 }
 
+static void alc897_fixup_limit_linein_boost(struct hda_codec *codec,
+					    const struct hda_fixup *fix, int action)
+{
+	if (action != HDA_FIXUP_ACT_PROBE)
+		return;
+
+	snd_hda_override_amp_caps(codec, 0x1a, HDA_INPUT,
+				  (0x00 << AC_AMPCAP_OFFSET_SHIFT) |
+				  (0x01 << AC_AMPCAP_NUM_STEPS_SHIFT) |
+				  (0x2f << AC_AMPCAP_STEP_SIZE_SHIFT) |
+				  (0 << AC_AMPCAP_MUTE_SHIFT));
+	snd_hda_override_amp_caps(codec, 0x08, HDA_INPUT,
+				  (0x00 << AC_AMPCAP_OFFSET_SHIFT) |
+				  (0x01 << AC_AMPCAP_NUM_STEPS_SHIFT) |
+				  (0x02 << AC_AMPCAP_STEP_SIZE_SHIFT) |
+				  (0 << AC_AMPCAP_MUTE_SHIFT));
+}
+
 static const struct coef_fw alc668_coefs[] = {
 	WRITE_COEF(0x01, 0xbebe), WRITE_COEF(0x02, 0xaaaa), WRITE_COEF(0x03,    0x0),
 	WRITE_COEF(0x04, 0x0180), WRITE_COEF(0x06,    0x0), WRITE_COEF(0x07, 0x0f80),
@@ -326,6 +344,7 @@ enum {
 	ALC897_FIXUP_HEADSET_MIC_PIN3,
 	ALC662_FIXUP_CSL_GPIO,
 	ALC897_FIXUP_BEELINK_SER6_AMP,
+	ALC897_FIXUP_LIMIT_LINEIN_BOOST,
 };
 
 static const struct hda_fixup alc662_fixups[] = {
@@ -787,6 +806,10 @@ static const struct hda_fixup alc662_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc_fixup_gpio4,
 	},
+	[ALC897_FIXUP_LIMIT_LINEIN_BOOST] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc897_fixup_limit_linein_boost,
+	},
 };
 
 static const struct hda_quirk alc662_fixup_tbl[] = {
@@ -857,6 +880,7 @@ static const struct hda_quirk alc662_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1b35, 0x1234, "CZC ET26", ALC662_FIXUP_CZC_ET26),
 	SND_PCI_QUIRK(0x1b35, 0x2206, "CZC P10T", ALC662_FIXUP_CZC_P10T),
 	SND_PCI_QUIRK(0x1c6c, 0x1239, "Compaq N14JP6-V2", ALC897_FIXUP_HP_HSMIC_VERB),
+	SND_PCI_QUIRK(0x1e0b, 0x1297, "DECENTA MATX03", ALC897_FIXUP_LIMIT_LINEIN_BOOST),
 	SND_PCI_QUIRK(0x1e63, 0x6d9a, "F+ FLAPTOP r", ALC897_FIXUP_HP_HSMIC_VERB),
 	SND_PCI_QUIRK(0x1f66, 0x0202, "Beelink SER6 Max 6900", ALC897_FIXUP_BEELINK_SER6_AMP),
 
-- 
2.53.0

