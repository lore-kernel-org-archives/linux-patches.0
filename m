Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873634;
	b=Iup3QwDrIs0SZAiWN7pvBJ0iWCSna2zdBSRdR0E0q7QQMgWIBAUd0Jf7ItwnYQMxSjg3
	 +zy1Uxm6BrOzF4HB/KtoStW7N0+hOPJmkZAwI1HGmqDnYCW8aTjFJvm2oiTNjRoyDjb8M
	 8l3PUcyznRw5LpFqs813kvuR2bPi/Ba3h8wSSRUAvVhlRcbRoxc7Lfhx+agwUSeDceBMB
	 aYekO1/fFkZ7rSTaqfREBGCwkdfOk9NgYKJQKRDshSu6CmbQUwHpUMYDwOfWO8B2QTRgA
	 vPLo7rD8maiTHZUSFO30RNYq4YtTNWsfO42bP1qFs4ZQJlxj6B2qoBD5DnHEkhaKEwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=zKSUgPMDqbw8pbhsp8Nvy+iexg/jiFM9Abk1E1HH4uY=;
	b=ogyIm+LSX8vQXlNTizRUPgq6hw/Fw6CK94u1BHB6obqu/YwVWp8+mwhws9B2VzpUt1Vw
	 gfvvcVib55iqjeGh0/YkhYFuP1zfKlGdjVktckwLe1W+YluY/Ha+7CWud56BTwvnGrLCW
	 Q9zdYu63ZuYHwPbrAWgTG9owxXhK+/4I4wam793g4082xOPGT2wTzOaUHZl7tN2ec5TV7
	 QPCkjGKzAhX+REIigqiQCeuRAY8TCeCBrEET4hxQhufyA2Dg3dPBiSDt75va3Zh5wiB1f
	 UGchpOxBurdGacwUg26rovvbyDEoURy1TZrFiwI3YbdQkyq/xICIef0QLlgBgmFjaaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h9/Xd7Mq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2346F606E12A;
	Mon, 21 Dec 2026 17:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h9/Xd7Mq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABF0D1F008B3;
	Mon, 21 Dec 2026 17:20:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873634;
	bh=zKSUgPMDqbw8pbhsp8Nvy+iexg/jiFM9Abk1E1HH4uY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9/Xd7MqEb5oSLXLo0utlwNgFl8EhWghnW11vSSUFjUP3onhoUOSEZYZspjPrcjUm
	 fhHxxF9WsD2kLZOnFp9zyAjNFXddbAoGTSVPliI7kxZFTh2fTFACQ4ZJuTG4lpQExS
	 rM00peSZsJE2go24FycXICK5RUJNc8c6xh8UEea5whTF2ojX2CP6aA+G5X6cT83rBj
	 gnxa5s3ytNnSivdpgdXXFVArX7YvAAiCY8inVnyXMLNJujOdVUBMOsQrk3KmAH4ZHT
	 d9Z4lu6rCDw4kdeRmz05UxBXAd0eeO6tvEUdBmPclI221NvELk9gXjHF5sZDnU9QpZ
	 7xbFbTna2WqpA==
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
Subject: [PATCH AUTOSEL 7.3] wifi: mm81x: release buffered broadcast frames after DTIM
Date: Mon, 21 Dec 2026 11:52:32 -0500
Message-ID: <20261221171316.1184659-237-sashal@kernel.org>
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

[ Upstream commit ceebe279826fd781c4e90cc9a9c15c94c8b88765 ]

Since we set the HOST_BROADCAST_PS_BUFFERING, mac80211 handles the
buffering of broadcast frames. Make sure after each beacon we call
ieee80211_get_buffered_bc() to release buffered broadcast frames
after each DTIM beacon.

