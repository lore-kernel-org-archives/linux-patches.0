Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915260;
	b=laZWCPekv+nG+1MTCiUJWUJuILacYF1oo2lykvjgUrKEuBU7iHP9oGXBUrMqMIfMMD1K
	 mSnS7LzJOLWkvq+kyHwKBh8v8mARsVY1hOjAGZg/JUa6RKPAaugpxufpPf23ymyW6OxAp
	 AIG/NjUAffEXu2fbWm+ohPpKACNnO593KjV9Fk/skrb1J37wou84qGde8H5/Kgjc5ce0b
	 /pBnUWzNEHp5xkx/q9hqGci5G0yeI1sSNc2jxUOyPdoHEWaNSE/2oiC00nQV7/tjT9s8m
	 dgG5rRG6nCj/HHA8/hiPG94h2KNIeA3W0aYaSGOvWQ21NIARBfeYVLSS87kIgIpp+AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E4wMwaD/2VKGmm1dUmvFpCZ5YmL5MKt+mzJHP42MsbE=;
	b=S2oOM5gd+e4X9vJX0vRah0heRIFW7ey0/oWgXCWI80YdfQtQohHG84jpaKy5PCB4nvfR
	 eUDfJQHPLdN3JgNP5hgqwu6V1isY4oF1/Nkv73YQzcyWHXW8mXksmVuiU82OXiTsdgUvH
	 5MN9JI0++daTYAg5//pVk3Ghfo+UNIGGXfKD08IwuIVkKwmp2Mf5QK6xJYKwe2TugNM/d
	 u6bMwzLpbDVwhhP4iCinBf90aQKRN29faeS2/RgSRDbt+DEV+rv1UaYJEzhNnyeQobZhJ
	 vOXvFihgzZMSPSxaCBbMNmzVwUAHMQCw149PGKcNaXdeL4vR3vhGOB5KVsSu25ytJgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tywCZ3b+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37B5606A31D;
	Thu, 10 Dec 2026 15:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tywCZ3b+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1118C1F0092B;
	Thu, 10 Dec 2026 15:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915260;
	bh=E4wMwaD/2VKGmm1dUmvFpCZ5YmL5MKt+mzJHP42MsbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tywCZ3b+83z+6w933V2GDJHP5C7a2OyfB85PW4jP29IdDQXWN4BetDD2Kc6rl/7PM
	 JWL6BOxxe/35pRCc9fCJm3dmt0ZZ2FWS++G243STd3z83t9M9iqJa+owPl/1sv8ErJ
	 SMabcbSNOVJCE8I0KTnkS6ddkuu3+2Zu2/yRiAEs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 512/592] nfsd: prepare nfsd4_cb_sequence_done() for error handling rework
Date: Thu, 10 Dec 2026 14:39:43 +0100
Message-ID: <20261210134045.212908307@linuxfoundation.org>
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

[ Upstream commit 1c2d0957dc66620338eba63e0267122b6e2175cc ]

There is only one case where we want to proceed with processing the rest
of the CB_COMPOUND, and that's when the cb_seq_status is 0. Make the
default return value be false, and only set it to true in that case.

Rename the "need_restart" label to "requeue", to better indicate that
it's being requeued to the workqueue.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
[ sashal: Adapted the upstream logic to this tree's RCU and cb_holds_slot structure, resolving context conflicts without changing the commit's behavior. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 47cfd4bd4ecc4..763dfe8ddc154 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1261,11 +1261,12 @@ static void nfsd4_cb_prepare(struct rpc_task *task, void *calldata)
 	rpc_call_start(task);
 }
 
+/* Returns true if CB_COMPOUND processing should continue */
 static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback *cb)
 {
 	struct nfs4_client *clp = cb->cb_clp;
 	struct nfsd4_session *session;
-	bool ret = true;
+	bool ret = false;
 
 	if (!clp->cl_minorversion) {
 		/*
@@ -1278,19 +1279,19 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 		 * handle that case here.
 		 */
 		if (RPC_SIGNALLED(task))
-			goto need_restart;
+			goto requeue;
 
 		return true;
 	}
 
 	if (!cb->cb_holds_slot)
-		goto need_restart;
+		goto requeue;
 
 	rcu_read_lock();
 	session = rcu_dereference(clp->cl_cb_session);
 	if (!session) {
 		rcu_read_unlock();
-		goto need_restart;
+		goto requeue;
 	}
 
 	/* This is the operation status code for CB_SEQUENCE */
@@ -1305,11 +1306,11 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 		 * (sequence ID, cached reply) MUST NOT change.
 		 */
 		++session->se_cb_seq_nr;
+		ret = true;
 		break;
 	case -ESERVERFAULT:
 		++session->se_cb_seq_nr;
 		nfsd4_mark_cb_fault(cb->cb_clp);
-		ret = false;
 		break;
 	case 1:
 		/*
@@ -1321,16 +1322,14 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 		fallthrough;
 	case -NFS4ERR_BADSESSION:
 		nfsd4_mark_cb_fault(cb->cb_clp);
-		ret = false;
 		rcu_read_unlock();
-		goto need_restart;
+		goto requeue;
 	case -NFS4ERR_DELAY:
 		cb->cb_seq_status = 1;
 		if (!rpc_restart_call(task)) {
 			rcu_read_unlock();
 			goto out;
 		}
-
 		rpc_delay(task, 2 * HZ);
 		rcu_read_unlock();
 		return false;
@@ -1353,14 +1352,13 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 	rcu_read_unlock();
 
 	if (RPC_SIGNALLED(task))
-		goto need_restart;
+		goto requeue;
 out:
 	return ret;
 retry_nowait:
-	if (rpc_restart_call_prepare(task))
-		ret = false;
+	rpc_restart_call_prepare(task);
 	goto out;
-need_restart:
+requeue:
 	if (!test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags)) {
 		trace_nfsd_cb_restart(clp, cb);
 		task->tk_status = 0;
-- 
2.53.0



