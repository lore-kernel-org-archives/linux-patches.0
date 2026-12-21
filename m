Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874647;
	b=idYqPPTWr5WWqW6yvobtHixPebyK0O0vjQBitOvP++8bE2tNfBPfba7WenNaZrisLA3D
	 2GnyzHJIo4oYMH1tS7RsrF+X46UtVfjX0Ho0qgPKStl78Y3xxmVSYs5HEjQX4pM5CR6rQ
	 ew02xuocVNlyMGIF8YcWVpvpwwJZkhZAzPaZ7uaTlvVKezELUD9pd9Xh+4Euq3QooFbLY
	 14cf8gTt5/owGHxKvL0aQev8ES7C5fbvzfNqrsQ6Xxj/UzsjO9g8JrdLpCDq22GvhtF3P
	 9uF0yMy/A953UeJhVXzkVv+V1DKhQqvMbBtarpxiazOJ5epbt8xoLJ+DrjJ++PhQEOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874647;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0DPRjvs/3s/8GOk+2aocRzg+5vs9VNNsatyg4scDeFo=;
	b=hAO51Z5TuLxtusyi4oPfHDSauQLZf4cHMLFYZRCNnrcdZkldpi2s/eMSRR/ANETODcNC
	 Q/MFnLn+AVtyHqQkIv0HlpBzDFwDnuF3qY8mo48CU1VyRhinj2qILbE3pefyiMZf3912o
	 HMIsSvoTNnqkZitzyBN5DcohEsLrq2ZAJGP/Hl7z9cJWvyxdiCxgvtMLWd1DUcf8+84FI
	 5q3PCNfs/xXdYDRQzd5CTpnhfwiluvbTcvsJV4hQtTV1yqqqduAEro4xQzzVoShsiLZmZ
	 +nth8Iak85O+oUWZn0we6i4VygIg0XnZhl6hcmV9a5v86/FwpIxM7P5auzhvDe2jBEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjGexm3i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24A6A60B2EA1;
	Mon, 21 Dec 2026 17:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gjGexm3i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 067241F008B3;
	Mon, 21 Dec 2026 17:37:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874647;
	bh=0DPRjvs/3s/8GOk+2aocRzg+5vs9VNNsatyg4scDeFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjGexm3iPlewAjrcPRqGede6vBPlL6U9YrrKSADXx7us/SSAJwlwsKVZESvfUB8z7
	 k7o0Fc0fhXVyYCkNpMDlFULqFLqxQa4jv3dvxH6jZsFRrLsiYLs+PFsTiiV+r4Bl16
	 JxAsTlVYhDafZ6KJOlrqioKtnHy+OrvJmkfttUAd3ZCDbfs93QmsJSaciX9NSLw47k
	 7shh7VS9g1sMKVfDm7SLRUDqYXfv0qzorps7Sa+B7VJR64+YQ8noDm191UjxkdhoC6
	 DnU//0xkeCEo5AEG6exeUVpJuICgAKThCXRBJUtgm6I+3JL4Kkq63nKHVgTPoL4NkR
	 f/LWe1MyhAGBA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: yinguobing <yinguobing@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add quirk for Huawei WRT-WX9 (ALC256, 19e5:320d)
Date: Mon, 21 Dec 2026 12:01:38 -0500
Message-ID: <20261221171316.1184659-783-sashal@kernel.org>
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

From: yinguobing <yinguobing@gmail.com>

[ Upstream commit 7f5672dc187d2b14dbe06374011c4b9e10b04532 ]

On the Huawei MateBook WRT-WX9 whose ALC256 codec reports subsystem ID
19e5:320d, headphone jack presence detection never works: the
"Headphone Jack" control stays off, PipeWire keeps the speaker route
active, and audio plays from the internal speakers and the headphones at
the same time.  Unplugging the headphones leaves the speakers working, so
only insertion detection is broken.

The existing quirk for this machine family is registered for 19e5:320f
only, so this variant receives no fixup at all.  ALC256 on this board
needs ALC269_FIXUP_HEADSET_MODE; without it the codec's jack detection is
never enabled and GET_PIN_SENSE on the headphone pin (0x21) always reads 0.

