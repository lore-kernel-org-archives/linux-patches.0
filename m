Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875037;
	b=3djTCsyMECnedkrKD5cTMdmrp+ohhUese/iQ+HCWZTCDYbzZ2oY7q322xOpmwEaFCn45
	 EOUSglP4Z5V7o7wv59pabQqSZFIhWz4DyS0peD3zeXkWGFjOL3ti9zGCtwzszwdFqW+Fb
	 Fucfv2PYzXjEFJ/QMWZoBqj+3FctK1NBhHX/WFWL5zWugyyBFN44qTmb7TMcOzmxMa8yJ
	 3xmIhEAaUxcK/BODijE8AAOyagaobSO21vrJzmAUYUVa2+2VOLEH5iHankezw3EBcX/GW
	 S7SwFwqpO6i8XYppQWButdJC8+pyaNlUQ4oY54wlFxRbzC7tQXNTuwqi8dLyLWjO4KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=NUaf2fJSdrKBexyDSHqk4tUxStxD9MR8vlAEGLK2b2A=;
	b=eDo6qOrMKVdQmEHtGcsCE8MpsxmIOoABPZdOSn2nR6CYoihtrnvU6JsWA8H6OVEDFN3L
	 c8J3PYTcc1HB4mbpA6pTMftSeFbrdr7ieaMerCC+ydpoRuV25rJVsq2XODSPAO5X4QFD4
	 Rle8tCe1sg/8HNexj5wqJOo3vee62HQlWXU2EXd3Xh/NkZr07e9SCQ1IpyLFSsnUFavNw
	 xU1pWqYliXvGjmtM3h2kRkuS2M7IHU+8o0uPOvhLH4WGLkFVpmdmu3FaEUMVxvA8gh1BO
	 jhAv6lFHzU7q+paUtMij7Catacui16xyqwvmqzPTdl1wP7WRB3USnL/OWBScUAxitlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hnn6zFkS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC0D60C8562;
	Mon, 21 Dec 2026 17:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hnn6zFkS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0565A1F00AC4;
	Mon, 21 Dec 2026 17:43:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875037;
	bh=NUaf2fJSdrKBexyDSHqk4tUxStxD9MR8vlAEGLK2b2A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hnn6zFkSX18g565uoAEVOn7XxxcNdP8VOPraPmFMinBuny8JZFi4TFk0h0RMW75IQ
	 vH33br+qlH+EnFeUGbSg0pJR94EOvtvfFQ0EoC/yGGIPp0SjjbQMEi2j8xxKJTHeSQ
	 Oxi53KVAExdgyUeQXTZFFTYwd/w7zW7BSJv08qbQiAcg3RqpnRsDbvtnNFUfrWdRCZ
	 CR5Rlia6MsEMk4HN9+4DSYpbGRZU6tNG09YiSWQXui3IodlH67FjkouUKUx8NOjwWA
	 tgYRpzUMfdhmhaUqZoHR+scMXGuArU1iOgSieLDfRUJUZw+i12X+e+0xPaGkoVJP+O
	 kk+KNcRtMlfuw==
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
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Add support for HP OmniBook 7 14-hg0xxx
Date: Mon, 21 Dec 2026 12:05:20 -0500
Message-ID: <20261221171316.1184659-1005-sashal@kernel.org>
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

[ Upstream commit 85ef6509bfc1eb41743ea333bf6854b2eed2f9be ]

The HP OmniBook 7 14-hg0xxx (SSID 103C8F07) uses two CS35L41
amplifiers connected via I2C. The left speaker works, but the right
speaker is silent because the cs35l41-hda driver fails to probe with
-EINVAL:

  cs35l41-hda i2c-CSC3551:00-cs35l41-hda.0: Failed property cirrus,dev-index: -22
  cs35l41-hda i2c-CSC3551:00-cs35l41-hda.0: error -EINVAL: Platform not supported
  cs35l41-hda i2c-CSC3551:00-cs35l41-hda.0: probe with driver cs35l41-hda failed with error -22

