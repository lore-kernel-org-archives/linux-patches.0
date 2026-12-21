Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873762;
	b=qgW03fXo96T15gu6InaVRkx1kazETeuDiqsnGiK4u1zlTFCXxJIbxESqYb1ayO9eYJM4
	 iwt76Y0oB4CO2J1HJEQyaT71vrTdKkIMgXmWX7JRvdu9CNAUz2QiFTuvV8P/dXQ343mG3
	 nnIXY23doJ7lbMNSHjo3UKqJJzRbPengs6/ZkSen7zzFtxCWxHFSbbQoYSz/uncu0unaO
	 C4ce5VJ1EJPxXVuA+t4tTuLOROElEIJaB3ParcD08IJKOloXdnslLe8BKor6BdqSQSyUT
	 4DReXnJs+w2SriVlMDteP9/iId1pOWq3oQxs1ZMG+7O5yUUCpGL7VPWeMO36bEtcVAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873762;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=CO2lJnKfsY67n4SRV1bCvuvzyfaNSvDnb/SgDUMB5mg=;
	b=GxN2UlV050HmQkRBRy3ouzr7d8zNlxKRob0esUrCDtHlcCGODUeunl8Sn9qz7MGEKHWn
	 1T7D6oX1MT/l/zgW6dW2fpxzfpGiHdvS7XI/4NRiWUI6vMH2+Q4kDlUn7mTuRhNUYlrT4
	 xumtzUbW24Agl9HhzAvIcx6LAIYR+XAmSGG3aPpwUMbfbfQPSxMBB540ROT+YY3+nJpo/
	 jkarPqJoP4HPZ0+wHOg/JDGHncOPPoNM+Yj01xhkmOpMtpfBUFZf35M7kqhO944DNk3q4
	 9Z+z0fBhkX61/Uq30SPE+C6ErUEaX/0KFd0SfMcOLjhU7qR4Lad+z+ffxvuSc2/Ikrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/Ygw50p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B6D66081469;
	Mon, 21 Dec 2026 17:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/Ygw50p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4DF01F008B3;
	Mon, 21 Dec 2026 17:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873761;
	bh=CO2lJnKfsY67n4SRV1bCvuvzyfaNSvDnb/SgDUMB5mg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e/Ygw50pk0TIynKRlTI43v8SN0ocLTlbXgGjIUi05AL/RsaFysNkXNUqztBvY8x3m
	 +tiGuKyy+zJFs+HNTk1StgiQ+5EWnucydDB2mAZP+1VxifpnNNB8tQC4xS5ZEod6aE
	 9U2Txlm9oJvt3Bdpneab/oP0wMsTY/dw7kOmhJeBta61cB694Bv6oNosbGvepjteRg
	 XqlGuqFct3LtMfoqDN1CFQP30FwAvlUZ4EBNcqhf+HPmCSVl4kx46RQURKbwzYtpwO
	 9oNJaJtozCVL/7vJp3eknDQArOf1lOBb8J7wMePgNtvzU+AteEFU9o20hOBDwxsp2b
	 +zmZMAFDZ/KLQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Dimitri Wegner <d@zerovolt.org>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: Add feedback snap quirk for Mayflower ARC AMP
Date: Mon, 21 Dec 2026 11:53:43 -0500
Message-ID: <20261221171316.1184659-308-sashal@kernel.org>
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

From: Dimitri Wegner <d@zerovolt.org>

[ Upstream commit 0572664718e2e0fd5270b60d1f706daa3261c5b9 ]

The Mayflower ARC AMP DAC (USB ID 0493:4170, MAG Technology front-end)
at times gets stuck reporting feedback of nominal+1 sample/frame (97
instead of 96 at 96 kHz) and does not recover. The driver follows this
feedback, and audible pops occur every 1-2s until the stream is
restarted.

Add a quirk for this device that ignores feedback values more than
1/128 (~0.8%) away from nominal and uses the nominal rate instead.
Normal feedback corrections are far smaller than that and pass
through unchanged. Other devices are not affected.

