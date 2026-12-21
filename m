Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873666;
	b=dfj7GxDS2MY03a0fB/WkVWwe9nO/0s4rcPh4UjzPHGw2J25YEwzt6PD6B7UaGMZmQJrl
	 7O+VNJbr4fj4WUFwouoIY/TEbMJ3y9vMhc5jdzYyd1MtmdgTCTx8nsQA2+te99/Omg4Jp
	 LZM5YG0qTlUyIxvvyueXoPYpS1W2kH7kDg/s25eJY1zNSmjZxn4YnFp+rXE7YGb0YAVxP
	 C+UwrYSCiNcBMhrTuVtY5XVPI3KTL0jRHi025nnf87w6dVGUPIQ8EvImkMsOdekFzm/8P
	 SzV2Dhp/iOAVKcqxk8g/2Ylgo6sbt5tFVZSOsR+WN7Xm4x0CZODLkrs+/DPvZe+b9qA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MACwnb+EHLEq6UyE6J89nBiC4IpQLuJOYoPGguE1kDc=;
	b=LqvLbRLlN2OVOjtq/+8BwDlzpMnl4DPcdJz/HFG9BPqvbREsCQbdO8VBhzSOcVwEB6bU
	 MsFAHfrBmSYK8HiUbrWQFemZ4kauPy9ZibRbCf2lEyRW7a3ZmHTRXrvZoh2CsMdvBWuuy
	 QqCscqiA7YlHlxGsSeoTBVfTficgxHVyW3LM+Txm46GsnmvVGMEMUon6JeKQSmb5Pgwo4
	 C3JqGj5BgevfyYCt4Ik2K/RB2dv4jyR6obfOQb+W8lSgz1xWuyWL3yI2ZOCnMH5pFubuU
	 eXYSQPK5XQ7Q0pAT3wtOxYhKHGHSdO66ShRk79nX5lBeRTZVOF6rYfUW3BOzMoLSfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaHv5Vib;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839D2607C89C;
	Mon, 21 Dec 2026 17:21:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaHv5Vib
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125481F000E7;
	Mon, 21 Dec 2026 17:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873666;
	bh=MACwnb+EHLEq6UyE6J89nBiC4IpQLuJOYoPGguE1kDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NaHv5VibsbrPDuLranPgHKx0JCJOjxueYrpr1HFZ72vZpfIcL6Z/PJUWLzZGVD1lN
	 BIfMdfD12Y+daY+feZ576G0hta1jC4nZA+0w3W97j4xfnSVcvbWgw2ffAYMqOACLN1
	 oIchM73exjZflSyg2AFQg1z61lFutVP3WfOrUy25Medjc2VPe0HMWOn876QDY7OPnA
	 QEsr+8nie4kElui7XtbTyLHsII3Vy8tt+2BQSs6XHGUxuapo5XyHKisY+rhRUhlkvA
	 wbsdsFBsNww3qE8/kkRUdRQjP8ZEVNXVB97nmTu/0XR/yW8qtsgR2m2SyV2YRbIXd4
	 pLMtsp4bs2kYQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrew@lunn.ch,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: phy: propagate errors from default port setup
Date: Mon, 21 Dec 2026 11:52:50 -0500
Message-ID: <20261221171316.1184659-255-sashal@kernel.org>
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

[ Upstream commit 48378efebbe7bf7a2533bc59a7acb94fcf46021e ]

phy_default_setup_single_port() ignores errors from phy_add_port() and
always reports success. If a PHY driver attach_mdi_port() callback fails,
the phy_port is leaked and PHY probing continues without the expected
default port.

Destroy the port and return the error.

Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20260823035600.188864-6-xuanqiang.luo@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The bug is present in this tree (v7.3.6) and the fix is a small, self-
contained error-path correction in phylib. It should be backported here.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [net: phy] [propagate] errors from
`phy_default_setup_single_port()` so a failed `phy_add_port()` is not
reported as success.

**Step 1.2.** Tags in the commit as given: Reviewed-by Maxime
Chevallier, Signed-off-by Xuanqiang Luo, Link `https://patch.msgid.link/
20260823035600.188864-6-xuanqiang.luo@linux.dev`, Signed-off-by Jakub
Kicinski. No Reported-by, Tested-by, Acked-by, or Cc: stable in that
text. The lore submission (v5 5/6) also carries `Fixes: 589e934d2735
("net: phy: Introduce PHY ports representation")`. That Fixes: target is
in this tree.

**Step 1.3.** Record: `phy_default_setup_single_port()` ignores
`phy_add_port()` errors and always returns 0. If `attach_mdi_port()`
fails, the `phy_port` is leaked and probe continues with no default
port. The fix destroys that port and returns the error. No stack trace
or version range in the message. Root cause is a dropped return value,
present since the PHY-port code was added.

