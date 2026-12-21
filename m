Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873846;
	b=UcKmCfTkxqkj8PDwcEk2sTIBMkNlRaLFA51sVMIfsXlKqfG2NDPWt0CcJEzGhgSoOd73
	 gLoPcnVlSZghxHheLAl9z/nIT1AALhYeqjSRWe4rIBYr+OhV+IarBhgyHMONlbpHhWVtb
	 0qRIkVvQdWssDT++92OSXS98yVL33Uod+exuUyC99kY9I2JWhw/PYzAU07B+t5gCB3rRU
	 GKY/paHVY2eP/htkXrVa1+UppCiWVd9Zwdb0mrpRcx4FKA2wGOxfigXa5D9rTNyymjJD8
	 +d2dhecqX1bCuUB9py6IIjiMOaaGuVf37eTDvAQ4uRs4YRaTVqRu4lAy8harqO7gtDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0xslL5qgDzLV3epc/7z23NY/nLGfacFMk2e2znoDAY0=;
	b=oOMYGgP5/6GqpYM+QXj/T634oMSLHEJnhlHOq+7MV6BvzzB6L4aDhkV2cIuGHUVEqCRl
	 CDpY5EkCHbPJ3Gc162Nj6EzFAgYzOdyMC7NCNcGtBd1OJTdjYYJqg0Tyvbo/ux6r/62M0
	 a79ARERLl0GpcS/KAWKnGFFNKUvOj+kgz5yyMUS1SGvQ4UlDfSED7fHxpgTvQU/SCftql
	 LYDvxhZ/U3+QGAsJd27JuErbnN1OiALN2Fu4gxqGrmN0Jqh7tOCepCuEnZS0EHoLuIMHG
	 oe4QBQ0or2KoZCBZ3xGUbFJWlI4uHkWcK7BEyNa+iGvYhjCNwpSRcbzSn24EuGLsweA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJa7TRWN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D757E60C047F;
	Mon, 21 Dec 2026 17:24:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TJa7TRWN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA43E1F000E4;
	Mon, 21 Dec 2026 17:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873846;
	bh=0xslL5qgDzLV3epc/7z23NY/nLGfacFMk2e2znoDAY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TJa7TRWNBcWXJK7+5OcRN++BZ/wtV+3DjchZgXHkPyNAQh8rusEEpBZcQktjkZjBn
	 +sW1qbXxDFdq/bgUOpTH/ET6fKh4HW5rA9LZ8QJo7AP4S6mPIBzSUDIUZnrls/V54o
	 wnVuebC1Ouwy0yShEtynAs9LZDT7hEZ2hlJ6ZdpYKaFK4g5I9TizdLtMzfoTJZkI3U
	 ML3AHy8qAy/lxg6Kkfk/njyxEm97buL4ArPSvjGVOnvhkL6RGBa7KK+G6A+8wgzprz
	 TuZ7Gu5yoFxv4J9suRMvKrx0pApQfd4wmu8w+Yi7FrlzI49Dh33edeVjJPD71OyJpv
	 OuzmX02xivYZg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dennis Rijsdijk <hello@dennis.gg>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: usb-audio: Add generic implicit feedback quirk for Elgato Wave:3
Date: Mon, 21 Dec 2026 11:54:30 -0500
Message-ID: <20261221171316.1184659-355-sashal@kernel.org>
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

From: Dennis Rijsdijk <hello@dennis.gg>

[ Upstream commit 8871f7433d225c24b27c00a0a6130977b8b4c61e ]

The Elgato Wave:3 (0fd9:0070) records digital silence from its
microphone when capture is started while playback to its headphone
jack is already running. Starting capture first works. With PipeWire
this makes the microphone go silent when an application starts
recording while audio is playing.

