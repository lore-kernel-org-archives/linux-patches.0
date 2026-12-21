Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873779;
	b=tMvc4oE/YdcP4Vf3gAc/1hzdItHjBWomVnDT3p3uCO5aMvJjtZkgDUjWG2PpwLtHqog+
	 BBs+5F9WBbvqB7imA8j6DXIAQlfzDgQDeiG9ZAV8OyT/P7al7W0HCphE36+2ITt5SU6PE
	 CRC3ieNQxHVmppxpF+QsZ9n/PJy9JcXZiqg/fvaxauh6VmVaVL/ojH/VDZ7jItSmdTTrX
	 K999TYjvaCGY+ftxlJ/4R5ARwRTuDlyawOFnUjikJamIGTXtYoxXB8TGr5bCwAp9Ytbi+
	 /2SQEi06t3B8F3+vdM0uJ/u24r6xpXd7xOrJY15LXPJECfsWgtghf6FRIc9exRWadaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7XSDHd0iPM5QDFi9WQBvDeb5MYSf1bqxqgCKs/uwLbQ=;
	b=32AiENVQLzsnIrRfLIfq9V4aABgIP9UKHL5BV8Lq9WWgd5R1pQZXnbCEZcZaQV0Ro6sD
	 MR98SGE74z/MpWANhCPAcR2vAVNfgi2E+N62nx9+f5nyN8HYOUf4mt/FX+zK8RLJREDx3
	 o0asVrlH2DGbCRsLYzpD5yTtYipkXHjkUtTeFDN49RrsvG3d70Z9HLdzrSbGXFITSazJe
	 PUq6Y0ucrUdsKXilB7bV14xZmwuIjpW/9DvX4OMhTfXI/IWUjTUNSxBHaiFDhtquHnPsC
	 kMNQxjnWxvrI0jrYAb/aKRuIAsA7NowqoMXSkjKJlx8LaTufIEoJEJ1F9rHdwyWSJCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDnL1uyG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 484CD6071CA7;
	Mon, 21 Dec 2026 17:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDnL1uyG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B1B1F000DE;
	Mon, 21 Dec 2026 17:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873779;
	bh=7XSDHd0iPM5QDFi9WQBvDeb5MYSf1bqxqgCKs/uwLbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GDnL1uyGORgQUYOcrieAJHygqqPyxaVzihJR5Bp/6ZO/tOKzwzgg2/53tfx6lT7Pl
	 V8BjMghroxbFeZYaTmnY9kL8/ST+E2mQ/Nx5Gb/40LaneeViS6XSkKzKHjAYcedQlJ
	 GfLtWsfQrqDy1Q2B5mA1ignwgxdKb5WjHdysbEu01W+SzcXt63QSupx5UsI7CnVeFJ
	 TbAyh9Qo080kLoaficsPvnlYg2yHwWTtCd35I46ZkRZ97b6aoT3O1H0LvwAmugwsWH
	 tFGW+uD1Omjon+7mzOmGLOGXgh36VM8XkqRvK5/mloA5t3KCUvle+wKw6M4vaiaY08
	 k3crqcAgdj74g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Pan Guihua <pan.guihua@datatom.com>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ksmbd: serialize oplock break ACK state updates
Date: Mon, 21 Dec 2026 11:53:52 -0500
Message-ID: <20261221171316.1184659-317-sashal@kernel.org>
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6c483449b84990cb06f5071cf2067f794e558187 ]

ACK handling updates lease or oplock levels and wakes break waiters.
Without state_lock across validation and publication, timeout or break
completion can observe a partially updated state.

Serialize ACK validation and state changes under state_lock. Publish NONE
after lease levels are updated, then wake waiters after unlocking.

Reported-by: Pan Guihua <pan.guihua@datatom.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: YES.** This should go into 7.3.y. Local 7.3.6 already
carries the two later patches of this three-patch series, but not this
first one. The later patches assume the ACK handlers already work the
way this commit makes them work.

## Phase 1: Commit message
- **1.1** Subsystem `ksmbd` (fs/smb/server). The verb is "serialize",
  which is a race fix. Intent: hold `state_lock` across oplock/lease
  break ACK validation and state publication.
