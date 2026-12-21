Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873764;
	b=Qig8B53kRfTBWGkVaH81pC1tefHgN7je1G8lA0Md1O1n2ZH0GiXxIJ3B3/2u0V3ZDmex
	 dd0gnXMRX2LdCjmi2bmTHwIYTfAonnuWNoBCsMAUp9YHA1I2FTixwHZvPga7sHByiPeJy
	 GdpBKvDITXFSfoLnJWEVoaRg3pp9dBqe/r03TxLOiTE+Av9YF6fhzxDBL/o9/M7xKsIS4
	 NumXAFHr1jD7NrgY3Wedk2jg4uLMO6B37oZZ5Qn5Ob3SDsFIonzaIiBInrkxsYjv6JtRY
	 TcCXf7X3CqNWzbliFGw0gon+Ec+nD7tgfee0iixtyNC6N9lVYidPk4EjvXSYz7/PAHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873764;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=rm5S0fxqCrVs/SAUowGNEo+nsNUwRjyyViQNSnnQ69U=;
	b=TbnMqBY6IKuPCXgqx5eZPR8qitkwvunYkUo/r10iWg8FisArU3up19aABnIWsQGdbprq
	 maMP5kumhuRpNz/UbDeaf5sClge/RZnctoSfjocxNhdpTK9z3l+dV5tdi73K5ivL5aR64
	 7nTBnmdL3jRGa9cwqJknsY7sBbec0+Gh+qNi3nILBS5HxomZL2A5cTRSTPAdNvGOluUXR
	 ESh6Ly0VO8I5xts5ZTDISYPPz3MwqONFoKaWBGLOWCRb+xo9/Wz8lzwz6vPNF3m84r63j
	 FFjv8Ejnrrp0VsYbJQSwf8njrHS30nmx7yfw1qxU11u9xy/4Z5t0/ApwQxvchN6dCgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmbOYup1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD4E260B5042;
	Mon, 21 Dec 2026 17:22:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CmbOYup1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980701F000DA;
	Mon, 21 Dec 2026 17:22:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873764;
	bh=rm5S0fxqCrVs/SAUowGNEo+nsNUwRjyyViQNSnnQ69U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmbOYup1ibC0bZ4h2Q9z92rUVIV5yPY2V8iY7r5df3w1Nym5exN+6idVN+rf51kul
	 mRyjh3pAmtJ+zdf6dFoNodMbh0At9+X4qDDXcGO4P3/zFn0qZTeMvmCEJo6S6h3aZ6
	 2MNk6qgsT4l0++OgW/6BeTLvmOlrdy4dVWd0FBzpc0uGOHK9NqTu+Ctjv9jA15DgXc
	 O9H6PTmDoUu2hLAkUJrvhC/d1rz4AlJVOw8jlyOErkdxxxAVx1VgqF0NxQ2hsp+FOn
	 YdrkNEksWQjJwT3xTqrHs/b4ao9OO7YtW0oq+Asc+9lBoZJ4dahHHqvuyFOYwBznMM
	 MLoD7TPWjK9PQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Josh Klecka <joshklecka.dev@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: hda/realtek: Add mute LED support for HP Pavillion Aero 13-be1xxx
Date: Mon, 21 Dec 2026 11:53:45 -0500
Message-ID: <20261221171316.1184659-310-sashal@kernel.org>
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

From: Josh Klecka <joshklecka.dev@gmail.com>

[ Upstream commit b3e67ee8398f6071525068a194df7feb2cd9d3aa ]

The HP Pavillion Aero 13-be1xxx audio controller (103c:89fa) uses
the ALC287 chipset. This model is similar to the 13-be0xxx model
(which is already in the fixup table).

Adding this model to the fixup table using the ALC287_FIXUP_HP_GPIO_LED
quirk makes the mute led on the keyboard work.

It has been tested on the target model (HP Pavillion Aero 13 be1xxx),
and confirmed to operate correctly.

