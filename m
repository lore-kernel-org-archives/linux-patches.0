Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874726;
	b=pcjNfxMtXroNPpfYfdmSmD1ljJ84PcaCU3PHxWRAzyjivd8pDQV37EHJwgbr3tBFye6b
	 /R7Iu6+2yZBGlcfqZbeTp/QUxWYhiHWvVKYpm7sbhV+3/ZRGapILDEPNT1jnMTUkjyylE
	 +JuDX6nMzoj4hqiL5p7fsOE85+YRpH5+J5/u7oQHvMlccHntcTqhoUQEqKmlV2C2xfTBd
	 yzIxT6FMcgJHstlY4sOBfEjx1ATAxLTtKSgYrTaZE5YHqtef/NyYBNjz3gpYB9lBt+q3e
	 gS4QGymYOHDnuLABWRyp4rNgteUz3G6sreBb4SAxI0IyPnFk2yHjfMfS0MVs1TyUyiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874726;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Wn6ecE0Vjl4Dd7obXHG+3HDQzbbKxzmrK9SK1LqU6l4=;
	b=FGXlgXnQly+PO4ToOxCxciiRz16CHJhxwxRnG0+dNmOwwWk/Y19Z39b2edZ65fgw2wDt
	 5EeGEPpJQ5K/KTDfxAa6rRsmbbsuFk+IpOeaKWCx/AJ3ZiXtZcGGDewLfIubp9o9CKjv3
	 Q0MSaPOvdwf6hoIENcIb0nzgoFfMVHOn2pfhyh87TUTF/nLbzNNQQzfwDwG3yKQKC3DaN
	 zDtboZ/+6nElyXJ/C8VRfv/0HF1QH/BlR55DwFPtFufNvQi0bS3UPAY5msc8YWxRmk3ds
	 ZD2vzE0kodB5V+9hsmvBrMUpWQX1wAngNCIxIItUMaUYHlQk+PNM6nQNWxkQuNK6yLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TP1f9yFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35E336081BA1;
	Mon, 21 Dec 2026 17:38:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TP1f9yFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C16591F000DB;
	Mon, 21 Dec 2026 17:38:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874726;
	bh=Wn6ecE0Vjl4Dd7obXHG+3HDQzbbKxzmrK9SK1LqU6l4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TP1f9yFIVScO7K881kTcJW9LFIK8wJqurejvQdyGKzAQ7rzR9JDDgddGy+IrgoSgu
	 Yy6t6sEXWYGu0a51orbglf7x0it665XODMemmCtk50jjewY0hULh0fQ8nsKw+HuMj6
	 2LcqejxUpVP7w5PkfVnu6iMGa83tiTuOH4FrZOMUYtFvGu1ZgY94jGXxeHVuCoZq+A
	 73eAeYqQB1Jw1HGXbOIiOK9j9yq01d5jGY54bnUVS0omie4IoyarGsUDd4F5+S6CwA
	 lOvIl/EAAfFyE3kZQAQTtgiO3YwVtcBWXi32C3gdBW0jqNiEJkMtcuI71pRfCU/l3x
	 fGcIWKLcugG3g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: phy: call driver remove when core initialization fails
Date: Mon, 21 Dec 2026 12:02:21 -0500
Message-ID: <20261221171316.1184659-826-sashal@kernel.org>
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

[ Upstream commit afd5aecd3c0721a04609992a37904b925e2097f6 ]

phy_probe() may fail while querying features or completing other core
initialization after the PHY driver probe callback has succeeded. The
driver core does not run the remove path after a probe error, so
resources that the PHY driver releases in its remove callback are
leaked.

Call the PHY driver remove callback on these failures.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20260823035600.188864-5-xuanqiang.luo@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The local tree is Linux 7.3.6. This commit fixes a real phylib probe
leak that is present here. The upstream diff does not apply as written
and has to be retargeted onto the single `out:` path, but that retarget
is small and does not depend on new helpers.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [net: phy] [call] driver `remove` when core
initialization fails after the PHY driver's probe callback has already
succeeded.

