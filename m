Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873317;
	b=Q3yQRp9H5Sxfm4W1dK88pyqgaAtGoNaYV9gb3hw0zilObKTssH0/tHO36SYJRXDmb8qW
	 W6j//a2k31xk9q3uL/iCAvMiGYM3JnhRJcAXWk33k1VAM/ZgYJEmoJVSrORHW1VZ0F8fq
	 AaiNofvkpgHbXs1dAAcJ0PN2dK7dMeRXS8cmaEJbJ1UbjRuxDMDgpAECJFUQH35M7S1PN
	 XkxoNPZmbHMqXO4cpCh1v9uGrQrl67B4ypoBqSrU3IClEgbLTFEBm+2YENxMgDJ2VXGCj
	 O+k4q09RsyHH/Y5TjiM1Db/FDLFxokuvL/aB7dfn0WAzTpQzYj/fozCkHapiAxqVNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JfKLeX4SlkOonVRiOXOKLri7LLkxW/V4ggEe7p6kb/o=;
	b=qDDlKv1FSuxAHku3SMTvV7uEZKS1kd/sQj3pJx8406jZmAp2koYVI0wJQlp0hEt+H9VJ
	 42YKpZ+/j/dMGxvGoON76R2PdCNKH9i9guHNtJv47zsrhTdO5YAJa3lARiKBTXCKwrmfg
	 LLGyPqamdDFcTXKZYDJFY6ILwLXyGz/Ph95Ztfb3FnoPrr/EC9tEaSfKSBsNrqJ6E8DRr
	 +NlbF4oCCktBkbkyHBBN8ofxY7uUgMw5p5zGHBCVAN8zWCy5n1rkqVXiosrgit4hIdD75
	 hGLKgsYRrSII7lNxfotOycLKzp0pLrVNFN7qgZP06vPlj/07tuAjkInuupU13EwtYFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IweEUeXJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAA7A60A260B;
	Mon, 21 Dec 2026 17:15:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IweEUeXJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91CD91F000DA;
	Mon, 21 Dec 2026 17:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873317;
	bh=JfKLeX4SlkOonVRiOXOKLri7LLkxW/V4ggEe7p6kb/o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IweEUeXJAhwVmsA3yJE1Xe4HkO6geN3V2Znr7XcAGJdpwHWxkkGA3WikRMpBY3WHf
	 dbHkezZYsBqPJJXt/ZOXWDUbcJb410CWm04g34QDBaiRWUnW+J4BYgZg0TmVlQfapt
	 lYscY5a4Ty78zE2k17bb7wOH0iesXClsdyNqJQigk+D/M+UeYzcz28bBQcOjscYxxx
	 Q3ZbNN4x3TW3JdvdigbUs/dsoflOJfVI/HiYbAI/jFIC9M/s0SzL2J8CdKH1mMEITS
	 dfhtycL6BoJOKhoBQZmcj6I8pPZFP8iKsrdnjxD1hhfVhy2MW4wER7xW/2bbyoqrXi
	 X3k05opPjCjZw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ALSA: rawmidi: Add a proper disconnect handling
Date: Mon, 21 Dec 2026 11:49:40 -0500
Message-ID: <20261221171316.1184659-65-sashal@kernel.org>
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

From: Takashi Iwai <tiwai@suse.de>

[ Upstream commit 4c4e4be4edd5dbf5f7f6a3ef4fc0c243f2d01b3c ]

The rawmidi core detaches only exposed devices at disconnection, but
it doesn't deal with the pending bytes or gate the further unexpected
accesses, leaving naively to each driver dealing with such situations.

Let's try to restrict it in the core side for more safety: introduce
the disconnected flag to each substream, set it at disconnection call,
then trigger down & cancel the pending event work.

Link: https://patch.msgid.link/20260903150816.1917831-1-tiwai@suse.de
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The rawmidi disconnect change belongs in this tree. v7.3.6 still has the
old disconnect path, and the patch stops an open MIDI stream before the
driver tears the device down.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [ALSA rawmidi] [Add] [core disconnect handling: a
per-substream `disconnected` flag, trigger-down, and cancellation of
pending input event work].

**Step 1.2.** Tags present:
- `Link:
  https://patch.msgid.link/20260903150816.1917831-1-tiwai@suse.de`
