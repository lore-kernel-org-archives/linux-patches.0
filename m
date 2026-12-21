Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874980;
	b=aqBdzVmk0Z9Ou6neQLqusRvlrlmo+wq7ERFsLrChjtHp1w/rZfS2o3+yAE/krnVXaXb4
	 dTXP3/cpxHcIUNRndLOP3ctPF7bmlCouTMVkUqLjoJHlVtgiZa80XVWANYRkJuQDJk4Ym
	 z+YlCpYDci+bmG+gHL8jObumsMFgKXqwKrxbvonS8TUjq6k8qIs/FnwD2FGBtqUCkiDuh
	 JB6MHg92XilEH7eQv7b3umu1UrReSa46JMRXM3tY/vRO7O+pn1thtLnPQ5yUOOXj7+dJR
	 178+raMxVnLSk3DB5QdDEKAkg1w72XsJEmp8W3igfOItNVm+CGfLF/usB2PcED3M51w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=8qEZLZF4yK3Clpjc0TrIIwVYOQA0EBuBaqDm5yMZWqY=;
	b=3eQRZB4P1i01U5E062nlkEy3Gm9C6dMzfIDgW+Do0yOQ4GPDw2X6BX6VnRFV2kU592of
	 z/C12+43HCsuUDSU1a8Ph3XXvafKE2BtefR5u9/3op0CwLjJYBB+x8Cr1fktiGgH79XWJ
	 7q7ztKiRA8dh32cJTear+tkCl40gfBOgAJk6y2DofuuutvN4KHYV+aj9Zsu8aLn3Eyc9u
	 8kZhBcWB7udNgAk/JOZ0QUuZ69LKSabZKeUotew5Hol6TZhnaWev/84GhBYOKlXnDWgIV
	 zbk9zjyw4znDxa5W+88qZNWe8INcMp9Usi6MTd5i5iZi3C6pjqaCbwBj8iwBMTYeZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipq5DUUZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D05C6086826;
	Mon, 21 Dec 2026 17:43:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ipq5DUUZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8809D1F000D9;
	Mon, 21 Dec 2026 17:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874980;
	bh=8qEZLZF4yK3Clpjc0TrIIwVYOQA0EBuBaqDm5yMZWqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ipq5DUUZ0SvCg0VQH6wa5nHuLB+K1uUqU6QPD0fULwXEGpAYPDIcDI2Wl2juOq4n4
	 L7XWgWRSuomnzGHGFYGBsaqYd8q1d5vzdA1oAAWBd4bD2SZpKTmsd/O38obVdGhqxp
	 3syMq3RKINepvmXXEOvB6DHQoScVd9rj+keeMn1f538HiDom05nulhKoQXMX0Chnky
	 rP4ojl//auxHnGp61AhFh7iaBDTMRoVuNnqzqeu9Qin7nqjNx8AXzOZ12sROeVYInx
	 zEHcQ/xaNcaimAnaACyqTrfWf88i31I64TLxkrBCKK5hcp3FPOPLX6o9YpbKTLJdrx
	 C8Dt7gQDBZEQg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shawn Rainey <rainey.shawn+kaudio@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: add quirk for Novation UltraNova (1235:0011)
Date: Mon, 21 Dec 2026 12:04:48 -0500
Message-ID: <20261221171316.1184659-973-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Shawn Rainey <rainey.shawn+kaudio@gmail.com>

[ Upstream commit 31ce8c24dfc8210e80ff610b35e5465cf2066323 ]

The device reports vendor-specific class on all interfaces, so the
standard parser rejects it and no card is created.  Add a composite
quirk with fixed audio and raw-MIDI layouts.  The id table entry
matches interface 0 only so that the vendor control interfaces (2/3)
are left unbound for userspace access.

The endpoints advertise no synchronization and the device provides no
feedback; both streams are locked to the USB SOF.  The playback entry
is marked USB_ENDPOINT_SYNC_SYNC so that generic sync-EP detection
does not pair the capture data endpoint (0x82) as implicit feedback
for the output stream; the capture entry needs no override, as its
.ep_idx = 1 already keeps it out of sync-EP detection.

