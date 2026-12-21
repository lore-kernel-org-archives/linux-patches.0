Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874579;
	b=aGfWem6K4N3TxX6qm6x1KJc4jUp6vaXyTRiBUW7Q+Y4986tlVYK7m0r3NQVyy3rnBLSH
	 UEOMplRTM3rxdJLVaQBpUNSFMj2r5GZrJBMcA9y/DZq/B28/mi+iGOSfUk9lywbcOXDqu
	 jEXgdEheNXDvdjE3qFxdp+AOv/4QWlnzuxbJsMmFYWubGBgUTnok60dJWt96Soy9aoVNA
	 hX26+r9pDhAAGEMcmzMIVJ2PCgkK4W08P6AIAvbc32/9oB77h+34NWYjW+/fmb/bVvx3N
	 KRruJefSvfEwRIJezVkJ2GAFoF1x16zVb38ClU4zV63VT68oxoPaE5ZYY1DRTlCPa+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KAU+CLXDnkpjruRS/4+XsYqC+JC5jXdG5j5Op295GVk=;
	b=s/tGNhsirrtrYYvKaCD1+uosp08/GNuVU2gOHNUDyWl5/fJXHPu3rBMAFxz5bdcrorAX
	 1PztBOxppWz6b/yQ5hprbkdNz46vQpJu94sxT1PCMPmO0qSR9TpjcLZuf1cTZTXA6xEXe
	 eqZ78ody1VGj67leEUsl8yUgwGB3N0RayYgVoBGOTYKbuM1Tb1bI5QST4X9XwKuy6tDQo
	 WCVb8yVeJVrXQ6dskbJ+MRJLQzX9S1oZDl04bwNVsQzzBnXibVi+g5lgjXd8cdc9M+VRA
	 1HTUZFHdcD4vJGw15DmsOOUS3+vZjaVu70PJu7I1JheAI7vYlTGNZoTwHqrjVRtFemQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4Ennr68;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E4960AE6F1;
	Mon, 21 Dec 2026 17:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O4Ennr68
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487851F000E7;
	Mon, 21 Dec 2026 17:36:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874578;
	bh=KAU+CLXDnkpjruRS/4+XsYqC+JC5jXdG5j5Op295GVk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O4Ennr68BnK9SdgC8uYXwJsp3L432zA71/Fml8Q7VG8vRxY+6vBnEn5v5pIA7APmp
	 h7Lt8UIl55sIEyA/Rp4/feVaGBScxVRrpIldOYylLuITdzdoLaegja3uF69vCbu8/P
	 tMOVS2WRWSxEcM2DEoCgivhZ6hwfpenOujl2HbHFxB+vVCaYttXMhZaJIQDRieSCME
	 I8tP5am0YspSDpKU8Liy961oGhmu1+JYbDbV9vr91xfZdnaYPTf01YbH6DfdzJyqkM
	 ubP8tP7TW6Xe1BzjqsFqENzJgGFS8gcRZPYViXn3/SUWzjxxNmZEICrQCCjmdYDCJO
	 qtH6vmu8qJy8g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pauli Virtanen <pav@iki.fi>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	marcel@holtmann.org,
	johan.hedberg@gmail.com,
	luiz.dentz@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-bluetooth@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] Bluetooth: L2CAP: take lock for l2cap_chan_del in l2cap_ecred_rsp_defer
Date: Mon, 21 Dec 2026 12:01:01 -0500
Message-ID: <20261221171316.1184659-746-sashal@kernel.org>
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

From: Pauli Virtanen <pav@iki.fi>

[ Upstream commit dc1ddc65f06df44dfcfe51955c82a132acb3ab8d ]

l2cap_ecred_rsp_defer() calls l2cap_chan_del without holding chan->lock,
which ends up calling ops->teardown() with wrong lock context.

Fix by taking chan->lock in l2cap_ecred_rsp_defer().  AB-BA deadlocks
between sibling l2cap_chan are avoided here via requiring l2cap_conn::lock
to serialize all nested l2cap_chan locking on same nesting level.

In current code, there is no nested l2cap_chan locking on same nesting
level, so we can add this new requirement.

Also return early from  __l2cap_ecred_conn_rsp_defer() if chan did not
have FLAG_DEFER_SETUP, as then no RSP shall be sent for it, to make sure
SMP channels are excluded.

Also hold chan reference over l2cap_chan_del(), in case chan_l reference
was the last.

