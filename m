Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873496;
	b=UudunDeWEedZZAxdsUgUS1TTIQUoVXjTRLtRCs1GZ84ENwnwicvViFbOUwwnC7zTl7Ff
	 oKyQmP5BmdpYAldjs5Ge+Z27t4giibHeB4X8r5oqvaXpg+I92BHbd4SjdnfA5pcyw2ANy
	 eeiGlZks9dIDxIIe28+cOZmGlWP7ZoSmvzHdLgbFWJlpSq9otpqkw9nZn/RB5mZ1t/EYX
	 tnq8x9tzNlZeAmhHxCb6SmGhbHL5ydOipWKpAE2PWrZCnJ487Zn/AOKZibzLaBoX1OAAU
	 lgYdYI1MPcYaP22Cje9w2lEweah8DDj0RXjSy4JEYVXfiNm6ggl0z3zvN0G7/iJIVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=GqCaGHzZwNZ5IsexlC4rO0vd79Y+49UDAtVdbq2NgCo=;
	b=FU5DEjE4ZdYC3WVszmXBnO+nqGXBuVggIZmNbRai9bOniOuz3wwdSngIBdeA/DffHU6H
	 XMrlm/9Dhr1+1taV+fHWx6Q7OxTNpsJdOSWg20L9fkfG6clmwlXZ8L1dsA1dfLA9V00Ku
	 Gltc9YuzOOC5ZXKnuFpe7HOYbaRjcAUUKbyZuLzvGaSBx6QsGOXkQHUhBtsn2caSmK6Ng
	 9fXiq3W8WFKG7Hkx9uRrtK9Go56ZW0xKTdERArNdEAqKXP/ioG5+Jvg3yCiinVY0x4cmt
	 NKYhxtbXr+oaTREfVf87Mdd7IVlFLH8MZbAgKAzbCNBcuhs3ZQJzT2VWW5VQeNCLCDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5XCNq9b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B326073B65;
	Mon, 21 Dec 2026 17:18:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d5XCNq9b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24B041F008B3;
	Mon, 21 Dec 2026 17:18:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873496;
	bh=GqCaGHzZwNZ5IsexlC4rO0vd79Y+49UDAtVdbq2NgCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d5XCNq9bFN9BkibBGSH/xS8P7bp5013bBJJkR3L0LpjCsCBHq3yTS11ymH/EznHyQ
	 SwvTGHfbArF90uvWJqXaOjJaM1Q9v+dVnPHNO2mtlkjBkblFsYiytv/t3DXTm0a7xZ
	 JDQakYW45AJExkWinckJg3fGqbTBHwlExaJYqtP0uXUs6P+nJRHsTRWKPK2rxYTGPg
	 92zh4sj28XVKSDyZ7Rw2kUTS9FkZTVHmxrmbNaGMZQ3PIyZG1VxDykwjfnrvdQobcA
	 OxO9krIv73874v1boshxr7AyGHtafsmd76Jn/6z02/SF0QYwEt0FNuDLrwwrKVXG6l
	 eeXXFGo81MhYg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Wood <d01.devel@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] media: em28xx: complete frames from non-interlaced sources
Date: Mon, 21 Dec 2026 11:51:16 -0500
Message-ID: <20261221171316.1184659-161-sashal@kernel.org>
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

From: David Wood <d01.devel@gmail.com>

[ Upstream commit fb14bf6eaf13e15bf6e539c869351a8d5fe61f68 ]

Non-interlaced 60 Hz sources, such as the 240p output of classic game
consoles, produce 262 lines per field with no half-line offset, so every
field has the same parity. The TVP5150 tracks such a signal without
trouble (locked, 60 Hz, vertical line count 524 instead of 525) but
reports the same field ID for every field, and the em2860 forwards that
in its field-start header. On an EM2860/TVP5150 reference design
(eb1a:5051) fed by a NES, 112 of 113 consecutive headers in a 6 s stream
carry field ID 1 (bottom); the lone top-field header is the first one.

finish_field_prepare_next() only completes a buffer and starts the next
one when a top field arrives, so with such a source no frame is ever
delivered: streaming starts, the first buffer never finishes, and the
application sits in select() until it times out. Disturbing the cable
briefly loses sync, yields a stray top-field header and lets a single
frame through -- the "one frame, then it freezes" symptom.