**Step 1.2.** Record: Reviewed-by: Andrew Lunn <andrew@lunn.ch>. Signed-
off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>. Link: https://patch.msg
id.link/20260823035600.188864-5-xuanqiang.luo@linux.dev. Signed-off-by:
Jakub Kicinski <kuba@kernel.org>. No Reported-by, Tested-by, Acked-by,
or Cc: stable in the committed message. The mailing-list copy of this
patch carried `Fixes: efbdfdc29bdd ("net: phy: Add support for asking
the PHY its abilities")`. That tag is absent from the committed message;
its absence is not treated as a reason to reject.

**Step 1.3.** Record: `phy_probe()` can fail while reading abilities or
finishing later core setup after `phydev->drv->probe()` returned 0. The
driver core does not run `->remove` after a probe error, so whatever the
PHY driver frees only in its remove callback is leaked. Symptom is a
resource leak on probe failure, not a crash in the commit text itself.
No version range is stated. Root cause is the split between the PHY
driver probe callback and the rest of `phy_probe()`.

**Step 1.4.** Record: This is an explicit bug fix, not a hidden one. The
msgid `188864-5` is patch 4 of the v5 series "net: phy: fix cleanup
after probe failure".

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/net/phy/phy_device.c`, +6/−2.
Function modified: `phy_probe()`. Scope: single-function error-path
change.

**Step 2.2.** Record: On the tree the patch was written against,
ability-read failure and `phy_setup_ports()` failure jumped to
`out_reset`, which only reasserted reset. After the change they jump to
a new `out_remove` label that calls `phydev->drv->remove()` when that
callback exists, then falls through to `out_reset`. Later failures
(`out_sfp_release`, LED unwind) fall through into the same label. The
driver's own probe failure still goes to `out_reset` and does not call
remove.

**Step 2.3.** Record: Resource-leak fix on the probe error path.
Mechanism: phylib had already run the driver `probe` callback, then
failed in core init, and never invoked the matching `remove` callback.
The driver core will not do it either.

**Step 2.4.** Record: The change is obviously correct on the tree it was
written for. It does not call remove if the driver probe callback itself
failed. Regression risk is calling `remove` on a device whose phylib-
side init is only partial. That matches normal unbind order for the
late-failure path (SFP and ports released, then driver remove, then
reset). Direct application here is unsafe without retargeting, because
this file has no `out_reset` / `phy_sfp_release` and `phy_setup_ports()`
does not release an SFP upstream on its own error path.

## Phase 3: Git history

**Step 3.1.** Record: In this tree, `phy_probe()` still uses one `out:`
label. The ability-read `goto out` is from `a1deab17b2e9` (Heiner
Kallweit, 2019-04-03). The driver probe callback and its failure `goto
out` are from `92ed2eb7f4b7` (Andrew Lunn, 2019-02-09).
`phy_setup_ports()` failure was added by `589e934d2735` (2026-01-08) and
also goes to `out:`. `drv->remove` is called only from `phy_remove()`
(line 3848).

**Step 3.2.** Record: `efbdfdc29bdd` ("net: phy: Add support for asking
the PHY its abilities", 2019-02-09) is an ancestor of HEAD. It is the
point at which core init after a successful driver probe can fail. No
later commit in this file closes the missing remove call.

**Step 3.3.** Record: Recent local history of this file stops at
`aa63217916e1` (2026-07-21). The applied upstream series, which is in
the object store but not in HEAD, is:

- `b6d201d97145` split `phy_probe()` error paths
- `f558204abcb9` unregister SFP upstream before port cleanup
- `52dd7eb1a33e` set `PHY_READY` after LED setup
- `afd5aecd3c07` this commit

`git merge-base --is-ancestor afd5aecd3c07 HEAD` is false. Their merge-
base with HEAD is `1b78070aaef6` (Merge tag `net-7.3-rc1`), which is an
ancestor. So the series was based on this tree and then not merged into
7.3.y.

**Step 3.4.** Record: Xuanqiang Luo already has phylib fixes in this
tree (`dp83640` clock lifetime and PTP registration failure, package
locking helpers, August 2026). Andrew Lunn reviewed this patch. Jakub
Kicinski committed it on 2026-08-30.

**Step 3.5.** Record: A literal apply needs `b6d201d97145` and
`f558204abcb9`. After those, `phy_setup_ports()` unwinds its own SFP bus
and ports, so jumping to `out_remove` and skipping `phy_sfp_release()`
is correct. In this tree `phy_setup_ports()` only calls
`phy_cleanup_ports()` on error, and `phy_probe()`'s `out:` label is what
drops the SFP upstream. Copying the upstream gotos without that unwind
would leak the SFP bus. The remove call itself uses only
`phydev->drv->remove`, which already exists. A retarget that keeps
today's cleanup and calls remove only after the driver probe callback
succeeded does not need those commits.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -c afd5aecd3c07` matched the series.
Revisions: v2 (2026-08-13), v3 (2026-08-19), v5 (2026-08-23, the applied
text). Cover letter: https://patch.msgid.link/20260823035600.188864-1-
xuanqiang.luo@linux.dev. Patch: https://patch.msgid.link/20260823035600.
188864-5-xuanqiang.luo@linux.dev. Andrew Lunn replied with Reviewed-by
and no objection. v5 changelog records review requests on other patches
in the series (label names, do not clear `phydev->drv` during probe
failure, LED-trigger ordering). No NAK of this patch.

