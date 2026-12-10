Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915241;
	b=am9NY1SMTgn0i8WxkveMYnaydZOYCxTlAw8AuvanN609qvV3pVkKWTr6ML05D5+0dxbK
	 S5bOlQd5x28J7y8NSg7Ujz9/82Q2lNqZYrGAcnOHs5VpCkecPwe+tYylxg20m1yWObysd
	 poWehEAt5W3cFe773yHZ5eZ84sly6AgUdlmQLE4e2nyqoV21GbFULXcLDfu+zMi1OBZhF
	 S219MXkUf3FHRoJjXKSdyhnCKxFwRcUB5YcRgdwz/1TSBf3vp4UTn3gqgfcJR5cqtuyYk
	 NMLUL9lhS363cu9L9d+JgIkGG6e6iQew6WuYt/dG4XCpC2WjIdmbRXxZXw6MAtjknkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915241;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7EeJ052dShYiGo24TIkrO0XJUXa7WTsDoG9Opulxu/8=;
	b=sieuqT7NEEX484LtkCdEtSJ+D5mXl2fxCHunSi1MxUy93XjsDLdWHrv3KbzxAtfeHLYg
	 zucIKTL+Moh+46xa83gdW9mDw9NgqmUy3wbmqewzPTLqKjaOe/IvukXvdzBG+mjz3F+u2
	 oAcxgkE79YrWAHF692HglBsVSqJRGkiw5hmyfHk8jNJnP2Pr8jMswrh2QJyZXvOHHRExj
	 YQoUmL++bzGLlQYQpwiZ3wHr/eKVUJgwC2ufzIcwgP7P+dJUYIz94CiyLgCqpnzlGVyzp
	 jLWkXVBIddrTfj7bdlwEIvlM0ZKGvrJDqe4jHn9XsLYoRfVC6XsWg7b5ZSvqKoxxVxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wCFTehb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AC2606A31D;
	Thu, 10 Dec 2026 15:07:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2wCFTehb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7954B1F00936;
	Thu, 10 Dec 2026 15:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915241;
	bh=7EeJ052dShYiGo24TIkrO0XJUXa7WTsDoG9Opulxu/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2wCFTehb4c9tpQJg/nlOb9d0umUiLq1kJCAELY25Vdkxh+vWsfwNvNWkq8j8VOW3r
	 H44ssbMFZ+zFA+/PRYXXFVGkiz4UfI3mnfRA3aTBdLIDPi6fLyRKjtQLUY4MyqPiZL
	 RLT0jnjb2LJAO1EeGuUqTOVdY7SMY12i/OF/117o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 516/592] nfsd: lift NFSv4.0 handling out of nfsd4_cb_sequence_done()
Date: Thu, 10 Dec 2026 14:39:47 +0100
Message-ID: <20261210134045.308513117@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jeff Layton <jlayton@kernel.org>

[ Upstream commit 6c1cefb84b3dee08e94b6908617f23f3fcc045e9 ]

It's a bit strange to call nfsd4_cb_sequence_done() on a callback with no
CB_SEQUENCE. Lift the handling of restarting a call into a new helper,
and move the handling of NFSv4.0 into nfsd4_cb_done().

Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
[ sashal: Kept upstream's fall-through in nfsd4_cb_done() after nfsd4_requeue_cb() for a signalled NFSv4.0 callback, with context adjusted to the older cb_sequence_done structure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 48 +++++++++++++++++++++++-------------------
 1 file changed, 26 insertions(+), 22 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 763dfe8ddc154..acfc31feccb4b 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1008,6 +1008,17 @@ static bool nfsd4_queue_cb(struct nfsd4_callback *cb)
 	return queue_work(clp->cl_callback_wq, &cb->cb_work);
 }
 
+static void nfsd4_requeue_cb(struct rpc_task *task, struct nfsd4_callback *cb)
+{
+	struct nfs4_client *clp = cb->cb_clp;
+
+	if (!test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags)) {
+		trace_nfsd_cb_restart(clp, cb);
+		task->tk_status = 0;
+		cb->cb_need_restart = true;
+	}
+}
+
 static void nfsd41_cb_inflight_begin(struct nfs4_client *clp)
 {
 	atomic_inc(&clp->cl_cb_inflight);
@@ -1268,22 +1279,6 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 	struct nfsd4_session *session;
 	bool ret = false;
 
-	if (!clp->cl_minorversion) {
-		/*
-		 * If the backchannel connection was shut down while this
-		 * task was queued, we need to resubmit it after setting up
-		 * a new backchannel connection.
-		 *
-		 * Note that if we lost our callback connection permanently
-		 * the submission code will error out, so we don't need to
-		 * handle that case here.
-		 */
-		if (RPC_SIGNALLED(task))
-			goto requeue;
-
-		return true;
-	}
-
 	if (!cb->cb_holds_slot)
 		goto requeue;
 
@@ -1359,11 +1354,7 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 	rpc_restart_call_prepare(task);
 	goto out;
 requeue:
-	if (!test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags)) {
-		trace_nfsd_cb_restart(clp, cb);
-		task->tk_status = 0;
-		cb->cb_need_restart = true;
-	}
+	nfsd4_requeue_cb(task, cb);
 	return false;
 }
 
@@ -1374,8 +1365,21 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 
 	trace_nfsd_cb_rpc_done(clp);
 
-	if (!nfsd4_cb_sequence_done(task, cb))
+	if (!clp->cl_minorversion) {
+		/*
+		 * If the backchannel connection was shut down while this
+		 * task was queued, we need to resubmit it after setting up
+		 * a new backchannel connection.
+		 *
+		 * Note that if we lost our callback connection permanently
+		 * the submission code will error out, so we don't need to
+		 * handle that case here.
+		 */
+		if (RPC_SIGNALLED(task))
+			nfsd4_requeue_cb(task, cb);
+	} else if (!nfsd4_cb_sequence_done(task, cb)) {
 		return;
+	}
 
 	if (cb->cb_status) {
 		WARN_ONCE(task->tk_status, "cb_status=%d tk_status=%d",
-- 
2.53.0



