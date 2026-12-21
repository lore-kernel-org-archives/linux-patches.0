Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875206;
	b=AInzwvRCns2vKh56tNvhseKoyS+f+Mg8Kz6IPV2+ZxfRONiVlT3Fl4y1hp7Cp2lHIluV
	 ZHhEDVkofJ7V65wtLyYu51ERrbSAbmZ+5N90i5P4psigHH8VIhXK69QCHFd/Bjuum7AO2
	 Ap8K5FEBHwQHZM0/cK71+saA8/UP+EFF6a1f/L3uJYDd+C66olaSCvUgOWdl4CEGy2Prl
	 qnBfTecZQVUl4j2ZQy5Z4ntkeFKSczG/jsltPdwXGK9pKHpya/gA9F/owRTu44XQnfUxi
	 ion+4WlpnkRU2ZqETPjDSBhqhRlDi0+9sVLJcFC4gI2nG+QNaTxcv9qJhMsUP6gqn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=aigJWO/2GlzJ+XQR6vtOn3T5tVJQWB3A6uKOI3PG8lI=;
	b=Vp6vq9R3m3LrwF5T+TASAa+jYvkGzFaaaUDv45jLPI+/goj/EDf9BZTytYMN+ay0ni8O
	 ItwCp642R4vmm82w1jcLaam9uLiWMudlOVQKZ1uvDkKJuqmMfQD9m8Pkm09YaWF4CfQlM
	 NnsbHfzHXpjCnTJJXB51sOZnRZBQGmFn0MMjnz+NVZyKChEzhnlSemSBmYc2R9IjikslA
	 N7CB12GNyhyanT7OAWe58XjJ2tRmJlNUSJtkntDBF96FiyrADObj3KL32WI3PD5TzLE5K
	 JYzrjZD+G1chLTN7yu/FbeeLfgjWUo+XnrXGc8xyns2FFNTZNFAgMsdnkQYjzVPgobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kkVZ8/6M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD838606AB19;
	Mon, 21 Dec 2026 17:46:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kkVZ8/6M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A51B11F000DA;
	Mon, 21 Dec 2026 17:46:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875206;
	bh=aigJWO/2GlzJ+XQR6vtOn3T5tVJQWB3A6uKOI3PG8lI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kkVZ8/6MLxR11yUoHGb6Jfr+/G1/mLFH+5enPG5sAg0y5tztS6pIJymgH0pjpkpXB
	 qZJV5hDuGXft+xRWHA2BUZ2nz8TkFIjejl3FE/vn+SlBRn53z07WNf+PIFoWzCSP22
	 zZtd52slyReLQVBHBoDR7kKTpdGF0a/1lYEQ9xu0dViIAws6my6W7j9tUEh7tbCX6G
	 7pCcuomTZtEyeYz0lIhaXzjmxnxPpSNkm1CqVm3opB1KDosqBr9vpCjf+Y3Qd3uk/g
	 0M5V5ueV0KS+XtI0rhp9Z1CVHf9TRsXmpoqvFihC3kwMPnZ7/fkHDzq4ASuX+0yl1l
	 yXG8hx/GCj97A==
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
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Add quirk for HP Pavilion AiO 24 (ALC225)
Date: Mon, 21 Dec 2026 12:06:53 -0500
Message-ID: <20261221171316.1184659-1098-sashal@kernel.org>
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

From: Zhang Heng <zhangheng@kylinos.cn>

[ Upstream commit fd47de58575a27869357a5ca2435f9b58c01b643 ]

The HP Pavilion AIO 24-xa0xxx (codec SSID 103c:84ee) uses the ALC225
codec. The internal speakers produce no sound without a
machine-specific fixup.

Add a HDA_CODEC_QUIRK for this codec SSID using
ALC225_FIXUP_HP_AIO_SPK so the speaker output works correctly.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=221616
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261022031113.163632-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for v7.3.6. The patch is a one-line hardware quirk that
makes the internal speakers work on the HP Pavilion AiO 24-xa0xxx. It
applies cleanly here, and the fixup it reuses is already in this tree.

## Phase 1: Commit message forensics
- **1.1** Record: [ALSA: hda/realtek] [Add] [quirk entry so the HP
  Pavilion AiO 24-xa0xxx (codec SSID 103c:84ee) gets the existing
  ALC225_FIXUP_HP_AIO_SPK fixup].
