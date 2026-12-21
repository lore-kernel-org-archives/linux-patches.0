Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874770;
	b=WyKZHGdAHDPgy/ecTe1e2KQWzP1BllXEZ4bbVQGOkot7lRiUEav85KvFEcpHyZCeWOby
	 MHlbI45YVyyHOppwOabKqfE4/tzd1sBWwc1qdPG9RuLdtYC/cyCSH2uCmmHGxPk13RzVe
	 7JXDDkHbDZDmnO095D9ixmBU3wEYzb1nGZDVyrYmI3Y1mPFBCUVii+wPwPlb09XwkebN4
	 vUybfGjRYZOXiYrJ4WyUDnuNw69o3TUgCDLfh6ooRrGtI411EF4sRYMlkVinaQXpR0lLw
	 1Ub9JsYxlqbRLWhN7Nemox27TA5MDXrsvvu8k5Ix0/2TPWCtB8fM5/Y/DBW3lxo9LQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=4qv+49eFBbarLT7GaVGwjLJsWbJGax7x4admoo0B10I=;
	b=EgKjszr1QqVLzUeL6Yaq1mcGiA0y4SyGhGJIqhstuAS4F4RygP61NUCapkd/Jl4iVQrn
	 nY1t7BX5YdmShzSzLG09E5E/vAEPrhAzuoSm5LeGlynJ36JlBYV4ZdwDXP91q4sHHJCkX
	 6cfxNu+RaSDqZiQuenkY/78VFPrA9Y4XdbYER3+ObzzZvndYxnpOe6nOEr1As2Ppo1tU2
	 8JvlPP4RflvqAkNDjIgwhWVSzBVv83WiVoWfgDrQimNn0ifhdSZjQFB+xs/9Xc5nKN0Yf
	 dwv1C0ProBOvuJiiwcKkUQ6+rsVd8ddCM/UcU+bodhukoJn89hNy7ug9MIbMlq8UM4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxDDEdqm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D9260BA203;
	Mon, 21 Dec 2026 17:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bxDDEdqm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E3981F000DB;
	Mon, 21 Dec 2026 17:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874770;
	bh=4qv+49eFBbarLT7GaVGwjLJsWbJGax7x4admoo0B10I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bxDDEdqm6rX6BhpvEoeKxaIRsFFTi3qz14oN992RCfWLOpkaif40/3chg5AGMIewk
	 exKdVPhwWK8XNADDkhjxpnG/NmZZvRkX+5mg+CFdjynjeawatmFpT0tZT+xbXJRMdf
	 sPuP8UYX66UkI/00Oy9i3Pqicpgcuay0OPpN9GiOLxzO5XS+NCOKkptjHAAhhxW/hw
	 siwlWkIIF+dQ9ButP7tFBG+GNK8hh4aWb8d78iYu5+A2ZxM/xchqxweDJigxe+pw2a
	 ngfAKkTmr5uLmur+Y5WuPjt65wA0j6ZyjwD479fDEhx8Ume/lZwKhgt5jK/RXjaL9H
	 Q5N9Mf1OIx3Zg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: David Stephenson <git@davidstephenson.net>,
	Sebastian Reichel <sre@kernel.org>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] platform: arm64: thinkpad-t14s-ec: don't send KEY_KBDILLUMTOGGLE on Fn+Space
Date: Mon, 21 Dec 2026 12:02:47 -0500
Message-ID: <20261221171316.1184659-852-sashal@kernel.org>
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

From: David Stephenson <git@davidstephenson.net>

[ Upstream commit 7de070313d444e37d2e0e2c3d026b887e69f1558 ]

On the T14s, the EC already steps the keyboard backlight when you press
Fn+Space: off, then low, then high.

We report that change with t14s_kbd_bl_update() (brightness_hw_changed).
We then also send KEY_KBDILLUMTOGGLE.

The extra key is the problem. Desktops treat it as "please toggle the
light." GNOME calls Keyboard.Toggle() and changes the LED itself. That
fights the EC's three steps. The on-screen bar also stays empty,
because Toggle() always returns 0%.

