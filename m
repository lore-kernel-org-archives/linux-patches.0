Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873452;
	b=3RNPyDxB5HIhgfbguZiPUlOICg6IUI/J27Ms4IU5jnQYzW22dv2P3CQHdTByYNVV/9gB
	 1iWFRC5rRxHDg0gJIluzXc5Uwp7wDE8FwAb0mXxQnecu9zZf9FR4s9TYcezc3tgfHZV+C
	 /AL5B37KHKplnkWrF1mEs8j9PbUuYoR8IQNx4xqlic5OxMyezoJlz3nyoY1K6sLDTk82K
	 q7/7YRn0kZw+CWd46iwYDswUGYn9OSckmMTv8FWdaQ+AAu1m/pO0IBALA+j0Gb2I/fJLA
	 AjHI4W5Mbp956ySzf8Q889QBRWYZ4e3Sbz7Po4Ble4xUMMsKRZS7KK5kVdULDBxkauA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873452;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HhRqV0XmVcvdx9lgUD7T0HjBKQS87Bh6IOjKUusFrbQ=;
	b=xW2q7+MUxqVlVhKU2geU3m12PHMIpNGwc3tR0r9BYbO8Ri2i1gvmrM7Gqogsirq2RTCF
	 Ly6+Zs4G+pP/JH6meksVoMHYaIHWEy876jjJzBSvJi0VxXMw9t9/VDWKy1FjIloOuD1EP
	 AssoZiGwLaV/DY8swk5oJCult8PeI+2nm5hDAGmLoe9mDDHX6YN1QPLldYiSBaSPNiAjW
	 d3D0uHNBbKifuvMiyUEM1SDyZleWVvW2nBrzk+NDw/U5uBIk83C1cgZtNr2oj0oUe5xUv
	 45tdcgvcgYR2gm+eIpQNFys6xSmM1g2V/kjZtfevu6aGDfEFRG2H5MXdFpUzoKTuPFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM7hmLEG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4CA0606B873;
	Mon, 21 Dec 2026 17:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM7hmLEG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61A4B1F00AE9;
	Mon, 21 Dec 2026 17:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873452;
	bh=HhRqV0XmVcvdx9lgUD7T0HjBKQS87Bh6IOjKUusFrbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QM7hmLEGovBs3vReYg8hGHNzMelXBY1WtKjMpWfMtqe+KBbw2ppdMiPaGKadhmbe1
	 VFCIrdXjg+yquOOfURda9SZMXGddXFIb0+3rTSopsjvIUE2843lfixKJZuU4vtfDMZ
	 9FPIW5WPwSK+DXetv+puv+kmTaF9JhQX3yA8YsCiL1A+/KclRi16u1BHjCq9XAUmmo
	 uj1ypBoqTTsmM8q7LrXCSKa/MLkU2BKHyrV15OZLt4SIfXrzGTJszegvo2MYJM3MFp
	 aA0gWpPokq5ftTMlDYVurgD8WE/B+DeVFyh1O5GzuEnvRWJI59Gpsz2p6H0HB0vQyn
	 k41rHUDYpCQKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yunke Cao <yunkec@google.com>,
	Ricardo Ribalda <ribalda@chromium.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] media: uvcvideo: Add quirk for invalid dev_sof in Logitech C925e
Date: Mon, 21 Dec 2026 11:50:51 -0500
Message-ID: <20261221171316.1184659-136-sashal@kernel.org>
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

From: Yunke Cao <yunkec@google.com>

[ Upstream commit 40446ee73a65cca1caca012f23518a8078f6ec23 ]

Logitech C925e SOF does not increases at a stable rate of 1kHz.
Add a quirk for this camera to make hwtimestamp usable.

