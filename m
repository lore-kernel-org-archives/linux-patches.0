Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874045;
	b=C+ZpsFT9vLH8ceBEXjlSTDplFUYivRB2AG7Qm3GCNED+cA/Q8TTBDoj1lYP0cYQDA0Gs
	 pCugglofH6oky+MP0QZBPTf+5+0Cc6Bskxv2g+oExYHfEklfcMR5muo/YoBW6MJR8UrUP
	 CMrAVIskndGcXMVgOSaHiOWdB0wxZl+nLJFk3LP62Jy4s5n6WVTngRaIm5mYkeZuNFIs8
	 ihghLL5o4lypl9eE7wsBv7fCkwOoPongeRqErIQcxZZW5r2BDEGnj/9tTxyR45hjBC7HK
	 +O/HBS0xmQhCm4S56FKal1zAR0ByT4F4ro8cE+u82jC0sXAPql8SxEGyy8OfwzocQAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3rfzttj/h5iGkKrZLAnSRpkmFKbyn9z1YuxXAP1St+A=;
	b=LnBN+Xi8njlhT2MjBItrlxoZtYGkPoWmXNuJG3ZrZbUERvTdo8HpwXyBqrQVd8Oq4uMj
	 bJDlO90YHoAyT8zANaQ/qGGFgGvP3q3Fnh9j2pjikR6UdogW5qUn/XULmBoPUvqpg+Whn
	 tHWrzPS4azjVj/VzF+EK8qIcM9MWoAQ7OseC1aRJkyb7kQBciMZP5GLo8rTobNaQdYkeW
	 zd8xyIJ9RL29QisBZuk0A1Vb9HzAcM8+ywU0avuRo9xlzWoybi0eCcgRoybvNjl0GH4Dx
	 9Hcobx6Ril7dC7klLOEUcqjULu1tDMTg8wW7/Qi5gqzkEbKDCUxCewnRRhLupPc59RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJU7W4QP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F81F60DBD62;
	Mon, 21 Dec 2026 17:27:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KJU7W4QP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88D81F000DA;
	Mon, 21 Dec 2026 17:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874045;
	bh=3rfzttj/h5iGkKrZLAnSRpkmFKbyn9z1YuxXAP1St+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KJU7W4QPLjCcaV/X8R3j1WvpWBWn+w1xBvVG6mHxxJldIjdABqRds+FlVCG7ERlGv
	 LbSvEpG2KAvdEvdkAIPu8KSyzQRrx44pHb252ONgjwUDhCXxnum82uKbSxrEY0I87t
	 PJ+Igmbt3yzsh93hUDnqcKYy0Y78OuJT9gLzuZa+zbjAeu5fuRApfrd741ZZT0Mr+g
	 ZZkWQ1d5eqNwhiaNTFdThFY30bOmushYGM/tFgJFVI2j/9M3v0LcDAGWVFuNHR0kRa
	 /YLP5fmn6elafeXoOJ/io6OsTc64lo8cPL/z2fpCKL/yxwDjdM32GfnfpmPJpQa2Go
	 B1xpwj4LrgKlQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zhang Heng <zhangheng@kylinos.cn>,
	Roman Maidanovych via B4 Relay <devnull+devuarpd.gmail.com@kernel.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Fix DAC binding for Lenovo Legion Pro 7 16ARX8H
Date: Mon, 21 Dec 2026 11:56:04 -0500
Message-ID: <20261221171316.1184659-449-sashal@kernel.org>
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

[ Upstream commit df6cc85923d96381a24f2a24ac2cb6ac92220a8e ]

The Lenovo Legion Pro 7 16ARX8H (SSID 17aa:38a7) uses the TAS2781
I2C DAC. The generic ALC287_FIXUP_TAS2781_I2C quirk assumes two
speakers (0x14 and 0x17). It forcibly binds 0x14 to DAC 0x02, and
binds 0x17 and 0x21 to DAC 0x03.

However, this machine only has 0x17 as the speaker and lacks 0x14,
which leads to incorrect DAC binding. To fix this, chain the
alc295_fixup_asus_dacs() fixup before the generic quirk to ensure
the correct DAC routing for this hardware layout.