- `Signed-off-by: Takashi Iwai <tiwai@suse.de>` (author; ALSA
  maintainer)

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-by:`,
or `Cc: stable`. Absence of those tags is expected for this review.

**Step 1.3.** Record: On card disconnect the core only detaches the
device node and wakes sleepers. It does not stop an active trigger, does
not drop pending input work, and does not block later trigger, receive,
or drain calls. Each driver is left to survive that window on its own.
Symptom is post-unplug access to a stream that is still logically
running, including close-time drain and active-sensing output. No kernel
version or stack trace is named. Root cause, as stated by the author, is
that disconnect handling lives only in drivers.

**Step 1.4.** Record: This is a bug fix written as a safety change.
"Gate further unexpected accesses" and "trigger down and cancel the
pending event work" are missing shutdown steps on a path that already
runs for every sound-card removal.

## Phase 2: Diff analysis

**Step 2.1.** Record: `include/sound/rawmidi.h` (+1),
`sound/core/rawmidi.c` (+12/−6 in the submitted diff). Functions
touched: `snd_rawmidi_output_trigger`, `snd_rawmidi_input_trigger`,
`snd_rawmidi_drain_output`, `close_substream`, `snd_rawmidi_receive`,
`snd_rawmidi_dev_disconnect`. Scope: single-subsystem, surgical.

**Step 2.2.** Before → after:
- Output and input trigger return immediately when `disconnected` is
  set, so they no longer call `ops->trigger`.
- `snd_rawmidi_drain_output` returns `-EINVAL` if the substream is
  already disconnected, before taking a buffer reference or sleeping.
- `close_substream` skips trigger-down, active-sensing
  `snd_rawmidi_kernel_write()`, and drain when `disconnected` is set. It
  still clears `opened`, calls `ops->close`, and frees the runtime.
- `snd_rawmidi_receive` returns `-EBADFD` once disconnected, under
  `substream->lock`, so it cannot enqueue `event_work` after the flag is
  visible.
- `snd_rawmidi_dev_disconnect` sets `disconnected` under the substream
  lock, then, if a runtime exists, calls `ops->trigger(substream, 0)`
  directly, `cancel_work_sync()` on `event_work`, and wakes
  `runtime->sleep`. The direct `ops->trigger` call is required because
  the helpers would now return without touching the driver.

**Step 2.3.** Record: Logic and lifecycle fix on the card-disconnect
path. The flag is the gate. Trigger-down runs while the driver is still
inside `snd_card_disconnect()` and has not freed its URBs or chip data.
Cancelling `event_work` drops a sequencer callback
(`snd_midi_input_event`) that would otherwise run after the port is
dead. Receive is the only site that schedules that work, and it does so
under the same lock that publishes the flag.

**Step 2.4.** Record: The change is small and matches the existing
close-time trigger-down. `trigger(0)` and `cancel_work_sync()` under
`open_mutex` are already what `close_substream()` does. `runtime` cannot
be freed concurrently because both disconnect and close hold
`rmidi->open_mutex`, and `opened` and `runtime` stay paired under that
mutex. The new `bool` is kernel-internal (`include/sound/rawmidi.h`),
not a userspace ABI. Residual risk: an in-flight `ops->trigger(1)` can
still overlap `ops->trigger(0)`; drivers that already race there still
need their own lock. `ops->close` still runs at file release, which may
be after the driver has freed hardware.

## Phase 3: Git history

**Step 3.1.** Record: `snd_rawmidi_dev_disconnect` has only woken
`runtime->sleep` since `0914f7961bab` (Takashi Iwai, 2012-10-16). The
`opened` checks in the trigger helpers date to `219df32faec9` (2008).
`event_work` cancellation on input trigger-down dates to `b3c705aa9e91`
(2011). The gap is long-standing and is present in this checkout.

**Step 3.2.** No `Fixes:` tag. Not applicable.

**Step 3.3.** Record: Recent history on these files in this tree
includes `b8824d0fb9e51` ("ALSA: rawmidi: Drain input work before
freeing the runtime"), which adds a second `cancel_work_sync()` in
`close_substream()` after `opened` is cleared. That commit is already
applied here. It fixes a different race (receive re-queues work during
close and the work then uses a freed runtime). It does not set a
disconnect flag or stop the stream at `dev_disconnect`. This patch is
standalone. v1→v2 on the list only added the `snd_rawmidi_receive()`
check.

**Step 3.4.** Record: Takashi Iwai is the rawmidi and ALSA maintainer.
Nearby commits of his in this tree are the lockdep workarounds
`9c04742e73b32` and `58c1c30074a8d`, plus the state checks in
`463a20fd3481d`.

**Step 3.5.** Record: No prerequisite commit. The helpers,
`guard()`/`scoped_guard()` locking, and `event_work` all exist here. The
patch applies as a unit.

## Phase 4: Mailing list

**Step 4.1.** Record: Lore thread is
https://lore.kernel.org/all/20260903150816.1917831-1-tiwai@suse.de/ (v2,
3 Sep 2026). v1 is https://lore.kernel.org/linux-
sound/20260903103728.1807281-1-tiwai@suse.de/. The only revision note is
"v1→v2: cover the forgotten `snd_rawmidi_receive()`, too". No replies,
NAKs, or stable nomination on the thread. The 7.4 sound pull
(https://lore.kernel.org/linux-sound/87ecdgc246.wl-tiwai@suse.de/, 23
Oct 2026) lists "ALSA: rawmidi: Add a proper disconnect handling" and
summarizes it as "RawMIDI: proper disconnect handling". v7.3 was
released 18 Oct 2026, so this missed 7.3 and went into 7.4.

**Step 4.2.** Record: Sent to `linux-sound@vger.kernel.org` and `linux-
kernel@vger.kernel.org`. Author is the subsystem maintainer. No separate
reviewer Ack is on the thread.

**Step 4.3.** Record: No `Reported-by` and no syzbot link on this patch.
The concrete failure mode is the disconnect ordering in drivers such as
`bcd2000_disconnect()`: `snd_card_disconnect()` then
`bcd2000_free_usb_related_resources()` then
`snd_card_free_when_closed()`. File release still runs
`close_substream()` after the URBs are freed. With `active_sensing` set
by the params ioctl, that close issues `snd_rawmidi_kernel_write()` of
`0xfe` (which triggers output up) and `snd_rawmidi_drain_output()` (up
to 10 seconds, then `ops->drain`). A related driver-local race, "ALSA:
bcd2000: Fix race between rawmidi and disconnect", was assigned
CVE-2026-98316. That CVE fix is separate and does not add this core
gate.

**Step 4.4.** Record: Single patch, not a series. Later rawmidi commits
in the 7.4 pull ("give up draining output when the device stops
draining", "Drain input work before freeing the runtime") are
independent. The drain-work UAF fix is already in this tree. Nothing in
the later discussion reverts or amends the disconnect patch.

**Step 4.5.** Record: No stable-list objection turned up for this
subject. It was not in 7.3.6.

## Phase 5: Code paths

**Step 5.1.** Record: `snd_rawmidi_output_trigger`,
`snd_rawmidi_input_trigger`, `snd_rawmidi_drain_output`,
`close_substream`, `snd_rawmidi_receive`, `snd_rawmidi_dev_disconnect`.
The new field is `snd_rawmidi_substream.disconnected`.

**Step 5.2.** Record:
- `snd_rawmidi_dev_disconnect` is the `dev_disconnect` callback invoked
  from `snd_device_disconnect_all()` inside `snd_card_disconnect()`.
- `snd_rawmidi_receive` is called from USB MIDI completions and from
  many PCI, ISA, and Firewire MIDI drivers, often in completion or
  interrupt context.
- Trigger helpers are internal. Callers include `close_substream`,
  `snd_rawmidi_drop_output`, `snd_rawmidi_drain_output`,
  `snd_rawmidi_kernel_read` (which forces input trigger up), and the
  read/write file operations.
- `close_substream` runs from `snd_rawmidi_release` and from
  `snd_rawmidi_kernel_release_nested` (sequencer unsubscribe). After
  `snd_card_disconnect()` swaps `file->f_op` to `snd_shutdown_f_ops`,
  release still reaches `close_substream`.
- `event_work` runs `snd_rawmidi_input_event_work` → `runtime->event`,
  which the sequencer sets to `snd_midi_input_event`.

**Step 5.3.** Record: Disconnect's new callees are
`ops->trigger(substream, 0)` and
`cancel_work_sync(&runtime->event_work)`. The work callback calls
`snd_rawmidi_kernel_read` → `snd_rawmidi_input_trigger(substream, 1)`
and `snd_seq_kernel_client_dispatch`. `snd_rawmidi_kernel_read` does not
take `open_mutex` or rawmidi's `register_mutex`. Once `disconnected` is
set, that trigger-up returns before `ops->trigger`. `register_mutex` in
`sound/core/rawmidi.c` is only taken by lookup, register, and
disconnect.

**Step 5.4.** Record: Reachable from userspace by opening
`/dev/snd/midi*` (or the OSS MIDI node), and from the sequencer via
`midisynth_subscribe` / `midisynth_use`. The failing window is card
removal while that open is still held: USB unplug, or any other
`snd_card_disconnect()`. `snd_card_file_add()` fails new opens once
`card->shutdown` is set. Existing opens still release afterwards.
Sequencer devices are disconnected before rawmidi (`SNDRV_DEV_SEQUENCER`
is higher than `SNDRV_DEV_RAWMIDI`, and disconnect walks the device list
in reverse), so a sequencer subscription is closed while the driver is
still alive. A direct rawmidi fd is not.

**Step 5.5.** Record: PCM already forces `SNDRV_PCM_STATE_DISCONNECTED`
in `snd_pcm_dev_disconnect`. USB MIDI (`sound/usb/midi.c`) has its own
`umidi->disconnected` checks in the output trigger and drain. Drivers
without that check rely on the core. `snd_rawmidi_transmit` is
intentionally left ungated; it only moves bytes in the ring buffer. The
hardware stop is `ops->trigger(0)`.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is v7.3.6 (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`, `git describe HEAD` → `v7.3.6`).
`sound/core/rawmidi.c` `snd_rawmidi_dev_disconnect()` only calls
`wake_up(&s->runtime->sleep)`. There is no `disconnected` field in
`include/sound/rawmidi.h`. The bug is present.

