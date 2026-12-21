Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875394;
	b=G9sdi7rzUkCAZgn8QGvrYPn9l0WriVit0iPONJoAxETblKn/BGWG0n6eZJbVu5HPli0+
	 Ta/KUS3jBsUB9B88SS1lrm4uFBkScEIMyFlqJgqxWLeui0D8p+eTcQ0Q/ldO1z9Ch8iKu
	 aqxfD3G3BaApZEcNzDqq5i6jjKvTdE3D0lU1jVtL37IbSCXELhdfaoNnz6AB43ZUBjzSp
	 lcSAq/9m1juaLUMGsMsn9b5seeBt/9Lwaf52QbHEGxG5fb9+TGtSXaVAKugOfbFP0L4dN
	 mnxBR/r0gR47OftEQHNeSG+tJriYEZ5LDSsuSuBSwaf4kFXaNU3tAu7F8/iFKNQF5Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=wD0FzggB0NcSGwBgn+yHzxTx5dJMwIlTMmWS6KjleLY=;
	b=wkIXNuv7wW5yI6BeMP53yjjIA20JMTAahMkrkrDeE2oPTdvpPQQZl44RZMLCpgHUmOIY
	 nxhA+9bsxBFCSnVrHkj4bDWB6JfZ7VEv8aXX17Or2oU9JuCEfRhOLPKWhlQLIdcZRM0pY
	 dK/wPsT2sJfQ9fXJ45jWozxXShcE8T9dpYGQ5jvR70fS8spimcP4TVKKrgWt0WL8RvDNf
	 k8DWxZ36b5bgcSGLbd9kapAZpqRVz0lsRHoTm64pSUlbctM3+qJCOt0uokP7PJmHwzttO
	 zjpoD0/p0G+TXQ9qKx5eNjZ8q27fS8ab5tpv+WuLrbZmhQu1dHVoHqmjfejvoqzAZWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCIrooJI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF092608EBC3;
	Mon, 21 Dec 2026 17:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lCIrooJI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D3BF1F000D9;
	Mon, 21 Dec 2026 17:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875394;
	bh=wD0FzggB0NcSGwBgn+yHzxTx5dJMwIlTMmWS6KjleLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lCIrooJIrl8lZPH0HDBv4TG2v7mDiH84uo9kVBKraPjQqBDUEoCXba47ASk7FwXwJ
	 fN9JQtMxe1qU2XekS7ZbYIeQrgTUfMCKsHVYb03aPJopB0hJrYLIvgzMjM2R9XSS1p
	 yH48WtDcwWPaaGKZTefMJjvZG67NgDkQUvaZ/XPpmz8myh8JmG0WCqjvWWGmMw8Ozy
	 Kkzq7UrxqPoW8GhI6K7pCLkXA15bLUtsaTnB1TOfvjZ3qbld5oQhUoS07THm+/yrl3
	 ri9epYSU0iw2V1Am7Mj4xSxjAA6400TL8mcZYJmsLAFP6VoHnaNPbNnHZC0N+4s9Kr
	 gxpfofQcFwYtA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Adi Prasan <itsadi2409@gmail.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>,
	Sasha Levin <sashal@kernel.org>,
	alex.aring@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wpan@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: mac802154: fix race between slave_close() and in-flight async tx
Date: Mon, 21 Dec 2026 12:08:30 -0500
Message-ID: <20261221171316.1184659-1195-sashal@kernel.org>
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

From: Adi Prasan <itsadi2409@gmail.com>

[ Upstream commit 8f382e9fe920d612e1159b8309d14be3a675bce7 ]

netif_stop_queue() prevents new packets from being sent to the driver,
but it does not wait for a transmission that is already in progress.

drv_xmit_async() can still be running on another CPU when
mac802154_slave_close() calls drv_stop(). Stopping the queue only
prevents new transmissions; it does not synchronize with an already
running tx operation.

This was checked against mac802154_hwsim as well. hwsim_hw_xmit() is
synchronous, while hwsim_hw_stop() only sets a flag, so there is no
pending work or locking in the driver that needs to be synchronized.

The race is in the core between stopping the queue and an in-flight
tx operation. The fix therefore belongs in the common mac802154 code,
using the same handling already used by ieee802154_suspend(): hold and
synchronize the queue around ieee802154_stop_device().

Signed-off-by: Adi Prasan <itsadi2409@gmail.com>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/20261002144827.3479-1-itsadi2409@gmail.com
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The 7.3.6 tree still closes a mac802154 interface without waiting for an
in-flight transmit. This patch closes that race the same way suspend
already does, and it belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [net: mac802154] [fix] [race between
`slave_close()` and an in-flight asynchronous transmit].

