Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875032;
	b=uBJeTxTiRfM57RD1qWImcBTZjF4qiBIlseedxlgHfCsy+F+CKQXypaTfdw5sSMhILsP5
	 5vaQSIpfZ2plDkVNao9aPS+3Xjp/5wQnFDo7VRQU125n+Mhg0BzMLjIlLZrT7jCLdJHEg
	 W5us/i3Orr8eh6YgwCSWs6Q/wzSCzHxNVWQRFSu5RED6Zy03kC221XzsnKD2Wctt0O7ng
	 YR1kGuv1HSerpZeRwyDcjZVG+CAGGOCHlAL6Sit988CMIA8j+AclWJds5EAV/lth6Ifcr
	 e5mrkuaCNg8a+rwrKBut+V5Uyu6WDYAVR4H8IMeSk8hCPfFfOmDkvR7nISoBu+E6LBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bw/POxRpEDRUpVKm7ji8PL96P3Y5rUwgIVY8EJOxYrA=;
	b=N3C9B+7wd1Sp18yHJY351KLrhr5dIMphwhLCEy+szpv6IEpgPW4w4qyCg8FkoRydpm1X
	 0ynxLdkLyydhtgWxWYSlSev4BoUiulKaKFF+BHcKBusXMzqwPX36858EgJjbsyypo+Lkx
	 9kH7TAyajHTbYq3uWUm5ENmumwyA12kmUeiuoQJ16qp0DXwMKBzuU1q1u3C2eI9zCD2At
	 Ej7KrJkW9x18zMeNgmelZJQ6/s1jksp7+nZmqRIlZAkoKwDi5aplQkIMlxs36fWS/DFKR
	 rZyi7OJgetaRTS/yfCErWON8KvkPjouEiNOb9B69uqD4Q0+//pysQ811vWBeKLSKvtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU8vc11v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E7A760C8A88;
	Mon, 21 Dec 2026 17:43:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZU8vc11v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C4E1F000D9;
	Mon, 21 Dec 2026 17:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875031;
	bh=bw/POxRpEDRUpVKm7ji8PL96P3Y5rUwgIVY8EJOxYrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZU8vc11vcMuD0bAql4GsNfTl3a/ULjK/4GQUo+5aOjsMqzES7SZksnfUUPEMyQD7+
	 RXqMp20ymuSd1GYA5CVQcPfGXmMHte3X3gGSXMJMhLmxVE9ThCPAmDm6uydP+ft+Z2
	 ZY1YRfBUoBOIjQMHMwPCsZlJ4vly2R8S51BDSTZy6IhghChEWrgQmp6pqwJ9FvwYlF
	 +65AxH5javP5Md8M8TWqQIwuUayAWn9hkCvolQGZ6PWdG/9+2s67ULcTQ+fmC43d+L
	 XGhTe/CsU17oLkJrd7qVBxQLhvn58cBL+LcEJTWJMhBse7cDW7xwXIXpaEaTSMO79/
	 MH0NZLRjHlemQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nazmi Maizan <nazmi.maizan1@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/realtek: Fix speakers on COLORFUL L1 Plus
Date: Mon, 21 Dec 2026 12:05:17 -0500
Message-ID: <20261221171316.1184659-1002-sashal@kernel.org>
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

From: Nazmi Maizan <nazmi.maizan1@gmail.com>

[ Upstream commit ecefaa2dc097e07c51231e6831c406d1fdb17557 ]

The COLORFUL L1 Plus (Rimbook L1 Plus) with an ALC233 codec has silent
built-in speakers. Its firmware marks pin 0x1b as unused (0x411111f0),
although it is connected to the speakers.

Retasking pin 0x1b to an internal speaker (0x90170110) restores audible
output. I tested this pin-only correction with the early HDA firmware
patch loader on Fedora and confirmed that it still worked after reboot.

Add the subsystem ID 2782:a248 to the quirk table and reuse
ALC233_FIXUP_MEDION_MTL_SPK, which applies the same pin correction.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222155
Signed-off-by: Nazmi Maizan <nazmi.maizan1@gmail.com>
Link: https://patch.msgid.link/20261020162323.23202-1-nazmi.maizan1@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It is a one-line hardware quirk:
it adds the COLORFUL L1 Plus (subsystem ID 2782:a248) to the Realtek
quirk table and reuses an existing fixup. That fixup is already in this
tree, and the patch applies cleanly.

