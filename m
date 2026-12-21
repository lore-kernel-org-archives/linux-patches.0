Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874894;
	b=cmOVDDthqrqVJeT72MSPbnlOKFp0lx0vwZvWL7Qx+kflTCjk2UWs9kwwMF8vbSi/65hC
	 ncK+hb3qvdjPgUh7tpXYUa0YQQ2SKsJ6R4ufRZI/InmNOM3uyLk9vR2LvzdbTxUhyZSw4
	 Zl/YnfN0I1iJLy/Xa+ThTKjFeLBKUbnqJ5VqIg5yl1KyR4BKjUP7XQsbSipTYCWA5k5LJ
	 +AhmP3CmOdK7YNjRrPFD5y06b/xLkGBpf41dKWniRyODIQfJDsgKkV59zaIoj+42KpyL9
	 lGs6GLHyKUBkQGTq+TVSqxqnj6FWvK4zYz0w9QDNpq3wXg+VPg9mWj5UUu3S5fyhKxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=buAwnLw7QwLP/YW5QdT8VpDBkvUL1oWHi4LviVCpW8o=;
	b=dz7OSc3V5cBDjPCfgnlm0z9dFfCgV4rYXYgxKTeNnXiFyP2kWv4VY7KP4/ptlPbJGOcx
	 O8nAEcYVl18+snAk8vYfPS22i6Gddw46qVXRoFv9wLWaqx5KsDTqFackZGHEam6c50yRT
	 JIgtWZreMHaYKS+T7P2zrPc6oWVkXdF+o5K6LRNvyfYBoBk1fU+dVjEsyVcLrcMDQeEjQ
	 Hia5/wxzw/5hQ9sMM2q1CT1I/Jo8+ApMRDVhVEYS3EibHBAWhxWajMEpm29v4QYPY56v3
	 qAC8qIaeZAbUbw3rNIOtVheLQhPzUdcI6gwV5FgAhYOT9/iRkp7mqNi14PoPFSBy4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i75xTb3o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB35615D007;
	Mon, 21 Dec 2026 17:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i75xTb3o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A38FA1F000DD;
	Mon, 21 Dec 2026 17:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874894;
	bh=buAwnLw7QwLP/YW5QdT8VpDBkvUL1oWHi4LviVCpW8o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i75xTb3oBt4zrjkcewqptoGuMwaG8BRPXn91ARDn14WMatYCkIQsPgm8peRRdVMzP
	 7xpgRDzA+sSktNFrXRmurIdunqnpfKoup2IVCgCq766POsfo1AM3VZIy2yQvxa0uyZ
	 KNoij/5E+25bShPWNqYbbDU5gHCBPxMEBS+Z0P4WqG1VXuKF/ib0jD/ybt+htXka1Z
	 NHBLaLUPXUUd1HQkKQZK/v0qCOIicelPrwhGwPFLReEhPMnB4/D9+uTnf4/xlOhoYW
	 JaFircmt5cZhiYIT2kOWzTlBObBN8xNm2v3i4/0+Oy5PFkZh3nNvyQ1Iewadte0NbX
	 m1Plh6w6Z+8EQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jonathan Seth Mainguy <jon@soh.re>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: set Roland Capture rate during stream preparation
Date: Mon, 21 Dec 2026 12:03:58 -0500
Message-ID: <20261221171316.1184659-923-sashal@kernel.org>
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

From: Jonathan Seth Mainguy <jon@soh.re>

[ Upstream commit bdeed0642157667bd14912241c83ffd50f9fec22 ]

Roland OCTA-CAPTURE and QUAD-CAPTURE select their hardware clock with
a vendor control request. Streaming fails when the hardware clock differs
from the rate selected for the USB endpoint.

During stream preparation, read the hardware rate and send the rate
request only when it differs from the selected endpoint rate. The control
transfer can complete before the device reports the new clock rate, so
poll readback every 25 ms and continue as soon as it matches. Forty
attempts avoid hammering the control endpoint while bounding an
unresponsive transition to one second.

