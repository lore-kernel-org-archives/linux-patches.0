Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874568;
	b=x7MaXaq7veWhgjb4r38Wwo0SDI4UXy4vHDsbUGgFBKkJa7x9er/+nGOMChh4TiUzsA2p
	 MHslbHsaoMNM6h+CRz12U3AJurRLdhMasK8OKG/DIiHfv1HiQq4RCh/o/XE7uxRwo6PmY
	 3KjdbHBw2xOXZjSbUnxjj1xYVjk3yP9VJ6ExzdNhHXjla0Ki+LYh2qRbzDWels4TwO+bg
	 HZUe/7hn0aukLYNBmNZJRVyJ4vLXRldv0OmxxIKovRoTkAM99FXlW3vr/0KFeEh2JP04A
	 UlGdXZdXn49ubmWBycOfbwSZax/ZISrOEDLa3Y4F336wDCLKN8sZxBDB6y6LdOpf31Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=JKMi0YjoZsBfKvDnVMWI+but3nQO8+URyA4x+t8Hcqo=;
	b=VVUBoAkhF95dLI56EfyGbKjZx0/2aS8GaCgu7XvnNdCqNiFL6rpc4RAm3rlpZXfNMCfv
	 KOWJ6Woy5mabLdIi/KvyWCiRgm5uG7cB5obrqSJKaZ9957XJVkI6z8iH2mng9PaClIyIA
	 dDpatmJN/F9RdPvNVVqmgNafJLk54Scr/6eqi+Ml2+1xaDUgDTE22nYE8NJzZscvPfY3V
	 HBhzg3PAUJracb//ENnaoBA6O+Na6zBxTZadJfHRiESF2a0N8roGDzmlTt2SqJFvz7ybP
	 P4h42NgHJb2CJYdYM8Cx6gXRba8NLIqi68hebFTenT+3S4GkeNPG2W1yzD5caDNO8Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMDaSJvm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF68612BB9D;
	Mon, 21 Dec 2026 17:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nMDaSJvm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D4DD1F00AEB;
	Mon, 21 Dec 2026 17:36:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874568;
	bh=JKMi0YjoZsBfKvDnVMWI+but3nQO8+URyA4x+t8Hcqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nMDaSJvmKSNHV1b2oYya27xNOPgOyqWYYreIFzs5HhMPfMamgiuidTxGCBuNJT67d
	 /rvj6/mtKOqX6dX1vy8pC4P6i8KdYhIL3dWjZX+o9ty3AptOMNM/yht6feVXiNmrR1
	 1hRc4wVL7Xzga+dlgo0rgWIngoChZgollhmc46P6UFBXHnsrjZozjFAq/HESngMC//
	 sFSP3PUtq0/KTiIDtDVZFHkp7CCatY/+0vrKPJb4Xe/2T/Ok7ndPEM8NQmC8jwMfop
	 ePAYIUpy8Q7M18MP7CZ5BdrN4BLp0sto1pufeebpnMbk19vvAspCeSogUPONzIOgQV
	 td4/56gKdy8Ag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?William=20Alberto=20Jimenez=20Mu=C3=B1oz?= <alberto1192456@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add quirk for ASUS VivoBook X509UA
Date: Mon, 21 Dec 2026 12:00:55 -0500
Message-ID: <20261221171316.1184659-740-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: William Alberto Jimenez Muñoz <alberto1192456@gmail.com>

[ Upstream commit ca643603dd3408a5d110ada3765b79794b2a394d ]

The internal microphone on ASUS VivoBook X509UA (subsystem ID
0x1043:0x1961) records only silence without a quirk entry. Add
ALC256_FIXUP_ASUS_MIC_NO_PRESENCE to fix the issue.