The Elgato XLR Dock had the same problem and was fixed by enforcing the
generic implicit feedback mode. The same flag fixes the Wave:3: with it,
capture returns audio in both start orders. One case remains at 96 kHz,
which the device advertises but Elgato's specifications do not list
(only 48 kHz): when playback starts first right after the device ran at
48 kHz, capture is still occasionally silent (2 of 10 tries, against
every try without the flag). At a steady rate, and at 48 kHz in all
cases tried, it did not happen.

Add a quirk entry for the device.

The patch and this description were prepared with an AI coding
assistant (Claude Code, Claude Opus 5.5); I reproduced the problem and
tested the fix on the device.

Link: https://lore.kernel.org/all/CAOUQ8cqoTYm-0xeh1jk6bPo7Qd81+rFBz+my-ByMudzZ_6E0wQ@mail.gmail.com/
Signed-off-by: Dennis Rijsdijk <hello@dennis.gg>
Link: https://patch.msgid.link/20261124-b4-implicit-fb-v1-1-99c0526a01f0@dennis.gg
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8871f7433d225` to the checked-out v7.3.6 tree.** With
headphone playback already running, the Wave:3 recorded silence in every
unquirked 48 kHz trial. Enabling the existing implicit-feedback mode
produced audio in more than 60 consecutive playback-first starts. The
local backport needs only the two upstream lines with adjusted context.
It passes `git apply --check`, and the patched `quirks.o` compiles.
[Hardware test results](https://patch.msgid.link/20261124-b4-implicit-
fb-v1-1-99c0526a01f0@dennis.gg) · [Verified v7.3.6
backport](/tmp/wave3-review.jNRLTYQh/wave3-v7.3.6.patch)

**One correction matters for stable users.** Elgato lists both 48 and 96
kHz for the original Wave:3. The remaining silence in 2 of 10 playback-
first trials immediately after switching from 48 to 96 kHz is therefore
a limitation at a supported rate. The quirk still improved that case and
passed all 30 steady-rate 96 kHz trials. [Elgato
specifications](https://help.elgato.com/hc/en-
us/articles/360044557692-Elgato-Wave-3-MK-1-Technical-Specifications) ·
[Author’s test matrix](https://patch.msgid.link/20261124-b4-implicit-
fb-v1-1-99c0526a01f0@dennis.gg)

### Phase 1 — Commit message

- **1.1 Record:** `ALSA: usb-audio` · `Add` · select generic implicit
  feedback for Elgato Wave:3, USB ID `0fd9:0070`.
- **1.2 Record:** The four trailers, in order, are `Link:` to the [XLR
  Dock report](https://lore.kernel.org/all/CAOUQ8cqoTYm-
  0xeh1jk6bPo7Qd81+rFBz+my-ByMudzZ_6E0wQ@mail.gmail.com/), `Signed-off-
  by: Dennis Rijsdijk <hello@dennis.gg>`, `Link:` to the [Wave:3
  submission](https://patch.msgid.link/20261124-b4-implicit-
  fb-v1-1-99c0526a01f0@dennis.gg), and `Signed-off-by: Takashi Iwai
  <tiwai@suse.de>`. There are no other trailers. The author reports
  personal hardware testing in the body.
- **1.3 Record:** Applications receive all-zero microphone samples when
  capture starts after headphone playback. Capture-first works. The
  author identifies stream order and feedback selection as the
  conditions that change the result. The internal device cause and first
  affected kernel are unknown. The submission identifies the test kernel
  as v7.4-rc4 and the device release as `bcdDevice 1.24`.
- **1.4 Record:** The subject says “Add,” but the body documents a
  reproducible recording failure and measures the effect of the
  workaround.

### Phase 2 — Diff

- **2.1 Record:** One hunk in `sound/usb/quirks.c`, two lines added,
  zero removed. It changes the static `quirk_flags_table[]` initializer.
  No function changes.
- **2.2 Record:** Before the change, the default table lookup has no
  Wave:3 match. Afterward, a match for `0fd9:0070` sets
  `QUIRK_FLAG_GENERIC_IMPLICIT_FB` during card creation. Playback format
  setup can then select a suitable capture endpoint as its feedback
  source. [Table lookup](/home/sasha/linux-cve/sound/usb/quirks.c:2739)
  · [Flag consumer](/home/sasha/linux-cve/sound/usb/implicit.c:352)
- **2.3 Record:** This is a hardware workaround for order-dependent
  silent capture. The driver already implements the endpoint handling.
  The patch supplies the missing device-specific default.
- **2.4 Record:** The match uses an exact vendor and product ID. The
  regression surface is the Wave:3’s duplex behavior. The author also
  tested capture-first, restarting playback during capture, and
  headphone output. The principal qualification is the remaining rate-
  transition failure.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the neighboring Hauppauge entry to
  `ce47d47e5cc8` and the generic-feedback flag check to `0f1f7a666139`.
  Ancestry checks place the flag in v5.19-rc1 and in local `HEAD`.
  Neither commit establishes when the Wave:3 first exhibited silent
  capture.
- **3.2 Record:** No `Fixes:` target exists to investigate. The XLR Dock
  commit mentioned in the body is a precedent for the workaround.
- **3.3 Record:** Local file history includes independent quirks for
  PreSonus and Logitech devices. Upstream `84ea739fa99f` added the
  adjacent XLR Dock row for `0fd9:00a6`. It is absent locally and
  accounts for the patch-context conflict.
- **3.4 Record:** The path-limited author search through the candidate
  found only this `sound/usb` commit by Dennis Rijsdijk. He supplied the
  hardware tests. Takashi Iwai, listed as a SOUND maintainer, committed
  the change. [Local MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:25610)
- **3.5 Record:** The local tree contains the table macro, flag, parser
  and endpoint implementation. The Wave:3 row has no dependency on the
  XLR Dock row. The one-patch submission stands alone.

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one
  revision, v1, dated November 24. Iwai’s reply confirmed acceptance.
  The retrieved thread contains no objection, revision request, or
  stable nomination.
  [Submission](https://patch.msgid.link/20261124-b4-implicit-
  fb-v1-1-99c0526a01f0@dennis.gg) · [Maintainer
  reply](https://lore.kernel.org/all/87v75l8ks1.wl-tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` listed Dennis Rijsdijk, SOUND maintainers
  Jaroslav Kysela and Takashi Iwai, `linux-sound`, and `linux-kernel`.
  Iwai replied. The thread supplies no formal `Reviewed-by:` or
  independent `Tested-by:`.
