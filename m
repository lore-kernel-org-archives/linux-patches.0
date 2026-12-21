Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875267;
	b=0AqVqVbN0pa0bDaV224j6dt2PewZzB3TCeMktSsyEhvWC6h3XFyPvDDJUkVqAN2k5IRX
	 s/T6TQluf5gSV0ceYou6m9gsL+aAXKQVEKpCIkJ3KcOf+ZX9Ta4ZIFjPRxHzXaYtWVTpN
	 Smowv2HlszTOs44TLCaiLO55KnQIcdH6GfcfLLaC73WhCxYW6gNmg3QgsM7Bi6Uhkv3pw
	 IO2DTG+SbPzxPfXHha65WrYd/L7r4nAu8JoDOagQadPTgKRirHAkE5dB06TRMJu09JEnA
	 hf4hY9O+Tjq4L0THZLLMgw44G6oYljDXlXcYC8Vti4bw7f6+twlQJPJuRNy8LdDFaVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=OPBYOS4EnE3LcfF2mTJ6LsqvUcDHvGgkoURycFnSblE=;
	b=CZEM/QWI4a4Gpi2U9AKbkcY0h5c9lLg7yIQHpDOhaPfa1rIigJ7ivnAMRi6s0em9l64p
	 UGzZPEqRAo4ZqJ3J7S3ZKWcTe6H/ySH8q5H2uq4r+hzdhhESihQE4CtB9TOkqcFzNz52F
	 Apuq8ScR3KbC4nfpjPM7SH5u/xXI5n9fkVoIETKjDKZ/NSSMEBvBcltrzcpa+Hebj6dS6
	 ebC7J0W7mnWIM6SBMBU2CzJlfHoraSGpmUSgvokhQDr5fTJABespCIUJzqX5rHjmz5Kwe
	 gdacWyLKqrg6HSMIg1Z4mF0wucxZYK63/74cIJeuIyN8bPmD/VdzWAtURrQeYGEU5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1kxMN6w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B82D86196BAD;
	Mon, 21 Dec 2026 17:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1kxMN6w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0B6C1F000D9;
	Mon, 21 Dec 2026 17:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875267;
	bh=OPBYOS4EnE3LcfF2mTJ6LsqvUcDHvGgkoURycFnSblE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F1kxMN6wpSrMExevqxRL+/IMCIaLItjocVAeEc39QZeinyrgTEpSrvC4C4+UZfsEL
	 NVccs//HaqlKHZJbfpFVcIbWeKA53dcU88blSAqZ6zaPvMkCFSF4c5VUVY41eGfZsI
	 SuAZmSf7csLBJYOLgXiqTKipLZDHBOLIhxZpUV3BXiTAYyHm2g/IgwGLkfYkG40jB1
	 8LDk0SqTkf3J+aqLgbxLJ1Jsqaay72BzTzi72kFzAQj7CI1JGgUMdYAQr9IhwqV6eU
	 o3ZfWDlZJe60hCzRP6cn51m+2P1fSs6nuT/2jceD5PAQ+6um6q9zc8W3Q3WsugY8g8
	 OEYg7R4pXgSog==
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
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Add fixup for Huawei MateBook X Pro 2019 (MACHR-WX9)
Date: Mon, 21 Dec 2026 12:07:23 -0500
Message-ID: <20261221171316.1184659-1128-sashal@kernel.org>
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

[ Upstream commit 11bdeb33df051f4c3a8504d78e113e1127f97b63 ]

On the MACHR-WX9 (ALC256, PCI SSID 19e5:3e13) the BIOS pin table
disables the main speaker pair (pin 0x14), so only the tweeters on
0x1b play.  Reusing the MACH_WX9 (19e5:3204) pin table restores all
four speakers.

Pin 0x19 (headset mic) has broken presence detect on this board: it
reports "plugged" even with the jack empty, so auto-mic routes capture
to the empty jack and the internal mic goes silent.  Setting NO_PRESENCE
on 0x19 (0x04a11140) suppresses the false reading.  Chaining to
ALC269_FIXUP_HEADSET_MODE then infers headset-mic presence from the
headphone jack (pin 0x21), whose detection works correctly.