**Step 6.2.** Record: `git apply --check` of the v2 diff exits 0. The
receive and disconnect hunks land 3 lines lower because `b8824d0fb9e51`
added a `cancel_work_sync()` in `close_substream()`. The `if (cleanup)`
hunk matches the current function. Clean apply. The extra close-time
cancel stays in place and still runs when cleanup is skipped, so a work
item queued before the flag was set is still drained before `ops->close`
and `snd_rawmidi_runtime_free()`.

**Step 6.3.** Record: No `disconnected` flag and no other rawmidi
disconnect rewrite in this tree. `b8824d0fb9e51` is a close-path UAF
fix, not this disconnect fix.

## Phase 7: Subsystem

**Step 7.1.** Record: ALSA core rawmidi (`sound/core/rawmidi.c`).
Criticality: IMPORTANT. It sits under every kernel MIDI driver (USB
audio, bcd2000, mpu401, Firewire, PCI, ISA).

**Step 7.2.** Record: The file is still actively fixed (drain UAF,
lockdep, params error return all landed in this series). The disconnect
gap itself dates from 2012.

## Phase 8: Impact and risk

**Step 8.1.** Record: Users who have a rawmidi port open across card
removal. The common case is unplugging a USB MIDI device, or hot-
removing any card that registered a rawmidi device. Config:
`CONFIG_SND_RAWMIDI`, which USB-audio MIDI and the sequencer MIDI port
use.

