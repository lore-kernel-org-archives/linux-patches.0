Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875379;
	b=5kDHIuxgqX9Fbd31FIZZ+hDzIXAI9P2pXqZBUvZV+lPngd1Xw08FKmydEbbYN7+EU0s/
	 5WcEEUEheOEhpY+DP5HaKQMuxM0bkDfgqeuIVb556upFeLguciRdUa0Yh9WOqmK/gG5M3
	 BtNRiAtdzFYsNuirDeQk5VgUmKtgPoJ8WPYu4fCkaHt+5OQEJRUTbWSa1zdVuL3Jo71uz
	 hNM+fKS+CWFD1Z3U5hDy3wDAvcyJMRTDT+2aP+FEOAZSWq4pAiKlSzWf7lElBc6766o2q
	 XrEMkAI+8iftFrFN6Etsc2UZsvUEGBLaRzrf47b85N6SMHnJr4CC338Sxdx9jV8YzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jGpDBzk9QQdiOYPsjKLesOLHZ72/2G2wWLA3MHcFOCg=;
	b=2My3DplLBA0eEEUOsIwumsh4JV6yZ1ow5QQ+M8HaxFE8LHhpG66B/JngR3O0fHpA48a1
	 u0KFEhdm8BIw18JQpBgs2Qc8pnTNEm6mLF+04Yy/L65ZGO7XP5wxfadQbRR3diwodO52D
	 1P+F1vXvzA20PsGiYzVft9twGIf3FX1TZ7KRhVsEt+SnEqhJdS/Yq+zmoh+YTddAH+uKs
	 1Jl8hY3EpWv7qL6IVOpX2C5lxmy9GRTEPFvUFC8C0ywuwVDED9VZClYK5arNMeO4rt53k
	 rt4cxxb32Qn46Hf5X/C1DlyuF8PAibdSz2KnPzyTOq/oR6rn+qfMN5GI7+IgKQ1qu+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbXtfwZq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED74460D89A1;
	Mon, 21 Dec 2026 17:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BbXtfwZq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA131F000D9;
	Mon, 21 Dec 2026 17:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875378;
	bh=jGpDBzk9QQdiOYPsjKLesOLHZ72/2G2wWLA3MHcFOCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BbXtfwZqmF5xbxUJwLHuMIKnGEIo8gsXf+yrRm291RW+oObV7LVn5btD5Fiao4ybu
	 IhWcvXVm68NLZEfcWV47fflCjDUaMZBPNXFzVCEJ2gtVdAOOOjiWSWQmnDSB2KRppw
	 OHtrVSESLv5xWPg5rdDSDCm1p7KJqaNFs3wViuryfGU47CrBgGV5W1rtrkWybnnai9
	 D2XOsHy4Ml0VFZvHOiKXuHOXhjxUtkkxezPM4cDgJdOM05fU20GKfDWlbOpQ9gEBfQ
	 2hKAwDOlc7P/OQ1X3cRDYxlRBhgN6xymyzrFBAFTpPzJ0V3zHdaaZg4En2dXex5vo/
	 caWEgZ69+e7vw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ruide Cao <caoruide123@gmail.com>,
	Vega <vega@nebusec.ai>,
	Ren Wei <weir@nebusec.ai>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] wifi: mac80211: start next ROC after purging an interface
Date: Mon, 21 Dec 2026 12:08:23 -0500
Message-ID: <20261221171316.1184659-1188-sashal@kernel.org>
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

From: Ruide Cao <caoruide123@gmail.com>

[ Upstream commit 1359b631c7c8455de947b2cc44b335b0ebc84d9e ]

When an interface owning the active hardware ROC is purged, a ROC
queued for another interface can become the head of roc_list without
being started. Subsequent requests only append to the non-empty list,
so no driver work is scheduled and the entries are never freed.

Flush pending ROC start work and cancel pending completion work before
handing the remaining queue to the normal next-ROC path. This preserves
the existing software ROC handling and avoids stale workers operating
on the newly started ROC.

Reported-by: Vega <vega@nebusec.ai>
Assisted-by: LLM
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/6975ce9d8e9a153e8319d10e6e7c7be004d6df88.1787220252.git.vega.cover-letter@nebusec.ai
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: backport to 7.3.y.** The patch applies cleanly here (offset
-5). It fixes a real stall of the off-channel (ROC) queue that also
blocks all scans on the radio, and with repeated requests it lets kernel
memory grow without bound. The fix is 11 lines.

