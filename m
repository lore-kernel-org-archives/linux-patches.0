Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874206;
	b=B85ujictdpLVYgdBQe7FLiEojKeetVn0+mlMXXFj6bwaQN5ecis/man7X5zLMBELr8wh
	 k4tg+JBY46ThgjAea49a4awms5QlOgEG01V7J54uzZad4qAUJ2sLuB4ilrxhnF7xBoQwC
	 S5aqQiLHlSw0l5XKw/C4v3aYyjlFRz4S7gznh4ZH5qS8ixfM5j++mZYxCJ3rBWrUBbAET
	 T5w6zGjmgsrbLu6PRO9ncXlBCyzz00jzIPUTjO5W9om3x9IPlKj/OwjS4frTYu8fMope9
	 wceuAvL0tWCg2drqMyGTt9V8fHlSsa7CmMq1EzfQ4+UPkjsP1/+GWBylwCj7alhtWoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=WK+bh7nl2nAJ5r4rWc1wIiKJNHJsKztQY6OXAlIOKGQ=;
	b=0imB/hrNFpl4fE+K+y3AFR1JfIB7PmDc+SdFI5Bc/LUeAUzvIwY8q76duDrhuVQ8Tlqq
	 t3HfddSLrlxfuGD3KqMAAhlTHNAnZTU0vM+KdEbY5ndHELVlWQkss3kE4W7Xe2GWE+6f2
	 T22Slem+Q90Og+BwcpptVOzPx0rz8Q5zrJzJKNuRMY5wuESe2Fjf4/PBQ2i3fTIHpLtoX
	 jMBB2+OiNmQlZ2AVKGEumUeHT81llHK5ItVy7Fof4ymepkP3gB68rpUkM9pgJ7Ee907dO
	 /+/mXDJDGk2FbjzEP6LSH26BhfjhV0Q4gJbFnK8BihO6SgFtxXxCJ2P0FhIxakqZhVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4xN1inE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74AA16079593;
	Mon, 21 Dec 2026 17:30:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m4xN1inE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31DAE1F000D9;
	Mon, 21 Dec 2026 17:30:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874206;
	bh=WK+bh7nl2nAJ5r4rWc1wIiKJNHJsKztQY6OXAlIOKGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m4xN1inETpGqCLO2dcpLTfWdPaJMJ/JRFuvKnhjd9j/LPjH9tRhCEt35uoRWcEnoT
	 wsNRfB6GbJI7/0wvvhcQmyN7yXhCntyII3/OKT9m6paEVv5Pezwc9147N723SblgAh
	 1fkw+wm2hYbmfQaEw8PQa75QnpC11mRiu82EH93twYH/7ALwZWjtlGqkL0h2yPIjLn
	 ubxqkRGfhrLbhpXHTb/OBfbgQfirad5VtFbiS4BIX8aK8Xh73mjUCZaL2tzKfgiwqr
	 ahtF8wT0vhcLNg9Ik2T9VK5JqOspGazwo+d0W+nKEoYgssSxqGF8WH0y2mCBUGAMKV
	 I3zNnyfwYE0SA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "chris@kode54.net" <chris@kode54.net>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Add quirk flags for Logitech PRO X 2 LIGHTSPEED
Date: Mon, 21 Dec 2026 11:57:32 -0500
Message-ID: <20261221171316.1184659-537-sashal@kernel.org>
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

From: "chris@kode54.net" <chris@kode54.net>

[ Upstream commit 4fc210ff1deaa67579b4f36c820a91c0a222e363 ]

The receiver of the Logitech PRO X 2 LIGHTSPEED headset (046d:0af7)
resets itself on ordinary requests such as SET_INTERFACE when it has
been hotplugged and not yet gone through a reset of its own. When the
probe-time interface setup runs shortly after configuration, the
receiver can instead stop answering control requests altogether until
its watchdog resets it about 77 seconds later, and the headset may not
pair afterwards.