Link: https://patch.msgid.link/20260827054917.255584-3-lachlan.hodges@morsemicro.com
Signed-off-by: Lachlan Hodges <lachlan.hodges@morsemicro.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The mm81x driver in this 7.3.6 tree tells mac80211 to buffer group-
addressed frames, then never releases them after a DTIM beacon. That
black-holes ARP, DHCP, and other broadcast/multicast traffic for the
whole BSS whenever any station is in power save. The fix belongs in this
tree.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [wifi: mm81x] [release] [buffered broadcast frames after DTIM].
The verb is “release”; the subject does not say “fix”, but the body
describes a missing driver obligation.

**Step 1.2**
Record: Tags on upstream `ceebe279826fd`:
- Link: `https://patch.msgid.link/20260827054917.255584-3-
  lachlan.hodges@morsemicro.com` (patch 2/8 of the wireless-next series;
  msgid `-3` because `-1` is the cover letter)
- Signed-off-by: Lachlan Hodges `<lachlan.hodges@morsemicro.com>`
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by:, Acked-by:, or Cc:
  stable. Absence of those tags is expected for a candidate and is not a
  reason to reject it.

**Step 1.3**
Record: The driver sets `IEEE80211_HW_HOST_BROADCAST_PS_BUFFERING`, so
mac80211 queues broadcast/multicast while any peer is in power save and
only returns those frames from `ieee80211_get_buffered_bc()` after a
DTIM beacon. The beacon worker never calls that helper, so the queue is
never drained. No stack trace, no version range, no reporter. Root cause
as stated by the author: host buffering was enabled and the DTIM release
step was never implemented.

