Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875402;
	b=AK9JTBxLaA9+/2Seq+HtrPKfG4AzgZJoMSy9DwpiXrl4xjDHHlDXpU6Gkby+RFCjRWK1
	 7aGSmkw1qMiJLRJXMYCaB92mWceK0lxfnVSxIzOTWlC2l7P1H0jb8GM6Q9ouh7mMPNTHY
	 cWF1EhcUIkXXbuhFpjbI0d1iWYqY1KPHv1RkdblTLPCluWiq4NupT8TFrAFZqjeWz/Kc9
	 2UL0q36iP4hnH8ZGNp0rxJtDgAF5famLThcQldD3tw+CVFrlBgCrpzfdBsb81vzgZ0Utj
	 zGeYfdfmEcm2JKKg1PiBUHcC+wUD74Hr7RJue/pyxq/rl2bYHqxtcGbi/WacrToE9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2PYO0vvlxivPnFCBoAoYN9QHNZEyu8rBPJhzmZI0VxU=;
	b=0+QJIRORP9iFyLEEd2A+S3pKQ/RtkaGkcsveRs9Zdmxnc3JHWEufE4sbNEROWkPLyJiE
	 a2GjKk9HvQqnHUNHQY+QeUm+612DReeyY82lRPi/3CLFTg0xr2H/dtZK13QjyAlzolIwK
	 tuVyqaRQLIkNK+Ok0IAgx9hJdIkncRZZNyiZjFZak14W/bnx9dtom+3LrEjUdWQ6l+uQm
	 nJds94SGvgFBReVSwM9gbVtoLfQeEr1fUyiAu601o+iAZ0fdW11tAohDyfl1zxqjkGpcT
	 aZ9kiFBw+zb1xpg628OyK6VamEeIyhMAyYyNGALA0wNeV1k8W3r0w1lpjStvIoPG+pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpiBe7ju;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67DF0608EBDA;
	Mon, 21 Dec 2026 17:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OpiBe7ju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 305111F000DA;
	Mon, 21 Dec 2026 17:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875402;
	bh=2PYO0vvlxivPnFCBoAoYN9QHNZEyu8rBPJhzmZI0VxU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OpiBe7ju0t9YCevKvi3k9QDrExlnUdObNirNbxDpPef06B6K/3jn2PpVRlXBA334c
	 tFzrObw3NiSvUp2tmGi1dpKsO40A6899JAmxShVtdZHn/uofxkjH5wmZ23TbmErKAc
	 OuSItpPkVPTG6IYh8lRTLNnUpA7kpwn0Slqfvft5R+FAA25NjczKm2IbOx8Ct6iwa0
	 7TqWMPD01+zS62xVJxRuIg144kxsQUBreve6X7cjxfdNcTRenVFsWNBohPBsQcOrMT
	 +zZa/8YxPP4ZqwS3ygi0vPj5xV2EKNsb2u+IndbDfooHXbG463LZxiXjzKSiibEqe0
	 S9nEM4u8esz9w==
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
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: expose OCTA-CAPTURE control MIDI cables
Date: Mon, 21 Dec 2026 12:08:35 -0500
Message-ID: <20261221171316.1184659-1200-sashal@kernel.org>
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

[ Upstream commit a334881bcb59274df61301db8f3eec3b51fc181c ]

The OCTA-CAPTURE uses cable 0 for MIDI. Control requests use cable 2,
and replies use cable 1.

Expose output cables 0 and 2 with mask 0x0005, and input cables 0 and 1
with mask 0x0003.

Tested on a physical OCTA-CAPTURE. Control requests sent on cable 2
received matching readback replies on cable 1, while cable 0 remained
available for MIDI.

Signed-off-by: Jonathan Seth Mainguy <jon@soh.re>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20260829005001.534571-3-jon@soh.re
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The Roland OCTA-CAPTURE quirk in this 7.3.6 tree still advertises only
MIDI cable 0. This commit corrects that mask so the device’s control
cables show up, and it should be backported here.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ALSA usb-audio] [expose] [OCTA-CAPTURE control
MIDI cables]. The verb is “expose,” but the body is a correction of an
existing quirk: the cable mask does not match the hardware.

**Step 1.2:** Record: Tags present:
- `Signed-off-by: Jonathan Seth Mainguy <jon@soh.re>` (author)
- `Signed-off-by: Takashi Iwai <tiwai@suse.de>` (ALSA maintainer;
  applied the series)