- **1.2** Record: tags are `Link:` bugzilla #221616, the author's SoB
  (Zhang Heng, kylinos), `Link:` patch.msgid, and the maintainer's SoB
  (Takashi Iwai). There is no Fixes:, Reported-by:, Tested-by: or Cc:
  stable tag, which is expected for a candidate here.
- **1.3** Record: without a machine-specific fixup the internal speakers
  are silent. The fix adds a codec-SSID quirk pointing at an existing
  fixup. No versions are named.
- **1.4** Record: this is not a disguised fix. It is an ordinary quirk-
  table entry, which is an explicit stable exception category.

## Phase 2: Diff analysis
- **2.1** Record: one file, `sound/hda/codecs/realtek/alc269.c`, +1/-0.
  The only change is one entry in the `alc269_fixup_tbl[]` table.
  Surgical.
- **2.2** Record: before, a machine with codec SSID 103c:84ee had no
  fixup (speakers silent). After, it gets ALC225_FIXUP_HP_AIO_SPK, an
  HDA_FIXUP_VERBS fixup that writes COEF 0x10 = 0x0220 on vendor widget
  0x20.
- **2.3** Record: category is (h) hardware workaround, a quirk table
  entry.
- **2.4** Record: obviously correct. `snd_hda_pick_fixup()`
  (`sound/hda/common/auto_parser.c:1022-1035`) scans the table in order,
  and a `match_codec_ssid` entry only matches on the codec SSID. The odd
  position (between 0x8e43 and 0x8e60) therefore only matters for
  machines with this exact codec SSID. Nothing else in the tree uses
  0x84ee. The regression risk is essentially limited to this one
  machine.

