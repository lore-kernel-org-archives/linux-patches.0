Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873229;
	b=jkjxITy7c+ymm/1Y+KeL06MZ4cFxphYk0jhbfUmLQ4Jz3YnawN/noGO0qEtXOB6vwBWA
	 sTI0nSQDmBu3vEHdOLcSReIm+Y0iyNi0ipKDINZYsU4mRaa3Tcpxtlv3QBz1YGo5Md682
	 wpxPqrAru1SGgEQpXPmi7qypGyot04UBDRouuF7qJXc/cNhBwU3iHDWnAnm1ASYDnEIBs
	 BPB7UL+0TQX+1+Gay755n3e2H8eA2tw0GzatY8EMls8wL/0QQENO3LV+v1lgMJV/9MtPz
	 D7520/WxvBNQTBPtX+8iGg66cY5WoLZh2TtRuucrK+2DsCNf4pRLYjkmJ0ej0M8DgrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pFEwEx4nj9UXG8Udz8AKKxfQrASvbREwMAoR1jEmhew=;
	b=s+NOhCpfyVvrpQ9yv0RZm0fuQk8BmJxWaqx55dXe0jYa/WUmCWUiHpjEjzqBaRL6aq5O
	 fGhBhkwXzQxvXyleDlt5AeiKIWFxjJazNlu9ASpif2FBYOA7ded+zozSbzX8wDghjGYbk
	 8lBpk0XWhhM61VnGCME5nCDMbBwfYb+MBNCjG/hiPwlmb7iXxsf2HLI8GEPvPhd0r+/Rs
	 PGvAiJI01JJtAmHHsr9p9BY4NWZO3Vsvmf8nMAdyHenp+5e1BqUYFcSGgFGHacwnWJ1Wh
	 wb9xe5k1apvG5xW1sguSJJ9WeR/uZDWHrpH7ahzXEl85/uEn0RWKGCw+nxmvDqqDIvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TCVwL7/I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D051606A31A;
	Mon, 21 Dec 2026 17:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCVwL7/I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 742C91F000DB;
	Mon, 21 Dec 2026 17:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873228;
	bh=pFEwEx4nj9UXG8Udz8AKKxfQrASvbREwMAoR1jEmhew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TCVwL7/Ij93dSkSFrFbOVNILhfaf6SWVAP8SLcWs/PD+GG3I90rD1XBiFrpg2gaQm
	 O2S8SLsuP3tWAnJ6TShO2+B1Y8TQfSbDaEDb+1p3TARJpo7r5p8z711A5Spk+zeIh5
	 2R/pbHxwhaZ3CvIku8kHGdp1sU8htyVDYbMQCoNVMA/8YhwGb94tuXrEdOu3mklExa
	 Sp0T337+3zccU68Xey1YNbY8NiYc1zVaLJMkTH0CIYGYFHP994oVz6xOcW2SBfNzNT
	 DO2k0I0X3sXhKFDp+CizcoJPSzsSQButBpr0KTNRSGJr2lXjskNd/djzlujHGnKgyy
	 DVq6dA0EhfHrA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	syzbot+ac648b0525be1feba506@syzkaller.appspotmail.com,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mac80211: fix potential ack-skb leak on error path
Date: Mon, 21 Dec 2026 11:48:53 -0500
Message-ID: <20261221171316.1184659-18-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 5cb31978dddd15e51112500000d48f02279118bb ]

In case this warning hits, which shouldn't but could at
least due to an unrelated mesh bug, an ack SKB will not
be freed correctly if present. Fix that.

Reported-by: syzbot+ac648b0525be1feba506@syzkaller.appspotmail.com
Link: https://patch.msgid.link/20260922144845.729cf61a017b.Iabf0248920a1e70c9f6f321fbf163fc10e5f0884@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "wifi: mac80211: fix potential ack-skb leak on error path" be
backported to 7.3.6?

Yes. It is a one-line, maintainer-written fix for a syzbot report that
has a C reproducer, it applies cleanly to this tree, and the risk is
close to zero. I could not trace exactly how syzbot's reproducer reaches
the changed path; the details are under Phase 5.

The tree is v7.3.6. The upstream commit is 5cb31978dddd1 and first
shipped in v7.4-rc1.