Run the transaction from the existing format-setup quirk, after ALSA has
selected the endpoint rate and before data URBs are submitted. Hold the
USB-audio device mutex so playback and capture preparation cannot issue
overlapping clock changes.

Apply the quirk to:

  0582:0120  Roland OCTA-CAPTURE
  0582:012f  Roland QUAD-CAPTURE

Tested on physical OCTA-CAPTURE and QUAD-CAPTURE units. Rate changes
followed by full-duplex streaming succeeded at 44.1, 48, 96 and 192 kHz
on both. External digital clocking on the OCTA-CAPTURE was tested at all
supported rates: 44.1, 48 and 96 kHz. The OCTA-CAPTURE disables its
digital input and output at 192 kHz, so external clocking is unavailable
at that rate.

Signed-off-by: Jonathan Seth Mainguy <jon@soh.re>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260829005001.534571-5-jon@soh.re
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out 7.3.y tree. It is a
self-contained hardware-clock quirk for two Roland USB interfaces that
are already supported here, and streaming fails on those devices when
the hardware clock does not match the endpoint rate.

The local tree is Linux 7.3.6 (`stable/linux-7.3.y`,
`VERSION`/`PATCHLEVEL`/`SUBLEVEL` = 7.3.6). The commit is
`bdeed06421576` on mainline and is not in this tree. `git apply --check`
succeeds with a 32-line offset.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ALSA: usb-audio] [set] [program the Roland OCTA-
CAPTURE / QUAD-CAPTURE hardware clock during stream preparation so it
matches the USB endpoint rate].

**Step 1.2:** Record: Tags present:
- `Signed-off-by: Jonathan Seth Mainguy <jon@soh.re>` (author)
- `Signed-off-by: Takashi Iwai <tiwai@suse.de>` (ALSA maintainer,
  applied the series)
- `Link: https://patch.msgid.link/20260829005001.534571-5-jon@soh.re`
  (patch 4/4 of the series; message id ends in `-5` because of the cover
  letter)
- No `Fixes:`, no `Reported-by:` on this commit, no `Cc: stable`, no
  `Tested-by:` from a third party. The cover letter and patch 1 carry
  `Reported-by: Niklas Aldervall` for the related white-noise bug, which
  this commit does not fix.
- Absence of `Fixes:` and `Cc: stable` is expected for this review and
  is not a negative signal.

**Step 1.3:** Record: [The devices pick their hardware clock with a
vendor control request. Streaming fails when that clock differs from the
rate ALSA selected for the endpoint.] [Failure mode: the stream does not
run, not an oops.] [No version range named. Tested on physical OCTA-
CAPTURE (`0582:0120`) and QUAD-CAPTURE (`0582:012f`) at 44.1, 48, 96 and
192 kHz, plus external digital clock on the OCTA-CAPTURE at 44.1, 48 and
96 kHz.] [Root cause: nothing in the existing driver issues that vendor
request, so a mismatched device clock is left in place. The control
write can complete before the device reports the new rate, so the fix
polls readback.]

**Step 1.4:** Record: [Not a disguised cleanup. The subject and body
describe a device-specific clock quirk. It is patch 4/4 of “support
Roland Capture sample rates”; the other three patches add alternate
settings and MIDI cables. This patch itself only synchronizes the
clock.]

## Phase 2: Diff analysis

**Step 2.1:** Record: [`sound/usb/quirks.c`, +74/−0.] Functions added:
`roland_capture_read_rate()`, `roland_capture_set_rate()`. Function
modified: `snd_usb_set_format_quirk()` (two new `USB_ID` cases). Single-
file, device-specific quirk. Mainline stat is the same 74 insertions.

**Step 2.2:** Record:
- New read: vendor IN request 3, value `0x0001`, 4 bytes. First three
  bytes are a 24-bit little-endian rate via `combine_triple()`; the
  fourth byte is a transition status and is ignored.
- New set: under `chip->mutex`, read the current rate and return if it
  already equals `subs->data_endpoint->cur_rate`. Otherwise vendor OUT
  request 3, value `0x0008`, payload `0x40` plus the 24-bit rate. On a
  short or failed write, warn and return. Otherwise poll up to 40 times,
  25 ms apart (about one second), and warn if the readback never
  matches.