Verified on hardware: audio duplex at both supported rates, raw MIDI
in/out, and complete patch dumps as SysEx on the MIDI endpoints.

Signed-off-by: Shawn Rainey <rainey.shawn+kaudio@gmail.com>
Link: https://patch.msgid.link/20261023122513.1025684-1-rainey.shawn+kaudio@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 31ce8c24dfc82 ("ALSA: usb-audio: add quirk for Novation
UltraNova (1235:0011)") go to 7.3.y?

Yes. It is a self-contained quirk-table entry for an existing driver.
Without it the UltraNova gets no sound card on this tree, and the patch
applies cleanly here.

## Phase 1: Commit message

- **1.1 Subject:** `ALSA: usb-audio:`, verb "add quirk". It enables a
  device that the generic parser cannot handle.
- **1.2 Tags:** Author SoB (Shawn Rainey), `Link:` to the v2 posting,
  maintainer SoB (Takashi Iwai). There is no Fixes:, Reported-by:,
  Tested-by: or Cc: stable. The author states the hardware testing in
  the body.
- **1.3 Body:**
  - All interfaces report vendor-specific class, so the standard parser
    rejects the device and no ALSA card is created.
  - The fix is a composite quirk with fixed audio formats on interface 0
    and raw-byte MIDI on interface 1.
  - The table entry matches only interface 0, so vendor interfaces 2 and
    3 stay free for userspace.
  - Playback is marked `SYNC_SYNC` so the generic sync-EP code does not
    pair capture EP 0x82 as implicit feedback.
  - The author reports testing on real hardware: duplex audio at 44.1
    and 48 kHz, raw MIDI in and out, and SysEx dumps.
- **1.4 Hidden fix?** It is not hidden. It is an explicit hardware-
  enablement quirk, which is a stable exception category.

## Phase 2: Diff

- **2.1** One file, `sound/usb/quirks-table.h`, with 63 lines added and
  none removed. It is a single new entry in the `usb_audio_ids` table.
- **2.2** Before, 1235:0011 had no entry, so `snd-usb-audio` did not
  bind and the device was unusable. After, interface 0 matches and the
  composite quirk sets up:
  - a playback format: S16_LE, 4 channels, EP 0x01;
  - a capture format: S24_3LE, 2 channels, EP 0x82, `ep_idx=1`;
  - raw MIDI on interface 1.
- **2.3** Category (h), a hardware quirk / device ID addition.
- **2.4** It only matches this VID/PID, so no other device is affected.
  The structure copies the neighbouring Twitch (1235:0018) and Saffire 6
  (1235:0010) entries. The `SYNC_SYNC` and `ep_idx` choices are
  explained, and they match what `snd_usb_audioformat_set_sync_ep()`
  does in this tree (see Phase 5).

## Phase 3: Git history

- **3.1 / 3.2** Not applicable. This is a new entry with no buggy commit
  and no Fixes: tag.
- **3.3** The recent history of the file is all quirk additions and
  fixes. Mininova (1235:001e, b2e9d2cbbb71b) is a similar Novation
  entry. No prerequisites.
- **3.4** The author is an outside contributor. The patch was applied by
  the ALSA maintainer, Takashi Iwai.
- **3.5** No dependencies. Everything the entry uses already exists in
  this tree:
  - `USB_DEVICE_INTERFACE_NUMBER` (`include/linux/usb.h:1077`);
  - the `QUIRK_DATA_COMPOSITE`, `QUIRK_DATA_AUDIOFORMAT` and
    `QUIRK_DATA_RAW_BYTES` macros (quirks-table.h);
  - the `ep_idx`, `ep_attr`, `maxpacksize` and `rate_table` fields of
    `struct audioformat` (card.h).

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found v1 (2026-10-22) and v2 (2026-10-23). The
  committed version is v2, the latest.
  - v2 changelog: `.ep_idx = 1` was set on capture, because leaving it
    at 0 made the sync-EP code treat capture as playback. `SYNC_SYNC`
    was dropped from capture. Both changes came from review feedback,
    and the author re-tested on hardware.
