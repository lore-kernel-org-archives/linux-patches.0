Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875326;
	b=1Ujx6prf67I0YSM9iUMN5XSXhh50XE5lZiVa/K4b6lvoLa0cPTWPABl9zLNhk+MXgoBQ
	 N+y44V5IlpEgjnkXlQIM93HFghl3ApEOReDD+cX91hMoPUZ4x1sTSD5lyv+B78VAx4h3S
	 QN1j1n1Fkw3EP4s8nJdTGBkIFfEWd5x69fGialOMoS7T+I78CcJ1mQvZNQFAMISsZAIT7
	 qsh+HHus3C7DlS0zAqUTvtBXevFeraodXxQLTlE2HBQa1ayPzDGimgI3L1rYTJqJoyW6F
	 Q9M8otoPF9snV9Rln/D1Ljg7PpEEKyrHVsu/+I9Wyjqvmq5AdTXR7rIGejyK3d3Xw7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=/pyqyUvec2D2/oEEP2GIHDV83mfJVq92TBbTuX2Nhcs=;
	b=bVCkh4xAw7mLIwm4WLKGes1W0Y6l/eUz0FRawEcD5xy0XqP+DNwtaLot0gw8qKeODG0+
	 gTdKvjMCwYQJ0BbLhnXkTqqPiYRqZi03MINKQGodxeUIZcNxpNrMYCkTU/m45z36Pd/2g
	 1NQDPMBSaeUftKi24dGnD9U3MJtzICK/btZnUBoTZSfGW+KBhumc2QhEVoyUlfKmhffjN
	 Wwjojv6AzqTEy3VifxRHESsa/TGynC4VhG8SmgRSXNchRtkgPKa6szze2/KZRW8zv81OF
	 pY1V0QlcvPhXCvw7bqUesQjA5exFhh+EM4Gbho318yGmgWvvGQyuwffiWsP0MyO5RSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbXdxstp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8708F608D3D8;
	Mon, 21 Dec 2026 17:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZbXdxstp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B7FC1F000D9;
	Mon, 21 Dec 2026 17:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875326;
	bh=/pyqyUvec2D2/oEEP2GIHDV83mfJVq92TBbTuX2Nhcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZbXdxstp8usC7PMFsjMtgx/6RBCKS+nhuA3nKHOnOaOybrkA087dlhhRg/hA4OhCt
	 V8SoU4cJnVoegKsP97OwWVgx3RUmlpPw2BaTXw6Ci5KK3U4mhLFzTAipFqIlMrIcYq
	 9YYcAP6RMjYGhtWztgGP+Pck0bKCQI2P6otE9aUUsz4DKnFQive9S4cpa91g9pNPqc
	 wf1LbmwnCyHB1E4JJ8pzdpg4gtkEXexVSknCvUJl3ODUYqSf8Mjvj5iT/CVHl88c/0
	 2367pK/sRh42pdDqw5wvz3ARvQBiGrA3GJJqGVzxne6X0tIg2YSLyruUFivlETdky4
	 SAMhWKgqTuadw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nicolas Chauvet <kwizart@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: usb-audio: Add quirk for Logitech HD Pro Webcam c920
Date: Mon, 21 Dec 2026 12:07:53 -0500
Message-ID: <20261221171316.1184659-1158-sashal@kernel.org>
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

From: Nicolas Chauvet <kwizart@gmail.com>

[ Upstream commit d602fe6d26c923b1e6193f5a96bfd7b8fbce5027 ]

Quirky device sample:
  usb 5-2: new high-speed USB device number 2 using xhci_hcd
  usb 5-2: New USB device found, idVendor=046d, idProduct=08e5, bcdDevice= 0.0c
  usb 5-2: New USB device strings: Mfr=0, Product=2, SerialNumber=0
  usb 5-2: Product: HD Pro Webcam C920
   ...
  uvcvideo 5-2:1.0: Found UVC 1.00 device HD Pro Webcam C920 (046d:08e5)
  uvcvideo 5-2:1.1: Failed to set UVC probe control : -32 (exp. 26).
  usb 5-2: current rate 16000 is different from the runtime rate 32000
  usb 5-2: reset high-speed USB device number 2 using xhci_hcd
  usb 5-2: current rate 16000 is different from the runtime rate 32000
  usb 5-2: current rate 16000 is different from the runtime rate 32000
  usb 5-2: current rate 16000 is different from the runtime rate 32000

