Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916734;
	b=TEVy5zGxPzCnDqKUvzp4ESMfn/zbaay3C9CTKJ8StKbUBqs04HtgND3B3fc3Hze39DxK
	 NQyl103wAWWdCDZ0LMHbJF9Sh47zNTv51rx0+TxTamOaeiBeWOmgPQOXwhD8jg7oXJkeq
	 tbm1hG6aIbaIeu31ca2/Z8o9n80g19JArHf8O+YJClZdnxtVcfgjNGM7k/ihLEmANOToe
	 xgf966fmiB705w1p3JsBQpcxL9v0TCZ1/OP/bmfxtIYWoyRX5J1ReugIDDXhGKlhG1rj9
	 VCZWtwDxEz7RMvRVGV1FI2f6g9bA1GbBTkKJmfJ+BpVRcXYk29RKx6NFttyG+DQrKLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k62mGeZAxyOFfKKAelfEj0dbB5NFMUrKYZWNLD591EI=;
	b=Xli3wTNntSQiOy2HjmXERFK4GAeeaZcsh3rCWMbXWDprzNH7RqCNv1pism10WQqOygTZ
	 2bMtTMORjBT0OzECu0RfDijpraE9Rnt2ItqVTub9ZguxTZS8UDeUL3AC7lVlWXziseI+P
	 JmSB5WubHbbjF0lCNNyYi+wiVmsZ2IbRnmzzN20KWziGngTzoLGbUfQkL9YVDSmCk27Zk
	 IEK+M+uWhbbEqgLT8jmbmOTfDV6M88Y0uftbKOKO9rvFfpXBW51gnyl4JT80KcahvDtyo
	 KIGcgaz6ztADrbLA4+T6mwVFT290DBLgQGX/W8PzW63CWIYMXrPE5n23sVRlphHUxKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OrgESm2h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9C2606A31A;
	Thu, 10 Dec 2026 15:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OrgESm2h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8429B1F0092B;
	Thu, 10 Dec 2026 15:32:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916734;
	bh=k62mGeZAxyOFfKKAelfEj0dbB5NFMUrKYZWNLD591EI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OrgESm2hPC/7w+R1ZQWXGN2V1pbqzCEMjIthGxBBYdrTYGkAXfb5YS8MBMqiGYG7q
	 gsZ3t4V90wMoh1RUu6aU+lqMLVMIZpDF0mjfD7MsNyqM3gpYqZz/wtD5FTvvOF3A3z
	 xKBnzjc7/XwfMi70cpVF1FW34YEU2RLAcAeKyl0I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 441/502] nfsd: only check RPC_SIGNALLED() when restarting rpc_task
Date: Thu, 10 Dec 2026 14:39:49 +0100
Message-ID: <20261210134034.824432951@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jeff Layton <jlayton@kernel.org>

[ Upstream commit f049911b5b98feceb949430f33fb5d2c9c55833c ]

nfsd4_cb_sequence_done() currently checks RPC_SIGNALLED() when
processing the compound and releasing the slot. If RPC_SIGNALLED()
returns true, then that means that the client is going to be torn down.

Don't check RPC_SIGNALLED() after processing a successful reply. Check
it only before restarting the rpc_task. If it returns true, then requeue
the callback instead of restarting the task.

Also, handle rpc_restart_call() and rpc_restart_call_prepare() failures
correctly, by requeueing the callback.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
Stable-dep-of: 01c5d5f58a5d ("nfsd: RCU-protect cl_cb_session to fix use-after-free on session teardown")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 7c99db97fffd2..de58907b73bbb 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1205,8 +1205,8 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 		goto requeue;
 	case -NFS4ERR_DELAY:
 		cb->cb_seq_status = 1;
-		if (!rpc_restart_call(task))
-			goto out;
+		if (RPC_SIGNALLED(task) || !rpc_restart_call(task))
+			goto requeue;
 		rpc_delay(task, 2 * HZ);
 		return false;
 	case -NFS4ERR_BADSLOT:
@@ -1226,14 +1226,16 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 	nfsd41_cb_release_slot(cb);
 	dprintk("%s: freed slot, new seqid=%d\n", __func__,
 		session->se_cb_seq_nr);
-
-	if (RPC_SIGNALLED(task))
-		goto requeue;
-out:
 	return ret;
 retry_nowait:
-	rpc_restart_call_prepare(task);
-	goto out;
+	/*
+	 * RPC_SIGNALLED() means that the rpc_client is being torn down and
+	 * (possibly) recreated. Requeue the call in that case.
+	 */
+	if (!RPC_SIGNALLED(task)) {
+		if (rpc_restart_call_prepare(task))
+			return false;
+	}
 requeue:
 	nfsd4_requeue_cb(task, cb);
 	return false;
-- 
2.53.0



