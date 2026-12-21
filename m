Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874695;
	b=DngPMF9OfclytSxsWTL2Rh1Oj2ErAuMlar23y7ywYSzEIUHK+K0s2JjGgQVn6P5FRJRq
	 fPgxOA4Az5UgCZdPkQv8t4oP6mIXGR62zqLn8l/ahAKOzrk8ves4isulfPXuQN4L1f9G8
	 BjczY9DK/KUzDZCB7dRj8pJwa9Y2syuBedi+lOI+qWtbWPog+HbDHnsdKYgN58h4WYvdI
	 JwqO9xGlxjpxPfGKgDxpzfr2gtutj5rta5eVDVcN0+APYI1KEAv0jOPynHaaVXR3r44yb
	 Aim9xmVfkj4Nm+XD8vMhG8HOT5Q/BlRpSWZTJyYFBWyuT+tvYDa8gUuJYN6eCsc6a9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874695;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hy1DPDLcEHd4yj3axQLBO5aTn/82xb2nSACZZwYMDsQ=;
	b=zCAdDAv83AThJmDiIUlnQ5pxue/UDI3Af5P0vtYvbXp1n3xRFhcuE9Q0KdG6Zii1linc
	 TqRck7KTfpx/cPwh2w7T29QQSv77eOKZxm/f7vH5e/J2Q//UU1vftuGH+VHhdMKjY6KuQ
	 AyCr4FMJiSUO7A1ZmTq+KN8QPrGfDT7/TbWcsep7paPsHzclLF2nYpcO1Jdn1g1ZvBAiP
	 QpVHum8bqvCY8l4O6jRxojK0tbGWq3CunVvX3r79ilZUiRxAV24rYQPh1nth93DRK/hO8
	 aHhYkUqym4Bbjp/AglXJr0FpPkz9yrmOyXqJzPDphLO4LiHxXEFLG7zZwu01HmzqzuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtTriwzd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A78606B98C;
	Mon, 21 Dec 2026 17:38:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VtTriwzd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647221F000DC;
	Mon, 21 Dec 2026 17:38:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874695;
	bh=hy1DPDLcEHd4yj3axQLBO5aTn/82xb2nSACZZwYMDsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VtTriwzdIURPtaUNGmnLGw0ckRioWi+2KnfSfYM/0ZBWDljF8efF5s6tKd6zuLoyT
	 DBUEQq0sUFXtcnUUSVJle8AVTVltP1WfDj8EBaHvkYfeG08E4D3CcL/hVWjgR75CKL
	 35G2/A7AvwGZfdrrJwJZWhYSJqFDZul89flqhyEl+D+BbZpScwipPkV3TxMzCoOsXn
	 RDPAR8azjohLyTJdxw7QQLr4QpZ0uEhAomGjU6BjIDr4B0a7PEcAMzGhaCYaBrZOwW
	 +l9gTHnJTIbicnKCcwuDBJ+dwwihG3mADVU0pNF3a9Ai1K5Hl3ZpXa65YNeIgMuBkE
	 M/wZeoa3gIVLg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lianqin Hu <hulianqin@vivo.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ALSA: usb-audio: Add iface reset and delay quirk for RYDZ Technology Piva AC20
Date: Mon, 21 Dec 2026 12:02:05 -0500
Message-ID: <20261221171316.1184659-810-sashal@kernel.org>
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

From: Lianqin Hu <hulianqin@vivo.com>

[ Upstream commit 031d437699ce693e4008acfca28b5f477839d1b7 ]

Setting up the interface when suspended/resuming fails on this card.
Adding a reset and delay quirk will eliminate this problem.

usb 1-1.4.1: New USB device found, idVendor=0bda, idProduct=8808
usb 1-1.4.1: New USB device strings: Mfr=1, Product=2, SerialNumber=3
usb 1-1.4.1: Product: Piva AC20.
usb 1-1.4.1: Manufacturer: RYDZ Technology
usb 1-1.4.1: SerialNumber: 202511241125