- `Link: https://patch.msgid.link/20260829005001.534571-3-jon@soh.re`
- No `Fixes:`, no `Cc: stable`, no `Reported-by` on this commit itself.
  That absence is expected for this review and is not a reason to reject
  it.
- The message id is patch 3 of the series mail (`-3`), which is `[PATCH
  2/4]` under the cover letter `[PATCH 0/4]`.

**Step 1.3:** Record: The OCTA-CAPTURE uses cable 0 for ordinary MIDI.
Control requests go out on cable 2 and replies come back on cable 1. The
quirk only sets `out_cables = 0x0001` and `in_cables = 0x0001`, so the
control cables are never created. Symptom: host software cannot send or
receive the device’s control protocol; cable 0 MIDI still works. The
author tested a physical unit: requests on cable 2 got matching readback
on cable 1, and cable 0 stayed usable. No version range is stated. Root
cause is a wrong fixed-endpoint cable mask, not a race or a leak.

**Step 1.4:** Record: This is a hardware-quirk bug fix written as
enablement. The control channel is part of the device the driver already
claims to support (USB ID `0582:0120`), and `sound/usb/midi.c` already
names port 1 of that ID `"%s Control"`. The mask is what keeps that port
from existing.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file, `sound/usb/quirks-table.h`, +2/−2.
Function: none; this is a static quirk table. Scope: single-device,
surgical.

**Step 2.2:** Record: The only hunk changes the OCTA-CAPTURE
`QUIRK_DATA_MIDI_FIXED_ENDPOINT(2)` entry.
- Before: `.out_cables = 0x0001`, `.in_cables = 0x0001` (cable 0 only,
  both directions).
- After: `.out_cables = 0x0005` (bits 0 and 2), `.in_cables = 0x0003`
  (bits 0 and 1).
- Path affected: MIDI endpoint creation for this one USB ID, at probe,
  not an error path.

The surrounding context in the upstream diff is the 192 kHz / `S24_3LE`
/ 4-channel capture altsetting. That block is unchanged by this commit;
it comes from the preceding patch in the series.

**Step 2.3:** Record: Category is a hardware quirk correction. `0x0005`
and `0x0003` match the cables the author measured. In
`snd_usbmidi_create_endpoints()`, each set bit becomes one rawmidi
substream, numbered in ascending cable order. So the new ports are
output 0 (cable 0) and output 1 (cable 2), input 0 (cable 0) and input 1
(cable 1). Those indices already match `EXTERNAL_PORT(..., 0, ...)` and
`CONTROL_PORT(..., 1, ...)` for `0582:0120` in `sound/usb/midi.c`. No
`midi.c` change is required.

**Step 2.4:** Record: The change is obviously correct for this device
and was tested on hardware. It does not touch locks, allocation, or
other devices. Regression risk is low: cable 0 is still set in both
masks, and the author checked that ordinary MIDI still works. New
substreams are created only when userspace opens them; probe does not
transmit on them. A literal `git apply` of the upstream hunk will miss
on this tree because the 192 kHz context is not here, but the two
assignments to change are present and unique to `0582:0120` once the USB
ID is used as the anchor. The following QUAD-CAPTURE entry (`0582:012f`)
has the same `0x0001` pair and must not be edited.

## Phase 3: Git history

**Step 3.1:** Record: This tree’s OCTA-CAPTURE entry is
`USB_DEVICE(0x0582, 0x0120)` at `sound/usb/quirks-table.h` lines
1229–1278. The comment still says `OCTO-CAPTURE` (a long-standing
misspelling; patch 1/4 renames the comment). Cable lines 1270–1271 are
still `0x0001` / `0x0001`. The device quirk was added by `b7f33917bcd99`
(2013-06-27, “ALSA: usb-audio: add quirks for Roland QUAD/OCTO-
CAPTURE”), which intentionally hid every altsetting except 44.1 kHz
because the vendor rate switch was unknown, and it published only cable
0. `git blame` attributes the identical `0x0001` text to
`7b28079b3284cc` (2010, BOSS ME-25) because the line contents were
reused; the OCTA-CAPTURE device block itself dates from 2013.

**Step 3.2:** Record: No `Fixes:` tag. Not applicable. The wrong mask
has been in the quirk since that 2013 commit, which is an ancestor of
this tree.