- `snd_usb_set_format_quirk()` calls this only for `0582:0120` and
  `0582:012f`.
- Path: PCM prepare, after `snd_usb_endpoint_prepare()` returns > 0 (the
  endpoint configuration changed), which is before data URBs are
  started.

**Step 2.3:** Record: [Hardware workaround / logic correctness.] The
driver never programmed these devices’ vendor clock. The quirk writes it
only when it differs from the endpoint rate and waits until the device
reports the new rate, because the control transfer completes before the
clock has switched. Playback and capture prepare share `chip->mutex`, so
the two directions cannot issue overlapping clock changes.

**Step 2.4:** Record: [The protocol matches the comment and was tested
on both units, including the already-supported 44.1 kHz rate. Scope is
two USB IDs and one existing quirk hook. Failure to program the clock
warns and continues; prepare is not failed.] Regression risk is low and
limited to these two devices. The mutex is `struct mutex`
(`sound/usb/usbaudio.h`), so `msleep()` under it is legal.
`snd_usb_endpoint_prepare()` takes `chip->mutex` with a function-scoped
`guard()` and drops it before return; the quirk runs after that return,
so it does not nest the same mutex. `snd_usb_pcm_prepare()` holds the
shutdown/autoresume ref (`CLASS(snd_usb_lock)`), not `chip->mutex`, and
takes that ref first. A failed read still attempts the write; on
hardware where the request works, a matching rate returns immediately
and does not write. Worst case when the clock will not move (external
clock the device will not leave) is a warning plus about one second of
delay, then streaming proceeds as it does today.

## Phase 3: Git history

**Step 3.1:** Record: [No single “buggy line”. The devices were added by
`b7f33917bcd99` (2013-06-16, “ALSA: usb-audio: add quirks for Roland
QUAD/OCTO-CAPTURE”) with the comment “only 44.1 kHz works at the moment”
and a fixed 44100 `S32_LE` format. `snd_usb_set_format_quirk()` has
existed since `e5779998bf8b70` (2010).] That quirk table is unchanged in
this tree: both IDs are still 44100-only.

**Step 3.2:** Record: [No `Fixes:` tag. The missing vendor clock program
dates from the 2013 quirk, which is in this tree. Not applicable as a
SHA lookup.]

**Step 3.3:** Record: [This is patch 4/4. The other mainline commits,
none of which are ancestors of `HEAD`, are:
- `a13515c7f1d52` OCTA-CAPTURE multirate altsettings, and `S32_LE` →
  `S24_3LE` (the white-noise bug)
- `a334881bcb592` OCTA-CAPTURE control MIDI cables
- `b4801a387ca39` QUAD-CAPTURE multirate altsettings

Recent `sound/usb/quirks.c` history in this tree is other device quirks
(Behringer, Presonus, Logitech, and so on). None of them touch these
Roland IDs. This commit does not reference symbols those three commits
add.]

**Step 3.4:** Record: [Jonathan Seth Mainguy’s only `sound/usb` commits
on `origin/master` are this four-patch series. Takashi Iwai, the ALSA
maintainer, committed it (`CommitDate: 2026-08-31`) and replied on the
list “Applied to for-next branch.”]

**Step 3.5:** Record: [No missing dependency. It uses `combine_triple()`
(`sound/usb/usbaudio.h`), `snd_usb_ctl_msg()`,
`subs->data_endpoint->cur_rate` (set in `snd_usb_endpoint_open()` from
`params_rate()`), `chip->mutex`, `guard(mutex)`, and `usb_audio_warn()`.
`linux/cleanup.h` is already included; the patch adds `linux/delay.h`.
`msleep()` is already used later in this file. Standalone.]

## Phase 4: Mailing list