Skip the probe-time interface setup, so that the first alt setting
change happens at stream open. The receiver still resets once there,
but re-enumerates within half a second and then works normally. Also
set IFACE_DELAY: the delay after SET_INTERFACE lets the receiver drop
off before the sample rate request is sent; otherwise that request is
in flight when the device disappears and the disconnect waits for the
control message timeout, delaying recovery by five seconds.

Keep CTL_MSG_DELAY_1M from the Logitech vendor entry, which a device
entry replaces.

A receiver that is present at boot is not affected.

Assisted-by: AI
Signed-off-by: Christopher Snowhill <chris@kode54.net>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261120120356.10909-3-chris@kode54.net
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4fc210ff1dea` to the checked-out **Linux v7.3.6** tree. A
hotplugged Logitech PRO X 2 LIGHTSPEED receiver can stop responding for
about 77 seconds and still fail to pair. The author tested the
workaround on two USB ports with v7.3.5. In both tests the receiver
recovered within half a second and played normally. The three-line patch
applies cleanly to v7.3.6, and I compiled the patched object against
this checkout. [Hardware test report](https://lore.kernel.org/linux-
sound/20261120120356.10909-1-chris@kode54.net/)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: usb-audio`. Action `Add`. The commit
  assigns existing quirk flags to receiver `046d:0af7` to change when
  the driver configures its streaming interface.
- **1.2 Record:** The complete trailers are `Assisted-by: AI`, `Signed-
  off-by: Christopher Snowhill <chris@kode54.net>`, `Signed-off-by:
  Takashi Iwai <tiwai@suse.de>`, and `Link:
  https://patch.msgid.link/20261120120356.10909-3-chris@kode54.net`.
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, or stable `Cc` trailers. The cover letter supplies the
  test evidence. [Original submission](https://patch.msgid.link/20261120
  120356.10909-3-chris@kode54.net)
- **1.3 Record:** The author observed that a freshly hotplugged receiver
  can wedge during probe-time interface setup. Its watchdog resets it
  about 77 seconds later, and pairing can still fail. Deferring the
  active alternate setting until stream setup leaves one receiver reset.
  Delaying the next request then avoids a further five-second control-
  transfer timeout. The author reports that receivers present at boot do
  not exhibit the failure. The commit gives no first affected version.
  [Patch and failure description](https://lists.openwall.net/linux-
  kernel/2026/11/20/1651)
- **1.4 Record:** The subject describes a table addition. Its purpose is
  explicit in the body and verified by the playback test: it restores
  usable hotplug behavior on hardware the driver already supports.

### Phase 2 — Diff

- **2.1 Record:** One hunk in `sound/usb/quirks.c`, **3 insertions, 0
  deletions**. It adds one `DEVICE_FLG` entry to `quirk_flags_table[]`.
  No function body changes.
- **2.2 Record:** Before the patch, `046d:0af7` reaches the Logitech
  vendor entry and receives `CTL_MSG_DELAY_1M`. Afterward, the exact
  device entry supplies that flag plus `SKIP_IFACE_SETUP` and
  `IFACE_DELAY`. The lookup returns after its first match, so explicitly
  carrying the vendor flag is necessary. [Local table
  lookup](/home/sasha/linux-cve/sound/usb/quirks.c:2739)
- **2.3 Record:** This is a hardware timing workaround. The skip flag
  bypasses the parser’s per-format interface, pitch, and sample-rate
  setup after it registers the stream and endpoints. The delay flag
  makes endpoint setup wait 50 ms after a successful interface change.
  The enclosing probe path still requests alternate setting zero after
  parsing. The precise change is to defer selection of the *active
  streaming setting*. [Parser](/home/sasha/linux-
  cve/sound/usb/stream.c:1257) · [Enclosing probe
  path](/home/sasha/linux-cve/sound/usb/card.c:319) · [Endpoint
  delay](/home/sasha/linux-cve/sound/usb/endpoint.c:935)