Verified on the affected machine by booting with
snd-hda-intel.model=headset-mode, which applies the same fixup: the
"Headphone Jack" control then reports "on" when a plug is inserted,
GET_PIN_SENSE on pin 0x21 returns 0x80000000, the "Headphones" port
becomes available in PipeWire, and the speaker is muted automatically on
insertion.  HDMI audio profiles and the internal microphone keep working.

Add a SND_PCI_QUIRK entry for 19e5:320d using ALC269_FIXUP_HEADSET_MODE.

Signed-off-by: yinguobing <yinguobing@gmail.com>
Link: https://patch.msgid.link/CA+2LKoO7He4DciWnx7qcwndwpZNxA4R1FMTpXGSTVK_k9J6Svg@mail.gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7f5672dc187d` to the checked-out v7.3.6 tree.** On the
affected Huawei WRT-WX9, plugging in headphones leaves the internal
speakers playing. The reporter verified that the existing `headset-mode`
fixup restores jack detection and speaker muting. This tree has that
fixup and the ALC256 driver, but lacks the `19e5:320d` entry that
selects it. I verified that the one-line change merges and compiles
locally. [Hardware report](https://patch.msgid.link/CA+2LKoO7He4DciWnx7q
cwndwpZNxA4R1FMTpXGSTVK_k9J6Svg@mail.gmail.com) · [Local quirk
table](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8496)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: hda/realtek`. Action `Add`. The
  commit maps the Huawei WRT-WX9 subsystem ID `19e5:320d` to
  `ALC269_FIXUP_HEADSET_MODE`.
- **1.2 Record:** The complete trailers are `Signed-off-by: yinguobing
  <yinguobing@gmail.com>`, `Link:` to the submission, and `Signed-off-
  by: Takashi Iwai <tiwai@suse.de>`. There are no `Fixes:`, `Reported-
  by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`, or `Cc:` trailers.
  The author supplied the hardware test in the submission. [Original sub
  mission](https://patch.msgid.link/CA+2LKoO7He4DciWnx7qcwndwpZNxA4R1FMT
  pXGSTVK_k9J6Svg@mail.gmail.com)
- **1.3 Record:** With headphones inserted, pin `0x21` returned `0`, the
  ALSA jack control stayed off, and PipeWire kept the speaker route
  active. With `snd-hda-intel.model=headset-mode`, the pin returned
  `0x80000000`, the jack control switched on, and the speakers muted.
  Unplugging restored speaker output. The internal microphone and HDMI
  profiles still worked. The commit gives no kernel version. The
  original report identifies `7.0.0-38-generic` as the test kernel.
  [Hardware measurements](https://patch.msgid.link/CA+2LKoO7He4DciWnx7qc
  wndwpZNxA4R1FMTpXGSTVK_k9J6Svg@mail.gmail.com)
- **1.4 Record:** The subject describes a table addition. Its purpose is
  an explicit functional fix for headphone insertion and audio routing.

### Phase 2 — Diff

- **2.1 Record:** `sound/hda/codecs/realtek/alc269.c` changes by
  **+1/−0**. The sole hunk adds an initializer to `alc269_fixup_tbl[]`.
  It changes no function.
- **2.2 Record:** Before the change, the table has a WRT-WX9 entry for
  `19e5:320f` only. Afterward, `19e5:320d` selects the same fixup as the
  tested `headset-mode` override. The change acts during normal codec
  probe. [Quirk table](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:8496) · [Model
  mapping](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8649)
- **2.3 Record:** The bug is a missing board-specific audio quirk. One
  detail qualifies the commit message’s statement that the board
  receives no fixup at all. The local tree has a Huawei vendor fallback
  for `ALC255_FIXUP_MIC_MUTE_LED`. That fallback supplies no headset-
  mode handling. The proposed headset fixup also chains the microphone-
  mute LED fixup. [Vendor fallback](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:8637) · [Fixup
  chain](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:4897)
- **2.4 Record:** The change is surgical. `SND_PCI_QUIRK` uses an exact
  vendor and a `0xffff` subsystem-device mask. The `320f` variant
  retains its own pin configuration. The main residual uncertainty is
  hardware coverage: the report documents one `320d` machine. [Quirk
  definition](/home/sasha/linux-cve/include/sound/core.h:433) · [ID
  matcher](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:924)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the neighboring Huawei entries to
  `aeeb85f26c3bb`, the Realtek driver split. Following the old path
  identifies `cbcdf8c4d35cd` as the original `320f` quirk, present by
  v6.0 and in local `HEAD`. Neither commit establishes when the `320d`
  hardware first needed its own entry. The earliest verified failure in
  this investigation is the reporter’s test kernel.
- **3.2 Record:** The candidate has no `Fixes:` target. Inspection of
  `cbcdf8c4d35cd` confirms that it handled only `320f`.
- **3.3 Record:** The recent file history includes independent headset,
  speaker, and LED fixes. Nearby upstream commit `f82a447ceebd1` handles
  a different Huawei machine and ID, `1e83:3e21`. The candidate uses
  none of its additions.
- **3.4 Record:** The author-scoped HDA history through the candidate
  returned this submission only. `MAINTAINERS` lists Takashi Iwai and
  Jaroslav Kysela for sound. Iwai signed the commit and replied to the
  submission. [Sound maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25610) · [Iwai’s
  reply](https://lore.kernel.org/all/8733tlsw8y.wl-tiwai@suse.de/)
- **3.5 Record:** The local tree supplies the quirk macro, table, fixup
  ID, callback, and chained LED fixup. The patch references no
  prerequisite commit. Its one-line effect was independently verified
  against the local file.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` found the original submission by author and
  subject after its exact patch-ID lookup failed. The attachment adds
  the same line with different surrounding context. `b4 dig -a` found
  one revision, v1. The recovered thread consists of the submission and
  Iwai’s acceptance reply. Neither message contains a change request,
  objection, or stable nomination. [Submission](https://patch.msgid.link
  /CA+2LKoO7He4DciWnx7qcwndwpZNxA4R1FMTpXGSTVK_k9J6Svg@mail.gmail.com) ·
  [Reply](https://lore.kernel.org/all/8733tlsw8y.wl-tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` and the message headers identify `alsa-
  devel`, `linux-sound`, Takashi Iwai, and Jaroslav Kysela as
  recipients. Iwai replied. The thread contains no independent hardware-
  test report.
- **4.3 Record:** One reporter identified the laptop and codec subsystem
  ID `0x19e5320d` and provided before-and-after ALSA, pin-sense, and
  PipeWire observations. The demonstrated failure is simultaneous
  speaker and headphone playback during ordinary use. [Original hardware
  report](https://patch.msgid.link/CA+2LKoO7He4DciWnx7qcwndwpZNxA4R1FMTp
  XGSTVK_k9J6Svg@mail.gmail.com)
- **4.4 Record:** The posting has one patch attachment. Revision,
  subject, and author searches found the same thread. No companion patch
  was identified.
- **4.5 Record:** The stable-archive search returned no match for
  `19e5:320d`. The broader WRT-WX9 search found older messages whose
  diffs specify `320f`. I found no stable-specific objection or
  nomination for this variant.

### Phase 5 — Code semantics

- **5.1 Record:** The only changed object is `alc269_fixup_tbl[]`. The
  existing functions relevant to the decision are `alc269_probe()`,
  `snd_hda_pick_fixup()`, and `alc_fixup_headset_mode()`. [Probe and
  table lookup](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:9458)
- **5.2 Record:** The local driver registers codec ID `0x10ec0256` as
  ALC256 and uses `alc269_probe()` as its probe callback. That callback
  passes the model list and quirk table to `snd_hda_pick_fixup()`. The
  matching code checks the codec subsystem ID as a fallback, so the
  codec ID pair supplied by the reporter is relevant even though the
  initializer is named `SND_PCI_QUIRK`. [ALC256
  registration](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:9537) · [Subsystem-ID
  lookup](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:1020)
- **5.3 Record:** `alc_fixup_headset_mode()` sets the headset pin-
  parsing flags before probe, installs the headset and automute hooks
  during probe, and updates headset state at initialization.
  `alc_update_headset_mode()` reads jack presence and updates the
  outputs. [Fixup implementation](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/realtek.c:2130) · [Headset-state
  handling](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/realtek.c:2035)
- **5.4 Record:** A physical insertion reaches the HDA jack-event
  handler. The registered headphone callback dispatches the Realtek
  automute hook, which updates headset state and outputs. ALSA reports
  the jack state to userspace. The reporter observed the resulting
  PipeWire route change. [Jack-event dispatch](/home/sasha/linux-
  cve/sound/hda/common/jack.c:731) · [Callback
  registration](/home/sasha/linux-cve/sound/hda/codecs/generic.c:4730) ·
  [Realtek callback](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/realtek.c:2102)
- **5.5 Record:** The neighboring Huawei entries select board-specific
  fixups. In particular, `320f` uses
  `ALC256_FIXUP_ASUS_MIC_NO_PRESENCE`, which overrides a microphone pin.
  Keeping separate exact entries preserves that distinction. [Huawei
  entries](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8496)
  · [`320f` pin fixup](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:5878)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The Makefile confirms 7.3.6. The target driver and
  headset-mode mapping exist, and a sound-tree search found no
  `19e5:320d` entry. [Kernel version](/home/sasha/linux-cve/Makefile:2)
  · [Local fixup](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:4897)
- **6.2 Record:** The upstream diff fails ordinary `git apply --check`
  because its trailing context includes a `19e5:3e13` entry absent
  locally. **No prerequisite is needed.** The original email attachment
  passes `git apply --check`, and a three-way file merge of the upstream
  commit against local source succeeds with exactly one insertion. The
  resulting `alc269.o` compiled against the local prepared tree.
- **6.3 Record:** The current table and path-limited history contain the
  `320f` fix and the vendor LED fallback. Neither maps `320d` to headset
  mode. I found no equivalent local fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in reach. The change is in ALSA’s
  Realtek HDA codec driver and selects behavior by subsystem ID. The
  ALC269-family driver is built under `CONFIG_SND_HDA_CODEC_ALC269`.
  [Kconfig](/home/sasha/linux-cve/sound/hda/codecs/realtek/Kconfig:45) ·
  [Build rule](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/Makefile:20)
- **7.2 Record:** The last 20 local Realtek-directory commits show
  active maintenance, including fixes for headset microphones, internal
  speakers, and mute LEDs.

### Phase 8 — Impact and risk

- **8.1 Record:** The demonstrated affected population is users of a
  Huawei WRT-WX9 with the ALC256 codec reporting `19e5:320d`, on kernels
  using this driver.
- **8.2 Record:** Ordinary headphone insertion is sufficient. The
  reporter found the failure repeatable. A user needs physical access to
  the jack and no administrative operation to encounter the symptom.
  [Hardware report](https://patch.msgid.link/CA+2LKoO7He4DciWnx7qcwndwpZ
  NxA4R1FMTpXGSTVK_k9J6Svg@mail.gmail.com)
- **8.3 Record:** **MEDIUM** severity. The speakers play audio the user
  routed to headphones, and automatic switching fails. The report
  documents a functional audio regression with directly observable
  output.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The change restores expected behavior on every insertion for
  the reported machine. An exact match selects an existing, hardware-
  tested fixup, and that fixup retains the Huawei LED handling.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes measured hardware
  behavior, a missing local ID, equivalence to the tested model
  override, maintainer acceptance, and a successful local object build.
  The practical limitation is a context mismatch in the upstream diff.
  The posted attachment and three-way merge both resolve it. The first
  affected release, behavior on additional `320d` units, and a hardware
  boot of the patched v7.3.6 tree remain unverified.
- **9.2 Record:** The six requested criteria are assessed below. The
  local stable rules explicitly include hardware quirks that fix a real
  user problem. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact ID maps to the fixup
tested on the affected laptop. The merged source compiles locally. |
| Fixes a real user bug | PASS | ALSA jack state, codec pin sense,
PipeWire routing, and audible output were checked. |
| Fixes an important issue | PASS | Repeatable loss of speaker
automuting during normal headphone use qualifies as a hardware quirk. |
| Small and contained | PASS | One table entry, one file, +1/−0. |
| No new feature or API | PASS | Reuses an existing fixup and codec
driver. |
| Can apply to this tree | PASS | Posted attachment applies directly.
Three-way merging the upstream change produces the same insertion. |

- **9.3 Record:** The applicable exception is a **hardware-specific
  audio quirk** in an existing driver.
- **9.4 Record:** The technical evidence supports backporting this
  single entry to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified `7f5672dc187d` by path-limited subject search and read
its full Git message. Compared its subject, trailers, claimed mechanism,
and test results with the original email. |
| 2 | Inspected the commit diff, blob pair, and `--numstat`. Confirmed
one initializer, +1/−0. Read the exact-match macro, sibling entry,
vendor fallback, and fixup chain. |
| 3 | Blamed the Huawei rows and model mapping. Read the driver split,
original `320f` commit, and neighboring Huawei commit. Used `merge-base
--is-ancestor` to verify the sibling’s history. Checked file, author,
and fixup-related history with path limits and read `MAINTAINERS`. |
| 4 | Ran `b4 dig` normally and with `-a`, `-w`, and `-m`. Read both
recovered messages, original headers, and the attachment. The public web
fetch failed. The b4 archive service supplied the thread and the
subject, author, and stable-list search results. |
| 5 | With semcode unavailable, searched local source and read HDA
driver binding, probe, PCI/codec matching, fixup dispatch, jack
callbacks, output muting, and sibling quirks. Confirmed that
`0x80000000` is the HDA pin-presence bit. [Presence
definition](/home/sasha/linux-cve/include/sound/hda_verbs.h:415) |
| 6 | Checked `HEAD`, the Makefile, target-file contents, and relevant
history. Tested the upstream diff, a reduced-context diff, the original
attachment, and a three-way merge. Confirmed the merged file differs by
+1/−0 and compiled it as an isolated x86-64 object. The checkout’s saved
configuration disables the Realtek driver, so this was an object-level
build check. |
| 7–8 | Read the driver Kconfig and Makefile and inspected 20 local
subsystem commits. Grounded the reach and severity assessment in the
exact ID match, normal jack-event path, and reporter’s measurements. |
| 9 | Checked the six criteria against the local stable rules.
**Unverified:** the first affected kernel, further affected units, and
runtime behavior of a patched v7.3.6 kernel on the laptop. Runtime
evidence comes from the reporter’s equivalent-fixup test. |

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index d78d166aeeab8..82828e4b356fb 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8684,6 +8684,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1854, 0x0490, "LG Gram Style 14 (14Z90RS)", ALC298_FIXUP_LG_GRAM_STYLE_14),
 	SND_PCI_QUIRK(0x1854, 0x0554, "LG gram 16 (16Z90TR)", ALC298_FIXUP_SAMSUNG_AMP_V2_2_AMPS),
 	SND_PCI_QUIRK(0x19e5, 0x3204, "Huawei MACH-WX9", ALC256_FIXUP_HUAWEI_MACH_WX9_PINS),
+	SND_PCI_QUIRK(0x19e5, 0x320d, "Huawei WRT-WX9", ALC269_FIXUP_HEADSET_MODE),
 	SND_PCI_QUIRK(0x19e5, 0x320f, "Huawei WRT-WX9 ", ALC256_FIXUP_ASUS_MIC_NO_PRESENCE),
 	SND_PCI_QUIRK(0x19e5, 0x3212, "Huawei KLV-WX9 ", ALC256_FIXUP_ACER_HEADSET_MIC),
 	SND_PCI_QUIRK(0x19e5, 0x3e13, "Huawei MACHR-WX9", ALC256_FIXUP_HUAWEI_MACHR_WX9_PINS),
-- 
2.53.0