**Step 1.4.** Record: Not a hidden bug fix. The subject and body
describe a leak and a wrong success return.

## Phase 2: Diff analysis

**Step 2.1.** Record: `drivers/net/phy/phy_device.c` only, +5/−2.
Function: `phy_default_setup_single_port()`. Single-file surgical fix.

**Step 2.2.** Record: Before, the function allocates a port, fills it,
calls `phy_add_port()`, and returns 0. After, it keeps
`phy_add_port()`'s return value, calls `phy_port_destroy()` if that call
failed, and returns that value. This is the probe/init error path. The
success path is unchanged.

**Step 2.3.** Record: Error-path resource leak plus ignored error.
`phy_add_port()` returns before `list_add()` on failure, so the
allocated port is not on `phydev->ports` and `phy_cleanup_ports()`
cannot free it. The same file already does this correctly in
`phy_setup_sfp_port()` and `of_phy_ports()`.

`phy_add_port()` fails with `-EBUSY` when `n_ports == max_n_ports` (the
caller already requires `n_ports < max_n_ports`, so that is not the
realistic path) or when `attach_mdi_port()` fails. The default port is
not MII (`phy_port_alloc()` zeroes the struct). Drivers that implement
`attach_mdi_port` in this tree:

- `dp83822_attach_mdi_port()` returns an error only when `port->mediums`
  is 0 and `dp83822_read_straps()`'s MDIO read fails. The default-port
  path sets `mediums` from `phydev->supported` first, so a normal BaseT
  DP83822 does not take that path.
- `mv3310_attach_mdi_port()` always calls
  `phy_port_restrict_mediums(..., BASE-T)` for `not_described` ports,
  which this function always sets. That returns `-EINVAL` when the port
  has no BaseT medium.

**Step 2.4.** Record: Obviously correct and minimal. No API or locking
change. On failure the port is not linked, so destroying it cannot
double-free with `phy_cleanup_ports()`. Success behavior is identical.
Regression risk is limited to the already-failing attach path, which now
fails probe instead of continuing without the port. `phy_setup_ports()`
already handles a non-zero return (`-ENOMEM` from the same function) by
cleaning ports and failing `phy_probe()`.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on the ignored call is `589e934d2735b`
("net: phy: Introduce PHY ports representation", Maxime Chevallier,
2026-01-08). `git merge-base --is-ancestor 589e934d2735b HEAD` succeeds.
It is in v7.3.6.

**Step 3.2.** Record: The committed message shown for review has no
Fixes: line. The mailing-list patch does: `589e934d2735`. That commit is
the introducer above and is in this tree. No intermediate change in this
tree repairs the ignored return.

**Step 3.3.** Record: This is patch 5/6 of "net: phy: fix cleanup after
probe failure". The committed object `48378efebbe7` exists in the repo
and is not an ancestor of HEAD. Its parent is `afd5aecd3c07` (patch
4/6). Patches 1–4 are not in v7.3.6. They rework `phy_probe()` labels
and add `phy_sfp_release()`. This patch's own diff does not use those
helpers. In v7.3.6, `phy_setup_ports()` already does:

```3553:3556:drivers/net/phy/phy_device.c
        if (phydev->n_ports < phydev->max_n_ports) {
                ret = phy_default_setup_single_port(phydev);
                if (ret)
                        goto out;
```

and `out` calls `phy_cleanup_ports()`. Standalone on this tree.

Related fixes already here, and they do not replace this one:
`b1e780bb37c64` (clean ports on probe failure), `48774e87bbaa0` (drop
SFP upstream on probe failure), `4497f5028675b` (in `phy_remove()`,
unregister SFP before destroying ports).

**Step 3.4.** Record: Xuanqiang Luo is a phylib contributor, not the
ports author. Maxime Chevallier, who added PHY ports, reviewed this
patch. Jakub Kicinski merged it (2026-08-30) onto net-next, after
`net-7.3-rc1`.

**Step 3.5.** Record: No missing callee. `phy_port_alloc()`,
`phy_port_destroy()`, and `phy_add_port()` are all in this tree. The
7-line change matches the current function body. It can be applied by
itself.

## Phase 4: Mailing list

**Step 4.1.** Record: Lore thread `https://lore.kernel.org/netdev/202608
23035600.188864-6-xuanqiang.luo@linux.dev/` and cover `...188864-1-...`.
Series went v1 through v5 (2026-08-12 to 2026-08-23). v5 is what was
applied. v4 notes Reviewed-by Andrew Lunn on patches 2–5; v5 corrects
patch 5's Reviewed-by to Maxime Chevallier. No NAK on this patch. Paolo
Abeni (2026-08-27) replied on patch 6, asking for a phy-maintainer ack
because review comments on the series still looked open. The series was
applied anyway on 2026-08-31 to `netdev/net-next.git`, not the net fixes
tree. Commit for this patch: `https://git.kernel.org/netdev/net-
next/c/48378efebbe7`.

