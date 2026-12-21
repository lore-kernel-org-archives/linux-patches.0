Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873225;
	b=nXBWiEdA5tkR7wn5DmndU5IrLZRR/qEqAazf6ZgZ4Hv6oA/w/ife8jgB1YfTqsAp+hNc
	 NXjZr7wajxN5Im4wJonMmfYz17SIMFTsH2algVKaqIBuA2FU9yzbowxk45kMR0d8O25bI
	 bkRMXS3kf23xujzfHSknLn0dggyL7Vk33yU/jDrhKktbg1TE4EO2ZRvVsxVOEJjNr7C+J
	 4xPGp7lJDxWoQuMhEm96rzVo9oJjlmVp5OW22u1KXiglK8UAgNNvf9PJ6oepp4lPxU5CJ
	 ry8F+1fQc0QHzdZeJFcHR643txVRfC41U5VHmGsw+4qDhEE/EB4DpJWYvAyjFP8sqeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ZYDN+QNtH/CaL4Ils8mekm3J5T1N+Y6cN2EZtz0zzPE=;
	b=gCu7IFgbx+3Lgph4/AQ+sw6dImSBRYEN/owVsQr3RCFK9rFZmCfzI93ex5Xz2A0L9TTY
	 y8UEUCar1ZZJBEJkbJI1PV4xGzBKYbjFiLJpZR79ff7sFZJPGbt/c+8utnEZOPwE0kDNv
	 OQ7xyWmG+jvyCBjJ1z2rWMSosXK+1ojj9OE4YLjrcA8mT6JdpDcH7N2VHwknr74Soqgla
	 0gfWfIBZDx2C9BDw5pRmuVCN2Su9egb16/vH3XQrxz0wGHWrIvDkrIxyDa/b7fHcsBuq9
	 hMd6HA7cgJAQkebUS+SV2vwDV1iWNLi2NQbtdgO6XkCAR0F+FhLfK8zDZvD6aL35TZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auiBrDZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91F4606A6A4;
	Mon, 21 Dec 2026 17:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auiBrDZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9481F000E4;
	Mon, 21 Dec 2026 17:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873224;
	bh=ZYDN+QNtH/CaL4Ils8mekm3J5T1N+Y6cN2EZtz0zzPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=auiBrDZEpTAxiDlHnDUkt00G8vhqJNSbeZJTnR5bS2nZ1yUI+O0eVp0QFhfeAzAHA
	 oczU9Y0KJ3+4kIoIhmTJ5xbyanryNiC2vscEhOTQwe4jFlHtPCWuTuaokhWZb/iOAN
	 DKdbVOeOCuxmeAN69wjidc7At77CjhLT3CG+lecZZC1Z3KjXno58zusg3CUqfgZQ/W
	 KjBVAxZNMhpsUla2L9OOFfeVWjkKhOsEebpqVgQAoKTpV8/xgkbMdZuM4825f/mGrM
	 C3JlQgJ/dNPI3Q1PXtbHPSi1/PcBWTNMerPwnDtN4I7j/sjZYyHOH0lApuVmqLieUN
	 Zzs6EtWFPODrw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Pan Guihua <pan.guihua@datatom.com>,
	Sasha Levin <sashal@kernel.org>,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ksmbd: release connection lock while draining old session
Date: Mon, 21 Dec 2026 11:48:51 -0500
Message-ID: <20261221171316.1184659-16-sashal@kernel.org>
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

[ Upstream commit a5003e47a9e68c0944c1681ba64c81dfbb8b34bc ]

Previous-session teardown waits for requests on the old channels. Holding
srv_mutex during that wait can block their responses and prevent the drain
from completing.

Record the previous session ID during authentication, finish using the
request's authentication state, and release srv_mutex while the old
session drains. Keep the response binding decision in the work item because
signing and preauthentication hashing run after the drain.

Reported-by: Pan Guihua <pan.guihua@datatom.com>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# ksmbd: release connection lock while draining old session (upstream
a5003e47a9e68), evaluated for 7.3.6