- **4.2** linux-sound and LKML were on Cc. Takashi Iwai replied "Applied
  now. Thanks."
- **4.3** No external bug report. The trigger is simply plugging the
  device in.
- **4.4** It is a standalone patch, not part of a series.
- **4.5** No stable discussion found, and no NAKs.

## Phase 5: Code semantics

- **5.1 / 5.2** No functions change; it is data only. The entry is used
  by `usb_audio_probe()` through the USB core's id matching.
  `create_composite_quirk()` (`sound/usb/quirks.c:36`) builds each sub-
  quirk and claims interface 1 with `usb_driver_claim_interface`.
- **5.3 / 5.4** In this tree, `snd_usb_audioformat_set_sync_ep()`
  (`sound/usb/pcm.c:356-363`) returns early in both cases:
  - when `fmt->ep_idx > 0`, which covers the capture entry;
  - for playback with `attr == USB_ENDPOINT_SYNC_SYNC`, which covers the
    playback entry.

  So the behaviour described in the commit message holds here. The path
is reached by USB enumeration of this one device.
- **5.5** The Twitch and Saffire 6 entries for the same vendor use the
  same composite pattern.

## Phase 6: This tree

- **6.1** The tree is v7.3.6. There is no 1235:0011 entry today, and no
  other driver in `drivers/` or `sound/` claims that ID. The usb-audio
  fixed-endpoint quirk machinery is present.
- **6.2** `git apply --check` on the upstream patch succeeds: "Hunk #1
  succeeded at 2167 (offset -192 lines)". The context (end of the Twitch
  entry, start of the Mininova entry) matches exactly.
- **6.3** The upstream commit is not an ancestor of HEAD, and no other
  UltraNova support exists in this tree.

## Phase 7: Subsystem

- **7.1** ALSA USB audio. The change is limited to one device
  (peripheral), inside a widely used driver.
- **7.2** `quirks-table.h` is very active, and quirk additions are
  routinely backported.

## Phase 8: Impact and risk

- **8.1** Only owners of a Novation UltraNova are affected.
- **8.2** Plugging the device in. Today no card is created.
- **8.3** The device is completely unusable as an audio or MIDI
  interface on Linux. That is a hardware-enablement failure, not a
  crash.
- **8.4** The benefit is that a real device starts working. The risk is
  very low: data only, matched to a single VID/PID, reviewed by the
  maintainer through one revision, and tested on hardware.

## Phase 9: Synthesis

- **For backporting:** it is a classic quirk for an existing driver,
  small, data-only and device-scoped. It was tested on hardware, applied
  by the maintainer, applies cleanly, and needs nothing else.
- **Against:** it adds a 63-line table entry rather than a one-line ID.
  That size is normal for fixed-format USB audio quirks.
- **Stable rules:**
  1. Obviously correct and tested: PASS (hardware-verified, and the
     sync-EP logic was checked in this tree).
  2. Real bug: PASS (the device has no driver binding).
  3. Important: PASS under the hardware-quirk exception.
  4. Small and contained: PASS (63 lines, one table entry).
  5. No new features or APIs: PASS (quirk exception, no userspace API
     change).
  6. Applies to this tree: PASS.
- **Exception category:** hardware quirk / device-ID addition to an
  existing driver.

## Verification

- [Phase 1] Read the full commit message of upstream 31ce8c24dfc82: two
  SoBs and a Link:, no other tags.
- [Phase 2] Diff: +63 lines in `sound/usb/quirks-table.h`, one new
  composite entry.
- [Phase 3] `git merge-base --is-ancestor 31ce8c24dfc82 HEAD`: not in
  this tree. `git describe --contains` gives next-20261027.
- [Phase 3] Grepped this tree: `USB_DEVICE_INTERFACE_NUMBER`, the quirk
  macros and all `struct audioformat` fields used are present.