**Step 4.1:** Record: [b4 dig matched `bdeed06421576` to
https://patch.msgid.link/20260829005001.534571-5-jon@soh.re. One
revision only (v1, 2026-08-28). Cover letter: “[PATCH 0/4] ALSA: usb-
audio: support Roland Capture sample rates”. Takashi Iwai’s only reply
was “Applied to for-next branch. Thanks.” No NAK, no requested changes,
no `Cc: stable` suggestion. Direct lore fetches returned an anti-bot
page; the thread was read from the b4 mbox.]

**Step 4.2:** Record: [Recipients from `b4 dig -w`: `linux-
sound@vger.kernel.org`, `linux-kernel@vger.kernel.org`, Jaroslav Kysela
(`perex@perex.cz`), Takashi Iwai (`tiwai@suse.com`), and the white-noise
reporter `niklas@aldervall.se`. The subsystem maintainer applied it.]

**Step 4.3:** Record: [This commit has no `Reported-by`. The series
closes the Aldervall white-noise report, which patch 1 fixes by
switching OCTA-CAPTURE to `S24_3LE`. That report is not the bug this
commit fixes. Severity of this commit’s bug, from the author’s hardware
tests: full-duplex streaming fails until the vendor clock matches the
endpoint rate.]

**Step 4.4:** Record: [The other three patches are not required to build
or run this one. They are required to advertise 48/96/192 kHz. On this
tree those rates stay unavailable, and `cur_rate` for these IDs stays
44100. This quirk then forces the hardware clock to 44100 when it is
something else, which is the failure the commit describes for the only
rate this tree exposes.]

**Step 4.5:** Record: [The saved thread has no stable discussion. A
separate stable-list search could not be fetched because lore returned
an anti-bot page. Nothing in the thread says the patch was rejected for
stable.]

## Phase 5: Code semantic analysis

**Step 5.1:** Record: [`roland_capture_read_rate` (new),
`roland_capture_set_rate` (new), `snd_usb_set_format_quirk` (modified).]

**Step 5.2:** Record: [`snd_usb_set_format_quirk()` has one caller:
`snd_usb_pcm_prepare()` in `sound/usb/pcm.c`, and only when
`snd_usb_endpoint_prepare()` returns > 0. That is the PCM prepare
callback (process context, after `hw_params`), not an interrupt handler.
`need_prepare` is set when the endpoint is first opened
(`snd_usb_endpoint_open`) and cleared at the end of a successful
prepare. The quirk therefore runs when the endpoint is (re)configured,
which is when `cur_rate` is already stored.]

**Step 5.3:** Record: [Callees: `snd_usb_ctl_msg()` →
`usb_control_msg()` (sleeps; copies the buffer with `GFP_KERNEL`),
`msleep()`, `usb_audio_warn()`, `guard(mutex)(&chip->mutex)`.
`snd_usb_ctl_msg_quirk()` returns immediately unless the request is
`USB_TYPE_CLASS`. These requests are `USB_TYPE_VENDOR`, so that quirk
does not add another delay or take `chip->mutex`.]

**Step 5.4:** Record: [Userspace `SNDRV_PCM_IOCTL_PREPARE` / ALSA start
→ `snd_usb_pcm_prepare` → endpoint prepare → format quirk → vendor
control transfer. Reachable by any process that can open the PCM device.
Not a privileged-only or init-only path. On this tree the selected rate
is always 44100, so the write happens only when the device clock is not
already 44100.]

**Step 5.5:** Record: [Same hook already programs sample rate for
Pioneer DJM, Digidesign Mbox 3, and RME Digiface. Mbox 3 does the same
read-compare-write-readback pattern without the mutex or the poll loop.
No second copy of the Roland request exists in this tree.]

## Phase 6: This tree

**Step 6.1:** Record: [The buggy devices are present. `sound/usb/quirks-
table.h` still has `USB_DEVICE(0x0582, 0x0120)` and `USB_DEVICE(0x0582,
0x012f)` fixed at 44100, comment “only 44.1 kHz works at the moment”.
`snd_usb_set_format_quirk()` has no Roland case. The limitation has been
in tree since 2013, long before 7.3 branched (`v7.3` is 2026-10-18; this
commit is not an ancestor of `v7.3` or of `HEAD`). It went to the sound
`for-next` branch on 2026-08-31, after 7.3-rc1, and is only on later
mainline.]

