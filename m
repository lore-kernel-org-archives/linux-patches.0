Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875110;
	b=owtQSmeHic9lnaK6RqqJ3jd5M1cN5CQM1R3oOwxh8U7/zSnpxgijOTzqBXMQ8slxFxka
	 PRSmyG/ppRyaCdcpYwZ5DT8oOhicH3IVFAH/aIXw4Jk9wnbz0+aOSEGUCPtfQiBlqKdEq
	 pJbRvUMLpi7mdVkpa2Bm/DSa0oFP91qM3jmmxUhHwE9btCVnLjN9jt+bsK5R2lcsxNkwR
	 3rTbq9x+wcHJpoLcbXV360/afV1M3BEIRisJa0i4WAW+s0SIVu75AKujfUCJRuyAsWDo1
	 TtUDyIaCdcJ6DDr4P17iLAoQhU15EQPTscnZ5sLoeCWrSi0jxB+ZBPGg6VAo3/VqQog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875110;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9xuagZkuXAQHxK47yJVZHGVDqc/3JI0NGogcyjrSY30=;
	b=Jpt/0JvdI7b42XpV7Zky/9Ji/cVujmPOcsxELc9R+qh7a84pM0v3L1d72SodG4g60CIv
	 2B4yoCvUMh7l7dL0jiWdhL6BRkfkY/dzF3zaqJdvGYd4cP9Au6VBYpPkRq6pRwWHJoM2Y
	 gmokOuac4bOPddp4EgDBzte3OsibgqnFZl8i0P/ovdj+HhxhtGZGhK4YOhtmzYhecBN/7
	 EqZquRZiabZ/FItfnOLX9ywhUeMJqRG3N65eXXUFredmjfo6upyPGCVUeGMeLnKGsYFDm
	 PsXcflzyGkiR714ztG2yJMWfopLbCnlyz5Q6+S5NhKvqF4ikmRQDdgc5WDnSVb+aHVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZB8baUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E40CF60894C1;
	Mon, 21 Dec 2026 17:45:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZB8baUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918F31F00AEB;
	Mon, 21 Dec 2026 17:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875109;
	bh=9xuagZkuXAQHxK47yJVZHGVDqc/3JI0NGogcyjrSY30=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QZB8baUqxILeRsiWX+bmLRB3F5iaZaUyDTJM47pEMe4Zhv+Rxb3YRncI/jwqDlmbc
	 zZfQBZRsYgUTgSY4/lztHxml/0VAu7dgIz4Rh393GP3/N51kM8fiqcungn2MDGrqzL
	 3xoALqoHXhU5US1ywdYGoHzK96f9NgE5H+mZ7qCwwNRrcvXWOs6TnSpwcGXlyKRRJF
	 h6WInviyccRu2TmQHNLE9SXMCO1TN+sMxMLC1tY85DvaIYoEhV5PjUv7nifulAfCR4
	 nUEsmGm2KHOXRxzTv+YDjiyCMAtuO7QqvO1XjDFF5Ot3uMwlDH1SPFO9GgXdWJZqoH
	 Z4guPxHrZYEvQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	"Dr. David Alan Gilbert" <dave@treblig.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] usb: typec: mux: ps883x: disable USB4 on incomplete USB4 platforms
Date: Mon, 21 Dec 2026 12:06:01 -0500
Message-ID: <20261221171316.1184659-1046-sashal@kernel.org>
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

From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>

[ Upstream commit 647f31f34d4010fa565de284ef4a5bbd099f6575 ]

On Qualcomm X1E80100 / X1P42100 platforms using the Parade PS883x
retimer, hotplugging USB4-capable docks such as the Lenovo 40B0 can
result in working USB but no DisplayPort output.

When the dock negotiates USB4, the retimer receives TYPEC_MODE_USB4
and forwards it via typec_mux_set(). The qmp-combo PHY then selects
USB3-only because no classic DP altmode SVID is present in the state,
leaving the DP transmitter and AUX channel disabled.

Reject USB4 with -EOPNOTSUPP on platforms whose USB4 / DP-tunneling
stack is not ready yet. The Type-C stack then falls back to USB3 + DP
Alt Mode. DP altmode configuration continues to use the existing
ps883x_set() path.

Use a machine-compatible table rather than a DT property so the quirk
stays inside the kernel and can be removed later without creating ABI.