Signed-off-by: Pauli Virtanen <pav@iki.fi>
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "Bluetooth: L2CAP: take lock for l2cap_chan_del in
l2cap_ecred_rsp_defer" go to 7.3.y?

The local tree is **v7.3.6**. The commit is mainline dc1ddc65f06df,
first in v7.4-rc1. It is patch 1/4 of Pauli Virtanen's "part 2 of
l2cap_conn::chan_l locking fixes".

The verdict is yes. 7.3.6 already carries the earlier fixes from this
locking work. Two of them say in their changelogs that this function was
left for a separate fix, and this commit is that fix. It applies cleanly
and builds without warnings.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `Bluetooth: L2CAP:`; verb "take lock". It
  adds missing locking around `l2cap_chan_del()` on sibling ECRED
  channels.
- **1.2 Tags.**
  - Signed-off-by: Pauli Virtanen (author) and Luiz von Dentz (Bluetooth
    maintainer).
  - No Fixes:, Reported-by:, Tested-by: or Cc: stable.
- **1.3 Body.** `l2cap_ecred_rsp_defer()` calls `l2cap_chan_del()` on
  each sibling channel without that channel's `chan->lock`. So
  `ops->teardown()` runs in the wrong lock context. The commit:
  - locks each sibling under `conn->lock`, which rules out AB-BA
    deadlocks between siblings;
  - returns early when the channel has no `FLAG_DEFER_SETUP`, so no
    response is sent for it and SMP channels are never locked as
    siblings;
  - holds a reference across `l2cap_chan_del()`, in case the `chan_l`
    reference was the last one.
- **1.4 Hidden fix?** No. It openly fixes a race and lifetime problem.

## Phase 2: The diff

- **2.1 Scope.** +64 lines across `l2cap.h` (a comment only) and
  `l2cap_core.c`. Functions touched: `__l2cap_chan_close`,
  `l2cap_ecred_rsp_defer`, `__l2cap_ecred_conn_rsp_defer`, plus a new
  static helper `l2cap_chan_try_sibling_lock()`. Single-subsystem,
  surgical.
- **2.2 Before → after.**
  - Before: siblings found through `__l2cap_chan_list_id()` had
    `chan->ident` changed and `l2cap_chan_del()` called with no lock
    held.
  - After: each sibling is taken with `mutex_lock_nest_lock(&chan->lock,
    &conn->lock)` and held by reference around the delete.
  - `__l2cap_chan_close` gains `lockdep_assert_held`.
- **2.3 Bug class.** Race (missing lock) plus a reference-lifetime
  problem. `l2cap_chan_del()` drops the `chan_l` reference and then
  still reads `chan->conn`, `conf_state`, `mode` and `tx_q`.
- **2.4 Fix quality.**
  - The new nesting rule is guarded by two `WARN_ON_ONCE` checks: same
    `conn`, and the sibling's nesting level is no higher.
  - The lock order stays conn → chan → sk.
  - The risk is low, provided every caller already holds `conn->lock`
    and `chan->lock`. That is verified in Phase 5.

## Phase 3: Git history

- **3.1 Blame.** The unlocked `l2cap_chan_del()` comes from
  9aa9d9473f155 (v6.3-rc4) and the ECRED code built on top of it. It is
  present in 7.3.6.
- **3.2 Fixes: tag.** None. The relevant context is the companions
  already in 7.3.6:
  - 8d17ace61a306 ("take chan->lock for l2cap_chan_add/ready/del",
    upstream 385c0829e09e) says: "except in l2cap_ecred_rsp_defer()
    which needs separate fix as it needs lock nesting".
  - 878dd63b28288 ("hold conn->lock for __l2cap_ecred_conn_rsp_defer",
    upstream 32d86e048d8e) says: "The code should also take
    l2cap_chan_lock() for sibling channels, but that needs separate fix
    due to lock nesting."
- **3.3 Related commits.** The following are in 7.3.6 (`v7.3..HEAD`):
  - 0683a0908174a, 1989a5a1ccb94, 5d038717af81b, 6dbe2ac00eb33,
    060e9a01535da, 6b5ec0f50f5fa
  - d3afd7803f9bc, which is patch 4/4 of this same series
  - 6lowpan b47753eebca84 and 64a6dc07805ed

  Patches 2/4 and 3/4 add annotations only. They are not needed.
- **3.4 Author.** Pauli Virtanen is a regular Bluetooth contributor and
  wrote this whole locking series. It was applied by the maintainer.