**Step 1.2.** Tags in the committed patch:
- Reviewed-by: Miquel Raynal `<miquel.raynal@bootlin.com>` (mac802154
  maintainer)
- Link:
  https://lore.kernel.org/20261002144827.3479-1-itsadi2409@gmail.com
- Signed-off-by: Adi Prasan `<itsadi2409@gmail.com>`
- Signed-off-by: Stefan Schmidt `<stefan@datenfreihafen.org>` (wpan
  maintainer, applied it)
- No Fixes: tag and no Cc: stable (expected for this review)
- No Reported-by on the committed message

The v1 mail in the same thread did carry `Reported-by:
syzbot+adb0bf16414b8bb2d799@syzkaller.appspotmail.com` and a Closes:
link. v2 dropped those lines when the commit text was rewritten.

**Step 1.3.** Record: `netif_stop_queue()` only blocks new sends.
`drv_xmit_async()` can still be running, or the async operation it
started can still be in flight, when `mac802154_slave_close()` calls
`drv_stop()` through `ieee802154_stop_device()`. Symptom described in
v1, and reproduced by syzbot: `WARN_ON(current_phy->suspended)` in
`hwsim_hw_xmit()` from `packet_sendmsg`. On real hardware the same
window lets a transmit continue after `->stop()` has shut the
transceiver down. The author places the fix in common mac802154 code,
matching `ieee802154_suspend()`. hwsim itself needs no extra locking:
`hwsim_hw_xmit()` completes before it returns, and `hwsim_hw_stop()`
only sets a flag. No kernel version is named in the message.

**Step 1.4.** Record: This is an explicit race fix, not a cleanup
disguised as one.

## Phase 2: Diff analysis

**Step 2.1.** Record: `net/mac802154/iface.c` only, +5/−1. Function:
`mac802154_slave_close()`. Single-file surgical change.

**Step 2.2.** Record: Before, the last open interface did
`ieee802154_stop_device(local)` immediately after `netif_stop_queue()`.
After, that path does `ieee802154_sync_and_hold_queue()`,
`synchronize_net()`, `ieee802154_stop_device()`, then
`ieee802154_release_queue()`. This is the normal `ndo_stop` path, and
only when `open_count` drops to zero (the only time the PHY is stopped).

**Step 2.3.** Record: Synchronization race.
`ieee802154_sync_and_hold_queue()` holds the queue,
`netif_tx_disable()`s every interface (that takes the TX lock, so an in-
progress `ndo_start_xmit` finishes), and `wait_event()`s until
`ongoing_txs` is zero. `synchronize_net()` then waits for RCU packet
processing. `ieee802154_stop_device()` flushes the sync-TX workqueue,
cancels the IFS timer, and calls `drv_stop()`. The final
`ieee802154_release_queue()` drops the extra hold so the next open is
not stuck with `hold_txs > 0`. Suspend already does the same
hold/sync/stop sequence and releases the queue on resume.

**Step 2.4.** Record: The change is the existing suspend sequence plus
the release that close needs because there is no resume. It does not
change APIs or data structures. `ndo_stop` may sleep, and `wait_event` /
`synchronize_net` match that. A driver that never completes a TX can now
stall `ifdown` the same way suspend already can. `dev_deactivate_many()`
has already swapped in `noop_qdisc` before `ndo_stop`, so the
`netif_wake_queue()` inside `ieee802154_release_queue()` does not start
a new transmit. These devices do not set `NETIF_F_LLTX`
(`ieee802154_if_setup()` only sets `IFF_NOARP | IFF_BROADCAST`), so the
TX lock really does cover `ndo_start_xmit`.

## Phase 3: Git history

**Step 3.1.** Record: In v7.3.6, `mac802154_slave_close()`’s stop call
comes from `c4227c8a6246b` (2015-06-24, “mac802154: util: add
stop_device utility function”). The surrounding close path dates to
`19ec690a431d8` (2014). The helpers come from `f0feb34904735` and
`ddd9ee7cda122` (both 2022-06-10). All three are ancestors of v7.3.6.

**Step 3.2.** Record: No Fixes: tag. Not applicable. The missing
synchronization has been in `slave_close()` since the stop-device helper
was added.

**Step 3.3.** Record: On this branch, after v7.3.6,
`net/mac802154/iface.c` also has an ioctl-callback cleanup and a typo
fix. Neither is a prerequisite. The upstream commit `8f382e9fe920` is in
`origin/master` (Linux 7.4, 2026-12-20) and is not an ancestor of
v7.3.6. Later mac802154 commits on `origin/master` (`b2c0ed45f1eab`,
`f89a03c1e1db4`, and others) touch other bugs. None edits this close
sequence or reverts it. The patch is standalone, not “patch X/Y”.