thinkpad_acpi on x86 already skips the key when the firmware changed
the light. It only uses brightness_hw_changed. Do the same here: keep
the LED update, do not send KEY_KBDILLUMTOGGLE.

Tested on a Lenovo ThinkPad T14s Gen 6 (21N1, Snapdragon X Elite) with
GNOME. After this change the OSD bar tracks off / 50% / 100%.

Signed-off-by: David Stephenson <git@davidstephenson.net>
Reviewed-by: Sebastian Reichel <sre@kernel.org>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Link: https://patch.msgid.link/20260825193556.133277-1-git@davidstephenson.net
Reviewed-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: thinkpad-t14s-ec, stop sending KEY_KBDILLUMTOGGLE on
Fn+Space (upstream 7de070313d444, v7.4-rc1)

**Local tree:** v7.3.6 (`git describe HEAD`; Makefile says 7.3.6).

**Recommendation: backport.** When Fn+Space is pressed, the driver
reports a key event that GNOME answers by toggling the keyboard
backlight itself, which conflicts with the EC's own off/low/high cycle.
Fn+Space has misbehaved this way since the driver was added in v6.18.
The fix changes one line and adds a comment, applies cleanly to v7.3.6,
was reviewed by the driver author, Hans de Goede and the subsystem
maintainer, and was tested on the hardware. The risk is low and limited
to one laptop model.

## Phase 1: Commit message forensics
- **1.1 Subject.** `platform: arm64: thinkpad-t14s-ec:`, verb "don't
  send". It stops a key event that is wrong for this hardware.
- **1.2 Tags.**
  - Signed-off-by: David Stephenson (author) and Ilpo Järvinen (pdx86
    maintainer).
  - Reviewed-by: Sebastian Reichel (wrote the driver), Hans de Goede
    (former pdx86 maintainer), Ilpo Järvinen.
  - Link:
    patch.msgid.link/20260825193556.133277-1-git@davidstephenson.net
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable tags. The body
    says it was tested on a T14s Gen 6 (21N1, Snapdragon X Elite) with
    GNOME.
- **1.3 Body.** On Fn+Space the EC already steps the backlight off → low
  → high. The driver reports that through `brightness_hw_changed`, then
  also sends KEY_KBDILLUMTOGGLE. GNOME treats the key as "toggle", so it
  calls `Keyboard.Toggle()` and sets the LED itself, overriding the EC.
  The on-screen display bar also stays empty.
- **1.4 Hidden fix?** It is an open bug fix for wrong hotkey behaviour,
  though it is not described with "fix" wording.

## Phase 2: Diff analysis
- **2.1 Scope.** One file, +7/−1, in `t14s_ec_irq_handler()`. Six of the
  added lines are a comment; the only code change is `fallthrough;` →
  `break;`.
- **2.2 Before and after.** Before, the `T14S_EC_EVT_KEY_FN_SPACE` case
  called `t14s_kbd_bl_update()` and then fell through to
  `sparse_keymap_report_event()`, which emitted KEY_KBDILLUMTOGGLE.
  After, it calls `t14s_kbd_bl_update()` and stops. Every other key case
  is unchanged.
- **2.3 Bug type.** Logic and hardware interaction: the driver tells
  userspace to do something the firmware has already done.
- **2.4 Quality.** Trivially correct. `t14s_kbd_bl_update()` calls
  `led_classdev_notify_brightness_hw_changed()` (line 348), and the LED
  is registered with `LED_BRIGHT_HW_CHANGED` (line 354). The only
  regression risk is that userspace no longer sees KEY_KBDILLUMTOGGLE
  from this device.

## Phase 3: Git history
- **3.1 Blame.** Lines 488–494 come from 60b7ab6ce0309, "new driver"
  (Sebastian Reichel, v6.18, `platform-drivers-x86-v6.18-1~25`). The bug
  has existed since the driver was first added.
- **3.2 Fixes: tag.** None. In effect the buggy code is 60b7ab6ce0309,
  which is in this tree.
