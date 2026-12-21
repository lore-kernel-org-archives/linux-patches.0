Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873443;
	b=N53KC+d1ka499pKbb1ELa80P+biU9ds5wk2p/yva4WVi7pfK7KjbhUKj1d2GOQPBtsy2
	 xOx7wZlUosKqqiX20WVD2TjMk6DQkp5OyNuR2ZiVnOCQcA6a8kSh8csnCEwcy5KqHde5Y
	 PLcXSHVfxBhNTsxIheJauU2yzn9QeJLoFmo9ueBKob8GJU3eeogOMpCsQOnTwsIT54Y3f
	 18N5ZOshyMOEYL4pLwImHNdDsHNHGIpflpKRlm6xJj1Ww35gMrl2WwF/JTUV7aAPt7ADg
	 cMGMFnxvwWLgh1t9ouCItp583FTHioo0UkV4DUcIk/1hQVsATcZK1jfH4fNSlTmPrsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=y0K3pjhvfSMSBqKguCYu3CWZNLTKUj1GRhYkbPjL5rU=;
	b=ef8iGVi771d1GDsJ+KtM8WXMdKN+g6o45lFZM2NpeRjdjVeYSDnjMt7oFzJwAfuoIl2s
	 EjrYrHD8lZNtrzKu3ukTsopOcfMDr2o3+kp782zYfZUV0/JXh1mPlRir/ZI9aI6to3bg2
	 qSM4gcjIoWkM0bHTzBoLt9LsjF4uO4JZiEw4HI3acbb1AkCF4ivHNsmvzfeEupVSH6cQF
	 Zgp2IrWKBLmoFMKc0I0WU5qpWGfddsU1EJRaEIZUVqpeVaIXUWBIbvp0nPn6T+F/Fpsms
	 zaUMHLfBAe2e73i3ZOFL5jE+yFjoCtWYWtkzwdJYVKMLVELtTby7vv+haLKkbzRKK1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyS0LJTY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB0CB607FD68;
	Mon, 21 Dec 2026 17:17:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eyS0LJTY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A20181F000DB;
	Mon, 21 Dec 2026 17:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873443;
	bh=y0K3pjhvfSMSBqKguCYu3CWZNLTKUj1GRhYkbPjL5rU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eyS0LJTY/pTevuIMf79654sgBlK0QTwsin5ik8iFiBhG/s+Uk6L1+cWitOzSHq6JT
	 35qvjBREvvQAdEkxd3LSL79nfo6cC/kCIoSlF5HLDvk162qfq3HOY5I4fPGIvtvBkT
	 0zq9pCoVTbhhnEFUwkNPdgxDxQNviuLOSL0KoZplk89edfqX1D7DtTPSb7JNCo9hgs
	 f5tEqOwmzNmbkj5iOgyp5snw5K8b9BwecPkMhpAliUERc810yFoofI1pEQW6V5pB02
	 agSbCfUlPfCCJVduemaP8hgMxy5pw4OhbpTL0e8L2PHmsGvgXYFjGqzy6acrYMY9+9
	 nFVRBkxvH/8xQ==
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
Subject: [PATCH AUTOSEL 7.3] ALSA: hda/realtek: Enable mute LEDs on HP Laptop 15-fd1xxx
Date: Mon, 21 Dec 2026 11:50:46 -0500
Message-ID: <20261221171316.1184659-131-sashal@kernel.org>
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

[ Upstream commit 1777f64fe0b20b7d478a7e4ccf6ceb6ca7547f6f ]

The HP Laptop 15-fd1xxx (ALC236, subsystem 103c:8cac) has no working
mute or mic-mute LED. Both are driven by the existing
ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO quirk (COEF 0x07 bit 0 and GPIO0,
active low), as confirmed by hda-verb tests. Add the SSID entry.

