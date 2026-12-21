Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875294;
	b=GYRVo6XX6mrhshv4LbUejUFyFlYXiSBKKaLMDo81JzILDh4ZE4Mr+QXmNNjwF1Y8dHtl
	 XGT5u7NMCMyH4OZt1ep70owEJesGN42DEHFATdsmup8A75fjj6Y+6pQzrEbakZ0eGLNHx
	 OvosHBnSU9fp1H5pPKnOKZCnzCkGBysvqvbuaBVgQjW6+u0Ki98m08iHyh05bWevRfYw0
	 N4F1lL7WTBKvTXvY2V6HraJex4YD29Ew9BNOAeD3RbtZFxXboATKHoZMWtM+4nQP+MVvX
	 ABSow8FL3Eo53DY4Mt2Hs3tWJVWECqCbRxCfgiZ2xZPfTMxF2HLGBNYc1bxUuomRIWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xNuetUpItdjfAbkEuOvwxLjcjDJ3lZHfLlMnjPY5AH4=;
	b=NR77vjn+ZlZfSySfVmCr3m1HA+EdA1lx3Yojcc9fqZgsYa8+hDWpyGMpUQXpUWzmVcpE
	 bRzmmDBlY/aXzwmGmR++ZT8v3lyp8s5YGtlaTNgL/NS48fct901BB0cGZW2FCtXfH9GlN
	 89NEAxEUuzkBh4NbewAHlDEygBRA53P+gS18t+5c437NYqdzoQPGjk6dAPbU6TGjOtG58
	 THsedg2Md+/7wJLVV4yBhjYmsMIEnEilOkBpqME+GLiB1qwiu7lbCxKoW7WigtA2fiytq
	 N2Mpn8uOwwdkqG9JtPuTt54vnnKWypzZXCpioP9Bnbs6h1HMEscic0T7TP79cgB5Atw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im0HtdqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB13619BA1E;
	Mon, 21 Dec 2026 17:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Im0HtdqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4652B1F00AE7;
	Mon, 21 Dec 2026 17:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875294;
	bh=xNuetUpItdjfAbkEuOvwxLjcjDJ3lZHfLlMnjPY5AH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Im0HtdqMqlj/DI7F90SejHkGRbcebxVjqE6G3NXBS6CXnUipoyXKzgkX7C1BsjaU5
	 MYZYdStW8PAsghAssP/YYSqlFWqf5Lgr57qm7gHoL1kd5AVwk1YPbE7H+G1sxL/fO1
	 dJpmyfusaayuTnkCcsEjMa4HKHso2NpwvpUbddh7USbzpNtE/T7Ao7GRYgIiqt3H/X
	 8OK3AFtjUq6YM4G85TvqcRJ3IRoY5T+zA4BiIcPNJajhhvUbRn4hFM4Hc9BJZsMGvV
	 Zmuq7ZVBxjtCjzbp/XEqRKB1y9ulLrCW1DOAmvSOsv3QZQ5n31scBDxU4hXiDRAFMf
	 mWLq64f1onE2A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Fabrice Gasnier <fabrice.gasnier@foss.st.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] usb: typec: mux: gpio-sbu: enable when only used for orientation
Date: Mon, 21 Dec 2026 12:07:35 -0500
Message-ID: <20261221171316.1184659-1140-sashal@kernel.org>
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

From: Fabrice Gasnier <fabrice.gasnier@foss.st.com>

[ Upstream commit 40a050c1bca6ddad5546feb88950b03b87dc8fc6 ]

When used as orientation-switch only (no mode-switch, e.g. no altmode),
the optional enable gpio remains disabled.
Enable it from the switch_set() routine, in this case, when the
orientation is set and the enable-gpios property has been provided.
Move enable GPIO configuration after the swapped configuration has
been done, to avoid possible glitches in case both signals are changed.

Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Link: https://patch.msgid.link/20260826-usb-fusb340-v1-v3-2-11927682504d@foss.st.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The orientation-only enable path is missing from this v7.3.6 tree, and
the patch turns the mux on for boards that already describe that setup.
It should be backported.

## Phase 1: Commit message forensics

**Record:** [usb: typec: mux] [enable] [drive the optional enable GPIO
from the orientation switch when the device is not a mode-switch]

Tags present:
- `Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>` (Type-C
  maintainer)