**Step 4.2.** Record: Recipients included Andrew Lunn, Heiner Kallweit,
Russell King, Maxime Chevallier, and the netdev maintainers. Maxime
Chevallier reviewed the error-path split (patch 1 of the same series).

**Step 4.3.** Record: No separate bugzilla or syzbot report. The bug is
from code inspection. The `Fixes:` target is in this tree.

**Step 4.4.** Record: v5 is six patches. Jakub applied the first four
only. Patches 5 and 6 are not parents of `afd5aecd3c07`. This commit
does not depend on them. It was stacked on the label split and the SFP
unwind.

**Step 4.5.** Record: No stable-list discussion or explicit rejection
turned up. The patch was submitted as `[PATCH net]`.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: `phy_probe()` is modified. `phy_remove()` is
unchanged and already calls `phydev->drv->remove()`.

**Step 5.2.** Record: `phy_driver_register()` sets `mdiodrv.driver.probe
= phy_probe`. The driver core calls it when a PHY is bound. That is
every PHY enumeration, including boot and rebind.

**Step 5.3.** Record: After a successful driver probe callback, failure
points in this tree are `get_features` / `genphy_read_abilities` /
`genphy_c45_pma_read_abilities` (MDIO errors), `phy_setup_ports()` (OF
parse, SFP bus lookup, allocation), `genphy_c45_read_eee_adv()` (MMD
read), and `of_phy_leds()`. The shared `out:` path drops the SFP
upstream, destroys ports, unregisters LED triggers, and reasserts reset.
It does not call the driver remove callback.

**Step 5.4.** Record: Reachable from device probe, which is a normal
boot path. The failing branch is an error path, not the success path. It
is reachable whenever a later step fails after the driver probe callback
returned 0. Unprivileged users do not generally bind PHY drivers; the
trigger is hardware, DT, or MDIO failure during enumeration.

**Step 5.5.** Record: Several in-tree drivers allocate in `probe` and
free only in `remove`. Verified examples: `dp83640_remove()` unregisters
a PTP clock, frees `priv`, and calls `phy_package_leave()`;
`an8811hb_remove()` unregisters an extra MDIO device; `nxp_c45_remove()`
unregisters a PTP clock and tears down MACsec; `tja1102_p0_remove()` is
`cancel_work_sync()` of the port-1 registration work that
`tja1102_p0_probe()` schedules; `vsc85xx_remove()` calls
`vsc8584_ptp_deinit()`. `devm_*` resources are released by the driver
core on probe failure, but these are not devm-managed. Missing
`phy_package_leave()` also leaves `bus->shared[]` refcounted.

## Phase 6: Local tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6` (VERSION 7,
PATCHLEVEL 3, SUBLEVEL 6, tagged 2026-11-23; v7.3 itself is 2026-10-18).
`phy_probe()` and the post-probe failure path exist. The bug is in this
tree. The introducing behavior dates from 2019 and is still present.
Latest commit to this file in HEAD is 2026-07-21, before the August
series.

**Step 6.2.** Record: Clean apply fails. The patch context is blob
`891df46d0597f`, which has `out_reset`, `out_sfp_release`, and
`phy_sfp_release`. HEAD's blob is `94b2e85e00a37`, which is the parent
of the series' first commit and uses a single `out:` label. Backport
difficulty: needs a small retarget, not a new subsystem. The retarget
must keep today's SFP and port cleanup, and must not call remove when
`phydev->drv->probe()` itself returned an error, because that path
shares `out:` today.