Link: https://bugzilla.kernel.org/show_bug.cgi?id=195827
Signed-off-by: Zhang Heng <zhangheng@kylinos.cn>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261118015552.201306-5-zhangheng@kylinos.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport commit `1777f64fe0b20` to the checked-out **Linux v7.3.6**
tree. The reporter verified both LED circuits on the exact HP subsystem
ID, and the local driver already implements their register settings and
polarity. The patch applies cleanly. A compiled lookup test confirmed
that `103c:8cac` is the only HP subsystem ID whose result changes.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: hda/realtek`. Action `Enable`. The
  commit connects the HP Laptop 15-fd1xxx to an existing speaker-mute
  and microphone-mute LED fixup.
- **1.2 Record:** All four trailers are `Link:
  https://bugzilla.kernel.org/show_bug.cgi?id=195827`, `Signed-off-by:
  Zhang Heng <zhangheng@kylinos.cn>`, `Signed-off-by: Takashi Iwai
  <tiwai@suse.de>`, and `Link: https://patch.msgid.link/20261118015552.2
  01306-5-zhangheng@kylinos.cn`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailers.
- **1.3 Record:** Both mute indicators fail on the ALC236 with subsystem
  ID `103c:8cac`. The author identifies a missing quirk-table entry and
  cites `hda-verb` tests. The commit gives no affected kernel version.
  The reporter identifies `7.3.4-1-cachyos`. [Original report, comment
  22](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c22)
- **1.4 Record:** “Enable” describes a hardware bug fix. The laptop has
  two working physical indicators that the driver fails to operate
  during ordinary mute changes. [Hardware test, comment
  24](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c24)

### Phase 2 — Diff analysis

- **2.1 Record:** One file, `sound/hda/codecs/realtek/alc269.c`,
  **+1/−0**. The only modified object is the static `alc269_fixup_tbl[]`
  table. No function changes.
- **2.2 Record:** Before the change, the exact-ID table has no entry
  between `103c:8ca7` and `103c:8caf` for this laptop. The reporter’s
  probe log shows the HP vendor fallback, printed as `103c:0000`. The
  new row selects `ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO` during normal
  codec probe, before the fallback lookup. [Local
  probe](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9458) ·
  [Reporter’s probe
  log](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c24)
- **2.3 Record:** The bug is a missing hardware quirk. The hardware test
  established **F5 speaker LED on when COEF `0x07` bit 0 is set**, and
  **F8 mic LED on when GPIO0 is clear**. The local fixup implements both
  polarities. [Speaker setup](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:1614) · [Combined
  fixup](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:1826) ·
  [Hardware
  results](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c24)
- **2.4 Record:** The fix is surgical. `SND_PCI_QUIRK` uses a `0xffff`
  subdevice mask. A before-and-after test over all 65,536 HP subsystem
  device values found exactly one changed lookup. Regression risk is
  very low. [Quirk macro](/home/sasha/linux-
  cve/include/sound/core.h:433)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the neighboring `8ca7` and `8caf`
  rows to `aeeb85f26c3b`. An omitted ID has no line to blame. The
  omission is verifiable at the v7.3 release and at local HEAD. The
  first affected release is unknown.
- **3.2 Record:** There is no `Fixes:` target. The relevant
  implementation history is `b72a6ddf6af2`, which added the combined
  quirk, and `70d6df5cb599`, which corrected mic-LED polarity. Both are
  ancestors of local HEAD.
- **3.3 Record:** Local file history includes `27a868b40e7d` for the HP
  15-fd2xxx and `e23a825dcd53` for the HP 15-fc0xxx. The candidate was
  submitted in a four-patch series. The other diffs address different
  machines.
- **3.4 Record:** The author-filtered history shows Zhang Heng is a
  recurring Realtek contributor, including the 15-fc0xxx fix. Takashi
  Iwai committed the candidate and is a listed sound maintainer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** The quirk constant, callback, and polarity handling
  all exist in v7.3.6. None of the three companion patches supplies a
  dependency.

### Phase 4 — Mailing list and hardware report

- **4.1 Record:** `b4 dig` matched the patch ID to **v2 4/4**. The v2
  cover letter says the author introduced this HP patch when dropping an
  unrelated amplifier patch after review. Takashi Iwai confirmed
  application of all four upstream. The retrieved thread contains no
  objection to this HP change or stable nomination. `b4 dig -a` returned
  v2 as the only matching revision.
  [Submission](https://lore.kernel.org/linux-
  sound/20261118015552.201306-5-zhangheng@kylinos.cn/) · [Maintainer
  reply](https://lore.kernel.org/linux-sound/87tslewb78.wl-
  tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` identified both sound maintainers, Takashi
  Iwai and Jaroslav Kysela, plus `linux-sound` and `linux-kernel`. Iwai
  replied. Kysela’s inclusion establishes receipt only.