Assisted-by: Grok(xAI):4.6
Tested-by: Dr. David Alan Gilbert <dave@treblig.org>
Acked-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Signed-off-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
Link: https://patch.msgid.link/20260922-ps883x-disable-usb4-v5-3-02c0414978e6@oldschoolsolutions.biz
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. The patch applies cleanly to
v7.3.6, and the USB4 code it guards has been in the driver since v6.19.
One caveat: for the Lenovo 40B0 dock named in the commit message, it
also needs its two sibling patches from the same series (details under
Concerns).

## Phase 1: Commit message

**Step 1.1. Subject**
- Record: [usb: typec: mux: ps883x] [disable] Reject USB4 mode in the
  PS883x retimer on Snapdragon X platforms, whose USB4 support isn't
  finished, so the link falls back to USB3 + DP Alt Mode.

**Step 1.2. Tags**
- Record:
  - Tested-by: Dr. David Alan Gilbert.
  - Acked-by: Heikki Krogerus, the Type-C maintainer.
  - Signed-off-by: Jens Glathe (author) and Greg Kroah-Hartman.
  - Link: patch.msgid.link/…-v5-3-….
  - Assisted-by: Grok.
  - No Fixes:, Reported-by: or Cc: stable tag on the commit itself.
    However, the v3, v4 and v5 cover letters all Cc'd
    stable@vger.kernel.org, so the author meant the series for stable.

**Step 1.3. Commit body**
- Record: On X1E80100/X1P42100 with the PS883x retimer, hotplugging a
  USB4-capable dock can negotiate USB4. The retimer then forwards
  TYPEC_MODE_USB4 to the qmp-combo PHY. The PHY sees no DP SVID and
  selects USB3-only, so DP is dead: USB works but there is no display
  output.

**Step 1.4. Hidden fix?**
- Record: This is a platform workaround (quirk) for a user-visible
  failure. It isn't a feature removal: USB4 cannot work on these
  platforms in this tree anyway (see Phase 6).

## Phase 2: Diff analysis

**Step 2.1. Scope**
- Record: One file, +37/−0 lines. It adds:
  - a compatible table;
  - a `disable_usb4` bool;
  - the helper `ps883x_should_disable_usb4()`;
  - an early `-EOPNOTSUPP` in the `TYPEC_MODE_USB4` case of
    `ps883x_set()`;
  - a probe-time `dev_info`.
- The change is surgical and limited to one driver.

**Step 2.2. Behaviour change**
- Record: Before, USB4 mode programmed `CONN_STATUS_2_USB4_CONNECTED`,
  and `ps883x_retimer_set()` forwarded the state to the PHY mux. After,
  on the listed machines, `ps883x_set()` returns `-EOPNOTSUPP` before
  touching registers. `ps883x_retimer_set()` then returns early without
  forwarding, and `pmic_glink_altmode_enable_usb4()` only logs the
  error.
- The DP and TBT altmode paths and the USB2/USB3/SAFE paths are
  unchanged.

**Step 2.3. Bug category**
- Record: (h) hardware/platform quirk. It works around software support
  that hasn't been written yet, which leaves docks and Thunderbolt
  cables without DP output or USB networking.

**Step 2.4. Fix quality**
- Record: Obviously correct, and it only affects machines matching the
  four root compatibles. Regression risk is small: a USB4 link can't
  carry USB or DP traffic on these SoCs in 7.3 anyway, and USB4 devices
  are required to fall back to USB3 or Alt Mode.

## Phase 3: Git history

**Step 3.1. Blame**
- Record: The USB4 case comes from 832c8d3fce77c ("usb: typec: ps883x:
  Add USB4 mode and TBT3 altmode support", 2025-10-14, first released in
  v6.19). It is present in v7.3.6.

**Step 3.2. Fixes: tag**
- Record: None. Heikki asked whether it fixes 0c8ee850572b
  ("UCSI_USB4_IMPLIES_USB quirk for X1E80100"). The author said it does
  not; that reference was only "semi-related" and was dropped in v4.

**Step 3.3. File history**
- Record: Upstream the commit is 647f31f34d401. It is patch 3/3 of a
  series; the other two are:
  - 42411ff1a7bbd: support `TYPEC_DP_STATE_F` (one line);
  - d9eadbba6663a: 30 ms delay after the config writes.
- Neither is in v7.3.6, and patch 3/3 does not need either of them to
  compile or apply.

**Step 3.4. Author**
- Record: Jens Glathe is a regular contributor of X1/Hamoa board DTs and
  ps883x/typec fixes, not the maintainer. Heikki (Type-C maintainer)
  acked it.