Track the previous field ID. When a header repeats the ID of the field
before it, give the new field the opposite parity instead of taking the
ID literally, so consecutive fields are woven into a frame the same way
a genuine top/bottom pair is. Interlaced streams alternate IDs and are
unaffected. A dropped field in one now lands two bottom fields in the
same buffer, which the copy path already tolerates, and the following
top field starts a new frame as before.

With this the NES streams at 29.9 fps with a stable, correctly woven
picture. Each frame holds two consecutive progressive source frames, so
an application that wants the source's 60 fps back can bob-deinterlace.

Signed-off-by: David Wood <d01.devel@gmail.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: media: em28xx: complete frames from non-interlaced sources
(upstream fb14bf6eaf13e)

**Local tree:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6)

### Phase 1: Commit message forensics
- **1.1** Subsystem `media: em28xx:`. The verb is "complete", which here
  means the driver never delivers frames from a 240p source, so this is
  a fix for a functional failure.
- **1.2** Tags:
  - Author's SoB: David Wood.
  - Maintainer's SoB: Hans Verkuil, who applied it.
  - No Reported-by, Tested-by, Reviewed-by, Acked-by, Link, Fixes or Cc:
    stable.
- **1.3** Bug and symptom:
  - Mechanism: 240p sources (NES and other classic consoles) produce
    fields that all have the same parity. The TVP5150 locks on but
    reports the same field ID every time, and the em2860 passes it
    through. In a 6 s stream, 112 of 113 headers were "bottom".
  - Effect: `finish_field_prepare_next()` only finishes a buffer when a
    top field arrives, so no frame is ever delivered and the application
    blocks in `select()` until it times out.
  - Variant: disturbing the cable produces one stray top field, giving
    the "one frame, then it freezes" symptom.
  - Testing: the author tested on real hardware (eb1a:5051) and got 29.9
    fps.
- **1.4** This is a real functional bug: capture stalls completely with
  a valid input signal the decoder has locked on.

### Phase 2: Diff analysis
- **2.1** Two files, +25/-2.
  - Adds `em28xx_set_field_parity()`.
  - Changes two lines in `process_frame_data_em28xx()`.
  - Adds a one-line reset in `em28xx_start_analog_streaming()` and a new
    field `last_field_id` in `struct em28xx_v4l2`.
  - One driver, surgical change.
- **2.2** Before the change, parity is always `!(id & 1)`. After it:
  - If the ID repeats the previous one, the new field gets the opposite
    of the current parity.
  - Otherwise the parity is taken from the ID as before.
  - `last_field_id = -1` at stream start means the first header is
    always taken at face value.
- **2.3** This is a logic fix in the frame-assembly state machine, close
  to a hardware workaround: the bridge reports a constant field ID and
  the driver needs to cope.
- **2.4** Quality and risk:
  - With alternating IDs, `field_id != last_field_id` always holds, so
    normal interlaced streams take exactly the old path.
  - When one field is lost from an interlaced stream, behaviour changes.
    I traced both cases:
    - **Lost bottom field** (IDs 0,1,0,0,1): two bottom fields land in
      one buffer, as the commit says.
    - **Lost top field** (IDs 0,1,1,0): the repeated 1 is treated as top
      and starts a new frame, then the real top field finishes that
      frame with only one field filled. That is a one-frame glitch,
      after which the stream resynchronises.
  - So the regression risk is a cosmetic, transient glitch on interlaced
    streams that are already losing data. No memory-safety impact,
    because the copy path clamps writes to the buffer length.
  - The em25xx path is untouched.

### Phase 3: Git history
- **3.1** The blamed lines (`v4l2->top_field = !(data_pkt[2] & 1)` and
  the top-field-only frame completion) come from Frank Schaefer's
  commits f0e38230b3b1e5 (2014) and e04c00d985c62a / 227b7c90671624
  (2012). The behaviour has been there for about 12 years and is present
  in this tree.
- **3.2** No Fixes: tag. This is a long-standing limitation, not a
  regression.
- **3.3** Recent em28xx commits in this tree are lifetime/UAF fixes and
  do not touch this code. The patch is a standalone single patch, not
  part of a series.
- **3.4** The author is a one-off contributor. The patch was applied by
  the media maintainer, Hans Verkuil.
- **3.5** No prerequisites. `git apply --check` on v7.3.6 succeeds with
  every hunk at offset -1.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds only v1 (https://patch.msgid.link/2026091822
  0743.2043647-1-d01.devel@gmail.com). The saved thread mbox contains
  just the patch: no replies, no objections, no stable request.
- **4.2** `b4 dig -w` shows it was sent to mchehab@kernel.org and linux-
  media@vger.kernel.org.
