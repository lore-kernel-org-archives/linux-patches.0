Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875238;
	b=ytz6rKtpKdx4V5doXa9bzQouTWXckfYoW9fSqvy/it+bT8lo8AaIodbjOH+vCDJvFLRI
	 6/pU0oE08oGSq+V5uxpcncBSidXPIoLTzK+E0iHHt6VCtqT14aKJ9NmCNw38rg3zgS9hO
	 qRZXigQQ8hEn2LvQ/rkwIkucxPGQ9pPhQgyjBgiE4B9N0TGMxNpKA1qX1iQPrxPcVOHLr
	 qjljN/UstbzwJHYsvGpKW5+KAghbxrREN/98rMNtcBFafqnd2KoEdrK14Y6BgKFcFXHT1
	 e6R+IrZkQqC/x+HIQPA4DBAcM8hRmISdzqIetOyL7JgccjSfK2dMFW9f22N3gCfflAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=iyJr/6+1WrJMRken+Xmjq9uXxBqqxggg1PUPx8FIOEU=;
	b=13tTOwCxWHAFMV9m6PNlpkEij2z6IBnHp5HReiTC8Sr7tPO+pwszzFa2fChvOOB+nwxf
	 2MwD/nPYMk94ceDC50cSXkqr1lnxI4lMfWjvpDhGxT+Z1/PrPOs8B3XRRSNAB8MCS5ECY
	 voE1Fj9liQmV3Ublkd7/IwbDea0fUSS9MxIMbgyzEEAp1hxAjCWWqLpCvMzahL1CzsobW
	 4ka1sZNiDpj3tlEM6EcwBjXQ72gb/lM0TvBQyArLYmwirh1NUEYPoi6OBntLsg9/GmvZR
	 QjThCtkrM47EVT+VlQOF2/UpPHFwiyL+vfOvHW/z8J9F6Iz6MLrZtSPg4pB0hNge2Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki3U7kX2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAF1B60D26DF;
	Mon, 21 Dec 2026 17:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ki3U7kX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACFE31F000DB;
	Mon, 21 Dec 2026 17:47:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875238;
	bh=iyJr/6+1WrJMRken+Xmjq9uXxBqqxggg1PUPx8FIOEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ki3U7kX2o6QmqwQq+InicDC7ckqW8jae0AczE/HrclpKAt+2kJUsShZR1XBFmce3B
	 3wP1Y3kp+l8yZNwsl51AT1t3k/flL9EN+RNIiMnr7u+1zJCdjmmugluYunkjZxicf1
	 Q+pb/6zDsrm7DBBlg6vXLl1VIgROsuTFU0ysxkZ5nhlHsH5En8FNErByUwt5gn+ayB
	 gwALhHrwMVEXwnhAYjAdF1mUXDl8xY3oD2gylu9v8jBvvOA5VoHZSueH1rrKWQ5P/j
	 8Mc7RsrU5OByrr0Emp9OBN2i7Naq2DS4D3h9I/ZhB9NBYryRPTHWSpZu688HPPQSdF
	 r10pdPYRYEbhw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Arshdeep Singh <chahalarsh342@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Add quirk for HP Pavilion 15-cs3xxx
Date: Mon, 21 Dec 2026 12:07:09 -0500
Message-ID: <20261221171316.1184659-1114-sashal@kernel.org>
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

From: Arshdeep Singh <chahalarsh342@gmail.com>

[ Upstream commit c3c132d63840093a3ca4bd09e7434614c1bd07e3 ]

The HP Pavilion 15-cs3006tx (ALC295, subsystem 103c:86e2) has no
working mute LED by default. Booting with model=hp-mute-led-mic3
makes the LED work on this machine, so add a quirk entry for this
SSID that applies the same fixup,
ALC269_FIXUP_HP_MUTE_LED_MIC3.

Testing: verified on the hardware with model=hp-mute-led-mic3, which
selects the same fixup as this entry. alc269.o builds and
checkpatch.pl --strict is clean. I have not booted a kernel built
with this patch.

Tooling: the working model option was found by manual testing,
guided by an AI chat assistant (Claude). The table entry and this
changelog were prepared with a coding agent (OpenAI Codex); I
reviewed both.

Signed-off-by: Arshdeep Singh <chahalarsh342@gmail.com>
Link: https://patch.msgid.link/20261124132056.57345-1-chahalarsh342@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c3c132d638400` to the checked-out Linux v7.3.6 tree.** It
restores automatic speaker-mute LED configuration for the HP Pavilion
`103c:86e2` by adding one exact subsystem-ID match. The author verified
the selected fixup on a Pavilion 15-cs3006tx. I verified that the patch
applies cleanly and that the patched v7.3.6 lookup selects the same
fixup as the working model override. A second owner confirmed the LED
pin on the same SSID, although their experience with the override
differed.