Before applying the quirk:
```
seq:     31 ts: 1075.543294 delta: 29.423 ms fps: 34.94
seq:     32 ts: 1075.573022 delta: 29.728 ms fps: 34.90
seq:     33 ts: 1075.602353 delta: 29.331 ms fps: 34.87
seq:     34 ts: 1075.632031 delta: 29.678 ms fps: 34.84
seq:     35 ts: 1076.177759 delta: 545.728 ms fps: 23.00
seq:     36 ts: 1076.213255 delta: 35.496 ms fps: 23.12
seq:     37 ts: 1076.209371 delta: -3.884 ms fps: 23.82
seq:     38 ts: 1076.232233 delta: 22.862 ms fps: 24.11
seq:     39 ts: 1076.264682 delta: 32.449 ms fps: 24.24
seq:     40 ts: 1076.287318 delta: 22.636 ms fps: 24.52
seq:     41 ts: 1076.285949 delta: -1.369 ms fps: 25.16
seq:     42 ts: 1076.317714 delta: 31.765 ms fps: 25.28
seq:     43 ts: 1076.317085 delta: -0.629 ms fps: 25.89
seq:     44 ts: 1076.339919 delta: 22.834 ms fps: 26.13
seq:     45 ts: 1076.212836 delta: -127.083 ms fps: 28.91
seq:     46 ts: 1076.242494 delta: 29.658 ms fps: 29.00
seq:     47 ts: 1076.271852 delta: 29.358 ms fps: 29.09
seq:     48 ts: 1076.301739 delta: 29.887 ms fps: 29.17
seq:     49 ts: 1076.330887 delta: 29.148 ms fps: 29.26
seq:     50 ts: 1076.360639 delta: 29.752 ms fps: 29.33
seq:     51 ts: 1076.390095 delta: 29.456 ms fps: 29.41
```

After applying the quirk:
```
seq:     31 ts: 203.782342 delta: 33.460 ms fps: 30.94
seq:     32 ts: 203.815492 delta: 33.150 ms fps: 30.91
seq:     33 ts: 203.849017 delta: 33.525 ms fps: 30.88
seq:     34 ts: 203.882190 delta: 33.173 ms fps: 30.86
seq:     35 ts: 203.915672 delta: 33.482 ms fps: 30.83
seq:     36 ts: 203.948902 delta: 33.230 ms fps: 30.81
seq:     37 ts: 203.982335 delta: 33.433 ms fps: 30.78
seq:     38 ts: 204.015475 delta: 33.140 ms fps: 30.76
seq:     39 ts: 204.048992 delta: 33.517 ms fps: 30.74
seq:     40 ts: 204.082208 delta: 33.216 ms fps: 30.72
seq:     41 ts: 204.115675 delta: 33.467 ms fps: 30.70
seq:     42 ts: 204.148995 delta: 33.320 ms fps: 30.69
seq:     43 ts: 204.182354 delta: 33.359 ms fps: 30.67
seq:     44 ts: 204.215605 delta: 33.251 ms fps: 30.66
seq:     45 ts: 204.249004 delta: 33.399 ms fps: 30.64
seq:     46 ts: 204.282259 delta: 33.255 ms fps: 30.63
seq:     47 ts: 204.315686 delta: 33.427 ms fps: 30.61
seq:     48 ts: 204.348945 delta: 33.259 ms fps: 30.60
seq:     49 ts: 204.382337 delta: 33.392 ms fps: 30.59
seq:     50 ts: 204.415570 delta: 33.233 ms fps: 30.58
seq:     51 ts: 204.449069 delta: 33.499 ms fps: 30.56
seq:     52 ts: 204.482218 delta: 33.149 ms fps: 30.55
seq:     53 ts: 204.515706 delta: 33.488 ms fps: 30.54
seq:     54 ts: 204.548940 delta: 33.234 ms fps: 30.53
seq:     55 ts: 204.582403 delta: 33.463 ms fps: 30.52
seq:     56 ts: 204.615563 delta: 33.160 ms fps: 30.51
seq:     57 ts: 204.649057 delta: 33.494 ms fps: 30.50
seq:     58 ts: 204.682301 delta: 33.244 ms fps: 30.49
seq:     59 ts: 204.715735 delta: 33.434 ms fps: 30.48
seq:     60 ts: 204.748890 delta: 33.155 ms fps: 30.48
```

lsusb -v

Bus 003 Device 005: ID 046d:085b
Device Descriptor:
  bLength                18
  bDescriptorType          1
  bcdUSB               2.00
  bDeviceClass            239
  bDeviceSubClass         2
  bDeviceProtocol         1
  bMaxPacketSize0        64
  idVendor           0x046d
  idProduct          0x085b
  bcdDevice            0.16
  iManufacturer           0
  iProduct                2 Logitech Webcam C925e
  iSerial                 1 2F2036AF
  bNumConfigurations      1

Signed-off-by: Yunke Cao <yunkec@google.com>
Reviewed-by: Ricardo Ribalda <ribalda@chromium.org>
Link: https://patch.msgid.link/20260803065811.3490286-1-yunkec@google.com
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I checked this against the local v7.3.6 tree. It is a one-entry hardware
quirk for a device whose quirk support is already here, it applies
cleanly, and the identical quirks for the sibling C920 and C922 cameras
were already backported to stable. Verdict: YES.

