Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874992;
	b=lTMqiFQnFV4Zr1sasdSJf/5IFHqCJj1cicUUQY66jUKKzi0e8+R0VJ3WKzSa9j01xoxK
	 zUkkiI3B67iF5aNbW/MmcMZ/dqU0wsKxWRZ2IGmRFKcyXcsxj16lrkdHTez4xohvvjZNx
	 y6M/QTvM75Szsu1lOfAiA5xiZySR+nfL53RgYjbPo1O+k7NM4YC05L1qVhODzJkg8ekjj
	 QPpoxlFi7k0lqubNAECxwmJ452vbhizaHPGTlpChxitO9h/2vmOX+5MTKIkSklxIwVz+Y
	 /qnCaUFn7WEBJ5rLYFEgDncRkin/Wx3UlBP5cpK5S+IhIjkYkbTJ5QevvDGEFrIYWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874992;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/2616/RVA6q7xA4DryeCvfYkl6YH3MVM+F54/9vDjho=;
	b=T1lBoP6tAb43S5sh4eYs5n9akjTH/nCs1bZyIVC1wOyYfSYQUUrgYyhwmekoBuZSMJzO
	 P3NJSg/d/0wLbFE4U0VSkZIWlG+7BuVjkiP3EmOHgvTVRUwYckLLe0ILPxYiZ5unOSXGR
	 NYTdSTYFXWphOvR2/WiY6Z/PG3dYwqJ4Pdbf2KpetPkI/DhxnuRR+1aMKMCQHV0IUrw4z
	 okT8wVjWePHII3AdMBC7NAeXmKULhEwS9csliqmDFvKCoeudUEZ3gaohSQi6BPFOipQKL
	 Fp4RxhgBeglheg4adhrzYG3yGBdskyY5kXp0nAOFae+s+1YOZ5jbEIjcUECeDC7upTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M79DJpfP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D99C66086CCB;
	Mon, 21 Dec 2026 17:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M79DJpfP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4641F000DA;
	Mon, 21 Dec 2026 17:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874992;
	bh=/2616/RVA6q7xA4DryeCvfYkl6YH3MVM+F54/9vDjho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M79DJpfPTwMlF3HU4IBa5Y5fp3MbDbLMa0aWOOV4p80wpMXOclR206rrFFXTFWOvH
	 D1a3wml4OQo1LCxWHmPYhsylE7CxyxFIrt6UplN7OlRgrMkk1KRDV5ypm391FbhnGG
	 HdElVhjJlW6qhg1kWT4nkOUQY9RwXv+vL1AZVHBDhkAmxyi2XZcYL4c8Ia8OAeiY1b
	 2VeNMUuaBfRXrXeKj8RwQVZf3fXn6dhFvDNIntwDF3v2ag2VTg2VUtLB8agPiG/l+0
	 G0nnP3Iw7m6wiB1g8ieS44FNPqAkHhyMdBkm0uQuHnrvFNIjqjm+++n5rtXjkFqs3g
	 vaW+ILP7QDilQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vadym Shevchuk <0xsheff@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: Add quirk for Shanling UP4
Date: Mon, 21 Dec 2026 12:04:56 -0500
Message-ID: <20261221171316.1184659-981-sashal@kernel.org>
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

From: Vadym Shevchuk <0xsheff@gmail.com>

[ Upstream commit b42663cecdf4403a230baafb31bae136e90fd142 ]

The Shanling UP4 (0a12:1244, CSR-based, UAC1, full speed) sets the
MaxPacketsOnly bit in its AS isochronous endpoint descriptor. With
UAC_EP_CS_ATTR_FILL_MAX set, the driver fills every 1 ms packet up to
wMaxPacketSize, i.e. 48 frames, regardless of the sample rate. At
44.1 kHz the device expects 44/45 frames per packet and outputs only
silence. 48 kHz works because both packet sizes are the same there.

Measured with aplay on hw:UP4,0, 4 s of S16_LE stereo:

  before: 44.1 kHz consumed at ~48030 frames/s, done in 3.68 s, silent
  after:  44.1 kHz consumed at ~44220 frames/s, done in 4.00 s, audible

48 kHz plays fine both before and after the change. Regular music
playback at 44.1 kHz through PipeWire sounds fine as well.

Clear the attribute for this device, as is already done for the MOTU
MicroBook IIc. Since the packet sizes are equal at 48 kHz, this does
not change anything for other devices that may share this CSR USB ID
and only use 48 kHz.

