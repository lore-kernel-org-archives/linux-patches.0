Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874765;
	b=F4I4RL9+aGeQECTEqJPOQENx0/ohblXU2oVtMxxslH42j7Jgt5gzj8kPuwLRpaGA8i87
	 FG2AqWfZjOoc91odWGofKXRlaPzaPM9krBn2QGicbNJlV+hwJz/Js13tJyHA2doGSC6Fm
	 N0jcdafo69TsVN8EneXc0KG0rWu9OLamVx7VfoO5OIW1nn7zyPvaucVuNMT4/DK9hLD2L
	 UUipR7cO/vc4oS2W+6X1t4T1BB3z/QRpbsG9cQ3YQt7J2QpzVNg7xEEAOuDSc7vBKiueI
	 raxEL7b/S2lqO5JHnLQ8XVvcJh4bI2bdnnDG8tU18YBs5PRuf3HIeibZdI12+HPvuug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=K2czS6yIRodvoaDaYit/Fa/pB0OIFgH2kqEdv/p6ovc=;
	b=CsPC2pdNqqiy3nSUf50lcgcRv+DlObdEzNJLTx0OCrLRnObnz6746IQrA/ci7rOHnqVT
	 SFxKYT34w3LeJRR9FcJmQBXn102J92H04diIvoA2KhCpCaUehiBoq+PJWQGOJE4mRZQ83
	 SoKd3UE5BJbGsuUKVfXB3kzb1HcBwrqo6jq+MJV8hO4UcGzZ9f+29sd2T02Z73cGgli5+
	 I28JdXmNgBg/QCDkCsJSXdwo5JknW8EKxAooGaO3Gz2IB6bs3fFHQZA0Z4LAXHSqxsCuQ
	 hZlRW7KXuX9sqljncVqqd9EEK9N3UufXA6vfuGe/66gLxgSwmMpsPTu/Jr0/vEXtM6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXw7LjDq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EE9606CB5E;
	Mon, 21 Dec 2026 17:39:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bXw7LjDq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9DA1F000DA;
	Mon, 21 Dec 2026 17:39:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874764;
	bh=K2czS6yIRodvoaDaYit/Fa/pB0OIFgH2kqEdv/p6ovc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bXw7LjDqfMIeeFrz2gadiQzO3HlyRUTqY91Tuis3CnPK+zXkXyH4vyi7S38c3cZav
	 xmx23SwjjPSbm3wI70XFdOGATDc2Lt+c6+ygao4xpGSgWA1YxyLQ8NRBktxiVZUqwI
	 1l+kQmz3SscyZyiCXtzDzp77Zz5EsGxKS7k2J4T0RBcxADgLAGfHg0A1sS4F4d3f/k
	 5ENA0gmxJM1MdrlDOzk0ZuAjIusOa32lj+h+hhs2Sg253V2JNGxliYdzclChm4YinM
	 zVBocZniUBVwxWUrE1OGznU1W0t/J8Ycns+Trfy2z1UpSKcF2JDGRDNprTPjJtordJ
	 htRZor8iQm1oQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hanh Kieu <hhkieu@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] ALSA: usb-audio: add Pioneer DJ DDJ-SZ support
Date: Mon, 21 Dec 2026 12:02:43 -0500
Message-ID: <20261221171316.1184659-848-sashal@kernel.org>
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

From: Hanh Kieu <hhkieu@gmail.com>

[ Upstream commit eccc0dc233c83a5048136cdefe1fd1dd3a3c0600 ]

The Pioneer DJ DDJ-SZ exposes its audio interface as USB vendor-specific
class (0xFF) rather than USB Audio Class, so it needs a quirks-table
entry like its sibling Pioneer devices (DJM-750, DJM-850, DJM-900NXS2,
DJM-450, DJM-V10) already have.

The device presents 10 channels of S24_3LE audio in both directions,
fixed at 44.1kHz, on interface 0 altsetting 1: playback on endpoint
0x01, capture on endpoint 0x82. The unit contains its own analog mixer,
and each playback channel pair feeds one of its physical channel strips:
0/1, 2/3, 4/5 and 6/7 feed strips 1-4 respectively, and 8/9 feed the
booth output. The master output is produced in analog by that mixer and
is not carried over USB at all. On the capture side, channels 8/9 are
the mic input; capture channels 0-7 are not yet mapped to specific
physical inputs.

