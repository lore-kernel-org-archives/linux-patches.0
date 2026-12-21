Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874519;
	b=kfrdRGaHDdi0lJYJ3YYLTbL1AblwR1WdPGdV+jUna/FLfCSoExD4EzpCYK2/k0yp7VXb
	 hh5UTeDNAideWgPvmFw66VJ1mwZE9i9XY5n8AeKzVZQj5ozgwde3F1QyQ9lpqF3/ameTi
	 bprPGVUWyOHMnObLvSiRj5cGZqa8W6KUOl7JVTcOSNluHvaUcpEBD9XVtSsSORMhNVBLP
	 kS3djxJXoKZiRCJ20j865eJlFY364SNDOKWXzqZaZ0bOmXoUPsKmzl+nS+u3VnaHwtcxM
	 sKOxI2lDG+sMIb9EkMCQUbhIkPYzexXymPkE370RMRzXbK1jQznjkVN1f720yUAj3Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=2EGneVHQTJJlcX5IHMTSpDugUFHDg0GSu8atFrhmCF0=;
	b=bKP93ma5n/FegaIlcsI2l8meVaKWmJM4mgl4TclLAG+VsFC9vf87IlplQLp90tP3vGsW
	 H3gsczJ5W53BzQhrc9FIERt/+gYfcCrhX4I3NHAIXWiTOHx7PkbBcqbSHXlPuZ4YSTJ7a
	 KcXZkvdq7984OLHMMNPeWlMZLnll4QyzZtxHwhfrymM2hViKum7+gkyMokNkiLniHo70P
	 ERLPxcffwKJvv7gN+6JuMUMEKyF1RcB6/NTX1whQHnP4Ew+OtP5rE/Dh1fHD1rFCOcDo+
	 06kLlbNX9+Gebk1QJuPBPJqBZMiDPwoU4MzY50OIIxJ8gbUBT3g/6jxAURr1f9N68vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBT29cbe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC2C960AB5D8;
	Mon, 21 Dec 2026 17:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBT29cbe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375231F000D9;
	Mon, 21 Dec 2026 17:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874519;
	bh=2EGneVHQTJJlcX5IHMTSpDugUFHDg0GSu8atFrhmCF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bBT29cbeUH4R2auutb4HV73p0v5sGTf7h8ngvvJUt/CKqGe9rzetFR9EWd54CeSSC
	 cHOqg9sTSfD9q2WoUuruEzfLEgtGEmLdERiyy/qDcBqEJhGSt9FR/A4pbai9e1/Ddx
	 nHKt5mz/BJsd/+6PvpyweoHgFTOa3SQ87PXAsNpTIQ0hqaD4Cq4VSiFndoYoKp5s2K
	 9tsRlqRW5JyElLoqRYjrVYDl9dibvignLd1++CGxcXJr855sroORJ6KEAgvW+/lGyf
	 H+9pPQvIxIETHA4YD6SXY7gGi78hY0bRZU5pNo4zaLtbVU0crX/frAyXg1J6mFAxB6
	 TnRnxTdOVZPow==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sven Eckelmann <sven@narfation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	mareklindner@neomailbox.ch,
	sw@simonwunderlich.de,
	a@unstable.cc,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	b.a.t.m.a.n@lists.open-mesh.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] batman-adv: bat_v: fix bonding candidate selection
Date: Mon, 21 Dec 2026 12:00:29 -0500
Message-ID: <20261221171316.1184659-714-sashal@kernel.org>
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

From: Sven Eckelmann <sven@narfation.org>

[ Upstream commit 77f653e6f7223634111366a1f5b6b0340770105e ]

batadv_v_neigh_is_sob() implements the metric (throughput) similarity check
as:

  neigh2 (the reference) has a better throughput than 3/4 of the neigh1
  (candidate) throughput

But this results in a selection of bonding candidates in
batadv_find_router() which have a really low throughput. But the goal must
be to select candidates which have a good throughput.