**Step 1.4**
Record: This is a real bug fix described as part of a “multicast
improvements” series. It adds the call the mac80211 API contract
requires. It is not a rename or a style cleanup.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/net/wireless/morsemicro/mm81x/mac.c`, about
+20 lines. New helper `mm81x_mac_send_buffered_bc()`. Call site added at
the end of `mm81x_mac_beacon_work()`. New cap
`MM81X_MAX_MC_FRAMES_AFTER_DTIM` (4). Scope: single-file, surgical.

**Step 2.2**
Record:
- Before: after `ieee80211_beacon_get()` and beacon enqueue, the worker
  returns.
- After: if `MM81X_STATE_DATA_QS_STOPPED` is clear, dequeue up to four
  buffered BC/MC skbs, set `IEEE80211_SKB_CB(skb)->control.vif`, and
  hand each to the existing `mm81x_mac_ops_tx()`.
- Path: AP beacon work, which runs on `system_bh_wq` from the beacon
  IRQ. Non-DTIM beacons are a no-op because
  `ieee80211_get_buffered_bc()` returns NULL unless the beacon just
  generated was a DTIM (`include/net/mac80211.h`).

**Step 2.3**
Record: Logic/correctness bug. Category is a missing mac80211 callback,
not a leak, race, or refcount bug in the usual sense. Mechanism:
`ieee80211_tx_h_multicast_ps_buf()` in `net/mac80211/tx.c` queues the
skb on `ps->bc_buf` and returns `TX_QUEUED` when the HW flag is set and
`ps->num_sta_ps` is non-zero. `AP_MAX_BC_BUFFER` is 128; past that the
oldest frame is freed. Nothing in mm81x dequeues that queue. The DTIM
TIM still advertises multicast traffic (`dtim_count == 0 &&
!skb_queue_empty(&ps->bc_buf)`), so stations wake and the frames never
go out.

**Step 2.4**
Record: The change matches every other host-buffered driver (ath9k,
hwsim, mt7603, libertas, zd1211). `control.sta` is NULL, so
`mm81x_tx_h_ps_filtered_for_sta()` returns false and does not swallow
the skb. `mm81x_skbq_skb_tx()` either queues the skb or frees it on
error. The data-queue-stopped bit is the same gate used around restart.
The cap of 4 is what upstream merged and has not revised. Regression
risk is low: same TX path and lock (`spin_lock_bh` in the skbq) the
beacon worker already uses for the beacon itself.

`git apply --check` does not apply cleanly. Hunk 2 (the helper) lands at
offset 4. Hunk 3 fails because stable later renamed
`mm81x_mac_beacon_init` to `mm81x_mac_beacon_start` and moved
`INIT_WORK` into `add_interface` (`856fc19b2b06f`). The lines that
actually change, the three lines after the beacon enqueue, still match
`mm81x_mac_beacon_work()` in this tree. That is a context fixup, not a
logic conflict.

## Phase 3: Git history

**Step 3.1**
Record: `HOST_BROADCAST_PS_BUFFERING` was set in `b1906cea00b02` (“wifi:
mm81x: add mm81x Wi-Fi HaLow driver”, author date 2026-07-08). `git
blame` of `mm81x_mac_beacon_work()` is `bd4f561733996` (move below the
TX op, no functional change). Both are ancestors of HEAD. The missing
release has been there since the driver was added.

**Step 3.2**
Record: No Fixes: tag. The buggy behavior is the original driver, not a
later commit.

**Step 3.3**
Record: On this tree, recent history of `mac.c` is the driver add, timer
teardown, the beacon-work move, beacon start/stop on
`BSS_CHANGED_BEACON_ENABLED`, and a disabled-channel check. Upstream
`wireless-next` has the fix as `ceebe279826fd`, immediately after the
beacon-work move `483e1ebc81328` (already backported here as
`bd4f561733996`). Later commits on `wireless-next` do not modify
`mm81x_mac_send_buffered_bc()` (`git blame` on that helper is still only
`ceebe279826fd`). `git merge-base --is-ancestor ceebe279826fd HEAD` is
false: the fix is not in 7.3.6.

**Step 3.4**
Record: Lachlan Hodges is the mm81x author. On this tree his commits are
the driver addition and the beacon-work move. Johannes Berg merged the
series for 7.4 as tag `mm81x-next-2026-09-24` (`2dd1382b300e2`),
described as “buffered multicast improvements”.

**Step 3.5**
Record: The helper calls `mm81x_mac_ops_tx()`, which is why patch 1/8
moved the beacon worker below that function. That move is already in
this tree, and `mm81x_mac_ops_tx()` sits directly above
`mm81x_mac_beacon_work()`. Patches 3/8 through 8/8 are not required. The
AP PS-filter drop (`mm81x_tx_h_is_ps_filtered()` frees AP frames the
firmware marks filtered) runs on TX status for a known station, not on
this submit path where `sta` is NULL. Sending group frames at primary
width (8/8) is a separate bandwidth bug that also affects multicast when
nobody is asleep. Standalone: yes, on this tree.

## Phase 4: Mailing list

**Step 4.1**
Record: `b4 dig -c 483e1ebc81328` found the series. Cover letter:
`[PATCH wireless-next 0/8] wifi: mm81x: mcast and tx bw improvements`, `
https://patch.msgid.link/20260827054917.255584-1-
lachlan.hodges@morsemicro.com`. This commit is 2/8. `b4 dig -a` shows
only v1. The saved thread has the eight patches and no replies, NAKs, or
stable nominations.

**Step 4.2**
Record: To/Cc on the series: Lachlan Hodges, Dan Callaghan, Arien Judge
(mm81x co-developers), linux-wireless. No maintainer Reviewed-by on the
commit. Johannes Berg merged it later.

**Step 4.3**
Record: No bug-report Link, no syzbot, no Bugzilla. The failure mode is
from the code and the mac80211 contract, not from a filed report.

**Step 4.4**
Record: Series list:
1. move beacon work (already in 7.3.6)
2. this commit
3. do not drop PS-filtered frames in AP mode (different path, `skbq.c`)
4. `.tx_frames_pending()`
5–7. TX width factoring / EAPOL / per-STA clamp
8. multicast at primary width

Only patch 1 is a prerequisite, and it is already present.

**Step 4.5**
Record: No stable-list discussion in the thread. Direct lore fetches
returned 403, so a separate stable@ search was not completed. Nothing in
the thread says the patch was rejected for stable.

## Phase 5: Call chain

**Step 5.1**
Record: Functions touched: new `mm81x_mac_send_buffered_bc()`, modified
`mm81x_mac_beacon_work()`.

**Step 5.2**
Record: `mm81x_mac_beacon_irq_handle()` (`mac.c`) queues `beacon_work`
on `system_bh_wq`. That handler is called from the chip IRQ in `hw.c`.
`mm81x_mac_ops_tx()` is the mac80211 `.tx` op and would also be called
by the new helper. Reachable for every beacon while an AP vif is
beaconing.

**Step 5.3**
Record: The helper calls `ieee80211_get_buffered_bc()` then
`mm81x_mac_ops_tx()` → `mm81x_tx_h_fill_info()` / `mm81x_skbq_skb_tx()`.
The skbq takes `mq->lock` with `spin_lock_bh` and either queues or
`dev_kfree_skb_any()`.

**Step 5.4**
Record: Trigger is an AP with at least one power-save station and any
group-addressed frame (ARP, DHCP, IPv6 ND, mDNS). That is the normal
HaLow deployment, not an obscure debug path. Creating the AP needs
privileges; the victims are stations on the BSS, not an unprivileged
local attacker. Not a privilege-escalation bug.

**Step 5.5**
Record: `git grep` of `drivers/net/wireless/morsemicro` shows
`HOST_BROADCAST_PS_BUFFERING` set in `mm81x_mac_config_hw()` and zero
calls to `ieee80211_get_buffered_bc()`. Sibling drivers that set the
same flag do call it after `ieee80211_beacon_get()`.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6`. Makefile is `VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`. The driver, the HW flag, and
`mm81x_mac_beacon_work()` without a buffered-BC release are all in this
checkout. `b1906cea00b02` and `bd4f561733996` are ancestors of HEAD.
`ceebe279826fd` is not.