**Step 3.5. Dependencies**
- Record: Only `of_machine_is_compatible()`, which exists in
  `include/linux/of.h`. The patch applies cleanly here with offsets
  (checked with `git apply --check` and `-3`).

## Phase 4: Mailing list

**Step 4.1. Discussion and revisions**
- Record: v1 (5 patches, 2026-07-18) used a DT property,
  `parade,disable-usb4`.
  - Sebastian Reichel, Krzysztof Kozlowski and the sashiko bot objected
    that DT shouldn't encode a software limitation.
  - Reichel proposed the `of_machine_is_compatible()` approach, which
    became v2.
  - v3 reduced the STATE_F patch to one line after Konrad Dybcio's
    review.
  - v4 dropped the stray link.
  - v5 is the version that was applied. No NAKs.

**Step 4.2. Reviewers**
- Record: Heikki Krogerus, Greg, Abel Vesa, Bjorn Andersson, Konrad
  Dybcio and Sebastian Reichel were on To. linux-usb, linux-arm-msm and
  stable were on Cc.
- Heikki acked v3, v4 and v5. Konrad and Abel reviewed v1 parts.

**Step 4.3. Bug report**
- Record: There is no bugzilla entry. Dr. Gilbert reported on the list
  that a Thunderbolt-capable C-to-C cable could not carry USB networking
  between two Snapdragon laptops while an older cable worked. He tested
  the fix on a pair of Zenbook A14s ("Seems to work here"). The author
  reproduced the no-DP failure with a Lenovo 40B0 dock.

**Step 4.4. Series context**
- Record: Patch 1/3 is needed for docks that request DP pin assignment
  F, which includes the 40B0. Patch 2/3 makes hotplug reliable. Patch
  3/3 has standalone value for the Thunderbolt-cable USB-networking
  case, which doesn't involve DP at all.

**Step 4.5. Stable list**
- Record: stable@ was Cc'd on the cover letters. No stable-specific
  objections were found, and no post-merge regressions or follow-up
  fixes turned up on lore or upstream.

## Phase 5: Semantic analysis

**Step 5.1. Functions**
- Record: `ps883x_set()`, `ps883x_retimer_probe()`, and the new
  `ps883x_should_disable_usb4()`.

**Step 5.2. Callers**
- Record: `ps883x_set()` is called via `ps883x_retimer_set()`
  (`typec_retimer_set`) from `pmic_glink_altmode_enable_usb4()`
  (`drivers/soc/qcom/pmic_glink_altmode.c:267`, called at line 382 when
  `mux_ctrl == MUX_CTRL_STATE_TUNNELING`).

**Step 5.3. Callees**
- Record: `of_machine_is_compatible()` at probe only. Nothing new on the
  hot path except a bool test.

**Step 5.4. Reachability**
- Record: Plugging in a USB4-capable dock or a Thunderbolt/USB4 cable
  makes the ADSP firmware send a tunneling notification, which reaches
  this code. It happens on ordinary hotplug.

**Step 5.5. Similar patterns**
- Record: `qmp_combo_typec_mux_set()` maps any non-DP SVID to
  `QMPPHY_MODE_USB3_ONLY` (`phy-qcom-qmp-combo.c:4835-4837`). That is
  the reason DP is lost on USB4.

## Phase 6: Local tree (v7.3.6)

**Step 6.1. Is the buggy code here?**
- Record: Yes. The `TYPEC_MODE_USB4` handling (from v6.19) and
  `pmic_glink_altmode_enable_usb4()` are both present.
- `drivers/thunderbolt` has no platform/OF host-router driver. USB4
  tunneling therefore cannot work on these SoCs in this tree, and
  disabling USB4 costs nothing.
- All ps883x DT users are X1E, X1P, Hamoa or Purwa boards (T14s, XPS 13
  9345, Yoga Slim 7x, Zenbook A14, Vivobook S15, IdeaCentre Mini, CRD,
  and others). I found 29 DTS files carrying the matched root
  compatibles.

**Step 6.2. Backport difficulty**
- Record: Clean apply with offsets.

**Step 6.3. Related fixes already here?**
- Record: None for this issue. 0c8ee850572b (the UCSI quirk) is present
  but unrelated.

## Phase 7: Subsystem

**Step 7.1. Subsystem and criticality**
- Record: USB Type-C retimer driver. Peripheral, but it is on every
  Snapdragon X Elite/Plus laptop running Linux.