(I couldn't delete my scratch directory `/tmp/roc-thread-1359`, which
holds the two lore mboxes I fetched. A safety check blocked the `rm`
because that path was my working directory at the time. You can remove
it by hand.)

## Phase 1: Commit message

**1.1 Subject.** Subsystem `wifi: mac80211:`. The verb is "start" (start
the next ROC), which describes restoring missing scheduling. It is a bug
fix.

**1.2 Tags.**
- Reported-by: Vega <vega@nebusec.ai>
- Assisted-by: LLM
- SoBs: Ruide Cao (author), Ren Wei (submitter), Johannes Berg (mac80211
  maintainer, applied it)
- Link: patch.msgid.link/6975ce9d8e9a…
- No Fixes:, Cc: stable, Tested-by or Reviewed-by.

**1.3 Body.** Two interfaces, A and B, share one radio. A owns the
active hardware ROC and a ROC for B is queued. When A is stopped,
`ieee80211_roc_purge()` cancels and frees A's ROC but never starts B's.
B's entry is then at the head of `roc_list` and not started. Every later
request only appends to the non-empty list, so nothing is ever started
and the entries are never freed.

The cover letter adds more:
- ath10k's cancel path does not later call
  `ieee80211_remain_on_channel_expired()`, so nothing outside mac80211
  repairs the queue.
- Scans are deferred while `roc_list` is non-empty, so scanning also
  stalls.
- Repeated nl80211 ROC requests build up `struct ieee80211_roc_work`
  allocations without limit. A network-namespace administrator (`unshare
  -Urn` plus mac80211_hwsim) can exhaust host memory. The included
  reproducer reaches a `panic_on_oom` panic on 6.12.95.

**1.4 Hidden fix?** No, it is stated openly as a fix.

## Phase 2: Diff

**2.1** One file, `net/mac80211/offchannel.c`, function
`ieee80211_roc_purge()`: +10/-0 lines, small and contained.

**2.2 Hunk by hunk.**
- **Flush (new):** for hardware-ROC drivers, flush `hw_roc_start` before
  the loop. A late `ready_on_channel` for the purged ROC can then no
  longer mark the next ROC as started.
- **Flag (new):** set `start_next_roc` when a started hardware ROC is
  destroyed.
- **Restart (new):** after the loop, if no software work is needed,
  cancel `hw_roc_done` and call `ieee80211_start_next_roc()` if the list
  is non-empty.

**2.3 Mechanism.** It is a logic fix for missing state-machine progress.
The result is a hang (stalled ROC and scan queues) plus unbounded memory
growth.

**2.4 Quality.** The fix copies existing patterns in the same file:
- `ieee80211_cancel_roc()` already does `wiphy_work_cancel(hw_roc_done)`
  followed by `ieee80211_start_next_roc()`.
- `ieee80211_reconfig_roc()` already calls
  `wiphy_work_flush(hw_roc_start)` with the wiphy lock held.

Head-of-list safety:
- Started ROCs are only combined for the same sdata and channel. Purging
  that sdata therefore removes every started entry, so the new head is
  unstarted and the `WARN_ON_ONCE(roc->started)` in `start_next_roc()`
  cannot fire.
- The software-ROC path is unchanged.

Regression risk is low. One small side effect: the early flush can fire
`ready_on_channel` (or transmit the pending mgmt frame) for a ROC that
is about to be destroyed. That same ordering could already happen if the
work ran just before `do_stop()`.

## Phase 3: Git history

