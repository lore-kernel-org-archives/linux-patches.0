Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873411;
	b=Q0n2j3bLrEeIy7flTrZKRsQ7LsHp+GaDyqZ4dxGIVGFuW78u4/wn0toGWiO1/V6oyTNk
	 TAXb74mOzRW/kOG66HfoFpk+PiNreSFeo6WUS4lcC2wQhm+aq8/fLEdy63PfLRdsX3W1U
	 TNiXlExRP74bVU025bq+y8f3oelcGiosJPP6dLMUKCHdWhV23nyTmgdtV2cVURn1I3wMx
	 hX7vW6C6MfOGsW+Y/YINBCRsv4xT061nylMrT9nmxsaI/c7sk40FLv+j3nW2MTvHA11D2
	 sgIrlC9ELeB+OD10NeJqe/U3+4nLgjYJlpxo/ffVRAEMVEu08+ivXuV3iKUIAd+AlsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873411;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=LbhaXQL1laIYfJDos1L8R31bdWtqH4pSP5YDAuewRhU=;
	b=vPySDTWWb+nMJ+5PXVA6Tqck+c9ADh4X5X7tRmgVFra+95Z3g1VQPy2ropvco5d8Ci2A
	 36G1MAYq4ArYzIoBtYDKoXPCF8xR5HBtoqTHeTxA57VzQXAFQFdE+DCyfmj6E4ASo5tPg
	 rZ8C+SfvDOFivSTX1q1tn0syK4Eqn+utf0oj1RuqfUssvQbwaV19dfQ+Y8Q3STRfEdN8G
	 6WPFq+TorrIiQsuK8bEaoI7lAPWA32qEVBvHlQFZzVRSA5CTlqTWVf2xJLLePbvQf7k2v
	 ore7sKLIVSjvWzxK481AfXgpQcr9lE6NcyYokz3wf2a8/ea/Kzd9oZuY2XmmqHouerQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+h+3gbl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F4F660A5BD1;
	Mon, 21 Dec 2026 17:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+h+3gbl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5C141F000D9;
	Mon, 21 Dec 2026 17:16:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873410;
	bh=LbhaXQL1laIYfJDos1L8R31bdWtqH4pSP5YDAuewRhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F+h+3gblnt7Xggz6Z8mItoaI4RbUWj7sIzX2C8TsakNhoShezefqCH4sSlD4+eOFa
	 1TgOMYFJkP2AXUoONsXDmhVSEb4GQgJoD9ZK0rnMo5lMYlxZhWz7T/1Pd+23pk8wH7
	 GrxOTWlcunigShsG4l4irkSPIFiU1wfbf6stBHrDWf7Im163jh7MjgUfsSWKOaGFvl
	 DIcmU67nRTKEgaZRMDAc6MXRMv+veZcybwpctC8LiyYRL7PoiFBD5sbM6/L1FxOhyD
	 2vvaZQGN068PfStUTyO6mtXsVGCtWFQr3asEI3YpuzhwNuujzzfvJWPE59oY4AoJUy
	 8ptwevtkNIIIg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jamal Hadi Salim <jhs@mojatatu.com>,
	"Sashiko (gemini)" <sashiko-bot@kernel.org>,
	Victor Nogueira <victor@mojatatu.com>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	cake@lists.bufferbloat.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net/sched/sch_cake: reduce parent backlog when clearing a tin
Date: Mon, 21 Dec 2026 11:50:29 -0500
Message-ID: <20261221171316.1184659-114-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Jamal Hadi Salim <jhs@mojatatu.com>

[ Upstream commit d7010be1ba2337372ea32142951858f936c26e0d ]

The issue:
CAKE has purged unused tins on DiffServ reconfiguration since commit
83f8fd69af4f ("sch_cake: Add DiffServ handling") without propagating the
resulting backlog reduction to classful parents. The issue was noticed
while reviewing 7cbfb180945c, but predates that change.

cake_clear_tin() drops every packet from a tin with
kfree_skb_reason() but never calls qdisc_tree_reduce_backlog(), so a
CAKE qdisc under a classful parent (e.g. HTB) leaves the dropped packets
in the parent qdisc's and class's qlen/backlog accounting forever. The
normal dequeue path does reduce the parent; only the live reconfigure
purge misses it.

The fix:
Tins are cleared from cake_reset() and, on reconfigure, from
cake_configure_rates(). The qdisc core already owns the parent delta for
the reset path: qdisc_purge_queue() snapshots qlen/backlog, runs
qdisc_reset(), then reduces the tree, so propagating the reduction from
cake_clear_tin() itself would subtract the same backlog twice. Snapshot
CAKE's qlen/backlog around only the reconfiguration purge in
cake_configure_rates() and reduce the parent once afterwards, matching
the delta pattern already used by cake_enqueue().