**Verdict: backport to this tree.** The function that tears down the
previous session holds three locks while it waits up to about 120
seconds for the old session's requests to finish. One of those locks is
the global session table lock, which other requests need before they can
finish, so the wait can never succeed. The result is a stall of about 2
minutes on the connection, and on the server for anything that needs
that lock, and the old session is not cleaned up afterwards. The patch
has no Cc: stable tag and no Fixes: tag. It does not apply as-is, but a
3-way merge is clean.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `ksmbd` (fs/smb/server). The verb is
  "release … while draining", which is a fix for a lock held across a
  blocking wait.
- **1.2 Tags.**
  - Reported-by: Pan Guihua <pan.guihua@datatom.com>, so a real user hit
    it.
  - Signed-off-by: Namjae Jeon, the ksmbd maintainer.
  - There is no Fixes:, Link:, Tested-by:, Reviewed-by: or Cc: stable
    tag.
- **1.3 Body.** Tearing down the previous session waits for requests on
  the old channels to finish. Holding `srv_mutex` during that wait
  blocks their responses, so the drain cannot complete. The fix:
  - records the previous session ID during authentication;
  - finishes all use of the connection's authentication state first;
  - releases the locks for the duration of the wait;
  - keeps this request's "binding" decision in the work item, because
    response signing and preauth hashing run after the drain.
- **1.4 Hidden fix?** No. It is openly a fix for a lock held across a
  blocking wait.

## Phase 2: Diff analysis

- **2.1 Scope.** 3 files, +49/−24.
  - `ksmbd_work.h`: one new bit field, `session_setup_binding`.
  - `user_session.c`: `destroy_previous_session()` gains 15 lines.
  - `smb2pdu.c`: changes in `ntlm_authenticate()`, `krb5_authenticate()`
    (both variants), `smb2_sess_setup()`, `smb3_set_sign_rsp()` and
    `smb3_preauth_hash_rsp()`.
- **2.2 Before → after.**
  - **Before:** `destroy_previous_session()` is called from inside
    `*_authenticate()`. At that point it holds the connection's
    `srv_mutex` (taken by its caller), the global `sessions_table_lock`
    (write) and `conn->session_lock` (write). It then calls
    `ksmbd_conn_wait_idle_sess()`, which loops on 1-second timed waits
    up to 120 times.
  - **After:** the authenticate functions only record
    `PreviousSessionId`. `smb2_sess_setup()` calls
    `destroy_previous_session()` after mechToken is freed and the
    error/response handling is done. `destroy_previous_session()` takes
    a reference on the old session, drops all three locks while it
    waits, then retakes them in the original order (srv_mutex →
    sessions_table_lock → session_lock). The new-session state change
    (`set_good` / `SESSION_VALID`) moves after the drain. Signing and
    preauth hashing use the binding flag saved in the work item instead
    of `conn->binding`, which another request could change while the
    mutex is released.
- **2.3 Bug mechanism: a lock held across a wait that needs that lock to
  finish.**
  - `req_running` is decremented only after `ksmbd_conn_write()`
    (server.c:371, then 389).
  - `ksmbd_conn_write()` takes `srv_mutex` (connection.c:536–539). So
    when the old session is bound to the current connection, its in-
    flight requests can never send their responses.
  - On other connections, in-flight requests that send oplock/lease
    breaks go through `smb2_break_collect_channels()`, which calls
    `ksmbd_session_lookup_slowpath()` and
    `ksmbd_session_get_channels()`. Both take `sessions_table_lock` for
    read (oplock.c:938/979), and `destroy_previous_session()` holds it
    for write.
  - Either way the wait runs out its 120 one-second retries, returns
    `-EIO`, and the old session is restored to GOOD instead of being
    destroyed. Meanwhile, slow-path session lookups, oplock breaks and
    new session registrations on every connection are blocked.
