Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875330;
	b=qsMsNuqoBLte9fOSztwdA33+IJcmwGTLAWwqMb4nQ7vh/ChsbRh2b6tKIcMjhsxR/mb7
	 Hpez7R8P8UIEO+2uUBd+RZZeXt4+ham0hcKKnl7UQ8f+PZ9IGdYY7ik3W7dYf23kkCp9X
	 CODX1noupG7LYDAFK5f5Xy+cANL3az5JAWWY9ZYB/Lw/yS3rSeadNvoUqcdMXq90CHXy2
	 6o0h1J9CKKi4yyNvn0oY7AThfE5/7dYzL/uqsbottRrJrhlkwUs5GSrpfxg7UQIX7uqMv
	 nVaflTisGWxvp1AHtxBQORkYfwlyAoWAcvkLESEmSg7mXMCDHyo+tkciixuwa0jLCIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=iI/3bzfrFLjHkxnUuEY7qfawLKvlEkcpl8gwxtAQ/p0=;
	b=1VLPosU6MD+LHbTq2fJwuMEM9x+iSB4EzZWj6bXMbPrRezGGnpHVZmSMLhPOe0P5CPe+
	 eRmQmqkaasZRahq55rchxc3uMc0Qj8PrFEJZIC1rcfcc6SuVZCMFsDQNVteDia/H8DrBl
	 fhSJU0w3rTN37Ki0x8qOmjbXDEaCEujxnwSpQWmZYmu0lkBUPsrGV6Rk/ByT+QJZqmKeg
	 Q4aImbQ6Hd2QMCgKIupn8dPeSntJ8g5CdrSWKwBMzqwEz++kOrxoVkY46W330NxMEte2N
	 WYF5pDWMS2ULnbupngnTKJSU1rC8f0rNNRwxtJIed7Re2z/ayJ/K++M/jieO4zms7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBBIWCdO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA2260D6C6C;
	Mon, 21 Dec 2026 17:48:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CBBIWCdO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993111F000E4;
	Mon, 21 Dec 2026 17:48:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875330;
	bh=iI/3bzfrFLjHkxnUuEY7qfawLKvlEkcpl8gwxtAQ/p0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CBBIWCdOM00wDLX2M22Kn4beOw2fMAtNylsTVrO186Kp6qE6WiLS4p7X3lSM3hA0k
	 49e0JJvs3P9GeAmJP1GGThHRZshIEJYCJUBJnmImDT2ogjlqDkRqHh4zAnsdoc8DOo
	 WUUD4+753ayeQ1b0BSAqOX8wgu2C5sVQ/GD5+waBDBFZfYmIW6XU6P+5I7TFyljvU/
	 mnWbiM1YJQ1HELn7LOJgZnDSqIOysii2+zQxp4mkXGVVBaNVTmSZxn0umIUkyyZ49q
	 kIJR0CHSuD58mtgMQijH9ru16XZchpIEKRPIL7TBuGlA0coCWfTR0DMJY+cXdkjLAW
	 yqoYYpgNwF25g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mm81x: do not drop PS filtered frames in AP mode
Date: Mon, 21 Dec 2026 12:07:55 -0500
Message-ID: <20261221171316.1184659-1160-sashal@kernel.org>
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

From: Lachlan Hodges <lachlan.hodges@morsemicro.com>

[ Upstream commit 2d59a60c748362fc9be330334ecd23b0e38372f2 ]

When the firmware reports a frame as filtered because the station has
entered power save, the AP-mode path dropped the frame and returned
"handled". In AP mode mac80211 owns the per-station power-save
re-buffering, so the frame must instead be reported with
IEEE80211_TX_STAT_TX_FILTERED and left for mac80211 to re-queue once
the station wakes.

Return false for AP interfaces so the tx-status path flags the frame as
filtered rather than silently dropping it.

Assisted-by: Claude:claude-opus-5
Link: https://patch.msgid.link/20260827054917.255584-4-lachlan.hodges@morsemicro.com
Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The AP path in this 7.3.6 tree still frees power-save-filtered frames
instead of handing them back to mac80211. That drops unicast traffic to
sleeping stations, and the fix is a self-contained change to the status
path that already knows how to report `IEEE80211_TX_STAT_TX_FILTERED`.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [wifi: mm81x] [do not drop] [PS-filtered frames in
AP mode must be returned to mac80211 rather than freed].

**Step 1.2.** Tags in the commit message:
- `Assisted-by: Claude:claude-opus-5`
- `Link: https://patch.msgid.link/20260827054917.255584-4-
  lachlan.hodges@morsemicro.com`