Verified on the hardware by booting with snd_hda_intel.model=1043:1271,
which selects the same fixup: the internal microphone then records
normally.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=222320
Signed-off-by: William Alberto Jimenez Muñoz <alberto1192456@gmail.com>
Link: https://patch.msgid.link/20261123035053.12487-1-alberto1192456@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `ca643603dd340` to the checked-out **Linux v7.3.6** tree. Its
existing pin-matching rule configures an extra internal microphone on
the ASUS VivoBook X509UA. The reporter’s codec dump matches that rule,
and the reporter verified that selecting the proposed fixup restores
recording. The patch makes that selection automatic for subsystem ID
`1043:1961`. It applies cleanly. [Hardware
report](https://bugzilla.kernel.org/show_bug.cgi?id=222320) · [Codec
dump](https://bugzilla.kernel.org/attachment.cgi?id=311565)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **ALSA: hda/realtek** · **Add** · Map the ASUS VivoBook X509UA
to an existing microphone fixup. |
| 1.2 | The four trailers, in order, are `Link:` [Bugzilla
222320](https://bugzilla.kernel.org/show_bug.cgi?id=222320), `Signed-
off-by: William Alberto Jimenez Muñoz <alberto1192456@gmail.com>`,
`Link:` [original submission](https://patch.msgid.link/20261123035053.12
487-1-alberto1192456@gmail.com), and `Signed-off-by: Takashi Iwai
<tiwai@suse.de>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailers. |
| 1.3 | The author reports silence from the built-in microphone under
automatic configuration and normal recording after booting with
`snd_hda_intel.model=1043:1271`. The message gives no kernel version.
The linked report identifies Ubuntu’s `7.0.0-44-generic`. |
| 1.4 | The subject says “Add,” but the body documents a functional
repair with a before-and-after hardware test. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, **+1/−0** in
`sound/hda/codecs/realtek/alc269.c`. The change adds a row to
`alc269_fixup_tbl[]`. No function changes. |
| 2.2 | Before the change, the reported BIOS pins match the generic ASUS
ALC256 rule. Afterward, the subsystem-ID lookup selects
`ALC256_FIXUP_ASUS_MIC_NO_PRESENCE` before the pin matcher runs. This
happens during codec probe. |
| 2.3 | **Hardware configuration bug.** The generic fixup marks both
`0x13` and `0x19` as microphone pins. The hardware dump shows `0x13`
disconnected and `0x1b` as the fixed internal mic. The proposed fixup
overrides only `0x19` for the headset mic, leaving the firmware’s `0x1b`
assignment intact. The working boot log identifies `Internal Mic=0x1b`.
|
| 2.4 | The row uses an exact vendor and device match and the same fixup
value as the tested alias. It changes no shared fixup implementation.
Regression risk is very low. |

The relevant local definitions are the [generic ASUS
fixup](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:5536),
the [proposed fixup](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:5878), and the [matching BIOS pin
pattern](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8961).

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame on the current file reaches the Realtek driver split,
`aeeb85f26c3bb`. Following the older file traces the generic ASUS pin
rule to `c1732ede5e80`, first present in mainline v4.12. The replacement
fixup was introduced by `e1037354a0a7` and is present from v5.1. The
first failing release for this particular laptop is unverified. |
| 3.2 | There is no `Fixes:` target. The linked report supplies a
failing kernel and hardware evidence without identifying a regression
commit. |
| 3.3 | The tested X430UN alias was added by `5cfca59604e4`. The
neighboring X509DAP entry, `3580bc53520c`, uses the same fixup for
another VivoBook microphone issue. Both commits are ancestors of local
`HEAD`. |
| 3.4 | The author’s email returned this submission alone in the
inspected Realtek directory history through the candidate. `MAINTAINERS`
lists Takashi Iwai, the committer and final signatory, as a sound
maintainer. |
| 3.5 | The quirk table, matching macro, fixup, and chained headset
handler all exist locally. The candidate can stand alone. |

### Phase 4 — Mailing list and hardware report

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by patch ID. `-a` returned one
revision, v1. The thread contains the patch and Iwai’s acceptance reply,
with no requested changes, objections, or stable nomination. [Submission
](https://patch.msgid.link/20261123035053.12487-1-
alberto1192456@gmail.com) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87y0ajdiqy.wl-tiwai@suse.de/)
|
| 4.2 | `b4 dig -w` and the message headers show Takashi Iwai as
addressee, with Jaroslav Kysela, `linux-sound`, and `linux-kernel`
copied. Iwai replied. |
| 4.3 | One X509UA owner reported a detected microphone recording
silence. The attached `alsa-info` confirms codec `10ec:0256`, subsystem
`1043:1961`, the BIOS pin defaults, and selection of alias `1043:1271`
on the working boot. The owner reported successful capture. A second
participant attached an equivalent patch. [Report and
comments](https://bugzilla.kernel.org/show_bug.cgi?id=222320) ·
[Diagnostic
attachment](https://bugzilla.kernel.org/attachment.cgi?id=311565) |
| 4.4 | The submission is a standalone `[PATCH]`. The second Bugzilla
patch has the same Git patch ID. No companion change was identified. |
| 4.5 | Stable-list archive searches for `X509UA` and `1043:1961` both
returned no matches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The only modified object is `alc269_fixup_tbl[]`. |
| 5.2 | `alc269_probe()` passes the table to `snd_hda_pick_fixup()`. The
HDA bus invokes this probe through the registered codec operations, and
the driver’s ID table explicitly includes ALC256. |
| 5.3 | `snd_hda_pick_fixup()` records the selected fixup ID.
`snd_hda_pick_pin_fixup()` returns immediately when that ID is set.
`snd_hda_apply_fixup(..., HDA_FIXUP_ACT_PRE_PROBE)` applies the pin
override and chained headset handler before `alc269_parse_auto_config()`
parses the inputs. |
| 5.4 | The bus builds the capture PCM after codec probe. An application
with capture-device access encounters the resulting configuration
through an ordinary ALSA recording. Quirk lookup runs at probe time. |
| 5.5 | The local table maps both the tested X430UN `1043:1271` and the
neighboring VivoBook X509DAP `1043:197e` to exactly the proposed fixup.
|

Sources are the [probe and lookup order](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:9458), [pin
matcher](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:892),
[SSID matcher](/home/sasha/linux-
cve/sound/hda/common/auto_parser.c:962), and [tested
alias](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7968).

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138e`. The
tree contains the generic rule matching the reporter’s active BIOS pins
and lacks an X509UA entry. |
| 6.2 | `git apply --check --index --verbose` passed against the
checkout. The hunk matched with a 224-line offset and required no edits.
Applying it to a temporary copy confirmed that `0x1961` was the sole new
ASUS ID and selected the tested value. |
| 6.3 | Searches of local HDA code and path-limited Realtek history
found no alternate X509UA or `1043:1961` correction. The sibling-model
entries have different subsystem IDs. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. It targets a specific laptop
subsystem ID in the ALSA Realtek HDA codec driver, built under
`CONFIG_SND_HDA_CODEC_ALC269`. |
| 7.2 | The local Realtek history is active. Its latest 20 entries
include microphone, speaker, and mute-LED fixes, including November
changes for other ASUS machines. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of the matching X509UA audio
hardware. One physical machine is documented. |
| 8.2 | The reported trigger is ordinary built-in microphone recording
after automatic codec configuration. A user with audio-capture
permission can encounter it during normal use. |
| 8.3 | **MEDIUM overall severity, complete loss of the affected
function.** The built-in mic is detected and selectable yet delivers
silence. |
| 8.4 | **High benefit for affected users, very low regression risk.**
Automatic setup gains the same pin configuration that restored recording
on hardware, through a single exact-ID entry. |

### Phase 9 — Stable decision

**9.1 Record:** The hardware diagnosis, successful alias test, matching
local pin rule, existing fixup, and clean application support
backporting. The evidence is limited to one reporter, and the hardware
test exercised the equivalent alias. A boot of the patched v7.3.6 kernel
on that laptop remains unverified.

| 9.2 Record — stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — the reporter tested the
fixup on hardware, and the new entry selects the identical value. |
| Fixes a real user-visible bug | **PASS** — ordinary internal-
microphone capture returned silence. |
| Important issue | **PASS** — loss of built-in recording qualifies
under the documented hardware-quirk rule. |
| Small and contained | **PASS** — one table row, +1/−0. |
| No new feature or API | **PASS** — reuses the existing driver,
matcher, and fixup. |
| Applies to this checkout | **PASS** — verified directly against
v7.3.6. |

**9.3 Record:** The applicable exception is a hardware quirk for an
existing driver. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

**9.4 Record:** The exact-ID fix restores a documented hardware function
and needs no prerequisite backport or local adjustment.

### Verification

- **Phase 1.** Checked the repository root, `HEAD`, Makefile version,
  and `git describe`. Located the candidate by path-limited subject
  search on `origin/master` and read its full message and trailers. The
  matching project directory had no memory index.
- **Phase 2.** Inspected `git show --numstat --patch`, the two fixup
  definitions, the exact-match macro, and the reporter’s initial and
  driver pin configurations.
- **Phase 3.** Ran line-limited blame, inspected the driver split and
  its predecessor path, checked original and sibling commit diffs,
  compared release-tag source, and verified ancestry. Checked path-
  limited file and author histories and the sound `MAINTAINERS` entry.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read both messages, the Bugzilla record and comments, and both
  attachments. Compared patch IDs. Direct web and archive HTML fetches
  failed for some URLs; `b4`, Bugzilla HTTP endpoints, and lore’s mbox
  search returned the records and search results described above.
- **Phase 5.** With no semcode tool available, traced codec binding,
  SSID and pin matching, chained fixup application, PCM construction,
  and capture open through the local source. Compared the dump’s three
  active BIOS pins with the local ASUS ALC256 pin rows and found an
  exact match for `ALC256_FIXUP_ASUS_MIC`.
- **Phase 6.** Searched local HDA source and path-limited history by
  model and SSID. Ran the indexed apply check, then applied the diff to
  a temporary copy and compared the ASUS entries. The checked-out source
  stayed clean.
- **Phase 7.** Inspected the Realtek Kconfig, Makefile, and latest 20
  subsystem commits.
- **Phase 8.** Cross-checked the reported symptom and successful
  workaround against the hardware dump, ALSA capture path, and exact
  subsystem-ID mask.
- **Phase 9.** Read the checkout’s stable-kernel rules. **Unverified:**
  the first failing X509UA release and a hardware boot of patched
  v7.3.6. No local kernel build or hardware recording test was
  performed.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 3e66dbf960a64..1da725f245dd6 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8232,6 +8232,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x18d3, "ASUS UM3504DA", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x1043, 0x18f1, "Asus FX505DT", ALC256_FIXUP_ASUS_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x194e, "ASUS UX563FD", ALC294_FIXUP_ASUS_HPE),
+	SND_PCI_QUIRK(0x1043, 0x1961, "ASUS VivoBook X509UA", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1970, "ASUS UX550VE", ALC289_FIXUP_ASUS_GA401),
 	SND_PCI_QUIRK(0x1043, 0x197e, "ASUS VivoBook X509DAP", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x1043, 0x1982, "ASUS B1400CEPE", ALC256_FIXUP_ASUS_HPE),
-- 
2.53.0

