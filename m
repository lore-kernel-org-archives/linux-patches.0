Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874683;
	b=QgaDZbYtNrcgB1TsUogVwzOCOYO6JQQMJVV0grE2q5DZmXU68Z5pC6gzaWaiNIzA8eV9
	 Bzk6xP5T8VnkBC8uPuJsbUcdUcA/MzZepwSfflbtPhwRE0vvStIIcX/t1T5b9wFCc5to5
	 0OmGUSSWVKYewfFO6sHYkCz/XNAE1xqlysbEn5k6K3+vlAl4T8hE7dKS06oSm8tWWPnOx
	 ijJMrcIGwK2oAokoF4YMl5aVAnSQxKvOwC+50uK7WB5Zv6KYLwXbjayuc43RzOje2Z1wp
	 hMAAT0fiLU+nw7Q7YMSkbpxhr3NJMad5VwKTWSNtvVIDs6oPqU1Pf4AWSW4N6+vPG4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874683;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Q0Da23+x+eu2JvtGOIqEiTVoDBGUQNAj2ZQve/wANq0=;
	b=1tzMvN5fhXpulS6X1Ej+EI9yVvWNHj6eMTfvodVxlKS3zMS3z/y2gZCYN/xBJFcOuJsT
	 VsR4SqRnPjDGuNks11mIaGGgo6qo07qYvMmuc/1QLRcvTNMSMIYNmgyJeoYj1fK19gRLc
	 zaQLAs0+LQWtRWPgBns1M5qk98xPpVaywhZVB00KaYqruobuZnJwI8VwhCpIna/3zvhLs
	 +51xqip7XmSaiVK8Tvgg0GdIcpDT95QmDtur7qslA1HJ7XQcClKpDpdeoMXOXSPUAdJYa
	 Xut8y7UZmOPIn2fO0//vKGLt2xqWYw5vspbQqu6dLeEj8SMY7QI7dRP8KguK3fS1tBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oz4N/kq9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A15660B56C3;
	Mon, 21 Dec 2026 17:38:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oz4N/kq9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2C7A1F000DD;
	Mon, 21 Dec 2026 17:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874683;
	bh=Q0Da23+x+eu2JvtGOIqEiTVoDBGUQNAj2ZQve/wANq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oz4N/kq9umB2MKTtyFboHcEquqsz/H+CePofTwpz2/ktdgm7X8IL2xpyV/0NkRFYT
	 OI6Fq8U9qloF2RitZ7FmykkK9G/cR6WlUq+3w5QzqiJMyHvHo49mxtcwAHh3zp0UAK
	 G8FGK7MVJP/MFKR9qZKlh7zoyl76AS6H04ucq9kRPcte++iJcn1hSsvAemmFykmuw6
	 fBcxlYv7jCQdByLQobUcncpbz5RdDKa2OBDqpevtab07W0gB93z3KWOCrBeayFoTds
	 8dP+E9HxI5Xy1KgE26ZpoTAVkqQC4a/xlgQtFS5ZOVHP3vJQkiGOITbJqYhZd/7k5s
	 UW2xhufxEEm7A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Denis Benato <denis.benato@linux.dev>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	jikos@kernel.org,
	benjamin.tissoires@redhat.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] HID: asus: reinitialize the device after exiting a sleep state
Date: Mon, 21 Dec 2026 12:01:59 -0500
Message-ID: <20261221171316.1184659-804-sashal@kernel.org>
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

From: Denis Benato <denis.benato@linux.dev>

[ Upstream commit 337fce5ec17c02a0d5fdfe877409f13df6575fe0 ]

The ROG ally needs to have the EC string sent back after resuming from
s2idle since the USB device can be turned completely off by the firmware
when mcu_powersave firmware-attribute is set to 1.

This may also be true for other laptops and certain features might stop
working after the device exit from sleep.

Assisted-by: opencode:glm-5.2
Signed-off-by: Denis Benato <denis.benato@linux.dev>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# HID: asus: reinitialize the device after exiting a sleep state
(upstream 337fce5ec17c0), evaluated for 7.3.6

**Verdict: YES.** It's a small, low-risk suspend/resume fix for the ROG
Ally and Ally X. In this tree, hid-asus itself turns on the setting that
causes the bug, and the patch applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `HID: asus`. Verb "reinitialize". Intent:
  resend the keyboard init handshake when the device comes back from
  sleep after losing power.