**Step 4.2.** Record: To/Cc includes Andrew Lunn, Maxime Chevallier,
Jakub Kicinski, Heiner Kallweit, Russell King, David Miller, Eric
Dumazet, Paolo Abeni, and netdev. The right maintainers were on the
patch. Maxime reviewed this one.

**Step 4.3.** Record: No separate bugzilla or syzbot report. The bug is
from code inspection. The cover describes probe cleanup that drops
attach errors.

**Step 4.4.** Record: The other five patches fix different probe-cleanup
bugs (split error labels, SFP teardown order, `PHY_READY` timing, driver
`remove` on later failure, LED-trigger double-free). This patch does not
need them to free the unlinked port or to return the error. On this tree
that error uses the existing `phy_setup_ports()` / `phy_probe()` failure
path.

**Step 4.5.** Record:
`https://lore.kernel.org/stable/?q=phy_default_setup_single_port` has no
discussion of this fix. No stable rejection was found.

## Phase 5: Call chain

**Step 5.1.** Record: Only `phy_default_setup_single_port()` is
modified.

**Step 5.2.** Record: One caller, `phy_setup_ports()`, which is called
only from `phy_probe()`. That runs for every PHY bind when fewer ports
were created than `max_n_ports` (default 1). Not an interrupt or syscall
hot path. It is the normal probe path for a single-port PHY with no
`mdi` node.

**Step 5.3.** Record: Callees are `phy_port_alloc()`,
`phy_caps_mediums_from_linkmodes()`, `ethtool_linkmode_n_pairs()`,
`phy_add_port()`, and, after the fix, `phy_port_destroy()`.
`phy_add_port()` may call `attach_mdi_port()`.

**Step 5.4.** Record: Reachable from MDIO PHY probe during boot, module
load, or hotplug. Not an unprivileged syscall. The buggy outcome happens
only when `phy_add_port()` fails, which today means an
`attach_mdi_port()` error on DP83822 or Marvell 10G.

**Step 5.5.** Record: The same leak pattern is already fixed next to
this function in `phy_setup_sfp_port()` and `of_phy_ports()`. No other
ignored `phy_add_port()` call remains in this file.

## Phase 6: This tree

**Step 6.1.** Record: Local tree is v7.3.6 (`Makefile`
VERSION/PATCHLEVEL/SUBLEVEL, `git describe HEAD` = `v7.3.6`).
`phy_default_setup_single_port()` still ignores `phy_add_port()` and
returns 0. The bug is in this tree, introduced in January 2026 by
`589e934d2735b`.

**Step 6.2.** Record: The pre-change function text matches the patch.
Expected apply: clean, or line-offset only. `phy_probe()` in v7.3.6
still uses one `out` label rather than the net-next labels from patches
1–4. That does not change this hunk. On failure, `phy_setup_ports()`
destroys list ports and then `phy_probe()` calls
`sfp_bus_del_upstream()`. That order is older than the net-next
`phy_sfp_release()`-first path. It is already what `-ENOMEM` from this
function does. Current SFP callbacks look the port up on the list and
NULL-check it (`phy_sfp_link_down`, `phy_sfp_module_remove`), so
destroying list ports before `sfp_bus_del_upstream()` does not
dereference a freed port in this tree.

**Step 6.3.** Record: No earlier version of this return-value fix is in
HEAD. `git merge-base --is-ancestor 48378efebbe7 HEAD` fails. The object
is present and not contained in v7.3.6.

## Phase 7: Subsystem

**Step 7.1.** Record: `drivers/net/phy/` phylib. Criticality IMPORTANT.
Every attached Ethernet PHY goes through `phy_probe()`.

**Step 7.2.** Record: The file is actively changing in 7.x (port
representation, SFP, EEE, probe cleanup). The bug has been there since
the port framework landed, not from a one-off last-week change.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific trigger, phylib code. Users of
DP83822 and Marvell 88X3310/88X3340/88E2110/88E2111-class devices that
hit `attach_mdi_port()` failure. Other PHYs call this function but
`attach_mdi_port` is NULL, so `phy_add_port()` returns 0 and behavior
does not change.

**Step 8.2.** Record: Trigger is PHY probe when the default port's
driver attach callback fails. Uncommon compared with a normal probe. Not
triggerable by an unprivileged user as a direct syscall. MDIO failure or
a PHY whose supported modes contain no BaseT medium is the concrete
case.

**Step 8.3.** Record: One `phy_port` leaked for the life of the device,
and probe success without the default port, so supported modes are not
constrained by that port. Severity HIGH for that error path (wrong
device setup and a leaked object), not a panic or UAF. The success path
is unaffected.

