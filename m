Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874046;
	b=3V55ZSlVYanSpNINI+2Mja+im7hv0AOYMDdDI01dqqjAuoUTSRr9kIkX8AO/rMX/n3BF
	 aLgCwUByUyUH2Vu1VeyHBR/frJRQhQ3mBAN6UuNYAn9+m/4dQQpvrIQUdQqn/09OZxGV3
	 KK/1Lj+M+9/JI0r5F94tVxuiIUoiGU7vXvk8negoaUkQI5K9C1PGRAU3xV2XIMA+DK1Hr
	 bK09SfxOmNjVcb3acPC7/3sYo1gsURMJmP7EzdzHfvy821N30eWOR/V9aaqG+pwgIYgr9
	 DuN+/kkBBOsoYULoW2N01tfwkv6nrR5tJmJjRPsN68Bk7Vfd9NlSWpjrWlsf/sEoMzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IGRRgNOhWa/LVjxttSsmlz2oc/qm+LSzIO0T3/gs3UY=;
	b=VxwrH+5t/b/Y9Psmv0IK0C5IwB5WmVz76vvyFv1ZX70St5j3lbHEjJSA11jU7LS90kEh
	 IjvCK/iuR2LzFpDahRVO0wRn5RSsoIqrK0vB8MIsQy3WrFtQ1wn8V6IxIegQlBv1obRYL
	 rVW10G5B1o0uYwwTr+06IO9bLd+bSFLhZZM2TVxGB8cgC3H3oqDIk6tAwJkzUSfHxc3SW
	 0oH1wuN8RaL6neDZ6jIzQHrMFbbpNl52/ZYZPUxHEDMDVGv1+LDTmwnGdv7IEG+3qW0xm
	 jjd5bst5rpLkj+t+LARkv5h6QDiY5++YFwnIMthGlafMQPMnp4xf4OdBtEVMx0Rx7HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Js6/map6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D1860DBD76;
	Mon, 21 Dec 2026 17:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Js6/map6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A28B81F000DD;
	Mon, 21 Dec 2026 17:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874046;
	bh=IGRRgNOhWa/LVjxttSsmlz2oc/qm+LSzIO0T3/gs3UY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Js6/map6yh1ihj3hdosah6Udl01g1Sa3nKRaAetMSQwMR75kJLWDtRZy68wbCx+6u
	 +SU+E2l5bVSb9A4HmY48Vyhz42AlfXD4pE6bo8prLsDbrluRT1W4bSZK91AmKnRS3V
	 Gztwsc7yCPyc5orN+8KzutKvwNv0IAKIPMbL1c05OirT1Z0SzdcxWJ5CpfBRSavkBv
	 pTPWChIhTxi0bjWZZDk0A0PwQ9YtA6xpGlBL6qUgc/7NYXxV7oUA1C5eTj0Ne2L0IU
	 CYmN4wNWAbCiQqTyexvfsTnmUtS9ZAY6h1PCS3ZnRmko3yhofx1XWfVMxboHlL6syy
	 wNLWuScuPYXXA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stjepan Poljak <stjepan.poljak@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	clemens@ladisch.de,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: don't resubmit MIDI URBs at once on -EPIPE
Date: Mon, 21 Dec 2026 11:56:05 -0500
Message-ID: <20261221171316.1184659-450-sashal@kernel.org>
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

From: Stjepan Poljak <stjepan.poljak@gmail.com>

[ Upstream commit 316768d7e3fd77855ccf460918152d0f4ca21e45 ]

When a USB MIDI device answers with a stall, as a bus-powered keyboard
does while it is being switched off, snd_usbmidi_urb_error() falls
through to the default case: it logs "urb status -32" and returns 0, so
the completion handler resubmits the URB at once. That fails the same
way, so the URBs loop, logging every failure, until the disconnect is
processed.