- **4.3 Record:** Rijsdijk’s Wave:3 tests used direct ALSA playback and
  capture as well as PipeWire 1.6.10. With the flag, PipeWire captured
  audio in 6/6 trials at 48 kHz and 8/8 at forced 96 kHz. The linked
  report from James Barnette concerns the **XLR Dock**. A separate
  Wave:3 report concerns mixer probing. Neither supplies a second
  reporter for this Wave:3 start-order failure. [Wave:3
  tests](https://patch.msgid.link/20261124-b4-implicit-
  fb-v1-1-99c0526a01f0@dennis.gg) · [Dock report](https://lore.kernel.or
  g/all/CAOUQ8cqoTYm-0xeh1jk6bPo7Qd81+rFBz+my-
  ByMudzZ_6E0wQ@mail.gmail.com/) · [Separate mixer
  report](https://lore.kernel.org/all/CAPDzCUta6FOAVR1rVJjYrsTdqNKvU-
  OTh=1UnjC1vn4vJu2rXA@mail.gmail.com/)
- **4.4 Record:** The archive identifies the Wave:3 change as a single
  patch. The XLR Dock patch had its own submission and revision history.
  [XLR Dock submission](https://patch.msgid.link/20261123081549.2237366-
  1-calmasacow@gmail.com)
- **4.5 Record:** Stable-list and stable-recipient searches for the
  product name and USB ID returned no matches. I found no stable-
  specific technical objection or nomination.

### Phase 5 — Code semantics