Signed-off-by: Dimitri Wegner <d@zerovolt.org>
Link: https://patch.msgid.link/20261009-mayflower-fb-v1-1-a84e82e05ac9@zerovolt.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `0572664718e2` to the checked-out **Linux
v7.3.6** tree (`1a0388846138`). The Mayflower ARC AMP can sustain
audible pops every 1–2 seconds until playback restarts. The author
tested the quirk on the affected DAC for about ten weeks at 96 kHz. The
pops stopped, and all roughly 680 corrections matched the reported fault
exactly. The patch applies unchanged to v7.3.6, and both modified C
files compiled against this checkout. [Original submission and hardware
test results](https://patch.msgid.link/20261009-mayflower-
fb-v1-1-a84e82e05ac9@zerovolt.org)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ALSA: usb-audio`. Action **Add**. The change
adds a device-specific workaround for incorrect playback feedback. |
| 1.2 Tags | `Signed-off-by: Dimitri Wegner <d@zerovolt.org>`, `Link:`
to the October 9 submission, and `Signed-off-by: Takashi Iwai
<tiwai@suse.de>`. These are the complete trailers. The hardware test
appears below the submission’s sign-off. [Link
trailer](https://patch.msgid.link/20261009-mayflower-
fb-v1-1-a84e82e05ac9@zerovolt.org) |
| 1.3 Body | The DAC, USB ID `0493:4170`, intermittently reports 97
samples per frame at 96 kHz, where nominal is 96. The driver follows the
persistent feedback and playback pops every 1–2 seconds until restarted.
The commit body specifies neither an affected kernel release nor a
crash. |
| 1.4 Hidden fix | The subject says “Add,” but the body documents a
playback defect, its audible symptom, and the recovery previously
required. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | `sound/usb/card.h` **+1**, `sound/usb/endpoint.c`
**+16**, `sound/usb/quirks.c` **+10**. Total **27 insertions, 0
deletions** across one internal structure and two functions in the same
driver. |
| 2.2 Hunk behavior | `struct snd_usb_endpoint` gains one flag,
initially clear because endpoint allocation is zeroed.
`snd_usb_endpoint_start_quirk()` sets it for USB ID `0493:4170` on a
sync endpoint. `snd_usb_handle_sync_urb()` checks the **sender’s** flag
after feedback-format normalization. When feedback falls outside nominal
±1/128, it issues a rate-limited warning and substitutes nominal before
the existing range check and locked `freqm` update. |
| 2.3 Mechanism | The generic check accepts feedback from nominal minus
1/8 through `freqmax`. That maximum starts at 150% of nominal and can be
reduced by packet capacity. The new device-specific window at nominal 96
is **95.25 through 96.75 inclusive**. It therefore corrects 97 to 96
while preserving small clock corrections, including values exactly at
either boundary. |
| 2.4 Quality and risk | The flag is set before feedback URBs are
submitted, and the handler reads it from the endpoint that received the
feedback. One concrete behavioral risk is that a large excursion on this
DAC can now be replaced with nominal where the old code would have
retried feedback-format detection. The reported hardware test saw only
the specific 97-for-96 fault. [Endpoint startup and feedback
handling](/home/sasha/linux-cve/sound/usb/endpoint.c:1572) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | The current endpoint implementation dates to
`8fdff6a319e7`, present by v3.5-rc1. Tracing through the earlier file
move identified `89e1e66d6be8`, present by v2.6.37-rc1, as introducing
the generic acceptance expression. This dates the driver behavior. The
first release on which someone experienced the Mayflower fault is
unknown. |
| 3.2 Fixes target | No `Fixes:` trailer. The historical commits above
came from blame and direct diff inspection. |
| 3.3 File history | Recent local changes include `76a986c980bb` for
**implicit** feedback packet counts and `dbd9d1cbf970` for playback list
handling. Neither supplies the explicit-feedback correction. The
candidate is a standalone patch. |
| 3.4 Author | The `sound/usb/` author search found no Dimitri Wegner
commit in local HEAD and only this patch through the candidate. Wegner
supplied the device test. The local `MAINTAINERS` file lists signatory
Takashi Iwai and original recipient Jaroslav Kysela as SOUND
maintainers. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:25610)
|
| 3.5 Prerequisites | The local tree provides the endpoint-start hook,
sender argument, normalized feedback, warning primitive, and locked rate
update. The clean application and object builds verified that no
prerequisite patch is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID. It
found one revision, v1, dated October 9, 2026. Iwai acknowledged warning
frequency as a consideration and applied the patch to `for-next`. The
recovered thread contains no objection, requested revision, or stable
nomination. [Maintainer reply](https://lore.kernel.org/linux-
sound/87mrsn3szh.wl-tiwai@suse.de/) |
| 4.2 Recipients | `b4 dig -w` identified Wegner, Kysela, Iwai, `linux-
sound@vger.kernel.org`, and `linux-kernel@vger.kernel.org`. Iwai
replied. There is no formal `Reviewed-by:` trailer. |
| 4.3 Bug report and testing | One firsthand report was found. Wegner
tested the DAC at 96 kHz for about ten weeks on kernels 7.1 and 7.2.
Across roughly 680 quirk activations, feedback was always `0x61.0000`
against nominal `0x60.0000`. The pops ceased. [Author’s test
report](https://patch.msgid.link/20261009-mayflower-
fb-v1-1-a84e82e05ac9@zerovolt.org) |
| 4.4 Series | The archive contained the single patch and Iwai’s reply.
Searches by subject, author, and USB ID identified no companion patch or
later revision. |
| 4.5 Stable discussion | The stable archive returned no hits for the
USB ID. Its six “Mayflower” hits were unrelated messages. No device-
specific stable objection or nomination was found. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified functions | `snd_usb_endpoint_start_quirk()` and
`snd_usb_handle_sync_urb()`. |
| 5.2 Callers | `snd_usb_endpoint_start()` calls the quirk hook before
submitting URBs. On incoming URB completion, `snd_complete_urb()` calls
`retire_inbound_urb()`, which passes the playback sink and the receiving
endpoint as separate arguments to `snd_usb_handle_sync_urb()`.
[Startup](/home/sasha/linux-cve/sound/usb/endpoint.c:1600) · [Sender and
sink arguments](/home/sasha/linux-cve/sound/usb/endpoint.c:269) |
| 5.3 Callees and consumers | The startup addition compares the USB ID
and endpoint type and sets the flag. The handler addition calls
`dev_warn_ratelimited()` and substitutes `f`. During playback,
`prepare_playback_urb()` calls `snd_usb_endpoint_next_packet_size()`,
whose synchronized path uses `freqm` to calculate the outgoing frame
count. [PCM packet preparation](/home/sasha/linux-
cve/sound/usb/pcm.c:1567) · [Frame calculation](/home/sasha/linux-
cve/sound/usb/endpoint.c:163) |
| 5.4 Reachability | An application with access to the ALSA playback PCM
can reach the path through ordinary playback. PCM prepare or trigger
starts the endpoints, depending on low-latency mode. The device supplies
the faulty feedback. [PCM operations](/home/sasha/linux-
cve/sound/usb/pcm.c:1807) |
| 5.5 Similar patterns | The adjacent TEAC UD-H01 and T+A DAC8 quirk
also marks a feedback endpoint and corrects its reports in the same
handler. Its arithmetic and USB IDs differ. Explicit feedback endpoints
are registered as `SND_USB_ENDPOINT_TYPE_SYNC`. [Existing
quirks](/home/sasha/linux-cve/sound/usb/quirks.c:1963) · [Endpoint
registration](/home/sasha/linux-cve/sound/usb/stream.c:1243) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` and the Makefile identify
**v7.3.6**. The local feedback handler contains the generic acceptance
check and assigns accepted feedback to `freqm`. The local USB-audio
sources contain no Mayflower match or snap flag. [Local acceptance
check](/home/sasha/linux-cve/sound/usb/endpoint.c:1911) |
| 6.2 Application | `git apply --check --verbose` accepted all three
hunks. The `quirks.c` hunk moved by 211 lines with matching context.
Applying it to temporary copies with fuzz disabled also succeeded. Both
patched driver objects compiled. No source adjustment was required. |
| 6.3 Equivalent fixes | Searches by device name, ID, flag, and
feedback-related commit subjects found no equivalent local fix. The
existing Tenor and implicit-feedback fixes address different paths or
devices. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, ALSA USB-audio playback. The behavior
change is confined to the matched hardware’s synchronization endpoint. |
| 7.2 Activity | The latest 20 local `sound/usb/` commits include device
quirks, mixer fixes, and URB fixes. The subsystem is active, while blame
establishes that this acceptance check is longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of the Mayflower ARC AMP with USB ID
`0493:4170` and `CONFIG_SND_USB_AUDIO` enabled. That option is disabled
in the workspace’s current `.config`. The verdict concerns the v7.3.6
source tree, which ships the driver. |
| 8.2 Trigger | Normal playback at 96 kHz on the affected DAC. Onset was
intermittent. Once feedback stuck, the audible defect persisted until
stream restart. Ordinary PCM access suffices to encounter it, but the
report gives no way to force the firmware into that state. |
| 8.3 Severity | **MEDIUM**. Repeated, audible disruption of the
device’s primary function, with stream restart required to recover. |
| 8.4 Balance | **High benefit for affected users, low backport risk.**
The hardware test directly supports the correction. The main residual
concerns are rate-limited warnings during persistent bad feedback and
how this DAC behaves at sample rates outside the reported test. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | In favor are a firsthand persistent defect, a measured
feedback signature, sustained testing on the device, narrow matching,
and clean local application and compilation. The evidence is limited to
one reporter and one tested sample rate. Physical playback on v7.3.6 was
not independently verified. |
| 9.2 Stable rules | All six requested criteria pass, as detailed below.
The checked-out rules explicitly recognize hardware quirks. [Stable
kernel rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| 9.3 Exception | **Hardware workaround for an existing driver.** |
| 9.4 Decision | Backport `0572664718e2` unchanged to the checked-out
tree. |

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** — the measured 97 maps to
96, exact boundaries pass through, and the author verified the audible
result on hardware. |
| 2. Real user-visible bug | **PASS** — repeated pops during playback
until restart. |
| 3. Important issue | **PASS** — a documented hardware defect
persistently disrupts audio output. |
| 4. Small and contained | **PASS** — 27 added lines in one driver, 60
lines in the standard Git patch including context and headers. |
| 5. No new feature or public API | **PASS** — one private endpoint flag
and a device-specific feedback correction. |
| 6. Applies to this tree | **PASS** — exact patch dry-run, zero-fuzz
application to temporary copies, and successful compilation of both
affected objects. |

### Verification

- **Phase 1.** Checked the repository root, `git describe HEAD`,
  Makefile version, upstream commit object, author, subject, body, and
  trailers. The initial sandbox launch failed because `/tmp` had
  exhausted its inodes. The repeated checks succeeded.
- **Phase 2.** Inspected `git show --numstat --patch`, endpoint
  allocation, feedback normalization, packet-capacity limits, and locked
  `freqm` assignment. Compiled the candidate’s extracted snap logic and
  ran nine assertions covering the reported fault, nominal, both
  inclusive boundaries, values immediately inside and outside the
  window, and a sender with the flag clear. All passed.
- **Phase 3.** Used line-limited blame on all three files, followed the
  predecessor into `urb.c`, inspected its introducing diff, and checked
  release ancestry with `git merge-base --is-ancestor`. Path-limited
  file, function, and author histories and `MAINTAINERS` supplied the
  history and ownership findings.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m` and read both
  messages in the matched mbox. Direct web fetches could not retrieve
  lore. Initial `lei` searches also hit the `/tmp` inode limit.
  Repeating them with workspace scratch storage and single-term control
  queries recovered the submission and verified the stable-list search
  results.
- **Phase 5.** Used `git grep` and direct source inspection to trace PCM
  operations, endpoint registration and startup, incoming URB
  completion, the sender/sink arguments, and outgoing packet-size
  calculation. Checked the neighboring device quirks and the rate-
  limited warning definition.
- **Phase 6.** Checked candidate ancestry, searched local sources and
  file history for an equivalent correction, and ran the patch dry-run.
  Applied the exact diff to temporary copies and built `endpoint.o` and
  `quirks.o` with Kbuild against the configured v7.3.6 headers. The
  tracked source files remained clean.
- **Phase 7.** Inspected the SOUND maintainer entry, USB-audio Kconfig
  and Makefile, and the latest 20 local subsystem commits.
- **Phase 8.** Cross-checked the author’s frequency and symptom
  measurements against the device match, Q16.16 calculation, PCM call
  path, and local configuration. Playback on physical v7.3.6 hardware
  and behavior at other sample rates remain unverified.
- **Phase 9.** Read the checkout’s `Documentation/process/stable-kernel-
  rules.rst`, confirmed the candidate is in upstream history, and
  checked its standard patch size against the local rules.

**YES**

 sound/usb/card.h     |  1 +
 sound/usb/endpoint.c | 16 ++++++++++++++++
 sound/usb/quirks.c   | 10 ++++++++++
 3 files changed, 27 insertions(+)

diff --git a/sound/usb/card.h b/sound/usb/card.h
index 8299ac241c603..f956bcf00f77b 100644
--- a/sound/usb/card.h
+++ b/sound/usb/card.h
@@ -123,6 +123,7 @@ struct snd_usb_endpoint {
 	unsigned int syncmaxsize;	/* sync endpoint packet size */
 	unsigned int fill_max:1;	/* fill max packet size always */
 	unsigned int tenor_fb_quirk:1;	/* corrupted feedback data */
+	unsigned int snap_fb_quirk:1;	/* ignore implausible feedback */
 	unsigned int datainterval;      /* log_2 of data packet interval */
 	unsigned int syncinterval;	/* P for adaptive mode, 0 otherwise */
 	unsigned char silence_value;
diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index cbd3367d7fc8f..2b2da0d6e674b 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1911,6 +1911,22 @@ static void snd_usb_handle_sync_urb(struct snd_usb_endpoint *ep,
 	else
 		f >>= -ep->freqshift;
 
+	if (unlikely(sender->snap_fb_quirk) &&
+	    (f < ep->freqn - ep->freqn / 128 ||
+	     f > ep->freqn + ep->freqn / 128)) {
+		/*
+		 * Feedback deviates from nominal far beyond what real
+		 * clock differences can explain.  This firmware can get
+		 * stuck at nominal+1 sample per frame, causing audible
+		 * pops.  Trust the nominal rate instead.
+		 */
+		dev_warn_ratelimited(&ep->chip->dev->dev,
+				     "EP 0x%x: ignoring implausible feedback 0x%x.%04x (nominal 0x%x.%04x)\n",
+				     ep->ep_num, f >> 16, f & 0xffff,
+				     ep->freqn >> 16, ep->freqn & 0xffff);
+		f = ep->freqn;
+	}
+
 	if (likely(f >= ep->freqn - ep->freqn / 8 && f <= ep->freqmax)) {
 		/*
 		 * If the frequency looks valid, set it.
diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 7aaf026b66d17..c9657a4a9fd9e 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2121,6 +2121,16 @@ void snd_usb_endpoint_start_quirk(struct snd_usb_endpoint *ep)
 	     ep->chip->usb_id == USB_ID(0x1852, 0x5034)) && /* T+A Dac8 */
 	    ep->syncmaxsize == 4)
 		ep->tenor_fb_quirk = 1;
+
+	/*
+	 * Mayflower ARC AMP DAC (MAG Technology USB front-end): the
+	 * feedback can get stuck at nominal+1 sample per frame, causing
+	 * pops every 1-2 sec until stream restart.  Snap implausible
+	 * feedback to nominal.
+	 */
+	if (ep->chip->usb_id == USB_ID(0x0493, 0x4170) &&
+	    ep->type == SND_USB_ENDPOINT_TYPE_SYNC)
+		ep->snap_fb_quirk = 1;
 }
 
 /* quirk applied after snd_usb_ctl_msg(); not applied during boot quirks */
-- 
2.53.0

