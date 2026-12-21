Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874154;
	b=dmx0iiP7Hwoav2p9EfRMFNmOEmow7K+FLFlxpxR8Aqgh+W/5uYf20Q25vSKzU4nzWL0R
	 gGBMsgJusaSZhL90TtbXlUXBTV9XkYokPYCBjhtT3wrDxhSodF4f5pi1/OR7eWw0Ut8Mn
	 lx++WYFonAmt3WTmgzcNmPh3KlG4vP1nJXge/pWdY8ygxtF5Ogv/GR25FP7YUGUwEOvpL
	 Pf9jwCLVwBn8x0KKQgVGNvHHwKT59thUnKWQCgeIci3KoDZNYrsukOCYfokNPWwUX94nS
	 Rp/MTE2f5n1F20YlPB4IvntK0AUTrpGKNa8rG0iIjPP9kVyK8CjO5U8Gw2asQJsZAjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9Q1gggupUDBHFzEA5FO4+3dR9MCPyJawNMZ0POWnWbg=;
	b=uZt0+WkNacNOxSBnGh31xNup2ODU9Xi+0um665B5en8hUyWJGMzQ6ixl3ZQQ/61Yv1Fw
	 PVyvtdEmL20ZFzQHipynRexIhvjsv/29bEjeAKeOsW1gp6GaRAqOKQzFAFBjQ39CEKxN+
	 3SHc3p8alUIwrbpRBtxxqIxbZhoFELtsa6HSEE7GJeax4mEfDG4xWtyVdlcVspBR4gv8D
	 SvnLaCqWSDSWXoGnwxlxetdcF31HxLXosILBL3RnfLb5lVi7qyCKaZnZCAt7co5ZsZ7Jy
	 tHsy3oMXz1MSV/+V+ROw3X0IDsJXGV+6bs36ykiP8VbePdM2GkN54Hx8IaAbsLnNxmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYgmeS1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 024956078403;
	Mon, 21 Dec 2026 17:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dYgmeS1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9348D1F000DB;
	Mon, 21 Dec 2026 17:29:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874153;
	bh=9Q1gggupUDBHFzEA5FO4+3dR9MCPyJawNMZ0POWnWbg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dYgmeS1+JQUJXkkN16bIRtemrIrBYidg3PojKfVN1eBI6OFbFQaROvtBg+NLNaWdT
	 fHRCWmRRgPVAO5DRehQoAfQpx/Jh/4k7fSJ54iw3U2DnHS7EJWmOEvVlcjSMNfqRCD
	 bcnKzFx6EUh+AtZfkhGvySPXnJ55nW0R2G9O55yvrf8DH4L6IMQHXw9rgSv7apiRok
	 ytfozREUsn1riltO0COvQ46wIL270/nrWy/uW2s0qp3p57rnMJkoM3eIRoveP0XRVd
	 Y3HXSgXAHY6wwFSOZua8Bq4wulydPkN3cMOyCzgVLXQ5vJuaqrUXcb62JblPmYNSV9
	 rXfC/FxymYwMA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: phy: split phy_probe() error paths
Date: Mon, 21 Dec 2026 11:57:02 -0500
Message-ID: <20261221171316.1184659-507-sashal@kernel.org>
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

From: Xuanqiang Luo <luoxuanqiang@kylinos.cn>

[ Upstream commit b6d201d9714531df2b0194ec7f4a4bcee0a89238 ]

phy_probe() uses one cleanup path for failures at every initialization
stage. This runs cleanup for resources that have not been initialized.

After a successful probe and remove, phy_led_triggers_unregister() can
leave phy_num_led_triggers non-zero after freeing the trigger array. If a
subsequent probe fails before LED trigger registration, the common error
path calls phy_led_triggers_unregister() with a NULL array and stale count,
causing a NULL dereference.

Split the cleanup by initialization stage so each failure path unwinds only
the resources that may have been initialized. Unregister LED triggers
before releasing the SFP upstream and ports, because the LED triggers are
initialized after those resources and must be unwound first.

Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20260823035600.188864-2-xuanqiang.luo@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This commit should be backported to the checked-out 7.3.6 tree. It stops
a NULL dereference in `phy_probe()` after a PHY is removed and then
fails to probe again, and the patch applies to this tree unchanged.

## Phase 1: Commit message forensics

**Record [1.1]:** Subsystem `net: phy`. Action is a cleanup split, but
the body describes a crash fix. Intent: stop `phy_probe()` from running
cleanup for resources that were never initialized on that attempt.

