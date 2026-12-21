Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874352;
	b=fyDYzOqQMi8H5snPfLkG5zE0PDAIfVeokioWOW0lEOt3oIivkYyuSgiDIUe2amik2SOI
	 rCbhkLfRQ9wbp4Y+M7RHOqHVxPf7Wn/0GuiT1lFBkWNmoHupdlW8FCUP9M2r0uootAkRD
	 kAAo3yYhIq91Ovg9Wcm2bNfKJpKNwBCBn97b0W0JE3yp7tmRNR1OTNNiLj2GA+LbBP8Wn
	 HKxz/RqmSkCrtltnBiUJoGnJJTLXAWhcqROwnuMpQmPdeNmd2pZlG/1Sz6BBagXvHPdWV
	 A9sNA30PnOnO2/LsBvBg6JQx2J1vHP1f5E94n/CnbnrgYCOV0/H4J04lnIkMwWMxZcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=rQBtH3lHa1MFHpcrQ3Z3hx9o+CgeFLROuAWVjb4H/Os=;
	b=gt7B3howl8epgA/Y5UtaKjlxCErBraipajSM+4SjY9Xni5yFNDb7zO0G6LFayd9dh/Ab
	 +dLT2KPMS/S91GKjo2sXdc09gbqoJaBjNHupBAqdbv+/uR36OgmotHEBc2Dv9bCxDgYut
	 XPxcc5Q1PToqqv/UsaXbU3ImgFBYCLeP5yTXGTxlcHZOj4T+O6wfoR+HLiWlayTO7c2QP
	 DXEmUpr27QDOMf7r6vHlyir9Xysr8UzrLAf7KcwC2vwks1XjrzEaMk1n0z1ihe16BOlmx
	 mtkLIzelMDdo1iKd9sDiALm8mJRKnnqR/UuaKzr5UfafBriE4rnTLiw4C+KunqugNMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBqMHwgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41752610BD52;
	Mon, 21 Dec 2026 17:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FBqMHwgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1E451F000E7;
	Mon, 21 Dec 2026 17:32:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874351;
	bh=rQBtH3lHa1MFHpcrQ3Z3hx9o+CgeFLROuAWVjb4H/Os=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FBqMHwgpm1HddQMV9kLdFGZANKD9bxCs8TGfv9INUfpfxNh6v3WxdbzOnvnDTb35B
	 Gh+2iwJOvDknlJFSpqLT5iT5oGarKDHgdwNWNJ4DBLgsJQuBxJYugq8j7FTTo9pmr8
	 7KqTBKiNRG42dKq0M9Y3egh4wwPQMsVK1s5aIruxIWDR7PtpaDveMFU7QKB+R004lh
	 amMa8fk36r36PP6nfm9N/GnwjHRqAU4wixvRSLqYY/mgxfkp/wBmhRqFNkTNZWRuu3
	 3QLbE5oqnETniADz6hSi4ANpafG5ulZDZGGKMFqRWleuIkIWzcSlQ1hYO6/QxM4jE2
	 kJM6uIexOTSgQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zak Brighton Knight <zakbrightonknight@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ALSA: usb-audio: Skip probe-time interface setup for MSI MAG X570S ALC4080
Date: Mon, 21 Dec 2026 11:58:49 -0500
Message-ID: <20261221171316.1184659-614-sashal@kernel.org>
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

From: Zak Brighton Knight <zakbrightonknight@gmail.com>

[ Upstream commit 379ba557f555245eb9cb6c2a9d7a1eef704c786f ]

The Realtek ALC4080 USB audio on the MSI MAG X570S Tomahawk Max WiFi
(USB ID 0db0:a073, the same ID as the MAG X570S Torpedo Max mixer map)
has six streaming interfaces with 68 altsettings in total. For each of
them, __snd_usb_parse_audio_interface() switches the interface to alt 0,
initialises pitch and the sample rate and switches back, which costs
about 64 ms per altsetting here, mostly spent inside usb_set_interface().
Probing the card therefore takes about 6.4 seconds, on every boot.

That setup is redundant with snd_usb_endpoint_prepare() at stream-open
time, so set QUIRK_FLAG_SKIP_IFACE_SETUP for this device.

Tested on 7.2.11 with the equivalent quirk_flags=0db0:a073:skip_iface_setup
module option, re-probing the device via its sysfs "authorized"
attribute: probe time went from 6.45 s to 0.57 s, all 68 altsettings
are still listed in /proc/asound/cardX/stream*, and playback and
capture work.

Assisted-by: LLM
Signed-off-by: Zak Brighton Knight <zakbrightonknight@gmail.com>
Link: https://patch.msgid.link/20261026140934.3575940-1-zakbrightonknight@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ALSA: usb-audio: Skip probe-time interface setup for MSI MAG
X570S ALC4080" go to v7.3.6?