**Step 7.2. Activity**
- Record: Actively developed. Several fixes landed in 2025–26 (unbind
  Oops, mutex_unlock, DP+USB3 config).

## Phase 8: Impact and risk

**Step 8.1. Who is affected**
- Record: Users of X1E/X1P laptops and desktops whose boards use the
  PS883x retimer.

**Step 8.2. Trigger**
- Record: Plugging in a common USB4/Thunderbolt 4 dock or a Thunderbolt
  cable. Ordinary usage, no special privileges needed.

**Step 8.3. Severity**
- Record: Functional failure with no crash: no external display, and no
  USB networking over Thunderbolt cables. MEDIUM, but very visible to
  laptop users.

**Step 8.4. Risk vs. benefit**
- Record: Benefit is medium-high, since it makes docks and Thunderbolt
  cables usable on popular hardware. Risk is very low: 37 lines,
  platform-gated, and it only rejects a mode that can't work yet.

## Phase 9: Synthesis

**Step 9.1. Evidence**
- For:
  - A real, reproduced failure on widely used laptops, tested by a third
    party.
  - Acked by the Type-C maintainer.
  - The author Cc'd stable.
  - Small, contained, and applies cleanly.
  - The affected code is in v7.3.6.
  - Nothing is lost, because USB4 host support doesn't exist here.
- Against:
  - It is patch 3/3; the 40B0 dock case also needs 1/3 (STATE_F) and
    benefits from 2/3 (delay).
  - The "falls back" behaviour depends on PD firmware renegotiating
    after the `-EOPNOTSUPP`. That was confirmed empirically by two
    testers, not from documentation.
- Unresolved: I could not independently confirm how the firmware
  renegotiates after the retimer refuses USB4.

**Step 9.2. Stable rules**
1. Obviously correct and tested: PASS (Tested-by, maintainer ack).
2. Fixes a real bug: PASS (no DP, no networking on USB4/Thunderbolt
   links).
3. Important issue: PASS, through the hardware-quirk exception. The
   severity on its own is moderate (a functional failure with no crash).
4. Small and contained: PASS (+37 lines, one driver).
5. No new features or APIs: PASS (a kernel-internal quirk table, no DT
   ABI).
6. Applies to this tree: PASS.

**Step 9.3. Exception category**
- Record: Hardware/platform quirk.

**Step 9.4. Decision**
- YES. Backport alongside 42411ff1a7bbd and d9eadbba6663a, so the 40B0
  example from the commit message is fully fixed.

## Explanation

- **Problem:** On Snapdragon X laptops, a USB4-capable dock or cable
  negotiates USB4. Linux has no USB4 host support for these SoCs, so DP
  output (and USB networking with Thunderbolt cables) silently fails.
  Rejecting USB4 at the retimer makes the link fall back to USB3 + DP
  Alt Mode, which works.
- **Stable rules:** It is small and platform-gated, adds no API, and was
  tested and maintainer-acked.
- **Risk vs. benefit:** It disables only a mode that cannot work in 7.3,
  so there is essentially no downside.
- **Concerns:**
  - On its own this patch fully fixes the Thunderbolt-cable USB-
    networking case.
  - The 40B0 dock also needs 42411ff1a7bbd. Without it, `ps883x_set()`
    handles STATE_F through the `default: /* MODE_E */` branch, so after
    falling back the retimer is not set up for that dock's requested pin
    mode.
  - For reliable hotplug the delay patch d9eadbba6663a is also
    recommended.

## Verification

- [Phase 1] Read the upstream commit 647f31f34d401 (`git show`): tags
  confirmed, including Tested-by Gilbert, Acked-by Heikki, and Assisted-
  by Grok; no Fixes:.
- [Phase 2] Diff: +37/−0, one file. The early return in the USB4 case
  skips both `ps883x_configure()` and the forward to the PHY in
  `ps883x_retimer_set()` (local lines 316-333).
- [Phase 3] `git blame` lines 251-258: from 832c8d3fce77c (2025-10-14,
  released in v6.19), which is in this tree.
- [Phase 3] Upstream `git log origin/master` on the file: the siblings
  42411ff1a7bbd and d9eadbba6663a exist upstream and are absent here
  (`merge-base --is-ancestor`).
- [Phase 3] `git apply --check` on v7.3.6: applies cleanly with offsets.
- [Phase 4] `b4 dig -a`: v1 (DT property), then v2 (compatible table),
  then v3/v4/v5. The applied version is v5.