On a Raspberry Pi 3B+ with a keyboard behind the onboard hub, that
disconnect is never processed. Printing to the framebuffer and serial
consoles holds the loop to about 250 messages a second, and all
interrupts are handled on CPU 0, so the hub's port change isn't handled:
the keyboard stays silent until it is replugged. With loglevel=3, the
same kernel processes the disconnect 0.04-0.24 s after the first error
and the keyboard works again.

Treat -EPIPE like the other errors seen while a device goes away: retry
from the error timer after ERROR_DELAY_JIFFIES, without a message. An
endpoint that is really halted wasn't cleared before either; it is now
retried every 100 ms instead of continuously.

Tested on the Raspberry Pi 3B+ (rpi-6.12.y, dwc_otg) with the default
console settings: after each off/on the disconnect is processed, the
keyboard re-enumerates and plays, and nothing is logged for the stall.

Assisted-by: LLM
Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>
Link: https://patch.msgid.link/20261029165701.2004391-1-stjepan.poljak@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `316768d7e3fd` to the checked-out Linux v7.3.6 tree.**
Its USB MIDI driver logs every stalled input transfer and immediately
resubmits it. On the reported hardware, that loop prevented disconnect
processing and left the keyboard silent until someone replugged it. The
patch routes one completion status through the driver’s existing retry
timer. It applies cleanly, and the author verified that the keyboard
recovered with the default console settings. [Hardware report and
patch](https://lore.kernel.org/linux-
sound/20261029165701.2004391-1-stjepan.poljak@gmail.com/)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `ALSA: usb-audio`. The action is
  “don't resubmit.” A path-limited subject search on `origin/master`
  identified `316768d7e3fd77855ccf460918152d0f4ca21e45`. Its intent is
  to defer USB MIDI retries after an endpoint stall.
