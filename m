Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875219;
	b=XqWN+rhraoGgHwzvMsw/QvJBzxwgT7q+ANlTwfryjwAnvJ4+S0K38ekIHI3pfmeNIVDQ
	 AkBXxJ5sriMw4ofG/gLePc4VTtLElTNP6Zoc5vfA5H3A7lSR3+HkPWb+Q+IHJcREXHu9H
	 wl24R0ZaNjO6SZp2QXLmIUuBJboH9qsb9a9mPg5cMjTAzID3qYnUwEQYUfj5enBVb2BCE
	 0G1PTzWUO91zJtXHuvFkIvmpL/rK8h46S+HZYN6sqh73yjMHi8wJwKQhgDoAy9Fy/H+ji
	 BgIcqKvi1L34uh60fAkcs3cMm3VUQs+hhJ6ZAALQDHxPoR8YP9+klGWdeS9Ob97cL/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=vkFZxBIsEHKMY5UH/bd0UXu5CLVA7wwrjAJ91l7lr+M=;
	b=QDsqdpOg7mHLy8ZXmmjETdKZJY1sVsd291Wq+16xbG0frwrGcutZMQ1FRFBTtQlk3tlW
	 KW516dXOhN0IJcsUZ1V/GXK2rUwZ/Ek53Vute2Z4rlCEsaFCzOXvdBacwdxsrKgxBysM4
	 lHePmnqZKe5XqoUEeDls+Vr+kPVsb2NnUjRikQ2QEn1H7hJU4HJKxiU6dWfB7rloTdbYm
	 bkR3/O4MM3we7P+ZgtCVpMbutIrRFVixUxoTdFdsw2HwEoClTsF+3QP9p2r0Ch2H4/7Yc
	 I/fzcTWBwawuMwPl4f6eH8zj+vUJv+VjhGG18azu1V/fNGbqEZxwbCXlAZzBJkIjcng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W15VIm2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AAD618E609;
	Mon, 21 Dec 2026 17:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W15VIm2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3FA1F00AE9;
	Mon, 21 Dec 2026 17:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875219;
	bh=vkFZxBIsEHKMY5UH/bd0UXu5CLVA7wwrjAJ91l7lr+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W15VIm2FFOfq4g3VfFuxzVEEAqVUA2bleKwTeosMxV09pCfD7NRiSE2t8BmeRd2y9
	 tbuiX/hh+0jobN/5ho5hyiFCAv6THwa6BtpOb+9yF7y409V7q3hlxq4rgJwavhLJK/
	 7O44BopJdadpkozDrLYyr0J4D7fDuk75c0prs5EDZ5GDyYPs0dakjYvfdU4sAdPxXF
	 AmeKM0JAlVENRro4GTpnNAflHSUYd69jJbebrROlNxcYznImDk1t5fJ8dyKSEJQucx
	 v1mbZUe53Umz6XjPA6pdczPQ5oZ0vOXVNMVVwpodsHmQQnaVTBFFJsbQXcoSX2uyKp
	 so34wjsT+elQA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sven Jans <skbotnl@disroot.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: hda: cs35l41: Support HP OmniBook 7 Laptop 16-bh0xxx
Date: Mon, 21 Dec 2026 12:06:59 -0500
Message-ID: <20261221171316.1184659-1104-sashal@kernel.org>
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

From: Sven Jans <skbotnl@disroot.org>

[ Upstream commit e72cc359a603d57ff3dd257404c551cb473f968e ]

The laptop has a malformed _DSD which causes the cirrus,dev-index
property to fail to parse, so it needs to be supported using the
configuration table.

Signed-off-by: Sven Jans <skbotnl@disroot.org>
Link: https://patch.msgid.link/20260824142209.4945-1-skbotnl@disroot.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I couldn't delete one scratch directory, `/tmp/e72-chain`: the safety
check blocked it because it was the shell's working directory at the
time. It only holds a copy of `cs35l41_hda_property.c` and five patch
files, so you can remove it yourself.

## Verdict: YES for v7.3.6, but only together with the two later commits
that correct this laptop's boost value

The commit (upstream e72cc359a603d, in v7.4-rc1) adds a quirk-table
entry that makes the speaker amplifiers work on one HP laptop. As
committed, it sets the amplifier's peak boost current limit to 4500 mA,
which the chip vendor (Cirrus) later called wrong. Two later upstream
commits lower it, first to 4000 and then to 3500 mA. Neither has a
Fixes: tag, so a Fixes: scan won't pull them in. They need to be queued
explicitly in this order:

1. e72cc359a603d (this commit)
2. 85ef6509bfc1e ("Add support for HP OmniBook 7 14-hg0xxx", context
   only)
3. fd86c06ad6147 ("Add support for HP OmniBook 7 Laptop 16-ay0xxx",
   context only)
