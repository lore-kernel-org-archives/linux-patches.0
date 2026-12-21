Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874772;
	b=PR8KE67kkEHrrbSU+LEu0Ih9Q+yAy/W1So8KIun3dZs1/klvTBf0Hq4wRwHBDBPPloXM
	 jK8zDZ5Xw/duYrgQ8CucYy+4aqqwuqxwisL7yMCWDhb4DReJhw/oitHUyb8t2nEjOmVR0
	 P9s42F77p2LtbCvH1n0vS1FXh4ME62iEQX5JfrKmsWLQla2zHgmx4JDYE4tDRmoLXGWKg
	 0dkZTVnEKnXc/hl8MqlPQ9kndUZ9GEhh9PnrQXfIbyY52twbpfnQhwfOhj5mMw6UpQ1UM
	 YTOd07fHnaYMeTd57Lu/Nywv6yW994bVIWq+1BPjnFtqc3K0lVzxlgvEHJIbJcGqV9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ylUpQh7REZmwznqZbjuUhQWtJFL06ddL7Mlz4ftX4vY=;
	b=iJEMbsIqZjTHZTPQUcMeo37O34VAsxR6RfX73LKCzJLYLBL6bktYulo1xnh44yUfdAud
	 zYndpM1bPBSXIKZhIcNftiCDZ3+QSPgWtl+hUGOG1M+VSGkHtahavqeK4LNycuesGHm7b
	 GCq7iE7dAIIqEBJm3GOwau3PGpT7u8hsUMF/cvRd69fwBnoL7TYoAHA0jsVRHd3tPXRB7
	 raGQscZS9MdtfMXs53trhLwRDsrgSo6Bp2y5HNRGm57Z3JXGfaTqir0x1nTzD6iP2dHpP
	 nZR5XiQD0zQncwsFXJrS6QGrGb5jOOQ39HVcQApEEaK2qjSyVm5Ek+Du4Jp4JnyTKHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhnknNAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D240606F9EF;
	Mon, 21 Dec 2026 17:39:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhnknNAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DE591F000DD;
	Mon, 21 Dec 2026 17:39:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874772;
	bh=ylUpQh7REZmwznqZbjuUhQWtJFL06ddL7Mlz4ftX4vY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BhnknNAvROVOBXtRtWOyneXJMBi8msqVscXXm+hpmrc3ddH1CGk3c8R7nkp4Bv3m9
	 MnJOMlSHdMC6H0y28eAtuEj1qU0QUfm3NKpErLWZ7bJYQSGjozgz8O5nB550DEwe9q
	 t8jE94rLKNZ4smxUfBJbr+N95LMTnhR9ooOzl2brAGLC2MKRCb1AtgHxKLOFHzxqRW
	 Zs2MIsPB3rOVqB+m6dlW8drtper1Gr7GYT0LbX90rHl/EJYcz0NEiZueKD6PTtnHDV
	 o08uhxere5HhBOXcq6rS4HDtFUsOrHP5h4S4zUKfP9FzeZYpSSaOPf/cGntE3RcunY
	 lN+9jTsJCgOAw==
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
Subject: [PATCH AUTOSEL 7.3-6.1] net: phy: avoid double-free after LED trigger registration failure
Date: Mon, 21 Dec 2026 12:02:48 -0500
Message-ID: <20261221171316.1184659-853-sashal@kernel.org>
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

[ Upstream commit f7f619ecda5761bd48578764ef5ff9e8fd97b916 ]

phy_led_triggers_register() frees phy_led_triggers when a speed trigger
registration fails, but leaves the pointer set to the freed allocation
before clearing phy_num_led_triggers.

phy_probe() ignores the registration error. If a later probe step fails,
its error path calls phy_led_triggers_unregister(); normal teardown during
an unbind or MDIO bus removal calls the same helper from phy_remove().
In either case, the trigger count is zero, so the per-trigger unregister
loop is skipped, but the dangling pointer is still freed unconditionally.