Conditions to recreate the bug:
put CAKE (diffserv8) under an HTB class, flood DSCP-classified traffic
into a high tin so it backlogs, then change CAKE to diffserv3. The HTB
parent keeps the purged packets in its qlen and backlog; a kernel with
the fix shows the parent at the leaf's backlog (426b/5p) instead of
retaining the purged packets.

Reported-by: Sashiko (gemini) <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/patchset/20260816012109.2865223-1-ooonea@gmail.com
Link: https://lore.kernel.org/netdev/20260816012109.2865223-1-ooonea@gmail.com/
Link: https://lore.kernel.org/netdev/8733ugtry8.fsf@toke.dk/
Reviewed-by: Victor Nogueira <victor@mojatatu.com>
Acked-by: Toke Høiland-Jørgensen <toke@toke.dk>
Signed-off-by: Jamal Hadi Salim <jhs@mojatatu.com>
Link: https://patch.msgid.link/QDISC-5RTM.v3.r0.20261020053711-2@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. It's a 7-line fix for a real bug:
a classful parent's packet counts stay wrong after CAKE drops packets
during a reconfigure. Benefit is moderate, risk very low, and it applies
cleanly with no prerequisites. The one point against: the author's cover
letter calls the series "hardening for net-next (no Fixes:, no Cc:
stable)".

## Phase 1: Commit message

**1.1 Subject.** Record: [net/sched/sch_cake] ["reduce"] When CAKE
clears a tin (one of its priority queues) during a reconfigure, also
lower the parent qdisc's qlen and backlog counts.

**1.2 Tags.** Record:
- Reported-by: Sashiko (gemini), an AI review bot.
- Reviewed-by: Victor Nogueira (Mojatatu).
- Acked-by: Toke Høiland-Jørgensen, the CAKE maintainer.
- SoBs: Jamal Hadi Salim (tc maintainer, author) and Jakub Kicinski.
- Three Link: tags: sashiko, the original autorate patch thread, and
  Toke's ack.