**Record [1.2]:** Tags in the provided commit message:
- `Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>` (author)
- `Link: https://patch.msgid.link/20260823035600.188864-2-
  xuanqiang.luo@linux.dev`
- `Signed-off-by: Jakub Kicinski <kuba@kernel.org>` (netdev maintainer
  applied it)

No `Reported-by:`, `Tested-by:`, `Reviewed-by:`, or `Cc: stable` in the
provided message. The lore submission of the same diff does carry
`Fixes: c8dbdc6e380e ("net: phy: register phy led_triggers during probe
to avoid AB-BA deadlock")`. That tag is absent from the text under
review; its absence is not treated as a reason to reject.

**Record [1.3]:** After a successful probe and `phy_remove()`,
`phy_led_triggers_unregister()` frees the trigger array and stores NULL,
but leaves `phy_num_led_triggers` non-zero. A later probe that fails
before LED-trigger registration takes the shared error path and calls
`phy_led_triggers_unregister()` again. The loop indexes a NULL array
with the stale count and oopses. The fix unwinds only what that attempt
initialized, and unregisters LED triggers before releasing the SFP
upstream and ports.

**Record [1.4]:** This is a real bug fix written as an error-path split.
The NULL dereference is explicit in the message and matches the code.

## Phase 2: Diff analysis

**Record [2.1]:** One file, `drivers/net/phy/phy_device.c`. About
+11/−9. Only `phy_probe()` changes. Surgical, single-function.

**Record [2.2]:**
- Driver `probe()` failure and feature-read failure: `goto out` (SFP
  release, port cleanup, LED unregister, reset) becomes `goto out_reset`
  (reset only).
- `phy_setup_ports()` failure and `genphy_c45_read_eee_adv()` failure:
  `goto out_sfp_release` (SFP release, port cleanup, reset). LED
  unregister is no longer called.
- `of_phy_leds()` failure: `goto out_unreg_led_triggers`, which
  unregisters LED triggers and then falls through to SFP/port cleanup
  and reset.
- LED unregister moves to before `sfp_bus_del_upstream()` /
  `phy_cleanup_ports()`.

**Record [2.3]:** Memory-safety / NULL dereference, plus error-path
cleanup that runs on objects that were not set up in this probe.
Mechanism, verified in this tree:

```140:154:drivers/net/phy/phy_led_triggers.c
void phy_led_triggers_unregister(struct phy_device *phy)
{
        int i;

        for (i = 0; i < phy->phy_num_led_triggers; i++)
                phy_led_trigger_unregister(&phy->phy_led_triggers[i]);
        kfree(phy->phy_led_triggers);
        phy->phy_led_triggers = NULL;
        /* phy_num_led_triggers is not cleared */
```

`phy_led_trigger_unregister()` calls
`led_trigger_unregister(&plt->trigger)`, so a NULL `phy_led_triggers`
with a non-zero count dereferences NULL. `phy_device_create()` uses
`kzalloc_obj()`, so the first probe starts with a zero count and an
empty `ports` list (`INIT_LIST_HEAD`). `sfp_bus_del_upstream(NULL)`
returns immediately. Early cleanup on a first probe is a no-op. The
crash needs a previous successful registration followed by unregister.

**Record [2.4]:** The new labels match initialization order: reset is
taken before any of the failing steps; ports and SFP are set up in
`phy_setup_ports()`; LED triggers are registered only after that;
`of_phy_leds()` is the only failure after registration. Skipping
SFP/port/LED cleanup before those steps does not drop resources that
this probe acquired. `phy_setup_ports()` already calls
`phy_cleanup_ports()` on its own failure, and a second call walks an
empty list. No API or data-structure change. Regression risk is low.

## Phase 3: Git history

**Record [3.1]:** `git blame` on the shared `out:` path attributes
`phy_led_triggers_unregister()` there to `c8dbdc6e380e7` (2026-02-24,
Andrew Lunn), “net: phy: register phy led_triggers during probe to avoid
AB-BA deadlock”. `sfp_bus_del_upstream()` on that path is
`48774e87bbaa0` (2026-06-08). `phy_cleanup_ports()` is `b1e780bb37c64`
(2026-06-08). The NULL store without clearing the count is
`b7f0ee992adf6` (2025-04-22, “net: phy: leds: fix memory leak”). All
three are ancestors of HEAD.