Signed-off-by: Josh Klecka <joshklecka.dev@gmail.com>
Link: https://patch.msgid.link/6af77cec.d7a53d1d.2ea921.e37a@mx.google.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b3e67ee8398f` to the checked-out Linux v7.3.6 tree.** The HP
Pavilion Aero 13-be1xxx lacks the entry that connects its keyboard mute
LED to the existing ALC287 GPIO handler. The author tested the fix on
that model. The upstream patch needs one context adjustment, and I
verified that the identical one-line addition applies locally and
changes the quirk lookup result only for HP subsystem ID `103c:89fa`.
[Verified v7.3.6 backport](/tmp/alc287-review.7ftzh3uK/hp-
aero-13-be1xxx-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `ALSA: hda/realtek`. Verb `Add`. The claimed intent is
to make the keyboard mute LED work on the HP Pavilion Aero 13-be1xxx. |
| 1.2 | The complete trailers are `Signed-off-by: Josh Klecka
<joshklecka.dev@gmail.com>`, `Link:
https://patch.msgid.link/6af77cec.d7a53d1d.2ea921.e37a@mx.google.com`,
and `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. The target-hardware
test is reported in the body. |
| 1.3 | The author identifies the ALC287 codec and subsystem ID
`103c:89fa`, explains that the sibling 13-be0xxx already uses the
required fixup, and reports that adding the entry made the LED work. The
message gives no affected kernel version or crash report. |
| 1.4 | This is a hardware fix expressed as an addition. The user-
visible defect is a keyboard indicator that fails to show speaker mute
state. [Original submission](https://lore.kernel.org/linux-
sound/6af77cec.d7a53d1d.2ea921.e37a@mx.google.com/) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/hda/codecs/realtek/alc269.c`, **+1/−0**. The
only hunk adds an initializer to `alc269_fixup_tbl[]`. No function
changes. |
| 2.2 | Before the change, the table has no entry for `103c:89fa`.
Afterward, normal codec probe can select `ALC287_FIXUP_HP_GPIO_LED` for
that ID before trying pin or vendor fallbacks. |
| 2.3 | The defect is a missing hardware quirk. The existing callback
passes `0x10` as the speaker-mute GPIO mask and `0` as the microphone-
mute mask. |
| 2.4 | Regression risk is very low. The new entry uses an exact
subsystem match. A compiled comparison of the old and adapted tables
found that only `0x89fa` changed among all 65,536 HP subsystem-device
IDs. [Fixup callback](/home/sasha/linux-
cve/sound/hda/codecs/realtek/alc269.c:1440) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Local blame reaches the Realtek driver split `aeeb85f26c3b`.
Following the older file shows that `a0ccbc5319d5` introduced the GPIO
handler, first present in mainline v5.10, and `e7477cb97607` added the
sibling Aero entry, first present in mainline v6.4. Both are ancestors
of `HEAD`. A missing board ID has no line to blame, so the target
model’s first affected release is unverified. |
| 3.2 | No `Fixes:` trailer identifies a regression-introducing commit.
|
| 3.3 | The local file’s recent history includes comparable HP LED
quirks, including `13dffca90435` for the Pavilion 15-eg3xxx. Upstream
neighbor `a4ef328ce3b3` added `103c:89f6` for a different laptop. That
explains the patch-context mismatch. |
| 3.4 | The path-limited author search found this candidate as Josh
Klecka’s only commit in the upstream Realtek codec directory and none in
the local directory history. `MAINTAINERS` lists Takashi Iwai, the
committer, as a sound maintainer. |
| 3.5 | The local tree contains the enum, fixup descriptor, callback,
GPIO helper, and sibling-model use. The candidate stands alone. The
neighboring `0x89f6` entry is unnecessary. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the original submission by patch ID. It found
one revision, v1, posted November 13, 2026. The two-message thread
contains the patch and Takashi Iwai’s November 16 acceptance. It
contains no objections, requested changes, or stable nomination.
[Maintainer reply](https://lore.kernel.org/linux-sound/87bj7pyomt.wl-
tiwai@suse.de/) |
| 4.2 | The patch went to `linux-sound`, with sound maintainers Takashi
Iwai and Jaroslav Kysela copied alongside `linux-kernel` and other
contributors. Iwai replied. The thread supplies no separate `Reviewed-
by` endorsement. |
| 4.3 | The submission itself documents the symptom and target-laptop
test. The model-and-mute archive search found the patch, reply, and
upstream merge-related messages. It found no independent hardware
report. |
| 4.4 | The revision history and author search show one standalone
patch. No companion patch was identified. |
| 4.5 | Stable-list searches for the model and subsystem ID returned no
matching discussion. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The changed object is `alc269_fixup_tbl[]`. Its new entry
selects the existing `alc287_fixup_hp_gpio_led()` callback. |
| 5.2 | `hda_codec_driver_probe()` invokes the codec’s `.probe`
operation. For ALC287, that is `alc269_probe()`, which passes the table
to `snd_hda_pick_fixup()` and applies the selected fixup at
`HDA_FIXUP_ACT_PRE_PROBE`. [Probe and fixup
selection](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:9458)
|
| 5.3 | `alc_fixup_hp_gpio_led()` configures the GPIO mask and registers
`gpio_mute_led_set()` with the generic HDA mute-LED code. A brightness
change reaches `alc_update_gpio_data()`, which writes the codec GPIO
data when the bit changes. [GPIO and LED
registration](/home/sasha/linux-
cve/sound/hda/codecs/realtek/realtek.c:2208) |
| 5.4 | Hardware probe selects the quirk. Ordinary userspace mixer
writes can then update the indicator through ALSA control notification,
the `audio-mute` trigger, and the GPIO callback. A user with write
access to the playback switch can exercise this path. [ALSA control
write](/home/sasha/linux-cve/sound/core/control.c:1394) · [LED
notification](/home/sasha/linux-cve/sound/core/control_led.c:216) |
| 5.5 | The local Aero 13-be0xxx (`103c:8919`) and Aero 13z-be200
(`103c:8bd6`) both select the same GPIO fixup. [Sibling Aero
entry](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7657) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` and the Makefile identify **v7.3.6**, commit
`1a0388846138`. The driver and handler exist here. The exact target
entry is missing. |
| 6.2 | The upstream diff fails `git apply --check` because v7.3.6 lacks
the preceding `0x89f6` row. A three-way file merge also conflicts.
Placing the exact upstream addition between local rows `0x89e7` and
`0x8a05` passes `git apply --check`, with **+1/−0**. [Local insertion
point](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:7688) |
| 6.3 | Source and path-limited history searches found no equivalent
target-specific fix. The generic HP vendor fallback uses a different
callback that looks for a firmware-described LED pin. [HP
fallback](/home/sasha/linux-cve/sound/hda/codecs/realtek/alc269.c:1303)
|

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** for this change. The quirk belongs to the ALSA
Realtek HDA codec driver and changes a board-specific indicator. |
| 7.2 | The Realtek directory is actively maintained. Its 20 most recent
local commits include fixes for speakers, microphones, and mute LEDs on
named machines. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are owners of the matching HP laptop running the
Realtek ALC269-family driver, which handles ALC287. The checkout’s
current `.config` disables Realtek HDA. Builds of this tree with
`CONFIG_SND_HDA_CODEC_ALC269` enabled can use the fix. [Driver
configuration](/home/sasha/linux-
cve/sound/hda/codecs/realtek/Kconfig:45) |
| 8.2 | The missing setup occurs at normal codec probe. The symptom is
visible during ordinary speaker mute changes. No race, fault injection,
or privileged operation is required to observe it when the user has
mixer access. |
| 8.3 | **LOW severity.** The documented failure is loss of visual
speaker-mute feedback. The report identifies no failure of audio muting
itself. |
| 8.4 | The benefit is concrete for the affected laptop. The exact-match
scope, existing handler, target-hardware test, and local lookup
comparison make the regression risk very low. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the verified local
omission, the author’s hardware test, sibling-model precedent, and the
successful one-line adaptation. The considerations against are limited
impact and the upstream context conflict. The first affected release and
independent hardware confirmation remain unknown.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — exact-match selection
verified locally, and the author reports success on the target laptop. |
| Fixes a real user-visible bug | **PASS** — restores the keyboard
speaker-mute indicator. |
| Important enough for stable | **PASS** — the local stable rules
expressly accept hardware quirks and device-ID additions. |
| Small and contained | **PASS** — one table entry, one file, no
deletions. |
| No new feature or API | **PASS** — selects existing driver behavior
for the affected board. |
| Can apply to this tree | **PASS** — the context-adjusted patch passes
the local applicability check. |

**9.3 Record:** The applicable exception is an exact device-ID addition
selecting a hardware quirk in an existing driver. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9)

**9.4 Record:** Backport the one-line entry to v7.3.6 using the verified
local context.

### Verification

- **Phase 1.** Located the exact subject in path-limited upstream
  history and read `git show --format=fuller`. Confirmed the SHA,
  author, committer, trailers, and author-reported hardware test.
- **Phase 2.** Inspected the full hunk, blob IDs, and `--numstat`.
  Confirmed one table initializer and no function-body changes.
- **Phase 3.** Blamed the local insertion area, upstream context,
  sibling row, and historical callback. Inspected the driver split and
  predecessor file. Used release-tag and `HEAD` ancestry checks to
  verify the helper and sibling history. Checked the recent file log,
  author log, related subjects, and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  both archived messages. Direct web fetches were inaccessible and HTTP
  GET searches returned 403. `b4` retrieved the thread, and `lei q --no-
  save` completed the author, symptom, and stable-list searches.
- **Phase 5.** With no semcode tool available, traced the HDA driver
  binding, fixup selection and dispatch, Realtek GPIO helpers, generic
  LED registration, ALSA mixer writes, and control-LED notifications in
  local source. Compared both Aero sibling entries.
- **Phase 6.** Confirmed the release with `git describe HEAD`, the exact
  tag, and the Makefile. Checked candidate ancestry and searched local
  source and history for the model and ID. Tested the original diff, the
  three-way file merge, and the adapted diff. Verified the adapted line
  byte-for-byte against upstream and confirmed the tracked driver file
  stayed clean.
- **Phase 7.** Read the sound maintainership entry and the 20 most
  recent path-limited Realtek commits.
- **Phase 8.** Checked Kconfig, Kbuild, and `.config`. Compiled the
  local quirk tables and lookup helper with verbose quirk names both
  enabled and disabled. Both runs checked all 65,536 HP subsystem-device
  IDs and found only the intended change.
- **Phase 9.** Compared the result against the checkout’s stable rules
  and confirmed the candidate is an ancestor of the upstream mainline
  reference. **Unverified:** no full driver build or independent laptop
  test was performed. Hardware confirmation comes from the original
  submission.

**YES**

 sound/hda/codecs/realtek/alc269.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 4372b8b03fb03..066e92a172a32 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -7856,6 +7856,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x103c, 0x89da, "HP Spectre x360 14t-ea100", ALC245_FIXUP_HP_SPECTRE_X360_EU0XXX),
 	SND_PCI_QUIRK(0x103c, 0x89e7, "HP Elite x2 G9", ALC245_FIXUP_CS35L41_SPI_2_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x89f6, "HP Pavilion 15-eg2xxx", ALC287_FIXUP_HP_GPIO_LED),
+	SND_PCI_QUIRK(0x103c, 0x89fa, "HP Pavilion Aero Laptop 13-be1xxx", ALC287_FIXUP_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a05, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a06, "HP Dragonfly Folio G3 2-in-1", ALC245_FIXUP_CS35L41_SPI_4_HP_GPIO_LED),
 	SND_PCI_QUIRK(0x103c, 0x8a0e, "HP Pavilion Laptop 15-eh2xxx", ALC287_FIXUP_HP_GPIO_LED),
-- 
2.53.0