## Phase 1: Commit message

- **1.1 Subject:** `media: uvcvideo:`, verb "Add quirk". It turns on the
  existing `UVC_QUIRK_INVALID_DEVICE_SOF` for the Logitech C925e
  (046d:085b).
- **1.2 Tags:**
  - Signed-off-by: Yunke Cao (Google).
  - Reviewed-by: Ricardo Ribalda, Hans de Goede and Laurent Pinchart
    (uvcvideo maintainers).
  - Link: the patch.msgid.link URL for the submission.
  - Signed-off-by from Hans de Goede, Laurent Pinchart and Hans Verkuil
    (the maintainer chain).
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body:** The C925e's device SOF (USB start-of-frame counter) does
  not run at a steady 1 kHz. With hardware timestamps enabled, frame
  timestamps come out wrong:
  - frame deltas of 545 ms, -3.9 ms, -1.4 ms and -127 ms (timestamps
    going backwards)
  - a reported frame rate that falls to about 23 fps on a 30 fps stream

  With the quirk, the deltas stay at a steady ~33.3 ms. The commit
includes before/after logs and lsusb output for the device.
- **1.4 Hidden fix:** No. It is openly a hardware quirk that fixes
  broken timestamps.

## Phase 2: Diff

- **2.1:** One file, +9 lines, all data. It adds one `uvc_ids[]` entry
  between the C920 (0x082d) and C922 (0x085c) entries. No code is
  changed.
- **2.2:** Before, the C925e matched the generic UVC class entry with no
  quirks, and its own SOF values were fed into clock recovery. After,
  the quirk makes `uvc_video_clock_decode()` (uvc_video.c:645) replace
  `dev_sof` with `host_sof`.
- **2.3:** Category (h), a hardware quirk table entry.
- **2.4:** Obviously correct. It copies the C922 entry exactly, with
  only the PID and comment changed. Risk is close to zero and limited to
  this one device.

## Phase 3: Git history

- **3.1 Blame:** The neighbouring entries come from 85fbe91a7c921 (C920
  quirk, 2024) and 9183c6f1a21e0 (C922 quirk, which introduced the flag,
  2024). Both are in v6.11-rc1.
- **3.2 Fixes: tag:** None. The C920 precedent carried `Fixes:
  5d0fd3c806b9`, which is in this tree.
- **3.3 File history:** Recent `uvc_driver.c` changes are unrelated
  (privacy override, RealSense metadata). This is a standalone patch,
  not part of a series.
- **3.4 Author:** Yunke Cao has several earlier uvcvideo commits in this
  tree (ROI, compound controls). Not a maintainer, but a regular
  contributor.
- **3.5 Dependencies:** Only `UVC_QUIRK_INVALID_DEVICE_SOF`, which is
  present here (uvcvideo.h:81).

## Phase 4: Mailing list

- **4.1:** Fetched the 6-message thread with `lei` (message-id
  20260803065811.3490286-1-yunkec@google.com). There is only a v1, and
  no objections or NAKs:
  - Ricardo asked for the full lsusb output and gave his R-b; the author
    supplied it.
  - Hans merged it into uvc for-next.
  - Laurent said the entry was not sorted by VID:PID and he would fix
    it, then gave his R-b. The committed version is correctly sorted, so
    his fix is in.
- **4.2 Reviewers:** All three uvcvideo maintainers reviewed it.
- **4.3 Bug report:** None beyond the commit's own before/after logs.
- **4.4 Related patches:** None; standalone.
- **4.5 Stable discussion:** A lore search for "C925e" on the stable
  list only returned old, unrelated release mails. No explicit stable
  request or rejection for this patch.

## Phase 5: Code semantics

- **5.1:** No function is changed; only table data.
- **5.2–5.4:** The quirk is read in `uvc_video_clock_decode()` on every
  streaming payload header. The resulting timestamps are used when the
  `hwtimestamps` module parameter is set (uvc_video.c:829). Any user
  with this camera and hardware timestamps enabled hits the bug, with
  ChromeOS-style setups the likely case.
- **5.5 Similar fixes:** The same quirk was already added for the C920
  and C922, so this is a known firmware problem in this Logitech family.

## Phase 6: This tree

- **6.1:** The tree is v7.3.6. The quirk flag, the code that uses it,
  and the C920/C922 entries are all present. The C925e entry is absent
  (`grep 085b` finds nothing).
- **6.2:** `git apply --check` succeeds with a -2 line offset, so it is
  a clean apply.