- `Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>`

No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, or `Cc:
stable`. The missing stable tag is expected for this review and is not a
reason to reject the change. The `Link:` msgid is patch `-4` of a series
(cover letter is `-1`).

**Step 1.3.** Record: Firmware sets `MM81X_TX_STATUS_FLAGS_PS_FILTERED`
when a station has entered power save. The AP path treats that as
“handled” and frees the skb. mac80211 is what re-buffers per-station
frames and transmits them after the station wakes, so the driver must
report `IEEE80211_TX_STAT_TX_FILTERED` instead. Symptom is silent loss
of those frames. No kernel version range is stated. Root cause, as
written by the author, is the AP branch returning “consumed” after
`ieee80211_free_txskb()`.

**Step 1.4.** Record: This is an explicit bug fix, not a cleanup
disguised as one. The subject and body both describe a wrong drop.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file,
`drivers/net/wireless/morsemicro/mm81x/skbq.c`. The hunk replaces a
4-line AP drop with a 3-line early `return false` (about +3/−4).
Function modified: `mm81x_tx_h_is_ps_filtered()`. Scope: single-function
behavior change.

**Step 2.2.** Before, an AP vif unlinked the skb, signaled EOSP, freed
it with `ieee80211_free_txskb()`, and returned true. The caller at
`__mm81x_skbq_tx_status_process()` then skipped completion. After, an AP
vif returns false. The caller pulls the Morse header and runs
`mm81x_skbq_skb_finish()` → `__skbq_data_tx_finish()` →
`mm81x_rc_sta_feedback_rates()`, which already does:

```426:434:drivers/net/wireless/morsemicro/mm81x/rc.c
        if (le32_to_cpu(tx_sts->flags) &
MM81X_TX_STATUS_FLAGS_PS_FILTERED) {
                txi->flags |= IEEE80211_TX_STAT_TX_FILTERED;

                /*
   - Clear TX CTL AMPDU flag so that this frame gets rescheduled
   - in ieee80211_handle_filtered_frame(). This flag will get set
   - again by mac80211's tx path on rescheduling.
                 */
                txi->flags &= ~IEEE80211_TX_CTL_AMPDU;
```

Station mode is unchanged: it still requeues inside the driver and
returns true. Other vif types still return false.

**Step 2.3.** Record: Logic/correctness bug. Wrong completion API for AP
power-save filtering. `ieee80211_free_txskb()` tells mac80211 the frame
is done and discarded. `IEEE80211_TX_STAT_TX_FILTERED` makes
`ieee80211_tx_status_skb()` call `ieee80211_handle_filtered_frame()`,
which queues the skb on `sta->tx_filtered[]` while the station is
asleep, or software-retries it once if the station is already awake. The
driver does not set `IEEE80211_HW_AP_LINK_PS` (`mac.c` sets
`HOST_BROADCAST_PS_BUFFERING` and `SUPPORTS_PS` only), so mac80211 owns
unicast PS buffering. Clearing `IEEE80211_TX_CTL_AMPDU` matters because
`ieee80211_handle_filtered_frame()` frees the skb if that flag is still
set.

