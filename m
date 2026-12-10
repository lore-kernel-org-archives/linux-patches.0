Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915249;
	b=HW5Bf3BK1gkAENnEhGmL+9Kj2a6u3g8Z/eS8vV7r5+wm09AuHQYMXu8bwW4uw3FyomiB
	 jsG4ZPxCJ4rjW+j8cJ1WcmALKIPjks5rBUKPm8Pt2D1niz0QW1uvNd+FbEoqwR6nB9ifs
	 ThMhc0CeDZXuniH+ImAvkAqQyw5mH0+ZN1g1pt2u0taYBXYx6zWB/yxyd1hfHaKsrPFDH
	 KOBniBYK5OuVWaiJiDiYCdSu2y6IVAyVRKeibU1JhlaHZN8UHGw2N47a+XTchYAB2qr4C
	 GHBOm8ZdN8F1g8c4qIlyiiQm7fadHQSg3uajsJnjMEjJjyXCyUxiaX56PovVcarA69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915249;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d5ZtocLlxOcYDfuvsJNvg1D3gn3oSUX32V21jwsEdL8=;
	b=SoLgCPk7OhmxmanN1yy79mt4x8JIJZa3y5hrDcZe/BR4aqA5C3OWKaeQMkFl3TheU0u8
	 JunZtqR8T+ya6Wsm9mm1rbOz8seGNOEtFay+rFU/yMHY+bgNsYWZALtaeGdhR/1Fvxk4U
	 QRz4ufMPJCYG1nGwP1tbgueMBKkmXcGxRej7Ef1GeOa2SIiBaViDZutaC7drpfTI6CIH2
	 SpIRyh/b2MGK7xDxG0UASSxTcIEDSVjJUNOgPt+kXOJWYJSiS2AoyCsheJTRCbx4ylQqO
	 8n8lRaqTP0fLGhE9JQpUdopfCUac91i3TER0Abu1rw80Ar/2e+7oQ4c1WWw5inVbghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzaSQFul;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E5E606A31A;
	Thu, 10 Dec 2026 15:07:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzaSQFul
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45BF1F0092B;
	Thu, 10 Dec 2026 15:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915249;
	bh=d5ZtocLlxOcYDfuvsJNvg1D3gn3oSUX32V21jwsEdL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wzaSQFulLIEURIJ908O6HeNZ+/UTF4a51nigkkdoy/NX6a33W4m613Ug//h35fUj6
	 oGxiGJhszT6jnsX3M7QmOLIFwaZNWO5ZHN6U+8/kbdTzTizAD/WnnvAVCVEEhEJhZr
	 Hfde1YaTZr9xiGvCqYjZS1f+yBjYRHCJghb6hUfw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 518/592] nfsd: move cb_need_restart flag into cb_flags
Date: Thu, 10 Dec 2026 14:39:49 +0100
Message-ID: <20261210134045.355966862@linuxfoundation.org>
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

[ Upstream commit 32ce62c0f09cdc5a6b06bb38daec9b9a47302437 ]

Since there is now a cb_flags word, use a new NFSD4_CALLBACK_REQUEUE
flag in that instead of a separate boolean.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
[ sashal: Replaced the missing NFSD4_CALLBACK_WAKE-based flag numbering and int cb_held_slot context with a new REQUEUE bit at (1) and the existing bool cb_holds_slot, dropping cb_need_restart. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 10 ++++------
 fs/nfsd/state.h        |  2 +-
 fs/nfsd/trace.h        |  2 +-
 3 files changed, 6 insertions(+), 8 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index ec82217a7fca1..c27965a9ca0a3 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1015,7 +1015,7 @@ static void nfsd4_requeue_cb(struct rpc_task *task, struct nfsd4_callback *cb)
 	if (!test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags)) {
 		trace_nfsd_cb_restart(clp, cb);
 		task->tk_status = 0;
-		cb->cb_need_restart = true;
+		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
 	}
 }
 
@@ -1413,7 +1413,7 @@ static void nfsd4_cb_release(void *calldata)
 
 	trace_nfsd_cb_rpc_release(cb->cb_clp);
 
-	if (cb->cb_need_restart)
+	if (test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
 		nfsd4_queue_cb(cb);
 	else
 		nfsd41_destroy_cb(cb);
@@ -1561,12 +1561,11 @@ nfsd4_run_cb_work(struct work_struct *work)
 		return;
 	}
 
-	if (cb->cb_need_restart) {
-		cb->cb_need_restart = false;
-	} else {
+	if (!test_and_clear_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags)) {
 		if (cb->cb_ops && cb->cb_ops->prepare)
 			cb->cb_ops->prepare(cb);
 	}
+
 	cb->cb_msg.rpc_cred = clp->cl_cb_cred;
 	flags = clp->cl_minorversion ? RPC_TASK_NOCONNECT : RPC_TASK_SOFTCONN;
 	rpc_call_async(clnt, &cb->cb_msg, RPC_TASK_SOFT | flags,
@@ -1584,7 +1583,6 @@ void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
 	cb->cb_ops = ops;
 	INIT_WORK(&cb->cb_work, nfsd4_run_cb_work);
 	cb->cb_status = 0;
-	cb->cb_need_restart = false;
 	cb->cb_holds_slot = false;
 }
 
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 1909d744d4ac5..c021b2096e983 100644
--- a/fs/nfsd/state.h
+++ b/fs/nfsd/state.h
@@ -68,12 +68,12 @@ struct nfsd4_callback {
 	struct nfs4_client *cb_clp;
 	struct rpc_message cb_msg;
 #define NFSD4_CALLBACK_RUNNING		(0)
+#define NFSD4_CALLBACK_REQUEUE		(1)
 	unsigned long cb_flags;
 	const struct nfsd4_callback_ops *cb_ops;
 	struct work_struct cb_work;
 	int cb_seq_status;
 	int cb_status;
-	bool cb_need_restart;
 	bool cb_holds_slot;
 };
 
diff --git a/fs/nfsd/trace.h b/fs/nfsd/trace.h
index aca55644cb71e..daf7427308ac6 100644
--- a/fs/nfsd/trace.h
+++ b/fs/nfsd/trace.h
@@ -1591,7 +1591,7 @@ DECLARE_EVENT_CLASS(nfsd_cb_lifetime_class,
 		__entry->cl_id = clp->cl_clientid.cl_id;
 		__entry->cb = cb;
 		__entry->opcode = cb->cb_ops ? cb->cb_ops->opcode : _CB_NULL;
-		__entry->need_restart = cb->cb_need_restart;
+		__entry->need_restart = test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
 		__assign_sockaddr(addr, &clp->cl_cb_conn.cb_addr,
 				  clp->cl_cb_conn.cb_addrlen)
 	),
-- 
2.53.0