Clear the pointer when partial registration cleanup frees the array, and
make phy_led_triggers_unregister() free the array only when its pointer is
non-NULL.

Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20260823035600.188864-7-xuanqiang.luo@linux.dev
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The double-free and the follow-on NULL dereference are both present in
this 7.3.6 tree, and the patch fixes them in place. It should be
backported.

## Phase 1: Commit message forensics

**Step 1.1:** [net: phy] [avoid] a double-free after a speed LED trigger
fails to register.

**Step 1.2:** Tags in the submitted patch (the prepared commit text
dropped `Fixes:`):
- `Fixes: b7f0ee992adf ("net: phy: leds: fix memory leak")`
- `Signed-off-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>`
- `Signed-off-by: Jakub Kicinski <kuba@kernel.org>` (maintainer apply)
- `Link: https://patch.msgid.link/20260823035600.188864-7-
  xuanqiang.luo@linux.dev`
- Subject on the list: `[PATCH net v5 6/6]`
- No `Reported-by:`, `Tested-by:`, `Cc: stable`, or `Reviewed-by:` on
  this patch. Andrew Lunn and Maxime Chevallier reviewed other patches
  in the same series.

**Step 1.3:** `phy_led_triggers_register()` `kfree()`s the speed-trigger
array on a partial failure and then clears `phy_num_led_triggers`, but
leaves `phy->phy_led_triggers` pointing at the freed block.
`phy_probe()` ignores that error. A later probe failure and normal
unbind both call `phy_led_triggers_unregister()`, which skips the per-
trigger loop because the count is 0 and then `kfree()`s the dangling
pointer. Failure mode is a double-free. No version range is stated. Root
cause is the missing NULL store after the error-path free, introduced
when the memory-leak fix switched these allocations from `devm_*` to
plain `kzalloc`/`kfree`.

**Step 1.4:** This is an explicit bug fix, not a cleanup disguised as
one.

## Phase 2: Diff analysis

**Step 2.1:** `drivers/net/phy/phy_led_triggers.c` only. About +7/−4.
Functions: `phy_led_triggers_register()`,
`phy_led_triggers_unregister()`. Single-file surgical fix.

**Step 2.2:**
- Error path `out_unreg`: after `kfree(phy->phy_led_triggers)`, the
  pointer is now set to NULL before `phy_num_led_triggers` is cleared.
- `phy_led_triggers_unregister()`: the unregister loop and `kfree()` run
  only when `phy->phy_led_triggers` is non-NULL. The success path is
  unchanged: a live array is still walked and freed, then the pointer is
  cleared. The link trigger is still guarded by its own NULL check.

**Step 2.3:** Double-free, plus a NULL dereference that the same guard
closes.

Verified in this tree:
- `out_unreg` frees the array and does not clear the pointer
  (`drivers/net/phy/phy_led_triggers.c`).
- `phy_probe()` ignores the return value and, on any later error, calls
  `phy_led_triggers_unregister()`. `phy_remove()` always does the same
  for non-SFP PHYs.
- `phy_led_triggers_unregister()` does not clear `phy_num_led_triggers`.
  After a successful unregister the count stays at N and the pointer is
  NULL.
- The next `phy_probe()` that fails before `phy_led_triggers_register()`
  takes the same `out` path. The loop then evaluates
  `&phy->phy_led_triggers[0]` with a NULL base. `trigger` is the first
  member of `struct phy_led_trigger`, so `led_trigger_unregister()`
  immediately touches `trig->next_trig` and oopses.
- `led_trigger_register()` itself fails only with `-EEXIST`, so the
  double-free needs a duplicate trigger name. The NULL deref does not:
  any successful bind, unbind, and failed rebind is enough. `phy_device`
  is allocated once with `kzalloc_obj()` and is not reallocated across
  `phy_remove()`.