**Step 2.4.** Record: The change is obviously correct against this
tree’s existing completion path. It does not add a lock or a new API.
Regression surface is the AP + `PS_FILTERED` path only. EOSP is still
reported from `mm81x_rc_sta_feedback_rates()` when
`IEEE80211_TX_STATUS_EOSP` is set. The header is pulled once, in the
caller, before status. The same skb is then unlinked in
`__skbq_data_tx_finish()` and given to mac80211. The next
`mm81x_skbq_skb_tx()` pushes a fresh Morse header into
`extra_tx_headroom`, so a requeued frame is not transmitted with a stale
header. If `ieee80211_find_sta()` fails, `TX_FILTERED` is never set and
the frame is completed as a normal failure; that edge still drops, which
matches today’s outcome. `sta_info_recalc_tim()` can take `tim_lock`
from the filtered-status path, but this driver has no `.set_tim`, so
that does not call back into the driver under `mq->lock`.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` attributes
`mm81x_tx_h_is_ps_filtered()` entirely to `b1906cea00b02` (“wifi: mm81x:
add mm81x Wi-Fi HaLow driver”, 2026-07-08). That commit is an ancestor
of HEAD. The bug has been present since the driver was introduced, in
the same release series as this tree (v7.3, 2026-10-18; v7.3.6,
2026-11-23).

**Step 3.2.** Record: No `Fixes:` tag. Not applicable. The introducing
commit is the driver addition above, and it is in this tree.

**Step 3.3.** Record: `git log --oneline --
drivers/net/wireless/morsemicro/mm81x/skbq.c` has only `b1906cea00b02`.
No later local change to this function. The patch is standalone. It was
sent as patch 3/8 of “wifi: mm81x: mcast and tx bw improvements”, but
the diff does not depend on the other seven patches. Patch 1/8 is
already in this tree as `bd4f561733996`, and only as `Stable-dep-of` the
separate beacon-enable fix `856fc19b2b06f`. The PS-filter change was not
part of that backport.

**Step 3.4.** Record: Lachlan Hodges is the author of the original
driver (`b1906cea00b02`) and of the beacon-move commit already in this
tree. This is the driver’s author, not an outside cleanup.

**Step 3.5.** Record: No prerequisite commit. The pre-change lines match
this tree exactly, including the `return true` drop.
`mm81x_rc_sta_feedback_rates()` and `IEEE80211_TX_STAT_TX_FILTERED`
handling already exist here. Station-mode requeue is untouched. Can
apply standalone.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 mbox` on
`20260827054917.255584-4-lachlan.hodges@morsemicro.com` saved the thread
(9 messages, all from the author, 2026-08-27). Cover letter `[PATCH
wireless-next 0/8] wifi: mm81x: mcast and tx bw improvements`. This
change is `[PATCH wireless-next 3/8]`. The thread contains the cover
plus eight patches and no replies, so there is no NAK, no review
comment, and no stable nomination in that thread. No later revision
showed up in that mbox. lore.kernel.org HTML search returned 403, so a
later v2 on a different msgid was not confirmed that way.

**Step 4.2.** Record: Recipients were not printed as a separate `b4 dig
-w` list because this commit is not in the local git history, so `b4 dig
-c <sha>` could not be used. The series was submitted to wireless-next
by the driver author. No maintainer `Acked-by` or `Reviewed-by` is
present on the patch itself. The `Link:` trailer in the commit text is
the form a maintainer adds when applying a patch; the submitted email
did not contain that trailer.

**Step 4.3.** Record: No bugzilla, syzbot, or `Reported-by` report. The
failure mode is described only by the author. A public web snippet of
`linux-yocto-dev`’s `skbq.c` shows the fixed `return false` for AP mode,
which is consistent with the patch having been applied upstream of that
tree. The exact upstream SHA was not retrieved (`git.kernel.org`
presented an Anubis challenge).

**Step 4.4.** Record: Sibling patches are multicast-after-DTIM,
`.tx_frames_pending()`, and TX bandwidth selection. None of them edit
`mm81x_tx_h_is_ps_filtered()`. This fix does not need them.

**Step 4.5.** Record: No stable-list discussion was retrieved (lore
stable search was not separately reachable; the wireless thread itself
has no stable discussion). Nothing in the local history says this fix
was rejected.

## Phase 5: Code semantic analysis

**Step 5.1.** Record: Modified function is
`mm81x_tx_h_is_ps_filtered()`. The behavior change is exercised by
`__mm81x_skbq_tx_status_process()`.

**Step 5.2.** Record: The only caller is
`__mm81x_skbq_tx_status_process()` (`skbq.c` around line 309), under
`spin_lock_bh(&mq->lock)`, from `mm81x_skbq_tx_status_process()`, from
`mm81x_skbq_dispatch_work()` on `MM81X_SKB_CHAN_TX_STATUS`. That is the
firmware TX-completion workqueue, not a syscall. It runs for every
reported TX status with `MM81X_TX_STATUS_FLAGS_PS_FILTERED`.

**Step 5.3.** Record: On the new AP path the callees are
`mm81x_skbq_pull_hdr_post_tx()`, `mm81x_skbq_skb_finish()`,
`mm81x_rc_sta_feedback_rates()` (sets `IEEE80211_TX_STAT_TX_FILTERED`,
clears `IEEE80211_TX_CTL_AMPDU`, sets `msta->tx_ps_filter_en`), and
`ieee80211_tx_status_skb()`. mac80211 then calls
`ieee80211_handle_filtered_frame()`. Later transmits hit
`mm81x_tx_h_ps_filtered_for_sta()` while `tx_ps_filter_en` is set, until
mac80211 sends `IEEE80211_TX_CTL_CLEAR_PS_FILT` (`net/mac80211/tx.c`
sets that flag when `WLAN_STA_CLEAR_PS_FILT` is set, which
`ieee80211_handle_filtered_frame()` sets). The old AP path never set
`tx_ps_filter_en`, so every further frame was submitted, filtered by
firmware, and freed.