- [Phase 4] Thread via `b4 dig -m` and lei: Reichel proposed this
  approach; Heikki acked; Gilbert's TB-cable networking report and
  Tested-by; the v3/v4/v5 cover letters Cc stable@; no NAKs.
- [Phase 4] Upstream grep for 647f31f34d40 and a lore search: no follow-
  up fix or revert found.
- [Phase 5] `pmic_glink_altmode.c:267-302,378-382,495`: the USB4 path is
  entered on tunneling notifications, and the DP mode is derived from
  the pin assignment, so docks requesting pin F produce STATE_F.
- [Phase 5] `phy-qcom-qmp-combo.c:4813-4838`: a non-DP SVID gives
  USB3_ONLY mode, confirming the mechanism described in the commit.
- [Phase 6] `git describe`: v7.3.6. No OF/platform driver in
  `drivers/thunderbolt`. All ps883x DT users are X1/Hamoa/Purwa boards.
  `of_machine_is_compatible()` is in `include/linux/of.h`.
- UNVERIFIED: exactly how the ADSP firmware renegotiates after the
  retimer refuses USB4. I am relying on the two testers' results, not on
  documentation.
- UNVERIFIED: I did not build or boot-test this in the local tree.

**YES**

 drivers/usb/typec/mux/ps883x.c | 37 ++++++++++++++++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/drivers/usb/typec/mux/ps883x.c b/drivers/usb/typec/mux/ps883x.c
index 15aee1d613b1a..2ec57cfe748a9 100644
--- a/drivers/usb/typec/mux/ps883x.c
+++ b/drivers/usb/typec/mux/ps883x.c
@@ -13,6 +13,7 @@
 #include <linux/kernel.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
+#include <linux/of.h>
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/usb/pd.h>
@@ -42,6 +43,22 @@
 #define CONN_STATUS_2_TBT_UNIDIR_LSRX_ACT_LT	BIT(4)
 #define CONN_STATUS_2_USB4_CONNECTED		BIT(7)
 
+/*
+ * Platforms where the USB4 / DP-tunneling stack is not ready yet. Rejecting
+ * USB4 here lets the Type-C stack fall back to USB3 + DP Alt Mode instead of
+ * negotiating USB4 and then failing to drive DisplayPort.
+ *
+ * This is a temporary, kernel-contained quirk (not DT ABI). Drop the entries
+ * once the corresponding USB4 support is complete.
+ */
+static const char * const ps883x_disable_usb4_compats[] = {
+	"qcom,x1e80100",
+	"qcom,x1p42100",
+	"qcom,hamoa",
+	"qcom,purwa",
+	NULL,
+};
+
 struct ps883x_retimer {
 	struct i2c_client *client;
 	struct gpio_desc *reset_gpio;
@@ -63,8 +80,21 @@ struct ps883x_retimer {
 
 	enum typec_orientation orientation;
 	bool in_reset;
+	bool disable_usb4;
 };
 
+static bool ps883x_should_disable_usb4(void)
+{
+	const char * const *compat;
+
+	for (compat = ps883x_disable_usb4_compats; *compat; compat++) {
+		if (of_machine_is_compatible(*compat))
+			return true;
+	}
+
+	return false;
+}
+
 static int ps883x_enable_vregs(struct ps883x_retimer *retimer)
 {
 	struct device *dev = &retimer->client->dev;
@@ -260,6 +290,9 @@ static int ps883x_set(struct ps883x_retimer *retimer, struct typec_retimer_state
 			cfg0 |= CONN_STATUS_0_USB_3_1_CONNECTED;
 			break;
 		case TYPEC_MODE_USB4:
+			if (retimer->disable_usb4)
+				return -EOPNOTSUPP;
+
 			eudo_data = state->data;
 
 			cfg2 |= CONN_STATUS_2_USB4_CONNECTED;
@@ -389,6 +422,10 @@ static int ps883x_retimer_probe(struct i2c_client *client)
 
 	retimer->client = client;
 
+	retimer->disable_usb4 = ps883x_should_disable_usb4();
+	if (retimer->disable_usb4)
+		dev_info(dev, "USB4 disabled until platform USB4 support is complete\n");
+
 	mutex_init(&retimer->lock);
 
 	retimer->regmap = devm_regmap_init_i2c(client, &ps883x_retimer_regmap);
-- 
2.53.0

