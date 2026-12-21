Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874920;
	b=KAPEEcgJA3HSBc3yjFaJkqYvSEoGfTO7kTMsVZOAqQnyuPna9I+5ViHaGxgQkQ6k88dB
	 katPwRtV34Ze6EpCS6eDCf63ZHwzrWf4WsBXY6vzZj9fB2kXO5NV6CrFgo8eOPT9CXAdo
	 e4dF9fynAwC3fpOffgKRg0YFt0gfvpDidPc/k0jpxnHg9DdHCzden0Tcp52/N6Z6TNIWX
	 eVtzHISRj63BmiI8ykSbhZzPKOzdzqDou1w/lUB2E+QJ9GnxX+meS9F3ezZz72ouO3MXb
	 Dstqf1FQCCxP044HSVGLpNgu7ziMka5rVsiiMgKfbyOJ5e5QPDg5IAIQzHVGbO4EIUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=oYBBqE/24oastVaNeUp9BO2UjQMQCbW4ZafcbDX6rT4=;
	b=imql7wXj7kXtH1yzR6IvquxgO7pg9Jeab1zm9Xje+BpYNrWTiqmn037ZvSb4ke8CEivq
	 uD3zOgtP1NmjRKZF2CniexF8OzMMpOWpCMqmMVmPZKd8pCDWyvjnZYbLO9QkofHkMLEFD
	 ie6ff4B7S3/nLTiJw48BYu7XbUCZYPKOTQoD3gMDn2VUkT/5IGHuIdSa0HgX86bquCaOm
	 i8VgNAyOxdmrczh1aXFe2jg3EpI/w2RZp+Yzo0uua2uyid00U4ZX31hfMS0S5Cj3pOPt4
	 khnAjZIC+n4Ie0QK8CYkAFmAXoNX7PiiR8XiChbU6L5QX0ObzzLk9MPo4lmfyWqlHjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBINaHqV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE57D60C218C;
	Mon, 21 Dec 2026 17:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBINaHqV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 870271F008B5;
	Mon, 21 Dec 2026 17:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874919;
	bh=oYBBqE/24oastVaNeUp9BO2UjQMQCbW4ZafcbDX6rT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LBINaHqV0vzzQTKxfZT4EfpoU4Lt/fP68ZPqv+X098+qvx9KvKsQ7IR1s6zcP4nw7
	 3xbd6lCqtCSeQgYfsVuzplQO8LQPiJMyn3LVcQ0TBZ6bQZpm6MIIEsjfuNHdf0WXVE
	 TSevnthV2nXIzBOjfigO4Tw1vC+GNz3KHWLQs3sFHRj/cW3dr+HfOxkEi0svQ/8rfq
	 lhbf8vfmJ84a6BLFifmeNKZw88OKiVTn4T2tej/ao5Y0pxhhAQ9noZ1BWkWd6oBM3u
	 B7qmsUTO94T40mf0zg/drzM9Q+ejvYqDjfjoHAy7dj36Wn2xstlmRu+QNjCfenMPiH
	 0TeolCNKbR0Hw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Werner Sembach <wse@tuxedocomputers.com>,
	Armin Wolf <W_Armin@gmx.de>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	hdegoede@redhat.com,
	markgross@kernel.org,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] platform/x86: uniwill-laptop: Fix brightness notify for 3 level keyboards
Date: Mon, 21 Dec 2026 12:04:13 -0500
Message-ID: <20261221171316.1184659-938-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Werner Sembach <wse@tuxedocomputers.com>

[ Upstream commit da7d021af43d696d7d645a008a259713c775c82b ]

The devices with 3 brightness level keyboards send
UNIWILL_OSD_KB_LED_LEVEL0, UNIWILL_OSD_KB_LED_LEVEL2, and
UNIWILL_OSD_KB_LED_LEVEL4 and not UNIWILL_OSD_KB_LED_LEVEL0,
UNIWILL_OSD_KB_LED_LEVEL1, and UNIWILL_OSD_KB_LED_LEVEL2.

This patch maps the events correctly to brightness levels 0, 1, and 2.

Signed-off-by: Werner Sembach <wse@tuxedocomputers.com>
Reviewed-by: Armin Wolf <W_Armin@gmx.de>
Link: https://patch.msgid.link/20260822003012.851574-1-wse@tuxedocomputers.com
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# platform/x86: uniwill-laptop: Fix brightness notify for 3 level
keyboards (upstream da7d021af43d6), checked against v7.3.6

## Phase 1: Commit message forensics
- **1.1** Record: [platform/x86: uniwill-laptop] [Fix] [map the
  keyboard-backlight hotkey WMI events to the right brightness levels on
  keyboards with 3 levels]