**Step 6.3.** Record: `git log --grep` for the subject on this file is
empty. No other fix calls `drv->remove` from `phy_probe()`.

## Phase 7: Subsystem

**Step 7.1.** Record: `drivers/net/phy/` phylib. Criticality: IMPORTANT.
It sits on the probe path of every attached Ethernet PHY.

**Step 7.2.** Record: The file is actively maintained (port, SFP, and
EEE changes through mid-2026) and the buggy control flow is old.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific, but the hole is in phylib, so
every PHY driver with a `remove` callback is affected. That includes
common hardware (Marvell 10G, Microsemi VSC85xx, NXP TJA11xx / TJA1120,
DP83640, Airoha AN8811HB).

**Step 8.2.** Record: Trigger is probe failure after the driver probe
callback succeeded: MDIO or MMD read failure, port or SFP setup failure,
or a bad LED node. Not the steady-state data path. Not an unprivileged
syscall trigger. It runs on every failed enumeration of those devices.
For `tja1102`, the missed `cancel_work_sync()` leaves a scheduled work
item running after phylib has reasserted reset.

**Step 8.3.** Record: Failure mode is a resource leak of non-devm
objects: PTP clocks, an extra registered MDIO device, PHY-package shared
state and its refcount, and an uncancelled work item. Severity: HIGH for
those drivers. It is not a universal oops. devm allocations are already
freed by the driver core and are not the bug.

**Step 8.4.** Record: Benefit is high for every system whose PHY driver
has a real remove callback and whose probe can fail after that callback.
Risk of the upstream 6-line change, once retargeted so remove runs only
after a successful driver probe and only after the existing SFP, port,
and LED-trigger cleanup, is low. Calling remove and then letting devres
run is the same order as a normal unbind. A mistaken backport that also
calls remove when the driver probe callback failed would NULL-deref
drivers such as `dp83640_remove()`.

## Phase 9: Synthesis

**Step 9.1.** For: the leak is real and still in 7.3.6; it drops PTP
clocks, MDIO devices, package references, and a scheduled work item; the
fix is a handful of lines; Andrew Lunn reviewed it; Jakub Kicinski
applied it; the driver probe callback and `->remove` have existed here
since 2019. Against: the patch does not apply cleanly; the two gotos
assume `phy_setup_ports()` already unwound the SFP upstream, which only
becomes true after `f558204abcb9`, and that commit is not in this tree.
Unresolved: no user or syzbot report was found; how often ability reads
fail in the field was not measured.

**Step 9.2.** Stable rules:

1. Obviously correct and tested? PASS on the upstream control flow,
   which Andrew Lunn reviewed. The local retarget is the same idea and
   is checkable by reading `phy_probe()`.
2. Fixes a real bug that affects users? PASS. Non-devm resources taken
   in PHY `probe` are not released if later core init fails.
3. Important? PASS. Leaked PTP clocks, a registered MDIO device, package
   refcounts, and an uncancelled work item are more than a one-time
   `kzalloc` leak. Severity HIGH, not a universal panic.
4. Small and contained? PASS. Upstream is +6/−2 in one function. The
   local equivalent is the same size.
5. No new features or APIs? PASS.
6. Can apply to the local tree? FAIL as a clean apply. A backport
   applies: keep the existing `out:` cleanup, and call
   `phydev->drv->remove()` only on the paths taken after `drv->probe()`
   returned 0, before reset is reasserted. Do not import the upstream
   "skip SFP release" gotos without `f558204abcb9`.

**Step 9.3.** Record: Not a device ID, quirk, DT update, build fix, or
documentation fix.

**Step 9.4.** The bug is in this tree and the repair belongs in 7.3.y.
Bring the remove call across. Do not apply the upstream diff blindly.

## Verification

- [Phase 1] Commit message tags recorded from the supplied message.
  Mailing-list copy of the same patch-id includes `Fixes: efbdfdc29bdd`;
  the committed message does not.
- [Phase 2] Upstream diff is +6/−2 in `phy_probe()`: two `goto
  out_reset` become `goto out_remove`, plus a label that calls
  `phydev->drv->remove()`. Confirmed against `git show afd5aecd3c07`.