Add ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS with the MACH_WX9 pin table,
chained to ALC269_FIXUP_HEADSET_MODE, registered for PCI SSID 19e5:3e13.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222126
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261017095400.350164-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is v7.3.6. Upstream commit 11bdeb33df051 (in
next-20261019, not yet in this tree) is a codec quirk for one laptop
model. It applies cleanly here and was tested on the real machine.

## Phase 1: Commit message

**Step 1.1** Record: [ALSA: hda/realtek] [verb "Add fixup"] Adds a pin-
config quirk so the Huawei MateBook X Pro 2019 (MACHR-WX9) plays on all
four speakers and its internal mic works.

**Step 1.2** Record:
- Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222126 (a bug
  filed by a user)
- Signed-off-by: Zhang Heng (Kylin, author); Signed-off-by: Takashi Iwai
  (ALSA maintainer)
- Link: patch.msgid.link/20261017095400.350164-1-zhangheng@kylinos.cn
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable tags.
  That is expected for this review, and the bugzilla shows the reporter
  tested it.

**Step 1.3** Record:
- **Bug 1:** the BIOS pin table disables the main speaker pair on pin
  0x14, so only the tweeters on 0x1b play.
- **Bug 2:** presence detect on the headset-mic pin 0x19 is broken. It
  reports "plugged" with the jack empty, so auto-mic moves capture to
  the empty jack and the internal mic goes silent.
- **Fix:** reuse the MACH_WX9 pin table, set 0x19 to 0x04a11140 (no
  presence detect), and chain to ALC269_FIXUP_HEADSET_MODE.
- **Symptoms:** half the speakers missing and a silent internal mic.

**Step 1.4** Record: this is a plain hardware quirk, not a fix in
disguise. It fixes broken audio on one laptop model.

## Phase 2: Diff analysis

**Step 2.1** Record: one file, sound/hda/codecs/realtek/alc269.c,
+20/-0. It adds one enum value, one entry in `alc269_fixups[]` and one
line in `alc269_fixup_tbl[]`. Scope: a quirk addition in a single file.

**Step 2.2** Record:
- **Enum:** new ID `ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS`.
- **Fixup table:** an HDA_FIXUP_PINS entry. It is identical to MACH_WX9
  except 0x19 = 0x04a11140, and it chains to ALC269_FIXUP_HEADSET_MODE.
- **Quirk table:** SSID 19e5:3e13 now maps to the new fixup. Before,
  this SSID only matched the vendor-wide entry
  `SND_PCI_QUIRK_VENDOR(0x19e5, "Huawei Matebook",
  ALC255_FIXUP_MIC_MUTE_LED)`.

**Step 2.3** Record: category (h), hardware workaround. It corrects the
BIOS pin table and disables the false jack detect for one PCI SSID.

**Step 2.4** Record:
- The data is obviously correct. The pin values copy the existing
  MACH_WX9 table, and the 0x100 NO_PRESENCE bit follows the pattern used
  elsewhere in the file.
- The chain keeps the mic-mute LED: in this tree
  ALC269_FIXUP_HEADSET_MODE chains to ALC255_FIXUP_MIC_MUTE_LED (lines
  4897-4902), so the behaviour the vendor quirk gave before is not lost.
- Only a machine with PCI SSID 19e5:3e13 can be affected, so regression
  risk is essentially nil.

## Phase 3: Git history

**Step 3.1** Record: the Huawei entries around the insertion point blame
to aeeb85f26c3bbe (Takashi Iwai, 2025-07, the codec file split).
MACH_WX9_PINS goes back to sound/pci/hda/patch_realtek.c (0fbf21c3b36a9
era). The surrounding code has been stable for a long time.

**Step 3.2** Record: there is no Fixes: tag. It is a quirk for a machine
that never had one.

**Step 3.3** Record:
- The local file's recent history is all independent quirk additions.
- The patch is standalone, not part of a series.
- The later upstream commit f82a447ceebd1 (MateBook X Pro 2020) cites
  this fixup as the model for its own. It is a separate quirk, not a fix
  of this one, and is not needed here.

**Step 3.4** Record: Zhang Heng regularly sends HDA quirks (e.g.
e23a825dcd530, 763183f76d6bc). Takashi Iwai, the maintainer, applied
this one.

**Step 3.5** Record: no dependencies. Every symbol it uses already
exists in this tree: ALC269_FIXUP_HEADSET_MODE (line 4120 enum, 4897
table) and ALC256_FIXUP_HUAWEI_MACH_WX9_PINS (4234 and 4925).