**Record [3.2]:** The provided message has no `Fixes:` tag. The lore
copy fixes `c8dbdc6e380e7`. `git merge-base --is-ancestor c8dbdc6e380e7
HEAD` succeeds. That commit moved trigger registration into
`phy_probe()` and put unregister on the single error label, which is
what makes an early failure after `phy_remove()` call unregister with a
stale count.

**Record [3.3]:** Recent history on this file is active phylib work
(ports, SFP cleanup, EEE). `git log --grep='split phy_probe' --
drivers/net/phy/phy_device.c` is empty. This fix is not already in the
tree. It is patch 1 of 6 (“fix cleanup after probe failure”). Patches
2–6 fix different bugs (SFP/port unwind order, `PHY_READY` timing,
driver `remove` on later failure, default-port error propagation, a
double-free after partial trigger registration). They edit the labels
this patch introduces. This patch does not need them to be correct on
the current code: the pre-image blob `94b2e85e00a37` is exactly
`HEAD:drivers/net/phy/phy_device.c`.

**Record [3.4]:** Xuanqiang Luo already has phylib fixes in this tree
(`dp83640` probe/clock fixes). Andrew Lunn is the phylib maintainer and
shaped the unwind-order wording. Jakub Kicinski applied the patch.
Maxime Chevallier replied `Reviewed-by` on 2026-08-31.

**Record [3.5]:** No missing helper or type. `out_reset` still calls
`phy_device_reset()`, which already ran at the start of `phy_probe()`.
Standalone.

## Phase 4: Mailing list

**Record [4.1]:** No local SHA, so `b4 dig -c` was not usable. The
message-id resolves on lore: https://lore.kernel.org/netdev/202608230356
00.188864-2-xuanqiang.luo@linux.dev/ — `[PATCH net v5 1/6]`. Cover
letter: https://lore.kernel.org/netdev/20260823035600.188864-1-
xuanqiang.luo@linux.dev/ (`[PATCH net v5 0/6] net: phy: fix cleanup
after probe failure`). Revisions: v3 and v4 links are in the cover. v5
is the version whose diff matches the commit under review. v5 added the
NULL-deref description and the `Fixes:` tag after review. Andrew Lunn
asked for the “unwind LED triggers first” explanation in v4. Jakub asked
for verb-style label names in v3. No NAK.

**Record [4.2]:** To/Cc includes Andrew Lunn, Maxime Chevallier, Heiner
Kallweit, Russell King, Jakub Kicinski, David Miller, Eric Dumazet,
Paolo Abeni, and `netdev@vger.kernel.org`. Maxime Chevallier sent
`Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>`.

**Record [4.3]:** No separate bugzilla or syzbot report. The failure
mode is from code analysis, and it matches
`phy_led_triggers_unregister()` and `phy_remove()` in this tree.

**Record [4.4]:** Series context is above. Patch 6 fixes a different
double-free inside `phy_led_triggers_register()` that already exists
here; this patch neither causes it nor depends on that fix.
`of_phy_leds()` failure still unregisters triggers.

**Record [4.5]:** No stable-list discussion was located for this
subject. Not used as a negative signal.

## Phase 5: Call chain

**Record [5.1]:** Modified function: `phy_probe()`.

**Record [5.2]:** `phy_driver_register()` sets `driver.probe =
phy_probe` and `driver.remove = phy_remove` on `&mdio_bus_type`. The
driver core calls `phy_probe()` on match, bind, and module load, and
`phy_remove()` on unbind. `phy_attach_direct()` can also probe a genphy
driver.

**Record [5.3]:** Callees on the changed paths: `phy_device_reset()`,
`sfp_bus_del_upstream()`, `phy_cleanup_ports()`,
`phy_led_triggers_unregister()`. Unregister walks `phy_num_led_triggers`
and calls `led_trigger_unregister()`.

**Record [5.4]:** Reachable from PHY driver bind. The oops needs
`CONFIG_LED_TRIGGER_PHY` (otherwise unregister is an empty inline), a
non-SFP PHY with at least one supported speed, a prior successful probe
plus remove (or an `of_phy_leds()` failure that already unregistered),
and a later probe that fails before `phy_led_triggers_register()`.
Failures that hit it include the driver `probe()` callback,
`get_features` / `genphy_read_abilities()`, `phy_setup_ports()`, and
`genphy_c45_read_eee_adv()`. Bind/unbind is typically privileged. An
MDIO or resource error on rebind is enough; no special ioctl is
required.