Tested-by: Roman Maidanovych via B4 Relay <devnull+devuarpd.gmail.com@kernel.org>
Link: https://bugzilla.kernel.org/show_bug.cgi?id=221735
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261104100427.474270-1-zhangheng@kylinos.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `df6cc85923d9` to the checked-out `v7.3.6` tree.** Its
Realtek driver still assigns the Legion’s speaker and headphone pins to
the same DAC. A user showed that this can leave both outputs nearly
silent after a headphone plug/unplug cycle. On the affected hardware,
the minimal patch gave each output its own DAC and volume control. All
three hunks apply cleanly to `v7.3.6`, and the patched codec source
compiled successfully. [Hardware
report](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c1) ·
[Hardware test](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c12)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: hda/realtek`. Action `Fix`. The
  stated intent is to correct DAC binding on the Lenovo Legion Pro 7
  16ARX8H with codec subsystem ID `17aa:38a7`.
- **1.2 Record:** `Tested-by` Roman Maidanovych via B4 Relay
  `<devnull+devuarpd.gmail.com@kernel.org>`. `Signed-off-by` Zhang Heng
  `<zhangheng@kylinos.cn>` and Takashi Iwai `<tiwai@suse.de>`. The two
  `Link` trailers point to the bug report and original submission. There
  are no `Fixes`, `Reported-by`, `Reviewed-by`, `Acked-by`, or stable
  `Cc` trailers. [Bug
  221735](https://bugzilla.kernel.org/show_bug.cgi?id=221735) ·
  [Original submission](https://patch.msgid.link/20261104100427.474270-
  1-zhangheng@kylinos.cn)
- **1.3 Record:** The message identifies a hardware-layout mismatch. The
  generic fixup assigns DAC `0x02` to speaker pin `0x14` and DAC `0x03`
  to both `0x17` and `0x21`. This machine uses only `0x17` for its
  speaker. The message supplies no affected version, crash trace, or
  detailed playback symptom. The linked report supplies the playback
  evidence. [Reporter’s
  diagnosis](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c1)
- **1.4 Record:** This is an explicit functional fix. Its significance
  is that a desktop mixer can attenuate both physical outputs through
  their shared DAC. [Reporter’s mixer and codec
  observations](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c1)

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/hda/codecs/realtek/alc269.c`, with
  **8 insertions and 1 deletion**. The three hunks touch an enum,
  `alc269_fixups[]`, and `alc269_fixup_tbl[]`. No function body changes.
- **2.2 Record:** Hunk 1 appends the private ID
  `ALC287_FIXUP_TAS2781_I2C_DAC`. Hunk 2 defines it using the existing
  `alc295_fixup_asus_dacs()` callback and the existing TAS2781 chain.
  Hunk 3 switches the `17aa:38a7` codec entry to that ID, in its
  existing position ahead of the shared PCI ID `17aa:386f`. [Local quirk
  table](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8377)
- **2.3 Record:** The code establishes an important detail about
  execution order. `.chained_before = true` makes the dispatcher execute
  the **generic TAS2781 chain first**. Its ThinkPad callback installs
  the shared-DAC preferences. The outer callback then replaces them with
  speaker `0x17 → 0x02` and headphone `0x21 → 0x03` during `PRE_PROBE`.
  This last assignment is the one the output parser reads.
  [Dispatcher](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:793)
  · [Generic mapping](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:2784) · [Replacement
  mapping](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:2507)
- **2.4 Record:** The patch preserves TAS2781 amplifier setup and the
  headset fixups. Its regression risk is low because it changes one
  codec match and uses an existing routing callback. The material risk,
  incorrect speaker or headphone behavior after switching outputs, was
  exercised on the target hardware. [Hardware
  test](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c12)

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the `38a7` codec match to
  `d35dfb6329ac`. That commit selected the TI amplifier quirk for this
  model, bringing the generic DAC preferences with it. Ancestry checks
  place the entry in `v7.2-rc4` and outside `v7.2-rc3`. Its first
  mainline release was `v7.2`. This dates the specific codec match under
  review.
- **3.2 Record:** The candidate has no `Fixes` trailer. Inspection of
  the introducing diff and an ancestry check independently confirm that
  `d35dfb6329ac` is in local `HEAD`.
- **3.3 Record:** The related local commit `7e77c09e23da` reordered the
  `38a7` and `38a8` entries. Its diff kept both on the generic TAS2781
  quirk. The recent file history showed other machine-specific fixes.
  The candidate was submitted as patch 1 of 3.