- **2.4 Quality.**
  - The new pattern copies one that already exists in this tree:
    `smb2_session_logoff()` releases the connection lock before
    `ksmbd_conn_wait_idle_sess()` (smb2pdu.c:3240–3262, from
    d12168084c8c1).
  - Concurrent teardown of the same session is still excluded by the
    `tearing_down` flag, and the session is pinned with
    `ksmbd_user_session_get`/`put` while the locks are dropped.
  - **Risk:** while the mutex is released, other requests on the same
    connection can run, which is why the binding decision is saved in
    the work item. Upstream accepted that trade-off and has no follow-up
    fix.

## Phase 3: Git history

- **3.1 Blame.** The wait inside `destroy_previous_session()` came from
  76e98a158b207 (v6.11-rc5). The current form came from c50e628122aed
  and d12168084c8c1 (v7.3-rc2). The bug is present in 7.3.6.
- **3.2 Fixes: tag.** None. The logically related commit is
  76e98a158b207, which is in this tree.
- **3.3 Related commits.** d12168084c8c1, the sibling logoff fix that
  already drops the lock, is in this tree. Upstream, the commits around
  a5003e47 are unrelated oplock/lease work, and there is no "patch X/Y"
  marking. The patch stands alone. Upstream's current
  `destroy_previous_session()` is identical to what this patch produces,
  and nothing upstream references a5003e47 with a Fixes: tag.
- **3.4 Author.** Namjae Jeon, the ksmbd maintainer, who wrote most of
  the recent ksmbd session fixes.
- **3.5 Dependencies.** Every symbol the patch uses exists here:
  - `ksmbd_user_session_get` and `ksmbd_user_session_put`
    (user_session.c:883/888)
  - `ksmbd_conn_lock` and `ksmbd_conn_unlock` (connection.h:253–254,
    already included by user_session.c)
  - `ksmbd_conn_wait_idle_sess(conn, sess)`
  - the `WRITE_ONCE(tearing_down)` context

## Phase 4: Mailing list

- `b4 dig -c a5003e47a9e68` failed: lore returned "Server returned an
  error" on every match method.
- `lei q` by subject returned nothing useful (my first query was mis-
  quoted and matched unrelated mail; the corrected query matched
  nothing).
- I found no review thread, stable nomination or objection. All of this
  is unverified.

## Phase 5: Semantics and reachability

- **Callers.** `destroy_previous_session()` is reached only from SMB2
  SESSION_SETUP (NTLMSSP Authenticate or Kerberos) when
  `PreviousSessionId` is non-zero and differs from the current session.
- **Trigger.** A client sends that on reconnect, and it must
  authenticate with the same user and password as the old session.
- **Reach.** Requests come in over the network from an authenticated
  client. While the wait runs, slow-path lookups for secondary channels
  and oplock/lease breaks stall across the whole server.
- **Similar pattern.** The LOGOFF path was already fixed the same way.

## Phase 6: This tree

- **6.1** `git describe` gives v7.3.6. The buggy code is at
  user_session.c:927–972, and the callers are at smb2pdu.c:2385 and
  2481.
- **6.2** `git apply --check` fails on context only:
  - work.h has extra fields here;
  - user_session.c uses `WRITE_ONCE`;
  - `smb2_sess_setup()` has extra locals here (`prev_sess` /
    `installed`).

  A `git merge-file` of each file (upstream parent as base, HEAD as
ours, a5003e47 as theirs) gave 0 conflicts and the same +2, +15 and
+32/−24 changes as upstream. The new block lands right before the final
`ksmbd_conn_unlock(conn)`. A dependency-free backport is
straightforward.
- **6.3** No other fix for this problem is in the tree.

## Phase 7: Subsystem

- ksmbd is the in-kernel SMB server, used by NAS and storage appliances;
  the reporter is from a storage vendor. Importance: IMPORTANT, not
  core.
- The subsystem is very active, and 7.3.y takes many ksmbd fixes (230
  ksmbd commits since v7.2 in this tree).

## Phase 8: Impact and risk

- **Who is affected:** systems running ksmbd.
- **Trigger:** a client reconnects with `PreviousSessionId` while the
  old session still has in-flight requests. That is normal Windows
  reconnect behaviour after a network blip.