- **3.1 Blame:** the purge logic comes from aaa016ccd5df ("mac80211:
  rewrite remain-on-channel logic"), first in v4.5. The bug has existed
  since 2015 and is present in this tree.
- **3.2 Fixes: tag:** none. The logical origin is aaa016ccd5df, which is
  in 7.3.
- **3.3 Related commits:** 733f0fde95392 ("don't start a ROC while
  scanning", syzbot) is already in 7.3.6. The local blob e30767853c36 is
  exactly that commit's post-image. The only other difference from the
  upstream parent is the unrelated `no_sta` mgmt_tx feature. Upstream
  after the fix, the only changes to this file are mgmt-TX refactors
  (c9f648b31b4d, bd3f374d0156) that don't touch `roc_purge`. No `Fixes:
  1359b631c7c8` follow-up exists in origin/master.
- **3.4 Author:** an external security researcher (nebusec), but the
  patch was applied by maintainer Johannes Berg.
- **3.5 Dependencies:** none. `wiphy_work_flush`, `wiphy_work_cancel`
  and `ieee80211_start_next_roc` are already used in this file.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` found a single v1 ("[PATCH 1/1] mac80211: start
  next ROC after purging an interface", 2026-09-22). The applied version
  is that v1.
- **4.2** It went to linux-wireless with johannes@sipsolutions.net on
  Cc. No replies, NAKs or objections; it was applied as-is.
- **4.3** The cover letter has a C reproducer (hwsim radio plus second
  interface plus a ROC loop), trace output, and a `panic_on_oom` crash
  log on 6.12.95.
- **4.4** Standalone single patch.
- **4.5** A lore subject search found only the submission and the
  "Networking for 7.4" pull. There was no stable discussion.

## Phase 5: Code semantics

- **5.1 Function changed:** `ieee80211_roc_purge()`.
- **5.2 Callers:**
  - `ieee80211_do_stop()` in `iface.c:502` (any interface going down).
  - `__ieee80211_suspend()` in `pm.c:38`, with sdata NULL. Everything is
    purged there, so the new branch is a no-op.
- **5.3 Callees:** `ieee80211_start_next_roc()` leads to
  `drv_remain_on_channel`. Its existing error path marks the entries
  aborted and queues `hw_roc_done`, so a driver failure is handled.
- **5.4 Reachability:**
  - ROC is requested through `NL80211_CMD_REMAIN_ON_CHANNEL` / `FRAME`.
  - The interface is removed through `NL80211_CMD_DEL_INTERFACE` or by
    taking it down.
  - Both need CAP_NET_ADMIN, which a user+net namespace grants for hwsim
    radios that namespace creates.
  - In real use this means drivers with a hardware `remain_on_channel`
    op (ath10k/11k/12k, iwlwifi, mt76, rtw89 and others) running a
    P2P-device or station interface alongside another interface.
- **5.5 Scan blocking:** `ieee80211_can_scan()` returns false when
  `roc_list` is non-empty (`scan.c:629`). The scan request is parked in
  `local->scan_req`, and later scans get -EBUSY. The stall therefore
  spreads to all scanning on the radio.

## Phase 6: This tree

- **6.1** Running `git describe` gives v7.3.6. The buggy code (lines
  1069-1096) is identical to the upstream pre-image. The fix is not in
  v7.3 and first appears in v7.4-rc1.
- **6.2** `git apply --check` succeeds on all three hunks with a -5 line
  offset.
- **6.3** No other fix for this problem is present.

## Phase 7: Subsystem

The subsystem is mac80211, which is IMPORTANT tier because every softmac
Wi-Fi device uses it. The ROC code is mature and actively maintained,
with several 2026 fixes.

## Phase 8: Impact and risk

- **8.1 Who is affected:** users of hardware-ROC mac80211 drivers that
  run more than one interface (P2P, Wi-Fi Direct, DPP/GAS off-channel
  TX).
- **8.2 Trigger:** an interface goes down while it owns the active ROC
  and another interface has one queued. This is realistic, for example a
  P2P device teardown during station GAS/DPP. It can also be forced
  deliberately by a namespace admin.
- **8.3 Failure:**
  - ROC and mgmt-TX off-channel stall permanently.
  - Scans stall (deferred forever, then -EBUSY).
  - Memory grows without bound through repeated requests, and the
    reporters reached OOM.
  - Severity is HIGH: a functional hang plus a memory-exhaustion DoS.
- **8.4 Risk/benefit:** high benefit, low risk. The change is 10 lines
  and reuses patterns already in the same file.

## Phase 9: Synthesis

**Evidence for:**
- Real bug since v4.5, with a reproducer and an OOM log.
- Scans wedge on the whole radio.
- Applied by the maintainer.
- Small fix using existing patterns.
- Applies cleanly; its only relevant neighbour, 733f0fde9539, is already
  in the tree.

**Evidence against:**
- No reviewer comments on the list.
- The demonstrated OOM path uses hwsim (test driver), though the stall
  logic is driver-independent for hardware-ROC drivers.

**Unresolved:** behaviour has not been tested on real hardware in this
tree.

**Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct | PASS (mirrors `cancel_roc`/`reconfig_roc`) |
| 2 | Fixes a real bug | PASS (reproducer in the cover letter) |
| 3 | Important issue | PASS (hang plus memory-exhaustion DoS) |
| 4 | Small and contained | PASS (+10 lines, one function) |
| 5 | No new features | PASS |
| 6 | Applies to this tree | PASS (clean, offset -5) |

**Exception category:** none applies; this is a plain bug fix.

## Verification

- [Phase 1] Read the upstream commit 1359b631c7c84 on origin/master; the
  tags are as listed above.
- [Phase 2] Read `roc_purge`, `start_next_roc`, `_start_next_roc`,
  `hw_roc_start`, `hw_roc_done`, `cancel_roc`, `reconfig_roc` and
  `start_roc_work` in this tree. A new ROC appends without being started
  when the list is non-empty (`offchannel.c` around line 640-700).
- [Phase 2] Combining started ROCs is limited to the same sdata and
  channel (`_ieee80211_start_next_roc`, `coalesce_hw_started_roc`).
- [Phase 3] `git blame` traces the purge logic to aaa016ccd5df, first in
  v4.5.
- [Phase 3] `git merge-base`: 733f0fde95392 is in HEAD; the fix is not
  in v7.3 and is in v7.4-rc1/rc2.
- [Phase 3] The local file differs from the upstream parent only in the
  `no_sta` mgmt_tx code. No upstream follow-up fix exists.
- [Phase 4] `b4 dig -a`: single v1. Thread and cover letter fetched with
  `lei`: no replies; reproducer and crash log present.
- [Phase 4] lore subject search: no stable-list discussion.
- [Phase 5] `git grep`: the callers are `iface.c:502` (`do_stop`) and
  `pm.c:38` (suspend). `ieee80211_can_scan()` blocks scans on a non-
  empty `roc_list` (`scan.c:629`, `scan.c:753`).
- [Phase 6] `git apply --check`: clean, offset -5.
- UNVERIFIED: no kernel build or runtime test in this tree (the helpers
  it calls are already used in the same file). The real-hardware trigger
  (for example ath10k) rests on the cover letter's claim.

**YES**

 net/mac80211/offchannel.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/mac80211/offchannel.c b/net/mac80211/offchannel.c
index e30767853c361..36210e07cf494 100644
--- a/net/mac80211/offchannel.c
+++ b/net/mac80211/offchannel.c
@@ -1070,10 +1070,14 @@ void ieee80211_roc_purge(struct ieee80211_local *local,
 			 struct ieee80211_sub_if_data *sdata)
 {
 	struct ieee80211_roc_work *roc, *tmp;
+	bool start_next_roc = false;
 	bool work_to_do = false;
 
 	lockdep_assert_wiphy(local->hw.wiphy);
 
+	if (local->ops->remain_on_channel)
+		wiphy_work_flush(local->hw.wiphy, &local->hw_roc_start);
+
 	list_for_each_entry_safe(roc, tmp, &local->roc_list, list) {
 		if (sdata && roc->sdata != sdata)
 			continue;
@@ -1083,6 +1087,7 @@ void ieee80211_roc_purge(struct ieee80211_local *local,
 				/* can race, so ignore return value */
 				drv_cancel_remain_on_channel(local, roc->sdata);
 				ieee80211_roc_notify_destroy(roc);
+				start_next_roc = true;
 			} else {
 				roc->abort = true;
 				work_to_do = true;
@@ -1093,4 +1098,9 @@ void ieee80211_roc_purge(struct ieee80211_local *local,
 	}
 	if (work_to_do)
 		__ieee80211_roc_work(local);
+	else if (start_next_roc) {
+		wiphy_work_cancel(local->hw.wiphy, &local->hw_roc_done);
+		if (!list_empty(&local->roc_list))
+			ieee80211_start_next_roc(local);
+	}
 }
-- 
2.53.0

