Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874368;
	b=o/zrXqjKDPC+xIeiVT66dvF9mst3nBmOyWujiiyTIO1H8NxrWO0O9WcJxZMzBARRxD+e
	 IHKS8VPn0pr/mPZSM258V0E9tvpdz8vHJ8Hz24u/zYz9Tg0Yb1euPktuXz7J0fEdbVphq
	 LFjSBadF3NxFg456AAwMVwv22hxb7xIQcClF1gDyR2i2nY49+Rn00AvE4EBfpCEVQ265p
	 ZnArKlAvBpNor5vn22X04VMs6qSXTkzPmz8JHhsKeLXBx1XYqS+9HL9euPPIq8xXQDCrA
	 AXFSkYq5a7yY649cu+2TYtJ2yq6BEXY2CooegoQ/MJ8uRcZywzZYDEtk9awHzvStSYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hDPEToKFCa9W4BhxbOvCv7pruthEKHcgD4hcU9WHceM=;
	b=gozFQxWjzKFtfwvCpHGWdvBrfD8V8gwdjWVVJ+hU3L5tQUMuIHJHp6ZKneTGma9Btbzf
	 /38gvCfOg/kFrXJBSdJtuHOE5iV4qIYz5devSFG0TdxGJlGHguJZCBIH4Y7M3zhkd/hby
	 WULg/AwxySyCZVdCWsOsFu14OBvr/rmUzgvi5yIKVxt4TvTJvCB7Wrosn5mOqjQnzVAlZ
	 MFT+fyA5Um/1uwzUTJ92oN9+90C2iulMhec8dS8VX57JOUXEHGFkrsk4F76AZx5yvpolT
	 TLX71TeSmBhARVKMMOz0I9fWHB4DcIgmHXKwZjl/Jogs6a/zUbi1Xo1yfTcMn9ctmzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAjK2Rqc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90D81607BAA5;
	Mon, 21 Dec 2026 17:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IAjK2Rqc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BA9C1F000D9;
	Mon, 21 Dec 2026 17:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874368;
	bh=hDPEToKFCa9W4BhxbOvCv7pruthEKHcgD4hcU9WHceM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IAjK2Rqcvjx1hRAqEHnl/FAHDATle8jv1a5rzjJnMF0wwL4ydZqyqVDzpwAafhtHI
	 5+r8ON1TsrsuJVyFUCu3JJegorIbpNN/SoSmC/Q958PkbGNP8jwCtmN+CfjEUMq4Av
	 1bBaXcZSUZQ5aFmWIZ5+jKB1gjGmk1W211cSIzx9SyB/ixQUowtZ4Os/KO3oHH48bb
	 DuDUM+DjWG4SehhQCqL0BCCkh+H67JRIVO+rUwnReHHduR8TsJwf/98SF1OufLYNnL
	 zweZ4cztAiga11OrZK2vIXs7OsfNptV8vraPG5eZYrzWu+yWSTWxrJRg7XBS3uiFfk
	 igczfldGECNpQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Justin Bacle <justin.bacle@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: add sample-rate quirk for Yamaha 01V96i
Date: Mon, 21 Dec 2026 11:58:59 -0500
Message-ID: <20261221171316.1184659-624-sashal@kernel.org>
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

From: Justin Bacle <justin.bacle@gmail.com>

[ Upstream commit 6f4cbf5f913fc1c01de3776147ced4fb7680f29b ]

The Yamaha 01V96i exposes its audio streaming interfaces as
vendor-specific USB class 0xff and ships no class-specific endpoint
descriptor.  parse_uac_endpoint_attributes() therefore returns no
attributes for the device, and without UAC_EP_CS_ATTR_SAMPLE_RATE the
driver never issues the SET_CUR sampling-frequency request the hardware
needs to start its USB audio stream.  The playback and capture PCMs are
reported as RUNNING and their pointers advance, but the mixer passes no
audio in either direction.