## Phase 1: Commit message
- **1.1** Record: subsystem is `ALSA: hda/realtek`; the verb is "Fix";
  the intent is to make the built-in speakers work on the COLORFUL L1
  Plus (ALC233 codec).
- **1.2** Record: the tags are a `Link:` to bugzilla.kernel.org #222155
  (user bug report), the author's `Signed-off-by:` (Nazmi Maizan), a
  `Link:` to the patch msgid, and a `Signed-off-by:` from Takashi Iwai,
  the ALSA maintainer. There is no `Fixes:` tag and no `Cc: stable`,
  which is expected for these candidates.
- **1.3** Record: the built-in speakers make no sound because the
  firmware marks pin 0x1b as unused (0x411111f0) even though the
  speakers are wired to it. Retasking the pin to 0x90170110 (internal
  speaker) restores sound. The author tested this pin-only change with
  the early HDA firmware patch loader on Fedora, and it kept working
  after reboot.
- **1.4** Record: nothing is hidden. This is an explicit hardware quirk
  for a laptop whose speakers are silent.

## Phase 2: Diff analysis
- **2.1** Record: one file, `sound/hda/codecs/realtek/alc269.c`, +1/-0.
  The only change is a new entry in `alc269_fixup_tbl[]`. Surgical.
- **2.2** Record: before the change, a codec with SSID 2782:a248 matched
  no quirk and pin 0x1b stayed unused, so there was no speaker output.
  After it, the table matches and `ALC233_FIXUP_MEDION_MTL_SPK` sets pin
  0x1b to 0x90170110.
- **2.3** Record: category (h), hardware workaround. It is a quirk table
  entry and a BIOS pin-config override.
- **2.4** Record: obviously correct. It only fires for this exact
  subsystem ID. The reused fixup is a pure `HDA_FIXUP_PINS` with no
  chain, and other machines already use it. Regression risk is close to
  zero.