The neigh1/neigh2 operands must be swapped in the comparison to use the
reference as such and select only neighbor+interface combinations with good
throughput.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Sven Eckelmann <sven@narfation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The bonding check in this tree is inverted. With B.A.T.M.A.N. V and
bonding enabled, `batadv_find_router()` accepts next hops of arbitrarily
low throughput. The patch swaps the comparison so a candidate must be
above three quarters of the reference, which matches the callback
contract and the B.A.T.M.A.N. IV implementation. It is a four-line logic
fix and applies to the code in this checkout.

## Phase 1: Commit message forensics

**Step 1.1.** Subject: `batman-adv: bat_v: fix bonding candidate
selection`. Subsystem is batman-adv B.A.T.M.A.N. V. The verb is "fix".
The claim is that neighbor bonding picks the wrong throughput
candidates.

**Step 1.2.** Tags in the candidate message:
- `Reported-by: Sashiko <sashiko-bot@kernel.org>` (automated reviewer,
  not a user or syzbot)
- `Signed-off-by: Sven Eckelmann <sven@narfation.org>` (author; also a
  batman-adv maintainer)

No `Fixes:`, no `Cc: stable`, no `Tested-by`, no `Reviewed-by`. The
absence of `Fixes:` and `Cc: stable` is expected for this review and is
not a negative signal. The mailing-list copy also carries `Signed-off-
by: Simon Wunderlich <sw@simonwunderlich.de>` (maintainer pull).

**Step 1.3.** `batadv_v_neigh_is_sob()` treats the candidate (`neigh1`)
as the reference and accepts `neigh2` when its throughput is above three
quarters of the candidate. `batadv_find_router()` then keeps neighbors
whose throughput is very low. The operands need to be swapped so only
good neighbor and interface pairs are bonding candidates. No crash,
oops, or version range is stated. The failure mode is wrong next-hop
selection.

**Step 1.4.** This is an explicit bug fix, not a disguised cleanup. The
commit body describes an inverted comparison and the user-visible
result.

## Phase 2: Diff analysis

**Step 2.1.** One file, `net/batman-adv/bat_v.c`. The functional change
is four lines in `batadv_v_neigh_is_sob()` plus a kernel-doc update.
Scope is a single-function logic fix. The stat on the list is 5
insertions and 5 deletions.

**Step 2.2.** Before, the threshold is `ifinfo1->bat_v.throughput -
throughput/4` (three quarters of the candidate) and the function returns
true when `ifinfo2->bat_v.throughput > threshold`. After, the threshold
is taken from `ifinfo2` (the reference) and the function returns true
when `ifinfo1->bat_v.throughput > threshold`. The path is the bonding
candidate check, not probe or error cleanup.

**Step 2.3.** Logic/correctness. The callback contract in `types.h` says
`is_similar_or_better` is true when neigh1 is similar or better than
neigh2. `batadv_find_router()` calls it as `(cand_router,
cand->if_outgoing, router, recv_if)`, so neigh1 is the candidate and
neigh2 is the selected router. B.A.T.M.A.N. IV implements that order in
`batadv_iv_ogm_neigh_is_sob()` (`diff >
-BATADV_TQ_SIMILARITY_THRESHOLD`). The V helper does the opposite: a
candidate of throughput 10 against a router of 100 yields threshold 7
and `100 > 7`, so the bad candidate is accepted. A candidate of 200
against a router of 100 yields threshold 150 and `100 > 150`, so the
better candidate is rejected. After the swap, the candidate must be
strictly above three quarters of the reference.

**Step 2.4.** The swap is obviously correct and matches the only caller
and the IV callback. No locks, allocations, or API changes. The strict
`>` is unchanged, so an exact three-quarter value still returns false.
That mismatch with the words "at least" is pre-existing and is corrected
only in a later comment patch. Regression risk is limited to nodes that
already depend on the inverted selection.

## Phase 3: Git history

**Step 3.1.** `git blame` shows the comparison lines coming from
`9786906022eba3` ("batman-adv: B.A.T.M.A.N. V - implement neighbor
comparison API calls", Antonio Quartulli, author date 2016-01-16, commit
date 2016-02-29). `git merge-base --is-ancestor 9786906022eba3 HEAD`
succeeds. The same inverted arithmetic is in that commit's original
`batadv_v_neigh_is_sob()`.