- No Fixes: tag. The body names 83f8fd69af4f ("sch_cake: Add DiffServ
  handling") as where the bug came from.
- No Cc: stable.

**1.3 Body.** Record: `cake_clear_tin()` frees every packet in the
removed tins but never calls `qdisc_tree_reduce_backlog()`. A classful
parent such as HTB therefore keeps counting those packets in its qlen
and backlog forever. The commit gives a reproducer: CAKE in diffserv8
mode under HTB, traffic backlogged in a high tin, then switch to
diffserv3.

**1.4 Hidden fix?** Record: No disguise. This is an explicit fix for a
missing parent update, a bug pattern that has shown up in many qdiscs.

## Phase 2: Diff analysis

**2.1** Record: One file, `net/sched/sch_cake.c`, +7/-0, all in
`cake_configure_rates()`. A surgical single-function change.

**2.2** Record: Before the change, the loop that clears the unused tins
lowered CAKE's own qlen and backlog (through `cake_dequeue_one()`) but
never told the parent. After the change, the code records qlen and
backlog before the loop, computes how much was dropped, and calls
`qdisc_tree_reduce_backlog(sch, dqlen, dbacklog)` once if anything was
dropped. Only the `!rate_adjust` (reconfigure) path is affected.

**2.3** Record: A logic/accounting bug: a missing parent qlen/backlog
update and a missing `qlen_notify` call.

**2.4** Record: The fix uses the same snapshot-and-subtract pattern as
the drop loop in `cake_enqueue()`, which I checked at lines 1946-1968.
It is deliberately not placed inside `cake_clear_tin()`, because
`cake_reset()` is reached through `qdisc_purge_queue()`, which already
updates the parent (`include/net/sch_generic.h:1093`). Putting it there
would subtract the same packets twice. The new call only runs when
packets were actually dropped. Regression risk is very low.

## Phase 3: Git history

**3.1** Record: The tin-clearing logic dates from 83f8fd69af4f in v4.19,
so it is present in this tree.

**3.2** Record: There is no Fixes: tag to follow. The named origin,
83f8fd69af4f, is in this tree.

**3.3** Record: The candidate is upstream d7010be1ba233, patch 2/4 of
the v3 series "sch_cake: fixes for accounting and reconfiguration".
- Patch 1/4 (d23a16d907dc9, "serialize reconfiguration with the
  datapath") is **not** in 7.3.6. It is not a prerequisite: the two
  patches touch different hunks, and the candidate's context in
  `cake_configure_rates()` is identical here.
- Related commits already in this tree: 7cbfb180945ce and a3729e0df005a.

**3.4** Record: The author is Jamal Hadi Salim, the tc subsystem
maintainer.

**3.5** Record: There are no dependencies. `git apply --check` succeeds
on v7.3.6 with only a one-line offset.

## Phase 4: Mailing list

**4.1** Record: `b4 dig -a` shows the series went v1 (2026-10-08), v2
(10-15), v3 (10-20). The applied version is v3, merged to net-next on
2026-10-22.
- The cover letter says: "All four are hardening for net-next (no
  Fixes:, no Cc: stable): the counter wrap, the missing parent-backlog
  propagation and the reconfiguration race all predate any contract we
  could anchor a regression on."
- This is the author's own judgment against stable. It reads as "old
  bug, not a recent regression" rather than "harmless".
- There were no NAKs.

**4.2** Record: Toke (CAKE maintainer) acked it, Victor reviewed it, and
Jakub applied it.

**4.3** Record: The report came from an AI review of the earlier
autorate patch, not from a user hitting the bug in the field. The commit
includes a reproducer.

**4.4** Record: The other patches in the series (1, 3, 4) are
independent of this one.

**4.5** Record: I found no stable-specific discussion.

## Phase 5: Code semantics

**5.1** Record: The only modified function is `cake_configure_rates()`.

**5.2** Record: The `rate_adjust=false` path is reached through
`cake_reconfigure()`, which has these callers:

| Caller | Context | Effect of the fix |
|---|---|---|
| `cake_change()` | under `sch_tree_lock()` | the real trigger |
| `cake_enqueue()` autorate | under the root qdisc lock | `cake_enqueue`
already calls `qdisc_tree_reduce_backlog` here |
| `cake_init()` | queue is empty | no-op |
| `cake_config_replace()` / `cake_mq_change()` | cake_mq children |
children carry `TCQ_F_NOPARENT` (`sch_mq.c:99`), so the parent walk
stops at once; no-op |

When CAKE is the root qdisc, the walk stops at `TC_H_ROOT`, so the
change is also a no-op there.

**5.3** Record: The function calls `cake_clear_tin()`, which uses
`cake_dequeue_one()`. That helper lowers CAKE's own qlen and backlog
(lines 1985-1987) but never touches the parent.

**5.4** Record: The path is `tc qdisc change ... cake diffserv3` →
`cake_change` → `cake_reconfigure` → `cake_configure_rates`. It needs
CAP_NET_ADMIN, which is also available inside a user namespace.

What happens without the fix:
- The parent's qlen and backlog stay too high indefinitely.
- If the purge empties CAKE completely, the parent never gets
  `qlen_notify`. Its class stays on the active list with an empty child.
- With a DRR parent, `drr_dequeue()` peeks that class, gets NULL, warns
  via `qdisc_warn_nonwc`, and returns NULL. Traffic through the whole
  DRR qdisc stalls until packets arrive for that class again. I
  confirmed this at `sch_drr.c:382-386`. HFSC (`sch_hfsc.c:1642-1645`)
  stalls the same way when it picks that class.
- HTB deactivates the class lazily (`sch_htb.c:900`), so the visible
  effect there is the wrong qlen and backlog.
- Deleting the class is safe in this tree: the DRR and HFSC delete paths
  call `qdisc_purge_queue()`, which notifies the parent. So no use-
  after-free.

**5.5** Record: The `cake_enqueue` overflow path already uses the same
delta pattern. I checked that its snapshot is taken after the autorate
reconfigure, so nothing is counted twice.

## Phase 6: This tree

**6.1** Record: This is v7.3.6. The buggy code exists here, identical to
mainline before the fix.

**6.2** Record: It applies cleanly.

**6.3** Record: No other fix for this bug is in the tree. No follow-up
fixes reference d7010be1ba233 up to next-20261127.

## Phase 7: Subsystem

**7.1** Record: net/sched, a widely used qdisc (CAKE). Importance:
IMPORTANT.

**7.2** Record: The file is actively maintained, with many recent
annotation and hardening fixes.

## Phase 8: Impact and risk

**8.1** Record: Affects users of CAKE under a classful parent (HTB, DRR,
HFSC, ETS and similar).

**8.2** Record: Triggered by a live change of CAKE's diffserv mode to
fewer tins while packets sit in the removed tins. This is uncommon but
realistic, and needs net-admin rights, possibly inside a user namespace.

**8.3** Record: Severity MEDIUM. The parent's qlen and backlog stay
wrong permanently. A DRR or HFSC parent can stall traffic, with a
`qdisc_warn_nonwc` warning, until the class gets traffic again. I found
no crash or use-after-free path in this tree.

**8.4** Record: Benefit medium, risk very low (7 lines, guarded, follows
an existing pattern). The trade-off is favorable.

## Phase 9: Synthesis

**9.1 Evidence.**
- For: a real, reproducible accounting bug since v4.19, with a possible
  scheduling stall. A tiny, obviously correct fix. Acked by the CAKE
  maintainer and written by the tc maintainer. Applies cleanly with no
  dependencies.
- Against: the author explicitly labelled it net-next hardening, not
  stable. Found by AI review rather than reported by users. Rare
  trigger.
- Unresolved: I did not compile it.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS (reviewed, acked, reproducer
   given).
2. Fixes a real bug: PASS.
3. Important: PASS at moderate severity (persistent stats corruption and
   a possible stall).
4. Small and contained: PASS (+7 lines).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**9.3 Exception category.** Record: none applies.

**9.4 Decision.** Record: This is the same kind of missing-parent-update
fix that stable has taken for other qdiscs. The risk is negligible, so
the author's "net-next only" label does not outweigh a real, user-
visible fix.

## Verification
- [Phase 1] Read the full commit message of upstream d7010be1ba233 and
  its tags.
- [Phase 2] `git show d7010be1ba233`: +7 lines in
  `cake_configure_rates()` only.
- [Phase 3] `git merge-base --is-ancestor`: 83f8fd69af4f is in HEAD;
  7cbfb180945ce is in HEAD; d23a16d907dc9 is not. The candidate is in
  v7.4-rc1.
- [Phase 3] `git apply --check` of the format-patch on v7.3.6: succeeds
  (hunk offset -1).
- [Phase 3] Searched for `Fixes: d7010be1ba23` up to next-20261127:
  none. Later cake commits there are unrelated.
- [Phase 4] `b4 dig -a`: v1 → v2 → v3, applied version is v3. Read the
  v3 thread mbox: cover letter says "hardening for net-next (no Fixes:,
  no Cc: stable)"; no NAKs; Toke acked.