- **3.3 File history.** The tree has the driver plus 29be646f75c4 (IRQ
  race), 752630cb8c62, fc62cb6a3e11, 3c79c2e28a24 and fbab18baaf9a3.
  Upstream, the commits around this one are e70b4921c51d7 (dev_err_probe
  cleanup) and 4dd10fbbeb9c3 (treewide devm_kmalloc_obj); neither
  touches this hunk.
- **3.4 Author.** This is David Stephenson's only upstream commit in
  drivers/platform, so it carries weight through the reviewers: the
  driver author and two pdx86 maintainers.
- **3.5 Dependencies.** None. It is a single-line change in the switch
  statement.

## Phase 4: Mailing list
- **4.1** `b4 dig` found one version (v1, 2026-08-25) with no respins.
  The thread has four messages: Hans de Goede gave a plain R-b,
  Sebastian Reichel gave a plain R-b, and Ilpo applied it to review-
  ilpo-next on 2026-09-18. The thank-you mail includes the boilerplate
  note that fixes are mostly routed through for-next. There were no
  NAKs, no concerns and no stable nomination.
- **4.2 Recipients.** The author, Sebastian Reichel (driver author),
  Hans de Goede, and platform-driver-x86@vger.
- **4.3 Bug report.** No separate report; the author found it on their
  own hardware.
- **4.4 Series.** Standalone. `lei` on "thinkpad-t14s-ec" since August
  shows only this patch and an unrelated dt-bindings series.
- **4.5 Stable discussion.** None found.

## Phase 5: Semantic analysis
- **5.1** The only function touched is `t14s_ec_irq_handler()`.
- **5.2** It is a threaded IRQ handler registered with
  `devm_request_threaded_irq()` (line 593), and it runs on every EC
  event.
- **5.3** It calls `t14s_ec_read_evt()`, `t14s_kbd_bl_update()` →
  `led_classdev_notify_brightness_hw_changed()`, and
  `sparse_keymap_report_event()`.
- **5.4 Reachability.** Any user pressing Fn+Space on the laptop
  triggers it. Physical keypress only; there is no security angle.
- **5.5 Precedent.** In `thinkpad_acpi.c` the TP_HKEY_EV_KBD_LIGHT case
  (lines 11537–11557) only calls
  `led_classdev_notify_brightness_hw_changed()` and returns false, "Key
  events are suppressed by default hotkey_user_mask". When kbdlight is
  supported, `kbdlight_init` adds `TP_ACPI_HKEY_KBD_LIGHT_MASK` to the
  driver mask (line 5170). That confirms the commit's claim that the x86
  ThinkPad driver handles this the same way. No other arm64 EC driver
  sends KBDILLUM keys.

## Phase 6: Local tree
- **6.1** The buggy code is present here (lines 490–492,
  `fallthrough;`).
- **6.2** `git apply --check` of the upstream diff succeeds cleanly on
  v7.3.6.
- **6.3** No earlier fix for this is in the tree; 7de070313d444 is not
  an ancestor of HEAD.

## Phase 7: Subsystem
- **7.1** drivers/platform/arm64: the EC driver for one laptop family.
  Peripheral, but it is the stock Snapdragon X Elite ThinkPad.
- **7.2** The arm64 EC drivers are under active development.

## Phase 8: Impact and risk
- **8.1 Who is affected.** Owners of the T14s Gen 6 Snapdragon (and
  other boards using this EC driver) running GNOME or a similar desktop.