**Step 8.2.** Record: Trigger is device removal while the substream is
open (`runtime != NULL`). Not every boot. Unprivileged users who can
open the MIDI device node can hold that fd. The window is ordinary
unplug-while-open, not a tight theoretical race only.

**Step 8.3.** Record: After `snd_card_disconnect()` returns, drivers
free URBs and chip state, then file release runs `close_substream()`.
That close still triggers the stream, writes an active-sensing byte when
params enabled it, and drains output for up to 10 seconds, calling
`ops->drain` / `ops->trigger` on hardware that is already gone. Failure
mode is a hang in close and a use-after-free in the driver trigger or
URB submit. Severity: HIGH (UAF or multi-second blocked close on
unplug). Input `event_work` can also still be queued from
`snd_rawmidi_receive()` and run `snd_midi_input_event` after the port is
dead.

**Step 8.4.** Record: Benefit is high for that unplug path: the stream
is stopped while driver resources still exist, pending input work is
cancelled, and the later close does not drain or trigger the dead
device. Risk is low: about 19 lines, no userspace API, same lock context
close already uses, and the patch has been in mainline since the 7.4
merge with no revert on the list. It does not replace driver-level
locking for a trigger callback that is already running.

## Phase 9: Synthesis

**Step 9.1.** For: real unplug UAF/hang in a core ALSA path; maintainer-
written; v2 fixed a hole the author found (receive); merged for 7.4;
tiny; the buggy disconnect code is in this tree; applies cleanly on top
of the close-path work cancel that 7.3.6 already has. Against: no
dedicated bug report on this patch, `ops->close` can still run after the
driver frees hardware, and an in-flight trigger callback can still race
the new trigger-down. Those limits are the same class of gap PCM's
disconnect state does not fully close either, and they do not erase the
window this patch does close.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. The flag, trigger-down, and work
   cancel follow the existing close path. v2 added the missing receive
   gate. In mainline since the 7.4 pull. No separate `Tested-by`.