### Phase 1 — Commit message

- **1.1 Record:** `ALSA: hda/realtek` · `Add` · select the existing MIC3
  mute LED fixup automatically on the HP Pavilion 15-cs3xxx with SSID
  `103c:86e2`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Arshdeep
  Singh <chahalarsh342@gmail.com>`, `Link: https://patch.msgid.link/2026
  1124132056.57345-1-chahalarsh342@gmail.com`, and `Signed-off-by:
  Takashi Iwai <tiwai@suse.de>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc` trailers. `Testing`
  and `Tooling` are paragraphs in the body.
- **1.3 Record:** Singh reports that the mute LED failed with the
  default configuration and worked after booting with `model=hp-mute-
  led-mic3`. He reports building `alc269.o`, running strict checkpatch,
  and reviewing the AI-assisted change. He did not boot a kernel
  containing the patch or identify the kernel version used for his
  hardware test. [Original submission](https://patch.msgid.link/20261124
  132056.57345-1-chahalarsh342@gmail.com)
- **1.4 Record:** The subject says “Add,” but the body describes a
  hardware defect with an observable symptom and a tested workaround.
  The addition makes that workaround automatic.

### Phase 2 — Diff

- **2.1 Record:** One file, `sound/hda/codecs/realtek/alc269.c`,
  **+1/−0**. The sole hunk adds an initializer to `alc269_fixup_tbl[]`.
  It changes no function.
- **2.2 Record:** Before the patch, the subsystem table has no
  `103c:86e2` entry, so probe continues to the pin and vendor fallbacks.
  After the patch, the exact SSID selects
  `ALC269_FIXUP_HP_MUTE_LED_MIC3` during normal codec probe. An explicit
  model override still takes precedence. [Local probe
  path](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9458)
- **2.3 Record:** This is a hardware quirk for incorrect LED pin
  selection. On the independently reported machine, the generic HP
  fallback interprets the firmware string `HP_Mute_LED_0_A` as pin
  `0x18`. The codec dump shows no VREF capability on `0x18`. The
  selected fixup uses pin `0x1b` with polarity zero, matching the
  reporter’s direct hardware test. [Same-SSID report and codec dump](htt
  ps://lore.kernel.org/r/CAPMz=5ft9NTgP=Rb8PSB+SaQzaTxHwOOZy3b_8cE8NDmhH
  9Z2A@mail.gmail.com)
- **2.4 Record:** The macro matches the full subsystem device ID. One
  detail matters for regression risk: MIC3 also chains to
  `ALC295_FIXUP_HP_AUTO_MUTE`, which enables amplifier-based auto-mute.
  The author’s model override selected that same chain. Separate speaker
  and headphone regression tests were not documented. [Fixup
  chain](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:4803) ·
  [Auto-mute implementation](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/realtek.c:2251)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the adjacent entries to
  `bf4fc9f33ec21`, a quirk for a different HP laptop, and
  `aeeb85f26c3bb`, the Realtek driver split. Neither establishes when
  this laptop first exhibited the defect. The MIC3 fixup itself dates to
  `7f783bd5e215a`, first present in v4.18. The named model override
  followed in `a26d96c7802e0`, first present in v4.19.
- **3.2 Record:** No `Fixes` target to follow. This is a missing device
  match, and the first affected release is unknown.
- **3.3 Record:** Recent local file history contains comparable HP mute
  LED quirks, including `13dffca904350` for another Pavilion. The
  adjacent upstream changes address other machines. The candidate has
  standalone value.
- **3.4 Record:** An author-filtered `sound/hda` history search found
  this submission at the candidate revision and no earlier commit by
  Singh under the submitted email. Local `MAINTAINERS` lists Takashi
  Iwai and Jaroslav Kysela for sound. Iwai is the candidate’s committer.
- **3.5 Record:** The local tree contains the quirk macro, MIC3
  callback, model mapping, fixup chain, and probe lookup. No
  prerequisite commit is needed.

### Phase 4 — Mailing lists and hardware reports

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. It
  found one revision, v1. Iwai replied that he had applied it upstream.
  The two-message patch thread contains no objection, requested change,
  or stable nomination. [Patch](https://patch.msgid.link/20261124132056.
  57345-1-chahalarsh342@gmail.com) · [Maintainer
  reply](https://lore.kernel.org/r/87ld6i9vta.wl-tiwai@suse.de)
- **4.2 Record:** `b4 dig -w` and the message headers confirm the patch
  went to Iwai, with Kysela, `linux-sound`, and `linux-kernel` copied.
  Iwai’s reply confirms maintainer involvement. There is no formal
  independent review or test trailer.
- **4.3 Record:** Two people reported the default failure on
  `103c:86e2`. Singh reports success with MIC3. Gabriele Boddi, on
  distribution kernel `7.0.0-44-generic`, reports that the override did
  not work, but directly switching pin `0x1b` between VREF 80% and high
  impedance turned the LED on and off. His attached ALSA dump confirms
  the PCI and codec SSIDs and shows the generic fallback with no model
  override active in that capture. It verifies the default failure,
  while leaving the unsuccessful override attempt unexplained.
  [Independent hardware report and attachments](https://lore.kernel.org/
  r/CAPMz=5ft9NTgP=Rb8PSB+SaQzaTxHwOOZy3b_8cE8NDmhH9Z2A@mail.gmail.com)
- **4.4 Record:** The submission is a single patch. Boddi suggested the
  sibling Pavilion fixup, which also selects pin `0x1b` but uses the DMI
  helper and lacks the MIC3 auto-mute chain. A separate report for
  `103c:86e3` concerns a different SSID and does not establish a result
  for this patch. [Sibling implementation](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:1753) · [Different-SSID report](
  https://lore.kernel.org/r/CAGftbbU3kzBMFFG5zM3_PZEeh0mmmacMab5ec1yVSaR
  h-EsYCw@mail.gmail.com)
- **4.5 Record:** Targeted stable-list archive searches found no
  relevant nomination, objection, or technical discussion for this SSID.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The affected data is
  `alc269_fixup_tbl[]`.
- **5.2 Record:** `alc269_probe()` passes the table to
  `snd_hda_pick_fixup()`. The codec driver registers `alc269_probe` for
  the family that includes ALC295 (`0x10ec0295`). The lookup runs when
  the driver binds. [Driver binding](/home/sasha/linux-
  cve/sound/hda/common/bind.c:119) · [ALC295 device
  entry](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9557)
- **5.3 Record:** At pre-probe, `alc269_fixup_hp_mute_led_mic3()` passes
  `0x1b` to the common helper. It sets polarity zero, registers
  `vref_mute_led_set`, and installs the LED power filter. The registered
  speaker-mute LED uses the `audio-mute` trigger. Its callback switches
  the selected pin between VREF 80% and high impedance. [Realtek LED
  code](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:1256) ·
  [LED registration](/home/sasha/linux-
  cve/sound/hda/codecs/generic.c:3899)
- **5.4 Record:** Probe selects and applies the fixup. During use, a
  process with access to a writable ALSA mixer control can change mute
  state, which feeds the ALSA LED trigger. The user observes the defect
  during an ordinary mute operation. [Mixer write
  path](/home/sasha/linux-cve/sound/core/control.c:1394) · [LED
  notification](/home/sasha/linux-cve/sound/core/control_led.c:216)
- **5.5 Record:** The same local table already assigns MIC3 to other HP
  devices, including Pavilion SSIDs `103c:841c` and `103c:84e7`. The
  similarly named 15-cs1xxx has its own entry at `103c:856a`. [Local
  quirk table](/home/sasha/linux-
  cve/sound/hda/codecs/realtek/alc269.c:7550)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`, consistent with the Makefile. The driver and fixup
  exist, and the target subsystem ID is absent. The author’s first
  affected kernel version is unknown.