Signed-off-by: Nicolas Chauvet <kwizart@gmail.com>
Link: https://patch.msgid.link/20261016094404.13802-1-kwizart@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ALSA: usb-audio: Add quirk for Logitech HD Pro Webcam c920"
(upstream d602fe6d26c92) go into 7.3.y?

**Answer: yes.** It is a two-line hardware quirk for a very common
webcam. Two things to know before queuing it:

1. **It needs a hand fix.** The trailing context line comes from the
   Brio 100 quirk (a46d9d8ed0e85), which is not in 7.3.6. Plain `patch`
   fails. At fuzz 3 it reports success but puts the entry at line 2526,
   next to the Cambridge Audio entries, which is the wrong place. Either
   put the two lines in by hand after the 0x08ca (Quickcam Fusion)
   entry, or take a46d9d8ed0e85 first. That one is also a standalone
   two-line quirk.
2. **It quietly removes a delay the C920 gets today.** The quirk table
   stops at the first match. Right now 046d:08e5 matches the Logitech-
   wide entry and gets a 1 ms delay after each control message
   (`QUIRK_FLAG_CTL_MSG_DELAY_1M`). The new device entry carries only
   `QUIRK_FLAG_GET_SAMPLE_RATE`, so the C920 loses that delay. The other
   Logitech entries in the table repeat `CTL_MSG_DELAY_1M` for this
   reason, so this omission may be an oversight. Mainline has the same
   behaviour and nothing has been reported against it so far.

## Phase 1: Commit message
- **1.1** Subsystem is `ALSA: usb-audio`. The verb is "Add quirk", so
  this is a hardware workaround.
- **1.2** Tags: author SoB (Nicolas Chauvet), `Link:` to patch.msgid
  20261016094404.13802-1-kwizart@gmail.com, and an SoB from Takashi
  Iwai, the ALSA maintainer. There are no Reported-by, Tested-by, Fixes
  or Cc: stable tags.
- **1.3** The log shows the C920 (046d:08e5) printing "current rate
  16000 is different from the runtime rate 32000" again and again, with
  a USB device reset in between. The device answers the sample-rate
  read-back (UAC1 GET_CUR SAMPLING_FREQ) with a wrong value.
- **1.4** Not a hidden fix. It is an openly stated device workaround.

## Phase 2: Diff
- **2.1** `sound/usb/quirks.c`, 2 lines added, one entry in the
  `quirk_flags_table` data table. No code changes.
- **2.2** Before: the C920 falls through to the Logitech-wide entry, so
  it gets `CTL_MSG_DELAY_1M`, and `set_sample_rate_v1()` does the
  GET_CUR read-back and warns on a mismatch. After: the device entry
  matches first, the read-back is skipped (`sound/usb/clock.c:497`), and
  the C920 no longer gets the 1 ms delay.
- **2.3** Category: hardware quirk. The read-back is only a check. The
  rate is still set with SET_CUR, and errors from that are still
  returned.
- **2.4** About as small as a change gets. The only risk is the lost
  delay described at the top.

## Phase 3: Git history
- **3.1** The neighbouring entries go back to 2021 (4d4dee0aefec3, the
  commit that introduced `quirk_flags`) and 2024 (d6e6b9218ced5). The
  flag and the lookup code have been stable for years.
- **3.2** No Fixes: tag. The Logitech-wide delay came from 54a2a3898f469
  (2020): "requests like get/set frequency return as failed despite
  actually succeeding", seen on 3 of 3 Logitech devices tried.
- **3.3** Standalone patch, not part of a series. The 7.3.y stable
  releases already carry similar quirk backports to this file, including
  b732d57875d8f, a GET_SAMPLE_RATE quirk for the PreSonus AudioBox whose
  only symptom was log noise.
- **3.4** The author is an outside contributor. The subsystem maintainer
  applied it.
- **3.5** No code prerequisites. Only the context line from
  a46d9d8ed0e85 is missing.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds only v1. The one reply is from Takashi Iwai:
  "Applied to for-next branch". No objections and no stable nomination.
- **4.2** The maintainer handled it directly.
- **4.3** No separate bug report. The commit log is the evidence.
- **4.4** No related ALSA patches. A lore search for C920 found an
  unrelated uvcvideo patch, "media: uvcvideo: add device entry for
  Logitech C920 (046d:08e5)", from Nov 22–23. It found no regression
  reports about this quirk.
- **4.5** No discussion on the stable list found.

## Phase 5: Code semantics
- **5.1** No functions change. The new data is read by
  `snd_usb_init_quirk_flags_table()` and checked in
  `set_sample_rate_v1()`.