**Step 3.4.** Record: Adi Prasan has this one mac802154 commit. Miquel
Raynal reviewed it; Stefan Schmidt applied it to wpan.git.

**Step 3.5.** Record: No prerequisite commit.
`ieee802154_sync_and_hold_queue()`, `synchronize_net()`,
`ieee802154_stop_device()`, and `ieee802154_release_queue()` are all in
v7.3.6 and already used by `ieee802154_suspend()` /
`ieee802154_resume()`. The upstream diff and the candidate diff are
identical.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig` found the series.
- v1 (2026-09-20): “mac802154: synchronize pending transmissions before
  stopping the hardware” —
  https://patch.msgid.link/20260920170655.608419-1-itsadi2409@gmail.com
- v2 (2026-10-02), the applied patch:
  https://patch.msgid.link/20261002144827.3479-1-itsadi2409@gmail.com

v1 cited syzbot `WARN_ON` at `mac802154_hwsim.c:266` from
`packet_sendmsg` → `__netdev_start_xmit` → `ieee802154_subif_start_xmit`
→ `drv_xmit_async`. Miquel Raynal asked for a real name, called the
comment AI-generated and asked to drop it, and said hwsim is a test
double so a hwsim-only fix might be enough. v2 dropped the comment,
explained why the race is in the core, and kept the same five-line
change. Miquel replied `Reviewed-by`. Stefan Schmidt applied it to
wpan.git on 2026-11-26 (`8f382e9fe920`). No NAK on v2. Nobody added Cc:
stable in the thread.

**Step 4.2.** Record: Recipients were Miquel Raynal, Alexander Aring,
Stefan Schmidt, `linux-wpan@vger.kernel.org`, and `linux-
kernel@vger.kernel.org`.

**Step 4.3.** Record: The bug report is the v1 syzbot mail. The live
syzkaller page and lore web pages returned 403, so the report body is
taken from the saved mbox, not from the website. One syzbot report, a
WARN_ON, reached from `packet_sendmsg`. No separate user bugzilla report
is in the thread.

**Step 4.4.** Record: Single patch, two revisions. v2 is what was
applied. No companion patches are required.

**Step 4.5.** Record: lore.kernel.org/stable returned 403. No stable
discussion was retrieved. UNVERIFIED whether anyone already asked for
this on stable.

## Phase 5: Code paths

**Step 5.1.** Record: `mac802154_slave_close()` is the only function the
diff changes. It calls `ieee802154_sync_and_hold_queue()`,
`synchronize_net()`, `ieee802154_stop_device()`,
`ieee802154_release_queue()`.

**Step 5.2.** Record: `mac802154_slave_close` is `ndo_stop` for both
`mac802154_wpan_ops` and `mac802154_monitor_ops` (`iface.c`).
`__dev_close_many()` clears `__LINK_STATE_START`, calls
`dev_deactivate_many()` (waits until the qdisc is not running), then
`ndo_stop`. Trigger is `ip link set down`, interface removal, and
`ieee802154_unregister_hw()` → `ieee802154_remove_interfaces()`.

**Step 5.3.** Record: `ieee802154_tx()` does `ieee802154_hold_queue()`,
increments `ongoing_txs`, and for async drivers calls `drv_xmit_async()`
and returns. Completion is `ieee802154_xmit_complete()` /
`ieee802154_xmit_error()`, which release the queue and decrement
`ongoing_txs`. `ieee802154_stop_device()` only flushes the sync
workqueue and cancels the IFS timer; it does not wait for async TX. That
is why suspend already calls `ieee802154_sync_and_hold_queue()` first,
and close did not.

Concrete drivers in this tree:
- `at86rf230_xmit()` stores `tx_skb` and starts an SPI async state
  machine, then returns 0. `at86rf230_stop()` forces
  `STATE_FORCE_TRX_OFF`, disables the IRQ, and sleeps the chip, with no
  wait for that chain.
- `atusb_xmit()` submits a USB control URB and returns.
- `ca8210_xmit_async()` sets `async_tx_pending` and returns.
- `hwsim_hw_xmit()` warns if `suspended` is already set, then completes
  synchronously. `hwsim_hw_stop()` sets the flag. v7.3.6 has that
  `WARN_ON` at line 266.

`at86rf230_remove()` calls `ieee802154_unregister_hw()` (which closes
the netdev) and then `ieee802154_free_hw()`. A completion that runs
after free uses the freed local/phy. Waiting for `ongoing_txs == 0`
before `drv_stop()` returns makes that completion finish first.

**Step 5.4.** Record: Reachable from userspace. `packet_sendmsg` is the
syzbot path. `ifdown` / unregister is the close path. An unprivileged
process cannot down the interface; this needs the usual netadmin
capability. The race window is real: async xmit returns while the driver
is still transmitting, and `dev_deactivate_many()` only waits for
`ndo_start_xmit` to return, not for `ongoing_txs`.

**Step 5.5.** Record: The same hole is what `ieee802154_suspend()`
already closed. No sibling function in this tree still stops the device
without that wait. `ieee802154_mlme_tx_locked()` already syncs the queue
after an async MLME send.

## Phase 6: This tree

**Step 6.1.** Record: This checkout is 7.3.6. `Makefile` has `VERSION =
7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`. `v7.3.6` is an ancestor of HEAD. v7.3.6’s
`mac802154_slave_close()` still does the unsynchronized
`ieee802154_stop_device()` call. v7.3.6’s suspend path already has the
helper sequence. The bug has been in this tree since well before 7.3; it
was not introduced after the branch point. Upstream `8f382e9fe920`
(committed 2026-11-26, three days after 7.3.6 on 2026-11-23) is in
`origin/master` and is not an ancestor of v7.3.6.

**Step 6.2.** Record: Clean apply. The hunk context in v7.3.6 matches
the patch, and the candidate diff is byte-identical to the upstream
diff. No rework.

**Step 6.3.** Record: `git log v7.3.6..HEAD -- net/mac802154/iface.c`
shows no other fix for this race. Nothing in-tree already waits for
async TX in `slave_close()`.

## Phase 7: Subsystem

**Step 7.1.** Record: `net/mac802154`, IEEE 802.15.4 MAC. Criticality:
IMPORTANT for 802.15.4 users (several in-tree radios share this core),
not universal like TCP or the page allocator. Config-specific
(`CONFIG_MAC802154` and a driver).

**Step 7.2.** Record: The subsystem is mature. The close path is from
2014/2015; queue flushing has existed since 2022. Recent history is
small bugfixes, not a new subsystem.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver- and config-specific. Users of mac802154
(at86rf230/231/233/212, atusb, ca8210, mrf24j40, mcr20a, hwsim, and
others that use async xmit).

**Step 8.2.** Record: Trigger is bringing the last interface down, or
unregistering the PHY, while an async transmit is in flight. Common for
`ip link set down` and module remove during traffic. Not an unprivileged
trigger. Syzbot hit the hwsim WARN from `packet_sendmsg` racing with
close.

**Step 8.3.** Record: Failure mode is a kernel WARN on hwsim (syzbot)
and, on async hardware, `->stop()` running while the driver’s TX is
still using `tx_skb` and the bus. `at86rf230_remove()` then frees the
hw. That is a use-after-free / hardware teardown race. Severity: HIGH.

**Step 8.4.** Record: Benefit is high for that user population
(crash/WARN and TX-after-stop on a normal admin path). Risk is low: five
lines, same sequence suspend has used since 2022, maintainer reviewed,
wpan maintainer applied, still present unchanged on Linux 7.4. Residual
edge: if a driver arms the IFS timer (`ifs_handling == true`),
`hrtimer_cancel()` inside `ieee802154_stop_device()` can skip the
timer’s `ieee802154_release_queue()`. Suspend already has that behavior;
most in-tree callers pass `ifs_handling = false` (`at86rf230`, hwsim,
atusb).

## Phase 9: Synthesis

**Step 9.1.** For: real race; syzbot WARN; async drivers stop the radio
and can free the hw while TX completion is still pending; fix matches
the existing suspend path; tiny; helpers present in 7.3.6 since 2022;
reviewed and applied by the subsystem maintainers; still upstream with
no revert; clean context in this tree.

Against: limited to 802.15.4; needs netadmin to trigger; v1 reviewer
wondered if hwsim-only was enough (withdrawn by the v2 Reviewed-by);
ifdown can wait if a driver never completes; IFS-timer hold leak is
copied from suspend.

Unresolved: stable-list discussion (lore 403) and the live syzkaller
page (not fetched). Neither changes the code evidence.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Same sequence as suspend;
   maintainer Reviewed-by; applied to wpan and present in Linux 7.4.
   Syzbot reproduced the WARN that v1 targeted. No separate Tested-by on
   v2.
2. Fixes a real bug that affects users? PASS. Close/unregister vs in-
   flight async TX, confirmed in v7.3.6 and in
   at86rf230/atusb/ca8210/hwsim.
3. Important? PASS. WARN plus TX-after-stop / completion-after-free on
   interface teardown. HIGH, not a universal core crash.
4. Small and contained? PASS. One function, +5/−1.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. Context matches v7.3.6; required helpers
   are already here.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4.** Backport it to this 7.3.6 tree. The buggy close path is
here, the helpers it uses have been here since 2022, and the patch is
the suspend-path fix applied to the one caller that was missing it.

Verification:
- [Phase 1] Parsed the committed message: Reviewed-by Miquel Raynal,
  Link to `20261002144827.3479-1`, SOB Adi Prasan and Stefan Schmidt. No
  Fixes:, no Cc: stable, no Reported-by on the committed text.
- [Phase 2] Diff is `net/mac802154/iface.c`, +5/−1 in
  `mac802154_slave_close()`: hold queue, `synchronize_net()`,
  `ieee802154_stop_device()`, `ieee802154_release_queue()`.
- [Phase 2] Read `ieee802154_sync_and_hold_queue()`,
  `ieee802154_sync_queue()`, `ieee802154_tx()`,
  `ieee802154_stop_device()`, and `ieee802154_suspend()` in this tree.
  Suspend already uses the same hold/`synchronize_net`/stop order.
- [Phase 2] `ieee802154_if_setup()` sets `IFF_NOARP | IFF_BROADCAST` and
  `tx_queue_len = 300`, not `NETIF_F_LLTX`.
- [Phase 2] `__dev_close_many()` calls `dev_deactivate_many()` before
  `ndo_stop`. `dev_deactivate_many()` installs `noop_qdisc` and waits
  while `some_qdisc_is_busy()`.
- [Phase 3] `git blame -L 298,325 v7.3.6 -- net/mac802154/iface.c`: stop
  call is `c4227c8a6246b` (2015). Helpers `ddd9ee7cda122` and
  `f0feb34904735` (2022) are ancestors of v7.3.6 (`merge-base --is-
  ancestor` exit 0).
- [Phase 3] Upstream `8f382e9fe920` is an ancestor of `origin/master`
  and not of v7.3.6 or HEAD. `git diff` of the two patch bodies is
  empty.
- [Phase 3] `git log v7.3.6..HEAD -- net/mac802154/iface.c`: no other
  fix of this race. `git log 8f382e9..origin/master -- net/mac802154`
  shows later unrelated fixes, not a revert.
- [Phase 4] `b4 dig -c e1bf584333af6` and `-a` / `-w`: v1 then v2; v2 is
  the applied patch; recipients include Miquel Raynal, Alexander Aring,
  Stefan Schmidt, linux-wpan. Mbox shows Miquel’s v1 comments and v2
  Reviewed-by, and Stefan’s “Applied to wpan/wpan.git”.
- [Phase 4] v1 mbox quotes the syzbot WARN at `hwsim_hw_xmit` from
  `packet_sendmsg`.
- [Phase 4] UNVERIFIED: lore and lore/stable HTTP returned 403, so the
  website thread and any stable-list mail were not read. The mbox from
  `b4 dig -m` was read instead.
- [Phase 5] `ndo_stop` for wpan and monitor is `mac802154_slave_close`.
  `at86rf230_xmit()` returns after `spi` async setup; `at86rf230_stop()`
  forces TRX_OFF, `disable_irq`, and sleep. `at86rf230_remove()`
  unregisters and frees the hw. v7.3.6 hwsim still has
  `WARN_ON(current_phy->suspended)` at line 266.
- [Phase 6] `Makefile` is 7.3.6. `git describe HEAD` is
  `v7.3.6-9106-gd1461b6bd0c5b`. `v7.3.6:net/mac802154/iface.c` still
  calls `ieee802154_stop_device()` with no queue sync. v7.3.6
  `ieee802154_suspend()` already has the helper sequence.
- [Phase 8] Failure mode is a WARN on hwsim and stop/free racing an
  async TX completion on real radios. Severity HIGH. Trigger is
  interface down or driver unregister during TX.

**YES**

 net/mac802154/iface.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/mac802154/iface.c b/net/mac802154/iface.c
index bdd0e8753b0ff..1db2308a37e4f 100644
--- a/net/mac802154/iface.c
+++ b/net/mac802154/iface.c
@@ -313,8 +313,12 @@ static int mac802154_slave_close(struct net_device *dev)
 
 	clear_bit(SDATA_STATE_RUNNING, &sdata->state);
 
-	if (!local->open_count)
+	if (!local->open_count) {
+		ieee802154_sync_and_hold_queue(local);
+		synchronize_net();
 		ieee802154_stop_device(local);
+		ieee802154_release_queue(local);
+	}
 
 	return 0;
 }
-- 
2.53.0