**Step 3.2.** No `Fixes:` tag. The introducing commit is the one above
and is in this tree. No intermediate commit changes the comparison. `git
log --grep='neigh_is_sob' -- net/batman-adv/` only finds `a45e932a3c58e`
(NULL-deref avoidance), which does not fix the operand order.

**Step 3.3.** Recent history of `bat_v.c` is style, kernel-doc, and
unrelated protocol work. This change is not patch `X/Y` in the commit
subject. On the list it is patch 3 of a 15-patch net-next pull. Patch 4
only changes "at least" to "more than" in the comment. Patch 5 renames
variables. Neither is required for the comparison fix.

**Step 3.4.** Sven Eckelmann is listed in `MAINTAINERS` for BATMAN
ADVANCED and is a regular author of fixes in `net/batman-adv/`. Simon
Wunderlich, also a maintainer, sent the pull.

**Step 3.5.** The diff uses only fields and helpers already in this
file. It does not depend on the other patches in the series. It can be
applied alone.

## Phase 4: Mailing list

**Step 4.1.** `b4` is installed, but the commit is not in this tree, so
`b4 dig -c <sha>` cannot be run. lore.kernel.org returned an Anubis
challenge. The thread is on the netdev archive:

- Cover: https://lists.openwall.net/netdev/2026/08/31/388
  (`20260831135117.574836-1-sw@simonwunderlich.de`), "pull request for
  net-next: batman-adv 2026-08-31", described as a cleanup pull
- Patch: https://lists.openwall.net/netdev/2026/08/31/423 (patch 03/15)
- Follow-up comment-only patch 04/15 and rename patch 05/15

Simon included this patch in the pull. A review bot asked whether the
new kernel-doc still says "at least" while the code uses `>`. Sven
replied that this is out of scope and adjusted in a later patch (patch
04, comment only). The same review asked for a `Fixes:` tag and a stable
indication, noting that every kernel containing `9786906022eb` still
accepts arbitrarily low-throughput bonding candidates. Sven replied that
he is not allowed to add `Fixes:` lines on patches targeting net-next.
That is a process constraint, not a rejection of the bug. No NAK.

**Step 4.2.** Recipients were netdev, the batman-adv list, David Miller,
Eric Dumazet, Jakub Kicinski, Paolo Abeni, Simon Horman, and Sven. The
maintainer sent it.

**Step 4.3.** `Reported-by` is Sashiko, an automated review bot. No
syzkaller report, no bugzilla, no human user report. The open-mesh
changelog for 2026.4 lists this under "bugs squashed" as "bat_v: fix
bonding candidate selection".

**Step 4.4.** The functional fix is self-contained. Patches 04 and 05
are documentation and renaming. The rest of the 15-patch series is DAT,
alignment, and translation-table work and does not touch this
comparison.

**Step 4.5.** No stable-list thread was found. The only stable
discussion is the netdev review above. lore search itself was blocked.

## Phase 5: Code semantics

**Step 5.1.** The only modified function is `batadv_v_neigh_is_sob()`.
It is installed as `batadv_batman_v.neigh.is_similar_or_better`.

**Step 5.2.** The only call of `is_similar_or_better` is
`batadv_find_router()` in `net/batman-adv/routing.c`. That runs only
when `recv_if == BATADV_IF_DEFAULT` (NULL) and `bat_priv->bonding` is
set. Callers that pass NULL, and therefore can bond, include locally
originated unicast in `batadv_send_skb_unicast()` (`send.c`), ICMP echo
replies, the throughput meter, and TVLV. Forwarded unicast passes the
receive interface, so bonding is skipped. `BATADV_IF_DEFAULT` is NULL
and is a real ifinfo key, not an error. Throughput for that key is the
`u32` path metric written from OGMv2.

**Step 5.3.** The helper gets two `batadv_neigh_ifinfo` objects,
compares `bat_v.throughput`, and puts both references. No allocation and
no locks of its own.