- **2.4 Record:** The exact VID/PID bounds the regression risk. The two
  behavioral costs for this receiver are deferred initialization and an
  extra 50 ms on qualifying interface changes, including after recovery.
  The existing 1–2 ms class-control delay is preserved. [Control-message
  delay](/home/sasha/linux-cve/sound/usb/quirks.c:1993)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the restored probe-time interface setup
  to `16f1f838442d`, present by v6.2, and its UAC1 ordering to
  `5fadc941d075`. The Logitech vendor delay comes from `f748385471f7`,
  the endpoint delay flag from `1f074fe56987`, and the skip flag from
  `38c322068a26`, present by v7.0. All are ancestors of local `HEAD`.
  The neighboring `3ac761b613c7` entry is for product `0aba`. These
  dates establish the code history. The first release on which this
  receiver exhibited the fault is unknown.
- **3.2 Record:** No `Fixes:` target is supplied. The author documents a
  receiver firmware interaction and gives no kernel regression boundary.
- **3.3 Record:** The candidate is patch 2/2. Its parent,
  `9d30450b6ac8`, strips whitespace from the `quirk_flags` module-
  parameter string. Recent local file history also contains an older
  mixer fix for this exact receiver, examined in 6.3.
- **3.4 Record:** The path-limited author search found these two
  submissions by `chris@kode54.net` in the candidate’s history and no
  earlier match in local `sound/usb/` history under that address.
  Snowhill supplied the hardware tests. `MAINTAINERS` lists Jaroslav
  Kysela and Takashi Iwai for sound. Iwai signed the commit and replied
  to the submission. [Sound maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25610)
- **3.5 Record:** Patch 1 is absent from local ancestry and is
  unnecessary here. Card initialization reads the built-in table
  directly, then separately processes text overrides. The constants,
  table matcher, and both behavioral flag consumers exist in v7.3.6.
  [Initialization order](/home/sasha/linux-cve/sound/usb/card.c:710)

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched patch 2/2 by patch ID. Its revision
  search found v1 of the November series. The four-message thread
  contains the cover letter, both patches, and Iwai’s reply confirming
  he applied both upstream. The reply records no objection, requested
  revision, or stable nomination. [Original
  thread](https://lore.kernel.org/linux-
  sound/20261120120356.10909-1-chris@kode54.net/T/)