Add the missing SSID entry to the CS35L41 configuration and property
tables, using the generic DSD configuration and the same parameters as
other HP laptops (e.g. 103C8CDE). This allows both amplifiers to probe
and restores the right speaker.

Tested on HP OmniBook 7 14-hg0xxx (SSID 103C8F07).

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222124
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Link: https://patch.msgid.link/20261016130219.690074-1-zhangheng@kylinos.cn
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Verdict for 7.3.6: YES

This adds a quirk-table entry so a specific laptop's second speaker
amplifier can probe. That falls under the stable exception for hardware
quirks and IDs. Two cautions for the backport: it does not apply cleanly
here, and a later upstream commit corrects one value in the line it
adds.

### Phase 1: Commit message
- **1.1 Subject.** Subsystem "ALSA: hda: cs35l41". Verb "Add support".
  It enables a machine whose firmware lookup data (SSID) is missing from
  the driver's tables. **Record:** quirk/ID addition for HP OmniBook 7
  14-hg0xxx (SSID 103C8F07).
- **1.2 Tags.**
  - Closes: bugzilla.kernel.org #222124
  - Signed-off-by: Zhang Heng (author) and Takashi Iwai (sound
    maintainer)
  - Link: patch.msgid.link/20261016130219.690074-1-zhangheng@kylinos.cn
  - None of Fixes:, Reported-by:, Tested-by: tags, Reviewed-by: or Cc:
    stable. The body does say "Tested on HP OmniBook 7 14-hg0xxx".
  - **Record:** a user-filed bugzilla, author-tested on the real
    hardware, applied by the maintainer.
- **1.3 Body.** The right speaker is silent because cs35l41-hda fails to
  probe. The log shows "Failed property cirrus,dev-index: -22", then
  "Platform not supported", then "probe ... failed with error -22". The
  fix adds the SSID to the config table and the property table using
  `generic_dsd_config`, with the same parameters as 103C8CDE.
  **Record:** the laptop's ACPI `_DSD` lacks usable CS35L41 properties,
  so without an override entry one amplifier never probes and half the
  speakers produce no sound.
- **1.4 Hidden fix?** Not hidden. This is an explicit hardware-
  enablement quirk for broken firmware. **Record:** hardware quirk /
  workaround category.

### Phase 2: Diff
- **2.1 Scope.** One file, +2 lines: one row in `cs35l41_config_table[]`
  and one in `cs35l41_prop_model_table[]`. No code change. **Record:**
  single-file data-only change.
- **2.2 Flow.**
  - Before: for SSID 103C8F07, `cs35l41_add_dsd_properties()` finds no
    row and returns -ENOENT. The driver then falls back to
    `cs35l41_hda_parse_acpi()`, which fails at "cirrus,dev-index"
    (cs35l41_hda.c:1814/1906/1938).
  - After: the lookup finds the row, `generic_dsd_config()` fills
    `hw_cfg` from the table, and probe succeeds.
  - The new row is only used when the SSID matches.
  - **Record:** affects only probe on this one SSID.
- **2.3 Mechanism.** **Record:** category h (hardware workaround / quirk
  table entry).
- **2.4 Quality.** The parameters are identical to existing HP 2-amp
  INTERNAL-boost entries. No other machine can be affected because
  matching is an exact `strcasecmp` on the SSID. **Record:** obviously
  correct, essentially zero regression risk.
  - One caveat: Cirrus later corrected this row's boost peak from 3900
    to 4000 mA (mainline 2aa774d278af7, see 3.3).