- **5.1 Record:** No function is added or modified. The direct reader of
  the changed table is `snd_usb_init_quirk_flags_table()`.
- **5.2 Record:** The initialization path is `usb_audio_probe()` →
  `snd_usb_audio_create()` → `snd_usb_init_quirk_flags()` →
  `snd_usb_init_quirk_flags_table()`. The lookup occurs during USB
  device setup. [Card creation](/home/sasha/linux-
  cve/sound/usb/card.c:792) · [Default lookup](/home/sasha/linux-
  cve/sound/usb/card.c:724)
- **5.3 Record:** During stream parsing,
  `snd_usb_audioformat_set_sync_ep()` calls
  `snd_usb_parse_implicit_fb_quirk()`. For asynchronous playback, the
  generic helper checks adjacent interfaces for an asynchronous
  isochronous IN endpoint. A match records the endpoint and sets
  `fmt->implicit_fb`. [Endpoint selection](/home/sasha/linux-
  cve/sound/usb/implicit.c:237) · [Format update](/home/sasha/linux-
  cve/sound/usb/implicit.c:84)
- **5.4 Record:** PCM hardware setup finds the matching capture format,
  opens the sync endpoint and associates it with playback. In implicit-
  feedback mode, playback can queue outgoing transfers from returning
  capture transfers. Normal ALSA PCM operations reach this path, as the
  direct ALSA and PipeWire tests confirm. [PCM setup](/home/sasha/linux-
  cve/sound/usb/pcm.c:506) · [Transfer startup](/home/sasha/linux-
  cve/sound/usb/endpoint.c:1603)
- **5.5 Record:** Local Yamaha THR5, Steinberg UR22 and M-Audio Fast
  Track entries already select this flag by device ID. [Yamaha and
  Steinberg entries](/home/sasha/linux-cve/sound/usb/quirks.c:2296) ·
  [M-Audio entries](/home/sasha/linux-cve/sound/usb/quirks.c:2362)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The local default table lacks `0fd9:0070`. Local
  `sound/usb/implicit.c` is byte-identical to that of the author’s test
  kernel. The missing default is verified locally. Physical reproduction
  on v7.3.6 was unavailable.
- **6.2 Record:** The upstream diff fails `git apply --check`, and a
  three-way file merge conflicts at the missing XLR Dock row. Inserting
  the exact two upstream lines between the local Hauppauge and
  SteelSeries entries passes `git apply --check`. The adapted
  translation unit compiled with local Kbuild. [Local insertion
  point](/home/sasha/linux-cve/sound/usb/quirks.c:2410) · [Checked
  patch](/tmp/wave3-review.jNRLTYQh/wave3-v7.3.6.patch)
- **6.3 Record:** Searches of local USB-audio code and path-limited
  history found no equivalent Wave:3 default. The existing `implicit_fb`
  option can select the behavior manually. [Local option
  documentation](/home/sasha/linux-cve/Documentation/sound/alsa-
  configuration.rst:2269)

### Phase 7 — Subsystem

- **7.1 Record:** ALSA USB audio is an **IMPORTANT** device-driver
  subsystem. This change affects one product in `snd-usb-audio`, built
  under `CONFIG_SND_USB_AUDIO`. [Driver Makefile](/home/sasha/linux-
  cve/sound/usb/Makefile:32)
- **7.2 Record:** The latest 20 local `sound/usb` commits show active
  maintenance, including device quirks, mixer fixes and transfer
  handling. That history establishes subsystem activity. It does not
  date the hardware issue.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of USB ID `0fd9:0070`
  who record through the microphone while playing through its headphone
  output.
- **8.2 Record:** Starting capture during playback triggers the failure
  through ordinary audio operations. A user with access to the PCM
  device or desktop audio session can encounter it. The unquirked 48 kHz
  failure occurred on every reported playback-first attempt.