**Step 6.2**
Record: Backport difficulty is a minor context conflict. The helper hunk
applies. The call-site hunk fails only because `mm81x_mac_beacon_init`
became `mm81x_mac_beacon_start` and lost its `INIT_WORK` line. The
insertion point, immediately after the beacon `mm81x_skbq_skb_tx()`, is
unchanged. `MM81X_STATE_DATA_QS_STOPPED`, `mm81x_mac_ops_tx()`, and
`ieee80211_get_buffered_bc()` all exist here.

**Step 6.3**
Record: `git log --grep='buffered broadcast' --
drivers/net/wireless/morsemicro/` on this history is empty. No other fix
for this bug is in the tree.

## Phase 7: Subsystem

**Step 7.1**
Record: Wi-Fi driver, Morse Micro mm81x HaLow (802.11ah), USB and SDIO,
station and AP only. Criticality: PERIPHERAL relative to the whole
kernel, IMPORTANT for users of this hardware. Not staging. Kconfig:
`MM81X_USB` / `MM81X_SDIO`.

**Step 7.2**
Record: The driver landed in this series (July 2026) and is still being
fixed (beacon enable, channel-list validation). The bug is original, not
a regression from a recent stable patch.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Anyone running an mm81x AP.

**Step 8.2**
Record: Any associated station in PS mode causes mac80211 to buffer
every subsequent broadcast and multicast frame for the BSS, not only
frames for that station. Trigger is ordinary power save, which is the
point of HaLow. Not an unprivileged local exploit.

**Step 8.3**
Record: Failure mode is silent loss of group-addressed traffic. The DTIM
tells stations to wake for multicast, then nothing is sent. After 128
buffered frames, mac80211 frees the oldest. Severity HIGH for this
device (BSS-wide ARP/DHCP/multicast failure). Not a panic, deadlock, or
memory corruption.

**Step 8.4**
Record: Benefit is high for mm81x AP users: restores the behavior the HW
flag claims. Risk is low: about 20 lines, existing TX path, upstream
since 2026-09-02 and unchanged through later mm81x work. Ratio favors
backport. The 4-frame cap can leave a backlog until the next DTIM; that
is the upstream behavior and is still strictly better than releasing
zero frames.