- **Failure:**
  - SESSION_SETUP hangs for about 2 minutes;
  - the connection's responses are blocked;
  - oplock breaks and slow-path session lookups stall server-wide;
  - afterwards the old session is not cleaned up, so its open files and
    locks stay held.

  An authenticated client can repeat this. Severity is HIGH: a hang or
denial of service, not memory corruption.
- **Risk:** low to medium. About 50 lines of locking change in session
  setup, same as upstream, with no fixes needed upstream since it landed
  on 2026-10-09.

## Phase 9: Synthesis

**For backporting:**
- It fixes a real, reported stall in a network-facing server.
- It comes from the maintainer.
- It follows the same pattern already used for LOGOFF in this tree.
- The 3-way merge is clean and it needs no other commits.
- The buggy code is present in this tree.

**Against backporting:**
- The locking change opens a window where other requests on the same
  connection can run during session setup.
- There is no Cc: stable tag and no review thread was found.

**Unresolved:**
- The lore discussion (lore lookups failed).
- I did not compile the merged result.

**Stable rules checklist:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (from code review; matches the
LOGOFF pattern; in mainline about 7 weeks) |
| 2 | Fixes a real bug | PASS (Reported-by) |
| 3 | Important issue | PASS (stall of the connection and of server-wide
lookups and breaks; old session not cleaned up) |
| 4 | Small and contained | PASS (+49/−24, ksmbd only) |
| 5 | No new features | PASS (one internal bit field) |
| 6 | Applies to this tree | PASS (3-way merge clean, context-only
differences) |

There is no exception category; this is a straight bug fix.

## Verification

- [Phase 1] Read the message from `git show a5003e47a9e68` (linus-next):
  Reported-by, the maintainer's SoB, no other tags.
- [Phase 2] Read the diff: +49/−24 across 3 files.
- [Phase 2] Confirmed `req_running` is decremented only after
  `ksmbd_conn_write()` (server.c:371/389).
- [Phase 2] Confirmed `ksmbd_conn_write()` takes `srv_mutex`
  (connection.c:536–542).
- [Phase 2] Confirmed the wait gives up after 120 one-second waits
  (connection.c:483–506).
- [Phase 2] Confirmed `sessions_table_lock` is taken for read by the
  oplock-break path (oplock.c:938/979, user_session.c:807/832).
- [Phase 3] `git blame`: the wait came from 76e98a158b207 (v6.11-rc5),
  c50e628122aed and d12168084c8c1, all in this tree.
- [Phase 3] Prerequisite subjects matched exactly in v7.2..HEAD.
- [Phase 3] Upstream `destroy_previous_session()` in linus-next is
  identical to the patched version; no later commit references a5003e47.
- [Phase 3] d12168084c8c1 (in v7.3-rc2) drops the connection lock before
  the same wait in `smb2_session_logoff()` (smb2pdu.c:3240–3262).
- [Phase 4] `b4 dig` failed (lore error) and `lei` found no thread:
  UNVERIFIED.
- [Phase 6] `git describe` gives v7.3.6.
- [Phase 6] `git apply --check` fails on context only; `git merge-file`
  on all 3 files gave 0 conflicts with the intended hunks in the right
  places.
- [Phase 6] The helpers the patch uses exist here
  (user_session.c:883/888, connection.h:253–254).
- UNVERIFIED: whether the backported tree builds.
- UNVERIFIED: whether the reporter hit the same-connection case or the
  sessions_table_lock case.

**YES**

 fs/smb/server/ksmbd_work.h        |  2 ++
 fs/smb/server/mgmt/user_session.c | 15 +++++++++
 fs/smb/server/smb2pdu.c           | 56 ++++++++++++++++++-------------
 3 files changed, 49 insertions(+), 24 deletions(-)