Signed-off-by: Lianqin Hu <hulianqin@vivo.com>
Link: https://patch.msgid.link/20261110020058.31037-1-hulianqin@vivo.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `031d437699ce6` to the checked-out Linux v7.3.6
tree.** The Piva AC20 has a reported suspend/resume interface-setup
failure. The patch adds its exact USB ID to an existing two-flag
workaround. It applies cleanly, and a before-and-after build confirmed
that the compiled quirk table gains exactly the intended entry. Recovery
on physical hardware remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **Subsystem:** `ALSA: usb-audio`. **Action:** Add an interface-
reset and delay quirk for the RYDZ Technology Piva AC20. |
| 1.2 | All trailers, in order: `Signed-off-by: Lianqin Hu
<hulianqin@vivo.com>`, `Link:
https://patch.msgid.link/20261110020058.31037-1-hulianqin@vivo.com`,
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. There are no reporter,
tester, reviewer, acknowledgment, `Fixes`, or stable trailers. |
| 1.3 | Hu reports that interface setup fails across suspend/resume and
says reset plus delay resolves it. The USB enumeration identifies the
manufacturer, model, and `0bda:8808`. The message gives no failing
kernel version, error code, firmware diagnosis, or before-and-after test
log. |
| 1.4 | The subject says “Add,” but the body identifies a concrete
failure on existing hardware. The addition activates a workaround in a
driver that already handles USB audio. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One file, `sound/usb/quirks.c`, one hunk, **+2/−0**. The only
change is an initializer in `quirk_flags_table[]`. No function changes.
|
| 2.2 | Before the patch, the built-in table supplies neither flag for
`0bda:8808`. Afterward, card initialization matches that exact ID and
sets `QUIRK_FLAG_FORCE_IFACE_RESET` and `QUIRK_FLAG_IFACE_DELAY`. |
| 2.3 | **Hardware workaround.** On the last stop of a USB OUT endpoint,
the reset flag marks the endpoint and its interface for setup on the
next prepare. Preparation can then deselect and reselect the streaming
alternate setting. The delay flag adds `msleep(50)` after each
successful `usb_set_interface()` in the endpoint helper. A cached
alternate-setting match returns before the sleep. |
| 2.4 | The ID matches the device log, and the same flag pair has local
precedents. The principal behavioral cost is additional setup latency
for the matched ID, including ordinary stream restarts. The patch
changes no shared timing default or public API. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame on both sides of the insertion identifies existing entries
for other products. It cannot date the onset of the AC20 failure. Blame
and release ancestry date the delay-flag implementation to
`1f074fe569870` in v5.15 and the OUT-endpoint reset logic to
`67df411db3f02` in v6.2. Both are ancestors of this checkout. |
| 3.2 | No `Fixes:` target to follow. Neither implementation commit is
identified as introducing the AC20 failure. |
| 3.3 | Local file history includes the same flag pair for the JKY Q2A
(`8c63f59dcf474`) and Generic USB Headphone (`b5e24d6377f90`). A
similarly named upstream RYDZ headphone patch (`b4b7f5f8beabe`) covers
`0124:0c36`, a different ID. |
| 3.4 | Author-filtered history shows Lianqin Hu regularly contributes
USB-audio quirks, including the Q2A and XIBERIA K03S changes. The local
`MAINTAINERS` file lists signatory Takashi Iwai as a SOUND maintainer. |
| 3.5 | The candidate references no prerequisite. The table macro, both
flags, the lookup, and both endpoint behaviors are present locally. The
candidate builds as a standalone change. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submission by exact patch ID. Its revision
search found one standalone v1. The retrieved thread contains two
messages. Iwai accepted the patch without requesting changes. Neither
message raises an objection or proposes it for stable. [Original
submission](https://lore.kernel.org/linux-
sound/20261110020058.31037-1-hulianqin@vivo.com/) · [Maintainer
reply](https://lore.kernel.org/linux-sound/87tslpuful.wl-tiwai@suse.de/)
|
| 4.2 | The original recipients included both listed SOUND maintainers,
Jaroslav Kysela and Takashi Iwai, along with `linux-sound`, `linux-
kernel`, and the author. Iwai’s reply confirms acceptance. The thread
contains no independent review or hardware-test report. |
| 4.3 | The linked submission is the device report. Its log identifies
one AC20. An archive search found no separate report establishing
failure frequency or the number of affected users. |
| 4.4 | The submission has no numbered series or companion patch. An
author-and-model search returned the original submission. |
| 4.5 | Stable-list searches for `Piva AC20` and `0bda:8808` returned no
messages. No stable-specific objection or nomination was found. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | No function is added or modified. The table consumer is
`snd_usb_init_quirk_flags_table()`. The relevant runtime functions are
`snd_usb_endpoint_stop()`, `snd_usb_endpoint_prepare()`, and
`endpoint_set_interface()`. |
| 5.2 | The default probe path is `usb_audio_probe()` →
`snd_usb_audio_create()` → `snd_usb_init_quirk_flags()` → table lookup.
Playback STOP and SUSPEND reach `snd_usb_endpoint_stop()` through
`stop_endpoints()`. The USB PCM prepare callback prepares the sync
endpoint when present and the data endpoint. |
| 5.3 | The lookup ORs the matching flags into `chip->quirk_flags`.
Endpoint stop marks setup state. Endpoint prepare consumes it and calls
`endpoint_set_interface()`, which issues the USB request and applies the
delay. The generic USB suspend handler already marks endpoints for
preparation, so the evidence does not establish that a missing reset
alone caused the AC20 failure. |
| 5.4 | A process with access to the PCM device can reach the prepare
path through `SNDRV_PCM_IOCTL_PREPARE`. The USB driver propagates an
error selecting the streaming alternate setting back through PCM
prepare. This verifies a user-visible failure path. The report does not
identify the exact failing call on the AC20. |
| 5.5 | The local table already uses the identical pair for AB13X USB
Audio, TTGK Technology USB-C Audio, and XIBERIA K03S, among others.
These are precedents for the implementation. |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138e`.
The driver and both handlers exist. The local table has neither an AC20
entry nor a `0bda` vendor-wide fallback. The neighboring `0bda:498a`
entry matches a different product. |
| 6.2 | `git apply --check --verbose` succeeded with a **−264-line
offset**. No hunk edits or prerequisite backports are needed. The
affected object compiled with the original upstream hunk applied. |
| 6.3 | Searches of local USB-audio code and path-limited history found
no equivalent AC20 fix. A comparison of the compiled tables
independently confirmed that the original lacked this ID. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, ALSA USB audio. The driver serves USB audio
devices, while this change is restricted by vendor and product ID.
[Local driver configuration](/home/sasha/linux-cve/sound/usb/Kconfig:13)
|
| 7.2 | The subsystem is actively maintained. The 20 most recent local
`sound/usb/` changes include device quirks, mixer fixes, and
synchronization fixes. The two mechanisms used here predate that recent
work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected population is users of `0bda:8808` with `snd-usb-audio`
enabled or loaded. The workspace’s saved `.config` disables this driver,
so I explicitly selected it for the isolated object build. |
| 8.2 | The reported trigger is suspend/resume with the AC20. A process
with PCM-device access can exercise stream preparation. Trigger
frequency and an unprivileged way to initiate the reported power
transition were not established. |
| 8.3 | **MEDIUM severity.** The reported failure prevents interface
setup for the affected audio device. The evidence supports a functional
audio failure, with no reported system crash, corruption, or security
impact. |
| 8.4 | **High benefit for affected users, low regression risk.**
Restoring interface setup matters to AC20 users. The known trade-off is
an extra alternate-setting cycle when required and 50 ms per successful
interface change on the matched device. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 | **For:** identified hardware, a concrete failure, an exact ID
match, existing workaround implementations, maintainer acceptance, clean
application, and a verified compiled entry. **Against:** added setup
latency on the matched device. **Unresolved:** first affected release,
failure frequency, and physical before-and-after confirmation. |
| 9.2 | The six requested criteria are assessed below against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9). |
| 9.3 | **Hardware-quirk exception applies.** The local rules explicitly
include hardware quirks among qualifying fixes. |
| 9.4 | The backport is warranted for this checkout. It supplies the
missing device-specific workaround without importing driver changes. |

| Stable criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | **PASS** | The exact ID and both
compiled flag bits were tested against the original build. Physical
suspend/resume recovery remains unverified. |
| 2. Fixes a real user-affecting bug | **PASS** | The author reports
failed interface setup and supplies the device’s USB identification. |
| 3. Important issue | **PASS** | Device functionality is impaired
across a power transition. Hardware quirks expressly qualify. |
| 4. Small and contained | **PASS** | Two added lines in one existing
table. |
| 5. No new feature or API | **PASS** | The entry selects two existing
driver behaviors. |
| 6. Applies to the local tree | **PASS** | Clean apply check and
successful patched-object build against v7.3.6. |

### Verification

- **Phase 1:** Located the candidate by subject in path-limited history
  and read the full Git object. Its subject, body, device identifiers,
  and three trailers match the supplied message.
- **Phase 2:** Inspected `git show --stat --patch`, the `DEVICE_FLG`
  definition, the matching loop, and the endpoint handlers. This
  verified the two-line scope, exact match, reset condition, and 50 ms
  delay. [Table lookup](/home/sasha/linux-cve/sound/usb/quirks.c:2739) ·
  [Interface change](/home/sasha/linux-cve/sound/usb/endpoint.c:917) ·
  [OUT-endpoint stop](/home/sasha/linux-cve/sound/usb/endpoint.c:1692)
- **Phase 3:** Ran line-limited `git blame` on the local table,
  candidate parent, and flag handlers. Checked release boundaries and
  local ancestry with `git merge-base --is-ancestor`. Inspected file-,
  function-, and author-scoped history, sibling diffs, and the SOUND
  maintainer entry. [Maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25610)
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read both
  archived messages. Direct web retrieval failed. `b4` recovered the
  thread, and `lei` completed the model, author, and stable-list
  searches.
- **Phase 5:** Semcode was unavailable. `git grep` and direct source
  reads traced probe, suspend, stop, prepare, and the userspace ioctl.
  The suspend handler independently marks setup state. [Probe-time
  flags](/home/sasha/linux-cve/sound/usb/card.c:710) · [Endpoint
  suspend](/home/sasha/linux-cve/sound/usb/endpoint.c:985) · [Endpoint
  prepare](/home/sasha/linux-cve/sound/usb/endpoint.c:1473) · [PCM
  ioctl](/home/sasha/linux-cve/sound/core/pcm_native.c:3460)
- **Phase 6:** Verified the release with `git describe HEAD` and the
  Makefile. Searched the tree and history for the ID, model, and vendor
  fallback. Dry-ran the upstream diff, then built `quirks.o` before and
  after applying it to a temporary copy. `objdump` and `objcopy`
  verified **203 → 204 rows including the sentinel**, with exactly one
  added ID `0x0bda8808`, flag mask `0x100800`, and every prior ID/flag
  pair retained in order. The reviewed checkout remained unmodified.
- **Phase 7:** Read the USB-audio Kconfig and inspected the 20 latest
  path-limited subsystem commits to establish driver scope and
  maintenance activity.
- **Phase 8:** Checked the saved configuration, PCM error propagation,
  USB timing code, and attached USB IDs. No AC20 was attached. Hardware
  recovery, incidence, first affected version, and the device’s internal
  failure mechanism remain **unverified**.
- **Phase 9:** Checked the local stable rules and confirmed the
  candidate is reachable from a mainline release-candidate tag. The
  decision rests on the reported failure, local implementation, and
  exact-match test.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index bab30b0a4b223..d94422e1b424f 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2565,6 +2565,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M),
 	DEVICE_FLG(0x0bda, 0x498a, /* Realtek Semiconductor Corp. */
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE | QUIRK_FLAG_MIXER_CAPTURE_MIN_MUTE),
+	DEVICE_FLG(0x0bda, 0x8808, /* RYDZ Technology Piva AC20 */
+		   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 	DEVICE_FLG(0x0c45, 0x6340, /* Sonix HD USB Camera */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x0c45, 0x636b, /* Microdia JP001 USB Camera */
-- 
2.53.0