**Step 5.4.** Reachable from the mesh transmit path when a user sets the
routing algorithm to `BATMAN_V` and enables bonding. The default
algorithm is `BATMAN_IV` (`bat_algo.c`) and bonding is initialized to 0
(`mesh-interface.c`). `CONFIG_BATMAN_ADV_BATMAN_V` defaults to y but is
described in Kconfig as experimental and not compatible with IV. An
unprivileged process cannot enable this by itself. It requires the
ability to configure the mesh interface.

**Step 5.5.** The IV callback already uses candidate-versus-reference
order. No other V site has this inverted threshold.

## Phase 6: This tree

**Step 6.1.** `git describe HEAD` is `v7.3.6` (`VERSION=7`,
`PATCHLEVEL=3`, `SUBLEVEL=6`). `net/batman-adv/bat_v.c` still has the
old comparison:

```543:546:net/batman-adv/bat_v.c
        threshold = ifinfo1->bat_v.throughput / 4;
        threshold = ifinfo1->bat_v.throughput - threshold;

        ret = ifinfo2->bat_v.throughput > threshold;
```

The bug has been in this lineage since the 2016 introduction of the V
neighbor API.

**Step 6.2.** The pre-image text matches this file, including the
kernel-doc sentence being replaced. Expected to apply cleanly. Line
numbers differ slightly from the patch context, but the function body
matches.

**Step 6.3.** `git log --grep` on `net/batman-adv/` shows no earlier fix
of this comparison.

## Phase 7: Subsystem

**Step 7.1.** Networking, batman-adv mesh routing. Criticality is
important for mesh users and peripheral for everyone else. It is not in
`drivers/staging`.

**Step 7.2.** The subsystem is actively maintained. The file's recent
commits are mostly maintenance, while the broken comparison has been
stable since 2016.

## Phase 8: Impact and risk

**Step 8.1.** Config-specific: `CONFIG_BATMAN_ADV` plus `BATMAN_V`
selected as the routing algorithm, plus bonding enabled, plus more than
one candidate neighbor. Defaults do not hit it.

**Step 8.2.** Trigger is ordinary locally originated traffic once those
settings are on. It is not a rare race. It is not reachable by an
unprivileged user who cannot configure the mesh.

**Step 8.3.** Failure mode is wrong next hop. A share of that node's own
traffic is sent over neighbors that can be far below the selected
router, including very low throughput. That is severe throughput loss
and practical packet loss on those flows. It is not an oops, deadlock,
memory corruption, or privilege boundary. Severity is high for users of
the feature and none for the default configuration.

**Step 8.4.** Benefit is restoring the bonding rule that already exists
for B.A.T.M.A.N. IV: only similar or better links are used. Risk is very
low: four arithmetic lines, no new state, no effect when bonding is off.
The behavior change is the fix.

## Phase 9: Synthesis

**For:** The comparison is inverted relative to its only caller, the
ops-table comment, and the IV implementation. It has been wrong since
the feature was added and is still wrong in v7.3.6. When bonding is on,
candidates with arbitrarily low throughput are accepted and much better
ones can be rejected. The fix is tiny, obviously correct, maintainer-
authored, and carried in the maintainer's pull. It needs no other patch.
The project changelog lists it as a bug fix. The missing `Fixes:` tag is
because the series was sent to net-next, which the author said does not
allow that tag.

**Against:** Bonding defaults off, the default algorithm is still IV,
and Kconfig calls V experimental. The report is from a review bot, not a
user, and the bug sat unnoticed since 2016. The cover letter calls the
batch a cleanup pull. It does not fix a crash, hang, or memory-safety
bug.

**Unresolved:** lore.kernel.org could not be fetched directly (Anubis).
No separate stable-list discussion was found. No human reproduction
report was found. The openwall copy of the patch and Sven's reply were
fetched.

**Stable rules:**
1. Obviously correct and tested? PASS. The arithmetic matches the caller
   and the IV callback. No separate `Tested-by`. The maintainer
   submitted it.