- **4.3 Record:** One identifiable reporter in Bugzilla tested this
  exact model. Their ALSA dump confirms `103c:8cac` on both the PCI
  audio controller and the ALC236 codec. They toggled both LEDs on and
  off with direct verbs. They explicitly said they had not built the
  patched kernel. [ALSA hardware dump](https://alsa-
  project.org/db/?f=2b7bf71ea45344810cad7637780020394d73c395) · [Test
  results](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c24) ·
  [Scope of
  testing](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c26)
- **4.4 Record:** Patches 1–3 cover a THUNDEROBOT Gravity16G2Pro, HP
  Pavilion 15-cw1xxx, and Lenovo Yoga Pro 7. Their code changes are
  independent of this row. [Series cover
  letter](https://lore.kernel.org/linux-
  sound/20261118015552.201306-1-zhangheng@kylinos.cn/)
- **4.5 Record:** The successful stable-list search returned 43
  messages, none containing the model or complete SSID. Narrower archive
  requests returned errors, so the absence of any stable discussion is
  unverified.

### Phase 5 — Code semantics

- **5.1 Record:** No function was modified or added. The row selects the
  existing `alc236_fixup_hp_mute_led_micmute_gpio()` callback.
- **5.2 Record:** The ALC236 is in the `alc269_driver` device table. Its
  `alc269_probe()` calls `snd_hda_pick_fixup()` with the modified table,
  then calls `snd_hda_apply_fixup()` at pre-probe. The dispatcher
  invokes the selected `HDA_FIXUP_FUNC`. [Probe](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:9458) ·
  [Dispatcher](/home/sasha/linux-cve/sound/hda/common/auto_parser.c:811)
- **5.3 Record:** The callback calls
  `alc236_fixup_hp_mute_led_coefbit2()` for the speaker and
  `alc_fixup_hp_gpio_led(codec, action, 0x00, 0x01)` for the microphone.
  The latter configures GPIO0 and registers the mic LED callback.
  [Combined callback](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:1826) · [GPIO
  implementation](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/realtek.c:2209)
- **5.4 Record:** Probe sets up the existing `audio-mute` and `audio-
  micmute` LED paths. Playback and capture mixer changes then drive the
  indicators. A user with ordinary access to those mixer controls can
  observe the bug. [HDA LED registration](/home/sasha/linux-
  cve/sound/hda/codecs/generic.c:3902) · [ALSA LED
  triggers](/home/sasha/linux-cve/sound/core/control_led.c:777)
- **5.5 Record:** The local table already assigns this same fixup to HP
  15-fd0xxx `103c:8dd7` and 15-fd2xxx `103c:8e43`. The direct test on
  `8cac` establishes that this model uses the same wiring. [Sibling
  entries](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7867)
  · [Hardware
  test](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c24)

### Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. Its Realtek driver has the omission and the required
  fixup. The checkout’s current `.config` disables Realtek HDA, so the
  affected population is kernels built from this source with the driver
  enabled.
- **6.2 Record:** `git apply --check --index --verbose` succeeded with a
  196-line offset. The supplied wider-context diff also passed. No
  backport adjustment is needed.
- **6.3 Record:** Searches of local HDA source and path-limited history
  found no alternative `8cac` or `15-fd1xxx` fix. The compiled lookup
  test confirmed the unpatched per-device table has no match.

### Phase 7 — Subsystem context

- **7.1 Record:** **Peripheral**, ALSA Realtek HDA codec support. The
  changed row covers a specific laptop subsystem ID.