**Short answer:** yes. It is a two-line quirk-table entry that uses a
quirk flag this tree already has, and it applies cleanly. It cuts a
6.4-second sound-card probe on every boot to 0.57 seconds for one MSI
motherboard audio device. The risk is limited to that one USB ID.

## Phase 1: Commit message

- **1.1 Record:** Subsystem `ALSA: usb-audio`. Verb "Skip". Intent: set
  QUIRK_FLAG_SKIP_IFACE_SETUP for USB ID 0db0:a073 (Realtek ALC4080 on
  MSI X570S boards).
- **1.2 Record:** Tags present:
  - `Assisted-by: LLM`
  - `Signed-off-by:` Zak Brighton Knight (author) and Takashi Iwai (ALSA
    maintainer)
  - `Link: https://patch.msgid.link/20261026140934.3575940-1-
    zakbrightonknight@gmail.com`
  - No Reported-by, Tested-by, Fixes or Cc: stable. The author tested it
    themselves (described in the body).
- **1.3 Record:** The device has 6 streaming interfaces with 68
  altsettings. For each altsetting, `__snd_usb_parse_audio_interface()`
  calls `usb_set_interface()` and initialises pitch and sample rate, at
  about 64 ms each. Card probe takes about 6.4 s on every boot. The
  author tested on 7.2.11 using the
  `quirk_flags=0db0:a073:skip_iface_setup` module option:
  - probe time dropped from 6.45 s to 0.57 s
  - all 68 altsettings still listed
  - playback and capture work
- **1.4 Record:** Not a disguised fix. It is an openly described
  hardware workaround for a device-specific probe delay.

## Phase 2: Diff analysis

- **2.1 Record:** `sound/usb/quirks.c`, +2 lines, one `DEVICE_FLG()`
  entry in `quirk_flags_table[]`. Single-file, surgical.
- **2.2 Record:**
  - Before: the device gets the per-altsetting probe-time setup.
  - After: `stream.c` hits `if (chip->quirk_flags &
    QUIRK_FLAG_SKIP_IFACE_SETUP) continue;` and skips it.
  - Stream-open setup in `snd_usb_endpoint_prepare()` is unchanged.
- **2.3 Record:** Category (h), hardware quirk-table entry.
- **2.4 Record:** Obviously correct: a table entry for a flag that
  already exists. The entry is placed in sorted order (between 0x0d8c
  and 0x0e0b). Any regression would be limited to devices with USB ID
  0db0:a073.

## Phase 3: Git history

- **3.1 Record:** The flag and its `stream.c` check came from
  38c322068a26a ("ALSA: usb-audio: Add QUIRK_FLAG_SKIP_IFACE_SETUP"),
  contained in v7.0-rc2. That commit also enabled the flag for all
  Focusrite devices. A second user, af79b081ce332 (SMSL USB DAC), is
  also in this tree.
- **3.2 Record:** No Fixes: tag. 38c322068a26a is the prerequisite, and
  it is present.
- **3.3 Record:** Upstream is 379ba557f5552 in linux-next/master, a
  standalone v1. Recent quirks.c history in v7.3.y already includes
  similar quirk-only entries, for example b732d57875d8f (PreSonus
  sample-rate read-back) and 658109ba39303 (Logitech C200).
- **3.4 Record:** The author is an occasional contributor. The
  maintainer, Takashi Iwai, applied it.
- **3.5 Record:** No further dependencies. linux-next has no later
  change to the flag's semantics: the `-G SKIP_IFACE_SETUP` search shows
  only the three commits above.

## Phase 4: Mailing list

- **4.1 Record:** `b4 dig -a` finds only v1 (2026-10-26). The thread has
  two messages: the patch, and Takashi's "Applied now. Thanks." on
  2026-10-27. No objections and no stable discussion.
- **4.2 Record:** Sent to Takashi Iwai, with Cc to Jaroslav Kysela and
  linux-sound. The right maintainers.
- **4.3 Record:** There is no separate bug report. The author is also
  the reporter and tester.
- **4.4 Record:** Not part of a series.
- **4.5 Record:** A lei search for the subject found only the original
  patch and Takashi's reply; the other hits were unrelated. Nothing on
  stable.

## Phase 5: Code semantics

- **5.1 Record:** No functions are modified. It is table data, read when
  the card is probed.
- **5.2 / 5.3 Record:**
  - The flag is checked in `__snd_usb_parse_audio_interface()`
    (`stream.c:1258`), which runs when the card is probed.
  - I confirmed in this tree that `snd_usb_endpoint_prepare()`
    (`endpoint.c:1473`) does the same work at stream open:
    `endpoint_set_interface`, `snd_usb_init_pitch` and
    `init_sample_rate`. So the setup being skipped is redundant, as the
    commit says.