- [Phase 4] lei fetch of Toke's 8733ugtry8.fsf@toke.dk: a plain Acked-
  by, no comments.
- [Phase 5] `cake_dequeue_one()` lowers only CAKE's own qlen and
  backlog; `cake_reset()` is reached through `qdisc_purge_queue()`,
  which already updates the parent.
- [Phase 5] `cake_reconfigure` callers checked: `cake_change` and
  `cake_mq_change` use `sch_tree_lock`; enqueue runs under the root
  lock; mq children have `TCQ_F_NOPARENT` (`sch_mq.c:99`).
- [Phase 5] `qdisc_tree_reduce_backlog()` (`sch_api.c:793`): stops at
  `TC_H_ROOT` and `NOPARENT`, notifies the parent only when the child is
  empty.
- [Phase 5] DRR dequeue stalls on an empty active class
  (`sch_drr.c:382-386`); HFSC returns NULL (`sch_hfsc.c:1642`); HTB
  deactivates lazily (`sch_htb.c:900`); DRR and HFSC delete paths call
  `qdisc_purge_queue` (no use-after-free).
- [Phase 5] `cake_enqueue` takes its drop snapshot after the autorate
  `cake_reconfigure`, so nothing is counted twice.
- [Phase 6] `git describe`: v7.3.6; the code is identical to mainline
  before the fix.
- UNVERIFIED: did not build the patched `sch_cake.o` (I only checked
  that the types and helper exist), and did not run the reproducer.
- UNVERIFIED: whether anyone has actually hit the DRR/HFSC stall in
  practice; there are no user reports.

I left two scratch files behind: `/tmp/cake-d7010.patch` and `/tmp/cake-
dig/`.

**YES**

 net/sched/sch_cake.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/sched/sch_cake.c b/net/sched/sch_cake.c
index 05d4b2e8fefa2..c382d108ed262 100644
--- a/net/sched/sch_cake.c
+++ b/net/sched/sch_cake.c
@@ -2619,10 +2619,17 @@ static void cake_configure_rates(struct Qdisc *sch, u64 rate, bool rate_adjust)
 	}
 
 	if (!rate_adjust) {
+		u32 backlog = sch->qstats.backlog, qlen = sch->q.qlen;
+
 		for (c = qd->tin_cnt; c < CAKE_MAX_TINS; c++) {
 			cake_clear_tin(sch, c);
 			qd->tins[c].cparams.mtu_time = qd->tins[ft].cparams.mtu_time;
 		}
+
+		backlog -= sch->qstats.backlog;
+		qlen -= sch->q.qlen;
+		if (qlen)
+			qdisc_tree_reduce_backlog(sch, qlen, backlog);
 	}
 
 	qd->rate_ns   = qd->tins[ft].tin_rate_ns;
-- 
2.53.0