- **3.4 Record:** Zhang Heng is a recurring contributor to this driver.
  The path-limited author history includes the Legion table reorder and
  several other codec quirks. `MAINTAINERS` lists Takashi Iwai, the
  final signatory, and Jaroslav Kysela as sound maintainers. [Local
  maintainer entry](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** The codec match, DAC callback, TAS2781 chain, and
  `chained_before` dispatcher semantics are all present locally. Patch 1
  stands alone. Patch 2 consumes the ID introduced by patch 1 for a
  second codec ID. [Patch 2 diff](https://linux.googlesource.com/linux/k
  ernel/git/torvalds/linux/+/994cd0af4dcd1ae34c990deb06079d7b1e30a1da)

### Phase 4 — Mailing list and hardware report

- **4.1 Record:** `b4 dig` matched the exact patch ID. `b4 dig -a` found
  one posted revision, v1, dated November 4, 2026. Earlier prototypes
  were exchanged in Bugzilla. The four-message mailing-list thread
  contains the three submissions and Iwai’s acceptance, with no
  objection, requested change, or explicit stable nomination. [Submissio
  n](https://patch.msgid.link/20261104100427.474270-1-
  zhangheng@kylinos.cn) · [Maintainer
  reply](https://lkml.iu.edu/hypermail/linux/kernel/2611.0/11154.html)
- **4.2 Record:** `b4 dig -w` identified Iwai, Kysela, the Realtek
  contact `kailang@realtek.com`, `linux-sound`, `linux-kernel`, Zhang
  Heng, and Roman Maidanovych. Iwai replied. Maidanovych supplied the
  hardware test. [Discussion thread](https://lore-
  kernel.gnuweeb.org/lkml/87zevou09a.wl-tiwai%40suse.de/T/)
- **4.3 Record:** One hardware tester is documented. With the generic
  quirk active, the reporter observed nearly silent headphones and both
  outputs stuck at low volume after jack switching. A newer PipeWire
  profile avoided the audible failure on their setup, although the
  shared routing persisted. On `7.3.1`, the reporter tested the minimal
  DAC change and supplied the resulting codec connections: `0x17 →
  0x02`, `0x21 → 0x03`. Independent mixer controls, repeated
  plug/unplug, speaker playback, and desktop volume keys worked. The
  report separately tracks TAS2781 runtime-suspend trouble. [Original
  symptom](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c1) ·
  [PipeWire
  qualification](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c5)
  · [Final test and codec
  dump](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c12)
- **4.4 Record:** Patch 2 extends the new quirk to `17aa:38a8`. Patch 3
  addresses boot-time pop noise on an ASUS PRIME B650M-K in `alc662.c`.
  Neither is needed for the `38a7` correction. [Series
  thread](https://lore-kernel.gnuweeb.org/lkml/87zevou09a.wl-
  tiwai%40suse.de/T/)
- **4.5 Record:** Stable-list archive searches found discussion of the
  earlier amplifier-selection fix. Searches for this DAC fix found no
  separate stable-specific nomination, rejection, or technical
  objection. That is limited to the archive results retrieved. [Earlier
  stable-list discussion](https://lore-kernel.gnuweeb.org/stable/2026071
  2213708.1835469-1-damien.laine@gmail.com/)

### Phase 5 — Code semantics

- **5.1 Record:** The candidate changes no functions. The decisive
  existing callbacks are `tas2781_fixup_tias_i2c()`,
  `alc285_fixup_thinkpad_x1_gen7()`, and `alc295_fixup_asus_dacs()`.
- **5.2 Record:** `alc269_probe()` passes the model and quirk tables to
  `snd_hda_pick_fixup()`, then invokes `snd_hda_apply_fixup(PRE_PROBE)`
  before parsing the outputs. `__snd_hda_apply_fixup()` dispatches the
  callbacks through the selected table entry. This is codec
  initialization. [Probe](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:9458) · [Callback
  dispatch](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:811)
- **5.3 Record:** The TAS2781 callback calls `comp_generic_fixup()` for
  the `TIAS2781` I²C component. The ThinkPad callback allows DACs `0x02`
  and `0x03` for pin `0x17` and supplies its default preferences. The
  outer callback assigns a static preference table. The generic parser
  reads those pairs through `get_preferred_dac()` during
  `try_assign_dacs()`. [Component setup](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:3292) · [DAC
  selection](/home/sasha/linux-cve/sound/hda/codecs/generic.c:1392)
- **5.4 Record:** The HDA driver binds the ALC287 to `alc269_probe()`.
  The selected fixup runs before `alc269_parse_auto_config()` calls into
  the generic parser. Users encounter the resulting routing through
  ordinary playback, volume adjustment, and headphone switching. [Codec
  registration](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:9550) · [User
  observations](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c1)
- **5.5 Record:** The local ASUS UX430UA quirk already uses the same DAC
  callback. The adjacent Legion `38a8` entry uses the generic mapping in
  this checkout and is addressed separately upstream. [Existing callback
  use](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8010) ·
  [Sibling patch](https://linux.googlesource.com/linux/kernel/git/torval
  ds/linux/+/994cd0af4dcd1ae34c990deb06079d7b1e30a1da)

### Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The top-level Makefile agrees. The local `38a7` entry
  still points directly to `ALC287_FIXUP_TAS2781_I2C`. [Local
  source](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:8377)
- **6.2 Record:** `git apply --check --verbose` accepted all three
  upstream hunks with line offsets only. I also applied the diff to a
  temporary copy of the exact `HEAD` source and compiled `alc269.o`
  against this checkout. No backport adjustment was needed.
- **6.3 Record:** The local history contains the earlier amplifier match
  and table reorder. Inspection of the active chain confirms that the
  shared-DAC mapping remains effective. No equivalent correction was
  found.

### Phase 7 — Subsystem context

- **7.1 Record:** ALSA HD-audio, Realtek ALC269-family driver for the
  ALC287 codec. **PERIPHERAL** for impact scope: this change targets a
  single laptop codec SSID. [Codec table](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:8377)
- **7.2 Record:** The subsystem is active. The last 20 local commits
  under `sound/hda/codecs/realtek/` include November fixes for speaker
  output, microphones, codec initialization, and mute LEDs.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is owners of the Lenovo Legion
  Pro 7 16ARX8H reporting **codec** SSID `17aa:38a7`, using the Realtek
  HDA driver and TAS2781 I²C speaker support. The shared **PCI** SSID
  `17aa:386f` alone does not identify this hardware. [Reported hardware
  identifiers](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c0)
- **8.2 Record:** The wrong preferences are installed at codec probe. An
  ordinary desktop user can encounter the audible failure by switching
  between headphones and speakers with a mixer profile that attenuates
  the shared control. The reporter also verified that the symptom
  depends on mixer policy.
  [Trigger](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c1) ·
  [Profile-dependent
  behavior](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c5)
- **8.3 Record:** **MEDIUM severity.** The documented failure is loss of
  usable audio and volume control on the affected device. The hardware
  test confirms independent controls and working playback after the
  change. [Test
  results](https://bugzilla.kernel.org/show_bug.cgi?id=221735#c12)
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The patch corrects the topology in the driver, preserves
  amplifier initialization, and confines the new routing to one codec
  match. The tester exercised both outputs and the transition between
  them. [Tested
  patch](https://bugzilla.kernel.org/attachment.cgi?id=311351)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the active incorrect
  mapping in local source, an observed playback failure, a hardware test
  with before-and-after routing, a clean application, and a successful
  object build. The limiting evidence is that one tester is documented
  and some userspace profiles mask the symptom. Runtime behavior on the
  exact `v7.3.6` build was not independently tested.
- **9.2 Record:** The six requested stable checks give the following
  results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Dispatcher order and DAC
  values agree with the hardware test. |
  | Real user-visible bug | PASS | The reporter observed nearly silent
  outputs and ineffective desktop volume control. |
  | Important issue | PASS | Normal playback can become unusable on the
  affected hardware. The stable rules expressly include hardware quirks.
  |
  | Small and contained | PASS | One file, +8/−1, three hunks, 34 diff
  lines including standard context and headers. |
  | No new feature or API | PASS | The patch corrects routing behind
  existing playback and mixer functionality using a private fixup ID. |
  | Applies to this tree | PASS | All three hunks applied cleanly and
  the patched codec object compiled. |

- **9.3 Record:** The applicable stable exception is a **hardware-
  specific audio-routing quirk** for an existing driver and an existing
  device match.
- **9.4 Record:** Backport the candidate as written to `v7.3.6`. The
  hardware-tested change corrects the local routing defect without a
  prerequisite patch.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `df6cc85923d96381a24f2a24ac2cb6ac92220a8e` by a path-
limited subject search. Read its full message and all five trailers. |
| 2 | Read `git show --numstat` and the complete diff. Checked both DAC
tables, the TAS2781 chain, and the dispatcher’s `chained_before`
implementation. |
| 3 | Ran focused `git blame`, inspected the introducing and reorder
diffs, and checked ancestry against `HEAD` and release tags. Reviewed
path-limited file, function-name, and author history and the local
`MAINTAINERS` entry. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. Read all four archived
messages. Direct web fetches and some archive queries failed. The saved
mbox, alternate lore archives, and Bugzilla REST API supplied the
thread, report, comments, and attachment. Compared the tested attachment
with the upstream diff: **all nine added or removed lines are
identical**. |
| 5 | Used `git grep` and source inspection to trace codec registration,
probe, SSID lookup, fixup dispatch, component setup, output parsing, DAC
selection, and sibling uses. An initial generic-parser path lookup
missed; the implementation was verified in `sound/hda/codecs/generic.c`.
|
| 6 | Verified `HEAD`, the Makefile version, the target file’s agreement
with `HEAD`, and local history. Dry-run application passed. An isolated
build of the patched `alc269.o` produced an x86-64 relocatable object. |
| 7 | Read the codec and side-codec Kconfig and Makefiles and the latest
20 path-limited Realtek subsystem commits. |
| 8 | Cross-checked the scope, trigger, and severity against the local
match logic and Bugzilla comments 1, 5, 7, and 12. The reporter
explicitly separated the runtime-suspend problem from the DAC test. |
| 9 | Checked the local stable rules, upstream ancestry, diff size,
prerequisites, and test evidence. **Unverified:** a hardware run on
exactly `v7.3.6` and the number of affected users beyond the documented
tester. |

**YES**

 sound/hda/codecs/realtek/alc269.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 82828e4b356fb..4372b8b03fb03 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4545,6 +4545,7 @@ enum {
 	ALC256_FIXUP_IPASON_SMARTBOOK_S1,
 	ALC256_FIXUP_ASUS_SPEAKER_COEFS,
 	ALC245_FIXUP_MINISFORUM_V3_MIC_NO_PRESENCE,
+	ALC287_FIXUP_TAS2781_I2C_DAC,
 };
 
 /* A special fixup for Lenovo C940 and Yoga Duet 7;
@@ -7050,6 +7051,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC285_FIXUP_THINKPAD_HEADSET_JACK,
 	},
+	[ALC287_FIXUP_TAS2781_I2C_DAC] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc295_fixup_asus_dacs,
+		.chained_before = true,
+		.chain_id = ALC287_FIXUP_TAS2781_I2C,
+	},
 	[ALC287_FIXUP_ASUS_ALLY_X] = {
 		.type = HDA_FIXUP_PINS,
 		.v.pins = (const struct hda_pintbl[]) {
@@ -8556,7 +8563,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	HDA_CODEC_QUIRK(0x17aa, 0x386a, "Lenovo Yoga 7 16IAP7", ALC287_FIXUP_YOGA9_14IAP7_BASS_SPK_PIN),
 	HDA_CODEC_QUIRK(0x17aa, 0x386e, "Legion Y9000X 2022 IAH7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x386e, "Yoga Pro 7 14ARP8", ALC285_FIXUP_YOGA_SPEAKER2_TO_DAC1),
-	HDA_CODEC_QUIRK(0x17aa, 0x38a7, "Legion Pro 7 16ARX8H", ALC287_FIXUP_TAS2781_I2C), /* this must match before PCI SSID 17aa:386f below */
+	HDA_CODEC_QUIRK(0x17aa, 0x38a7, "Legion Pro 7 16ARX8H", ALC287_FIXUP_TAS2781_I2C_DAC), /* this must match before PCI SSID 17aa:386f below */
 	HDA_CODEC_QUIRK(0x17aa, 0x38a8, "Legion Pro 7 16ARX8H", ALC287_FIXUP_TAS2781_I2C), /* this must match before PCI SSID 17aa:386f below */
 	SND_PCI_QUIRK(0x17aa, 0x386f, "Legion Pro 7i 16IAX7", ALC287_FIXUP_CS35L41_I2C_2),
 	SND_PCI_QUIRK(0x17aa, 0x3870, "Lenovo Yoga 7 14ARB7", ALC287_FIXUP_YOGA7_14ARB7_I2C),
-- 
2.53.0