- **4.3** No separate bug report. The evidence is the author's own
  measurements in the commit message.
- **4.4 / 4.5** A lei search of recent em28xx threads shows no related
  or follow-up patches and no stable discussion of this one.

### Phase 5: Code semantics
- **5.1** Changed functions: the new `em28xx_set_field_parity()`, plus
  `process_frame_data_em28xx()` and `em28xx_start_analog_streaming()`.
- **5.2** `process_frame_data_em28xx()` is called from
  `em28xx_urb_data_copy()` (em28xx-video.c:950) for all non-em25xx
  bridges. That runs from URB completion during any analog capture.
- **5.3 / 5.4** `top_field` drives `finish_field_prepare_next()`, then
  `finish_buffer()`, then `vb2_buffer_done()`. It is reachable by any
  user who streams from an em28xx analog device fed a 240p source.
- **5.5** `process_frame_data_em25xx()` sets `top_field` the same way
  but is not changed. That is consistent with the commit's scope.

### Phase 6: Local tree
- **6.1** The buggy code is present verbatim (em28xx-video.c:733 and
  780/787). The board `eb1a:5051`
  (`EM2860_BOARD_TVP5150_REFERENCE_DESIGN`, sold as Ion Video 2 PC MKII
  / StarTech svid2usb23) is in em28xx-cards.c:3073.
- **6.2** Applies cleanly.
- **6.3** No other fix for this is present. Upstream has no follow-up
  fixes to this commit through origin/master.

### Phase 7: Subsystem
- **7.1** `drivers/media/usb`, a widely used class of cheap USB
  composite-video capture devices. Criticality is in the peripheral-to-
  important range.
- **7.2** The driver is mature and gets occasional fixes.

### Phase 8: Impact and risk
- **8.1** Affects users of em28xx analog capture devices with non-
  interlaced 240p sources. Capturing retro consoles is a very common use
  for these devices.
- **8.2** Triggered deterministically on every stream from such a
  source.
- **8.3** Failure mode: capture never delivers a frame and the
  application hangs waiting. The device is completely unusable for that
  input. Severity is MEDIUM-HIGH functional; no crash.
- **8.4** Benefit is medium-high for affected users. Risk is low: about
  25 lines, interlaced steady state unchanged, and the worst case is a
  one-frame cosmetic glitch on a lost top field.

### Phase 9: Synthesis
**For backporting:**
- Fixes a total, reproducible capture stall on real hardware with a
  common class of input.
- Small and contained to one driver.
- Tested on hardware by the author and applied by the media maintainer.
- Applies cleanly to 7.3.6, with no follow-up fixes upstream.
- The bug is old, so it affects this tree.

**Against:**
- Not a crash, security or corruption fix. It is arguably a "never
  worked" case.
- No review replies on the list.
- A slightly different transient glitch when an interlaced stream loses
  a top field.

**Stable rules checklist:**
1. Obviously correct and tested: PASS. I traced the logic myself, and
   the author tested on real hardware.
2. Fixes a real bug: PASS. The capture never completes a frame.
3. Important issue: PASS, borderline. It is a device-unusable functional
   failure that behaves like a hardware-quirk workaround.
4. Small and contained: PASS (+25/-2, one driver).
5. No new features or APIs: PASS. No userspace-visible interface
   changes.
6. Applies to the local tree: PASS (clean, offset -1).

**Exception category:** close to a hardware workaround. The
decoder/bridge reports a constant field ID for valid non-interlaced
input.

### Verification
- [Phase 1] Read the full commit message of fb14bf6eaf13e and listed its
  tags: only the author's and Hans Verkuil's SoBs.
- [Phase 2] Read the diff and the surrounding local code (em28xx-
  video.c:540-830). Traced field ID sequences 0,1,0,0,1 and 0,1,1,0
  through the old and new logic, with the results under 2.4.
- [Phase 2] Confirmed `em28xx_copy_video()` and `em28xx_copy_vbi()`
  clamp to `buf->length`, so the changed parity handling has no memory-
  safety impact.
- [Phase 3] `git blame`: the lines come from f0e38230b3b1e5 (2014) and
  e04c00d985c62a / 227b7c90671624 (2012), all present in v7.3.6.
- [Phase 3] `git log fb14bf6eaf13e..origin/master --
  drivers/media/usb/em28xx/` shows no follow-up fix. `git describe
  --contains` gives next-20261002.
- [Phase 3] `git apply --check` of the upstream patch on v7.3.6 succeeds
  at offset -1.