2. Fixes a real bug that affects users? PASS. Open MIDI across
   `snd_card_disconnect()` still drains and triggers after the driver
   has freed its resources.
3. Important issue? PASS. Use-after-free or a blocked close on device
   unplug. Severity HIGH.
4. Small and contained? PASS. Two files, one internal `bool`, the
   disconnect and the gates that make it effective.
5. No new features or APIs? PASS. Internal structure field only.
6. Can apply to the local tree? PASS. `git apply --check` succeeded,
   with a 3-line offset from the already-backported close-path cancel.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it to this 7.3.6 tree. The core leaves a running
rawmidi stream up across card disconnect, and the following close still
talks to hardware the driver is freeing. The fix is the same shape as
PCM's disconnect state, it is small, and it applies here.

Verification:
- [Phase 1] Parsed the supplied message: only Link and Iwai's Signed-
  off-by. No Fixes, Reported-by, Cc stable, or syzbot tag.
- [Phase 1] Body describes missing trigger-down, pending work
  cancellation, and access gating at disconnect.
- [Phase 2] Diff inventory matches the lore v2 patch: +1 field,
  trigger/drain/close/receive gates, disconnect sets the flag then
  `ops->trigger(0)`, `cancel_work_sync`, `wake_up`.
- [Phase 2] Read `close_substream`, `snd_rawmidi_receive`,
  `snd_rawmidi_drain_output`, and `snd_rawmidi_input_event_work` in this
  tree. Receive schedules `event_work` only while holding
  `substream->lock`.
- [Phase 3] `git blame` on `snd_rawmidi_dev_disconnect`: wake-only loop
  is `0914f7961bab` (2012). Trigger `opened` checks are `219df32faec9`
  (2008).
- [Phase 3] `git log --oneline -30 -- sound/core/rawmidi.c
  include/sound/rawmidi.h`: no disconnect-flag commit. `b8824d0fb9e51`
  is the separate close-path UAF fix and is already applied.
- [Phase 3] `git log -1 --format=%B 463a20fd3481d`: opened and runtime
  are paired under `substream->lock`.
- [Phase 4] Fetched v2 from lore
  (`20260903150816.1917831-1-tiwai@suse.de`). v1 note is the added
  receive check. Thread has no replies.
- [Phase 4] 7.4 pull `87ecdgc246.wl-tiwai@suse.de` lists this commit.
  `git log -1 --format='%ci' v7.3` is 2026-10-18, before that pull
  (2026-10-23).
- [Phase 4] Read `bcd2000_disconnect`: `snd_card_disconnect` then free
  USB resources then `snd_card_free_when_closed`. CVE-2026-98316 mail is
  the separate bcd2000 locking fix.
- [Phase 4] "give up draining output" (2026-09-20) is an independent
  syzbot drain-timeout fix, not a fixup of this patch.
- [Phase 5] `snd_card_disconnect` calls `snd_device_disconnect_all`
  after swapping file ops. `snd_device_disconnect_all` walks devices in
  reverse. `SNDRV_DEV_SEQUENCER` is disconnected before
  `SNDRV_DEV_RAWMIDI`.
- [Phase 5] `snd_midi_input_event` calls `snd_rawmidi_kernel_read`,
  which calls `snd_rawmidi_input_trigger(1)` and does not take
  `open_mutex`. `register_mutex` in `rawmidi.c` is only used by
  lookup/register/disconnect.
- [Phase 5] `active_sensing` is cleared in `open_substream` and set in
  `snd_rawmidi_output_params` when `no_active_sensing` is clear. Close
  then writes `0xfe` through `snd_rawmidi_kernel_write`.
- [Phase 5] `snd_card_file_add` returns `-ENODEV` when `card->shutdown`
  is set. Read and write loops also bail out on `card->shutdown`.
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile `SUBLEVEL = 6`.
  Grep found no `disconnected` in `rawmidi.c` or `rawmidi.h`.
- [Phase 6] `git apply --check` on the v2 diff: exit 0. Hunks for
  receive and disconnect applied at offset 3.