- **1.2** Tags: `Reported-by: Pan Guihua`, `Signed-off-by: Namjae Jeon`
  (ksmbd maintainer). No Fixes:, Cc: stable, Link:, Tested-by or
  Reviewed-by.
- **1.3** The bug: ACK handling updates lease/oplock levels and wakes
  break waiters without `state_lock`. The timeout path or the break-
  completion path can therefore see a half-updated state. No stack
  trace.
- **1.4** This is an outright race fix, not a disguised one.

## Phase 2: Diff analysis
- **2.1** One file, `fs/smb/server/smb2pdu.c`, +29/−35. It changes
  `smb20_oplock_break_ack()` and `smb21_lease_break_ack()`. Surgical,
  single file.
- **2.2 `smb20_oplock_break_ack`:**
  - Before: the `op_state != OPLOCK_ACK_WAIT` check and the
    `opinfo->level` writes ran unlocked. `op_state = NONE` was set later
    under the lock.
  - After: the check, the level update and `op_state = NONE` all happen
    in one `state_lock` section. Waiters are woken after unlock. The
    response is built after that.
- **2.2 `smb21_lease_break_ack`:**
  - Before: it only rejected `op_state == NONE`, so ACKs in
    `OPLOCK_CLOSING` state were accepted. `lease->state` and
    `lease_update_oplock_levels()` ran unlocked.
  - After: it requires `ACK_WAIT` under the lock. Lease state, levels,
    `op_state = NONE` and the `breaking_cnt` decrement all happen in one
    critical section. Wakeups come after unlock. The replay response
    reads `lease->state` under the lock.
- **2.3** Race-condition fix (category b). The losing side is
  `smb2_break_failed()` in `oplock.c:839`. Under `state_lock`, if the op
  is still `ACK_WAIT`, it forces `lease->state`/`level` to NONE, sets
  `op_state = NONE` and invalidates the durable fd.
  - Concrete interleaving: the ACK handler passes its unlocked
    `ACK_WAIT` check. The deadline expires and `smb2_break_failed()`
    sets everything to NONE. The ACK handler then writes `level = II`
    (or a lease R state) and answers success.
  - The opposite ordering also breaks: the server records NONE while the
    client was told it holds II/R.
  - Either way, the server's and client's caching state disagree. The
    client can keep cached data that the server will never break, which
    is a cache-coherency hazard.
- **2.4** The lock balance is correct:
  - Every `err_unlock`/`err_out` path is reached either inside the
    locked region or after an explicit unlock.
  - On the success path, `op_state` is set to NONE unconditionally. That
    is safe because the locked check already proved `ACK_WAIT`, so the
    state cannot be `CLOSING`.
  - `lease_update_oplock_levels()` only takes the spinlock
    `lease->lock`. The nesting state_lock → lease->lock is already used
    by `smb2_break_failed()`, and nothing in the tree takes them in the
    reverse order.
  - Small behaviour change: lease ACKs in `CLOSING` state now get
    STATUS_UNSUCCESSFUL. A remotely triggerable `pr_err` is also
    removed.