- `Signed-off-by: Fabrice Gasnier <fabrice.gasnier@foss.st.com>`
- `Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>`
- `Link: https://patch.msgid.link/20260826-usb-
  fusb340-v1-v3-2-11927682504d@foss.st.com`

No `Fixes:`, `Reported-by:`, `Tested-by:`, or `Cc: stable`. That absence
is expected for this review.

The body describes a real failure: with orientation-switch only (no
mode-switch / no altmode), `enable-gpios` stays at the probe default
(inactive). The fix asserts it from `gpio_sbu_switch_set()` when
orientation is normal or reverse, and programs the select GPIO before
the enable GPIO so both edges do not glitch the switch.

This is a hidden functional fix. "Enable" here means the switch was left
off.

## Phase 2: Diff analysis

**Record:** `drivers/usb/typec/mux/gpio-sbu-mux.c`, +10/−3. Functions:
`gpio_sbu_switch_set()`, `gpio_sbu_mux_probe()`. Single-file surgical
change.

Before: `enabled` is copied from the saved flag.
`TYPEC_ORIENTATION_NONE` forces it false. Normal/reverse only update
`swapped`. The enable GPIO is written only when that flag changes, so it
stays low unless `gpio_sbu_mux_set()` later sets it for a DisplayPort
state. Enable is written before select.

After: probe stores `device_property_read_bool(dev, "mode-switch")`
before `typec_switch_register()`. If that property is absent,
normal/reverse set `enabled = true`. Select is written first, then
enable.

Bug class: logic/correctness on the cable-orientation path. Devices that
are not mode-switches never reach the altmode path that turns the switch
on.

Quality: the new assignment is gated on `!mode_switch`, so altmode
boards keep enable under `gpio_sbu_mux_set()`.
`gpiod_set_value_cansleep(NULL, …)` is a silent no-op (`validate_desc()`
returns 0 for NULL), so orientation-only nodes without `enable-gpios`
stay safe. The property is read before registration, which closes the
probe race called out on v1. No new API, no lock-order change, no public
structure change.

## Phase 3: Git history

**Record:** The enable-stays-low behavior comes from `065ded319d39c`
(2023-01-24, "usb: typec: mux: Introduce GPIO-based SBU mux"), which is
an ancestor of HEAD. `df1c5d55abc11` (2024-06-04) made the enable GPIO
optional for orientation-only use and did not start driving it. Recent
history of this file is that introduction, the optional-GPIO change,
sleep-capable GPIO access, and the platform-remove conversion. No
prerequisite series is missing. `device_property_read_bool()` is already
in `include/linux/property.h`. The patch is standalone; patch 1/2 of the
same series only adds an `onnn,fusb340` compatible and is not required
for this driver change.

Fabrice Gasnier is a long-time STM32/USB contributor, not the gpio-sbu
author. Heikki Krogerus maintains the Type-C mux core.

## Phase 4: Mailing list

**Record:** Thread `20260826-usb-
fusb340-v1-v3-2-11927682504d@foss.st.com` (9 messages). Series is
`[PATCH v3 0/2]`, and this commit is patch 2/2. Cover letter: FUSB340 on
STM32MP25 DK is an orientation-only SuperSpeed switch whose enable pin
is a SoC GPIO, so the switch never turns on. v1 was acked by Heikki.
v2/v3 moved the property read before `typec_switch_register()` and the
enable write after the select write, matching the v1 review notes. v3 is
the applied version. Greg took the series. Xu Yang questioned putting a
SuperSpeed switch compatible in the SBU binding (patch 1/2 only); no NAK
of the driver change. No `Cc: stable` in the thread. A lore stable
search page did not mention this subject.

## Phase 5: Call chain

**Record:** Modified functions are `gpio_sbu_switch_set` and
`gpio_sbu_mux_probe`.

`gpio_sbu_switch_set` is the `typec_switch_desc.set` callback. Callers:
`typec_switch_set()` → `typec_set_orientation()`. That is reached from
TCPM (`tcpm_mux_set()`, used by the PTN5110/TCPCI ports on the i.MX
boards), UCSI, and TI TPS6598x. It runs when a cable orientation is
detected, which is a normal plug-in path, not an error path.

`gpio_sbu_mux_set` runs only if a consumer found the device via the
`mode-switch` property (`fwnode_typec_mux_get()`). Without that property
the mux callback is never invoked, which is why enable stayed false.

No sibling driver in this tree has the same missing orientation-enable
assignment.

## Phase 6: This tree (v7.3.6)