- **7.2 Record:** The subsystem is active. The latest 20 local Realtek
  commits include November fixes for HP ENVY mute LEDs, HP OmniBook mute
  LEDs, and other device-specific audio faults.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users have an HP Laptop 15-fd1xxx with
  subsystem `103c:8cac` and the ALC269-family driver enabled.
- **8.2 Record:** The failure is visible during ordinary speaker or
  microphone mute changes. It needs no unusual timing or error
  condition. The reporter observed it on both keyboard indicators.
- **8.3 Record:** **Low severity, concrete functional impact.** The user
  loses the visible indication of speaker and microphone mute state. The
  report establishes indicator failure only. [Bug
  report](https://bugzilla.kernel.org/show_bug.cgi?id=195827#c22)
- **8.4 Record:** The benefit is specific and directly verified on the
  affected hardware. The regression risk is very low given the exact
  match, existing implementation, and exhaustive HP table comparison.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the model-specific
  report, measured LED behavior, matching local implementation, and
  clean one-line application. The limitation is the absence of an end-
  to-end boot test of the patched kernel on the reporter’s laptop.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local stable rules explicitly include hardware quirks. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Reporter tested both polarities
on the exact hardware. The compiled test verified the new lookup. |
| Fixes a real user bug | PASS | F5 and F8 indicators failed on the
reported machine. |
| Important issue under stable rules | PASS | Documented hardware quirk
with a user-visible effect, despite low severity. |
| Small and contained | PASS | One table row, +1/−0. |
| No new feature or API | PASS | Reuses existing codec and LED
implementations. |
| Applies to this tree | PASS | Both patch-context checks succeeded on
v7.3.6. |

- **9.3 Record:** The applicable exception is a hardware quirk for an
  existing driver, selected by an exact subsystem ID.
- **9.4 Record:** The measured wiring and verified local lookup justify
  backporting the candidate independently.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by path-limited subject search on
`origin/master`. Read its full message, authorship, and four trailers.
Confirmed upstream ancestry. |
| 2 | Inspected `git show --numstat --patch`, the quirk macro, and both
callbacks. Confirmed one added row, full ID mask, coefficient bit, GPIO
mask, and polarity. |
| 3 | Blamed the insertion site and fixup definition. Inspected both
implementation commits and checked ancestry with `git merge-base --is-
ancestor`. Read file, author, helper, and sibling-model history plus
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the six-message
thread, Bugzilla comments 22–26, and the linked ALSA dump. Direct
archive and browser requests encountered access errors. `b4` recovered
the thread and broad stable search, and Bugzilla’s HTTP endpoints
supplied the report. |
| 5 | Traced codec registration, probe, matching, dispatch, LED setup,
and mixer triggers in local source. Compared sibling entries and the
reporter’s PCI and codec IDs. |
| 6 | Checked the release, Makefile, `.config`, v7.3 baseline, local
HEAD, and path-limited follow-up history. Ran both apply checks. Applied
the patch to a temporary source copy and compiled the local lookup
helper and tables with verbose quirk names both enabled and disabled.
Both runs found exactly one changed HP lookup. The checkout file
remained unchanged. |
| 7–8 | Read the latest 20 Realtek commits and checked driver Kconfig,
the reported failure, and the register test results against the proposed
wiring. |
| 9 | Compared the findings with the checked-out stable rules.
**Unverified:** earliest affected release, exhaustive stable-list
history, and end-to-end operation of a patched kernel on the physical
laptop. |

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 897022359d5b2..810ebb87c2159 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -8009,6 +8009,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x8ca2, "HP ZBook Power", ALC236_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8ca4, "HP ZBook Fury", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8ca7, "HP ZBook Fury", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x8cac, "HP Laptop 15-fd1xxx", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x8caf, "HP Elite mt645 G8 Mobile Thin Client", ALC236_FIXUP_HP_MUTE_LED_MICMUTE_VREF),
 	SND_PCI_QUIRK(0x103c, 0x8cbc, "HP Pavilion Laptop 16-ag0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
 	SND_PCI_QUIRK(0x103c, 0x8cbd, "HP Pavilion Aero Laptop 13-bg0xxx", ALC245_FIXUP_HP_X360_MUTE_LEDS),
-- 
2.53.0