- **3.5 Dependencies.** The patch needs `context_unsafe`,
  `__cond_acquires(true, …)`, `__must_hold`, the atomic `chan->nesting`
  field and `mutex_lock_nest_lock`. All exist in 7.3.6. The absent
  mainline commits 889dfdde79e27 (list-lock annotations), 6098ed784e2ca
  (restructure for static analysis) and 5ccdbf71f1e5e (removes the
  unused `l2cap_chan_close`) make no runtime difference. The patch
  applies standalone.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` found the series at
  `24ff07854c80…pav@iki.fi`: v1 of "part 2", a rebase of the earlier
  16-patch series. There were no NAKs.
  - The author's only reply rebuts an automated review comment about
    annotations on `l2cap_ops` callbacks.
  - The patchwork bot confirms it was applied.
- **4.2 Recipients.** linux-bluetooth plus Marcel Holtmann and Luiz von
  Dentz (maintainers).
- **4.3 Bug report.** No reporter on this patch. Companion 8d17ace61a306
  carries Reported-by: Eulgyu Kim and Jaeyoung Chung.
- **4.4 Series.** Patch 1/4. 4/4 is already in 7.3.6; 2/4 and 3/4 are
  annotations only.
- **4.5 Stable.** A lei search found no stable-list discussion.

## Phase 5: Callers and reachability

- **5.1 Functions.** `l2cap_ecred_rsp_defer` and
  `__l2cap_ecred_conn_rsp_defer`; `__l2cap_chan_close` gets an
  assertion.
- **5.2 Callers of `__l2cap_ecred_conn_rsp_defer`.**
  - `l2cap_sock_defer()`, reached from recvmsg. It takes conn and chan
    locks through `l2cap_chan_lock_conn()` and only calls the function
    when `have_conn` is set.
  - `l2cap_chan_ecred_connect_reject()`, from `__l2cap_chan_close`.
- **Callers of `__l2cap_chan_close`.** All hold `conn->lock` plus
  `chan->lock`:
  - `l2cap_chan_timeout`
  - `l2cap_chan_close_unlocked`
  - `l2cap_conn_start`, reached from `l2cap_info_timeout` (explicit
    lock) or from signalling receive under `conn->lock` (`l2cap_core.c`
    lines 7317 and 8023)
  - `l2cap_check_encryption`, from `l2cap_security_cfm`, which takes
    `conn->lock` and the chan lock

  The exported `l2cap_chan_close()` takes no lock but has no in-tree
callers.
- **5.3 Callees.** `l2cap_chan_del` → `ops->teardown`
  (`l2cap_sock_teardown_cb` changes `chan`/`sk` state and calls
  `bt_accept_unlink`), then `l2cap_chan_put`, `hci_conn_drop`,
  `skb_queue_purge`.
- **5.4 Reachability.** A remote peer sends an ECRED connection request
  for several channels to a listener using DEFER_SETUP. Locally, recvmsg
  triggers the deferred response or a channel gets refused. The siblings
  are then deleted unlocked, while other paths may hold only that
  sibling's `chan->lock`.
- **5.5 Similar code.** The rest of the series fixed the other unlocked
  call sites; this was the last one.

## Phase 6: This tree

- **6.1 Buggy code present?** Yes; the code is identical to the patch
  context.
- **6.2 Apply.** `git apply --check` is clean, with line offsets only.
- **6.3 Already fixed?** No. presence.sh reports it ABSENT for 7.3.

## Phase 7: Subsystem

- **7.1** Bluetooth L2CAP: an important, remotely reachable protocol
  stack.
- **7.2** Very active; this locking series is landing in 7.3.y right
  now.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Users of Bluetooth LE with ECRED (enhanced
  credit-based) channels and deferred setup.
- **8.2 Trigger.** Multi-channel ECRED requests that are refused or
  deferred. Initiated by a remote peer; the race window is real.
- **8.3 Failure mode.** Unsynchronized teardown and state changes on a
  channel, and a possible use-after-free after the last reference is
  dropped inside `l2cap_chan_del()`. Severity HIGH; no concrete crash
  report exists.
- **8.4 Risk/benefit.** Benefit: medium-high, as it completes a series
  7.3.y already carries. Risk: low, about 60 lines, locking guarded by
  WARN checks, callers verified.

## Phase 9: Synthesis

**For backporting:**
- It is the explicitly promised follow-up to two fixes already in 7.3.6.
- It fixes a remotely reachable race and lifetime bug.
- Applies cleanly and builds cleanly.
- The maintainer applied it, with no objections on the list.

**Against:**
- No reproducer or crash report.
- It introduces a new lock-nesting rule, though guarded.

**Unresolved:** no runtime or lockdep test was run.

| Stable rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (mainline since v7.4-rc1, no
follow-up Fixes: as of next-20261109) |
| 2. Fixes a real bug | PASS |
| 3. Important issue | PASS (race / UAF potential) |
| 4. Small and contained | PASS (+64 lines) |
| 5. No new features or APIs | PASS (only a new static helper) |
| 6. Applies to this tree | PASS |

No exception category applies.

## Verification

- [Phase 1] Read the full commit dc1ddc65f06df in linux-next/master. It
  is an ancestor of v7.4-rc1.
- [Phase 3] `git describe` gives v7.3.6. `git log v7.3..HEAD` shows
  companion commits 8d17ace61a306 and 878dd63b28288, and their messages
  defer this exact case to a separate fix.
- [Phase 3] presence.sh: candidate, 889dfdde79e27, 6098ed784e2ca and
  5ccdbf71f1e5e ABSENT; 385c0829e09e, 32d86e048d8e, b508a2a2d846,
  115e6a21c88a and df5175dfcf48 PRESENT.
- [Phase 3] git blame on `l2cap_ecred_rsp_defer`: origin 9aa9d9473f155
  (v6.3-rc4), with later lines from b25120e1d5f2, 1c08108f3014 and
  4ef05db5b08b.
- [Phase 3] No commit in linux-next after the candidate references it.
- [Phase 3] `git show 6098ed784e2ca`: a static-analysis restructure
  only, no runtime change.
- [Phase 4] `b4 dig -a` and the mbox: series 0/4, author reply, bluez
  test bot, patchwork "applied". No NAKs.
- [Phase 4] lei search: no stable-list thread.
- [Phase 5] Read `l2cap_sock_defer`, `l2cap_chan_timeout`,
  `l2cap_chan_close_unlocked`, `l2cap_info_timeout`,
  `l2cap_security_cfm` and `l2cap_recv_acldata` / `process_pending_rx`.
  All hold `conn->lock` and the chan lock when reaching the patched
  code.
- [Phase 5] `git grep`: `l2cap_chan_close()` has no in-tree callers.
- [Phase 6] `context_unsafe`, two-argument `__cond_acquires` and
  `atomic_t nesting` exist in 7.3.6. `git apply --check` is clean.
- [Phase 6] Built `net/bluetooth/l2cap_core.o` with the patch in a
  scratch worktree: gcc, W=1, BT/BT_LE/PROVE_LOCKING enabled, no
  warnings or errors. Context analysis needs clang 23 or newer and was
  not exercised. The worktree was removed afterwards.
- UNVERIFIED: no runtime or lockdep test of the ECRED defer path was
  run.

**YES**

 include/net/bluetooth/l2cap.h |  4 +++
 net/bluetooth/l2cap_core.c    | 60 +++++++++++++++++++++++++++++++++++
 2 files changed, 64 insertions(+)

diff --git a/include/net/bluetooth/l2cap.h b/include/net/bluetooth/l2cap.h
index 84d024900385d..ad2b0533c410e 100644
--- a/include/net/bluetooth/l2cap.h
+++ b/include/net/bluetooth/l2cap.h
@@ -764,6 +764,10 @@ enum {
  * otherwise considers all channels equal and will e.g. complain about a
  * connection oriented channel triggering SMP procedures or a listening
  * channel creating and locking a child channel.
+ *
+ * Lock nesting of channels at the same nesting level is allowed if the channels
+ * have the same l2cap_chan::conn and l2cap_chan::conn.lock is taken before the
+ * nested locks. l2cap_chan_try_sibling_lock() must be used.
  */
 enum {
 	L2CAP_NESTING_SMP,
diff --git a/net/bluetooth/l2cap_core.c b/net/bluetooth/l2cap_core.c
index 94bf24f103bc9..30f05fe8e5433 100644
--- a/net/bluetooth/l2cap_core.c
+++ b/net/bluetooth/l2cap_core.c
@@ -855,6 +855,8 @@ static void __l2cap_chan_close(struct l2cap_chan *chan, int reason)
 
 	BT_DBG("chan %p state %s", chan, state_to_string(chan->state));
 
+	lockdep_assert_held(&chan->lock);
+
 	switch (chan->state) {
 	case BT_LISTEN:
 		chan->ops->teardown(chan, 0);
@@ -3977,6 +3979,7 @@ static void l2cap_ecred_list_defer(struct l2cap_chan *chan, void *data)
 }
 
 struct l2cap_ecred_rsp_data {
+	struct l2cap_chan *locked_chan;
 	struct {
 		struct l2cap_ecred_conn_rsp_hdr rsp;
 		__le16 scid[L2CAP_ECRED_MAX_CID];
@@ -3984,11 +3987,42 @@ struct l2cap_ecred_rsp_data {
 	int count;
 };
 
+/* Lock @chan if it is not @locked_chan, and has same or lower nesting level.
+ *
+ * They must have the same chan->conn, and conn->lock must be held.
+ *
+ * Caller must ensure @chan has lock nesting level <= that of @locked_chan, as
+ * nested locking of l2cap_chan of different levels is allowed also without
+ * holding conn->lock.
+ *
+ * See l2cap.h for the global l2cap_chan locking rules.
+ */
+static bool l2cap_chan_try_sibling_lock(struct l2cap_chan *chan,
+					struct l2cap_chan *locked_chan)
+	__must_hold(&locked_chan->lock)
+	__must_hold(&locked_chan->conn->lock)
+	__cond_acquires(true, &chan->lock)
+{
+	if (chan == locked_chan)
+		return false;
+
+	if (WARN_ON_ONCE(locked_chan->conn != chan->conn))
+		return false;
+
+	if (WARN_ON_ONCE(atomic_read(&locked_chan->nesting)
+			 < atomic_read(&chan->nesting)))
+		return false;
+
+	mutex_lock_nest_lock(&chan->lock, &locked_chan->conn->lock);
+	return true;
+}
+
 static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 {
 	struct l2cap_ecred_rsp_data *rsp = data;
 	struct l2cap_ecred_conn_rsp *rsp_flex =
 		container_of(&rsp->pdu.rsp, struct l2cap_ecred_conn_rsp, hdr);
+	bool locked;
 
 	if (chan->mode != L2CAP_MODE_EXT_FLOWCTL)
 		return;
@@ -4000,6 +4034,22 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 	    !test_and_clear_bit(FLAG_DEFER_SETUP, &chan->flags))
 		return;
 
+	lockdep_assert_held(&rsp->locked_chan->lock);
+	lockdep_assert_held(&rsp->locked_chan->conn->lock);
+
+	l2cap_chan_hold(chan);
+
+	locked = l2cap_chan_try_sibling_lock(chan, rsp->locked_chan);
+
+	/* Cannot occur: PARENT channels do not appear in chan_l, and SMP
+	 * channels never have FLAG_DEFER_SETUP.
+	 */
+	if (context_unsafe(!locked && chan != rsp->locked_chan))
+		goto done;
+
+	lockdep_assert_held(&chan->lock);
+	lockdep_assert_held(&chan->conn->lock);
+
 	/* Reset ident so only one response is sent */
 	chan->ident = 0;
 
@@ -4012,6 +4062,12 @@ static void l2cap_ecred_rsp_defer(struct l2cap_chan *chan, void *data)
 		rsp_flex->dcid[rsp->count++] = cpu_to_le16(chan->scid);
 	else
 		l2cap_chan_del(chan, ECONNRESET);
+
+done:
+	if (locked)
+		l2cap_chan_unlock(chan);
+
+	l2cap_chan_put(chan);
 }
 
 void __l2cap_ecred_conn_rsp_defer(struct l2cap_chan *chan)
@@ -4023,11 +4079,15 @@ void __l2cap_ecred_conn_rsp_defer(struct l2cap_chan *chan)
 
 	if (!id)
 		return;
+	if (!test_bit(FLAG_DEFER_SETUP, &chan->flags))
+		return;
 
 	BT_DBG("chan %p id %d", chan, id);
 
 	memset(&data, 0, sizeof(data));
 
+	data.locked_chan = chan;
+
 	data.pdu.rsp.mtu     = cpu_to_le16(chan->imtu);
 	data.pdu.rsp.mps     = cpu_to_le16(chan->mps);
 	data.pdu.rsp.credits = cpu_to_le16(chan->rx_credits);
-- 
2.53.0