**Step 6.2:** Record: [Clean apply with offset. `git apply --check` of
`bdeed06421576`: hunks succeed at lines 1888 and 1987, offset 32,
because later quirk cases were added above the insertion point. The
switch context (RME Digiface, then the closing brace) matches. No
rework.]

**Step 6.3:** Record: [`git log --grep="Roland Capture rate" --
sound/usb` on this tree is empty. No earlier clock quirk for these IDs.]

## Phase 7: Subsystem

**Step 7.1:** Record: [ALSA USB audio, `sound/usb/`. IMPORTANT for users
of these interfaces, PERIPHERAL for everyone else. Two specific USB
device IDs.]

**Step 7.2:** Record: [The USB-audio quirk file is actively maintained
(many quirk commits on this branch). The Roland entries themselves have
been stable since 2013 apart from the 2024 `QUIRK_DRIVER_INFO` macro
conversion (`d79e13f8e8abb5`).]

## Phase 8: Impact and risk

**Step 8.1:** Record: [Driver-specific. Only Roland OCTA-CAPTURE and
QUAD-CAPTURE. Other USB audio devices do not enter the new switch
cases.]

**Step 8.2:** Record: [Trigger: PCM prepare when the endpoint needs
setup and the hardware clock readback is not the endpoint rate. On this
tree that rate is 44100, so the write runs when the front panel, a
previous host, or an external clock left the device at another rate.
Opening the device at an already matching 44100 clock only does one
vendor read. A process that can open the PCM device can trigger it. Not
a timing race in the scheduler sense; the poll exists because the device
updates its reported clock after the control write returns.]

**Step 8.3:** Record: [Failure mode: streaming does not work when the
clocks differ. Not a panic, deadlock, or memory-safety bug. For these
devices that is a functional failure of the only mode the driver claims
to support. Severity: HIGH for owners of these interfaces, LOW for
everyone else.]

**Step 8.4:** Record: [Benefit: those devices keep working when the
hardware clock is not already 44100, which is the case the 2013 quirk
never handled. Risk: low. About 74 lines, two IDs, no API change,
maintainer-applied, hardware-tested, applies cleanly. The up-to-one-
second poll holds `chip->mutex` only while a rate change is in progress.
Benefit outweighs risk.]

The 48/96/192 kHz results in the commit message need the other series
patches, which this tree does not have. Backporting this commit does not
enable those rates. It also does not fix the OCTA-CAPTURE white noise
(`S32_LE` vs packed `S24_3LE`); that is `a13515c7f1d52`. Neither gap
makes this patch incorrect on the 44100-only descriptions that are
actually in 7.3.y.

## Phase 9: Synthesis

**Step 9.1:** Record:

For:
- Real, hardware-tested streaming failure when the vendor clock does not
  match the endpoint rate.
- Devices and the format-quirk hook are in this tree and have been since
  2013/2010.
- Same class of fix as the existing Pioneer, Mbox 3, and RME format
  quirks.
- Small, USB-ID-scoped, no new userspace API, no new driver.
- Uses only facilities present in 7.3.6. `git apply --check` succeeds.
- ALSA maintainer applied it. No review objections.
- Locking matches existing USB-audio order and does not nest
  `chip->mutex` with `snd_usb_endpoint_prepare()`.

Against:
- Patch 4/4 of a feature series. Multi-rate playback is a different
  commit and is not delivered by this backport.
- Not a crash, CVE, or data-corruption fix. Impact is “this audio
  interface does not stream”.
- A failed clock read still issues a write. That is limited to these two
  IDs and was tested, including at 44.1 kHz.
- Holds `chip->mutex` for up to about a second if the device never
  reports the new rate.

Unresolved:
- The Aldervall bug-report page was not fetched separately. The series
  text already attributes white noise to patch 1, not to this commit.
- lore’s stable archive was blocked by an anti-bot page. The patch
  thread itself contains no stable nomination and no rejection.

**Step 9.2:** Stable-rules checklist:
1. Obviously correct and tested? PASS. Straight vendor
   read/compare/write/poll; both units tested; maintainer applied it;
   the same pattern already exists for Mbox 3.