- [Phase 4] `b4 dig -a`: v1 and v2 found, and v2 is the committed
  version. The v2 changelog explains the `ep_idx` and `SYNC_SYNC`
  changes made after review.
- [Phase 4] `b4 dig -m`: the thread holds Takashi Iwai's "Applied now",
  with no objections.
- [Phase 5] `sound/usb/pcm.c:356-363`: confirmed the early returns for
  `ep_idx > 0` and for playback with `SYNC_SYNC`.
- [Phase 5] `sound/usb/quirks.c:36-70`: confirmed the composite quirk
  creates each sub-quirk and claims the other listed interfaces.
- [Phase 6] `git describe HEAD`: v7.3.6. `git apply --check`: applies
  cleanly at offset -192.
- [Phase 6] No existing 1235:0011 binding anywhere under `drivers/` or
  `sound/`.
- **UNVERIFIED:** I did not run a build on this tree. Every field and
  macro the entry uses is already used by other entries in the same
  file. I also did not test with the hardware myself; the testing claim
  is the author's.

**YES**

 sound/usb/quirks-table.h | 63 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/sound/usb/quirks-table.h b/sound/usb/quirks-table.h
index 6fa49f87ff39d..9f5b06ebdfc8e 100644
--- a/sound/usb/quirks-table.h
+++ b/sound/usb/quirks-table.h
@@ -2167,6 +2167,69 @@ YAMAHA_DEVICE(0x7010, "UB99"),
 		}
 	}
 },
+{
+	/*
+	 * Novation UltraNova: vendor-specific class descriptors, fixed
+	 * audio and MIDI layouts.  Only the audio and MIDI interfaces
+	 * (0 and 1) are grabbed; the vendor control interfaces (2/3)
+	 * are left unbound for userspace access.
+	 */
+	USB_DEVICE_INTERFACE_NUMBER(0x1235, 0x0011, 0),
+	QUIRK_DRIVER_INFO {
+		.vendor_name = "Novation",
+		.product_name = "UltraNova",
+		QUIRK_DATA_COMPOSITE {
+			{
+				QUIRK_DATA_AUDIOFORMAT(0) {
+					/* playback */
+					.formats = SNDRV_PCM_FMTBIT_S16_LE,
+					.channels = 4,
+					.iface = 0,
+					.altsetting = 1,
+					.altset_idx = 1,
+					.attributes = UAC_EP_CS_ATTR_SAMPLE_RATE,
+					.endpoint = 0x01,
+					.ep_attr = USB_ENDPOINT_XFER_ISOC |
+						   USB_ENDPOINT_SYNC_SYNC,
+					.maxpacksize = 392,
+					.rates = SNDRV_PCM_RATE_44100 |
+						 SNDRV_PCM_RATE_48000,
+					.rate_min = 44100,
+					.rate_max = 48000,
+					.nr_rates = 2,
+					.rate_table = (unsigned int[]) {
+						44100, 48000
+					}
+				}
+			},
+			{
+				QUIRK_DATA_AUDIOFORMAT(0) {
+					/* capture */
+					.formats = SNDRV_PCM_FMTBIT_S24_3LE,
+					.channels = 2,
+					.iface = 0,
+					.altsetting = 1,
+					.altset_idx = 1,
+					.attributes = UAC_EP_CS_ATTR_SAMPLE_RATE,
+					.endpoint = 0x82,
+					.ep_idx = 1,
+					.ep_attr = USB_ENDPOINT_XFER_ISOC,
+					.maxpacksize = 294,
+					.rates = SNDRV_PCM_RATE_44100 |
+						 SNDRV_PCM_RATE_48000,
+					.rate_min = 44100,
+					.rate_max = 48000,
+					.nr_rates = 2,
+					.rate_table = (unsigned int[]) {
+						44100, 48000
+					}
+				}
+			},
+			{ QUIRK_DATA_RAW_BYTES(1) },
+			QUIRK_COMPOSITE_END
+		}
+	}
+},
 {
 	USB_DEVICE(0x1235, 0x001e),
 	QUIRK_DRIVER_INFO {
-- 
2.53.0