### Phase 3: Git history
- **3.1 Blame.** The `generic_dsd_config` / override infrastructure is
  long established and present in this tree. The Realtek codec quirk for
  this machine, `SND_PCI_QUIRK(0x103c, 0x8f07, "HP Agusta G7KX",
  ALC287_FIXUP_CS35L41_I2C_2)` at
  `sound/hda/codecs/realtek/alc269.c:7926`, came from 8dbbd39d0605b9
  (2026-03-30) and is in 7.3.6. **Record:** 7.3.6 already routes this
  laptop to cs35l41 but lacks the property override, so the bug is live
  here.
- **3.2 Fixes: tag.** Not applicable: there is none.
- **3.3 Related history.** In mainline, before this commit, the file got
  7cd9f9f4e1f5f, 12455e2b8c3ae and e72cc359a603d (which adds 103C8E60).
  After it came fd86c06ad6147, e0f6c0c60adc7, and 2aa774d278af7
  ("Correct Boost values for several laptops with overridden ACPI").
  That last one changes 103C8F07's peak from 3900 to 4000 and also
  touches 103C8CDD/8CDE/8E60. None of these are in 7.3.6. **Record:**
  standalone; there is one follow-up correction worth noting.
- **3.4 Author.** Zhang Heng (Kylin) is an occasional HDA quirk
  contributor. The patch was applied by the subsystem maintainer.
- **3.5 Dependencies.** Nothing is needed functionally. The diff context
  includes the 103C8E60 line, which does not exist in 7.3.6. **Record:**
  no functional prerequisites; context conflict only.

### Phase 4: Mailing list
- **4.1** `b4 dig -a`: one revision only (v1, 2026-10-16). Takashi Iwai
  replied "Applied to for-next branch now." There were no objections,
  NAKs or stable discussion.
- **4.2** The patch went to linux-sound and was applied by the
  maintainer.
- **4.3** I did not fetch the bugzilla page; its contents are
  UNVERIFIED. A lore search for 103C8F07 found linux-firmware 20260410
  update mails that mention the SSID, so DSP firmware for this machine
  appears to be distributed. Only the subject matched; I did not open
  those mails.
- **4.4** The boost-correction thread: Stefan Binding (Cirrus) posted it
  and Takashi applied it, with no stable tag.
- **4.5** No stable-list discussion found.

### Phase 5: Code semantics
- **5.1** No functions change; two static tables are extended.
- **5.2** Lookup happens in `cs35l41_add_dsd_properties()`, called from
  the cs35l41 HDA probe path (cs35l41_hda.c:1938). It runs once per
  amplifier at device probe.
- **5.3** `generic_dsd_config()` matches the SSID, checks the ACPI
  companion, adds GPIO mappings if `_DSD` is absent, and fills `hw_cfg`.
- **5.4** Reached at boot or module load on this laptop. No userspace
  trigger is needed: it is always hit on this machine.
- **5.5** Dozens of identical HP and ASUS rows exist. This is the
  standard pattern, and such rows have routinely gone to stable.

### Phase 6: This tree (v7.3.6)
- **6.1** The file and infrastructure exist. 103C8F07 is absent from
  both tables, and the Realtek-side quirk is present, so the bug is
  present here.
- **6.2** `git apply --check` fails on context. `patch -F3` succeeds but
  drops the rows at arbitrary positions (after 104312AF and after
  10431EE2). That works, because lookup is a linear search over the
  whole table, but it is sloppy. **Record:** trivial manual backport:
  insert both rows directly after 103C8CDE.
- **6.3** No earlier fix for this SSID exists in the tree.

### Phase 7: Subsystem
- **7.1** HDA side-codec driver for CS35L41 amplifiers on specific
  laptops. **Record:** PERIPHERAL, limited to one hardware model.
- **7.2** The tables are very actively extended, with frequent SSID
  additions.

### Phase 8: Impact and risk
- **8.1** Affects owners of the HP OmniBook 7 14-hg0xxx only.
- **8.2** Triggers on every boot on that machine.
- **8.3** Failure mode: one internal speaker is permanently silent.
  **Record:** MEDIUM; a functional hardware defect, not a crash.