**Record:** `git describe HEAD` is `v7.3.6`. `Makefile` is `VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`. `drivers/usb/typec/mux/gpio-sbu-mux.c`
matches the pre-patch blob `1834f1a2dd9d`. `mode_switch` is absent. The
patch applies cleanly.

In-tree users of `gpio-sbu-mux` with `enable-gpios` and `orientation-
switch` and without `mode-switch`, wired to USB-C `port@1` (SuperSpeed):

- `arch/arm64/boot/dts/freescale/imx8qxp-mek.dts` (since
  `2faf4ebcee2e5`, 2023-04-06)
- `arch/arm64/boot/dts/freescale/imx8qm-mek.dts` (since `b237975b2cd58`,
  2024-09-04)
- `arch/arm64/boot/dts/freescale/imx8mp-ultra-mach-sbc.dts` (since
  `d1c1400bd3b8b`, 2025-08-20)

Binding `5220d8b04a840` already allows a missing `mode-switch` for the
i.MX8QXP CBDTU02043. Qualcomm boards that also have `mode-switch` keep
the old altmode enable path. Orientation-only nodes with no enable GPIO
(Huawei Gaokun, Aquila) hit the NULL-GPIO no-op. `onnn,fusb340` and the
STM32MP25 DT are not in this tree; the same bug is already present on
the three i.MX boards. No earlier fix for this behavior is in the file
history.

## Phase 7: Subsystem

**Record:** USB Type-C mux, `CONFIG_TYPEC_MUX_GPIO_SBU`. Criticality:
IMPORTANT for boards that route SuperSpeed through this GPIO switch;
peripheral relative to the whole kernel. The driver has been stable
since 2023 with only small follow-ups.

## Phase 8: Impact and risk

**Record:** Affected population is config- and board-specific
(`CONFIG_TYPEC_MUX_GPIO_SBU` plus an orientation-only node that has
`enable-gpios`). Trigger is plugging a USB-C cable so TCPM/UCSI sets
orientation. Not an unprivileged software trigger. Failure mode: the
enable GPIO stays inactive, so the SuperSpeed switch stays off and the
port falls back to USB 2.0. Severity HIGH for those boards (link does
not come up at SuperSpeed), not a panic or memory-safety bug.

Benefit: those boards get a working SuperSpeed mux; altmode laptops are
unchanged. Risk: low. About ten lines, maintainer-acked, behavior change
limited to `!mode_switch`.

## Phase 9: Synthesis

For backporting: the enable pin is never asserted on a real plug-in
path; three in-tree boards hit it; the fix is small, correct, and acked
by the Type-C maintainer; altmode users keep the old enable policy; NULL
enable GPIOs stay safe; the patch applies to this file as-is.

Against: not a crash, leak, or CVE; the series was written for STM32MP25
hardware whose DT is not here yet; no `Tested-by` on the i.MX boards; no
stable nomination. Those do not outweigh a broken SuperSpeed switch on
boards this tree already ships.

Stable checklist:
1. Obviously correct and tested: PASS (code matches the DT model; Heikki
   acked v1 and v3; v3 includes the probe-order and glitch fixes)
2. Fixes a real bug that affects users: PASS (i.MX8QM/QXP MEK and
   Ultratronik i.MX8MP)
3. Important issue: PASS (SuperSpeed path left disabled)
4. Small and contained: PASS (+10/−3, one file)
5. No new features or APIs: PASS (uses the existing `mode-switch`
   property)
6. Applies to this tree: PASS (blob `1834f1a2dd9d` is the current file)

Not a device-ID, quirk-table, DT-only, build, or documentation
exception. It is a driver logic fix for hardware that is already
described.

## Verification

- [Phase 1] Parsed subject and tags from the supplied message; Acked-by
  Heikki Krogerus, SOB Fabrice Gasnier and Greg KH, Link msgid
  `20260826-usb-fusb340-v1-v3-2-11927682504d@foss.st.com`. No
  Fixes/Reported-by/Tested-by/Cc stable.
- [Phase 2] Diff is +10/−3 in `gpio_sbu_switch_set` and
  `gpio_sbu_mux_probe`. Current file matches that pre-image.
- [Phase 2] `gpiod_set_value_cansleep()` uses `VALIDATE_DESC()`;
  `validate_desc()` returns 0 for NULL with no warning
  (`drivers/gpio/gpiolib.c`).