4. e0f6c0c60adc7 ("Override malformed _DSD properties for various
   laptops", sets 4000 mA)
5. 2aa774d278af7 ("Correct Boost values for several laptops with
   overridden ACPI", sets 3500 mA)

All five only add or change table rows, and they apply cleanly in that
order on v7.3.6.

## Phase 1: Commit message
- **1.1** Subsystem `ALSA: hda: cs35l41`. Verb "Support". It adds a
  quirk entry for the HP OmniBook 7 Laptop 16-bh0xxx (subsystem ID
  103C8E60).
- **1.2** Tags: author Sven Jans; Link to the v3 submission
  (20260824142209.4945-1-skbotnl@disroot.org); merged by Takashi Iwai,
  the ALSA maintainer. No Reported-by, Tested-by or Fixes.
- **1.3** The laptop's ACPI `_DSD` is malformed, so reading `cirrus,dev-
  index` fails and the amplifier driver won't probe. The fix supplies
  the configuration from the driver's table instead.
- **1.4** This is not a disguised fix. It is a plain hardware quirk.

## Phase 2: Diff
- **2.1** One file, two lines added: one row in `cs35l41_config_table[]`
  and one in `cs35l41_prop_model_table[]`.
- **2.2** Before: `cs35l41_add_dsd_properties()` finds no match and
  probing falls back to reading the broken `_DSD`, which fails with
  -EINVAL ("Platform not supported"). After: the table matches HID
  CSC3551 with subsystem ID 103C8E60, `generic_dsd_config()` supplies
  the settings, and the amplifiers probe.
- **2.3** Category (h): hardware quirk table entry.
- **2.4** The match is limited to this one subsystem ID. The weak point
  is the data itself: `boost_peak_milliamp = 4500` becomes `bst_ipk`.
  Cirrus's Stefan Binding said on v1 "I don't think some of the values
  in the table are correct either", and upstream corrected the value
  twice (to 4000, then 3500).

## Phase 3: Git history
- **3.1** The table and the property path have been in the tree for a
  long time. The newest commit to this file in v7.3.6 is 6485da8579e2b.
  103C8E60 is absent from v7.3.6.
- **3.2** There is no Fixes: tag. The bug is in the laptop firmware, not
  in a kernel commit.
- **3.3** In mainline after this commit: 85ef6509bfc1e and fd86c06ad6147
  (other OmniBook rows), e0f6c0c60adc7 (overrides for 10 HP laptops,
  including 103C8E60 at 4000 mA) and 2aa774d278af7 (103C8E60 at 3500 mA,
  in v7.4-rc5). None of these is in v7.3.6.
- **3.4** The author is an outside contributor and owner of the affected
  laptop. Cirrus wrote the corrections.
- **3.5** The commit applies on its own (`git apply --check` passes,
  hunk 2 at offset -30). The corrections need it, plus the two OmniBook
  rows as context.

## Phase 4: Mailing list
- **4.1** Versions v1 (2026-05-06), v2 (2026-07-09), v3 (2026-08-17) and
  a v3 resend (2026-08-24); the resend is the applied version. Cirrus
  confirmed the firmware is malformed. On v3 they said they were
  "awaiting confirmation of the correct settings". On 2026-10-16 Takashi
  took the patch for 7.4-rc1 after a long wait: "If this is really
  breaking something, let me know. We'll fix up again before 7.4
  release." The author then said that, as far as he remembers, the
  Windows driver uses 3850 mA, while his malformed `_DSD` specifies
  4500.
- **4.2** Cirrus (Stefan Binding) and Takashi were both on the thread.
- **4.3** Multiple users have this laptop and hit the bug: the author
  (bugzilla 221479), Yufan Kuang (a duplicate patch), and Jon Harrison
  on 7.2.5 ("Failed property cirrus,dev-index: -22 … Platform not
  supported … speakers only play through the Realtek fallback and are
  very quiet").
- **4.4** The commit is standalone. The value corrections came in
  e0f6c0c60adc7 and 2aa774d278af7.
- **4.5** None of the five commits is in `~/stable-queue` (queue-7.3 or
  releases/7.3.*). I found no stable discussion.

## Phase 5: Code
- **5.1–5.3** Call path: `cs35l41_hda_read_acpi()` →
  `cs35l41_add_dsd_properties()` → `generic_dsd_config()`, which sets
  `hw_cfg->bst_ipk`. `cs35l41_boost_config()` accepts 1600–4500 mA, so
  4500 is accepted.
- **5.4** It runs at device probe, and only on machines with this
  subsystem ID.
- **5.5** The same pattern (malformed HP `_DSD` overridden from the
  table) applies to the 10 laptops in e0f6c0c60adc7.

## Phase 6: This tree (v7.3.6)
- **6.1** The file and driver path exist. Without the entry, these
  laptops get no amplifier audio in this tree.
- **6.2** The commit applies cleanly, and the five-commit chain applies
  cleanly on v7.3.6's copy of the file, ending with 103C8E60 at 3500 mA.
- **6.3** No other fix for 103C8E60 is in the tree.

## Phase 7: Subsystem
- **7.1** HDA side-codec driver (cs35l41). Peripheral importance, but
  these amplifiers are on many current HP and ASUS laptops.
- **7.2** The quirk table changes often.

## Phase 8: Impact and risk
- **8.1** Only owners of the OmniBook 7 16-bh0xxx are affected.
- **8.2** It triggers on every boot of those machines.
- **8.3** Internal speakers are near-useless: only the quiet Realtek
  path plays. Severity medium; nothing crashes.
- **8.4** Benefit: working speakers on a current laptop. Risk: the table
  entry itself is very low risk, but the 4500 mA value is one Cirrus
  called wrong. I could not confirm whether that value can harm the
  hardware, and the author reported no problems at full volume. Taking
  the corrections removes the concern.

## Phase 9: Decision
- **9.1** For: a quirk that makes existing hardware work, several
  affected users, two lines, maintainer-merged, applies cleanly.
  Against: the committed boost value is wrong by the vendor's later
  finding, and the corrections lack Fixes: tags.
- **9.2** Stable rules:
  1. Correct: PASS for the code; the value is wrong on its own and fixed
     by the follow-ups.
  2. Real bug: PASS.
  3. Important: PASS, as a hardware quirk exception.
  4. Small: PASS (2 lines).
  5. No new feature: PASS.
  6. Applies: PASS.
- **9.3** Exception category: hardware quirk.
- **9.4** YES, with the follow-ups listed at the top. If it is queued
  alone, v7.3.y would ship a 4500 mA peak current limit that Cirrus has
  since replaced with 3500.

## Verification
- [Phase 1] Read the full message with `git show e72cc359a603d`: only
  author, Link and Takashi's SoB tags.
- [Phase 2] Read the diff: two rows added for 103C8E60, boost 4500 mA.
- [Phase 3] `git describe HEAD` gives v7.3.6. 103C8E60 is not in HEAD.
  `git merge-base --is-ancestor` shows e72cc359a603d, 85ef6509bfc1e,
  fd86c06ad6147, e0f6c0c60adc7 and 2aa774d278af7 are all absent from
  HEAD.
- [Phase 3] `git show e0f6c0c60adc7`: 103C8E60 goes from 4500 to 4000.
  `git show 2aa774d278af7`: 103C8E60 goes from 4000 to 3500, described
  as "incorrect Peak Boost values".
- [Phase 3] `git log 6485da8579e2b..origin/master` on the file lists
  every mainline change after v7.3.6.
- [Phase 4] `b4 dig -a` and `-w`, plus `lei q` on the author and the
  duplicate patch: read every reply from Cirrus, Takashi, the author and
  the users quoted above.
- [Phase 4] grep of `~/stable-queue` queue-7.3 and releases/7.3.*: none
  of the five commits is there.
- [Phase 5] `cs35l41_hda.c:1938` calls `cs35l41_add_dsd_properties()`
  before parsing `_DSD`. `cs35l41_hda_property.c:353` sets `bst_ipk`.
  `cs35l41-lib.c:1034` checks the 1600–4500 range.
- [Phase 6] `git apply --check` of the candidate on v7.3.6 passes. The
  five-commit chain applied in sequence to v7.3.6's file succeeds and
  ends at 3500 mA for 103C8E60.
- Unverified: whether 4500 mA actually risks harming this laptop's
  hardware. No upstream message says it does.
- Unverified: bugzilla 221479 and 221185 were not opened.

**YES**

 sound/hda/codecs/side-codecs/cs35l41_hda_property.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
index 272421d1bc8bf..5c390ffbe74c9 100644
--- a/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
+++ b/sound/hda/codecs/side-codecs/cs35l41_hda_property.c
@@ -85,6 +85,7 @@ static const struct cs35l41_config cs35l41_config_table[] = {
 	{ "103C8C51", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDD", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4100, 24 },
 	{ "103C8CDE", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 3900, 24 },
+	{ "103C8E60", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "104312AF", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 1, 2, 0, 1000, 4500, 24 },
 	{ "10431433", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
 	{ "10431463", 2, INTERNAL, { CS35L41_LEFT, CS35L41_RIGHT, 0, 0 }, 0, 1, -1, 1000, 4500, 24 },
@@ -541,6 +542,7 @@ static const struct cs35l41_prop_model cs35l41_prop_model_table[] = {
 	{ "CSC3551", "103C8C6A", hp_i2c_int_2amp_dual_spkid },
 	{ "CSC3551", "103C8CDD", generic_dsd_config },
 	{ "CSC3551", "103C8CDE", generic_dsd_config },
+	{ "CSC3551", "103C8E60", generic_dsd_config },
 	{ "CSC3551", "104312AF", generic_dsd_config },
 	{ "CSC3551", "10431433", generic_dsd_config },
 	{ "CSC3551", "10431463", generic_dsd_config },
-- 
2.53.0