**Record [5.5]:** The stale count is only in
`phy_led_triggers_unregister()`. `phy_led_triggers_register()`
overwrites the count when registration runs again, so a successful
reprobe is fine. The bad call is unregister without a new registration.

## Phase 6: This tree

**Record [6.1]:** `git describe HEAD` is `v7.3.6`. Makefile is `VERSION
= 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `phy_probe()` still has the
single `out:` label at lines 3814–3826, including unconditional
`phy_led_triggers_unregister()` for non-SFP PHYs. The bug is present. It
dates from `c8dbdc6e380e7` (v7.3 contains it; Linux 7.3 is 2026-10-18).

**Record [6.2]:** Clean apply. Local blob
`94b2e85e00a379cf4da87b03abb01bca6e05d1b5` is the patch’s pre-image
index `94b2e85e00a37`.

**Record [6.3]:** No earlier fix for this NULL dereference in this
file’s history.

## Phase 7: Subsystem

**Record [7.1]:** `drivers/net/phy/` phylib. Criticality: IMPORTANT.
Every Ethernet PHY using phylib goes through `phy_probe()`.

**Record [7.2]:** Active. Multiple 2026 fixes on this file (ports, SFP,
EEE, LED triggers). The buggy pattern is recent, not legacy code from
early phylib.

## Phase 8: Impact and risk

**Record [8.1]:** Config-specific (`CONFIG_LED_TRIGGER_PHY`, which
depends on `LEDS_TRIGGERS` and is not selected by in-tree defconfigs)
and device-specific (non-SFP PHYs). The code lives in the shared PHY
probe path.

**Record [8.2]:** Trigger is a failed reprobe after a successful
probe/remove cycle, or a second probe after `of_phy_leds()` failed and
unregistered triggers. Not every boot. Rebind, module reload, or a later
probe retry with an MDIO/SFP/`-ENOMEM` failure will hit it. Unprivileged
userspace does not normally bind MDIO drivers.

**Record [8.3]:** NULL dereference in `phy_led_triggers_unregister()`
during probe. Kernel oops. Severity HIGH (crash on a real probe path;
not a silent warning).

**Record [8.4]:** Benefit is high for kernels with PHY LED triggers:
probe failure stays a probe error instead of an oops. Risk is low: one
function, cleanup labels aligned with init order, same blob as
mainline’s pre-image. Ratio favors backport.

## Phase 9: Synthesis

**For:** Verified NULL-deref oops; introducing commit is in 7.3.6; fix
is small and matches init order; phylib maintainer review and Maxime
Chevallier’s `Reviewed-by`; netdev maintainer applied it; clean apply;
self-contained relative to the rest of the series.

**Against:** Needs `CONFIG_LED_TRIGGER_PHY` and a failed reprobe, so it
is not universal. No `Tested-by` on this patch. The other five patches
fix additional probe-cleanup bugs and are not included here; they are
not required for this oops fix.

**Unresolved:** The mainline SHA is not in this checkout, so `b4 dig -c`
could not be run. The lore v5 diff is byte-for-byte the change under
review, including the base blob.

Stable checklist:
1. Obviously correct and tested? **PASS** on inspection and maintainer
   review. No separate `Tested-by`.
2. Fixes a real bug that affects users? **PASS**. Stale count plus NULL
   array on the shared error path.
3. Important (crash, security, corruption, deadlock)? **PASS**. Probe-
   time NULL dereference oops.
4. Small and contained? **PASS**. One function, ~20 lines.
5. No new features or APIs? **PASS**.
6. Applies to this tree? **PASS**. Identical pre-image blob.

Exception category: none. It qualifies as a normal crash fix.

Backporting prevents a phylib oops when a non-SFP PHY with LED triggers
is removed and a later probe fails before those triggers are registered
again. The change only skips cleanup that this probe did not set up, and
it still releases SFP, ports, and LED triggers on the paths that did set
them up.

Verification:
- [Phase 1] Parsed subject `net: phy: split phy_probe() error paths` and
  tags: author SOB, msgid link, Jakub Kicinski SOB. No `Reported-by` /
  `Tested-by` / `Cc: stable` in the provided message.
- [Phase 1] Lore raw patch at `20260823035600.188864-2` includes `Fixes:
  c8dbdc6e380e` and is labeled `[PATCH net v5 1/6]`.
- [Phase 2] Local `phy_probe()` still uses one `out:` label (lines
  3814–3826) that always calls `phy_led_triggers_unregister()` for non-
  SFP PHYs.
- [Phase 2] `phy_led_triggers_unregister()` frees and NULLs
  `phy_led_triggers` and does not clear `phy_num_led_triggers`
  (`drivers/net/phy/phy_led_triggers.c`).
- [Phase 2] `phy_device_create()` `kzalloc_obj`s the device and
  `INIT_LIST_HEAD(&dev->ports)`. `sfp_bus_del_upstream()` no-ops on
  NULL.
- [Phase 2] With `CONFIG_LED_TRIGGER_PHY` unset, the header provides an
  empty inline unregister. The oops requires that option.
- [Phase 3] `git blame`: unregister-on-error is `c8dbdc6e380e7`
  (2026-02-24). `git merge-base --is-ancestor` confirms it and
  `b7f0ee992adf6` are in HEAD.
- [Phase 3] `git log --grep='split phy_probe' --
  drivers/net/phy/phy_device.c` returned nothing.
- [Phase 3] Author has prior phylib commits in this tree (`dp83640`
  fixes).
- [Phase 4] Cover letter `188864-1` describes patches 1–6 as separate
  cleanup bugs. v5 changelog records Andrew Lunn’s order comment and the
  added NULL-deref text.
- [Phase 4] Lore search shows Maxime Chevallier’s `Reviewed-by` on
  2026-08-31 and no NAK. v4 and v5 both exist; the reviewed diff matches
  this commit.
- [Phase 4] `b4 dig -c` not run: the applied SHA is not in this
  checkout.
- [Phase 5] `phy_driver_register()` assigns `probe = phy_probe` and
  `remove = phy_remove`.
- [Phase 6] `git describe HEAD` → `v7.3.6`. `git hash-object
  drivers/net/phy/phy_device.c` →
  `94b2e85e00a379cf4da87b03abb01bca6e05d1b5`, the patch base.
- [Phase 6] No in-tree `arch/*/configs` hit for `LED_TRIGGER_PHY`.
- [Phase 8] Failure mode is a NULL dereference oops on failed reprobe,
  not a warning-only path.
- UNVERIFIED: mainline commit SHA, and whether any particular distro
  config enables `LED_TRIGGER_PHY`. Neither changes the code-level
  result in this tree.

**YES**

 drivers/net/phy/phy_device.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 5ec2bfdb23370..bf8730371c36a 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -3722,7 +3722,7 @@ static int phy_probe(struct device *dev)
 	if (phydev->drv->probe) {
 		err = phydev->drv->probe(phydev);
 		if (err)
-			goto out;
+			goto out_reset;
 	}
 
 	phy_disable_interrupts(phydev);
@@ -3743,7 +3743,7 @@ static int phy_probe(struct device *dev)
 		err = genphy_read_abilities(phydev);
 
 	if (err)
-		goto out;
+		goto out_reset;
 
 	if (!linkmode_test_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
 			       phydev->supported))
@@ -3760,7 +3760,7 @@ static int phy_probe(struct device *dev)
 
 	err = phy_setup_ports(phydev);
 	if (err)
-		goto out;
+		goto out_sfp_release;
 
 	phy_advertise_supported(phydev);
 
@@ -3769,7 +3769,7 @@ static int phy_probe(struct device *dev)
 	 */
 	err = genphy_c45_read_eee_adv(phydev, phydev->advertising_eee);
 	if (err)
-		goto out;
+		goto out_sfp_release;
 
 	/* Get the EEE modes we want to prohibit. */
 	of_set_phy_eee_broken(phydev);
@@ -3822,20 +3822,22 @@ static int phy_probe(struct device *dev)
 	if (IS_ENABLED(CONFIG_PHYLIB_LEDS) && !phy_driver_is_genphy(phydev)) {
 		err = of_phy_leds(phydev);
 		if (err)
-			goto out;
+			goto out_unreg_led_triggers;
 	}
 
 	return 0;
 
-out:
+out_unreg_led_triggers:
+	if (!phydev->is_on_sfp_module)
+		phy_led_triggers_unregister(phydev);
+
+out_sfp_release:
 	sfp_bus_del_upstream(phydev->sfp_bus);
 	phydev->sfp_bus = NULL;
 
 	phy_cleanup_ports(phydev);
 
-	if (!phydev->is_on_sfp_module)
-		phy_led_triggers_unregister(phydev);
-
+out_reset:
 	/* Re-assert the reset signal on error */
 	phy_device_reset(phydev, 1);
 
-- 
2.53.0