- **1.2 Tags.**
  - Author is Denis Benato; signed off by Jiri Kosina, the HID
    maintainer.
  - `Assisted-by: opencode:glm-5.2`.
  - No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Link:.
- **1.3 Body.**
  - On the ROG Ally, with the `mcu_powersave` firmware attribute set to
    1, firmware can fully power off the USB device during s2idle.
  - After resume, the "EC string" handshake ("ASUS Tech.Inc.") must be
    sent again.
  - The author adds that other laptops may also lose features after
    sleep. That part is speculative.
  - No stack trace and no list of exactly which features break.
- **1.4 Hidden fix?** It is a resume fix. The failure mode is lost
  device functionality after suspend, not a crash.

## Phase 2: Diff

- **2.1 Scope.** One file, `drivers/hid/hid-asus.c`, +27/−10.
  - The probe-time loop over `asus_report_id_init[]` moves into a new
    helper, `asus_initialize_reports()`. Probe behaviour is unchanged.
  - `asus_reset_resume()` gains `if (!drvdata->tp)
    asus_initialize_reports(hdev);`.
- **2.2 Before and after.**
  - Before: `reset_resume` re-initialized only touchpad devices
    (`asus_start_multitouch`). Keyboard and N-KEY devices got nothing
    after losing power.
  - After: those devices get the same handshake as at probe.
- **2.3 Bug category.** Hardware reinitialization on resume.
- **2.4 Quality.**
  - The helper's code is the same as the existing probe loop.
  - It runs only on devices that passed the same `asus_has_report_id()`
    gates at probe.
  - Failures only produce warnings. `asus_kbd_init()` returns 0 even
    when the handshake reply is wrong, and `reset_resume` still returns
    0 for non-touchpad devices, so there is no new failure path into the
    PM core.
  - The same callback already does raw feature requests for touchpad
    devices.
  - Regression risk: very low.

## Phase 3: Git history

- **3.1 Blame.** `asus_reset_resume()` dates from 9ce12d8be12c94 (2016).
  Its touchpad-only check comes from c81760b99805da (2017).