Link: https://lore.kernel.org/all/CAPHAwzdUNRbZjBQuYKLf18EK_QGq0gR6Vx3YMZ=ffYKBogUtLA@mail.gmail.com/
Signed-off-by: Vadym Shevchuk <0xsheff@gmail.com>
Link: https://patch.msgid.link/20261005125953.190316-1-0xsheff@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b42663cecdf4` to the checked-out Linux 7.3.6 tree.** The
Shanling UP4 produces silence at 44.1 kHz because this tree honors an
incorrect USB endpoint flag. The author measured audible, correctly
timed playback after clearing that flag and confirmed that 48 kHz still
worked. I verified that the eight-line patch applies cleanly and that
the patched source compiles against this checkout. [Upstream
commit](https://git.zx2c4.com/linux-
rng/commit/sound/usb?id=b42663cecdf4403a230baafb31bae136e90fd142)

## Verification

### Phase 1 — Commit message

| Step | Record: finding and verification |
|---|---|
| 1.1 Subject | `git show` identifies the subsystem as `ALSA: usb-
audio`, the verb as `Add`, and the intent as correcting packet sizing on
the Shanling UP4. |
| 1.2 Tags | Four trailers, in order: [Link to the bug report](https://l
ore.kernel.org/all/CAPHAwzdUNRbZjBQuYKLf18EK_QGq0gR6Vx3YMZ=ffYKBogUtLA@m
ail.gmail.com/), `Signed-off-by: Vadym Shevchuk <0xsheff@gmail.com>`,
[Link to the v2 submission](https://patch.msgid.link/20261005125953.1903
16-1-0xsheff@gmail.com), and `Signed-off-by: Takashi Iwai
<tiwai@suse.de>`. The commit has no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author played four seconds of S16_LE stereo through
`aplay`. Before the fix, 44.1 kHz playback consumed about 48,030
frames/s, finished in 3.68 seconds, and was silent. Afterward it
consumed about 44,220 frames/s, finished in 4.00 seconds, and was
audible. The author also tested 48 kHz before and after, and 44.1 kHz
music through PipeWire. The commit gives no affected-version range.
[Author’s test results](https://patch.msgid.link/20261005125953.190316-
1-0xsheff@gmail.com) |
| 1.4 Hidden fix | The subject describes a quirk addition. The body
documents the functional defect directly: the driver already recognizes
the device, but one of its two reported playback rates produces no
sound. |

### Phase 2 — Diff

| Step | Record: finding and verification |
|---|---|
| 2.1 Inventory | `git show --numstat` and the full diff show one hunk,
**+8/−0**, entirely in `snd_usb_audioformat_attributes_quirk()` in
`sound/usb/quirks.c`. |
| 2.2 Before and after | Before the patch, USB ID `0a12:1244` passes
through the switch with its descriptor attributes intact. The new case
clears `UAC_EP_CS_ATTR_FILL_MAX` in the parsed audio format and breaks.
This happens during normal stream discovery. [Local quirk
switch](/home/sasha/linux-cve/sound/usb/quirks.c:2119) |
| 2.3 Mechanism | The reported maximum packet is 192 bytes. At four
bytes per stereo frame, that is 48 frames. The local driver returns
`maxframesize` when `fill_max` is set. At 1,000 packets/s, the nominal
calculation instead gives 44 or 45 frames at 44.1 kHz and exactly 48 at
48 kHz. This explains both the failure and the successful control test.
[Packet sizing](/home/sasha/linux-cve/sound/usb/endpoint.c:186) · [Rate
calculation](/home/sasha/linux-cve/sound/usb/endpoint.c:1377) |
| 2.4 Quality and risk | The patch clears one bit using the same
operation as the adjacent MOTU quirk. It adds no allocation, locking, or
interface change. Its scope is the USB ID: the case has no product-
string or playback-direction check. The hardware evidence covers UP4
playback. |

### Phase 3 — Git history

| Step | Record: finding and verification |
|---|---|
| 3.1 Blame | Line-limited `git blame` attributes the existing MOTU
workaround to `2edb84e3047b`, the endpoint maximum-size branch to
`8fdff6a319e7`, and the attribute-to-flag assignment to `85f71932e5f2`.
Looking further back, `git show v2.6.12-rc2:sound/usb/usbaudio.c`
already shows the driver honoring this bit. That dates the generic
behavior. The first kernel on which a UP4 user encountered the mismatch
is unverified. |
| 3.2 Introducing commit | There is no `Fixes` target to follow. The
evidence identifies an incorrect device descriptor and a missing device
exception. It does not establish a kernel regression that introduced the
UP4 symptom. |
| 3.3 File history | The last 20 local `quirks.c` changes include
independent Logitech, PreSonus, and Behringer quirks. On the upstream
side, the preceding change concerns a Yamaha sample-rate quirk. The UP4
hunk uses none of those changes. |
| 3.4 Author | Path-limited author searches found this candidate as
Vadym Shevchuk’s only matching `sound/usb` commit through the candidate,
with no later match through the inspected `origin/master`. The hardware
report and testing came from Shevchuk. `MAINTAINERS` lists committer
Takashi Iwai as a sound maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:25610) |
| 3.5 Prerequisites | Searches for the helper, flag, and related commit
messages found all required code in this checkout. `git merge-base --is-
ancestor` confirmed that the MOTU precedent is in `HEAD`. The UP4 patch
stands alone. |

