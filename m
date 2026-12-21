Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875425;
	b=Mx37/JjK7VYxzrDRku6U5+JDV501eM4aqLefivS5sk4WHnhoxKr45nCJVJLKFrhelI/H
	 AuIVpfsVz8Rs8Icyf7ttd3c6StWmX095/EO1mYe8fWqaFRwPnIR7kyEqPeNOPauPFUtr8
	 lueViStBvb+UEjWhnGh4s1vJoLKMEgqn4ezThz/xOlOTZ1TMKnJYsEgAZlNIAdpPAa7KZ
	 txim8fYTxaLZrgM3+hXeHNyKc/xKWOpNhxttgf6V3bGf/Sfw+MdQb7hUrzIkGBHN8i+Lc
	 MRnCjisaKyg+4xidNqKJ6jumLW3VXuFhuhOERqEBSjuicrC2ReOA01luYwPTjqlHksQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=ojbcg7XJ2c7ZeNcMY6kefWJZsHupPU+pgC0H02VXaC8=;
	b=yDDPEhjGZ4ud/E0N+AP5ZwDuqqfhaZygdbBQh1Ah3I50JdVPI91u9fB+AwJoizN7+BBk
	 hGOBz7RLt8d53OcJmO4gfrQ01bGNekGTKi/txyxwNgbyvPuHaRDo0sybBJ7FNje1HsHtY
	 Pn41jt6mkC9by3Jg8pZ/56/w6PU8dZa/c8YiE+1DMVMBg5Hk60eOmX/orFbbKwzpaWcqg
	 MKJyTpBObciu/otAfmM4+KSKtxZFp8V0ziRUvNbaCqBDD/HmSWXnmx1gDttfxR9zgzak1
	 MvUy/pj8O1jY0PGJRNv44TTMIdsOXFC9PTzarAcOGMJMp8cRWSIZsP/FVuuWFRQ+cqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqn7JKxJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C1A960DAA1A;
	Mon, 21 Dec 2026 17:50:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dqn7JKxJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 229D31F000DB;
	Mon, 21 Dec 2026 17:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875425;
	bh=ojbcg7XJ2c7ZeNcMY6kefWJZsHupPU+pgC0H02VXaC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dqn7JKxJsHAKc7Wl1jyFtQi0uDrakfjSWvwRZOSfQE56Ol26mIZXouB3LkZTJbG9P
	 9Po97J8nzFhybifyJ0DRdGoBpabppTAlaIGg3cD5oCtAxZQCVxEeMrQKaq/Y4JxJyA
	 GoANWwTguqKvtWEoulKBNSKU4Ho4OSwswcS/FZVvoDJow5dQzw+Lat5AsKLM2WURMO
	 c9LIlKP4L9q/ZUFuLSEX8OxSpO42t4cor7L6uH37t5Gf2iH5hWz03pXylJhcCm6GS4
	 psk4P0PoWBL1ChBs8fdI0eBaSOdmT6lV+Wvaya0QRcAE8ztYdtXEKz8UWBekPM5MFX
	 A2NmnO/7Y3lhw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ernst Persson <ernstp@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Extend quirk for HP Pavilion All-in-One 27-ca1xxx
Date: Mon, 21 Dec 2026 12:08:48 -0500
Message-ID: <20261221171316.1184659-1213-sashal@kernel.org>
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

From: Ernst Persson <ernstp@gmail.com>

[ Upstream commit 8d61d55bedb7e1ee553ec3f43a9dc0feecb9da3c ]