**Step 3.3:** Record: Recent history of `quirks-table.h` is other device
quirks (PreSonus, Pioneer, Yamaha, RME). Nothing else touches
`0582:0120`. This commit was mailed as 2/4 of “support Roland Capture
sample rates”:
1. multirate altsettings and `S24_3LE` (fixes the reported white-noise
   playback)
2. this cable-mask change
3. QUAD-CAPTURE multirate
4. vendor control request to set the hardware clock during
   `snd_usb_set_format_quirk()`

Patch 4 uses `snd_usb_ctl_msg()` with `USB_TYPE_VENDOR`, not these MIDI
cables. Patch 1 leaves the cable mask at `0x0001`. This commit does not
need either of them to be correct.

**Step 3.4:** Record: No commits by Jonathan Seth Mainguy exist in this
tree (`git log --author=Mainguy -- sound/` is empty). Takashi Iwai, the
ALSA maintainer, signed off and replied on the thread “Applied to for-
next branch.” The series is in the 7.4-rc1 sound pull, which is newer
than this checkout.

**Step 3.5:** Record: No functional dependency. The port-name table that
gives the new substream its “Control” label has been in this tree since
`a968782e27f1c5` (2013-06-27, same day as the quirk). `roland_load_ctl`
/ altsetting switching is gated on a 2-altsetting interrupt MIDI
interface, not on the cable mask, so this change does not turn that path
on.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig` could not be used because this commit is
not in the checkout, so there is no local SHA. The message-id lookup
found the original post:
https://lore.landau.one/lkml/20260829005001.534571-3-jon@soh.re/ and the
cover https://lore.landau.one/lkml/20260829005001.534571-1-jon@soh.re/.
One revision only. Takashi Iwai’s reply
(https://lore.landau.one/lkml/877bl6sndo.wl-tiwai@suse.de/, 2026-08-31)
applies the whole series to `for-next` with no NAK and no requested
changes. Nobody suggested `Cc: stable`. lore.kernel.org itself returned
403 to direct fetches; the thread was read via the lore mirror and the
openwall copy of the cover letter.

**Step 4.2:** Record: Recipients were `linux-sound@vger.kernel.org`,
Jaroslav Kysela, Takashi Iwai, Niklas Aldervall (the white-noise
reporter), and `linux-kernel`. The subsystem maintainer applied it.

**Step 4.3:** Record: The user report named on the cover and on patch
1/4 is Niklas Aldervall, `Closes: https://lore.kernel.org/alsa-
devel/6b623cb6-3a9b-4fe4-a57c-9a165d261692@aldervall.se/`. That report
is the white-noise / `S32_LE` vs `S24_3LE` bug, which patch 1/4 fixes.
This commit’s own evidence of impact is the author’s hardware test of
the control cables, not that white-noise report.

**Step 4.4:** Record: The other three patches are real, but this one
stands alone. Rate switching in patch 4 does not read or write these
cables. Backporting only this commit does not half-apply the sample-rate
work.

**Step 4.5:** Record: No stable-list discussion showed up in the thread.
Takashi’s only reply was the `for-next` apply. No stated reason to keep
it out of stable.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: No function is modified. The data consumed is
`snd_usb_midi_endpoint_info.out_cables` / `in_cables` for interface 2 of
USB ID `0582:0120`.

**Step 5.2:** Record: Callers of the mask, from `sound/usb/midi.c`:
- `snd_usbmidi_out_endpoint_create()` walks the bits and sets
  `ep->ports[i].cable = i << 4`, which is the USB MIDI cable nibble in
  the packet.
- `snd_usbmidi_create_endpoints()` creates one output or input substream
  per set bit and passes the running port index to
  `snd_usbmidi_init_substream()`.
- `find_port_info()` then applies the `0582:0120` names: port 0 “MIDI”,
  port 1 “Control”.
This runs when the USB audio driver probes the device, which is a normal
plug-in path, not an interrupt handler.

**Step 5.3:** Record: Endpoint creation allocates the usual MIDI URBs.
Nothing in this delta allocates, locks, or issues I/O by itself. Input
URBs start when a substream is opened (`substream_open()`), unless
`keep_input_running` is set. This device’s fixed-endpoint quirk does not
set that flag.

**Step 5.4:** Record: Reachable whenever an OCTA-CAPTURE (`0582:0120`)
is plugged in and the USB audio driver binds. Unprivileged users who can
open the sound device can then open the new rawmidi ports. Users who
only open port 0 are unaffected, because cable 0 remains bit 0 of both
masks.

**Step 5.5:** Record: Many Roland quirks already publish multi-cable
masks (`0x0003`, `0x0005`, `0x0007`, …) with a matching `CONTROL_PORT`
entry. This device was the odd one: the name table had a control port
and the mask did not. QUAD-CAPTURE (`0582:012f`) still has `0x0001` /
`0x0001`; this commit does not change it, and the commit message does
not claim that device uses cables 1 and 2.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). The buggy mask is present at
`sound/usb/quirks-table.h:1269-1271` for `USB_DEVICE(0x0582, 0x0120)`.
It has been wrong since the quirk was added in 2013, long before 7.3
branched. The commit is not in this tree; it went out in the 7.4-rc1
sound updates.

**Step 6.2:** Record: Backport difficulty is a minor context adjustment,
not a rework. The upstream hunk’s neighbor lines are the 192 kHz
altsetting from patch 1/4, which this tree does not have (playback is
still 10-channel `S32_LE` at 44100 only, capture 12-channel). The two
lines that actually change are identical here. Retarget them at the
`0x0120` entry only.

**Step 6.3:** Record: `git log --grep=OCTA-CAPTURE -- sound/usb/` and
`--grep=OCTO-CAPTURE` show no later fix of this mask. No other commit in
this tree corrects these cables.

## Phase 7: Subsystem

**Step 7.1:** Record: ALSA USB audio, `sound/usb/`. Criticality:
IMPORTANT for owners of this interface, peripheral for everyone else.
One USB ID.

**Step 7.2:** Record: `quirks-table.h` is actively extended (many quirk
commits on this tree). The OCTA-CAPTURE block itself has been stable
since 2013 apart from the 2024 macro conversion (`d79e13f8e8abb5`),
which preserved the `0x0001` mask.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific. Only Roland OCTA-CAPTURE, USB ID
`0582:0120`.

**Step 8.2:** Record: Trigger is plugging the device in. Every owner
hits the missing control ports; ordinary MIDI on cable 0 and PCM (still
44.1 kHz only, and still the separate `S32_LE` packing bug) keep their
current behavior. A user who can open the ALSA device can open the new
ports. This is not a privilege-escalation bug.

**Step 8.3:** Record: Failure mode today is loss of the vendor control
channel (mixer, preamp, and the rest of the host control protocol).
Audio does not oops and standard MIDI still works. Severity is MEDIUM
for that device: a real function of supported hardware does not work. It
is not a panic, hang, or corruption bug. `Documentation/process/stable-
kernel-rules.rst` lists a hardware quirk alongside oops and data
corruption as a bug that bothers people.

**Step 8.4:** Record: Benefit is high for OCTA-CAPTURE owners and zero
elsewhere. Risk is very low: two constants, one device, cable 0
preserved, no API change, no dependency on the multirate or clock-switch
patches. The ratio favors backporting.

## Phase 9: Synthesis

**Step 9.1:** For: wrong quirk mask on hardware that has been in-tree
since 2013; two lines; tested on the device; maintainer applied it;
existing `CONTROL_PORT` name already matches the new port index; cable 0
behavior preserved; no dependency on the rest of the series; the code to
fix is in 7.3.6.

Against: not a crash or corruption fix; the white-noise bug users
actually reported is patch 1/4, not this one; the upstream diff context
does not match this file, so the patch needs a three-line manual
retarget; new rawmidi substreams are userspace-visible. That visibility
is the fix, and it is additive.

Unresolved: the white-noise bugzilla/lore message body was not re-
fetched here. It is cited only as context for a different patch and does
not decide this one. The exact mainline SHA is not in this clone.

**Step 9.2:** Stable-rules checklist:
1. Obviously correct and tested? PASS. Bit masks match the measured
   cables; author tested a physical unit; maintainer applied it.
2. Fixes a real bug that affects users? PASS. Control MIDI on a
   supported device is unreachable because the quirk mask is wrong.
3. Important issue? PASS as a hardware quirk (`stable-kernel-rules.rst`
   lists hardware quirks explicitly). Severity is lost device control,
   not a system crash.
4. Small and contained? PASS. Two lines, one device entry.
5. No new features or APIs? PASS. No new syscall, ioctl, or module
   parameter. It corrects quirk data so an already-described control
   port is created.
6. Can apply to this tree? PASS, with a trivial context retarget onto
   the existing `0x0120` `0x0001` pair. It does not need the multirate
   commits.

**Step 9.3:** Record: Exception category is a hardware quirk correction
for an already-supported USB audio device, not a new driver and not a
device-ID add.

**Step 9.4:** Backport it to this 7.3.6 tree. Point the two assignments
at `USB_DEVICE(0x0582, 0x0120)` and leave QUAD-CAPTURE alone. Owners of
the interface get the control cables the hardware actually has; everyone
else is unaffected.

Verification:
- [Phase 1] Parsed subject and tags from the supplied message: author
  SOB, Takashi Iwai SOB, Link message-id
  `20260829005001.534571-3-jon@soh.re`. No `Fixes:` or `Cc: stable`.
- [Phase 1] Body describes cables 0 / 2 / 1 and a physical-device test.
  No crash symptom claimed.
- [Phase 2] Diff is `quirks-table.h` only: `out_cables`
  `0x0001`→`0x0005`, `in_cables` `0x0001`→`0x0003`.
- [Phase 2] `sound/usb/midi.c` `snd_usbmidi_create_endpoints()` numbers
  substreams by set-bit order; `0x0005` yields ports 0 and 1.
  `CONTROL_PORT(0x0582, 0x0120, 1, ...)` is already at lines 1750–1752.
- [Phase 3] `git describe HEAD` = `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6.
- [Phase 3] Local entry `USB_DEVICE(0x0582, 0x0120)` still has
  `.out_cables = 0x0001` / `.in_cables = 0x0001` at lines 1270–1271.