**Step 5.4.** Record: Reachable in normal AP operation. Any unicast
frame queued to the firmware for a station that then goes to sleep is
reported `PS_FILTERED`. Interface modes are only AP and station
(`mac.c`). An unprivileged local user does not need a special syscall;
ordinary traffic to a sleeping client hits it. 802.11ah stations are
expected to sleep.

**Step 5.5.** Record: The station branch deliberately keeps driver-side
requeue. The AP branch was the odd one. The flag-setting code in `rc.c`
and the early software filter in `mm81x_tx_h_ps_filtered_for_sta()` were
already written for this contract and were unreachable for AP vifs
because the AP branch returned true first.

## Phase 6: Local tree

**Step 6.1.** Record: `git describe HEAD` is `v7.3.6`. Makefile is
`VERSION = 7`, `PATCHLEVEL = 3`, `SUBLEVEL = 6`. The buggy AP drop is
present at `skbq.c` lines 234–237. The bug dates from the driver
introduction in this same 7.3 series.

**Step 6.2.** Record: Clean apply. The removed lines match the tree with
no local edits to `skbq.c` after the driver landed.

**Step 6.3.** Record: `git log --grep` for “PS filtered” / “buffered
broadcast” / “tx_frames_pending” under
`drivers/net/wireless/morsemicro/` found nothing. No alternate fix is in
this tree.

## Phase 7: Subsystem

**Step 7.1.** Record: Subsystem is a Wi-Fi HaLow mac80211 driver
(`drivers/net/wireless/morsemicro/mm81x/`). Criticality: PERIPHERAL (one
vendor’s chipset). `MM81X_USB` and `MM81X_SDIO` are real user-selectable
drivers and select `MM81X`. Not staging.

**Step 7.2.** Record: The driver landed in July 2026 and has had a
handful of follow-up fixes in this tree (YAPS framing, beacon enable,
SDIO type bugs, timer teardown). It is new, but the PS-filter bug is
original code, not a bug introduced after this branch point.

## Phase 8: Impact and risk

**Step 8.1.** Record: Driver-specific and mode-specific. Users running
this chipset as an access point.

**Step 8.2.** Record: Trigger is firmware TX status with `PS_FILTERED`
on an AP vif. That is the normal case when an associated station is
asleep and the AP has unicast traffic for it, not a rare error path. Not
a privilege boundary.

**Step 8.3.** Record: Failure mode is silent loss of those
data/management frames. mac80211 never buffers them, so they are not
delivered when the station wakes. TCP stalls and IoT traffic to sleeping
clients fail. No oops, deadlock, or memory-safety bug was demonstrated.
Severity: HIGH for users of this AP, MEDIUM against the whole kernel (no
crash or security impact).

**Step 8.4.** Record: Benefit is restoring the mac80211 PS requeue
contract for the only AP implementation in this driver. Risk is low:
three lines, one branch, existing completion path, station mode
unchanged. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** For: real, deterministic packet loss; mechanism matches
mac80211’s filtered-frame API; the reporting code is already in this
tree; the patch is tiny and matches the file; the driver author wrote
it; it does not depend on the rest of the wireless-next series. Against:
no `Reported-by` or `Tested-by`, no review mail in the fetched thread,
niche hardware, not a crash or memory-corruption fix, and it was posted
under an “improvements” cover letter. Unresolved: the exact upstream
commit SHA, and whether a later review thread exists outside the msgid
`b4` retrieved.

**Step 9.2.** Stable-rules checklist:
1. Obviously correct and tested? PASS on correctness by reading the
   local TX-status, rate-control, and mac80211 filtered-frame paths.
   Formal `Tested-by` is absent; the author is the driver author and the
   change is small enough to verify by inspection.
2. Fixes a real bug that affects users? PASS. AP mode drops frames the
   stack is required to buffer.
3. Important issue? PASS. Not a panic, but unconditional loss of unicast
   traffic to sleeping stations on a driver that advertises AP mode.
   That is an “oh, that’s not good” functional failure, not a
   theoretical race.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. The buggy code is here and the context
   matches.

**Step 9.3.** Record: Not a device-ID, quirk-table, DT, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4.** Backport it to this 7.3.6 tree. The driver is present, the
bug is present, and the fix uses code that is already in the tree.

Verification:
- [Phase 1] Parsed subject and body; tags are Assisted-by, Link (msgid
  `20260827054917.255584-4`), Signed-off-by Lachlan Hodges. No Fixes,
  Reported-by, Tested-by, Reviewed-by, or Cc stable.
- [Phase 2] Diff is `skbq.c` `mm81x_tx_h_is_ps_filtered()`: AP branch
  stops calling `__mm81x_skbq_drop_pending_skb()` and returns false.