- **5.2** The table is read once at probe, through
  `snd_usb_audio_create()` → `snd_usb_init_quirk_flags()`. The flag is
  only checked on the UAC1 rate-set path, which runs each time a stream
  is configured.
- **5.3** With the flag set, the GET_CUR read-back is skipped. Without
  the delay flag, `snd_usb_ctl_msg_quirk()` no longer sleeps 1 ms after
  control messages for this device.
- **5.4** Any C920 user hits this path when they open the microphone.
- **5.5** The same GET_SAMPLE_RATE pattern appears more than 30 times in
  the table, including Logitech ConferenceCam Connect (0x084c) and MS
  Lifecam.

## Phase 6: This tree
- **6.1** The tree is v7.3.6. There is no 08e5 entry, and the flag, the
  lookup and the Logitech-wide entry (line 2593) are all present.
- **6.2** Does not apply cleanly; see point 1 at the top.
- **6.3** No other fix for this device is in the tree.

## Phase 7: Subsystem
- USB audio class driver. Its importance is driver-level, but the C920
  is one of the most widely used webcams. The file sees frequent quirk
  additions.

## Phase 8: Impact and risk
- **8.1** Affects C920 (046d:08e5) owners only.
- **8.2** Triggers every time the microphone stream is configured.
- **8.3** Repeated warnings, and a read-back request the firmware
  answers wrongly. Severity is low to medium. I could not confirm that
  audio is actually broken without the patch.
- **8.4** Small benefit for many users. Risk is very low: one data entry
  for one device, the same as mainline. The lost 1 ms delay is the only
  regression path.

## Phase 9: Synthesis
**For:** a device quirk in an existing driver, which is an accepted
stable exception; two lines of data; applied by the maintainer; and
7.3.y has already taken an equivalent GET_SAMPLE_RATE-only quirk.

**Against:** the visible symptom is mainly log noise; the patch needs a
hand context fix; and it drops `CTL_MSG_DELAY_1M` for this device.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. The author's log implies it was
   tested on the device; there is no Tested-by tag.
2. Fixes a real bug: PASS. The device firmware answers the rate read-
   back wrongly.
3. Important issue: borderline, but covered by the quirk exception.
4. Small and contained: PASS, 2 lines.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS with a trivial context fix.

**Exception category:** hardware quirk.

## Verification
- [Phase 1] Read the upstream commit d602fe6d26c92: the tags are as
  listed above.
- [Phase 2] Read `set_sample_rate_v1()` in `clock.c`: the flag only
  skips the read-back, and the mismatch path only logs a warning.
- [Phase 2/5] Read `snd_usb_init_quirk_flags_table()`: it returns on the
  first match, so the device entry replaces the Logitech-wide
  `CTL_MSG_DELAY_1M` (local line 2593, also present in mainline).
- [Phase 3] `git log -S`: the Logitech-wide delay came from
  54a2a3898f469; its rationale is quoted above.
- [Phase 3] `git log v7.3..HEAD`: b732d57875d8f, a GET_SAMPLE_RATE
  quirk, is already in 7.3.y.
- [Phase 4] `b4 dig -a`: v1 only. The thread mbox has Takashi's "Applied
  to for-next branch."
- [Phase 4] lei search on lore: no follow-up or regression report for
  the ALSA quirk.
- [Phase 6] `git describe HEAD` gives v7.3.6. There is no 08e5 entry,
  and a46d9d8ed0e85 is not an ancestor of HEAD.
- [Phase 6] `git apply --check` fails, and so do `-C1` and `patch -F2`.
  `patch -F3` "succeeds" at line 2526, which is the wrong place.
- [Phase 6] `an/linus-next` has no later change to the C920 entry.
- UNVERIFIED: whether the C920 microphone actually fails without the
  patch, or only logs warnings.
- UNVERIFIED: whether any C920 unit needs the 1 ms control-message
  delay.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c7ab7284ae5dd..799dc45b8c053 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2447,6 +2447,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_CTL_MSG_DELAY_1M),
 	DEVICE_FLG(0x046d, 0x08ca, /* Logitech Quickcam Fusion */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIC_RES_384),
+	DEVICE_FLG(0x046d, 0x08e5, /* Logitech HD Pro Webcam c920 */
+		   QUIRK_FLAG_GET_SAMPLE_RATE),
 	DEVICE_FLG(0x046d, 0x094c, /* Logitech Brio 100 */
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIC_RES_384),
 	DEVICE_FLG(0x046d, 0x0991, /* Logitech QuickCam Pro */
-- 
2.53.0