- [Phase 3] `git show -s b7f33917bcd99`: quirk added 2013-06-27, 44.1
  kHz only. `git show -s a968782e27f1c5`: control port name added the
  same day.
- [Phase 3] `git log --author=Mainguy -- sound/` empty. `git log
  --grep=OCTA-CAPTURE -- sound/usb/` empty. `git log --grep=OCTO-CAPTURE
  -- sound/usb/` only the 2013 quirk commit.
- [Phase 4] Cover letter and patch 2/4 read from lore.landau.one. Patch
  4/4 read in full: rate switch is `snd_usb_ctl_msg()` vendor request
  `bRequest 3`, not MIDI cables. Patch 1/4 leaves the cable mask at
  `0x0001` and adds the 192 kHz context this hunk sits in.
- [Phase 4] Takashi Iwai reply: “Applied to for-next branch.” No NAK, no
  stable discussion. Direct lore.kernel.org fetch returned 403.
- [Phase 4] 7.4-rc1 sound pull lists this commit among four Mainguy
  patches, so it is upstream of this tree and not in it.
- [Phase 5] `roland_load_ctl` is only installed by
  `snd_usbmidi_switch_roland_altsetting()` when the interface has
  exactly two altsettings and an interrupt endpoint. Cable-mask bits do
  not select that path.