2. Fixes a real bug that affects users? PASS. Streaming fails when the
   hardware clock and the endpoint rate differ. Those devices are
   supported in this tree.
3. Important issue? PASS as a hardware quirk. Severity is a non-working
   audio device, not a system crash.
4. Small and contained? PASS. One file, 74 lines, two USB IDs.
5. No new features or APIs? PASS for this commit. It does not advertise
   new rates or add a control/sysfs interface. New rates are the other
   patches.
6. Can apply to the local tree? PASS. `git apply --check` succeeds with
   a context offset.

**Step 9.3:** Record: [Hardware quirk / workaround for two devices the
driver already binds. Not a new device ID, not a DT update, not a build
fix.]

**Step 9.4:** The clock mismatch is a real functional bug on hardware
this tree already supports. The fix is small, tested, maintainer-acked,
and does not need the rest of the series to be correct at the only rate
7.3.y exposes.

Verification:
- [Phase 1] Parsed subject and body from the commit shown as
  `bdeed06421576`. Tags: two Signed-off-by lines and the msgid Link. No
  Fixes, Reported-by, Cc stable, or Tested-by on this commit.
- [Phase 2] Diff is `sound/usb/quirks.c` +74. New helpers read/write
  vendor request 3 and `snd_usb_set_format_quirk` gains `0582:0120` and
  `0582:012f`.
- [Phase 2] `snd_usb_endpoint_prepare()` (`sound/usb/endpoint.c`) holds
  `chip->mutex` only until it returns. `snd_usb_pcm_prepare()` calls the
  quirk after that return. `chip->mutex` is `struct mutex` in
  `sound/usb/usbaudio.h`.
- [Phase 2] `snd_usb_ctl_msg()` in `sound/usb/helper.c` uses
  `usb_control_msg()` and does not take `chip->mutex`.
  `snd_usb_ctl_msg_quirk()` ignores non-class requests.
- [Phase 3] `git blame` on `quirks-table.h`: Roland entries from
  `b7f33917bcd99` (2013), still 44100-only. Format quirk from
  `e5779998bf8b70` (2010).
- [Phase 3] `git merge-base --is-ancestor`: `bdeed06421576`,
  `a13515c7f1d52`, `a334881bcb592`, and `b4801a387ca39` are not in
  `HEAD`. Series base `548e7bcd0c54` is an ancestor.
- [Phase 3] `git log --author=Mainguy -- sound/usb` on `origin/master`:
  only these four commits.
- [Phase 4] `b4 dig -c bdeed06421576` found the v1 thread. `b4 dig -a`:
  single revision. `b4 dig -w`: linux-sound, Iwai, Kysela, Aldervall.
  Mbox saved; Takashi’s reply is “Applied to for-next branch.”
- [Phase 4] UNVERIFIED as a separate fetch: lore stable search and the
  Aldervall bug URL (anti-bot page). The mbox already shows no stable
  tag and places the white-noise report on patch 1.
- [Phase 5] `git grep snd_usb_set_format_quirk`: definition in
  `quirks.c`, only caller `sound/usb/pcm.c:699`. `cur_rate` assigned in
  `snd_usb_endpoint_open()`. `need_prepare` set there and cleared at the
  end of endpoint prepare. `combine_triple()` is in `usbaudio.h`, which
  `quirks.c` includes.
- [Phase 6] `git describe HEAD` / Makefile: v7.3.6. `git apply --check`
  of `bdeed06421576` succeeds, offset 32. No existing Roland rate quirk
  in this tree’s `quirks.c` log.
- [Phase 8] Failure mode taken from the commit text and the 44100-only
  quirk table still present in this checkout: stream does not run when
  the device clock is not 44100. Not a NULL dereference on the prepare
  path (`snd_BUG_ON(!subs->data_endpoint)` runs first).

**YES**

 sound/usb/quirks.c | 74 ++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 74 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 902843af119b2..0bfcc9a8b0800 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -3,6 +3,7 @@
  */
 
 #include <linux/cleanup.h>