Implicit feedback needs no quirk flag here: is_pioneer_implicit_fb() in
implicit.c already covers vendor 0x08e4 with a vendor-spec class
interface and two endpoints, and the driver duly reports endpoint 0x82
as the playback sync endpoint.

Activation reuses the existing pioneer_djm_set_format_quirk() used by
the DJM-750/850/900NXS2/450/V10 (SET_INTERFACE to altsetting 1, then a
UAC-shaped SET_CUR sample-rate control transfer) with this device's own
captured wIndex (0x0082). Unlike those devices, the DDJ-SZ additionally
needs a vendor "arm" sequence before its capture path produces real
audio -- without it, capture opens and runs with no USB/ALSA errors
but delivers silence (a hard zero on every channel) rather than any
error, so this is easy to miss. The arm sequence is six vendor control
transfers (bmRequestType=0x40, bRequest=3, varying wValue/wIndex, each
followed by a bmRequestType=0xc0, bRequest=0 status read), replicated
byte-for-byte from a USB capture of the official Windows driver.

All of the above -- endpoint numbers, format, channel mapping, and the
arm sequence bytes -- were determined by capturing and decoding real USB
traffic from the Windows driver (USBPcap + Wireshark) during
enumeration, playback, and mic recording, then verifying the format
hypothesis against actual de-interleaved payload data rather than
packet-size arithmetic alone. Both playback and capture have been
verified working with real audio, not just clean enumeration.