- **6.3:** No earlier C925e fix in this tree.

## Phase 7: Subsystem

- **7.1:** USB video class (uvcvideo) driver: important and widely used
  (webcams). This change only affects one camera model.
- **7.2:** The driver is actively maintained.

## Phase 8: Impact and risk

- **8.1 Who is affected:** C925e owners using hardware timestamps.
- **8.2 Trigger:** Every streaming session on that device. Not security
  relevant.
- **8.3 Severity:** Medium. Timestamps that jump and go backwards are
  wrong data delivered to userspace (it matters for A/V sync and video
  conferencing). There is no crash.
- **8.4 Risk vs benefit:** Minimal risk (a data entry for one VID:PID, a
  quirk proven on two sibling devices) against a real benefit for that
  hardware's users. Favourable.

## Phase 9: Synthesis

**For:**
- It is a hardware quirk, an explicitly allowed stable category.
- It has before/after evidence and review from all three uvcvideo
  maintainers.
- It applies cleanly here.
- The C920 and C922 versions of this exact quirk shipped in 6.6.44 and
  6.10.3.

**Against:** The bug only shows with hardware timestamps enabled, and
the failure is wrong timestamps, not a crash.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (before/after logs in the
commit; copies an existing entry) |
| 2. Fixes a real bug | PASS (firmware SOF bug on real hardware) |
| 3. Important issue | PASS (medium; the hardware-quirk exception
applies) |
| 4. Small and contained | PASS (+9 lines of table data) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS (clean, offset -2) |

**Exception category:** hardware quirk for an existing driver.

## Verification

- [Phase 1] Parsed tags: 3 Reviewed-by (all uvc maintainers), Link: to
  the submission; no Reported-by or Fixes:.
- [Phase 2] Diff: +9 lines in `uvc_ids[]`, identical in shape to the
  C922 entry.
- [Phase 3] `git log -S UVC_QUIRK_INVALID_DEVICE_SOF`: flag introduced
  by 9183c6f1a21e0, C920 added by 85fbe91a7c921, both in v6.11-rc1 and
  in this tree.
- [Phase 3] `git log --author`: Yunke Cao has earlier uvcvideo commits
  here.
- [Phase 4] `lei q -t` on the message-id: 6 messages, v1 only, R-b from
  Ricardo, Hans and Laurent; no NAK. Laurent's sorting fix is reflected
  in the committed hunk.
- [Phase 4] Stable-list search: only unrelated old release mails.
- [Phase 4] ~/stable-queue `releases/`: both the C920 and C922 dev_sof
  quirks shipped in 6.6.44 and 6.10.3.
- [Phase 5] uvc_video.c:645 uses the quirk to replace `dev_sof` with
  `host_sof`; uvc_video.c:829 gates the timestamps on
  `uvc_hw_timestamps_param`.
- [Phase 6] `git describe`: v7.3.6. `grep 085b`: no existing entry. `git
  apply --check`: succeeds at offset -2.
- UNVERIFIED: the upstream commit SHA, because the commit is not in the
  local master. This does not affect the verdict.

**YES**

 drivers/media/usb/uvc/uvc_driver.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/media/usb/uvc/uvc_driver.c b/drivers/media/usb/uvc/uvc_driver.c
index 73b97ec578ec3..15821337ba641 100644
--- a/drivers/media/usb/uvc/uvc_driver.c
+++ b/drivers/media/usb/uvc/uvc_driver.c
@@ -2697,6 +2697,15 @@ static const struct usb_device_id uvc_ids[] = {
 	  .bInterfaceProtocol	= 0,
 	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_RESTORE_CTRLS_ON_INIT
 					       | UVC_QUIRK_INVALID_DEVICE_SOF) },
+	/* Logitech HD Pro Webcam C925e */
+	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
+				| USB_DEVICE_ID_MATCH_INT_INFO,
+	  .idVendor		= 0x046d,
+	  .idProduct		= 0x085b,
+	  .bInterfaceClass	= USB_CLASS_VIDEO,
+	  .bInterfaceSubClass	= 1,
+	  .bInterfaceProtocol	= 0,
+	  .driver_info		= UVC_INFO_QUIRK(UVC_QUIRK_INVALID_DEVICE_SOF) },
 	/* Logitech HD Pro Webcam C922 */
 	{ .match_flags		= USB_DEVICE_ID_MATCH_DEVICE
 				| USB_DEVICE_ID_MATCH_INT_INFO,
-- 
2.53.0