- **1.2 Record:** `git show` yielded four trailers, in order: `Assisted-
  by: LLM`, `Signed-off-by: Stjepan Poljak <stjepan.poljak@gmail.com>`,
  `Link: https://patch.msgid.link/20261029165701.2004391-1-
  stjepan.poljak@gmail.com`, and `Signed-off-by: Takashi Iwai
  <tiwai@suse.de>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
  `Reviewed-by`, `Acked-by`, or `Cc` trailers. Poljak documented his own
  hardware test in the body. [Upstream commit](https://linux.googlesourc
  e.com/linux/kernel/git/torvalds/linux/%2B/316768d7e3fd77855ccf46091815
  2d0f4ca21e45)
- **1.3 Record:** Poljak reported about 250 messages per second when a
  bus-powered keyboard stalled during power-off on a Raspberry Pi 3B+
  with `dwc_otg`, framebuffer and serial consoles, and interrupts on CPU
  0. The keyboard stayed silent after power-on. With `loglevel=3`, the
  unpatched kernel processed disconnect within 0.04–0.24 seconds of the
  first error. With the patch and default logging, the keyboard re-
  enumerated and played after each tested cycle. The reported test
  kernel was `rpi-6.12.y`. [Original
  submission](https://lore.kernel.org/linux-
  sound/20261029165701.2004391-1-stjepan.poljak@gmail.com/)
- **1.4 Record:** This is an explicit functional fix. The before-and-
  after observation concerns whether the instrument works after power
  cycling. The log flood explains how the failure arose.

### Phase 2 — Diff and control flow

- **2.1 Record:** `git show --numstat --patch` identified one hunk in
  `snd_usbmidi_urb_error()` in `sound/usb/midi.c`, **+2/−1**. One line
  adds `case -EPIPE`; the other edit updates the adjacent comment.
  [Local error classifier](/home/sasha/linux-cve/sound/usb/midi.c:188)
- **2.2 Record:** Before the patch, `-EPIPE` reaches `dev_err()` and
  returns `0`. The input completion handler then immediately submits the
  URB again. The output completion handler calls
  `snd_usbmidi_do_output()`, which submits only if there is data. After
  the patch, `-EPIPE` returns `-EIO` without that diagnostic. Both
  callbacks arm `error_timer` and return. Input also sets
  `error_resubmit`. [Input completion](/home/sasha/linux-
  cve/sound/usb/midi.c:240) · [Output completion](/home/sasha/linux-
  cve/sound/usb/midi.c:264)
- **2.3 Record:** The bug is incorrect classification of a USB
  **completion** status. The local USB documentation defines completion
  `-EPIPE` as an endpoint stall. The driver already delays retries for
  `-EPROTO`, `-ETIME`, and `-EILSEQ` by `HZ / 10`, nominally 100 ms, to
  give the hub time to process disconnect. [USB status
  definitions](/home/sasha/linux-cve/Documentation/driver-api/usb/error-
  codes.rst:136) · [Retry interval and rationale](/home/sasha/linux-
  cve/sound/usb/midi.c:67)
- **2.4 Record:** The change is narrowly scoped. I compiled the exact
  helper extracted from the local file before and after applying the
  patch to a temporary copy, with logging replaced by a counter. All
  nine status-and-log checks passed for each version. Only `-EPIPE`
  changed classification. The trade-off is a delayed retry and loss of
  the per-stall diagnostic. A persistently halted endpoint can still
  require halt clearing.

### Phase 3 — Git history and prerequisites

- **3.1 Record:** `git blame -L 188,205` traces the delayed-error switch
  and default return to `c88469704d637`. Ancestry checks place that
  change after v2.6.13 and in v2.6.14-rc1. Inspecting the initial Git
  snapshot, `1da177e4c3f4` (v2.6.12-rc2), showed that `-EPIPE` already
  reached log-and-continue there and that the input completion could
  resubmit. The behavior therefore predates the timer. Its exact pre-Git
  introduction is unverified.
- **3.2 Record:** There is no `Fixes:` target. I inspected
  `c88469704d637` directly and verified it is an ancestor of local
  `HEAD`. It introduced throttling for other unplug-related errors while
  leaving stalls on the immediate path.
- **3.3 Record:** The last 20 local changes to `midi.c` include Roland
  input/control changes and earlier timer teardown fixes.
  `0718a78f6a9f0` and `9f2c0ac1423d5` address timer lifetime. Neither
  changes stall classification. The upstream file history and submission
  identify this candidate as a standalone patch.
- **3.4 Record:** Path-limited author searches under `sound/usb/` found
  this candidate on `origin/master` and no Poljak commits on local
  `HEAD`. The local `MAINTAINERS` file lists Takashi Iwai and Jaroslav
  Kysela for sound. Poljak authored and tested the change, and Iwai
  signed it off. [Sound maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25610)
- **3.5 Record:** I checked path-limited history for the helper name,
  resubmission, and stalls, then inspected the timer and both callers.
  All required code exists locally. The patch needs no companion change.

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig -c 316768d7e3fd` matched the October 29
  submission by patch ID. `b4 dig -a` found one revision under the final
  subject. Reading the thread saved by `b4 dig -m` established that Iwai
  endorsed the revised approach on October 31. The final thread contains
  no objection or explicit stable nomination. [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/10/31/873)
- **4.2 Record:** `b4 dig -w` and the message headers identify Iwai and
  Kysela as direct recipients, with Clemens Ladisch, `linux-sound`, and
  `linux-kernel` copied. Iwai’s reply establishes his assessment.
  Recipient status alone gives no evidence that the others reviewed it.
- **4.3 Record:** The linked submission is the firsthand bug report. The
  earlier thread identifies the keyboard as a Nektar Impact LX49+ behind
  the Pi’s onboard hub. Poljak also reported that mainline `dwc2`
  processed disconnect on his setup. The persistent keyboard failure is
  verified as an author observation on downstream `dwc_otg`; its
  prevalence on other controllers is unverified. [Initial hardware
  report](https://lore.kernel.org/linux-
  sound/20261026125751.1700779-1-stjepan.poljak@gmail.com/) · [Final
  report](https://lore.kernel.org/linux-
  sound/20261029165701.2004391-1-stjepan.poljak@gmail.com/)