### Phase 4 — Mailing-list investigation

| Step | Record: finding and verification |
|---|---|
| 4.1 Discussion and revisions | `b4 dig -c b42663cecdf4` matched v1.
`b4 dig -a` listed only v1, but the downloaded thread contains **v1 and
v2**. `git patch-id --stable` returned the same patch ID for both
submissions and the commit. V2 supplied the author’s full name. Iwai
requested a formal patch after hardware confirmation and acknowledged
applying v2. The retrieved discussion contains no technical objection or
stable nomination.
[V1](https://patch.msgid.link/20261005094433.32960-1-0xsheff@gmail.com)
·
[V2](https://patch.msgid.link/20261005125953.190316-1-0xsheff@gmail.com)
· [Maintainer reply](https://lore.kernel.org/linux-sound/87ece4s2us.wl-
tiwai@suse.de/) |
| 4.2 Recipients | `b4 dig -w` identified the author, sound maintainers
Takashi Iwai and Jaroslav Kysela, and `linux-sound@vger.kernel.org`.
Iwai replied. The retrieved thread establishes no review or test by
Kysela. |
| 4.3 Bug report | Direct retrieval of the original message failed, but
`b4 mbox` recovered Iwai’s reply quoting the detailed report. One user
documented the failure on Ubuntu kernel `7.0.0-34-generic`, including
descriptor value `0x81`, 192-byte packets, PCM pointer measurements, and
repeatable silence without a kernel error. The subsequent patch
submission records the post-fix test. [Quoted original
report](https://lore.kernel.org/linux-sound/87mrsvxi2e.wl-
tiwai@suse.de/) |
| 4.4 Series | The downloaded mboxes, newer-revision check, and
author/subject searches identified two revisions of one patch. The v2
change note and identical patch IDs confirm there is no companion code
change. |
| 4.5 Stable discussion | The subject search returned the sound-list
discussion. Direct stable-archive requests and list-filtered queries
returned access or lookup errors. Separate stable-list discussion is
**unverified** and carries no weight in the verdict. |

### Phase 5 — Code semantics and reachability

| Step | Record: finding and verification |
|---|---|
| 5.1 Modified function | The diff changes only
`snd_usb_audioformat_attributes_quirk()`. Semcode was unavailable, so I
traced definitions and calls with `git grep` and source reads. |
| 5.2 Callers | The sole direct call is in
`snd_usb_get_audioformat_uac12()`, immediately after
`parse_uac_endpoint_attributes()`. For UAC1, that parser copies the
descriptor’s `bmAttributes`. [Descriptor parsing](/home/sasha/linux-
cve/sound/usb/stream.c:585) · [Quirk call](/home/sasha/linux-
cve/sound/usb/stream.c:848) |
| 5.3 Callees | The new case calls no function. Its downstream consumer,
`snd_usb_endpoint_set_params()`, reads the corrected bit into
`ep->fill_max`. During playback, `prepare_playback_urb()` obtains frame
counts through `snd_usb_endpoint_next_packet_size()`. [Endpoint
setup](/home/sasha/linux-cve/sound/usb/endpoint.c:1379) · [Playback
preparation](/home/sasha/linux-cve/sound/usb/pcm.c:1567) |
| 5.4 Reachability | The USB probe creates streams, parses the audio
interface, and reaches the UAC1 format helper. On the userspace side,
ALSA PCM hardware parameters configure the endpoint and the playback
trigger installs the URB preparation callback. Ordinary playback by a
user with access to the PCM device reaches the affected behavior, as the
`aplay` report confirms. [USB probe](/home/sasha/linux-
cve/sound/usb/card.c:1065) · [PCM operations](/home/sasha/linux-
cve/sound/usb/pcm.c:1807) |
| 5.5 Similar patterns | The adjacent MOTU MicroBook IIc case clears the
same erroneous bit. The Jieli case explicitly sets it for a microphone
that needs maximum packets. Both support keeping the correction device-
specific. [Neighboring quirks](/home/sasha/linux-
cve/sound/usb/quirks.c:2150) |

### Phase 6 — Application to the local tree

| Step | Record: finding and verification |
|---|---|
| 6.1 Local applicability | `git describe HEAD` returned **`v7.3.6`**,
commit `1a0388846138`; the Makefile independently reports 7.3.6.
Searches of `HEAD:sound/usb` found neither a UP4 entry nor product ID
`0x1244`. The descriptor parser and forced-maximum packet sizing are
present. [Kernel version](/home/sasha/linux-cve/Makefile:2) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted the
supplied 20-line-context diff with a −226-line offset and no edits. I
applied it to a temporary copy of the local source, compiled `quirks.o`
with this checkout’s Kbuild, and confirmed the quirk function in the
object with `nm`. The tracked source remained unchanged. |
| 6.3 Equivalent fixes | Path-limited history and code searches found no
equivalent UP4 fix. Local commit `d0199ae1666f` corrects buffer
allocation when `fill_max` is set. Inspection confirmed it still honors
the flag, so it leaves the UP4 packet-size mismatch in place. [Local
buffer sizing](/home/sasha/linux-cve/sound/usb/endpoint.c:1179) |

### Phase 7 — Subsystem context

| Step | Record: finding and verification |
|---|---|
| 7.1 Subsystem | **IMPORTANT — ALSA USB audio.** The existing `snd-usb-
audio` driver has a generic USB AudioControl class match. The candidate
adjusts an already recognized device. [Driver match
table](/home/sasha/linux-cve/sound/usb/card.c:1326) |
| 7.2 Activity | `git log -20 -- sound/usb` showed active maintenance,
including stream interval, mixer, and device-specific corrections. The
author and subject searches found no subsequent UP4 correction in the
inspected upstream history. |

### Phase 8 — Impact and risk

| Step | Record: finding and verification |
|---|---|
| 8.1 Affected population | Users of the UP4 in USB DAC mode with
`CONFIG_SND_USB_AUDIO` enabled. This workspace’s `.config` disables the
driver, but the affected code ships in the checked-out source and is
selectable in Kconfig. [USB audio configuration](/home/sasha/linux-
cve/sound/usb/Kconfig:13) |
| 8.2 Trigger | Normal 44.1 kHz stereo playback on the reported device.
The author reproduced it through both direct ALSA playback and PipeWire.
The trigger requires PCM device access and has no reported timing or
privilege requirement beyond that access. |
| 8.3 Severity | **HIGH functional impact for the affected mode.**
Playback appears to proceed but produces complete silence at 44.1 kHz.
The evidence establishes a sound-output failure; it supplies no crash,
corruption, or security claim. |
| 8.4 Benefit and risk | **High benefit for affected users, low backport
risk.** The fix restores an advertised rate and preserves measured 48
kHz playback on the tested UP4. The residual risk is another product
sharing `0a12:1244` with different endpoint requirements. History
documents a CSR ID collision at `0a12:1243` in `5ebf6b1e4596`.
Compatibility of every product using `0a12:1244` remains unverified. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is a measured playback
failure, successful hardware retesting, a matching local code path, an
established quirk pattern, and a clean application and object build. The
main concern is the breadth of the USB ID match. No UP4 was visible in
local USB sysfs, so hardware results are the author’s. Independent
hardware testing, other products sharing the ID, and separate stable-
list discussion remain unverified.

**9.2 Record:** I checked the candidate against the [local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The local packet arithmetic
explains both rates, and the author tested both on hardware. |
| Fixes a real user bug | **PASS** | Audible playback was restored at
44.1 kHz. |
| Important issue | **PASS** | Complete loss of output at a supported
rate qualifies as a hardware quirk under the local rules. |
| Small and contained | **PASS** | Eight added lines, one case, one
function, one file. |
| No new feature or API | **PASS** | Clears an existing descriptor bit
for one USB ID. |
| Applies to the local tree | **PASS** | Clean apply check and
successful compilation of the patched translation unit against 7.3.6. |

**9.3 Record:** The applicable exception is a hardware workaround in an
existing driver.

**9.4 Record:** For this checkout, restoring verified 44.1 kHz playback
justifies the narrowly scoped change.

**YES**

 sound/usb/quirks.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index a69a7904a8c96..7aaf026b66d17 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2304,6 +2304,14 @@ void snd_usb_audioformat_attributes_quirk(struct snd_usb_audio *chip,
 		 */
 		fp->attributes &= ~UAC_EP_CS_ATTR_FILL_MAX;
 		break;
+	case USB_ID(0x0a12, 0x1244):  /* Shanling UP4 */
+		/*
+		 * MaxPacketsOnly is set, but the device expects nominal-size
+		 * packets. Filling 48 frames per packet at 44.1 kHz results
+		 * in silence. No effect at 48 kHz, where both sizes match.
+		 */
+		fp->attributes &= ~UAC_EP_CS_ATTR_FILL_MAX;
+		break;
 	case USB_ID(0x1224, 0x2a25):  /* Jieli Technology USB PHY 2.0 */
 		/* mic works only when ep packet size is set to wMaxPacketSize */
 		fp->attributes |= UAC_EP_CS_ATTR_FILL_MAX;
-- 
2.53.0