**Step 8.4.** Record: Benefit is a correct probe failure and no leak for
the PHYs that can hit this. Risk is very low: five lines, same pattern
as the two neighboring helpers, no change when attach succeeds. Benefit
outweighs risk for this tree.

## Phase 9: Synthesis

**Step 9.1.** For: real leak and a swallowed error on PHY probe; fix is
tiny and matches existing helpers; introducer `589e934d2735b` is in
v7.3.6; callers already fail probe on error; reviewed by the ports
author and merged by the net maintainer; applies to the current
function.

Against: rare trigger (only two drivers' attach callbacks); one-shot
probe leak rather than a hot-path leak; part of a six-patch series whose
other patches are not in this tree; net-next probe cleanup order is
stricter than v7.3.6. Those other patches are not required for this
hunk, and the error path it uses already exists for `-ENOMEM`.

Unresolved: no user report or syzbot crash was found. Severity is from
the code, not from a field incident.

**Step 9.2.** Stable rules:

1. Obviously correct and tested? PASS. Same pattern as `of_phy_ports()`
   / `phy_setup_sfp_port()`, reviewed by Maxime Chevallier, merged in
   net-next.
2. Fixes a real bug that affects users? PASS. Leaked port and a PHY left
   without its default port when attach fails.
3. Important issue? PASS. Probe-path resource leak and a silently
   misconfigured PHY. Not a crash, but it is a real setup failure in
   common networking code.
4. Small and contained? PASS. One function, +5/−2.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. Function body matches; callees and the
   caller's error check are present.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it to v7.3.6. The ignored error is in this tree,
the repair does not depend on the rest of the series, and the only
behavior change is on a path that is already wrong.

Verification:
- [Phase 1] Parsed the provided message: leak plus ignored
  `phy_add_port()` error; Reviewed-by Maxime Chevallier; Link msgid
  `20260823035600.188864-6`
- [Phase 1] Lore copy of that message includes `Fixes: 589e934d2735`
- [Phase 2] Current `phy_default_setup_single_port()` calls
  `phy_add_port()` and returns 0; `phy_add_port()` returns before
  `list_add()` on error
- [Phase 2] `phy_setup_sfp_port()` and `of_phy_ports()` already destroy
  the port and return the error
- [Phase 2] `attach_mdi_port` implementations: `dp83822.c`,
  `marvell10g.c`; `phy_port_restrict_mediums()` returns `-EINVAL` when
  BaseT is not in `port->mediums`
- [Phase 3] `git blame -L 3483,3485 drivers/net/phy/phy_device.c` →
  `589e934d2735b`; ancestor of HEAD
- [Phase 3] `48378efebbe7` is a commit object, not an ancestor of HEAD;
  parent `afd5aecd3c07` is patch 4/6 and is also not in HEAD
- [Phase 3] `phy_setup_ports()` in v7.3.6 already checks the return and
  `goto out`
- [Phase 4] Fetched lore cover and patch: v5 of 6, applied to net-next
  as `48378efebbe7`; Paolo's comment was on patch 6
- [Phase 4] stable list search for `phy_default_setup_single_port` did
  not discuss this fix
- [Phase 5] Callers: `phy_default_setup_single_port` ← `phy_setup_ports`
  ← `phy_probe` only
- [Phase 6] `git describe HEAD` / Makefile: v7.3.6; buggy lines still
  present
- [Phase 6] Probe `out` path calls `sfp_bus_del_upstream()` then
  `phy_cleanup_ports()`; `phy_setup_ports()` cleans ports before that.
  SFP ops NULL-check `phy_get_sfp_port()`
- [Phase 8] Failure mode: leaked `phy_port` and probe success without
  the default port; success path unchanged
- UNVERIFIED: no field crash report; how often Marvell PMA data lacks
  every BaseT mode was not measured on hardware

**YES**

 drivers/net/phy/phy_device.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index bf8730371c36a..f204ed1eeae4e 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -3470,6 +3470,7 @@ static int phy_default_setup_single_port(struct phy_device *phydev)
 {
 	struct phy_port *port = phy_port_alloc();
 	unsigned long mode;
+	int ret;
 
 	if (!port)
 		return -ENOMEM;
@@ -3496,9 +3497,11 @@ static int phy_default_setup_single_port(struct phy_device *phydev)
 		port->pairs = max_t(int, port->pairs,
 				    ethtool_linkmode_n_pairs(mode));
 
-	phy_add_port(phydev, port);
+	ret = phy_add_port(phydev, port);
+	if (ret)
+		phy_port_destroy(port);
 
-	return 0;
+	return ret;
 }
 
 static int of_phy_ports(struct phy_device *phydev)
-- 
2.53.0