- **8.4** Benefit: restores audio on a shipping laptop. Risk: about
  zero, since it is a data-only row matched by an exact SSID.
  **Record:** favourable.
  - The boost peak this patch sets (3900 mA) is lower than the 4000 mA
    Cirrus later declared correct. I have not verified what practical
    effect a 100 mA lower peak limit has.

### Phase 9: Synthesis
- **For:**
  - Standard hardware-quirk exception.
  - Tested on the real hardware and applied by the maintainer.
  - 2 data lines, and the bug is live in 7.3.6.
- **Against:**
  - Needs a trivial context adjustment.
  - The boost value was later revised by 2aa774d278af7. If 2aa774d278af7
    is also considered, its 103C8F07 hunk would need adapting for 7.3.y
    (it also changes 103C8E60, which is absent here).
- **Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (tested on the hardware) |
| 2 | Real bug | PASS (bugzilla #222124, right speaker dead) |
| 3 | Important | PASS (falls under the quirk exception: hardware non-
functional) |
| 4 | Small | PASS (+2 lines) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS with a trivial context fix |

- **Exception category:** hardware quirk / workaround.

### Verification
- [Phase 6] `git describe HEAD` gives v7.3.6; Makefile is 7.3.6.
- [Phase 6] `grep` found no 103C8F07 and no 103C8E60 in the local file;
  103C8CDE is at lines 87 and 513.
- [Phase 3] `git blame` on `alc269.c:7926`: the 0x8f07 CS35L41_I2C_2
  quirk is from 8dbbd39d0605b9, an ancestor of HEAD.
- [Phase 3] `git merge-base --is-ancestor`: none of 7cd9f9f4e1f5f,
  12455e2b8c3ae, e72cc359a603d, fd86c06ad6147, e0f6c0c60adc7 or
  2aa774d278af7 is in the tree.
- [Phase 3] `git show 2aa774d278af7`: changes 103C8F07 from 3900 to 4000
  mA. No stable tag. It is in next-20261119.
- [Phase 3] Upstream commit 85ef6509bfc1e, first in next-20261019.
- [Phase 2/5] Read `cs35l41_add_dsd_properties()` and
  `generic_dsd_config()`: exact SSID `strcasecmp` match with a linear
  scan, and the fallback to `cs35l41_hda_parse_acpi()` that gives the
  "cirrus,dev-index" error.
- [Phase 6] `git apply --check` fails at line 86. `patch -F3` dry run on
  a copy succeeds, but the rows land in wrong positions.
- [Phase 4] `b4 dig -a`: single v1. The thread mbox has only Takashi's
  "Applied to for-next" reply.
- [Phase 4] `b4 dig` on 2aa774d278af7: Cirrus author, applied by
  Takashi, no stable discussion.
- [Phase 4] `lei` search for 103C8F07: only these patches plus linux-
  firmware 20260410 mails (subject match only, not opened).
- UNVERIFIED: the bugzilla #222124 contents; the practical audio effect
  of a 3900 vs 4000 mA boost peak.

**YES**

 sound/hda/codecs/side-codecs/cs35l41_hda_property.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index 5c390ffbe74c9..c50c7e6895336 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -86,6 +86,7 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
 	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
+	{ "103C8F07", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
 	{ "104312AF", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
 	{ "10431433", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "10431463", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
@@ -543,6 +544,7 @@ static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CSC3551", "103C8CDD", generic_dsd_config },
 	{ "CSC3551", "103C8CDE", generic_dsd_config },
 	{ "CSC3551", "103C8E60", generic_dsd_config },
+	{ "CSC3551", "103C8F07", generic_dsd_config },
 	{ "CSC3551", "104312AF", generic_dsd_config },
 	{ "CSC3551", "10431433", generic_dsd_config },
 	{ "CSC3551", "10431463", generic_dsd_config },
-- 
2.53.0