## Phase 1: Commit message
- **1.1 Subject:** subsystem `wifi: mac80211:`, verb "fix", intent: an
  ack skb leaks on the error path.
- **1.2 Tags:**
  - Reported-by: syzbot+ac648b0525be1feba506
  - Link: patch.msgid.link/20260922144845…
  - Signed-off-by: Johannes Berg (mac80211 maintainer)
  - No Fixes:, Cc: stable, Reviewed-by or Tested-by tags.
- **1.3 Body:** when the `WARN_ON(!chanctx_conf)` in
  `ieee80211_tx_skb_tid()` fires, the ack skb attached to the frame is
  not released. The author says this "shouldn't but could" happen, "at
  least due to an unrelated mesh bug".
- **1.4 Hidden fix?** No. It is an explicit leak fix.

## Phase 2: Diff
- **2.1 Scope:** net/mac80211/tx.c, +1/−1, in `ieee80211_tx_skb_tid()`
  only. Single-line surgical fix.
- **2.2 Before and after:** on the non-MLD path with no channel context,
  the skb used to be freed with `kfree_skb()`. Now it goes through
  `ieee80211_free_txskb()`. That function calls
  `ieee80211_report_used_skb(…, dropped=true)` and then
  `dev_kfree_skb_any()`. The report call removes the `status_data_idr`
  entry from `local->ack_status_frames` and handles the ack skb
  (reported as not acked). It also handles MLME_CONN_TX and
  `status_data` frames.
- **2.3 Category:** resource leak, of both an IDR entry and the cloned
  ack skb. The leftover IDR entry triggers `WARN_ONCE("Have pending ack
  frames!")` in `ieee80211_free_ack_frame()` when the hardware is freed
  (main.c:1755 here).
- **2.4 Quality:** obviously correct. `ieee80211_free_txskb()` is
  mac80211's standard way to drop a TX skb. The same caller already uses
  it on its other error path: offchannel.c:1048, after
  `ieee80211_start_roc_work()` fails. The context is safe because the
  rcu lock is already dropped and `dev_kfree_skb_any` works in any
  context. No regression risk is apparent.