2. Fixes a real bug that affects users? PASS. Bonding on V selects bad
   next hops for locally originated traffic.
3. Important? PASS as an "oh, that's not good" misroute of user traffic
   onto arbitrarily poor links. It is not an oops or a security bug.
4. Small and contained? PASS. One function, about ten lines with
   context.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The buggy code is present and the pre-
   image matches.

**Exception category:** None. This is a normal bug fix.

The users who turn bonding on are the ones this path exists for, and for
them the feature currently does the opposite of what it is specified to
do. The patch does not change any other configuration.

Verification:
- [Phase 1] Parsed the candidate message: fix subject, `Reported-by:
  Sashiko`, `Signed-off-by: Sven Eckelmann`. No `Fixes:` or `Cc:
  stable`.
- [Phase 2] Diff is four comparison lines plus kernel-doc in
  `batadv_v_neigh_is_sob()`. Confirmed against the local function body.
- [Phase 2] Caller in `routing.c` passes `(cand_router,
  cand->if_outgoing, router, recv_if)`. `types.h` defines neigh1 as the
  one that should be similar or better. IV uses that order
  (`bat_iv_ogm.c`).
- [Phase 3] `git blame`: comparison from `9786906022eba3` (2016). `git
  merge-base --is-ancestor` confirms it is in HEAD. `git show` of that
  commit shows the same inverted threshold.
- [Phase 3] `git log --grep` on `net/batman-adv/` found no prior operand
  fix. Author is a listed batman-adv maintainer.
- [Phase 4] Openwall patch 03/15 matches this diff. Patch 04 is comment-
  only. Sven declined `Fixes:` because the target was net-next, and did
  not dispute the bug. lore fetch blocked by Anubis. `b4 dig` not run
  because the commit is not in this tree.
- [Phase 5] `is_similar_or_better` is only called from
  `batadv_find_router()`, and only when `bonding` is set and `recv_if`
  is NULL. Bonding default is 0. Default algorithm string is
  `BATMAN_IV`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Lines 543–546 of
  `net/batman-adv/bat_v.c` still contain the buggy comparison. No
  conflicting fix in this file's history.
- [Phase 8] Failure mode is selection of arbitrarily low-throughput
  bonding candidates for locally originated mesh traffic. Not a crash.
- UNVERIFIED: No human bug report or runtime test log was found. No
  stable-list thread was retrieved.

**YES**

 net/batman-adv/bat_v.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/net/batman-adv/bat_v.c b/net/batman-adv/bat_v.c
index 0c27447cf6889..2d3045733db1d 100644
--- a/net/batman-adv/bat_v.c
+++ b/net/batman-adv/bat_v.c
@@ -519,8 +519,8 @@ static int batadv_v_neigh_cmp(struct batadv_neigh_node *neigh1,
  * @neigh2: second neighbour to compare
  * @if_outgoing2: outgoing interface to use for @neigh2
  *
- * Return: true if the throughput of @neigh2 is at least 3/4 of the
- *  @neigh1 throughput
+ * Return: true if the throughput of @neigh1 is at least 3/4 of the
+ *  @neigh2 throughput
  */
 static bool batadv_v_neigh_is_sob(struct batadv_neigh_node *neigh1,
 				  struct batadv_hard_iface *if_outgoing1,
@@ -540,10 +540,10 @@ static bool batadv_v_neigh_is_sob(struct batadv_neigh_node *neigh1,
 	if (!ifinfo2)
 		goto err_ifinfo2;
 
-	threshold = ifinfo1->bat_v.throughput / 4;
-	threshold = ifinfo1->bat_v.throughput - threshold;
+	threshold = ifinfo2->bat_v.throughput / 4;
+	threshold = ifinfo2->bat_v.throughput - threshold;
 
-	ret = ifinfo2->bat_v.throughput > threshold;
+	ret = ifinfo1->bat_v.throughput > threshold;
 
 	batadv_neigh_ifinfo_put(ifinfo2);
 err_ifinfo2:
-- 
2.53.0