- **8.2 Trigger.** Every Fn+Space press.
- **8.3 Severity.** Low to medium. A hardware hotkey misbehaves (the
  desktop fights the firmware's backlight cycle, and the OSD is wrong).
  Nothing crashes and no data is lost.
- **8.4 Benefit vs risk.** Clear user-visible benefit at very low risk.
  Two caveats:
  - Userspace that bound KEY_KBDILLUMTOGGLE from this device loses that
    event.
  - If `CONFIG_LEDS_BRIGHTNESS_HW_CHANGED` is off, nothing is sent to
    userspace at all. The driver does not select it and it is not in the
    arm64 defconfig. The EC still cycles the backlight in that case.

## Phase 9: Synthesis
**For:**
- Real, reproducible, user-visible hotkey malfunction on supported
  hardware.
- One-line code change, tested on hardware, reviewed by the driver
  author and two pdx86 maintainers.
- Matches the long-standing thinkpad_acpi behaviour.
- Applies cleanly with no dependencies and no follow-up fixes upstream.

**Against:**
- Not a crash or corruption fix.
- Changes which input events userspace sees.
- The maintainer routed it through for-next, but per the boilerplate
  that is the default path for fixes now, so it says little.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| Obviously correct and tested | PASS (hardware-tested, three R-bs) |
| Real bug | PASS (backlight hotkey conflicts with the firmware under
GNOME) |
| Important issue | PASS (functional hardware breakage that bothers
users, though not a crash) |
| Small and contained | PASS (+7/−1, one switch case) |
| No new features or APIs | PASS (removes a spurious event) |
| Applies to this tree | PASS (clean apply) |

**Exception category:** close to a hardware-behaviour workaround or
quirk for a specific laptop.

## Verification
- [Phase 1] `git show 7de070313d444` confirms the message and tags; it
  sits at v7.4-rc1~47^2~189.
- [Phase 2] Diff shows one `fallthrough;` → `break;` plus a comment. The
  local file confirms `t14s_kbd_bl_update()` notifies hw_changed (line
  348) and the LED is registered with `LED_BRIGHT_HW_CHANGED` (line
  354).
- [Phase 3] `git blame -L 488,494` gives 60b7ab6ce0309, the "new driver"
  commit, contained in platform-drivers-x86-v6.18-1.
- [Phase 3] `git log origin/master --grep=7de070313d44 --
  drivers/platform/` finds no follow-up fixes. The author has no other
  commits in drivers/platform.
- [Phase 4] `b4 dig -a`: only v1 exists. `b4 dig -m`: the thread holds
  R-bs from Hans de Goede and Sebastian Reichel and Ilpo's applied
  notice for review-ilpo-next. No NAKs and no stable discussion.
- [Phase 4] `lei` on "thinkpad-t14s-ec" since 2026-08 found no related
  fixes or stable requests.
- [Phase 5] `thinkpad_acpi.c` lines 11537–11557 and 5169–5170 confirm
  the x86 driver suppresses the key and uses only
  `brightness_hw_changed`.
- [Phase 5] `git grep` finds no other arm64 EC driver emitting KBDILLUM
  keys.
- [Phase 6] `git describe HEAD` = v7.3.6. `git merge-base --is-ancestor`
  shows the commit is not in the tree. `git apply --check` applies
  cleanly.
- [Phase 8] Kconfig shows the driver selects LEDS_CLASS but not
  LEDS_BRIGHTNESS_HW_CHANGED.
- UNVERIFIED: how KDE or other desktops handle the old double signal;
  whether distro arm64 configs enable LEDS_BRIGHTNESS_HW_CHANGED;
  whether any userspace depends on KEY_KBDILLUMTOGGLE from this device.

**YES**

 drivers/platform/arm64/lenovo-thinkpad-t14s.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/arm64/lenovo-thinkpad-t14s.c b/drivers/platform/arm64/lenovo-thinkpad-t14s.c
index e7acb66b77f22..1ff9b1fe7a582 100644
--- a/drivers/platform/arm64/lenovo-thinkpad-t14s.c
+++ b/drivers/platform/arm64/lenovo-thinkpad-t14s.c
@@ -488,8 +488,14 @@ static irqreturn_t t14s_ec_irq_handler(int irq, void *data)
 	case T14S_EC_EVT_NONE:
 		break;
 	case T14S_EC_EVT_KEY_FN_SPACE:
+		/*
+		 * Firmware already cycles the keyboard backlight
+		 * (off / low / high). Notify userspace through the LED
+		 * class only. Emitting KEY_KBDILLUMTOGGLE as well makes
+		 * desktop environments toggle the LED a second time.
+		 */
 		t14s_kbd_bl_update(ec);
-		fallthrough;
+		break;
 	case T14S_EC_EVT_KEY_FN_F4:
 	case T14S_EC_EVT_KEY_FN_F7:
 	case T14S_EC_EVT_KEY_FN_4:
-- 
2.53.0