## Phase 3: Git history
- **3.1 Blame:** the lines come from eef25a6679adb3 ("remove band from
  TX info in MLO", 2022). The same `WARN_ON(!chanctx_conf)` +
  `kfree_skb()` pattern already existed in the older inline version in
  ieee80211_i.h. The bug is long-standing and present here.
- **3.2 Fixes: tag:** none, so nothing to follow.
- **3.3 Related commits:** the companion fix 930336208fe2c ("mesh: don't
  send peering close in listen") was posted 8 seconds earlier for a
  different syzbot report. The two are independent. 930336208fe2c is not
  in 7.3.6 either, and this fix does not need it.
- **3.4 Author:** Johannes Berg, the mac80211 maintainer.
- **3.5 Dependencies:** none. It only uses `ieee80211_free_txskb()`,
  which already exists here.

## Phase 4: Mailing list
- **4.1** `b4 dig` found a single v1 (2026-09-22) with no replies in the
  thread, so there were no objections and no stable nomination.
- **4.2** Recipients: linux-wireless and syzbot.
- **4.3** The syzbot report (extid ac648b0525be1feba506) is titled
  "WARNING in ieee80211_free_ack_frame (2)". It has had a C reproducer
  since 2021-11 and was seen on upstream, net and net-next up to
  2026-07. The sample trace runs through the hwsim netns-exit teardown.
  The syzbot page lists 5cb31978dddd as the fix commit.
- **4.4** This is a standalone patch, not part of a series.
- **4.5** I did not search the stable list. I grepped ~/stable-
  queue/queue-7.3 for this fix and the mesh companion and found neither.

## Phase 5: Code semantics
- **5.1–5.3 Paths:** `ieee80211_tx_skb_tid()` sends every internal
  management frame through `ieee80211_tx_skb()`, from about 40 call
  sites. Only one path attaches an ack skb before calling it:
  `ieee80211_mgmt_tx()` (offchannel.c:1024–1032), reached from nl80211
  `NL80211_CMD_FRAME`. SMPS, TTLM and UHR-OMP frames carry
  `status_data`, and with this fix they also get their "dropped" status
  callback.
- **5.4 Reachability:** `ieee80211_mgmt_tx()` checks the channel context
  under the wiphy lock before it sends. I could not work out how
  syzbot's reproducer reaches the WARN with an ack skb attached (marked
  UNVERIFIED below). The syzbot page does credit this commit as the fix.
- **5.5 Similar patterns:** the same caller's ROC error path already
  uses `ieee80211_free_txskb()`.

## Phase 6: This tree
- **6.1** The buggy code is present at net/mac80211/tx.c:6654–6656. The
  function signature differs from mainline: no `sta` argument here.
- **6.2** `git apply --check` succeeds, with "Hunk #1 succeeded at 6653
  (offset 101 lines)". It applies cleanly.
- **6.3** No earlier fix for this is in the tree.

## Phase 7: Subsystem
mac80211 is an important subsystem: every softmac Wi-Fi driver uses it.
It is actively developed.

## Phase 8: Impact and risk
- **8.1 Who is affected:** mac80211 users. Triggering needs
  `CAP_NET_ADMIN`, which syzbot gets through hwsim in a user namespace.
- **8.2 Trigger:** rare, since it requires a WARN path that "shouldn't"
  fire.
- **8.3 Severity:** medium. An skb and an IDR entry leak and a WARN
  fires at teardown; with `panic_on_warn` set, that WARN becomes a
  crash.
- **8.4 Risk vs benefit:** small benefit against essentially zero risk.

## Phase 9: Synthesis
- **9.1 Evidence:**
  - For: syzbot report with a C reproducer, written by the maintainer,
    one line, uses the standard API, applies cleanly, and the bug has
    existed for a long time.
  - Against: the trigger is rare, and nobody asked for it in stable.
  - Open question: the exact reproducer path.
- **9.2 Stable rules:**

| # | Rule | Result |
|---|------|--------|
| 1 | Obviously correct and tested | PASS |
| 2 | Fixes a real bug | PASS (leak plus WARN, syzbot) |
| 3 | Important issue | PASS, marginally (medium: leak plus WARN) |
| 4 | Small and contained | PASS (1 line) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS (clean, with offset) |

- **9.3 Exception category:** none applies.

## Verification
- [Phase 1] `git show 5cb31978dddd1`: the tags are as listed above.
- [Phase 2] `ieee80211_free_txskb()` (status.c:1388) calls
  `report_used_skb()`, whose `status_data_idr` branch handles the ack
  skb, and then frees.
- [Phase 3] `git blame`: the lines come from eef25a6679adb3 (2022), and
  the same pattern exists in the older inline ieee80211_i.h version.
- [Phase 3] Mesh companion 930336208fe2c: the mesh plink frames it
  touches set NO_ACK and attach no ack skb, so it is independent of this
  fix.
- [Phase 4] `b4 dig -a`/`-w`/`-m`: single v1, one message in the thread,
  sent to linux-wireless and syzbot.
- [Phase 4] syzbot page: "WARNING in ieee80211_free_ack_frame (2)", has
  a C reproducer, and lists 5cb31978dddd as the fix commit.
- [Phase 5] grep: `ieee80211_mgmt_tx()` is the only path that attaches
  an ack skb and then calls `ieee80211_tx_skb_tid()`.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` succeeds. `git
  describe --contains`: v7.4-rc1.
- UNVERIFIED: the exact sequence by which syzbot's reproducer reaches
  the WARN with an ack skb attached.
- UNVERIFIED: whether syzbot has seen the crash stop since the fix
  landed.

**YES**

 net/mac80211/tx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index 5854979be1958..25a4050450058 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -6666,7 +6666,7 @@ void ieee80211_tx_skb_tid(struct ieee80211_sub_if_data *sdata,
 			rcu_dereference(sdata->vif.bss_conf.chanctx_conf);
 		if (WARN_ON(!chanctx_conf)) {
 			rcu_read_unlock();
-			kfree_skb(skb);
+			ieee80211_free_txskb(&sdata->local->hw, skb);
 			return;
 		}
 		band = chanctx_conf->def.chan->band;
-- 
2.53.0