The vendor (Yamaha Steinberg) driver on Windows sends this request at
startup; the generic driver does not.  Add the 01V96i to
snd_usb_audioformat_attributes_quirk() to force the attribute on, so the
stream is initialised the same way.

Confirmed against a usbmon capture of the Windows vendor driver: SET_CUR
CS_SAMPLING_FREQ_CONTROL to endpoints 0x07 and 0x86 is the only
non-standard control transfer it issues that completes successfully.

Verified on a mainline 7.2.9 kernel with a loopback test: playing a
440 Hz tone on USB channels 1/2 and recording USB channels 9/10 returns
the tone unchanged at 44100, 48000, 88200 and 96000 Hz.

Tested-by: Justin Bacle <justin.bacle@gmail.com>
Signed-off-by: Justin Bacle <justin.bacle@gmail.com>
Link: https://patch.msgid.link/20261004192102.59312-1-justin.bacle@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `6f4cbf5f913f` to the checked-out **v7.3.6** tree. The Yamaha
01V96i can appear to play and record normally while passing no audio.
This tree already recognizes the mixer and implements the sample-rate
request it needs. The patch enables that request for USB ID `0499:5500`.
It applies cleanly, and the patched source compiles. The author verified
playback and capture together at four sample rates. [Hardware test and
patch](https://lists.openwall.net/linux-kernel/2026/10/04/915)

### Phase 1 — Commit message

- **1.1 Record:** `ALSA: usb-audio` is the subsystem. The verb is *add*.
  The intent is to start audio streaming on an already-recognized mixer
  by correcting its endpoint attributes.
- **1.2 Record:** The complete trailers are `Tested-by: Justin Bacle
  <justin.bacle@gmail.com>`, `Signed-off-by: Justin Bacle
  <justin.bacle@gmail.com>`, `Link: https://patch.msgid.link/20261004192
  102.59312-1-justin.bacle@gmail.com`, and `Signed-off-by: Takashi Iwai
  <tiwai@suse.de>`. Bacle is both author and tester. There are no
  `Fixes`, `Reported-by`, `Reviewed-by`, `Acked-by`, or stable `Cc`
  trailers.
- **1.3 Record:** Bacle reports that both PCMs reach `RUNNING` and their
  pointers advance, yet neither direction carries audio. The mixer omits
  the class-specific endpoint descriptor. Linux therefore skips the
  sampling-frequency `SET_CUR` that Bacle observed the Windows vendor
  driver send to endpoints `0x07` and `0x86`. On kernel 7.2.9, he played
  a 440 Hz tone on channels 1/2 and recovered it on channels 9/10 at
  44.1, 48, 88.2, and 96 kHz. [Original test
  report](https://lists.openwall.net/linux-kernel/2026/10/04/915)
- **1.4 Record:** Despite the verb *add*, this fixes loss of the
  device’s existing playback and capture functionality. The loopback
  result verifies audio delivery beyond the PCM status that previously
  gave a false impression of success.

### Phase 2 — Diff

- **2.1 Record:** One hunk changes one function,
  `snd_usb_audioformat_attributes_quirk()`, in `sound/usb/quirks.c`. It
  adds 15 lines and removes zero. Twelve added lines are a comment.
  [Local quirk function](/home/sasha/linux-cve/sound/usb/quirks.c:2119)
- **2.2 Record:** Previously, the Yamaha ID passed through the switch
  with the parsed attributes. The new case sets `fp->attributes |=
  UAC_EP_CS_ATTR_SAMPLE_RATE` and breaks. It applies during normal
  format initialization for both directions and preserves every other
  attribute bit.
- **2.3 Record:** This is a hardware descriptor workaround. With no
  usable descriptor, the local parser returns zero. With the rate bit
  clear, `set_sample_rate_v1()` returns success before issuing a
  transfer. With the bit set, it sends the selected rate to
  `fmt->endpoint`. [Descriptor fallback](/home/sasha/linux-
  cve/sound/usb/stream.c:609) · [Rate check and
  transfer](/home/sasha/linux-cve/sound/usb/clock.c:478)
- **2.4 Record:** The exact-ID match and existing request implementation
  limit regression risk. One concrete side effect is that the existing
  routine can also try `GET_CUR` after a successful write. A failed
  readback is nonfatal, and the driver stops trying after three read
  errors. [Readback handling](/home/sasha/linux-
  cve/sound/usb/clock.c:495)

### Phase 3 — Git history

- **3.1 Record:** Blame traces Yamaha vendor-interface autodetection to
  `aafe77cc45a5`, first present in v3.11. At that commit, a missing
  descriptor already produced zero attributes and the rate setter
  already skipped the request. `ceb18f511bee`, first present in v4.17,
  moved existing attribute quirks into the present helper. These dates
  establish the code history. The first release on which someone
  observed this particular mixer fail is unverified.
- **3.2 Record:** There is no `Fixes` target to follow. Neither the
  helper move nor the later parser error-path refactoring establishes a
  device-specific regression.
- **3.3 Record:** The local file history includes sample-rate readback
  quirks for PreSonus (`b732d57875d8`) and M-Audio (`b3be0e5bed8a`).
  Those address other devices and the read side of the transaction.
  Neither supplies a prerequisite.
- **3.4 Record:** The path-limited author search found only this commit
  by Justin Bacle in the upstream `sound/usb` history searched. The
  evidence establishes his role as the hardware tester. The local
  `MAINTAINERS` file lists Takashi Iwai and Jaroslav Kysela for sound.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** The patch references no prerequisite commit. The USB
  match, quirk hook, attribute bit, and UAC1 request implementation all
  exist in this checkout. The change stands alone.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched v1 by patch ID. Its revision search
  identified v2, the revision linked by the commit. Iwai asked for a
  proper description on v1. Bacle added the diagnosis and test results
  in v2. Both revisions have the same patch ID, and Iwai accepted v2 for
  his upstream `for-next` branch. The retrieved replies contain no
  technical objection or stable nomination. [v1 discussion](https://lore
  .kernel.org/all/20261004184618.56779-1-justin.bacle@gmail.com/) · [v2
  maintainer reply](https://lore.kernel.org/all/87qzi4saoe.wl-
  tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` and the message headers identify Iwai and
  Kysela as recipients, with `linux-sound` and `linux-kernel` copied.
  Iwai replied. The thread supplies no review or test endorsement from
  Kysela.
- **4.3 Record:** The linked submission is the firsthand bug and test
  report. The archive search also found a 2016 proposal for this model.
  Its author explicitly said he had descriptor output and needed
  hardware testing. I found one confirmed tester for the present fix.
  [2016
  proposal](https://lore.kernel.org/all/5752D40A.6080302@gmail.com/) ·
  [Bacle’s report](https://lists.openwall.net/linux-
  kernel/2026/10/04/915)
- **4.4 Record:** V1 and v2 are revisions of a single patch. The
  revision and author searches found no companion patch or later
  revision.
- **4.5 Record:** I found no stable-specific nomination or objection.
  The stable archive search returned HTTP 404 for the model, although a
  control query found the v7.3.6 announcement. An exhaustive negative is
  unverified and carries no weight in the decision.

### Phase 5 — Code semantics

- **5.1 Record:** `snd_usb_audioformat_attributes_quirk()` is the only
  modified function.
- **5.2 Record:** Its sole direct caller is
  `snd_usb_get_audioformat_uac12()`, immediately after endpoint-
  attribute parsing. The local Yamaha vendor/class match selects
  `QUIRK_AUTODETECT`. Its PCM path accepts an isochronous endpoint with
  the expected streaming-format descriptors and enters the standard
  audio parser. The missing *endpoint* descriptor does not prevent that
  match. [Yamaha match](/home/sasha/linux-cve/sound/usb/quirks-
  table.h:444) · [PCM autodetection](/home/sasha/linux-
  cve/sound/usb/quirks.c:219) · [Direct caller](/home/sasha/linux-
  cve/sound/usb/stream.c:848)
- **5.3 Record:** The new case calls no function, allocates no memory,
  and takes no lock. The downstream UAC1 rate setter calls
  `snd_usb_ctl_msg()` with `UAC_SET_CUR`, endpoint recipient,
  `fmt->endpoint`, and a three-byte rate. [Rate
  setter](/home/sasha/linux-cve/sound/usb/clock.c:471)
- **5.4 Record:** The driver initializes the rate during interface
  setup. Userspace can also reach rate setup through
  `SNDRV_PCM_IOCTL_PREPARE`, the USB playback or capture `.prepare`
  callback, and endpoint preparation. The latter programs the rate when
  the endpoint needs it. [Interface setup](/home/sasha/linux-
  cve/sound/usb/stream.c:1252) · [PCM ioctl](/home/sasha/linux-
  cve/sound/core/pcm_native.c:3460) · [USB PCM
  prepare](/home/sasha/linux-cve/sound/usb/pcm.c:689) · [Endpoint rate
  setup](/home/sasha/linux-cve/sound/usb/endpoint.c:1448)
- **5.5 Record:** The adjacent Creative SB Audigy 2 NX and M-Audio
  Audiophile USB cases set the identical bit for hardware that supports
  the request despite omitting the attribute. This gives the Yamaha case
  a direct local precedent. [Sibling cases](/home/sasha/linux-
  cve/sound/usb/quirks.c:2130)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The missing-descriptor fallback, Yamaha autodetection,
  and UAC1 rate setter are present. Those three function bodies are
  identical between the author’s tested v7.2.9 source and local `HEAD`.
  [Local kernel version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --index --verbose` succeeded with a
  211-line offset, including with the wider supplied context. No edit is
  necessary. I also applied the patch to a temporary copy of the local
  source and compiled `quirks.o` successfully.
- **6.3 Record:** Searches by exact model, product ID, and commit
  subject found no equivalent local fix. The similarly named `01V96`
  entry has product ID `0x5008`. The candidate targets the `01V96i` at
  `0x5500`. [Existing 01V96 entry](/home/sasha/linux-
  cve/sound/usb/quirks-table.h:432)

### Phase 7 — Subsystem

- **7.1 Record:** ALSA USB audio is an **IMPORTANT** driver subsystem.
  This patch affects one mixer model. [Driver
  configuration](/home/sasha/linux-cve/sound/usb/Kconfig:13)
- **7.2 Record:** The last 20 local `sound/usb` commits include device
  quirks, mixer fixes, and synchronization fixes. The subsystem is
  actively maintained, and the particular path involved here is
  longstanding.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of Yamaha `0499:5500`
  with `CONFIG_SND_USB_AUDIO` built in or loaded as a module. The
  workspace’s current `.config` disables that driver. The source-tree
  verdict covers supported configurations that enable it.
- **8.2 Record:** Ordinary playback or capture on the mixer reaches the
  affected setup. A user with permission to open the PCM device can
  encounter it. The failure requires neither a race nor an exceptional
  error path.
- **8.3 Record:** **HIGH functional severity for this device.** Its USB
  audio input and output are both silent, even though the application
  sees a running stream. The author’s loopback exercises both directions
  in one test. [Hardware report](https://lists.openwall.net/linux-
  kernel/2026/10/04/915)
- **8.4 Record:** **High benefit for affected users, low regression
  risk.** The fix restores the mixer’s USB audio function through a
  single exact-ID match. The principal verification limit is that no
  `0499:5500` device was attached here for a v7.3.6 loopback.

### Phase 9 — Decision

**9.1 Record:** The evidence for backporting is the two-direction
failure, four-rate hardware test, verified local call path, identical
rate-setting code, clean application, and successful object build. The
outstanding limits are the lack of local hardware testing, an exact
first affected release, and exhaustive stable-list history. None
identifies a missing dependency or a conflicting local fix.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The bit enables the request
observed in the vendor trace. The author verified four rates by
loopback. |
| Fixes a real user bug | PASS | PCM playback and capture run silently
on the affected mixer. |
| Important issue | PASS | Users lose both USB audio directions. |
| Small and contained | PASS | One device ID, one function, 15 additions
including 12 comment lines. |
| No new feature or API | PASS | Uses the existing format attribute and
control request. |
| Applies to the local tree | PASS | Clean apply against the index and
successful compilation of the patched object. |

**9.3 Record:** The documented **hardware quirk** category applies.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9)

**9.4 Record:** The technical evidence supports taking the commit as
written for v7.3.6.

### Verification

| Phase | Checks performed and results |
|---|---|
| 1 | Matched the subject in path-limited upstream history. Read the
full commit, author, trailers, and original v2 test report. |
| 2 | Inspected the upstream hunk, `--numstat`, `--check`, the local
switch, descriptor fallback, `SET_CUR`, and `GET_CUR` handling.
Confirmed one file, +15/−0, and exact-ID scope. |
| 3 | Ran line-limited blame on the hook, parser, rate gate, and Yamaha
match. Read the historical code and checked release boundaries with
`merge-base --is-ancestor`. Searched file history, author, subject, and
helper name with path limits. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read both
submissions and replies and compared patch IDs. Direct lore web requests
failed, and a separate v2 mailbox fetch returned 503. The `b4` results
and a mailing-list mirror supplied the messages. Archive queries
recovered the 2016 email. Its linked patch text and exhaustive stable-
list coverage remain unverified. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace USB probe, format parsing, the sole quirk caller, PCM ioctl
dispatch, endpoint preparation, and sibling device cases. |
| 6 | Checked `HEAD`, Makefile version, ancestry, exact device ID, and
local history. Compared three function bodies with the tested source.
Ran both clean-apply checks and built the patched x86-64 object in a
temporary directory. |
| 7 | Checked `MAINTAINERS`, USB audio Kconfig and Makefile entries, and
20 local subsystem commits. |
| 8 | Checked the local `.config` and attached USB IDs. No matching
mixer was attached. The hardware test and USB capture are author-
reported. The local build verified compilation only. |
| 9 | Compared the verified scope, impact, tests, and applicability with
this checkout’s `Documentation/process/stable-kernel-rules.rst`. |

**YES**

 sound/usb/quirks.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index b9e441778c1ef..a69a7904a8c96 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2255,6 +2255,21 @@ void snd_usb_audioformat_attributes_quirk(struct snd_usb_audio *chip,
 					  int stream)
 {
 	switch (chip->usb_id) {
+	case USB_ID(0x0499, 0x5500): /* Yamaha 01V96i */
+		/*
+		 * The 01V96i declares its audio streaming interfaces as
+		 * vendor-specific (class 0xff) and provides no class-specific
+		 * endpoint descriptor.  parse_uac_endpoint_attributes() therefore
+		 * returns no attributes, and the driver never issues the SET_CUR
+		 * sampling-frequency request the hardware needs to engage its USB
+		 * stream: playback and capture PCMs report RUNNING, but the desk
+		 * passes no audio.
+		 *
+		 * Force the attribute on so the stream is initialised the same way
+		 * the Windows driver does it.
+		 */
+		fp->attributes |= UAC_EP_CS_ATTR_SAMPLE_RATE;
+		break;
 	case USB_ID(0x0a92, 0x0053): /* AudioTrak Optoplay */
 		/* Optoplay sets the sample rate attribute although
 		 * it seems not supporting it in fact.
-- 
2.53.0