**Step 2.4:** Obviously correct. NULL after `kfree` makes a later
`kfree` a no-op; the pointer check also skips the stale-count loop. No
API or locking change. Regression risk is low: the normal
register/unregister path still frees a non-NULL array.

## Phase 3: Git history

**Step 3.1:** The dangling `kfree` in unregister comes from
`b7f0ee992adf6` (2025-04-22, “net: phy: leds: fix memory leak”), which
replaced `devm_kzalloc`/`devm_kfree` with `kzalloc`/`kfree` and added an
unconditional `kfree(phy->phy_led_triggers)` without clearing the count.
Clearing `phy_num_led_triggers` on registration failure is from
`8a87fca8dd587` (v4.10 era). Both are ancestors of HEAD. The file blob
in this tree is `4eb7716bb9d6c`, the same index as the patch, so the bug
is the code the patch was written against.

**Step 3.2:** `Fixes: b7f0ee992adf6` is in this tree. That commit is
what made the second free a real double-free and what left a NULL array
with a stale count. No later commit in
`drivers/net/phy/phy_led_triggers.c` addresses it. `git log
--grep='avoid double-free' -- drivers/net/phy/` is empty.

**Step 3.3:** Recent history of the file is allocation-API conversion
(`kmalloc_obj` / `kzalloc_objs`) plus `b7f0ee992adf6`. This patch is 6/6
of “net: phy: fix cleanup after probe failure”. The other five patches
change `phy_probe()` cleanup order. This one only touches
`phy_led_triggers.c` and does not depend on them. The NULL deref they
describe at the call site is already fixed inside
`phy_led_triggers_unregister()` by this patch alone.

**Step 3.4:** Xuanqiang Luo already has phylib fixes in this tree
(`dp83640`). Not the PHY maintainer. Jakub Kicinski applied the series.

**Step 3.5:** No prerequisite. The functions, the `out_unreg` label, and
`phy->phy_led_triggers` all exist here. Standalone.

## Phase 4: Mailing list

**Step 4.1:** Lore thread: https://lore.kernel.org/netdev/20260823035600
.188864-1-xuanqiang.luo@linux.dev/ (v5, 23 Aug 2026). Patch 6/6 is https
://lore.kernel.org/netdev/20260823035600.188864-7-
xuanqiang.luo@linux.dev/. The applied diff matches v5; no newer
revision. Paolo Abeni (27 Aug) asked for a PHY-maintainer ack because
the sashiko bot had flagged pre-existing issues as borderline for this
series. The series was still applied.

**Step 4.2:** To/Cc included Andrew Lunn, Heiner Kallweit, Russell King,
Maxime Chevallier, and the netdev maintainers. Andrew acked patches 3
and 4. Maxime reviewed patches 1 and 2 after the apply. This patch has
no separate `Reviewed-by`.

**Step 4.3:** No external bug tracker or syzbot report. The mechanism is
fully visible in the current callers.

**Step 4.4:** Cover letter lists patch 6 as its own item: “prevents a
double-free after partial LED trigger registration.” The other patches
are separate probe-unwind fixes.

**Step 4.5:** No stable-list discussion found. pwbot recorded the series
landing in `netdev/net-next`, not `net`:
https://git.kernel.org/netdev/net-next/c/f7f619ecda57 (31 Aug 2026).
That is why 7.3.6 does not have it. It is not a reason to reject the
patch on technical merit; the rest of the series is larger than this
fix.

Sashiko’s specific notes returned 403, so their contents are unverified.
Paolo described them as pre-existing issues, and the maintainer applied
the patch anyway.

## Phase 5: Code semantics

**Step 5.1:** `phy_led_triggers_register`,
`phy_led_triggers_unregister`.

**Step 5.2:** Only callers are in `phy_probe()` and `phy_remove()`
(`drivers/net/phy/phy_device.c`). Both are driver-core bind/unbind, not
interrupt context. `phy_probe()` calls unregister from the shared `out`
label on every error after the driver probe starts. `phy_remove()` calls
it on every non-SFP unbind.