- **1.2** Record: Signed-off-by Werner Sembach (TUXEDO Computers).
  Reviewed-by Armin Wolf (the driver's author) and Ilpo Järvinen (pdx86
  maintainer, who committed it). There is a Link: to the v3 posting. No
  Fixes:, Reported-by:, Tested-by: or Cc: stable tags.
- **1.3** Record: Keyboards with 3 brightness levels (max_brightness 2)
  send the EC events LEVEL0, LEVEL2 and LEVEL4, not LEVEL0, LEVEL1 and
  LEVEL2. The driver passes the raw level to
  `led_classdev_notify_brightness_hw_changed()`. Userspace therefore
  sees 2 when the hardware is at level 1, and 4 when the maximum is 2.
  No version information is given.
- **1.4** Record: This is an explicit bug fix, not a disguised one.

## Phase 2: Diff analysis
- **2.1** Record: One file, +26/-0, all in `uniwill_notify_kbd_led()`. A
  single-function surgical fix.
- **2.2** Record: Before, the event level was forwarded unchanged.
  After, for max_brightness 4 nothing changes. For max_brightness 2 the
  levels map 0→0, 2→1, 4→2, and any other level returns -EINVAL. Any
  other max_brightness also returns -EINVAL. Only the hotkey
  notification path changes.
- **2.3** Record: A logic/correctness bug. A wrong value, sometimes
  outside the valid range, goes into `led_cdev->brightness_hw_changed`.
  That is the sysfs `brightness_hw_changed` attribute that userspace
  (UPower/desktop OSD) reads.
- **2.4** Record: The fix is obviously correct, and the switch was
  written by Armin Wolf in his v1 review. The -EINVAL default cannot
  fire for any configuration in this tree: the only descriptors with
  KEYBOARD_BACKLIGHT use max 4 (machenike_l16p) and max 2 (x4sp4nal),
  and `force` mode sets 4. Regression risk is essentially nil.

## Phase 3: Git history
- **3.1** Record: `uniwill_notify_kbd_led()` came in with 63af040b0b406
  ("Add keyboard backlight support"). The only max_brightness=2 device
  is the AiStone X4SP4NAL, added by efd0636aaedb0. Both commits are
  ancestors of v7.3.
- **3.2** Record: There is no Fixes: tag. The effective origin is
  63af040b0b406 plus efd0636aaedb0, both in this tree.