- **6.2 Record:** `git apply --check --verbose` succeeded on the
  unmodified target file at line 7578, with a line-number offset of
  −211. No edit or prerequisite is required. I also compiled and ran an
  isolated lookup test using the actual v7.3.6 selector and tables
  before and after applying the patch to a temporary copy. The patched
  table picked MIC3 for `86e2`. Neighboring entries retained their
  values, `86e3` remained unmatched in that table, and `nofixup`
  retained precedence.
- **6.3 Record:** Searches of the local HDA source and path-limited
  history found no equivalent SSID fix. The generic HP fallback and the
  `856a` sibling entry are both present.

### Phase 7 — Subsystem

- **7.1 Record:** ALSA HDA Realtek codec support. **PERIPHERAL** in
  impact for this change: the new match targets one hardware SSID. The
  driver is built under `CONFIG_SND_HDA_CODEC_ALC269`. [Driver
  Kconfig](/home/sasha/linux-cve/sound/hda/codecs/realtek/Kconfig:45)
- **7.2 Record:** The subsystem is active. The latest 20 local Realtek
  changes include multiple laptop-specific speaker, microphone, and LED
  fixes, with entries as recent as November 23.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of matching hardware
  with the Realtek ALC269-family driver enabled. The specific model
  tested successfully was the Pavilion 15-cs3006tx.
- **8.2 Record:** Default probing on the affected laptop leaves ordinary
  speaker-mute changes without a working indicator. The symptom requires
  neither a race nor an error path. A desktop user with normal mixer
  access can observe it.
- **8.3 Record:** **LOW severity.** The demonstrated failure is loss of
  the physical speaker-mute indication. Neither same-SSID report
  describes a crash, corruption, or loss of mute functionality.