## Phase 9: Synthesis

**Step 9.1**
For:
- Real, user-visible protocol bug present since the driver was added in
  this tree.
- mac80211 documents that drivers setting `HOST_BROADCAST_PS_BUFFERING`
  must call `ieee80211_get_buffered_bc()` after
  `ieee80211_beacon_get()`.
- Small, and the prerequisite move of the beacon worker is already in
  7.3.6.
- Merged by the wireless maintainer and not subsequently modified or
  reverted.
- Same pattern as the other host-buffering drivers.

Against:
- No crash, CVE, or data corruption. Impact is confined to mm81x AP
  mode.
- No Tested-by and no stable nomination. The cover letter called the
  series “improvements”.
- The literal patch does not apply until the `beacon_init` context is
  updated to `beacon_start`.
- At most four group frames per DTIM, so a burst can still sit until the
  next DTIM.

Unresolved: no separate stable@ thread could be fetched (lore HTTP 403).
The patch thread itself has no discussion. That does not change the
code-level conclusion.

**Step 9.2**
1. Obviously correct and tested? PASS. It is the documented API use; it
   has lived on wireless-next unchanged. There is no explicit Tested-by.
2. Fixes a real bug that affects users? PASS. Buffered BC/MC is never
   transmitted and is eventually dropped.
3. Important? PASS. BSS-wide loss of broadcast/multicast while any
   station sleeps, including ARP and DHCP. Severity HIGH, not a crash.
4. Small and contained? PASS. One function, one call site, one driver
   file.
5. No new features or APIs? PASS. It implements a callback the driver
   already advertised.
6. Can apply to this tree? PASS with a trivial context edit. The
   functional lines match; only the following function’s name and
   `INIT_WORK` line differ.

**Step 9.3**
Record: Not a device-ID, quirk, DT, build, or documentation exception.
It qualifies as a normal bug fix.

**Step 9.4**
This tree has the bug and the prerequisite. The fix is small, matches
the mac80211 contract, and stops group-addressed frames from being stuck
and dropped on mm81x APs. The apply conflict is context from a later
rename, not a missing dependency.

## Verification

- [Phase 1] Parsed upstream `ceebe279826fd`: Link to msgid
  `20260827054917.255584-3`, SOB Lachlan Hodges only. No Fixes/Reported-
  by/Cc: stable.
- [Phase 2] Diff is +20 in `mac.c`: helper dequeues up to 4 skbs via
  `ieee80211_get_buffered_bc()` and submits them through
  `mm81x_mac_ops_tx()`.
- [Phase 2] `net/mac80211/tx.c` `ieee80211_tx_h_multicast_ps_buf()`
  queues and returns `TX_QUEUED` when `HOST_BROADCAST_PS_BUFFERING` is
  set. `AP_MAX_BC_BUFFER` is 128 (`ieee80211_i.h`).
  `ieee80211_get_buffered_bc()` returns frames only when `dtim_count ==
  0` and `dtim_bc_mc` is set.
- [Phase 2] `mm81x_tx_h_ps_filtered_for_sta()` returns false when `sta`
  is NULL. `mm81x_skbq_skb_tx()` frees the skb on failure.
- [Phase 2] `git apply --check` of `ceebe279826fd`: hunk 2 applies at
  offset 4; hunk 3 fails searching for `mm81x_mac_beacon_init`.
- [Phase 3] `git blame`: HW flag from `b1906cea00b02`; beacon worker
  body from `bd4f561733996`. Both `git merge-base --is-ancestor` of
  those SHAs against HEAD succeed. `ceebe279826fd` is not an ancestor of
  HEAD.
- [Phase 3] `wireless-next` blame of `mm81x_mac_send_buffered_bc()` is
  only `ceebe279826fd`. No later edit.
- [Phase 3] Patch 1/8 upstream `483e1ebc81328` is in this tree as
  `bd4f561733996`, and `mm81x_mac_ops_tx()` is already above the beacon
  worker.