## Phase 3: Git history
- **3.1** Record: the fixup `ALC225_FIXUP_HP_AIO_SPK` (alc269.c:4256,
  5851) was added by 763183f76d6bc ("Add quirk for HP Pavilion AiO 24
  speaker", 103c:85ba). That commit is an ancestor of v7.3, so it is in
  this tree.
- **3.2** Record: no Fixes: tag. The bug is missing hardware support,
  not a regression.
- **3.3** Record: the upstream commit is fd47de58575a2, first in
  next-20261026 and present in origin/master (v7.4-rc5). It is
  standalone. The only prerequisite, 763183f76d6bc, is in this tree.
- **3.4** Record: Zhang Heng is a frequent realtek quirk contributor. He
  also wrote the prerequisite and other HP/Acer quirks here.
- **3.5** Record: no other dependencies. `git apply --check` on v7.3.6
  succeeds (hunk at offset -170, no fuzz).

## Phase 4: Mailing list and external research
- **4.1** Record: `b4 dig` found it as `[PATCH 2/2]` (v1, 2026-10-22),
  the only revision. Takashi Iwai replied "Applied both patches now."
  Patch 1/2 is an unrelated ASUS VivoBook X509JB mic quirk, so this one
  stands alone. There were no NAKs or objections.
- **4.2** Record: the subsystem maintainer (Takashi Iwai) applied it.
- **4.3** Record: bugzilla #221616 (REST API):
  - Comment 0: on an untainted kernel the internal speakers only pop and
    give no audio.
  - Comment 5: the author suggested the COEF 0x10 = 0x220 verb.
  - Comment 8: the reporter confirmed that "the two commands thankfully
    allow for speaker output."
  - Comment 16: the author submitted "the patch that restores the
    speakers".
  - Later comments discuss a separate boot/shutdown pop.
- **4.4** Record: a later series (2026-10-29) proposed a depop rework of
  this fixup plus an `alc225_shutup` change. Takashi questioned the 1/2
  because it affects every ALC225 device. The author said he would
  rework it into one quirk-specific patch. None of it is in
  origin/master as of v7.4-rc5. That work targets a separate pop-noise
  issue and does not affect whether this patch makes the speakers work.
- **4.5** Record: a lei search of the stable list for "Pavilion AiO 24"
  found nothing.

## Phase 5: Code semantic analysis
- **5.1** Record: no functions are modified, only table data.
- **5.2–5.4** Record: the table is used by `snd_hda_pick_fixup()` during
  realtek codec probe. The fixup's verbs are applied at codec init and
  resume. It runs only on the matching machine, at probe and resume, and
  is not reachable from userspace.
- **5.5** Record: the sibling entry `HDA_CODEC_QUIRK(0x103c, 0x85ba, "HP
  Pavilion AiO 24", ALC225_FIXUP_HP_AIO_SPK)` already exists in this
  tree (line 7565), so this is the same fix on a sister SKU.

## Phase 6: The local tree
- **6.1** Record: the tree is v7.3.6. The file, the fixup enum and its
  definition all exist, so the bug (no quirk for 103c:84ee) is present.
- **6.2** Record: clean apply was verified with `git apply --check`.
- **6.3** Record: the candidate is not in HEAD (`merge-base --is-
  ancestor` fails), and no 0x84ee entry exists.

## Phase 7: Subsystem context
- **7.1** Record: sound/hda realtek codec driver, rated IMPORTANT
  (widely used laptop and desktop audio). The change itself is machine-
  specific.
- **7.2** Record: very active. Quirk additions land almost daily and
  routinely go to stable.

## Phase 8: Impact and risk
- **8.1** Record: affects owners of the HP Pavilion AiO 24-xa0xxx only.
- **8.2** Record: triggers on every boot for those users.
- **8.3** Record: internal speakers give no sound output, a total loss
  of a core device function. Severity is MEDIUM–HIGH for affected users
  (not a crash).
- **8.4** Record: benefit is high for affected users. Risk is very low:
  one table line, an existing fixup already used for the sister SKU, and
  matching limited to one codec SSID.

## Phase 9: Synthesis
- **9.1** For: real user bug with reporter confirmation, maintainer-
  applied, a one-line quirk, the prerequisite fixup is already in v7.3,
  clean apply, and the sister SKU already uses the same fixup. Against:
  no Tested-by on the commit itself, although the reporter tested the
  exact verbs. A separate boot/shutdown pop remains unfixed upstream,
  but that does not hurt this fix.
- **9.2** Stable rules:
  1. Obviously correct and tested: PASS (reporter tested the verbs,
     maintainer applied).
  2. Real bug: PASS.
  3. Important: PASS (non-working speakers; hardware quirk exception).
  4. Small: PASS (+1 line).
  5. No new features or APIs: PASS.
  6. Applies to the local tree: PASS (verified).
- **9.3** Record: exception category is hardware quirk (audio codec
  quirk).
- **9.4** Decision: backport.

## Verification
- [Phase 1] Read the full upstream commit fd47de58575a2 with `git show`.
  Tags match the candidate.
- [Phase 2] Confirmed `ALC225_FIXUP_HP_AIO_SPK` is a COEF 0x10 = 0x0220
  verb fixup (alc269.c:5851-5858). Read `snd_hda_pick_fixup()` to
  confirm linear, codec-SSID-specific matching.
- [Phase 3] `git log -S` traced the fixup to 763183f76d6bc. `git merge-
  base --is-ancestor 763183f76d6bc v7.3` succeeds, so the prerequisite
  is in the base release.
- [Phase 3] `git describe --contains fd47de58575a2` gives next-20261026.
  The commit is in origin/master (v7.4-rc5).
- [Phase 4] `b4 dig -a`: single v1 revision, PATCH 2/2. A lei thread
  fetch shows Takashi's "Applied both patches now".
- [Phase 4] Bugzilla 221616 REST comments: the reporter confirmed
  speaker output with the COEF verbs (comment 8).
- [Phase 4] Read the later depop series and Takashi's concern about it.
  `git grep` of origin/master shows the fixup is still the static verb
  table, so no follow-up has landed.
- [Phase 4] lei search of the stable list: no prior discussion.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds. The candidate is not in HEAD and no 0x84ee entry exists.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 0f72a19ed1c3e..ff7ca083fc4c8 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8056,6 +8056,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8e3a, "HP Agusta", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e3b, "HP OmniBook 7", ALC245_FIXUP_CS35L41_I2C_2_MUTE_MICMUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e43, "HP Laptop 15-fd2xxx", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
+	HDA_CODEC_QUIRK(0x103c, 0x84ee, "HP Pavilion AiO 24", ALC225_FIXUP_HP_AIO_SPK),
 	SND_PCI_QUIRK(0x103c, 0x8e60, "HP OmniBook 7 Laptop 16-bh0xxx", ALC245_FIXUP_CS35L41_I2C_2_MUTE_LED),
 	SND_PCI_QUIRK(0x103c, 0x8e61, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x103c, 0x8e62, "HP Trekker ", ALC287_FIXUP_CS35L41_I2C_2),
-- 
2.53.0