- **3.1 What made the bug reachable.** 00e005c952f74 ("hid-asus: check
  ROG Ally MCU version and warn", v6.16-rc1) made hid-asus call
  `set_ally_mcu_hack(DISABLED)` and `set_ally_mcu_powersave(true)` on
  Allys with new enough MCU firmware.
  - Before that, asus-wmi's MCU hack cut USB power around suspend and
    the device was re-probed on resume.
  - Since then, the device loses power in s2idle and comes back through
    `reset_resume`, where it gets no handshake.
- **3.2 Fixes: tag.** None to follow.
- **3.3 Series.** Upstream it was 2/3 of "[PATCH v2 0/3] HID: asus:
  improve the driver support for laptops":
  - Patch 1/3, "document and harden the worker teardown", is already in
    7.3.y as dbd52e2e25ab8.
  - "do not send keyboard init reports to touchpads", which the series
    builds on, is already in 7.3.y as 6b510a8a03a1d.
  - Patch 3/3, "add support for xgm led", is a new feature and is not
    needed.
- **3.4 Author.** Denis Benato is the active ASUS HID/WMI developer for
  ROG devices.
- **3.5 Dependencies.** None missing. The patch applies cleanly to
  v7.3.6.

## Phase 4: Mailing list

- **4.1 Thread.** b4 dig matches v9 01/12 of the ROG Ally handheld
  series. The applied copy is v2 2/3 of the laptop series,
  `20261009114921.5242-3`.
  - The patch appeared from v5 to v9 of the Ally series, then moved into
    the laptop series.
  - Jiri replied "Applied to hid.git#for-7.4/asus" on 2026-10-16.
- **4.1 Review.** No human review comments and no NAKs. The only
  comments came from the sashiko AI review bot, which noted that
  `reset_resume` still does not restore the keyboard backlight. That is
  a separate gap; this patch doesn't make it worse.
- **4.2 Reviewers.** The HID maintainer applied it.
- **4.3 Bug reports.** A lei search found no separate user bug report.
  Discussion of the Ally's suspend behaviour lives in the earlier
  "refactor Ally suspend/resume" threads.
- **4.4 Ally series.** Its other patches (gamepad support and so on)
  have not been merged. This one is independent of them.
- **4.5 Stable list.** It shows 7.3 postings of the two sibling patches
  only, nothing about this one.

## Phase 5: Code reachability

- **USB path.** `hid_reset_resume()` (usbhid) → `hid_post_reset()` →
  `hid_driver_reset_resume()` → `asus_reset_resume()`. This runs when a
  USB device lost power during system sleep and USB persist resets it.
- **I2C path.** `i2c_hid_core_resume()` calls
  `hid_driver_reset_resume()` on every resume. I2C ASUS keyboards that
  have report 0x5a will now get the handshake each time, the same
  sequence they already accept at probe.
- **Similar pattern.** `asus_start_multitouch()` already sends a raw
  feature report from the same callback.

## Phase 6: Local tree (v7.3.6)

- **6.1** The buggy code is present. Ally IDs `ROG_NKEY_ALLY` and
  `ROG_NKEY_ALLY_X` are in the device table, and
  `validate_mcu_fw_version()` enables MCU powersave.
- **6.2** `git apply --check` is clean. The only difference between this
  tree and the upstream parent is three `kzalloc_obj` conversions in
  hunks the patch doesn't touch.
- **6.3** No other fix for this problem is in the tree. Upstream has no
  follow-up carrying `Fixes: 337fce5ec17c0`.
  - 7c2f5e907f236 ("Resume the device before sending feature reports",
    v7.4-rc5) is a separate runtime-PM fix to `asus_kbd_set_report()`.
    It is not a prerequisite.

## Phase 7: Subsystem

- HID driver for ASUS laptop keyboards and the ROG Ally handheld:
  peripheral, but widely used.
- Actively developed.

## Phase 8: Impact and risk

- **Who is affected.** ROG Ally and Ally X owners on current MCU
  firmware, which is the case where the driver itself enables powersave.
  Possibly other ASUS N-KEY or I2C keyboards that lose power across
  sleep.
- **Trigger.** An ordinary s2idle suspend and resume, which happens
  constantly on a handheld.
- **Failure.** The vendor handshake isn't redone, so some vendor
  functions stop working until the driver is rebound or the machine
  reboots.
  - Severity: MEDIUM, functional loss rather than a crash.
- **Risk.** Very low. The added code resends a handshake the device
  already accepted at probe, errors are non-fatal, and the change is
  limited to `reset_resume`.

## Phase 9: Synthesis

**For:**
- Real suspend/resume breakage on popular hardware, made reachable since
  v6.16 by the driver's own powersave setting.
- Small, self-contained, and mostly reuses existing code.
- Applied by the HID maintainer, upstream since v7.4-rc1 with no follow-
  up fixes.
- Both sibling patches from the same series are already in 7.3.y, and it
  applies cleanly.

**Against:**
- The commit message is vague about what exactly breaks, and the "other
  laptops" part is speculative.
- No bug report, Tested-by: or human Reviewed-by:.
- It only partly addresses resume. Backlight restore on `reset_resume`
  is still missing.

**Stable rules checklist:**

| # | Rule | Result |
|---|------|--------|
| 1 | Obviously correct | PASS. Same code as probe. |
| 2 | Real bug | PASS. Ally resume through `reset_resume` with powersave
on. |
| 3 | Important | PASS, but weak: features broken after resume, no
crash. |
| 4 | Small | PASS. +27/−10, one file. |
| 5 | No new features | PASS |
| 6 | Applies | PASS. Clean. |

**Exception category:** hardware reinitialization on resume.

Being a fix for a suspend/resume problem on real, widely used hardware,
with very low regression risk, it qualifies for stable.

## Verification

- [Phase 1] `git show 337fce5ec17c0`: tags are Assisted-by plus two
  SoBs. No Fixes:, Reported-by: or Tested-by:.
- [Phase 2] Read `asus_kbd_init()`: returns 0 unless the send fails.
  Read `asus_reset_resume()` and the probe loop in v7.3.6: identical to
  the diff context.
- [Phase 3] `git blame`: `reset_resume` dates from 9ce12d8be12c94 (2016)
  and c81760b99805da (2017).
- [Phase 3] `git describe --contains 00e005c952f74`: v6.16-rc1. That
  commit added `validate_mcu_fw_version()`, which calls
  `set_ally_mcu_powersave(true)`.
- [Phase 3] `git log v7.3..HEAD -- drivers/hid/hid-asus.c`:
  dbd52e2e25ab8 and 6b510a8a03a1d (the two siblings) are already
  present.
- [Phase 3] `git describe --contains 337fce5ec17c0`: v7.4-rc1.
- [Phase 3] `git log --grep=337fce5ec17c` upstream: no follow-up Fixes:.
- [Phase 4] `b4 dig -a`: patch appeared in Ally series v5–v9, then
  laptop series v2 2/3 (the applied version).
- [Phase 4] Thread mbox: only sashiko-bot comments (backlight not
  restored in `reset_resume`). Jiri applied it to for-7.4/asus. The rest
  of the Ally series was asked to be respun and is unmerged.
- [Phase 4] lei search of the stable list: only the 7.3 postings of the
  sibling patches.
- [Phase 5] usbhid `hid_reset_resume()` → `hid_post_reset()` →
  `hid_driver_reset_resume()`. `i2c_hid_core_resume()` always calls
  `hid_driver_reset_resume()`.
- [Phase 5] `asus-wmi.c`: `set_ally_mcu_powersave()` writes
  `ASUS_WMI_DEVID_MCU_POWERSAVE`. The MCU hack runs only when it is
  enabled.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` of the upstream
  patch succeeds. `git diff HEAD 337fce5ec17c0~1` shows only the three
  unrelated `kzalloc_obj` lines.
- UNVERIFIED: exactly which Ally features (vendor buttons, RGB) stop
  working without the handshake. The commit doesn't say and I have no
  hardware to check.
- UNVERIFIED: no compile test was run. The patch applies cleanly and
  only uses symbols already in this file.

**YES**

 drivers/hid/hid-asus.c | 37 +++++++++++++++++++++++++++----------
 1 file changed, 27 insertions(+), 10 deletions(-)

diff --git a/drivers/hid/hid-asus.c b/drivers/hid/hid-asus.c
index baa8589d45ae2..e6218abdac49c 100644
--- a/drivers/hid/hid-asus.c
+++ b/drivers/hid/hid-asus.c
@@ -1384,6 +1384,28 @@ static int asus_start_multitouch(struct hid_device *hdev)
 	return 0;
 }
 
+/*
+ * Initialize the reports of the device.
+ *
+ * Failures are intentionally not fatal: asus_kbd_init() tolerates a wrong
+ * handshake until this is verified to work for all devices, so a failure
+ * is only reported and the initialization of the remaining reports is
+ * still attempted.
+ */
+static void asus_initialize_reports(struct hid_device *hdev)
+{
+	int ret;
+
+	for (int r = 0; r < ARRAY_SIZE(asus_report_id_init); r++) {
+		if (asus_has_report_id(hdev, asus_report_id_init[r])) {
+			ret = asus_kbd_init(hdev, asus_report_id_init[r]);
+			if (ret < 0)
+				hid_warn(hdev, "Failed to initialize 0x%x: %d.\n",
+					 asus_report_id_init[r], ret);
+		}
+	}
+}
+
 static int __maybe_unused asus_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
@@ -1403,6 +1425,9 @@ static int __maybe_unused asus_reset_resume(struct hid_device *hdev)
 {
 	struct asus_drvdata *drvdata = hid_get_drvdata(hdev);
 
+	if (!drvdata->tp)
+		asus_initialize_reports(hdev);
+
 	if (drvdata->tp)
 		return asus_start_multitouch(hdev);
 
@@ -1517,16 +1542,8 @@ static int asus_probe(struct hid_device *hdev, const struct hid_device_id *id)
 		return ret;
 	}
 
-	if (!drvdata->tp) {
-		for (int r = 0; r < ARRAY_SIZE(asus_report_id_init); r++) {
-			if (asus_has_report_id(hdev, asus_report_id_init[r])) {
-				ret = asus_kbd_init(hdev, asus_report_id_init[r]);
-				if (ret < 0)
-					hid_warn(hdev, "Failed to initialize 0x%x: %d.\n",
-						 asus_report_id_init[r], ret);
-			}
-		}
-	}
+	if (!drvdata->tp)
+		asus_initialize_reports(hdev);
 
 	/* Laptops keyboard backlight is always at 0x5a */
 	if (is_vendor && (drvdata->quirks & QUIRK_USE_KBD_BACKLIGHT) &&
-- 
2.53.0