- **5.4 Record:** The delay hits every boot and every re-plug for anyone
  with this board.
- **5.5 Record:** The same flag is used for Focusrite (vendor-wide) and
  the SMSL DAC. The same ID already has a mixer map in `mixer_maps.c`
  ("MSI MAG X570S Torpedo Max"), so the ID is known and in use in this
  driver.

## Phase 6: This tree

- **6.1 Record:** `git describe` is v7.3.6. The flag, its `stream.c`
  check and its quirk_flags name string are all present.
- **6.2 Record:** `git apply --check` passes (Hunk #1 at offset -262
  lines). Clean apply.
- **6.3 Record:** There is no existing entry for 0db0:a073 in
  `quirk_flags_table`.

## Phase 7: Subsystem

- **7.1 Record:** USB audio driver, peripheral but widely used. Onboard
  ALC4080 is common on AMD X570S boards.
- **7.2 Record:** The quirk table is actively maintained, and quirk
  entries regularly go to stable.

## Phase 8: Impact and risk

- **8.1 Record:** Only owners of MSI X570S boards that report USB ID
  0db0:a073.
- **8.2 Record:** Happens on every boot and every re-probe. No user
  action needed.
- **8.3 Record:** About 6 s of extra probe time on every boot. No crash
  or corruption. Severity is low to medium: a real, user-visible
  hardware misbehaviour.
- **8.4 Record:**
  - Benefit: moderate, about 6 s saved per boot for affected users.
  - Risk: very low. Two lines, one device ID, a flag that is already
    used elsewhere, and author-tested for playback and capture.

## Phase 9: Synthesis

- **9.1 Evidence for:**
  - Hardware quirk using an existing flag.
  - Applies cleanly.
  - Maintainer applied it.
  - Measured, large improvement, tested by the author.
  - The same kind of change has been taken before.

  **Evidence against:**
  - The issue is a delay, not a crash.
  - Only one tester, on one board.

  **Unresolved:** whether other boards sharing this ID behave
differently.
- **9.2 Stable rules:**

  | # | Criterion | Result |
  |---|---|---|
  | 1 | Obviously correct and tested | PASS (author-tested; trivial
  table entry) |
  | 2 | Fixes a real bug | PASS (measured 6.4 s probe stall) |
  | 3 | Important issue | Not a crash, but covered by the quirk
  exception below |
  | 4 | Small and contained | PASS (+2 lines) |
  | 5 | No new features or APIs | PASS (the flag already exists) |
  | 6 | Applies to this tree | PASS |

- **9.3 Record:** Exception category: hardware quirk/workaround in a
  quirk table.
- **9.4 Record:** Backport.

## Verification
- [Phase 1] Read the commit message of upstream 379ba557f5552 (linux-
  next/master).
- [Phase 2] `git show --stat`: `sound/usb/quirks.c` only, +2 lines.
- [Phase 3] `git log -S SKIP_IFACE_SETUP`: flag added by 38c322068a26a
  (in v7.0-rc2); SMSL user af79b081ce332 is in HEAD.
- [Phase 3] `git log HEAD..linux-next/master` on `stream.c`,
  `usbaudio.h` and `endpoint.c`: no change to the flag's semantics.
- [Phase 4] `b4 dig -a`: v1 only. `b4 dig -m`: two messages, Takashi
  applied it, no objections.
- [Phase 4] lei subject search: no stable-list discussion.
- [Phase 5] `stream.c:1258` skip check confirmed. `endpoint.c`
  `snd_usb_endpoint_prepare()` does the interface, pitch and rate setup.
- [Phase 5] `mixer_maps.c:749` already maps 0db0:a073 (MSI MAG X570S
  Torpedo Max).
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` succeeds.
- UNVERIFIED: that every board using 0db0:a073 behaves like the tested
  Tomahawk Max WiFi. Same chip and ID, so this is likely but not tested.

**YES**

 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 799dc45b8c053..7ce242ba0461d 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2577,6 +2577,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_CTL_MSG_DELAY_1M | QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x0d8c, 0x0102, /* C-Media CM6206 */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
+	DEVICE_FLG(0x0db0, 0xa073, /* MSI MAG X570S Tomahawk/Torpedo Max (ALC4080) */
+		   QUIRK_FLAG_SKIP_IFACE_SETUP),
 	DEVICE_FLG(0x0e0b, 0xfa01, /* Feaulle Rainbow */
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x0ecb, 0x205c, /* JBL Quantum610 Wireless */
-- 
2.53.0