- [Phase 4] `b4 dig -c 483e1ebc81328 -m /tmp/mm81x-thread.mbox`: series
  “mcast and tx bw improvements”, this patch is 2/8, v1 only. Thread has
  no review replies. Recipients: Hodges, Callaghan, Judge, linux-
  wireless.
- [Phase 4] Merge `2dd1382b300e2` by Johannes Berg, 2026-09-28,
  “buffered multicast improvements”.
- [Phase 5] Beacon work is queued from `mm81x_mac_beacon_irq_handle()`
  on `system_bh_wq`. `git grep` shows no `ieee80211_get_buffered_bc`
  under `drivers/net/wireless/morsemicro`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. Makefile `7.3.6`. Local
  `mm81x_mac_beacon_work()` ends at the beacon enqueue with no buffered-
  BC release. `HOST_BROADCAST_PS_BUFFERING` is set at `mac.c:2312`.
- [Phase 6] `856fc19b2b06f` renamed `mm81x_mac_beacon_init` to
  `mm81x_mac_beacon_start` and moved `INIT_WORK` to `add_interface`.
  That is why the patch context fails.
- [Phase 8] Failure mode: group frames buffered, advertised in the DTIM,
  never transmitted, then dropped at 128. Not a crash.
- UNVERIFIED: No stable@ archive page could be fetched (lore returned
  403). No evidence in the patch thread of a NAK or a stable objection.

**YES**

 drivers/net/wireless/morsemicro/mm81x/mac.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/drivers/net/wireless/morsemicro/mm81x/mac.c b/drivers/net/wireless/morsemicro/mm81x/mac.c
index 5cd55db33ca2b..9818cb2c59e6b 100644
--- a/drivers/net/wireless/morsemicro/mm81x/mac.c
+++ b/drivers/net/wireless/morsemicro/mm81x/mac.c
@@ -66,6 +66,9 @@
 /* HW restart delay time before terminating hardware IF work items */
 #define MM81X_HW_RESTART_DELAY_MS 20
 
+/* Maximum number of multicast frames to release after a DTIM beacon */
+#define MM81X_MAX_MC_FRAMES_AFTER_DTIM 4
+
 /* clang-format off */
 
 /* mm81x chips do not support 16MHz */
@@ -1291,6 +1294,20 @@ static void mm81x_mac_ops_tx(struct ieee80211_hw *hw,
 				      MM81X_SKB_CHAN_DATA);
 }
 
+static void mm81x_mac_send_buffered_bc(struct mm81x *mors,
+				       struct ieee80211_vif *vif)
+{
+	int count = MM81X_MAX_MC_FRAMES_AFTER_DTIM;
+	struct ieee80211_tx_control control = { 0 };
+	struct sk_buff *bc_frame;
+
+	while (count-- &&
+	       (bc_frame = ieee80211_get_buffered_bc(mors->hw, vif))) {
+		IEEE80211_SKB_CB(bc_frame)->control.vif = vif;
+		mm81x_mac_ops_tx(mors->hw, &control, bc_frame);
+	}
+}
+
 static void mm81x_mac_beacon_work(struct work_struct *work)
 {
 	struct mm81x_vif *mors_vif =
@@ -1322,6 +1339,9 @@ static void mm81x_mac_beacon_work(struct work_struct *work)
 	mm81x_beacon_h_fill_tx_info(mors, &tx_info, mors_vif,
 				    cfg80211_chandef_s1g_pri_width(&mors->chandef));
 	mm81x_skbq_skb_tx(mq, &beacon, &tx_info, MM81X_SKB_CHAN_BEACON);
+
+	if (!test_bit(MM81X_STATE_DATA_QS_STOPPED, &mors->state_flags))
+		mm81x_mac_send_buffered_bc(mors, vif);
 }
 
 static void mm81x_mac_beacon_start(struct mm81x_vif *mors_vif)
-- 
2.53.0