- **4.4 Record:** Following the links below the patch description and
  fetching both earlier threads with `b4 mbox` recovered a v1 and v2
  under a different subject. They proposed resetting the USB device.
  Iwai questioned doing that in the audio driver, and Poljak withdrew
  the proposal after tracing the retry loop. Neither reset patch is a
  prerequisite. [Author’s withdrawal](https://lists.openwall.net/linux-
  kernel/2026/10/29/2162)
- **4.5 Record:** Direct web access to lore failed, and direct stable-
  list HTTP searches returned 403 on retry. The `b4` mailbox retrievals
  succeeded. Targeted `liblore` stable-list searches for both subjects
  and the helper/author combination returned no matches (404). A control
  query on the same stable archive returned seven messages. I found no
  stable-specific nomination or objection in those searches.

### Phase 5 — Callers, callees, and reachability

- **5.1 Record:** The diff modifies only `snd_usbmidi_urb_error()`.
  Semcode was unavailable, so I used `git grep` and read the local
  functions.
- **5.2 Record:** The helper has exactly two direct callers,
  `snd_usbmidi_in_urb_complete()` and `snd_usbmidi_out_urb_complete()`.
  Endpoint setup installs them for both bulk and interrupt URBs. USB
  core sets `urb->status` before invoking the completion callback.
  [Input registration](/home/sasha/linux-cve/sound/usb/midi.c:1368) ·
  [Output registration](/home/sasha/linux-cve/sound/usb/midi.c:1480) ·
  [USB giveback](/home/sasha/linux-cve/drivers/usb/core/hcd.c:1650)
- **5.3 Record:** The classifier’s only call is its default diagnostic.
  Its callers select the recovery action. The timer checks
  `disconnected`, skips input URBs already in use, resubmits eligible
  input URBs, and services pending output. Disconnect sets the flag
  under lock and synchronously shuts down the timer before killing URBs.
  [Error timer](/home/sasha/linux-cve/sound/usb/midi.c:335) ·
  [Disconnect](/home/sasha/linux-cve/sound/usb/midi.c:1546)
- **5.4 Record:** Opening a raw MIDI input reaches `open_substream()`,
  the USB MIDI `.open` callback, `substream_open()`, and
  `snd_usbmidi_input_start_ep()`, which submits the input URBs. The
  local DWC2 host driver can complete stalled bulk or interrupt
  transfers with `-EPIPE`. This establishes reachability through normal
  MIDI use on this tree. [Raw MIDI open](/home/sasha/linux-
  cve/sound/core/rawmidi.c:348) · [Input submission](/home/sasha/linux-
  cve/sound/usb/midi.c:2451) · [DWC2 stall handling](/home/sasha/linux-
  cve/drivers/usb/dwc2/hcd_intr.c:1117)