## Phase 3: Git history
- **3.1** Most of the ACK handler code comes from e2f34481b24db ("cifsd:
  add server-side procedures for SMB3", v5.15). The racing counterparts,
  `smb2_break_failed()` and `smb2_break_complete()`, arrived with the
  multi-channel break rework.
- **3.2** No Fixes: tag to follow.
- **3.3** Mainline series order, same author and reporter, all on
  2026-10-09:
  1. 6c483449b8499 (this commit)
  2. c0632d2010ffc "track delivery of queued TCP writes"
  3. 14ad1f21fbf05 "retry break notifications on another connection"

  Local 7.3.6 already has #2 as c814ae191f8ec and #3 as 06b9fb5c9cee9,
but not #1. The commit message of #3 says it publishes NONE early "so an
unsolicited ACK observes the completed level", which assumes the ACK
handlers read and update state under `state_lock`. That is what this
commit provides.
- **3.4** The author is the ksmbd maintainer.
- **3.5** Later mainline defe50d42de81 ("expire unacknowledged oplock
  breaks") changes the exact lines this commit creates
  (`opinfo->oplock_timeout_set = false;` inside the new locked section).
  So this commit is also a prerequisite for further ksmbd oplock fixes.

## Phase 4: Mailing list
- `b4 dig` failed ("Server returned an error" on every lore query). `lei
  q` timed out. I could not check review discussion, revisions or stable
  nominations.

## Phase 5: Code semantics
- **Callers:** `smb2_oplock_break()` dispatches to both handlers by
  StructureSize (24 or 36). It is the SMB2_OPLOCK_BREAK command handler,
  so any authenticated SMB client can reach it remotely.
- **Racing code paths:**
  - `smb2_break_wait()` deadline → `smb2_break_failed()`
  - `smb2_break_notify()` completion
  - The close path that sets `OPLOCK_CLOSING`
- **Similar pattern:** every other `op_state` transition in oplock.c
  (`oplock_break_set_ack_wait`, `smb2_break_complete`,
  `smb2_break_failed`, close) already takes `state_lock`. The ACK
  handlers were the one unserialized writer.

## Phase 6: This tree
- **6.1** Tree is v7.3.6 (`git describe`, Makefile 7.3.6). The local
  handlers match the patch's pre-image exactly. The racing
  `smb2_break_failed()` and `smb2_break_complete()` are present.
- **6.2** `git apply --check` succeeds: all hunks apply at a 60-line
  offset with no fuzz. `SMB2_LEASE_KEY_SIZE` is defined in
  `fs/smb/common/smb2pdu.h:1368`.
- **6.3** No other fix for this race is in the tree.

## Phase 7: Subsystem
- In-kernel SMB server; IMPORTANT tier (network-facing). Very active:
  dozens of ksmbd fixes landed in 7.3.y.

## Phase 8: Impact and risk
- **Who is affected:** ksmbd users whose clients use oplocks or leases.
- **Trigger:** a break ACK arriving at the same time as break timeout,
  failure or close. The window is narrow, but a remote client can choose
  when its ACK arrives.
- **Failure mode:** server and client disagree about oplock/lease state.
  The server then skips a break the client needs, so the client keeps
  stale cached data. Severity MEDIUM-HIGH (data coherency). It is not
  memory corruption.
- **Risk:** low. About 60 lines in two functions, the lock order is
  already established, nothing sleeps under the spinlock, and the series
  is tested upstream (in v7.4-rc1).

## Phase 9: Synthesis
**For backporting:**
- It is a real race in a network-reachable state machine.
- It is the missing first patch of a series whose later patches are
  already in 7.3.y.
- It applies cleanly.
- The author is the maintainer.
- Later fixes build on it.

**Against:**
- No crash report.
- The window is narrow.
- One minor protocol behaviour change: lease ACKs during CLOSING are now
  rejected.

**Unresolved:** the lore discussion could not be checked.

**Stable rules:**
1. Obviously correct and tested: PASS (lock balance checked, in
   v7.4-rc1).
2. Real bug: PASS.
3. Important: PASS (inconsistent caching state on the server; it also
   completes a partial series).
4. Small: PASS (+29/−35, one file).
5. No new features: PASS.
6. Applies to this tree: PASS.

**Exception category:** none applies.

## Verification
- [Phase 1] Parsed tags from `git show 6c483449b8499`: Reported-by Pan
  Guihua and maintainer SoB only.
- [Phase 2] Read the local `smb20_oplock_break_ack` and
  `smb21_lease_break_ack` (smb2pdu.c:11939 and 12099). They match the
  patch pre-image.
- [Phase 2] Read `smb2_break_failed`, `smb2_break_complete` and
  `smb2_break_notify` in oplock.c. All change state under `state_lock`,
  and `smb2_break_failed` overwrites levels/lease state.
- [Phase 2] `lease_update_oplock_levels` uses spinlock `lease->lock`.
  The only other `lease->lock` takers (oplock.c:59, 204, 217, 2532)
  never take `state_lock`, so there is no lock inversion.
- [Phase 3] `git log 14ad1f21fbf05 -3` gives the series order 6c48 →
  c0632d20 → 14ad1f21.
- [Phase 3] Local tree contains c814ae191f8ec (upstream c0632d2010ffc)
  and 06b9fb5c9cee9 (upstream 14ad1f21fbf05), but not 6c48.
- [Phase 3] git blame: the handler bodies mostly come from e2f34481b24db
  (initial ksmbd), with partial updates from b0148dc5625db and others.
- [Phase 3] `git show defe50d42de81` changes the lines 6c48 creates, so
  later fixes depend on it.
- [Phase 4] `b4 dig -c` failed with lore server errors, and `lei q`
  timed out. UNVERIFIED: review discussion, revisions, stable
  nomination.
- [Phase 6] `git describe HEAD` = v7.3.6; `git apply --check` applies
  cleanly at a 60-line offset.
- [Phase 6] `git describe --contains 6c483449b8499` = v7.4-rc1~91^2~41.
- UNVERIFIED: no runtime reproduction or compile test was done; the
  clean apply was checked and all identifiers the patch uses exist in
  this tree.

**YES**

 fs/smb/server/smb2pdu.c | 64 +++++++++++++++++++----------------------
 1 file changed, 29 insertions(+), 35 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index b0f996f630135..8da8ba5e0c32c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -12042,6 +12042,8 @@ static void smb20_oplock_break_ack(struct ksmbd_work *work)
 		return;
 	}
 
+	/* Serialize the level update with break completion and timeout. */
+	spin_lock(&opinfo->state_lock);
 	if (opinfo->op_state != OPLOCK_ACK_WAIT) {
 		ksmbd_debug(SMB, "unexpected oplock state 0x%x\n",
 			    opinfo->op_state);
@@ -12053,6 +12055,7 @@ static void smb20_oplock_break_ack(struct ksmbd_work *work)
 			rsp->Reserved2 = 0;
 			rsp->VolatileFid = volatile_id;
 			rsp->PersistentFid = persistent_id;
+			spin_unlock(&opinfo->state_lock);
 			ret = ksmbd_iov_pin_rsp(work, rsp,
 						 sizeof(struct smb2_oplock_break));
 			if (ret)
@@ -12109,6 +12112,9 @@ static void smb20_oplock_break_ack(struct ksmbd_work *work)
 		rsp_oplevel = req_oplevel;
 
 	opinfo->level = rsp_oplevel;
+	opinfo->op_state = OPLOCK_STATE_NONE;
+	spin_unlock(&opinfo->state_lock);
+	wake_up_interruptible_all(&opinfo->oplock_q);
 
 	rsp->StructureSize = cpu_to_le16(24);
 	rsp->OplockLevel = rsp_oplevel;
@@ -12120,18 +12126,15 @@ static void smb20_oplock_break_ack(struct ksmbd_work *work)
 	if (ret)
 		ksmbd_debug(SMB, "failed to pin oplock break response: %d\n",
 			    ret);
-	goto out;
+	goto out_no_state_change;
 
 err_out:
-	rsp->hdr.Status = status;
-	smb2_set_err_rsp(work);
-
-out:
-	spin_lock(&opinfo->state_lock);
 	if (opinfo->op_state != OPLOCK_CLOSING)
 		opinfo->op_state = OPLOCK_STATE_NONE;
 	spin_unlock(&opinfo->state_lock);
 	wake_up_interruptible_all(&opinfo->oplock_q);
+	rsp->hdr.Status = status;
+	smb2_set_err_rsp(work);
 out_no_state_change:
 	opinfo_put(opinfo);
 	ksmbd_fd_put(work, fp);
@@ -12165,7 +12168,7 @@ static void smb21_lease_break_ack(struct ksmbd_work *work)
 	struct smb2_lease_ack *req;
 	struct smb2_lease_ack *rsp;
 	struct oplock_info *opinfo;
-	int ret = 0;
+	int ret;
 	__le32 lease_state;
 	struct lease *lease;
 
@@ -12176,26 +12179,27 @@ static void smb21_lease_break_ack(struct ksmbd_work *work)
 	opinfo = lookup_lease_in_table(conn, req->LeaseKey);
 	if (!opinfo) {
 		ksmbd_debug(OPLOCK, "file not opened\n");
-		smb2_set_err_rsp(work);
 		rsp->hdr.Status = STATUS_UNSUCCESSFUL;
+		smb2_set_err_rsp(work);
 		return;
 	}
 	lease = opinfo->o_lease;
 
-	if (opinfo->op_state == OPLOCK_STATE_NONE) {
-		pr_err("unexpected lease break state 0x%x\n",
-		       opinfo->op_state);
-		if (smb3_hdr_replay(&req->hdr))
+	/* Publish NONE only after the lease state and all open levels are updated. */
+	spin_lock(&opinfo->state_lock);
+	if (opinfo->op_state != OPLOCK_ACK_WAIT) {
+		if (opinfo->op_state == OPLOCK_STATE_NONE &&
+		    smb3_hdr_replay(&req->hdr))
 			goto replay_rsp;
 		rsp->hdr.Status = STATUS_UNSUCCESSFUL;
-		goto err_out;
+		goto err_unlock;
 	}
 
 	if (!atomic_read(&opinfo->breaking_cnt)) {
 		if (smb3_hdr_replay(&req->hdr))
 			goto replay_rsp;
 		rsp->hdr.Status = STATUS_UNSUCCESSFUL;
-		goto err_out;
+		goto err_unlock;
 	}
 
 	if (check_lease_state(lease, req->LeaseState)) {
@@ -12203,40 +12207,29 @@ static void smb21_lease_break_ack(struct ksmbd_work *work)
 		ksmbd_debug(OPLOCK,
 			    "req lease state: 0x%x, expected state: 0x%x\n",
 			    req->LeaseState, lease->new_state);
-		goto err_out;
+		goto err_unlock;
 	}
 
 	lease_state = req->LeaseState;
 	lease->state = lease_state;
 	lease->new_state = SMB2_LEASE_NONE_LE;
 	lease_update_oplock_levels(lease);
-
-	rsp->StructureSize = cpu_to_le16(36);
-	rsp->Reserved = 0;
-	rsp->Flags = 0;
-	memcpy(rsp->LeaseKey, req->LeaseKey, 16);
-	rsp->LeaseState = lease_state;
-	rsp->LeaseDuration = 0;
-	ret = ksmbd_iov_pin_rsp(work, rsp, sizeof(struct smb2_lease_ack));
-	if (ret)
-		goto err_out;
-
-	spin_lock(&opinfo->state_lock);
-	if (opinfo->op_state != OPLOCK_CLOSING)
-		opinfo->op_state = OPLOCK_STATE_NONE;
+	opinfo->op_state = OPLOCK_STATE_NONE;
+	atomic_dec_if_positive(&opinfo->breaking_cnt);
 	spin_unlock(&opinfo->state_lock);
 	wake_up_interruptible_all(&opinfo->oplock_q);
-	atomic_dec_if_positive(&opinfo->breaking_cnt);
 	wake_up_interruptible_all(&opinfo->oplock_brk);
-	opinfo_put(opinfo);
-	return;
+	goto response;
 
 replay_rsp:
+	lease_state = lease->state;
+	spin_unlock(&opinfo->state_lock);
+response:
 	rsp->StructureSize = cpu_to_le16(36);
 	rsp->Reserved = 0;
 	rsp->Flags = 0;
-	memcpy(rsp->LeaseKey, req->LeaseKey, 16);
-	rsp->LeaseState = lease->state;
+	memcpy(rsp->LeaseKey, req->LeaseKey, SMB2_LEASE_KEY_SIZE);
+	rsp->LeaseState = lease_state;
 	rsp->LeaseDuration = 0;
 	ret = ksmbd_iov_pin_rsp(work, rsp, sizeof(struct smb2_lease_ack));
 	if (ret)
@@ -12244,10 +12237,11 @@ static void smb21_lease_break_ack(struct ksmbd_work *work)
 	opinfo_put(opinfo);
 	return;
 
+err_unlock:
+	spin_unlock(&opinfo->state_lock);
 err_out:
 	smb2_set_err_rsp(work);
 	opinfo_put(opinfo);
-	return;
 }
 
 /**
-- 
2.53.0