- **3.3** Record: The only uniwill commit between v7.3 and the fix is
  c78e206963e56, a comment typo fix that is not needed. The companion
  patch 2/2 (81655643e6cbf, "Enable kb backlight and lightbar for
  TUXEDO") is feature enablement and not a prerequisite. The fix stands
  alone.
- **3.4** Record: The author is the TUXEDO platform maintainer-side
  contributor. The reviewer, Armin Wolf, wrote the driver.
- **3.5** Record: The fix has no dependencies. `git apply --check` on
  v7.3.6 exits 0, so it applies cleanly.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` found v1 (2026-07-25), v2 (2026-08-06) and
  v3 (2026-08-22). The committed version is v3. In v1, Armin asked for
  the translation to happen in `uniwill_notify_kbd_led()`, because WMI
  latency means the brightness may have changed by the time the event
  arrives. He also supplied the switch block that was applied.
- **4.2** Record: v3 has Armin's Reviewed-by. Ilpo applied it on
  2026-10-05. There were no NAKs. Ilpo's only objection in the thread
  was to patch 2/2, not this one.
- **4.3** Record: There is no bug report link. The issue comes from the
  author's own hardware knowledge.
- **4.4** Record: The series is 2 patches. 1/2 is this fix; 2/2 is
  TUXEDO enablement and is not needed here.
- **4.5** Record: The lei search of the stable list timed out (exit
  124). UNVERIFIED.

## Phase 5: Semantic analysis
- **5.1–5.4** Record: The only caller is the WMI notifier, on the
  UNIWILL_OSD_KB_LED_LEVEL0..4 events, which fire when the user presses
  Fn+backlight. It reaches `led_classdev_notify_brightness_hw_changed()`
  (drivers/leds/led-class.c:164). That function stores the value, which
  `brightness_hw_changed_show()` emits verbatim, and calls
  `sysfs_notify`. The trigger is user-driven and happens on every
  keypress.
- **5.5** Record: No sibling instances were found.

## Phase 6: Local tree
- **6.1** Record: The buggy code is present in v7.3.6 (uniwill-
  acpi.c:1629). The x4sp4nal descriptor has `.kbd_led_max_brightness =
  2` (line 2860).
- **6.2** Record: Clean apply.
- **6.3** Record: No related fix is present (`git log v7.3..HEAD --
  drivers/platform/x86/uniwill/` is empty).

## Phase 7: Subsystem
- Record: A platform/x86 laptop driver, PERIPHERAL but actively
  developed.

## Phase 8: Impact and risk
- **8.1** Record: Users of the AiStone X4SP4NAL (3-level single-colour
  keyboard backlight).
- **8.2** Record: Triggered on every Fn keyboard-backlight keypress, by
  an unprivileged local user.
- **8.3** Record: Userspace gets wrong brightness_hw_changed values: 2
  when the real level is 1, and 4 with max_brightness 2, which is out of
  range. The OSD and the brightness state shown by desktop environments
  are therefore wrong. No crash. Severity LOW-MEDIUM: functionally
  incorrect userspace ABI values. How each desktop environment handles
  the out-of-range value is UNVERIFIED.
- **8.4** Record: Small but real user-visible benefit; near-zero risk.
  The ratio is favourable.

## Phase 9: Synthesis
**For backporting:**
- It is a real, deterministic bug on hardware this tree supports.
- It is 26 lines in one function and was suggested and reviewed by the
  driver's author.
- It applies cleanly and needs nothing else.
- No configuration in this tree can hit the new -EINVAL paths.

**Against backporting:**
- Severity is modest: wrong notification values, no crash.
- It affects a single device model.

**Unresolved:**
- Whether there was any stable-list discussion (the lei search timed
  out).
- The exact behaviour of each desktop environment with an out-of-range
  value.

**Stable rules:**
1. Obviously correct and tested: PASS (reviewed by the driver author and
   the maintainer).
2. Fixes a real bug: PASS.
3. Important issue: PASS, marginally. Incorrect values in a sysfs ABI on
   every hotkey press.
4. Small and contained: PASS (+26 lines, one function).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (clean).

**Exception category:** None. It is close to a hardware-behaviour
workaround for the 3-level EC.

The fix corrects a user-visible misreport on hardware supported in
v7.3.6, is tiny and self-contained, and carries no realistic regression
risk.

## Verification
- [Phase 1] Read the upstream commit (`git show da7d021af43d6`): 26
  insertions, tags as listed above.
- [Phase 2] Read `uniwill_notify_kbd_led()` and the notifier switch at
  uniwill-acpi.c:2217-2241. Read
  `led_classdev_notify_brightness_hw_changed()` and
  `brightness_hw_changed_show()` in led-class.c.
- [Phase 3] Ran `git merge-base --is-ancestor` for 63af040b0b406,
  efd0636aaedb0 and 79c5e5d6909ab against v7.3: all are ancestors.
- [Phase 3] Ran `git log v7.3..da7d021af43d6 -- uniwill/`: only the typo
  fix c78e206963e56 sits in between.
- [Phase 3] Ran `git apply --check` of the upstream patch on v7.3.6:
  exit 0.
- [Phase 4] `b4 dig -a`: v1/v2/v3 found. The v1 review shows Armin
  proposing this exact switch. The v3 thread has Armin's R-b and Ilpo's
  applied notice, with no objections.
- [Phase 6] Grepped descriptors: only machenike_l16p (max 4) and
  x4sp4nal (max 2) set KEYBOARD_BACKLIGHT, and force mode sets 4. The
  -EINVAL default cannot fire here.
- UNVERIFIED: stable-list history (lei timed out); how userspace handles
  the out-of-range value 4.

**YES**

 drivers/platform/x86/uniwill/uniwill-acpi.c | 26 +++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/platform/x86/uniwill/uniwill-acpi.c b/drivers/platform/x86/uniwill/uniwill-acpi.c
index 7a2eeaec4c961..5df3611919ce3 100644
--- a/drivers/platform/x86/uniwill/uniwill-acpi.c
+++ b/drivers/platform/x86/uniwill/uniwill-acpi.c
@@ -1631,6 +1631,32 @@ static int uniwill_notify_kbd_led(struct uniwill_data *data, int brightness)
 	struct led_classdev *led_cdev;
 	int ret;
 
+	/*
+	 * The devices with 3 brightness level keyboards send
+	 * UNIWILL_OSD_KB_LED_LEVEL0, UNIWILL_OSD_KB_LED_LEVEL2, and
+	 * UNIWILL_OSD_KB_LED_LEVEL4 which need to be mapped to 0, 1, and 2.
+	 */
+	switch (data->kbd_led_max_brightness) {
+	case 4:
+		break;
+	case 2:
+		switch (brightness) {
+		case 0:
+			break;
+		case 2:
+			brightness = 1;
+			break;
+		case 4:
+			brightness = 2;
+			break;
+		default:
+			return -EINVAL;
+		}
+		break;
+	default:
+		return -EINVAL;
+	}
+
 	if (data->kbd_led_single_color)
 		led_cdev = &data->kbd_led_cdev;
 	else
-- 
2.53.0