Signed-off-by: Hanh Kieu <hhkieu@gmail.com>
Link: https://patch.msgid.link/20260903231641.18536-1-hhkieu@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `eccc0dc233c8` to the checked-out Linux 7.3.6 tree.** The
existing USB-audio driver has the Pioneer format and feedback helpers
the DDJ-SZ needs, but lacks the device match, PCM formats, and capture
initialization for USB ID `08e4:0191`. The author verified playback and
microphone capture on the hardware. All three hunks apply cleanly, and
the patched driver compiled locally. The principal argument against
inclusion is size: 107 added lines exceed the documented stable limit.
The exact device match, hardware test, and absence of changes to shared
behavior justify the hardware-quirk exception in this case.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ALSA: usb-audio`. Action `add`. The stated
  intent is to make the Pioneer DJ DDJ-SZ work with the existing driver.
- **1.2 Record:** The complete trailers are `Signed-off-by: Hanh Kieu
  <hhkieu@gmail.com>`, `Link:
  https://patch.msgid.link/20260903231641.18536-1-hhkieu@gmail.com`, and
  `Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailers. The hardware test is described in the body. [Original submis
  sion](https://lore.kernel.org/all/20260903231641.18536-1-
  hhkieu@gmail.com/)
- **1.3 Record:** The author describes two distinct observations. The
  vendor-specific audio interface needs an explicit driver entry. Once
  its PCM streams are described, capture can run successfully while
  returning zeros on every channel unless the device receives its vendor
  initialization sequence. The author derived the sequence from a
  Windows-driver USB trace and verified real playback and microphone
  samples. The message identifies neither an affected kernel version nor
  a regression commit.
- **1.4 Record:** The subject accurately describes hardware enablement.
  Its less obvious corrective element is the capture sequence. A device
  entry and format descriptors alone would leave recording silently
  broken.

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `sound/usb/quirks-table.h` gains 47 lines. `sound/usb/quirks.c`
gains 60. Three hunks, 107 additions, zero deletions. The patch adds
`ddj_sz_arm_quirk()` and extends `snd_usb_set_format_quirk()`. |
| 2.2 | **Table hunk:** adds an exact vendor/product and interface-class
match, with ten channels of packed `S24_3LE` at 44.1 kHz in each
direction on interface 0, altsetting 1. Playback uses `0x01`, capture
`0x82`. **Helper hunk:** adds six vendor writes, each followed by a
status read. **Dispatch hunk:** on DDJ-SZ format setup, runs the new
helper before the existing Pioneer sample-rate helper with `wIndex =
0x0082`. |
| 2.3 | Hardware initialization quirk. The table supplies the missing
stream descriptions. The control sequence addresses the observed all-
zero capture. Both operate on normal probe or PCM setup paths. |
| 2.4 | The code follows the captured transaction order and confines the
new dispatch to one USB ID. Its limitation is error handling. A negative
transfer result stops the sequence and logs the failed step, but format
setup continues. Short reads and returned status bytes are unchecked.
The author reports successful operation with repeated arming. |

### Phase 3 — Git history

- **3.1 Record:** Blame dates the shared Pioneer format helper to
  `3b85f5fc75d5`, first present in v5.12, and the Pioneer feedback
  predicate to `fd9db1058c6c`, first present in v5.13. Both are
  ancestors of local `HEAD`. The neighboring DJM-750MK2 table entry
  traces to `6d2778816036`. These date the infrastructure. There is no
  identified release that broke previously working DDJ-SZ audio.
- **3.2 Record:** No `Fixes` target to follow. A path-limited history
  search also found no earlier addition or removal of the DDJ-SZ ID in
  either changed file on this tree.
- **3.3 Record:** The recent local file history contains MicroBook II,
  Behringer, and PreSonus fixes, among others. Earlier Pioneer changes
  cover sibling devices and sample-rate setup. No DDJ-SZ prerequisite
  series appeared in that history.
- **3.4 Record:** The author search under `sound/usb` found this one
  commit on `origin/master` and none on local `HEAD`. `MAINTAINERS`
  lists Jaroslav Kysela and Takashi Iwai for sound. Iwai signed the
  commit and answered the technical review question. [Sound
  maintainers](/home/sasha/linux-cve/MAINTAINERS:25610)
- **3.5 Record:** The format helper, corrected control-transfer
  direction, feedback predicate, and quirk-table macros are all present
  locally. The patch uses their existing interfaces. No prerequisite
  backport was identified.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID.
  `-a` identified a single v1, and the saved thread contained nine
  messages. Geraldo Nascimento questioned whether implicit feedback was
  being selected correctly. Kieu checked the hardware descriptors and
  dispatch path. Iwai confirmed that accepting an asynchronous secondary
  input endpoint with `DATA` usage is intentional. The thread contains
  no NAK or stable nomination. [Author’s descriptor check](https://lore.
  kernel.org/all/20260904182023.4486-1-hhkieu@gmail.com/) ·
  [Maintainer’s explanation](https://lore.kernel.org/all/87mrtsqmli.wl-
  tiwai@suse.de/)
- **4.2 Record:** `b4 dig -w` identified Kysela, Iwai, `linux-sound`,
  and `linux-kernel` among the original recipients. Iwai participated
  directly. [Review thread](https://lore.kernel.org/all/20260903231641.1
  8536-1-hhkieu@gmail.com/)
- **4.3 Record:** The `Link` leads to the hardware owner’s submission.
  The archive search found the discussion and the sound pull request,
  with no separate bug report or independent hardware tester identified.
  The verified impact is loss of recording on the tested unit. The
  number of affected owners is unknown.
- **4.4 Record:** The submission is a standalone patch. The later dated
  message from the author is a reply reporting descriptor checks. No
  newer patch revision or companion fix surfaced.
- **4.5 Record:** The stable-list archive queries found no matching
  discussion of the DDJ-SZ or its USB ID. That search result carries no
  weight against inclusion.

### Phase 5 — Code semantics

- **5.1 Record:** The changed functions are `ddj_sz_arm_quirk()` and
  `snd_usb_set_format_quirk()`. The other change is a static USB device-
  table entry.
- **5.2 Record:** The sole local call to `snd_usb_set_format_quirk()` is
  in `snd_usb_pcm_prepare()`, when data-endpoint preparation returns a
  positive result. Both playback and capture register that prepare
  callback. The added helper has one caller, the DDJ-SZ switch case.
  [PCM prepare call](/home/sasha/linux-cve/sound/usb/pcm.c:695)
- **5.3 Record:** The new helper uses `snd_usb_ctl_msg()` for control
  transfers on endpoint zero. The existing Pioneer helper selects
  interface 0, altsetting 1, then sends the three-byte sample rate.
  During probe, the fixed-format code registers the streams and resolves
  playback feedback from the secondary input endpoint. The local
  predicate accepts the reported asynchronous `DATA` descriptor.
  [Pioneer format helper](/home/sasha/linux-cve/sound/usb/quirks.c:1801)
  · [Feedback predicate](/home/sasha/linux-cve/sound/usb/implicit.c:206)
- **5.4 Record:** USB probe dispatches the composite quirk to the fixed-
  endpoint handler for each stream. A process with access to the PCM
  device can then reach the new sequence through
  `SNDRV_PCM_IOCTL_PREPARE`, the ALSA prepare callback, and endpoint
  preparation. No administrator privilege check appears in this prepare
  path. [USB probe](/home/sasha/linux-cve/sound/usb/card.c:1058) · [PCM
  ioctl](/home/sasha/linux-cve/sound/core/pcm_native.c:3460)
- **5.5 Record:** Local DJM-750 and DJM-850 entries use the same fixed-
  format mechanism. The DJM-450, DJM-900NXS2, and DJM-V10 already use
  the same Pioneer rate helper with `0x0082`. The additional arming
  sequence is specific to the DDJ-SZ. [Sibling dispatch
  cases](/home/sasha/linux-cve/sound/usb/quirks.c:1904)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `HEAD` is `1a0388846138`, tagged `v7.3.6`, on the
  `stable/linux-7.3.y` tip. The Makefile reports `7.3.6`. Its USB-audio
  table has no DDJ-SZ entry. The generic match requires Audio
  Class/AudioControl, which does not match the reported vendor-specific
  interface. The support gap exists in this checkout. [Local USB match
  table](/home/sasha/linux-cve/sound/usb/card.c:1326)
- **6.2 Record:** `git apply --check --verbose` passed all three hunks
  with line offsets only. I applied the patch to a temporary copy of
  this tree’s USB-audio sources. Both changed translation units
  compiled, and Kbuild linked `snd-usb-audio.o`. The checkout’s
  `.config` disables USB audio, so I explicitly selected the module
  target for this compile check. No source adjustment was needed.
- **6.3 Record:** Local source and path-limited history searches found
  no equivalent ID entry, capture sequence, or DDJ-SZ fix. The shared
  feedback rule supplies only one part of the required behavior.

### Phase 7 — Subsystem context

- **7.1 Record:** ALSA USB audio is an important driver subsystem. This
  change has peripheral scope because the new operations are gated by
  one model’s USB ID.
- **7.2 Record:** The latest 20 local commits under `sound/usb` show
  active maintenance, including device quirks, mixer fixes, and PCM
  fixes. The specific Pioneer helpers reused here date to 2021.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is DDJ-SZ owners using a
  kernel with `CONFIG_SND_USB_AUDIO` built in or loaded as a module.
  [Driver configuration](/home/sasha/linux-cve/sound/usb/Kconfig:13)
- **8.2 Record:** The trigger is ordinary device use: connect the unit
  and prepare a playback or capture stream. The author observed silent
  capture when the streams were configured without arming. No race or
  exceptional system condition is needed.
- **8.3 Record:** **High functional impact for the affected owner.** The
  stock tree lacks PCM support for this interface, and incomplete
  initialization makes an apparently successful recording contain only
  zeros. The evidence establishes a device-function failure. No kernel
  crash or security impact was reported.
- **8.4 Record:** **High benefit to affected users, low regression risk
  to other hardware.** The material risks are confined to this model:
  twelve synchronous control transfers during format setup and possible
  continued silence after a transfer error. Real-audio testing and clean
  local compilation favor inclusion.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the verified device match,
  demonstrated capture failure, real-audio test, maintainer confirmation
  of feedback behavior, existing prerequisites, clean application, and
  successful compilation. Evidence against is the patch size and limited
  handling of transfer failures. Independent hardware testing, the
  purpose of every status read, and the physical mapping of capture
  channels 0–7 remain unverified.
- **9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Hardware-derived sequence,
author-tested playback and microphone capture, maintainer-confirmed
feedback behavior, local compile check. |
| Fixes a real user problem | PASS | The vendor-specific interface lacks
PCM support, and omitting the arming sequence produces silent
recordings. |
| Important issue | PASS | Loss of audio functionality on the affected
hardware qualifies as a hardware quirk under the local rules. |
| Small and contained | FAIL | Scope is confined to one model, but the
diff has 107 additions and 125 lines including standard context. The
documented limit is 100 with context. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9) |
| No new feature or API | PASS | Adds device support within the existing
driver and ALSA PCM API under the hardware-quirk exception. |
| Applies to the local tree | PASS | All hunks apply cleanly, and the
patched driver object builds. |

- **9.3 Record:** The applicable exception is a hardware-specific
  workaround in an existing driver. A USB ID alone would be insufficient
  because the unit also needs fixed PCM descriptors and capture
  initialization.
- **9.4 Record:** The tested restoration of playback and capture for one
  precisely matched device outweighs the size objection for Linux 7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked repository root, Makefile, exact tag, and `HEAD`. Located
the original commit with a path-limited subject search and read its full
body and trailers. |
| 2 | Compared `git show --numstat` with the three diff hunks. Counted
107 additions and 18 context lines in the standard diff. `git diff
--check` passed. |
| 3 | Ran line-limited blame on the adjacent table entries, format
helper, dispatch, and feedback predicate. Used `git merge-base --is-
ancestor` for prerequisites and release boundaries. Reviewed path-
limited file, author, function, and device history and checked
`MAINTAINERS`. |
| 4 | Ran `b4 dig` normally and with `-a`, `-w`, and `-m`. Read all nine
archived messages. Direct web access failed, including HTTP 403 from the
archive HTML endpoint. The mbox interface supplied the thread and
device-search results. An initial archive-client initialization error
and a separate HTTP 503 were recovered through the configured client and
an mbox query. Stable-specific searches returned no match. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
trace USB matching, composite dispatch, fixed stream creation, feedback
selection, PCM ioctl and callback dispatch, endpoint preparation,
control transfers, and sibling device cases. |
| 6 | Checked exact-model and equivalent-fix history at `HEAD`. Dry-ran
the original patch, applied it to temporary sources, compiled `card.o`
and `quirks.o`, and linked `snd-usb-audio.o`. Verified the linked object
contains the DDJ-SZ diagnostic. The checkout’s USB-audio sources
remained clean. |
| 7 | Read sound maintainership, USB-audio Kconfig and Kbuild entries,
and the latest 20 commits under `sound/usb`. |
| 8 | Cross-checked the hardware owner’s observations against the local
call path and transfer-error handling. No DDJ-SZ was attached locally,
so runtime audio behavior is verified by the author’s report only. |
| 9 | Compared the measured diff and test evidence against the checked-
out stable rules, including both the numerical size limit and explicit
recognition of hardware quirks. |

**YES**

 sound/usb/quirks-table.h | 47 +++++++++++++++++++++++++++++++
 sound/usb/quirks.c       | 60 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 107 insertions(+)

diff --git a/sound/usb/quirks-table.h b/sound/usb/quirks-table.h
index 07c9e6098f805..6fa49f87ff39d 100644
--- a/sound/usb/quirks-table.h
+++ b/sound/usb/quirks-table.h
@@ -3541,6 +3541,53 @@ YAMAHA_DEVICE(0x7010, "UB99"),
 		}
 	}
 },
+{
+	/*
+	 * Pioneer DJ DDJ-SZ
+	 * 10 channels playback & 10 channels capture @ 44.1kHz S24LE
+	 */
+	USB_DEVICE_VENDOR_SPEC(0x08e4, 0x0191),
+	QUIRK_DRIVER_INFO {
+		QUIRK_DATA_COMPOSITE {
+			{
+				QUIRK_DATA_AUDIOFORMAT(0) {
+					.formats = SNDRV_PCM_FMTBIT_S24_3LE,
+					.channels = 10,
+					.iface = 0,
+					.altsetting = 1,
+					.altset_idx = 1,
+					.endpoint = 0x01,
+					.ep_attr = USB_ENDPOINT_XFER_ISOC|
+						   USB_ENDPOINT_SYNC_ASYNC,
+					.rates = SNDRV_PCM_RATE_44100,
+					.rate_min = 44100,
+					.rate_max = 44100,
+					.nr_rates = 1,
+					.rate_table = (unsigned int[]) { 44100 }
+				}
+			},
+			{
+				QUIRK_DATA_AUDIOFORMAT(0) {
+					.formats = SNDRV_PCM_FMTBIT_S24_3LE,
+					.channels = 10,
+					.iface = 0,
+					.altsetting = 1,
+					.altset_idx = 1,
+					.endpoint = 0x82,
+					.ep_idx = 1,
+					.ep_attr = USB_ENDPOINT_XFER_ISOC|
+						   USB_ENDPOINT_SYNC_ASYNC,
+					.rates = SNDRV_PCM_RATE_44100,
+					.rate_min = 44100,
+					.rate_max = 44100,
+					.nr_rates = 1,
+					.rate_table = (unsigned int[]) { 44100 }
+				}
+			},
+			QUIRK_COMPOSITE_END
+		}
+	}
+},
 {
 	/*
 	 * Pioneer DJ DJM-750MK2
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 0bfcc9a8b0800..7efb642609b99 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -1799,6 +1799,62 @@ static void set_format_emu_quirk(struct snd_usb_substream *subs,
 	subs->pkt_offset_adj = (emu_samplerate_id >= EMU_QUIRK_SR_176400HZ) ? 4 : 0;
 }
 
+/*
+ * The DDJ-SZ needs a vendor "arm" sequence before its capture path
+ * produces real audio; without it capture runs with no USB or ALSA error
+ * but delivers a hard zero on every channel. The sequence is replicated
+ * byte-for-byte from a USB capture of the Windows driver: each write is
+ * followed by a status read whose content is a fixed value regardless of
+ * what was written, but the read is replicated too, since it is unclear
+ * whether the device requires it to process the preceding write.
+ *
+ * This runs from snd_usb_set_format_quirk(), i.e. on every format setup
+ * rather than once per device. Re-arming is harmless in practice and
+ * keeps the device armed if it is reset behind our back.
+ */
+static void ddj_sz_arm_quirk(struct usb_device *dev)
+{
+	static const struct {
+		u16 value;
+		u16 index;
+		u8 read_len;
+	} cmds[] = {
+		{ 0x0100, 0x8002, 6 },
+		{ 0x0200, 0x8002, 6 },
+		{ 0x0303, 0x8002, 6 },
+		{ 0x0403, 0x8002, 6 },
+		{ 0x050a, 0x8002, 6 },
+		{ 0x0000, 0x8003, 2 },
+	};
+	u8 buf[6];
+	unsigned int i;
+	int err;
+
+	for (i = 0; i < ARRAY_SIZE(cmds); i++) {
+		err = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0), 3,
+				      USB_DIR_OUT | USB_TYPE_VENDOR |
+				      USB_RECIP_DEVICE,
+				      cmds[i].value, cmds[i].index, NULL, 0);
+		if (err < 0)
+			goto err_out;
+
+		err = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0), 0,
+				      USB_DIR_IN | USB_TYPE_VENDOR |
+				      USB_RECIP_DEVICE,
+				      0x0000, cmds[i].index, buf,
+				      cmds[i].read_len);
+		if (err < 0)
+			goto err_out;
+	}
+
+	return;
+
+err_out:
+	dev_warn(&dev->dev,
+		 "DDJ-SZ: arm sequence step %u failed (%d), capture may be silent\n",
+		 i, err);
+}
+
 static int pioneer_djm_set_format_quirk(struct snd_usb_substream *subs,
 					u16 windex)
 {
@@ -1980,6 +2036,10 @@ void snd_usb_set_format_quirk(struct snd_usb_substream *subs,
 	case USB_ID(0x08e4, 0x0163): /* Pioneer DJM-850 */
 		pioneer_djm_set_format_quirk(subs, 0x0086);
 		break;
+	case USB_ID(0x08e4, 0x0191): /* Pioneer DDJ-SZ */
+		ddj_sz_arm_quirk(subs->dev);
+		pioneer_djm_set_format_quirk(subs, 0x0082);
+		break;
 	case USB_ID(0x0dba, 0x5000):
 		mbox3_set_format_quirk(subs, fmt); /* Digidesign Mbox 3 */
 		break;
-- 
2.53.0

