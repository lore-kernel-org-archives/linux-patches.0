Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873240;
	b=3yq5Kwtz2w3lsvjbbKUmyEWDz0q2yCSKBD8J/Ct6jm+siDcvqcqts/oTHsaXXS95xPmc
	 39sk/K3cqv76Uo4Xlk12EJWxLZ0/WwpF00yszFpcy689ex+8wq7F82orvhd1gkskehcTN
	 c/HXz8bLR+79gdFrRilg60bZCCFjpeWhD6nhzZAsPwSkYJsMZ5UmH1LlDmifv0tziauoK
	 9V7SMIXfrffcZR/r8aQ6m8OMGKmUdHeEWQafOfYOb1zwgTvPJorDHvCCM5vScPsKjUkD5
	 BnLshN6RA59KlsT2auIdBfsvHA4ROfJ2lPRyAY+Ro4h4BAjBXuUj+7UoZtNyOGV/QpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qKtxeaqAlieCr13yze1IdXINigFQvEJqi/rNKEaAh7I=;
	b=fV1jzF/p0c3Ao1KHUxR4XTQt05yU3KcBqpcvfzdNiR58507sx11InOvGvoN48LsCS6xl
	 bG9Yn6NFwWtGUIOMzEG7Ij6SoDg5ODtv/35EMDTghqDSv5pTNx/zmIqr1VjblpnQekxn0
	 ZaF/W3zPS4FafBQ22XyngSJbpOanlT3SMX38f2R6OlSzFvOrxGMr/bI8hduuNEiAKAs9J
	 okNGUkKfzyXeQ/1olZp478BQXcePrKV7YwrCMZ9Oy+46yCwUDXDca6Z+EzA2A0C99s0o/
	 WLr+a6Khpm1bAUlgRiZIhsLmqDHfXX+97P+02MWjKg7cUdlDKzG3N3LolExWtsUETlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5yT1Lhv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 695BF606A6A2;
	Mon, 21 Dec 2026 17:14:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5yT1Lhv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5D561F000DD;
	Mon, 21 Dec 2026 17:13:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873240;
	bh=qKtxeaqAlieCr13yze1IdXINigFQvEJqi/rNKEaAh7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f5yT1LhvUEE3JW670+PyyLD9lGZKWiScGfhfxfm89vA6L//ldDffHYPG1S6/yZprZ
	 z0qIlAyXb1kWV0IBWBf3S+/uEBPV+toSl4VA6V77+3lg9eLj14T8mcG+sAl58R6Utu
	 6P9DNSHPNrB2nVVtMpQM5q0zhLqhigLGN4p+flHmxbVEqGI88NEepKKblNQZWlnamK
	 3kaHgpN5gsasfJDXt2JUkwPsEfl1oI29DKtKoFpWqd/8IBQNfE7DcpxAqZaguKyqSG
	 DL6cbuarzvepdpKxypokUiI3uM4GWj2APrLjBHj2poMGc0eXl2sU5ompfHRLRHbAMW
	 b7OH8JGzsZZqQ==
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
Subject: [PATCH AUTOSEL 7.3] net: phy: unregister SFP upstream before port cleanup
Date: Mon, 21 Dec 2026 11:48:59 -0500
Message-ID: <20261221171316.1184659-24-sashal@kernel.org>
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

[ Upstream commit f558204abcb905adc492f74a9536c794b9371a23 ]