- **5.5 Record:** Searching `sound/usb/` found the directly comparable
  handling in the same switch: three other errors already use the timer.
  The `-EPIPE` cases found in `endpoint.c` and `misc/ua101.c` translate
  errors into text. Neither supplies an alternative fix for this MIDI
  completion path.

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe --exact-match HEAD` returned
  **`v7.3.6`**, at `1a0388846138`. The Makefile reports `7.3.6`. The
  local switch contains the log-and-continue path, and the relevant file
  has no working-tree edits. [Kernel version](/home/sasha/linux-
  cve/Makefile:2) · [Local switch](/home/sasha/linux-
  cve/sound/usb/midi.c:188)
- **6.2 Record:** `git apply --check --verbose` passed for the upstream
  diff. Comparing the candidate’s parent to local `HEAD` showed only one
  difference in the entire file, in the unrelated
  `snd_usbmidi_input_trigger()` bit update. Backport difficulty is
  **clean apply**.
- **6.3 Record:** The local history includes `66139a48cee15` and
  `9b7e5208a941e`, which protect recovery from resubmitting pending URBs
  and from racing stream operations. Reading the current switch confirms
  that neither handles `-EPIPE`. I found no equivalent local fix.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT, driver-specific.** `sound/usb/midi.c`
  builds into `snd-usbmidi-lib`, used by `CONFIG_SND_USB_AUDIO` and the
  UA101, USX2Y, and US122L configurations. The affected population is
  users of MIDI endpoints handled by this library. [Build
  rules](/home/sasha/linux-cve/sound/usb/Makefile:29)
- **7.2 Record:** `git log -20 HEAD -- sound/usb/` shows active
  maintenance, including endpoint, mixer, locking, and hardware fixes.
  The history of this particular error path extends back to the initial
  Git snapshot.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure requires a device using this MIDI transfer
  path. The hardware report establishes loss of keyboard input on one
  setup. It does not establish a failure rate across USB MIDI devices.
- **8.2 Record:** The observed trigger was switching off a keyboard with
  input URBs active. A user with raw MIDI device access can start those
  transfers. The evidence establishes a device-generated stall; an
  unprivileged software-only trigger is unverified.
- **8.3 Record:** **HIGH for the affected device.** The instrument
  remained unusable across an off/on cycle until physical replug, while
  the kernel repeatedly logged transfer failures. The report establishes
  loss of device service. It does not report a kernel panic, data
  corruption, or system-wide lockup.
- **8.4 Record:** **High benefit on affected setups, low regression
  risk.** The change removes an unbounded immediate retry from the
  stalled-input callback and restored automatic recovery in the hardware
  test. A transient stall can now delay the next timer-driven attempt by
  roughly 100 ms, and a persistent stall loses its repeated diagnostic.
  Successful transfers bypass the modified branch.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for backporting is the firsthand loss of
  device service, successful hardware retest, maintainer endorsement,
  verified local call path, and clean application. The principal
  limitation is that the hardware test used the downstream Pi kernel. I
  verified the local status dispatch before and after the patch, but did
  not build or boot a patched v7.3.6 kernel or reproduce the hardware
  failure locally.
- **9.2 Record:** I checked the requested criteria against the local
  stable rules and verified the candidate is in upstream
  `origin/master`. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:6)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Both callbacks implement
  delayed recovery for `-EIO`. Author hardware retest and local
  classifier checks passed. |
  | Fixes a real user-visible bug | PASS | Keyboard input failed after
  power cycling and recovered with the patch. |
  | Important issue | PASS | Persistent loss of instrument input
  requiring physical intervention. |
  | Small and contained | PASS | One function, one added case, one
  edited comment, +2/−1. |
  | No new feature or API | PASS | Reuses the existing classifier
  result, timer, and callbacks. |
  | Applies to the local tree | PASS | The unmodified upstream diff
  passed `git apply --check` on v7.3.6. |

- **9.3 Record:** No exception is needed. This qualifies as a normal
  driver bug fix.
- **9.4 Record:** The local driver has the faulty retry behavior and the
  recovery machinery needed to correct it. The demonstrated benefit and
  narrow change justify backporting to v7.3.6.

**YES**

 sound/usb/midi.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/usb/midi.c b/sound/usb/midi.c
index 1099e5b814113..032214a154544 100644
--- a/sound/usb/midi.c
+++ b/sound/usb/midi.c
@@ -194,10 +194,11 @@ static int snd_usbmidi_urb_error(const struct urb *urb)
 	case -ESHUTDOWN:
 	case -ENODEV:
 		return -ENODEV;
-	/* errors that might occur during unplugging */
+	/* errors that might occur during unplugging or switching off */
 	case -EPROTO:
 	case -ETIME:
 	case -EILSEQ:
+	case -EPIPE:
 		return -EIO;
 	default:
 		dev_err(&urb->dev->dev, "urb status %d\n", urb->status);
-- 
2.53.0