- **8.3 Record:** **HIGH for the affected recording.** Capture delivers
  all-zero samples, so the application misses the microphone audio for
  that take. The report describes a device-function failure with no
  kernel crash or system hang.
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The exact-ID quirk eliminated observed 48 kHz failures and
  improved 96 kHz behavior. The residual failures after a rate change
  limit the benefit at 96 kHz. The baseline failed every trial in that
  case. [Test matrix](https://patch.msgid.link/20261124-b4-implicit-
  fb-v1-1-99c0526a01f0@dennis.gg)

### Phase 9 — Stable criteria and decision

- **9.1 Record:** Evidence for backporting includes repeatable hardware
  results, a single-device match, mature local feedback code, maintainer
  acceptance and a compile-checked adaptation. The qualifications are
  incomplete recovery after a 48→96 kHz transition and a minor context
  conflict. The first affected release, internal device cause and
  physical behavior on this exact checkout remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. The
  local rules explicitly include hardware quirks among qualifying fixes.
  [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exact flag and ID, hardware A/B
tests, local object compiled |
| Fixes a real user-visible bug | PASS | Direct ALSA and PipeWire
recordings contained silence |
| Important issue | PASS | Loss of the device’s primary recording
function |
| Small and contained | PASS | One table entry, two added lines |
| No new feature or API | PASS | Selects existing feedback behavior |
| Applies to this tree | PASS | Context-adjusted patch passes `git apply
--check` |

- **9.3 Record:** The qualifying exception is a device-specific hardware
  workaround in an existing driver.
- **9.4 Record:** Backport the Wave:3 entry to v7.3.6 with the verified
  context adjustment. The XLR Dock commit is unnecessary for this fix.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by a subject search restricted to
`sound/usb/quirks.c`. `git show` confirmed the author, committer, body
and all four trailers. |
| 2 | `git show --numstat` and the full hunk confirmed `+2/−0`.
Inspected `DEVICE_FLG`, the table reader and the flag consumer. |
| 3 | Used line-limited `git blame`, path-limited file and author
history, `git show` on the flag and Dock commits, and `git merge-base
--is-ancestor` against release tags and `HEAD`. Checked maintainer
identities in `MAINTAINERS`. |
| 4 | `b4 dig -c`, `-a`, `-w`, `-m` and `b4 mbox` recovered the exact
submission, revision, recipients, reply and linked report. Direct web
access to lore failed, and an initial Python b4 query failed to
initialize its cache. The archive queries succeeded through liblore. A
positive-control query confirmed stable-list search was working. Checked
the sample rates against Elgato’s official specifications. |
| 5 | Semcode was unavailable. Searched and read the probe, format
parser, PCM callbacks, endpoint startup and sibling device entries.
Traced PCM operation dispatch in `sound/core/pcm_native.c`. |
| 6 | `git describe`, the Makefile and `git rev-parse` established the
target. Compared parser blob IDs, searched for equivalent defaults,
tested the upstream patch and three-way merge, then checked the adapted
diff and compiled `quirks.o` in `/tmp`. |
| 7 | Read USB-audio Kconfig and Makefile entries and the latest 20
path-limited subsystem commits. |
| 8 | Checked the reported outcomes by rate, start order and audio
stack. Local USB enumeration showed no Wave:3, so hardware results are
attributed to the author. |
| 9 | Read the checked-out stable rules, verified upstream ancestry and
evaluated all six criteria against the hardware report and local
applicability checks. |

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 735e114962676..9e79f833122b2 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2594,6 +2594,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_FIXED_RATE),
 	DEVICE_FLG(0x0fd9, 0x0008, /* Hauppauge HVR-950Q */
 		   QUIRK_FLAG_SHARE_MEDIA_DEVICE | QUIRK_FLAG_ALIGN_TRANSFER),
+	DEVICE_FLG(0x0fd9, 0x0070, /* Elgato Wave:3 */
+		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x0fd9, 0x00a6, /* Elgato XLR Dock */
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x1038, 0x1294, /* SteelSeries Arctis Pro Wireless */
-- 
2.53.0