Commit 4497f5028675 ("net: phy: Clean the phy_ports after unregistering
the downstream SFP bus") established that an SFP upstream must be
unregistered before its phy_ports are destroyed because SFP callbacks
may access these ports.

phy_setup_ports() does not follow this order when a later port setup
step fails after phy_sfp_probe() succeeds. It destroys the SFP phy_port
and leaves phy_probe() to unregister the upstream later, creating a race
between port destruction and SFP upstream callbacks.

The error unwind is also split across three functions. If
phy_setup_sfp_port() fails, phy_sfp_probe() leaves the upstream
registered and relies on phy_probe() to remove it after
phy_setup_ports() returns.

Make each layer unwind the resources it successfully set up. Unregister
only the upstream in phy_sfp_probe() when SFP port setup fails, since
the failed port has already been destroyed. Add phy_sfp_release() for a
successful SFP probe, and make phy_setup_ports() use it before cleaning
up the remaining ports. Once phy_setup_ports() has rolled back all port
setup, make phy_probe() skip this cleanup.

Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20260823035600.188864-3-xuanqiang.luo@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The v7.3.6 phylib probe error path still destroys `phy_port` objects
while an SFP upstream is registered. That is the same use-after-free
window an earlier fix already closed on the remove path, and this commit
closes it on setup failure.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [net: phy] [unregister] [unregister the SFP
upstream before destroying its phy_ports on the probe unwind path]. The
verb is an ordering fix, not a feature.

**Step 1.2:** The message as provided has Reviewed-by: Andrew Lunn,
Signed-off-by: Xuanqiang Luo, Link: https://patch.msgid.link/20260823035
600.188864-3-xuanqiang.luo@linux.dev, and Signed-off-by: Jakub Kicinski.
No Reported-by, Tested-by, Fixes:, or Cc: stable on the text given here.
The `-3` message id is patch 3 of a thread (series patch 2/6; see Phase
4). Sasha Levin’s sign-off is absent and ignored.

**Step 1.3:** Record: [Bug] After `phy_sfp_probe()` registers an SFP
upstream, `phy_setup_ports()` destroys ports and only later does
`phy_probe()` call `sfp_bus_del_upstream()`. SFP upstream callbacks walk
those ports. [Symptom] Use-after-free / list corruption if a callback
runs during that window. [Versions] The message points at
`4497f5028675`, which fixed this order only in `phy_remove()`. [Root
cause] Error unwind is split across `phy_sfp_probe()`,
`phy_setup_ports()`, and `phy_probe()`, so a failed later setup step
frees ports while the upstream is still live. If `phy_setup_sfp_port()`
itself fails, the upstream stays registered until `phy_probe()` runs.

**Step 1.4:** Record: This is an explicit bug fix, not a disguised
cleanup. “Make each layer unwind the resources it successfully set up”
is the mechanism, and the failure mode is a callback racing with
`phy_port_destroy()`.

## Phase 2: Diff analysis

**Step 2.1:** Record: [drivers/net/phy/phy_device.c only, about +38/−11]
[functions: `phy_sfp_probe`, new `phy_sfp_release`, `phy_setup_ports`,
`phy_probe`, `phy_remove`] [single-file error-path fix].

**Step 2.2:**
- `phy_sfp_probe`: on `phy_setup_sfp_port()` failure, call
  `sfp_bus_del_upstream()` and clear `phydev->sfp_bus`. The failed port
  is already destroyed inside `phy_setup_sfp_port()` and was never
  linked.
- `phy_sfp_release`: drop the upstream first, then destroy only `is_sfp`
  ports.
- `phy_setup_ports`: SFP-probe failure jumps to `err_ports`
  (`phy_cleanup_ports()` only, upstream already cleared). A later
  failure (`phy_default_setup_single_port()`) jumps to `err_sfp`, which
  releases the SFP upstream and its port before the remaining ports.
- `phy_probe`: a `phy_setup_ports()` failure skips SFP/port cleanup,
  because that function already rolled it back. Later failures use
  `phy_sfp_release()` then `phy_cleanup_ports()`.
- `phy_remove`: same helper, preserving “unregister, then destroy.”

**Step 2.3:** Record: [race / use-after-free] SFP ops
(`phy_sfp_module_insert`, `phy_sfp_module_remove`, `phy_sfp_link_up`,
`phy_sfp_link_down`) call `phy_get_sfp_port()` and touch
`port->supported` / `port->ops`. Those ops run under RTNL from the SFP
state machine (`sfp_check_state`, `sfp_timeout`).
`sfp_bus_del_upstream()` also takes RTNL and clears `upstream_ops`
before returning. `phy_cleanup_ports()` frees list nodes with no RTNL.
Freeing first, then unregistering, lets a callback hold a port that
`kfree()` already released. `sfp_bus_del_upstream(NULL)` is a no-op, so
a second cleanup after a full rollback does not double-free.

**Step 2.4:** Record: [obviously correct, matches the order already
required by `4497f5028675`] [low regression risk]. `phy_sfp_release()`
only removes `is_sfp` ports, then `phy_cleanup_ports()` frees whatever
remains. No new API, no locking change, no success-path behavior change.
The `phy_probe` hunk assumes the `out_sfp_release` / `out_reset` labels
from series patch 1/6, which this tree does not have (Phase 6).

## Phase 3: Git history

**Step 3.1:** Record: The buggy sequence is in this tree.
`phy_setup_sfp_port()` and the “probe SFP, then on error
`phy_cleanup_ports()`” path come from `07f3ca9e092cb` and `589e934d2735`
(2026-01-13). `phy_probe`’s `out:` label does `sfp_bus_del_upstream()`
then `phy_cleanup_ports()` (`48774e87bbaa0`, `b1e780bb37c64`,
2026-06-08). `phy_remove` already unregisters before
`phy_cleanup_ports()` (`4497f5028675`, 2026-06-08). `phy_sfp_release` is
not present.

**Step 3.2:** The provided message has no Fixes: tag. The original
submission does: `Fixes: 589e934d2735 ("net: phy: Introduce PHY ports
representation")`. That commit is an ancestor of HEAD. `4497f5028675` is
also an ancestor; it fixed `phy_remove()` only and left the
`phy_setup_ports()` error path unchanged. No later commit in this file
repairs that path.

**Step 3.3:** Record: Recent related commits on this file, all already
in HEAD: `5a0082ec20a05` (skip SFP setup for genphy, deadlock
avoidance), `4497f5028675`, `b1e780bb37c64`, `48774e87bbaa0`. This
change is patch 2/6 of “net: phy: fix cleanup after probe failure”.
Patch 1 only renames `phy_probe` labels; it does not change
`phy_sfp_probe` or `phy_setup_ports`. The race fix does not depend on
patches 3–6.

**Step 3.4:** Record: Xuanqiang Luo has other phylib fixes in this tree
(dp83640 PTP lifetime / probe failure), not this SFP series. Andrew Lunn
(phylib maintainer) reviewed it. Maxime Chevallier, author of the
phy_port / generic SFP work and of `4497f5028675`, also reviewed the
series patch.

**Step 3.5:** Record: Needed symbols are all in this tree:
`sfp_bus_del_upstream`, `phy_del_port`, `phy_port_destroy`,
`phy_cleanup_ports`, `phydev->ports`, `port->is_sfp`.
`sfp_bus_del_upstream(NULL)` returns immediately. Standalone in
substance. A literal apply of the `phy_probe` hunk needs patch 1/6’s
labels (`out_sfp_release`, `out_reset`, `out_unreg_led_triggers`), which
are not in v7.3.6. The pre-change bodies of `phy_sfp_probe`,
`phy_setup_ports`, and `phy_remove` match this tree.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 mbox` for
`20260823035600.188864-3-xuanqiang.luo@linux.dev` saved the v5 thread
(11 messages). Cover letter: https://lore.kernel.org/all/20260823035600.
188864-1-xuanqiang.luo@linux.dev/ — “[PATCH net v5 0/6] net: phy: fix
cleanup after probe failure”. This commit is v5 2/6. Revisions v1
through v5 exist; v2 split the SFP ordering out of the label-cleanup
patch at Andrew Lunn’s and Maxime Chevallier’s request, and introduced
`phy_sfp_release()`. No NAK on this patch. Applied commit on net-next:
https://git.kernel.org/netdev/net-next/c/f558204abcb9 (the bot reports
the series landed in net-next, not net). The original patch carries
`Fixes: 589e934d2735`.

**Step 4.2:** Record: Reviewed-by Andrew Lunn on the patch; Reviewed-by
Maxime Chevallier on the v5 thread. Jakub Kicinski applied the series.
Paolo Abeni asked for more phylib review on patch 6/6 only, not on this
one.

**Step 4.3:** Record: No syzbot, bugzilla, or user crash report. The bug
is identified by code inspection against `4497f5028675`. Severity is a
probe-time UAF, not a filed multi-user report.

**Step 4.4:** Record: Patch 1/6 splits `phy_probe()` labels and is the
apply context for this diff’s `phy_probe` hunk. Patches 3–6 (PHY_READY
placement, driver `remove` on core failure, propagate `phy_add_port()`
errors, LED-trigger double-free) are separate fixes. This patch’s SFP
ordering does not need them to be correct.

**Step 4.5:** Record: The netdev thread has no `Cc: stable` and no
stable-list discussion. A lore stable search returned HTTP 403, so a
prior stable rejection was not confirmed.

## Phase 5: Code paths

**Step 5.1:** Record: `phy_sfp_probe`, `phy_sfp_release` (new),
`phy_setup_ports`, `phy_probe`, `phy_remove`.

**Step 5.2:** Record: `phy_setup_ports()` is called only from
`phy_probe()`. `phy_probe` / `phy_remove` are the mdio driver probe and
remove callbacks. SFP upstream callbacks are reached from
`sfp_module_insert`, `sfp_module_remove`, `sfp_link_up`, and
`sfp_link_down`, invoked by the SFP state machine under RTNL
(`sfp_attach` during `sfp_register_bus`, plus `sfp_timeout` and
`sfp_check_state` from delayed work and IRQ). Non-genphy probe does not
hold RTNL; the file comments that genphy binding holds RTNL and
therefore skips `sfp_bus_add_upstream()` to avoid deadlock. So the
cleanup and the callback are not mutually excluded.

**Step 5.3:** Record: `sfp_bus_add_upstream` / `sfp_bus_del_upstream`
take RTNL, register or clear upstream ops, and can run `sfp_attach`
synchronously. `phy_port_destroy()` is `kfree()`. `phy_get_sfp_port()`
walks `phydev->ports` with no lock.

**Step 5.4:** Record: Reachable whenever a non-genphy PHY with an SFP
fwnode fails port setup after `sfp_bus_add_upstream()` succeeds. That
includes every probe of SFP-capable PHYs already in this tree (Marvell
88E1510, 88X3310, 88X2222, QCA807x, AT8031). In this tree
`phy_default_setup_single_port()` fails only with `-ENOMEM`
(`phy_add_port()`’s error is ignored). `phy_setup_sfp_port()` can also
fail with `-ENOMEM` or `-EBUSY` when `n_ports == max_n_ports` (default
`max_n_ports` is 1). Not an unprivileged syscall, but it is ordinary
device probe, including a module that is already inserted and whose
state machine was started inside `sfp_bus_add_upstream()`.

**Step 5.5:** Record: `phy_remove()` already uses the safe order.
`phy_probe`’s shared `out:` label also unregisters before
`phy_cleanup_ports()`, but that runs only after `phy_setup_ports()` has
already freed the ports. No sibling driver has a second copy of this
bug; the generic path is the one place.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (`VERSION 7`,
`PATCHLEVEL 3`, `SUBLEVEL 6`). The buggy `phy_sfp_probe` /
`phy_setup_ports` / `phy_probe` sequence is present. The introducing
commits `589e934d2735` and `07f3ca9e092cb`, and the partial fix
`4497f5028675`, are ancestors of HEAD. `phy_sfp_release` is absent, so
this fix is not already applied.

**Step 6.2:** Record: [minor conflict]. `phy_sfp_probe`,
`phy_setup_ports`, and `phy_remove` match the pre-change text.
`phy_probe` in v7.3.6 still has one `out:` label (SFP release, port
cleanup, LED-trigger unregister, reset). The commit edits
`out_sfp_release` / `out_reset`, which patch 1/6 adds and this tree does
not have. A backport keeps reset and LED unregister on the local label,
and skips a second SFP/port teardown only when `phy_setup_ports()`
already rolled them back. Doing that second teardown anyway is safe:
`sfp_bus` is NULL and the port list is empty.

**Step 6.3:** Record: No other fix for this error-path order. `git log
--grep` on `phy_device.c` does not contain “unregister SFP upstream”.
`4497f5028675` fixed remove only.

## Phase 7: Subsystem

**Step 7.1:** Record: [phylib, drivers/net/phy] [IMPORTANT]. It sits on
every MDIO PHY probe. The buggy window is only PHYs that are not genphy-
driven and that have an SFP fwnode.

**Step 7.2:** Record: The file is actively changing (phy_port, generic
SFP, probe-failure cleanup through mid-2026). The bad order has been in-
tree since the January 2026 phy_port work and was only partly fixed in
June 2026.

## Phase 8: Impact and risk

**Step 8.1:** Record: [driver-specific]. Systems with a PHY-driven SFP
cage (the Marvell and Qualcomm drivers above). Not every network user.

**Step 8.2:** Record: Trigger is probe or rebind failure after the
upstream is registered: allocation failure, or `-EBUSY` because port
slots are already full, overlapping an SFP timeout or presence IRQ. Not
the success path. Not a typical unprivileged syscall. A bound SFP module
makes the callback side realistic, because `sfp_attach()` runs the state
machine and arms timers before `sfp_bus_add_upstream()` returns.

**Step 8.3:** Record: [use-after-free of `struct phy_port` or list
corruption in `phy_get_sfp_port()`] [HIGH]. Failure mode is an oops
during PHY probe, which drops the interface and can take down boot-time
networking. Not a demonstrated privilege escalation.

**Step 8.4:** Record: [benefit high for the affected devices, because it
is a kernel UAF and the remove path was already judged worth fixing]
[risk low: one file, error and remove unwind, no new userspace ABI]. The
`phy_probe` context adjustment is mechanical. Ratio favors inclusion.

## Phase 9: Synthesis

**Step 9.1:** For: the race is real in this tree; callbacks and cleanup
do not share RTNL; `4497f5028675` already documented that SFP callbacks
use these ports and fixed only `phy_remove()`; the original patch has
`Fixes: 589e934d2735`, which is in v7.3.6; Andrew Lunn and Maxime
Chevallier reviewed it; the change is small and does not alter the
success path. Against: no crash report; the trigger is a failed probe
rather than every boot; the `phy_probe` hunk does not apply until labels
from series patch 1/6 exist or are adapted; the series was merged to
net-next rather than the fixes tree; lore stable search was blocked
(403). Unresolved: whether anyone asked stable to reject it. That does
not change the code in this tree.

**Step 9.2:**
1. Obviously correct and tested? PASS. Same order as the in-tree remove
   fix; two subsystem reviewers; `NULL` upstream and an empty port list
   are safe.
2. Fixes a real bug that affects users? PASS. v7.3.6 still frees ports
   before unregistering the upstream on the `phy_setup_ports()` error
   path.
3. Important? PASS. Use-after-free in PHY probe, severity HIGH.
4. Small and contained? PASS. One file, on the order of 40 lines, error
   unwind only.
5. No new features or APIs? PASS. `phy_sfp_release()` is static.
6. Can apply to this tree? PASS with a small backport. The SFP and
   remove hunks match; `phy_probe` needs the local `out:` label instead
   of `out_sfp_release` / `out_reset`.

**Step 9.3:** Record: [no exception category]. Not a device ID, quirk,
DT update, build fix, or documentation change. It qualifies as a normal
bug fix.

**Step 9.4:** Backport it to v7.3.6. The missing half of the June
ordering fix is still open here, the objects it touches exist, and a
label adjustment in `phy_probe` is enough to apply it. Skipping the
second cleanup after `phy_setup_ports()` fails must not skip
`phy_device_reset()`.

Verification:
- [Phase 1] Parsed the provided tags: Reviewed-by Andrew Lunn, Link
  msgid `20260823035600.188864-3`, SOB Xuanqiang Luo and Jakub Kicinski.
  No Fixes: or Cc: stable in the provided text.
- [Phase 2] Diff is `drivers/net/phy/phy_device.c` only: unregister on
  `phy_setup_sfp_port()` failure, add `phy_sfp_release()`, call it
  before `phy_cleanup_ports()` on the later setup error, and use it from
  `phy_probe` / `phy_remove`.
- [Phase 2] Read `sfp_bus_del_upstream()`: `if (bus)` then RTNL,
  unregister, `sfp_upstream_clear()`, unlock. NULL is safe.
- [Phase 2] Read `phy_setup_sfp_port()` / `phy_add_port()`: the port is
  linked only after `attach_*_port` succeeds; failure destroys it before
  it is on the list.
- [Phase 3] `git blame` on `phy_sfp_probe`, `phy_setup_ports`,
  `phy_probe`’s `out:`, and `phy_remove`: bug from `589e934d2735` /
  `07f3ca9e092cb`; remove-path order from `4497f5028675`; probe still
  cleans ports inside `phy_setup_ports()` before
  `sfp_bus_del_upstream()`.
- [Phase 3] `git merge-base --is-ancestor`: `589e934d2735`,
  `07f3ca9e092cb`, `4497f5028675`, `48774e87bbaa0`, `b1e780bb37c64`,
  `c8dbdc6e380e7`, and series base `746fc0787f616` are all in HEAD. `git
  grep phy_sfp_release` is empty.
- [Phase 4] `b4 mbox` retrieved the v5 thread. Subject in the mbox is
  `[PATCH net v5 2/6]`. Original body includes `Fixes: 589e934d2735`.
  Maxime Chevallier replied Reviewed-by. Patchwork bot: series applied
  to net-next as `f558204abcb9`. No stable Cc and no NAK in the mbox.
- [Phase 4] Stable lore query returned HTTP 403. UNVERIFIED: no
  confirmation of a stable-list discussion.
- [Phase 5] `git grep phy_setup_ports(`: only definition and
  `phy_probe`. SFP ops read in `phy_device.c` lines 1551–1618. Callers
  run under RTNL in `sfp.c` (`sfp_timeout`, `sfp_check_state`).
  `phy_cleanup_ports()` does not take RTNL.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Local `phy_probe` uses a
  single `out:` label, so the commit’s `goto out_sfp_release` /
  `out_reset` hunk does not match. The other three hunks match the
  current functions.
- [Phase 7] Subsystem is phylib. `max_n_ports` defaults to 1; marvell10g
  and qca807x set 2. Their `attach_mii_port` callbacks return 0, so the
  practical setup failures here are `-ENOMEM` and `-EBUSY`.
- [Phase 8] Failure mode verified as a port-list walk concurrent with
  `phy_del_port()` + `kfree()`, severity HIGH, probe-time, not a
  success-path bug.

**YES**

 drivers/net/phy/phy_device.c | 49 ++++++++++++++++++++++++++++--------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/drivers/net/phy/phy_device.c b/drivers/net/phy/phy_device.c
index f204ed1eeae4e..720d13162f433 100644
--- a/drivers/net/phy/phy_device.c
+++ b/drivers/net/phy/phy_device.c
@@ -1723,12 +1723,41 @@ static int phy_sfp_probe(struct phy_device *phydev)
 			phydev->sfp_bus = NULL;
 	}
 
-	if (!ret && phydev->sfp_bus)
+	if (!ret && phydev->sfp_bus) {
 		ret = phy_setup_sfp_port(phydev);
+		if (ret) {
+			sfp_bus_del_upstream(phydev->sfp_bus);
+			phydev->sfp_bus = NULL;
+		}
+	}
 
 	return ret;
 }
 
+/**
+ * phy_sfp_release - release resources set up by phy_sfp_probe()
+ * @phydev: the PHY device
+ *
+ * Release the SFP resources set up by a successful phy_sfp_probe(). Unregister
+ * the upstream before destroying its phy_port, so SFP upstream callbacks cannot
+ * race with port destruction.
+ */
+static void phy_sfp_release(struct phy_device *phydev)
+{
+	struct phy_port *port, *tmp;
+
+	sfp_bus_del_upstream(phydev->sfp_bus);
+	phydev->sfp_bus = NULL;
+
+	list_for_each_entry_safe(port, tmp, &phydev->ports, head) {
+		if (!port->is_sfp)
+			continue;
+
+		phy_del_port(phydev, port);
+		phy_port_destroy(port);
+	}
+}
+
 static bool phy_drv_supports_irq(const struct phy_driver *phydrv)
 {
 	return phydrv->config_intr && phydrv->handle_interrupt;
@@ -3566,13 +3595,13 @@ static int phy_setup_ports(struct phy_device *phydev)
 	if (!phydev->is_genphy_driven) {
 		ret = phy_sfp_probe(phydev);
 		if (ret)
-			goto out;
+			goto err_ports;
 	}
 
 	if (phydev->n_ports < phydev->max_n_ports) {
 		ret = phy_default_setup_single_port(phydev);
 		if (ret)
-			goto out;
+			goto err_sfp;
 	}
 
 	linkmode_zero(ports_supported);
@@ -3599,7 +3628,9 @@ static int phy_setup_ports(struct phy_device *phydev)
 
 	return 0;
 
-out:
+err_sfp:
+	phy_sfp_release(phydev);
+err_ports:
 	phy_cleanup_ports(phydev);
 	return ret;
 }
@@ -3763,7 +3794,7 @@ static int phy_probe(struct device *dev)
 
 	err = phy_setup_ports(phydev);
 	if (err)
-		goto out_sfp_release;
+		goto out_reset;
 
 	phy_advertise_supported(phydev);
 
@@ -3835,9 +3866,7 @@ static int phy_probe(struct device *dev)
 		phy_led_triggers_unregister(phydev);
 
 out_sfp_release:
-	sfp_bus_del_upstream(phydev->sfp_bus);
-	phydev->sfp_bus = NULL;
-
+	phy_sfp_release(phydev);
 	phy_cleanup_ports(phydev);
 
 out_reset:
@@ -3861,9 +3890,7 @@ static int phy_remove(struct device *dev)
 
 	phydev->state = PHY_DOWN;
 
-	sfp_bus_del_upstream(phydev->sfp_bus);
-	phydev->sfp_bus = NULL;
-
+	phy_sfp_release(phydev);
 	phy_cleanup_ports(phydev);
 
 	if (phydev->drv && phydev->drv->remove)
-- 
2.53.0