- [Phase 2] Caller `__mm81x_skbq_tx_status_process()` falls through to
  `mm81x_skbq_pull_hdr_post_tx()` and `mm81x_skbq_skb_finish()` when the
  helper returns false.
- [Phase 2] `mm81x_rc_sta_feedback_rates()` sets
  `IEEE80211_TX_STAT_TX_FILTERED` and clears `IEEE80211_TX_CTL_AMPDU`
  when `PS_FILTERED` is set (`rc.c` 426–434).
- [Phase 2] `net/mac80211/status.c` `ieee80211_handle_filtered_frame()`
  requeues to `sta->tx_filtered[ac]` or retries once; it frees the skb
  if `AMPDU` or `NO_PS_BUFFER` remains.
- [Phase 2] `mac.c` hardware flags include `HOST_BROADCAST_PS_BUFFERING`
  and `SUPPORTS_PS`, not `AP_LINK_PS`. Interface modes are AP and
  station only.
- [Phase 2] `mm81x_skbq_skb_tx()` `skb_push`es a new Morse header on
  each transmit, so a mac80211 requeue is safe after `skb_pull`.
- [Phase 3] `git describe HEAD` = `v7.3.6`; Makefile `7.3.6`.
- [Phase 3] `git blame -L 224,245` on `skbq.c`: all lines from
  `b1906cea00b02`. `git merge-base --is-ancestor b1906cea00b02 HEAD`
  succeeded.
- [Phase 3] `git log --oneline -- skbq.c` shows only the driver-add
  commit. No local follow-up.
- [Phase 3] `bd4f561733996` in this tree is the series’ beacon move,
  marked `Stable-dep-of` beacon-enable fix `856fc19b2b06f`, not this PS
  fix.
- [Phase 4] `b4 mbox` retrieved 9 author-only messages. This patch is
  wireless-next 3/8. No replies, NAKs, or stable nomination in that
  thread.
- [Phase 4] lore and git.kernel.org HTML fetches returned 403 / Anubis.
  Exact upstream SHA UNVERIFIED. A web snippet of linux-yocto-dev
  `skbq.c` shows the fixed AP `return false`.
- [Phase 5] Only caller of `mm81x_tx_h_is_ps_filtered` is
  `__mm81x_skbq_tx_status_process()`, reached from TX-status dispatch
  work.
- [Phase 5] `WLAN_STA_CLEAR_PS_FILT` is set in
  `ieee80211_handle_filtered_frame()` and consumed in
  `net/mac80211/tx.c` as `IEEE80211_TX_CTL_CLEAR_PS_FILT`, which
  `mm81x_tx_h_fill_info()` already clears in `tx_ps_filter_en`.
- [Phase 6] Current tree still contains the drop at `skbq.c` 234–237.
  `git log --grep` found no existing PS-filter fix under the morsemicro
  tree.
- [Phase 7] Driver is `drivers/net/wireless/morsemicro/mm81x/`, not
  staging. USB and SDIO Kconfig options select it.
- [Phase 8] Failure mode verified as `ieee80211_free_txskb()` on the AP
  PS-filtered path: frame discarded, not requeued. Severity is lost
  unicast traffic, not an oops.
- UNVERIFIED: upstream commit hash, and whether reviewers commented on a
  thread other than msgid `20260827054917.255584-4`.

**YES**

 drivers/net/wireless/morsemicro/mm81x/skbq.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/morsemicro/mm81x/skbq.c b/drivers/net/wireless/morsemicro/mm81x/skbq.c
index 25655bd56d140..3bf15e7c38d80 100644
--- a/drivers/net/wireless/morsemicro/mm81x/skbq.c
+++ b/drivers/net/wireless/morsemicro/mm81x/skbq.c
@@ -231,10 +231,9 @@ static bool mm81x_tx_h_is_ps_filtered(struct mm81x_skbq *mq,
 	WARN_ON_ONCE(!(le32_to_cpu(tx_sts->flags) &
 		       MM81X_TX_STATUS_FLAGS_PS_FILTERED));
 
-	if (vif->type == NL80211_IFTYPE_AP) {
-		__mm81x_skbq_drop_pending_skb(mq, skb);
-		return true;
-	}
+	/* mac80211 buffers frames in AP mode */
+	if (vif->type == NL80211_IFTYPE_AP)
+		return false;
 
 	if (vif->type == NL80211_IFTYPE_STATION) {
 		mm81x_skbq_insert_pending(mq, skb, tx_sts->pkt_id);
-- 
2.53.0