+#include <linux/delay.h>
 #include <linux/err.h>
 #include <linux/init.h>
 #include <linux/slab.h>
@@ -1887,6 +1888,75 @@ static int rme_digiface_set_format_quirk(struct snd_usb_substream *subs)
 	return 0;
 }
 
+#define ROLAND_CAPTURE_RATE_REQUEST		3
+#define ROLAND_CAPTURE_RATE_READ_VALUE		0x0001
+#define ROLAND_CAPTURE_RATE_WRITE_VALUE		0x0008
+#define ROLAND_CAPTURE_RATE_WRITE_PREFIX	0x40
+#define ROLAND_CAPTURE_RATE_RETRIES		40
+#define ROLAND_CAPTURE_RATE_POLL_MS		25
+
+/*
+ * OCTA-CAPTURE and QUAD-CAPTURE use the same vendor request for their
+ * hardware clock.  A read returns the 24-bit little-endian rate followed by
+ * a transition-status byte.  A write carries 0x40 followed by the rate.
+ */
+static int roland_capture_read_rate(struct usb_device *dev, u32 *rate)
+{
+	u8 data[4];
+	int err;
+
+	err = snd_usb_ctl_msg(dev, usb_rcvctrlpipe(dev, 0),
+			      ROLAND_CAPTURE_RATE_REQUEST,
+			      USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
+			      ROLAND_CAPTURE_RATE_READ_VALUE, 0,
+			      data, sizeof(data));
+	if (err != sizeof(data))
+		return err < 0 ? err : -EIO;
+
+	*rate = combine_triple(data);
+	return 0;
+}
+
+static void roland_capture_set_rate(struct snd_usb_substream *subs)
+{
+	struct snd_usb_audio *chip = subs->stream->chip;
+	struct usb_device *dev = chip->dev;
+	u32 rate = subs->data_endpoint->cur_rate;
+	u32 current_rate;
+	u8 data[4];
+	int err;
+	int i;
+
+	/* Serialize playback and capture endpoint starts during a clock change. */
+	guard(mutex)(&chip->mutex);
+	err = roland_capture_read_rate(dev, &current_rate);
+	if (!err && current_rate == rate)
+		return;
+
+	data[0] = ROLAND_CAPTURE_RATE_WRITE_PREFIX;
+	data[1] = rate;
+	data[2] = rate >> 8;
+	data[3] = rate >> 16;
+	err = snd_usb_ctl_msg(dev, usb_sndctrlpipe(dev, 0),
+			      ROLAND_CAPTURE_RATE_REQUEST,
+			      USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_DEVICE,
+			      ROLAND_CAPTURE_RATE_WRITE_VALUE, 0,
+			      data, sizeof(data));
+	if (err != sizeof(data)) {
+		usb_audio_warn(chip, "cannot set Roland sample rate to %u Hz: %d\n",
+			       rate, err < 0 ? err : -EIO);
+		return;
+	}
+
+	for (i = 0; i < ROLAND_CAPTURE_RATE_RETRIES; i++) {
+		err = roland_capture_read_rate(dev, &current_rate);
+		if (!err && current_rate == rate)
+			return;
+		msleep(ROLAND_CAPTURE_RATE_POLL_MS);
+	}
+	usb_audio_warn(chip, "Roland sample rate did not reach %u Hz\n", rate);
+}
+
 void snd_usb_set_format_quirk(struct snd_usb_substream *subs,
 			      const struct audioformat *fmt)
 {
@@ -1917,6 +1987,10 @@ void snd_usb_set_format_quirk(struct snd_usb_substream *subs,
 	case USB_ID(0x2a39, 0x3fa0): /* RME Digiface USB (alternate) */
 		rme_digiface_set_format_quirk(subs);
 		break;
+	case USB_ID(0x0582, 0x0120): /* Roland OCTA-CAPTURE */
+	case USB_ID(0x0582, 0x012f): /* Roland QUAD-CAPTURE */
+		roland_capture_set_rate(subs);
+		break;
 	}
 }
 
-- 
2.53.0