- [Phase 2] Final `phy_probe()` at `afd5aecd3c07` sends driver-probe
  failure to `out_reset` and ability / `phy_setup_ports()` failure to
  `out_remove`. `phy_setup_ports()` at that commit releases the SFP bus
  on `err_sfp` before `phy_cleanup_ports()`.
- [Phase 3] `git blame` on the local error path: driver probe `goto out`
  from `92ed2eb7f4b7` (2019), ability failure from `a1deab17b2e9`
  (2019), `phy_setup_ports()` failure from `589e934d2735` (2026-01-08).
- [Phase 3] `git merge-base --is-ancestor efbdfdc29bdd HEAD` succeeded.
  `git merge-base --is-ancestor afd5aecd3c07 HEAD` failed. Merge-base of
  that commit and HEAD is `1b78070aaef6`.
- [Phase 3] `git log --grep='call driver remove when core initialization
  fails' -- drivers/net/phy/phy_device.c` on HEAD returned nothing. `git
  log -S out_reset -- drivers/net/phy/phy_device.c` returned nothing.
- [Phase 3] Local `phy_probe()` `out:` does `sfp_bus_del_upstream`,
  `phy_cleanup_ports`, `phy_led_triggers_unregister`,
  `phy_device_reset`. `drv->remove` appears only in `phy_remove()`.
- [Phase 4] `b4 dig -c afd5aecd3c07` found the series. `b4 dig -a` lists
  v2, v3, and v5. `b4 dig -w` shows Andrew Lunn, Heiner Kallweit,
  Russell King, Maxime Chevallier, and netdev maintainers. Andrew Lunn's
  Reviewed-by is on the openwall copy of v3/v5.
- [Phase 5] `dp83640_probe` / `dp83640_remove`, `an8811hb_probe` /
  `an8811hb_remove`, `nxp_c45_remove`, `tja1102_p0_probe` /
  `tja1102_p0_remove`, and `vsc85xx_remove` read in this tree.
  `phy_package_join` / `phy_package_leave` read in `phy_package.c`.
- [Phase 5] `genphy_read_abilities()` returns the negative `phy_read()`
  result. `genphy_c45_read_eee_adv()` returns a negative MMD read.
  `phy_sfp_probe()` returns `PTR_ERR` from `sfp_bus_find_fwnode()`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is VERSION 7,
  PATCHLEVEL 3, SUBLEVEL 6. HEAD blob of `phy_device.c` is
  `94b2e85e00a37`, which is the index line of series patch 1. Patch base
  blob `891df46d0597f` exists as an object and is not in HEAD history.
- [Phase 8] `phy_led_triggers_unregister()` frees `phy_led_triggers` and
  does not clear `phy_num_led_triggers`. That NULL-deref on a later
  failed probe is the separate bug fixed by `b6d201d97145`, which is
  also not in this tree. It is not introduced by calling driver remove.
- UNVERIFIED: No field report or syzbot reproduction was found, so how
  often the error path hits in production was not measured. No stable-
  list thread was found.

This should be backported to 7.3.6 as a retargeted `phy_probe()` error-
path change: after the PHY driver probe callback has succeeded, run the
existing SFP, port, and LED-trigger cleanup, call
`phydev->drv->remove()` if it is set, then reassert reset. Leave the
driver-probe failure path alone so remove is not called on a callback
that already failed.

**YES**

 drivers/net/phy/phy_device.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index 720d13162f433..fd746f5a2fa9d 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -3777,7 +3777,7 @@ static int phy_probe(struct device *dev)
 		err = genphy_read_abilities(phydev);
 
 	if (err)
-		goto out_reset;
+		goto out_remove;
 
 	if (!linkmode_test_bit(ETHTOOL_LINK_MODE_Autoneg_BIT,
 			       phydev->supported))
@@ -3794,7 +3794,7 @@ static int phy_probe(struct device *dev)
 
 	err = phy_setup_ports(phydev);
 	if (err)
-		goto out_reset;
+		goto out_remove;
 
 	phy_advertise_supported(phydev);
 
@@ -3869,6 +3869,10 @@ static int phy_probe(struct device *dev)
 	phy_sfp_release(phydev);
 	phy_cleanup_ports(phydev);
 
+out_remove:
+	if (phydev->drv->remove)
+		phydev->drv->remove(phydev);
+
 out_reset:
 	/* Re-assert the reset signal on error */
 	phy_device_reset(phydev, 1);
-- 
2.53.0