**Step 5.3:** Register calls `phy_supported_speeds()`,
`phy_led_trigger_register()` → `led_trigger_register()`, and `kfree`.
Unregister calls `phy_led_trigger_unregister()` →
`led_trigger_unregister()` and `kfree`.

**Step 5.4:** Reachable from PHY driver bind and unbind. Userspace can
trigger that through sysfs driver bind (privileged). With
`CONFIG_LED_TRIGGER_PHY`, a successful probe of a PHY that has at least
one speed sets `phy_num_led_triggers > 0`. Unbind frees the array and
leaves the count. A later probe that fails before registration (driver
`probe` error, ability read, port setup, allocation failure)
dereferences NULL. The double-free is the narrower path:
`led_trigger_register()` returns `-EEXIST`, probe ignores it, and the
next unregister frees the pointer again.

**Step 5.5:** The link trigger is already handled correctly:
`led_link_trigger` is set to NULL after free, and unregister checks it.
The speed-trigger array is the one that was missed.
`phy_led_trigger_change_speed()` can still observe a stale
`last_triggered` after unregister; this patch does not touch that, and
that leftover is not part of this decision.

## Phase 6: This tree

**Step 6.1:** HEAD is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL = 3`,
`SUBLEVEL = 6`). The buggy `out_unreg` and unconditional `kfree` are in
`drivers/net/phy/phy_led_triggers.c`. The introducing commit
`b7f0ee992adf6` is an ancestor. The fix is not in the tree.

**Step 6.2:** Clean apply. The preimage blob is
`4eb7716bb9d6c020e396dd091f5cac33c9bda521`, identical to the patch
index.

**Step 6.3:** No other fix for this double-free or for the stale count
in unregister.

## Phase 7: Subsystem

**Step 7.1:** `drivers/net/phy/` — phylib, shared by Ethernet drivers.
Important, not core-mm. Gated by `CONFIG_LED_TRIGGER_PHY` (depends on
`LEDS_TRIGGERS`, not selected by in-tree defconfigs).

**Step 7.2:** The file is old (trigger support from 2016) with
occasional fixes. Active enough that the 2025 leak fix is what created
this bug.

## Phase 8: Impact and risk

**Step 8.1:** Config-specific. Every non-SFP PHY when
`CONFIG_LED_TRIGGER_PHY=y`. That option is how routers and boards drive
link/speed LEDs; the leak fixed by `b7f0ee992adf6` was found on a router
restart test.

**Step 8.2:** NULL deref: successful probe, unbind, then a probe that
fails before trigger registration. Double-free: speed-trigger
`led_trigger_register()` fails (`-EEXIST` only) and a later probe error
or `phy_remove()` runs. Not an unprivileged syscall bug. The NULL deref
is deterministic once that rebind fails.

**Step 8.3:** NULL dereference in `led_trigger_unregister()` is an oops.
Double-free is slab corruption. Severity high on those paths.

**Step 8.4:** Benefit is a real oops/double-free in phylib teardown.
Risk is a 7-line pointer clear in one file, success path unchanged.
Benefit outweighs risk.

## Phase 9: Synthesis

**For:** Real double-free and a reachable NULL deref after ordinary
unbind; introducing commit is in this tree; fix is tiny, local, and
applies with no dependency on the other five patches; netdev maintainer
applied it.

**Against:** Optional config; double-free needs a trigger-name
collision; NULL deref needs a failed rebind rather than every boot; no
`Tested-by` on this patch; the series went to net-next rather than net;
sashiko comments were not readable.

**Stable rules:**
1. Obviously correct and tested? **PASS** — the pointer invariant is
   locally checkable; applied by the net maintainer. No separate
   `Tested-by`.
2. Fixes a real bug that affects users? **PASS** — confirmed in
   `phy_probe` / `phy_remove` / `phy_led_triggers_unregister`.
3. Important issue? **PASS** — oops and double-free.
4. Small and contained? **PASS** — one file, +7/−4.
5. No new features or APIs? **PASS**.
6. Applies to this tree? **PASS** — identical blob, bug present, fix
   absent.

**Exception category:** none. It qualifies as a normal memory-safety
fix.

Verification:
- [Phase 1] Parsed the lore copy of v5 6/6: `Fixes: b7f0ee992adf`, no
  `Reported-by` / `Cc: stable` / `Reviewed-by` on this patch.
- [Phase 2] Read `phy_led_triggers_register()` /
  `phy_led_triggers_unregister()` and `phy_probe()` / `phy_remove()`:
  error path `kfree`s without clearing the pointer; unregister `kfree`s
  unconditionally and does not clear `phy_num_led_triggers`.
- [Phase 2] Read `led_trigger_register()`: only failure is `-EEXIST`.
  Read `led_trigger_unregister()`: dereferences `trig->next_trig` with
  no NULL check.
- [Phase 2] `phy_device_create()` uses `kzalloc_obj()`; `phy_remove()`
  does not free or reallocate `phy_device` and does not clear the
  trigger count.
- [Phase 3] `git blame` and `git show b7f0ee992adf6`: unconditional
  `kfree` added there. `git merge-base --is-ancestor` confirms
  `b7f0ee992adf6` and `8a87fca8dd587` are in HEAD. `git log
  --grep='avoid double-free' -- drivers/net/phy/` found nothing.
- [Phase 3] `git rev-parse HEAD:drivers/net/phy/phy_led_triggers.c` =
  `4eb7716bb9d6c020e396dd091f5cac33c9bda521`, matching the patch.
- [Phase 4] Fetched the v5 cover letter and patch 6 raw mail. Series
  applied to net-next as `f7f619ecda57`. Paolo asked for a PHY ack;
  sashiko page returned 403.
- [Phase 5] `git grep` callers: only `phy_device.c` probe and remove.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Buggy code present, fix
  absent, clean apply.
- [Phase 8] Failure mode: NULL deref on failed rebind, double-free if
  speed-trigger registration hits `-EEXIST`.
- UNVERIFIED: sashiko bot comments (HTTP 403). Not used for the verdict.

**YES**

 drivers/net/phy/phy_led_triggers.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/net/phy/phy_led_triggers.c b/drivers/net/phy/phy_led_triggers.c
index 4eb7716bb9d6c..ff6e518395be0 100644
--- a/drivers/net/phy/phy_led_triggers.c
+++ b/drivers/net/phy/phy_led_triggers.c
@@ -126,6 +126,7 @@ int phy_led_triggers_register(struct phy_device *phy)
 	while (i--)
 		phy_led_trigger_unregister(&phy->phy_led_triggers[i]);
 	kfree(phy->phy_led_triggers);
+	phy->phy_led_triggers = NULL;
 out_unreg_link:
 	phy_led_trigger_unregister(phy->led_link_trigger);
 out_free_link:
@@ -141,10 +142,12 @@ void phy_led_triggers_unregister(struct phy_device *phy)
 {
 	int i;
 
-	for (i = 0; i < phy->phy_num_led_triggers; i++)
-		phy_led_trigger_unregister(&phy->phy_led_triggers[i]);
-	kfree(phy->phy_led_triggers);
-	phy->phy_led_triggers = NULL;
+	if (phy->phy_led_triggers) {
+		for (i = 0; i < phy->phy_num_led_triggers; i++)
+			phy_led_trigger_unregister(&phy->phy_led_triggers[i]);
+		kfree(phy->phy_led_triggers);
+		phy->phy_led_triggers = NULL;
+	}
 
 	if (phy->led_link_trigger) {
 		phy_led_trigger_unregister(phy->led_link_trigger);
-- 
2.53.0