- **4.2 Record:** `b4 dig -w` identified Takashi Iwai, Jaroslav Kysela,
  Rong Zhang, Christopher Snowhill, `linux-sound`, and `linux-kernel`.
  Both listed sound maintainers received it. Iwai replied. [Submission
  headers](https://lists.openwall.net/linux-kernel/2026/11/20/1651)
- **4.3 Record:** Snowhill is the firsthand tester. On v7.3.5, cold
  hotplugs on a front-panel PROM21 port and a rear CPU xHCI port behind
  a hub both recovered within half a second and played normally. The
  cover also reports a warning-free `W=1` build of `sound/usb/` with the
  series. I found one firsthand reporter of this timing failure in the
  matched thread. [Cover letter and test
  results](https://lore.kernel.org/linux-
  sound/20261120120356.10909-1-chris@kode54.net/)
- **4.4 Record:** The cover describes separate tests for the sysfs
  parser and the receiver. Source inspection confirms the receiver entry
  can be taken independently. [Companion parser
  patch](https://lore.kernel.org/linux-
  sound/20261120120356.10909-2-chris@kode54.net/)
- **4.5 Record:** The stable-archive model-name search returned an
  earlier mixer `GET_CUR` discussion for this receiver. I found no
  stable-specific technical objection or nomination concerning the
  November hotplug workaround. The narrower stable query for the ID and
  watchdog returned HTTP 404, so the archive search cannot establish an
  exhaustive negative. [Earlier mixer patch](https://lore.kernel.org/sta
  ble/20260817132539.375555340@linuxfoundation.org/)

### Phase 5 — Code semantics

- **5.1 Record:** The only modified symbol is the static
  `quirk_flags_table[]`. Its direct reader is
  `snd_usb_init_quirk_flags_table()`.
- **5.2 Record:** On USB probe, `usb_audio_probe()` calls
  `snd_usb_audio_create()`, which initializes the flags. Normal stream
  discovery then goes through `snd_usb_create_streams()`,
  `snd_usb_create_stream()`, and `snd_usb_parse_audio_interface()` to
  the parser that tests the skip flag. [USB probe](/home/sasha/linux-
  cve/sound/usb/card.c:952) · [Stream discovery](/home/sasha/linux-
  cve/sound/usb/card.c:319)
- **5.3 Record:** On PCM preparation, `snd_usb_pcm_prepare()` calls
  `snd_usb_endpoint_prepare()`. On its interface-first path, endpoint
  setup selects the active interface before pitch and sample-rate setup.
  `endpoint_set_interface()` implements the 50 ms delay. The USB control
  helper uses 5,000 ms get/set timeouts, and disconnect waits for
  outstanding users. Those details support the timing mechanism in the
  report. [PCM preparation](/home/sasha/linux-cve/sound/usb/pcm.c:670) ·
  [Operation order](/home/sasha/linux-cve/sound/usb/endpoint.c:1498) ·
  [Timeouts](/home/sasha/linux-cve/include/linux/usb.h:1936) ·
  [Disconnect wait](/home/sasha/linux-cve/sound/usb/card.c:1135)
- **5.4 Record:** Physical hotplug reaches USB probe automatically. An
  application with access to the PCM device can reach endpoint
  preparation through ordinary ALSA playback and
  `SNDRV_PCM_IOCTL_PREPARE`. The user-visible trigger requires no
  driver-management operation. [PCM ioctl dispatch](/home/sasha/linux-
  cve/sound/core/pcm_native.c:3460)
- **5.5 Record:** The local table already uses `SKIP_IFACE_SETUP` for
  the SMSL USB DAC and Focusrite devices, with explicit model exceptions
  for some Focusrite hardware. The candidate uses the existing mechanism
  at product scope. [SMSL entry](/home/sasha/linux-
  cve/sound/usb/quirks.c:2435) · [Focusrite entries](/home/sasha/linux-
  cve/sound/usb/quirks.c:2601)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`. The local table lacks an exact `046d:0af7` entry, and
  the probe sequence implicated by the author is present. The flag
  definitions and the relevant card, stream, PCM, endpoint, clock, and
  control-helper files are identical to the author-tested v7.3.5 tag.
  The intervening `quirks.c` change concerns Behringer boot handling.
- **6.2 Record:** `git apply --check --index --verbose` accepted the
  upstream hunk at local line 2293 with a line offset only. I applied it
  independently to a temporary copy of the local source and compiled
  `quirks.o` with `W=1`. The compilation produced no warnings. No
  backport edits are required.
- **6.3 Record:** `c973e61895db` previously added a mixer `GET_CUR`
  quirk for `046d:0af7`. `9e8a6fc3b1a5` removed that entry when its
  mixer behavior became the default. Both commits are local ancestors.
  Neither supplies the probe skip or endpoint delay needed for this
  hotplug failure.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** for this change. It affects one
  receiver in the ALSA USB Audio driver, built under
  `CONFIG_SND_USB_AUDIO`. The checkout’s saved configuration disables
  that option. The source-tree decision applies to users who enable the
  driver. [Driver configuration](/home/sasha/linux-
  cve/sound/usb/Kconfig:13)
- **7.2 Record:** The last 20 local `sound/usb/` changes include device
  quirks, mixer corrections, and driver fixes. The file history includes
  exact-product quirks for the Logitech C200 and the distinct PRO X
  Wireless.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of receiver
  `046d:0af7` with USB audio enabled. The table match is device-
  specific.
- **8.2 Record:** The documented trigger is an ordinary cold hotplug
  before the receiver has reset itself. The application-side trigger is
  starting a stream with PCM access. The author observed the behavior on
  two port topologies. Its frequency across the installed population is
  unknown.
- **8.3 Record:** **HIGH for affected users.** The receiver can be
  unavailable for about 77 seconds and pairing can still fail. One
  firmware reset persists with the workaround, but both reported tests
  recovered promptly and played audio. [Hardware
  observations](https://lore.kernel.org/linux-
  sound/20261120120356.10909-1-chris@kode54.net/)
- **8.4 Record:** **High device-specific benefit, low regression risk.**
  The improvement was measured on hardware. The cost is bounded to one
  product, with an existing 50 ms delay on applicable interface changes.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting includes the firsthand
  failure report, two successful port tests, local code-path
  verification, clean application, and successful object build.
  Limitations are the residual first-stream reset, one firsthand tester,
  and no independent hardware run on v7.3.6. The first affected kernel
  release remains unknown.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Local flag semantics match the
  workaround. The author verified playback on two ports. |
  | Fixes a real user-visible bug | PASS | Cold hotplug can wedge the
  receiver and prevent pairing. |
  | Important issue | PASS | Prolonged loss of headset availability.
  Hardware quirks explicitly qualify under the local rules. |
  | Small and contained | PASS | Three added lines, one table entry, one
  USB product. |
  | No new feature or API | PASS | Reuses three existing flags in the
  existing driver. |
  | Applies to the local tree | PASS | Upstream hunk applies cleanly and
  the patched object compiles. |

- **9.3 Record:** The applicable stable category is a **hardware
  quirk**. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** Backport the device-table commit by itself to v7.3.6.

### Verification

| Phase | Verification action and result |
|---|---|
| 1 | Checked the repository root, `Makefile`, `git describe HEAD`, and
commit identity. A path-limited subject search located `4fc210ff1dea` on
`origin/master`. Read its full body and trailers. The matching project-
memory path had no `memory/` directory. |
| 2 | Inspected the upstream patch and `--numstat`, local table order,
flag mask, first-match return, parser guard, enclosing alternate-zero
request, and both delay implementations. Confirmed one three-line
insertion. |
| 3 | Ran line-limited blame, inspected the originating commits, checked
release-tag and local ancestry, and searched file, subsystem, function,
and author history with path limits. Confirmed the existing flag
implementations and separate parser change. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
all four thread messages. Direct Lore web fetches failed. The `b4` mbox
and an accessible mailing-list mirror verified the submission. Archive
searches located the sound thread and the earlier stable mixer patch.
The narrower stable query returned 404. |
| 5 | Semcode was unavailable. Used source searches and function bodies
to trace USB probe, table initialization, stream parsing, PCM ioctl
dispatch, endpoint setup, control timeouts, and disconnect. Compared
sibling quirk entries. |
| 6 | Compared v7.3.5 with local `HEAD`, inspected both historical mixer
commits, checked forward application against the index, and built a
temporary patched `quirks.o`. `nm` confirmed the table and lookup
function in the object. The tracked driver source stayed clean. |
| 7 | Checked `MAINTAINERS`, Kconfig, Kbuild, the saved configuration,
and the last 20 path-limited subsystem commits. Confirmed driver scope,
maintainers, and recent activity. |
| 8 | Cross-checked timing and pairing claims against the author’s
messages. USB enumeration found no attached `046d:0af7`, so local
hardware timing and pairing remain **unverified**. |
| 9 | Checked the local stable rules and ran `git diff --check`
successfully. Local strict checkpatch on the formatted commit reported
zero errors and one metadata warning: the `From` display name is the
email address, while the sign-off uses Christopher Snowhill’s name. The
warning concerns attribution formatting. |

**YES**

 sound/usb/quirks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 1ed7e84ae7474..5817f44564dd5 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2464,6 +2464,9 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 	DEVICE_FLG(0x046d, 0x0aba, /* Logitech PRO X Wireless */
 		   QUIRK_FLAG_MIXER_GET_CUR_OK |
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+	DEVICE_FLG(0x046d, 0x0af7, /* Logitech PRO X 2 LIGHTSPEED */
+		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_SKIP_IFACE_SETUP |
+		   QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x0499, 0x1506, /* Yamaha THR5 */
 		   QUIRK_FLAG_GENERIC_IMPLICIT_FB),
 	DEVICE_FLG(0x0499, 0x1509, /* Steinberg UR22 */
-- 
2.53.0