## Phase 4: Mailing list and bug report

**Step 4.1** Record: `b4 dig -a` found a single revision, v1 on
2026-10-17, and the committed version is that v1. Takashi replied on
2026-10-18: "Applied to for-next branch. Thanks." There were no
objections or NAKs.

**Step 4.2** Record: the ALSA maintainer applied it directly.

**Step 4.3** Record: bugzilla 222126 has 11 comments.
- The reporter's machine: MACHR-WX9, ALC256, codec SSID 19e5:3223, PCI
  SSID 19e5:3e13.
- The reporter tested several variants with a 1 kHz tone recorded
  through the internal mic and a headset. With only the MACH_WX9 pins,
  the false "Mic Jack" reading silenced the internal mic.
- The final patch (attachment 311150) was tested on a 7.0.14 module.
  Headset mic and internal mic both work, output switches to headphones
  correctly, and dmesg shows the fixup being picked for SSID 19e5:3e13.

**Step 4.4** Record: standalone patch, no series.

**Step 4.5** Record: I did not search lore/stable for earlier stable
discussion. A follow-up search upstream for a commit that cites
11bdeb33df05 as fixed found nothing.

## Phase 5: Code semantics

**Steps 5.1-5.4** Record: no functions change; only data tables do. The
fixup runs at codec probe through the normal `snd_hda_pick_fixup()` path
and only when the PCI SSID is 19e5:3e13. It is reached on every boot of
that laptop.

**Step 5.5** Record: the same pattern (a Huawei pin table plus 0x19
NO_PRESENCE chained to headset mode) appears in sibling fixups, and
later upstream in f82a447ceebd1.

## Phase 6: Local tree

**Step 6.1** Record: the driver and every referenced fixup exist in
v7.3.6. Nothing in the tree matches 0x3e13 or 0x3223 yet, so this
machine currently gets only the vendor-wide mic-mute-LED quirk and has
the bug.

**Step 6.2** Record: `git apply --check` against v7.3.6 succeeds. All
three hunks apply with offsets (-89, -94, -140) and no fuzz or
conflicts.

**Step 6.3** Record: no earlier or alternative fix for this machine is
in the tree.

## Phase 7: Subsystem

**Step 7.1** Record: sound/hda Realtek codec driver. PERIPHERAL in
general, but the most common laptop audio codec family.

**Step 7.2** Record: very active. Quirk additions land constantly and
routinely go to stable.

## Phase 8: Impact and risk

**Step 8.1** Record: only owners of the Huawei MateBook X Pro 2019 (PCI
SSID 19e5:3e13) are affected.

**Step 8.2** Record: the bug hits on every boot and needs no special
trigger.

**Step 8.3** Record: the failure is that two of four speakers are silent
and the internal mic does not work while the jack is empty. It is a
functional hardware failure. On the stable-severity scale it is a quirk-
class hardware enablement fix.

**Step 8.4** Record: benefit is high for the affected users. Risk is
very low: 20 lines of table data limited to one SSID.

## Phase 9: Synthesis

**Step 9.1**

For backporting:
- It is a classic codec pin quirk, an explicit exception category for
  stable.
- It fixes broken speakers and a silent internal mic on a real laptop.
- The user who filed the bug tested it on the hardware.
- The ALSA maintainer applied it.
- It applies cleanly to v7.3.6 with no prerequisites.

Against: nothing found.

Unresolved: I did not search the stable lore archive for earlier
discussion.

**Step 9.2**
1. Obviously correct and tested: PASS. The pin table is copied from an
   existing fixup, and the bugzilla records hardware testing.
2. Real bug: PASS. Bugzilla 222126.
3. Important issue: PASS under the quirk exception. Audio hardware does
   not work properly.
4. Small and contained: PASS. +20 lines, one file, one SSID.
5. No new features or APIs: PASS. A quirk entry only.
6. Applies to the local tree: PASS. Clean apply verified.

**Step 9.3** Record: hardware quirk/workaround (an audio codec quirk in
the Realtek driver).

**Step 9.4** Decision: YES.

**Why it matters for stable users:** without this fix, owners of this
laptop get only the tweeters and lose the internal mic unless they
override the model by hand. The fix is data-only and limited to one PCI
SSID, so it cannot affect any other machine. It also keeps the mic-mute
LED that the vendor-wide quirk provided, because HEADSET_MODE chains to
MIC_MUTE_LED.