- [Phase 4] `b4 dig -a`: single v1. The `-m` mbox holds only the patch,
  no replies. `-w`: sent to mchehab and linux-media.
- [Phase 4] lei search of em28xx threads since 2026-09: no related
  report, follow-up or stable discussion.
- [Phase 5] grep: `process_frame_data_em28xx` is called from
  `em28xx_urb_data_copy()` for non-em25xx devices, and `top_field` has
  no other users besides the em25xx path.
- [Phase 6] Confirmed the eb1a:5051 board entry exists in em28xx-
  cards.c.
- UNVERIFIED: I did not compile the patched driver. The change is self-
  contained C using only the field it adds.
- UNVERIFIED: real-world frequency of interlaced field drops, which
  would affect how often the new glitch appears. Analysis puts it at
  cosmetic severity in any case.

The fix is small and self-contained, applies cleanly, and makes em28xx
capture work with a common class of input that currently stalls
completely. The regression risk is limited to a transient cosmetic
glitch.

**YES**

 drivers/media/usb/em28xx/em28xx-video.c | 26 +++++++++++++++++++++++--
 drivers/media/usb/em28xx/em28xx.h       |  1 +
 2 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/drivers/media/usb/em28xx/em28xx-video.c b/drivers/media/usb/em28xx/em28xx-video.c
index 330f39080ddea..7225fc8db27f7 100644
--- a/drivers/media/usb/em28xx/em28xx-video.c
+++ b/drivers/media/usb/em28xx/em28xx-video.c
@@ -744,6 +744,27 @@ finish_field_prepare_next(struct em28xx *dev,
 	return buf;
 }
 
+/*
+ * Set the parity of the field that starts with this header.
+ *
+ * Non-interlaced sources, such as the 240p output of classic game consoles,
+ * generate every field with the same parity, so the bridge reports the same
+ * field ID over and over. A top field never arrives and no frame is ever
+ * completed. Detect a repeated field ID and alternate the parity instead, so
+ * consecutive fields are woven into a frame like a genuine interlaced pair.
+ */
+static inline void em28xx_set_field_parity(struct em28xx_v4l2 *v4l2,
+					   int field_id)
+{
+	bool top_field = !(field_id & 1);
+
+	if (field_id == v4l2->last_field_id)
+		top_field = !v4l2->top_field;
+
+	v4l2->last_field_id = field_id;
+	v4l2->top_field = top_field;
+}
+
 /*
  * Process data packet according to the em2710/em2750/em28xx frame data format
  */
@@ -778,14 +799,14 @@ static inline void process_frame_data_em28xx(struct em28xx *dev,
 			v4l2->capture_type = 0;
 			v4l2->vbi_read = 0;
 			em28xx_isocdbg("VBI START HEADER !!!\n");
-			v4l2->top_field = !(data_pkt[2] & 1);
+			em28xx_set_field_parity(v4l2, data_pkt[2] & 1);
 			data_pkt += 4;
 			data_len -= 4;
 		} else if (data_pkt[0] == 0x22 && data_pkt[1] == 0x5a) {
 			/* Field start (VBI disabled) */
 			v4l2->capture_type = 2;
 			em28xx_isocdbg("VIDEO START HEADER !!!\n");
-			v4l2->top_field = !(data_pkt[2] & 1);
+			em28xx_set_field_parity(v4l2, data_pkt[2] & 1);
 			data_pkt += 4;
 			data_len -= 4;
 		}
@@ -1246,6 +1267,7 @@ int em28xx_start_analog_streaming(struct vb2_queue *vq, unsigned int count)
 		em28xx_wake_i2c(dev);
 
 		v4l2->capture_type = -1;
+		v4l2->last_field_id = -1;
 		rc = em28xx_init_usb_xfer(dev, EM28XX_ANALOG_MODE,
 					  dev->analog_xfer_bulk,
 					  EM28XX_NUM_BUFS,
diff --git a/drivers/media/usb/em28xx/em28xx.h b/drivers/media/usb/em28xx/em28xx.h
index c916b159f73a7..7f249ddf6179c 100644
--- a/drivers/media/usb/em28xx/em28xx.h
+++ b/drivers/media/usb/em28xx/em28xx.h
@@ -606,6 +606,7 @@ struct em28xx_v4l2 {
 	/* Capture state tracking */
 	int capture_type;
 	bool top_field;
+	int last_field_id;
 	int vbi_read;
 	unsigned int field_count;
 
-- 
2.53.0