diff --git a/fs/smb/server/ksmbd_work.h b/fs/smb/server/ksmbd_work.h
index be98a2c3be770..c735f5cc0f459 100644
--- a/fs/smb/server/ksmbd_work.h
+++ b/fs/smb/server/ksmbd_work.h
@@ -97,6 +97,8 @@ struct ksmbd_work {
 	/* A related command failed because there was no FileId to inherit. */
 	bool				compound_fid_missing:1;
 	bool				session_setup_reauth:1;
+	/* Retain the binding decision for response signing and preauth hashing. */
+	bool				session_setup_binding:1;
 
 	unsigned int                    remote_key;
 	/* cancel works */
diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 260fc07709c46..15662fd745abb 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -929,6 +929,7 @@ void destroy_previous_session(struct ksmbd_conn *conn,
 {
 	struct ksmbd_session *prev_sess;
 	struct ksmbd_user *prev_user;
+	bool pinned = false;
 	int err;
 
 	down_write(&sessions_table_lock);
@@ -951,9 +952,21 @@ void destroy_previous_session(struct ksmbd_conn *conn,
 	}
 	WRITE_ONCE(prev_sess->tearing_down, true);
 	up_write(&prev_sess->chann_lock);
+	ksmbd_user_session_get(prev_sess);
+	pinned = true;
+	up_write(&conn->session_lock);
+	up_write(&sessions_table_lock);
 
 	ksmbd_all_conn_set_status(prev_sess, KSMBD_SESS_NEED_RECONNECT);
+	/*
+	 * The caller has finished using the connection's authentication state.
+	 * Drop srv_mutex so drained requests can write their responses.
+	 */
+	ksmbd_conn_unlock(conn);
 	err = ksmbd_conn_wait_idle_sess(conn, prev_sess);
+	ksmbd_conn_lock(conn);
+	down_write(&sessions_table_lock);
+	down_write(&conn->session_lock);
 	if (err) {
 		down_write(&prev_sess->chann_lock);
 		WRITE_ONCE(prev_sess->tearing_down, false);
@@ -970,6 +983,8 @@ void destroy_previous_session(struct ksmbd_conn *conn,
 out:
 	up_write(&conn->session_lock);
 	up_write(&sessions_table_lock);
+	if (pinned)
+		ksmbd_user_session_put(prev_sess);
 }
 
 static bool ksmbd_preauth_session_id_match(struct preauth_session *sess,
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 8da8ba5e0c32c..d8ad2b3514795 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2292,14 +2292,14 @@ static struct ksmbd_user *session_user(struct ksmbd_conn *conn,
 
 static int ntlm_authenticate(struct ksmbd_work *work,
 			     struct smb2_sess_setup_req *req,
-			     struct smb2_sess_setup_rsp *rsp)
+			     struct smb2_sess_setup_rsp *rsp,
+			     u64 *previous_session_id)
 {
 	struct ksmbd_conn *conn = work->conn;
 	struct ksmbd_session *sess = work->sess;
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key : sess->sess_key;
-	u64 prev_id;
 	bool binding = conn->binding;
 	int sz, rc;
 
@@ -2375,9 +2375,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		}
 	}
 
-	prev_id = le64_to_cpu(req->PreviousSessionId);
-	if (prev_id && prev_id != sess->id)
-		destroy_previous_session(conn, sess->user, prev_id);
+	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
@@ -2439,7 +2437,8 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 #ifdef CONFIG_SMB_SERVER_KERBEROS5
 static int krb5_authenticate(struct ksmbd_work *work,
 			     struct smb2_sess_setup_req *req,
-			     struct smb2_sess_setup_rsp *rsp)
+			     struct smb2_sess_setup_rsp *rsp,
+			     u64 *previous_session_id)
 {
 	struct ksmbd_conn *conn = work->conn;
 	struct ksmbd_session *sess = work->sess;
@@ -2448,7 +2447,6 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char reauth_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key :
 		(work->session_setup_reauth ? reauth_key : sess->sess_key);
-	u64 prev_sess_id;
 	bool binding = conn->binding;
 	int in_len, out_len;
 	int retval;
@@ -2470,10 +2468,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	/* Check previous session */
-	prev_sess_id = le64_to_cpu(req->PreviousSessionId);
-	if (prev_sess_id && prev_sess_id != sess->id)
-		destroy_previous_session(conn, sess->user, prev_sess_id);
+	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
@@ -2542,7 +2537,8 @@ static int krb5_authenticate(struct ksmbd_work *work,
 #else
 static int krb5_authenticate(struct ksmbd_work *work,
 			     struct smb2_sess_setup_req *req,
-			     struct smb2_sess_setup_rsp *rsp)
+			     struct smb2_sess_setup_rsp *rsp,
+			     u64 *previous_session_id)
 {
 	return -EOPNOTSUPP;
 }
@@ -2558,6 +2554,8 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	bool installed = false;
 	struct negotiate_message *negblob;
 	unsigned int negblob_len, negblob_off;
+	u64 previous_session_id = 0;
+	bool authenticated = false;
 	int rc = 0;
 
 	ksmbd_debug(SMB, "Received smb2 session setup request\n");
@@ -2754,14 +2752,11 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
 		if (conn->preferred_auth_mech &
 				(KSMBD_AUTH_KRB5 | KSMBD_AUTH_MSKRB5)) {
-			rc = krb5_authenticate(work, req, rsp);
+			rc = krb5_authenticate(work, req, rsp, &previous_session_id);
 			if (rc)
 				goto out_err;
 
-			if (!ksmbd_conn_need_reconnect(conn)) {
-				ksmbd_conn_set_good(conn);
-				sess->state = SMB2_SESSION_VALID;
-			}
+			authenticated = true;
 		} else if (conn->preferred_auth_mech == KSMBD_AUTH_NTLMSSP) {
 			if (negblob->MessageType == NtLmNegotiate) {
 				rc = ntlm_negotiate(work, negblob, negblob_len, rsp);
@@ -2770,14 +2765,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
 				rsp->hdr.Status =
 					STATUS_MORE_PROCESSING_REQUIRED;
 			} else if (negblob->MessageType == NtLmAuthenticate) {
-				rc = ntlm_authenticate(work, req, rsp);
+				rc = ntlm_authenticate(work, req, rsp,
+						       &previous_session_id);
 				if (rc)
 					goto out_err;
 
-				if (!ksmbd_conn_need_reconnect(conn)) {
-					ksmbd_conn_set_good(conn);
-					sess->state = SMB2_SESSION_VALID;
-				}
+				authenticated = true;
 				if (conn->binding) {
 					struct preauth_session *preauth_sess;
 
@@ -2910,6 +2903,21 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 	}
 
+	work->session_setup_binding = conn->binding;
+	if (authenticated) {
+		/*
+		 * Draining the previous session drops srv_mutex. Finish using the
+		 * connection's authentication state and free mechToken first, and
+		 * retain this request's binding decision for response processing.
+		 */
+		if (previous_session_id && previous_session_id != sess->id)
+			destroy_previous_session(conn, sess->user, previous_session_id);
+		if (!ksmbd_conn_need_reconnect(conn)) {
+			ksmbd_conn_set_good(conn);
+			sess->state = SMB2_SESSION_VALID;
+		}
+	}
+
 	ksmbd_conn_unlock(conn);
 
 	/*
@@ -12751,7 +12759,7 @@ void smb3_set_sign_rsp(struct ksmbd_work *work)
 	hdr = ksmbd_resp_buf_curr(work);
 
 	if (command == SMB2_SESSION_SETUP_HE &&
-	    (!conn->binding || hdr->Status != STATUS_SUCCESS)) {
+	    (!work->session_setup_binding || hdr->Status != STATUS_SUCCESS)) {
 		signing_key = work->sess->smb3signingkey;
 	} else {
 		chann = lookup_chann_list(work->sess, work->conn);
@@ -12800,7 +12808,7 @@ void smb3_preauth_hash_rsp(struct ksmbd_work *work)
 	if (le16_to_cpu(rsp->Command) == SMB2_SESSION_SETUP_HE && sess) {
 		ksmbd_conn_lock(conn);
 
-		if (conn->binding) {
+		if (work->session_setup_binding) {
 			struct preauth_session *preauth_sess;
 
 			preauth_sess = ksmbd_preauth_session_lookup(conn, sess->id);
-- 
2.53.0