A quirk was added in commit 704de5697008 ("ALSA: hda/realtek: Add quirk
for HP Pavilion All-in-One 27-ca1xxx")
Also enable the quirk for the actual 89e9 model named there.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=216139
Signed-off-by: Ernst Persson <ernstp@gmail.com>
Link: https://patch.msgid.link/20261027-realtek-alc274-v1-1-c0eae15d0c55@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: 8d61d55bedb7e "ALSA: hda/realtek: Extend quirk for HP
Pavilion All-in-One 27-ca1xxx" for the 7.3.y tree (v7.3.6)

The patch adds one PCI subsystem ID, HP 103c:0x89e9, to two tables: the
Realtek fixup table and the HDA controller power_save denylist. Both
tables already hold the same quirk for the sibling board 103c:0x8a6b,
added by 704de5697008e, which is in v7.3. This is a hardware quirk for a
driver that already exists here, it applies cleanly, and it carries
almost no risk.

### Phase 1: Commit message
- **1.1 Subject.** Subsystem `ALSA: hda/realtek`, verb "Extend". It
  enables an existing quirk for one more HP All-in-One board.
- **1.2 Tags.** Link to bugzilla.kernel.org #216139. Signed-off-by Ernst
  Persson, the author. Link to the patch msgid. Signed-off-by Takashi
  Iwai, the ALSA maintainer. There is no Reported-by, Tested-by, Fixes:
  or Cc: stable.
- **1.3 Body.** It points to 704de5697008e, which added the quirk for
  0x8a6b, and says the quirk should also cover "the actual 89e9 model
  named there". In mainline, the denylist entry for 0x8a6b is already
  labelled "HP 89E9". 704de5697008e describes the symptom on this
  machine family: no sound from the internal speakers or the headphone
  jack, plus clicks and pops unless power_save is disabled.
- **1.4 Hidden fix?** No. It is openly a quirk-table addition, meant to
  make audio work on 89e9 boards.

### Phase 2: Diff
- **2.1 Scope.** Two files, +2/-0 lines, data tables only:
  - `alc269_fixup_tbl[]` in `sound/hda/codecs/realtek/alc269.c`
  - `power_save_denylist[]` in `sound/hda/controllers/intel.c`
- **2.2 Effect.** Before the patch, a 103c:89e9 machine gets no fixup
  and power_save stays on. After it, that machine gets
  `ALC274_FIXUP_HP_VERBS`: COEF writes chained to
  `ALC274_FIXUP_HP_89E9_GPIO`, which toggles GPIO to enable the amp. Its
  controller is also forced to power_save=0.
- **2.3 Category.** Hardware quirk (category h).
- **2.4 Quality.** It is obviously correct: it copies the 0x8a6b entries
  exactly. Only machines with SSID 103c:89e9 are affected, and nothing
  else in `sound/hda/` uses 89e9.

### Phase 3: Git history
- **3.1 Blame.** Both 0x8a6b lines come from 704de5697008e. `git
  describe --contains` puts that commit in next-20260722, and `merge-
  base --is-ancestor 704de5697008e v7.3` confirms it is in v7.3.
- **3.2 Fixes: target.** There is no Fixes: tag. The commit it builds
  on, 704de5697008e, is in this tree.
- **3.3 Related changes.** There are no other 89e9/ALC274 follow-ups
  between 704de5697008e and origin/master. The patch is standalone, not
  part of a series.
- **3.4 Author.** This is Ernst Persson's only commit under `sound/` in
  origin/master, so the author is most likely an affected user. The
  maintainer applied it.
- **3.5 Dependencies.** `ALC274_FIXUP_HP_VERBS`,
  `ALC274_FIXUP_HP_89E9_GPIO` and `alc274_fixup_hp_89e9_amp()` are all
  present in this tree (alc269.c:4064, 7235, 7239).

### Phase 4: Mailing list
- **4.1 Thread.** Fetched with `lei q` on msgid 20261027-realtek-
  alc274-v1-1-c0eae15d0c55@gmail.com. There was a single v1, and Takashi
  Iwai replied "Applied now. Thanks." 26 minutes after posting. There
  were no objections and no further revisions.
- **4.2 Reviewers.** The ALSA maintainer applied it directly.
- **4.3 Bug report.** bugzilla #216139 returned HTTP 403, so I could not
  read the reporter details.
- **4.4 Series.** This is a single patch.
- **4.5 Stable discussion.** None appears in the thread.

### Phase 5: Code semantics
- **5.1 Functions.** The diff changes no functions, only two tables.
- **5.2 Callers.** `alc269_fixup_tbl` is consumed by
  `snd_hda_pick_fixup()` during codec probe. `power_save_denylist` is
  consumed by `set_default_power_save()` through
  `snd_pci_quirk_lookup()`.
- **5.3 Callees.** `alc274_fixup_hp_89e9_amp()` toggles GPIO 0x03 with a
  100 ms sleep on `HDA_FIXUP_ACT_INIT`.
- **5.4 Reachability.** Both lookups run at boot and probe on the
  matching HP hardware.
- **5.5 Similar patterns.** This is the routine HP SSID-quirk pattern
  seen throughout the table.

### Phase 6: This tree
- **6.1 Code present.** The tree is v7.3.6, and both the 0x8a6b quirk
  and the fixup chain are present.
- **6.2 Applying.** `git apply --check` succeeds with only line offsets
  (-167 and -1).
- **6.3 Existing 89e9 entry.** None exists in this tree.

### Phase 7: Subsystem
- **7.1 Subsystem.** HDA Realtek codec quirks, a common driver. Each
  quirk affects only the matching hardware.
- **7.2 Activity.** Quirk additions are frequent here and routinely go
  to stable.

### Phase 8: Impact and risk
- **8.1 Who is affected.** Owners of HP Pavilion All-in-One 27-ca1xxx
  machines with SSID 103c:89e9.
- **8.2 Trigger.** Every boot on that hardware.
- **8.3 Severity.** Inferred from 704de5697008e, not checked against
  #216139: no speaker or headphone output, and pops while power_save is
  on. For those users this is MEDIUM-HIGH, because audio does not work
  at all.
- **8.4 Risk vs benefit.** Two table lines limited to one SSID, so the
  risk is very low. The benefit is working audio on real hardware.

### Phase 9: Synthesis
- **Evidence for:**
  - A standard hardware-quirk addition to an existing driver.
  - It reuses a fixup already in 7.3.
  - It applies cleanly.
  - The maintainer applied it.
  - It has a bug report link.
- **Evidence against:** none of substance. The 89e9 symptom is inferred
  from the sibling 0x8a6b commit because the bugzilla page could not be
  read.
- **Stable rules checklist:**
  1. Obviously correct: PASS. It copies the existing entries.
  2. Fixes a real bug: PASS. There is a bugzilla link, though its
     contents are unverified.
  3. Important issue: PASS, under the hardware-quirk exception (no
     audio).
  4. Small and contained: PASS, +2 lines.
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **9.3 Exception category:** hardware quirk / ID addition.

### Verification
- [Phase 1] Read the commit message: two Link tags and two SoBs, no
  Reported-by, Tested-by or Fixes:.
- [Phase 2] Diff: one `SND_PCI_QUIRK` line in each of `alc269_fixup_tbl`
  and `power_save_denylist`.
- [Phase 3] `git describe HEAD` gives v7.3.6. `merge-base --is-ancestor
  704de5697008e v7.3` gives IN-v7.3. `git log -S0x8a6b` finds only
  704de5697008e.
- [Phase 3] Read the fixup definitions in the tree:
  `ALC274_FIXUP_HP_VERBS` chains to `ALC274_FIXUP_HP_89E9_GPIO`, and
  `alc274_fixup_hp_89e9_amp()` exists.
- [Phase 3] `git log --author="Ernst Persson" origin/master -- sound/`
  returns only this commit. No follow-ups after 704de5697008e touch 89e9
  or ALC274.
- [Phase 4] `lei q` returned 3 messages: v1 only, and Takashi Iwai's
  "Applied now. Thanks."
- [Phase 5] `grep -rni 89e9 sound/hda/` finds no existing 0x89e9 SSID
  entry, only the fixup names and the "HP 89E9" label.
- [Phase 6] `git show 8d61d55bedb7e | git apply --check` succeeds with
  offsets only.
- UNVERIFIED: the contents of bugzilla #216139 (HTTP 403), so the exact
  89e9 symptom and reporter count are not confirmed. The symptom is
  inferred from the sibling commit 704de5697008e for the same machine
  family.

This is a two-line hardware quirk that extends an existing fixup,
already in this tree, to the board's other subsystem ID. It applies
cleanly and carries negligible regression risk.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 sound/hda/controllers/intel.c     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index ff7ca083fc4c8..1f028f628b369 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7864,6 +7864,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8a4f, "HP Victus 15-fa0xxx (MB 8A4F)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a50, "HP Victus 15-fa0xxx (MB 8A50)", ALC245_FIXUP_HP_MUTE_LED_COEFBIT),
 	SND_PCI_QUIRK(0x103c, 0x8a6b, "HP Pavilion All-in-One Desktop 27-ca1xxx", ALC274_FIXUP_HP_VERBS),
+	SND_PCI_QUIRK(0x103c, 0x89e9, "HP Pavilion All-in-One Desktop 27-ca1xxx", ALC274_FIXUP_HP_VERBS),
 	SND_PCI_QUIRK(0x103c, 0x8a6e, "HP EDNA 360", ALC287_FIXUP_CS35L41_I2C_4),
 	SND_PCI_QUIRK(0x103c, 0x8a74, "HP ProBook 440 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a75, "HP ProBook 450 G8 Notebook PC", ALC236_FIXUP_HP_GPIO_LED),
diff --git a/sound/hda/controllers/intel.c b/sound/hda/controllers/intel.c
index 9686684abf2e5..66b92556b5546 100644
--- a/sound/hda/controllers/intel.c
+++ b/sound/hda/controllers/intel.c
@@ -2330,6 +2330,7 @@ static const struct snd_pci_quirk power_save_denylist[] = {
 	SND_PCI_QUIRK(0x17aa, 0x5079, "Lenovo Thinkpad E15", 0),
 	/* https://bugzilla.kernel.org/show_bug.cgi?id=220694 */
 	SND_PCI_QUIRK(0x103c, 0x8a6b, "HP 89E9", 0),
+	SND_PCI_QUIRK(0x103c, 0x89e9, "HP 89E9", 0),
 	{}
 };
 
-- 
2.53.0