- [Phase 6] QUAD-CAPTURE at `0x012f` has the same `0x0001` pair; a
  context-free apply could hit the wrong device. Upstream context (192
  kHz, 4 channels, altsetting 4) is absent here, so the hunk will not
  apply cleanly and must be aimed at `0x0120`.
- [Phase 7] `Documentation/process/stable-kernel-rules.rst` lines 15–20:
  a hardware quirk counts as a real bug that bothers people.
- [Phase 8] Impact is limited to one USB ID; cable 0 stays enabled.
- UNVERIFIED: full text of the Aldervall white-noise mail. It belongs to
  patch 1/4 and was not used as evidence for this commit.
- UNVERIFIED: mainline commit SHA. The commit is not in this clone; the
  patch text and the 7.4-rc1 pull listing were used instead.

**YES**

 sound/usb/quirks-table.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/usb/quirks-table.h b/sound/usb/quirks-table.h
index 4c0bc2dd7d3eb..07c9e6098f805 100644
--- a/sound/usb/quirks-table.h
+++ b/sound/usb/quirks-table.h
@@ -1267,8 +1267,8 @@ YAMAHA_DEVICE(0x7010, "UB99"),
 			},
 			{
 				QUIRK_DATA_MIDI_FIXED_ENDPOINT(2) {
-					.out_cables = 0x0001,
-					.in_cables  = 0x0001
+					.out_cables = 0x0005,
+					.in_cables  = 0x0003
 				}
 			},
 			{ QUIRK_DATA_IGNORE(3) },
-- 
2.53.0