- [Phase 8] Failure mode verified from `close_substream` plus
  `bcd2000_disconnect` ordering: drain/trigger/active sensing run at
  release after URBs are freed. UNVERIFIED: no public stack trace
  attached to this specific core patch; the UAF is inferred from that
  ordering and from the driver-level CVE, not from a KASAN report naming
  `snd_rawmidi_dev_disconnect`.
- [Phase 8] UNVERIFIED: did not trace every sequencer subscriber
  callback that `snd_seq_kernel_client_dispatch` can invoke while
  `cancel_work_sync` runs under `open_mutex`. The direct event-work
  callees do not take that mutex, and close already cancels this work
  under the same mutex.

**YES**

 include/sound/rawmidi.h |  1 +
 sound/core/rawmidi.c    | 18 ++++++++++++------
 2 files changed, 13 insertions(+), 6 deletions(-)

diff --git a/include/sound/rawmidi.h b/include/sound/rawmidi.h
index 4154035af4142..d812f70725bdd 100644
--- a/include/sound/rawmidi.h
+++ b/include/sound/rawmidi.h
@@ -86,6 +86,7 @@ struct snd_rawmidi_substream {
 	bool opened;			/* open flag */
 	bool append;			/* append flag (merge more streams) */
 	bool active_sensing;		/* send active sensing when close */
+	bool disconnected;		/* already disconnected */
 	unsigned int framing;		/* whether to frame input data */
 	unsigned int clock_type;	/* clock source to use for input framing */
 	int use_count;			/* use counter (for output) */
diff --git a/sound/core/rawmidi.c b/sound/core/rawmidi.c
index 9ef2c0e95b673..3124a272abf06 100644
--- a/sound/core/rawmidi.c
+++ b/sound/core/rawmidi.c
@@ -208,14 +208,14 @@ static int snd_rawmidi_runtime_free(struct snd_rawmidi_substream *substream)
 
 static inline void snd_rawmidi_output_trigger(struct snd_rawmidi_substream *substream, int up)
 {
-	if (!substream->opened)
+	if (!substream->opened || substream->disconnected)
 		return;
 	substream->ops->trigger(substream, up);
 }
 
 static void snd_rawmidi_input_trigger(struct snd_rawmidi_substream *substream, int up)
 {
-	if (!substream->opened)
+	if (!substream->opened || substream->disconnected)
 		return;
 	substream->ops->trigger(substream, up);
 	if (!up)
@@ -254,7 +254,8 @@ int snd_rawmidi_drain_output(struct snd_rawmidi_substream *substream)
 
 	scoped_guard(spinlock_irq, &substream->lock) {
 		runtime = substream->runtime;
-		if (!substream->opened || !runtime || !runtime->buffer)
+		if (!substream->opened || !runtime || !runtime->buffer ||
+		    substream->disconnected)
 			return -EINVAL;
 		snd_rawmidi_buffer_ref(runtime);
 		runtime->drain = 1;
@@ -537,7 +538,7 @@ static void close_substream(struct snd_rawmidi *rmidi,
 	if (--substream->use_count)
 		return;
 
-	if (cleanup) {
+	if (cleanup && !substream->disconnected) {
 		if (substream->stream == SNDRV_RAWMIDI_STREAM_INPUT)
 			snd_rawmidi_input_trigger(substream, 0);
 		else {
@@ -1154,7 +1155,7 @@ int snd_rawmidi_receive(struct snd_rawmidi_substream *substream,
 	struct snd_rawmidi_runtime *runtime;
 
 	guard(spinlock_irqsave)(&substream->lock);
-	if (!substream->opened)
+	if (!substream->opened || substream->disconnected)
 		return -EBADFD;
 	runtime = substream->runtime;
 	if (!runtime || !runtime->buffer) {
@@ -2066,8 +2067,13 @@ static int snd_rawmidi_dev_disconnect(struct snd_device *device)
 		struct snd_rawmidi_substream *s;
 
 		list_for_each_entry(s, &rmidi->streams[dir].substreams, list) {
-			if (s->runtime)
+			scoped_guard(spinlock_irq, &s->lock)
+				s->disconnected = true;
+			if (s->runtime) {
+				s->ops->trigger(s, 0);
+				cancel_work_sync(&s->runtime->event_work);
 				wake_up(&s->runtime->sleep);
+			}
 		}
 	}
 
-- 
2.53.0