## Phase 3: Git history
- **3.1** Record: the fixup body comes from fe6900bd8156 (2022, in the
  old `patch_realtek.c`). It moved to `alc269.c` in aeeb85f26c3b ("ALSA:
  hda: Split Realtek HD-audio codec driver"). The neighbouring `0x2782,
  0x4900 "MEDION E15443"` entry uses the same fixup.
- **3.2** Record: there is no `Fixes:` tag. This adds hardware support;
  it does not fix a regression.
- **3.3** Record: recent history on the file is all independent one-line
  quirk additions. There are no prerequisites and this is not part of a
  series.
- **3.4** Record: the author appears to be a first-time or occasional
  contributor. The maintainer (Takashi Iwai) applied the patch.
- **3.5** Record: the only dependency is the
  `ALC233_FIXUP_MEDION_MTL_SPK` enum and its fixup, both present here
  (`alc269.c:4415`, `alc269.c:7099`). The patch stands alone.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` found a single revision, v1 at https://pat
  ch.msgid.link/20261020162323.23202-1-nazmi.maizan1@gmail.com. The
  thread has 2 messages: the patch, and Takashi's "Applied now. Thanks."
  There were no objections or NAKs.
- **4.2** Record: the patch went to linux-sound@vger.kernel.org and
  tiwai@suse.com, and the maintainer applied it directly.
- **4.3** Record: I did not fetch bugzilla #222155. The user report and
  the author's own test are described in the commit message.
- **4.4** Record: there is no related series.
- **4.5** Record: no stable-specific discussion found. I did not search
  the stable list in depth.

## Phase 5: Code semantics
- **5.1** Record: no functions change, only quirk table data.
- **5.2–5.4** Record: the table is matched at codec probe through the
  standard fixup-pick path, so it only affects machines whose codec
  reports SSID 2782:a248.
- **5.5** Record: the same fixup already serves two other machines
  ("MEDION NM14LNL" 1e39:ca14 and "MEDION E15443" 2782:4900). This is
  the normal way the subsystem handles BIOSes with broken pin configs.

## Phase 6: Local tree (v7.3.6)
- **6.1** Record: the file, the fixup and the table all exist in this
  tree. The 2782:a248 entry is missing; grepping `sound/` for `0x2782,
  0xa248` found nothing, so nothing in the tree already claims that ID.
- **6.2** Record: `git apply --check` of upstream ecefaa2dc097e succeeds
  ("Hunk #1 succeeded at 8561 (offset -165 lines)"). It applies cleanly.
- **6.3** Record: ecefaa2dc097e is not an ancestor of HEAD, and no other
  fix for this machine is present.

## Phase 7: Subsystem
- **7.1** Record: HDA Realtek codec driver. It is a widely used driver,
  but this change only affects one laptop model.
- **7.2** Record: the file is very active, and almost every change is a
  quirk addition, which stable routinely takes.

## Phase 8: Impact and risk
- **8.1** Record: only COLORFUL L1 Plus (Rimbook L1 Plus) owners are
  affected.
- **8.2** Record: it triggers on every boot of that machine. Without the
  quirk the speakers never work.
- **8.3** Record: the failure is complete loss of built-in speaker
  output. That is a real functional failure for the user, though not a
  crash (MEDIUM–HIGH for affected users).
- **8.4** Record: the benefit is high for affected users and the risk is
  minimal (one line, matched by exact SSID). The trade-off is strongly
  favourable.

## Phase 9: Synthesis
- **9.1** For: this is a stable exception category (hardware quirk); it
  fixes speakers that produce no sound on real hardware; the author
  tested it; the maintainer applied it; it is one line; it reuses an
  existing fixup and applies cleanly to 7.3.6. Against: nothing found.
  Unresolved: I did not read the bugzilla report itself.
- **9.2** Stable rules:
  1. Obviously correct and tested: PASS.
  2. Fixes a real bug: PASS (speakers produce no sound).
  3. Important issue: PASS (hardware is unusable; quirks are an accepted
     exception).
  4. Small and contained: PASS (+1 line).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS (verified clean apply).
- **9.3** Record: exception category is "hardware quirk / workaround",
  specifically a Realtek codec quirk.
- **9.4** Decision: YES.

## Verification
- [Phase 1] Read the full upstream commit ecefaa2dc097e: one bugzilla
  `Link:`, the maintainer's SoB, and a described user test.
- [Phase 2] Diff: one `SND_PCI_QUIRK(0x2782, 0xa248, ...)` line added to
  `alc269_fixup_tbl[]`.
- [Phase 3] `git blame`: the `ALC233_FIXUP_MEDION_MTL_SPK` body (pin
  0x1b → 0x90170110, no chain) is from fe6900bd8156 and was moved by
  aeeb85f26c3b. It is present at `alc269.c:7099`.
- [Phase 3] `git log -S`: the fixup is also used by "MEDION NM14LNL"
  (e64826e5e367a) and "MEDION E15443".
- [Phase 4] `b4 dig -a`: single v1 submission. The mbox has 2 messages,
  the patch and Takashi Iwai's "Applied now. Thanks."
- [Phase 6] `git describe HEAD`: v7.3.6. `git merge-base --is-ancestor`:
  the commit is not in the tree. `git apply --check`: applies cleanly at
  offset -165.
- [Phase 6] grep `sound/` for 2782:a248: no existing entry.
- UNVERIFIED: the contents of bugzilla #222155 (not fetched), and
  whether any other machine ships with SSID 2782:a248 (0x2782 is a
  vendor ID shared by many machines, but this exact SSID is not in the
  tree). Neither affects the decision.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 2bafd01b29d9b..91b7071006d2a 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8732,6 +8732,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x2782, 0x4900, "MEDION E15443", ALC233_FIXUP_MEDION_MTL_SPK),
 	SND_PCI_QUIRK(0x2782, 0xa128, "Positivo N15RPE-S", ALC269_FIXUP_LIMIT_INT_MIC_BOOST),
 	SND_PCI_QUIRK(0x2782, 0xa212, "Lunnen Ground 14", ALC269VC_FIXUP_LUNNEN_GROUND_14),
+	SND_PCI_QUIRK(0x2782, 0xa248, "COLORFUL L1 Plus", ALC233_FIXUP_MEDION_MTL_SPK),
 	SND_PCI_QUIRK(0x7017, 0x2014, "Star Labs StarFighter", ALC233_FIXUP_STARLABS_STARFIGHTER),
 	SND_PCI_QUIRK(0x8086, 0x2073, "Intel NUC 8 Hades Canyon",
 		      ALC700_FIXUP_INTEL_HADES_CANYON),
-- 
2.53.0