- [Phase 3] `git blame`: switch logic from `065ded319d39c` (2023-01-24);
  optional enable from `df1c5d55abc11` (2024-06-04). Both are ancestors
  of HEAD.
- [Phase 3] `git log --oneline -- drivers/usb/typec/mux/gpio-sbu-mux.c`:
  no `mode_switch` commit. `device_property_read_bool` exists in
  `include/linux/property.h`.
- [Phase 4] `b4 mbox` on the msgid: v3 2/2, cover letter describes
  STM32MP25 FUSB340 SuperSpeed enable stuck off. Heikki Acked-by. v1→v3
  fixed probe ordering and GPIO order. Xu Yang's comment is about the
  FUSB340 compatible in patch 1/2.
- [Phase 4] Stable lore search page had no hit for this subject. No
  stable nomination in the thread.
- [Phase 5] `typec_set_orientation()` calls `typec_switch_set()`; TCPM
  calls it from `tcpm_mux_set()`. `fwnode_typec_mux_get()` matches only
  nodes with `mode-switch`.
- [Phase 6] `git describe HEAD` → `v7.3.6`. File blob
  `1834f1a2dd9dd082648050c6aace4124ed70fd38`. `mode_switch` absent.
- [Phase 6] DT: `imx8qxp-mek.dts`, `imx8qm-mek.dts`, `imx8mp-ultra-mach-
  sbc.dts` have `enable-gpios` + `orientation-switch` and no `mode-
  switch`, linked to connector `port@1`. Binding says `port@1` is
  SuperSpeed. `onnn,fusb340` is not in `gpio-sbu-mux.yaml`.
- [Phase 8] Failure is a disabled SuperSpeed switch on cable
  orientation, not an oops. Altmode nodes keep `mode_switch == true`, so
  enable stays under `gpio_sbu_mux_set()`.
- UNVERIFIED: no runtime test on i.MX hardware, and the CBTU02043 pin
  datasheet was not fetched. The DT `enable-gpios` flags plus the driver
  treating logical 1 as "enabled" are what the code and bindings say.

**YES**

 drivers/usb/typec/mux/gpio-sbu-mux.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/typec/mux/gpio-sbu-mux.c b/drivers/usb/typec/mux/gpio-sbu-mux.c
index 1834f1a2dd9dd..b1aa976aca240 100644
--- a/drivers/usb/typec/mux/gpio-sbu-mux.c
+++ b/drivers/usb/typec/mux/gpio-sbu-mux.c
@@ -17,6 +17,7 @@ struct gpio_sbu_mux {
 
 	struct typec_switch_dev *sw;
 	struct typec_mux_dev *mux;
+	bool mode_switch;
 
 	struct mutex lock; /* protect enabled and swapped */
 	bool enabled;
@@ -40,19 +41,24 @@ static int gpio_sbu_switch_set(struct typec_switch_dev *sw,
 		enabled = false;
 		break;
 	case TYPEC_ORIENTATION_NORMAL:
+		if (!sbu_mux->mode_switch)
+			enabled = true;
 		swapped = false;
 		break;
 	case TYPEC_ORIENTATION_REVERSE:
+		if (!sbu_mux->mode_switch)
+			enabled = true;
 		swapped = true;
 		break;
 	}
 
-	if (enabled != sbu_mux->enabled)
-		gpiod_set_value_cansleep(sbu_mux->enable_gpio, enabled);
-
 	if (swapped != sbu_mux->swapped)
 		gpiod_set_value_cansleep(sbu_mux->select_gpio, swapped);
 
+	/* If both enabled and swapped transition, set enable GPIO after to avoid glitches */
+	if (enabled != sbu_mux->enabled)
+		gpiod_set_value_cansleep(sbu_mux->enable_gpio, enabled);
+
 	sbu_mux->enabled = enabled;
 	sbu_mux->swapped = swapped;
 
@@ -120,6 +126,7 @@ static int gpio_sbu_mux_probe(struct platform_device *pdev)
 	sw_desc.fwnode = dev_fwnode(dev);
 	sw_desc.set = gpio_sbu_switch_set;
 
+	sbu_mux->mode_switch = device_property_read_bool(dev, "mode-switch");
 	sbu_mux->sw = typec_switch_register(dev, &sw_desc);
 	if (IS_ERR(sbu_mux->sw))
 		return dev_err_probe(dev, PTR_ERR(sbu_mux->sw),
-- 
2.53.0