## Verification
- [Phase 1] Read the commit message of upstream 11bdeb33df051: Closes:
  bugzilla 222126; SoBs from Zhang Heng and Takashi Iwai.
- [Phase 2] Diff is +20/-0 in alc269.c: an enum, a fixup entry and a
  quirk line, with no code logic.
- [Phase 2] Read lines 4890-4945 locally: ALC269_FIXUP_HEADSET_MODE
  chains to ALC255_FIXUP_MIC_MUTE_LED, so the LED is kept.
- [Phase 3] `git blame` on the Huawei quirk lines: aeeb85f26c3bbe
  (2025-07). The MACH_WX9 lineage goes back to patch_realtek.c.
- [Phase 3] `git log --grep=11bdeb33df05 origin/master`: no upstream
  follow-up fixes.
- [Phase 3] f82a447ceebd1 is a later, separate quirk for a different
  model and not a prerequisite.
- [Phase 4] `b4 dig -a`: a single v1 revision, matching what was
  committed.
- [Phase 4] Thread mbox: Takashi Iwai, "Applied to for-next branch.
  Thanks."; no objections.
- [Phase 4] Bugzilla REST API: the reporter tested attachment 311150 on
  7.0.14 and both internal and headset mic work; the PCI SSID is
  19e5:3e13.
- [Phase 6] `git describe HEAD` gives v7.3.6.
- [Phase 6] grep: all referenced fixups exist, and no existing entry
  matches 0x3e13 or 0x3223.
- [Phase 6] `git apply --check`: all three hunks apply cleanly with
  offsets.
- [Phase 6] `git merge-base --is-ancestor`: 11bdeb33df051 is not in
  HEAD.
- UNVERIFIED: earlier stable-list discussion of this bug (not searched).
  It does not affect the decision.

**YES**

 sound/hda/codecs/realtek/alc269.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index a9de50430f1c8..d33fd33244981 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4304,6 +4304,7 @@ enum {
 	ALC255_FIXUP_DUMMY_LINEOUT_VERB,
 	ALC255_FIXUP_DELL_HEADSET_MIC,
 	ALC256_FIXUP_HUAWEI_MACH_WX9_PINS,
+	ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS,
 	ALC298_FIXUP_HUAWEI_MBX_STEREO,
 	ALC295_FIXUP_HP_X360,
 	ALC295_FIXUP_HP_PAVILION_X360,
@@ -5015,6 +5016,24 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC255_FIXUP_MIC_MUTE_LED
 	},
+	[ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS] = {
+		.type = HDA_FIXUP_PINS,
+		.v.pins = (const struct hda_pintbl[]) {
+			{0x12, 0x90a60130},
+			{0x13, 0x40000000},
+			{0x14, 0x90170110},
+			{0x18, 0x411111f0},
+			{0x19, 0x04a11140}, /* use as headset mic, without its own jack detect */
+			{0x1a, 0x411111f0},
+			{0x1b, 0x90170112},
+			{0x1d, 0x40759a05},
+			{0x1e, 0x411111f0},
+			{0x21, 0x04211020},
+			{ }
+		},
+		.chained = true,
+		.chain_id = ALC269_FIXUP_HEADSET_MODE
+	},
 	[ALC298_FIXUP_HUAWEI_MBX_STEREO] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc298_fixup_huawei_mbx_stereo,
@@ -8618,6 +8637,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x19e5, 0x3204, "Huawei MACH-WX9", ALC256_FIXUP_HUAWEI_MACH_WX9_PINS),
 	SND_PCI_QUIRK(0x19e5, 0x320f, "Huawei WRT-WX9 ", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x19e5, 0x3212, "Huawei KLV-WX9 ", ALC256_FIXUP_ACER_HEADSET_MIC),
+	SND_PCI_QUIRK(0x19e5, 0x3e13, "Huawei MACHR-WX9", ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS),
 	SND_PCI_QUIRK(0x1a58, 0x2023, "Razer Blade 16 (2025)",
 		      ALC298_FIXUP_RAZER_BLADE16_2025_PINS),
 	SND_PCI_QUIRK(0x1a58, 0x300e, "Razer Blade 16 (2025)",
-- 
2.53.0