- **8.4 Record:** **Modest, concrete benefit and low regression risk.**
  The exact match removes a manual boot workaround on the author’s
  machine. The residual uncertainties are the conflicting override
  result and the lack of separate testing of the chained auto-mute
  behavior. Neither report identifies a regression caused by the
  candidate.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes two same-SSID
  reports of the default failure, one successful model-override test,
  independent confirmation of the electrical pin and polarity,
  successful local selector tests, and clean application. Evidence
  weighing against is the unsuccessful override report and limited end-
  to-end testing. A boot of patched v7.3.6 on either machine and the
  reason for the differing override results remain unverified.
- **9.2 Record:** The six requested stable checks are below. The local
  rules explicitly include hardware quirks as qualifying fixes. [Stable
  kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | The fixup worked on the
author’s hardware. The local selector test verified the new entry
reaches it. A patched-kernel boot remains unverified. |
| 2. Real user-visible bug | PASS | Two owners report the failed default
LED on the exact SSID. |
| 3. Qualifying issue | PASS | A documented hardware quirk with a
reproducible, low-severity functional impact. |
| 4. Small and contained | PASS | One initializer added in one file. |
| 5. No new feature or API | PASS | Reuses an existing fixup and driver
interface. |
| 6. Applies to this tree | PASS | Clean dry-run on v7.3.6 and
successful lookup test with the patched table. |

- **9.3 Record:** Exact subsystem-ID hardware quirk in an existing
  driver.
- **9.4 Record:** The verified benefit on the reported Pavilion and the
  narrow match justify inclusion in this tree. The evidence supports
  limited hardware coverage and does not establish success on every
  machine sharing the SSID.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the checkout with `git describe HEAD`, `git rev-parse`,
and the Makefile. Located the candidate by path-limited subject search.
Read its full message, author, committer, and trailers with `git show`.
|
| 2 | Inspected the complete patch and `--numstat`, the quirk macro’s
`0xffff` mask, the fixup entry, and its chain. Independently ran
`checkpatch.pl --strict`: 0 errors, 0 warnings, 0 checks. |
| 3 | Ran line-limited blame, inspected the driver-split and MIC3
introduction commits, and checked release ancestry with `git merge-base
--is-ancestor`. An initial historical pathname was stale; the split’s
rename record identified its correct predecessor. Checked path-limited
file, author, and fixup history, plus `MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read both
messages in the matched thread. Browser and direct archive GET requests
failed; public-inbox mailbox searches succeeded. Read the independent
report, its codec and ALSA attachments, the separate `86e3` report, and
the stable-list search results. |
| 5 | Traced codec binding, device ID, probe, model and SSID lookup,
pre-probe dispatch, chained auto-mute, LED registration, mixer
notification, and pin writes. Located the generic LED implementation
under `sound/hda/codecs/generic.c` after checking the old path. Compared
sibling entries and callbacks. |
| 6 | Confirmed the target file matched `HEAD`, searched the HDA tree
and relevant historical paths for the ID, ran the patch dry-run, and
exercised both versions of the selector against synthetic PCI/codec IDs.
The tracked target file remained clean. |
| 7 | Checked the Realtek Kconfig and Makefile, sound maintainers, and
the latest 20 path-limited Realtek commits. |
| 8 | Cross-checked the reported failure and workaround against the
control path, the second owner’s PCI/codec IDs, pin capabilities, and
fallback log. The lookup test exercised selection only. I did not
independently build the full codec object or test physical hardware. |
| 9 | Read the checkout’s stable rules and applied them to the verified
one-line diff, test evidence, local applicability, and outstanding
hardware uncertainty. |

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 1da725f245dd6..1765e05ad5a77 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7780,6 +7780,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x86c1, "HP Laptop 15-da3001TU", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
 	SND_PCI_QUIRK(0x103c, 0x86c7, "HP Envy AiO 32", ALC274_FIXUP_HP_ENVY_GPIO),
 	SND_PCI_QUIRK(0x103c, 0x86c8, "HP Laptop 14s-dr1xxx", ALC236_FIXUP_HP_MUTE_LED_COEFBIT2),
+	SND_PCI_QUIRK(0x103c, 0x86e2, "HP Pavilion 15-cs3xxx", ALC269_FIXUP_HP_MUTE_LED_MIC3),
 	SND_PCI_QUIRK(0x103c, 0x86e7, "HP Spectre x360 15-eb0xxx", ALC285_FIXUP_HP_SPECTRE_X360_EB1),
 	SND_PCI_QUIRK(0x103c, 0x863e, "HP Spectre x360 15-df1xxx", ALC285_FIXUP_HP_SPECTRE_X360_DF1),
 	SND_PCI_QUIRK(0x103c, 0x86e8, "HP Spectre x360 15-eb0xxx", ALC285_FIXUP_HP_SPECTRE_X360_EB1),
-- 
2.53.0

