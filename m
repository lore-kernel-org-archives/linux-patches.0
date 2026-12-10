Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916626;
	b=49a7KQhj0+Mkb5Bqr760iv5wzcR40mI5YjUqdK/qvVfcL/36UM843d7MTar3MEGCj5eU
	 +2e3tOT8or+WaqahgYRxNHVvUXKPX0HDAwYf+8sNoWfq5s0H0vhdafPO1cfIZunWQTLc6
	 m1FJeNUodbJrUejlc3+HMegpZS2oD2KVmcmyDXiRDuazUKqpI+QiccsrHm25rjs3ex00R
	 dokg1Kqc/9MaKss5DQgOCj93VL1Z8hKoUZgNygXi+Ehemdrf3jx4xbT4dVafsFgkbIeCD
	 giTitZpsGTHT/deMIeEhRzHgh9K4sE2nraK8Df40p00qXBrvhNjBdjXpJU3Eg92HEBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2eOxCKE2r10+l3mAmxtCnYJNqlQPRGT/PJ3gmFWT8QE=;
	b=0f6eEWfnmzCjtElzFAqk+LFwNkdFYqSdwHMGOQPz2ytC6Ts66hpFtw9Ig+TjaQ0GQDiT
	 tP6Uh/W4b2qMU5Swg7VvMBh7192B//pvEKos4GZV/MJc2ceGFfQVkYPQIPlGKgdAYMvCR
	 7NcpurgInVJ0slxCFwPYk6xZMncShvblSlU5YxM1uBFJRcOyQnKnRFrN1d6o8A4Mc06/A
	 2qZyfpjHyBuRzL8raubk2u8O2YlmUbke8FWns/AF0nAoAtpYjDZuAJb3ZDhFDhTKSkJZu
	 U8kO4fOVA0n+xCzd143iC5ybMDImsnURHyU01SqjHyb/DhEck5UMAqWGE+AI6s2zQrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMJ8vs01;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035B4606A696;
	Thu, 10 Dec 2026 15:30:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMJ8vs01
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D7D41F00A13;
	Thu, 10 Dec 2026 15:30:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916625;
	bh=2eOxCKE2r10+l3mAmxtCnYJNqlQPRGT/PJ3gmFWT8QE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eMJ8vs01ltuRqUTnyw36VwnQg4/RrJ8EA2/AaQsmuqeX2TGBbpw0ZeFJIpC3za/4+
	 3kCN2UCzBQgBO9uaun/XMV8wk+lLynDFF7Wu6IFVGTbYjW91uL5ymYVcDqWoblMuSF
	 AT7hoXZa/BHdjPMiPNNpIa+nDyCF19Nr/OCUj1mI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 443/502] nfsd: move cb_need_restart flag into cb_flags
Date: Thu, 10 Dec 2026 14:39:51 +0100
Message-ID: <20261210134034.872995499@linuxfoundation.org>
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

[ Upstream commit 32ce62c0f09cdc5a6b06bb38daec9b9a47302437 ]

Since there is now a cb_flags word, use a new NFSD4_CALLBACK_REQUEUE
flag in that instead of a separate boolean.

Signed-off-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Chuck Lever <chuck.lever@oracle.com>
[ sashal: requeue handling is open-coded on this tree, so both sites are converted to the flag; the trace.h hunk is left out because this tree has no callback lifetime tracepoint ]
Stable-dep-of: 01c5d5f58a5d ("nfsd: RCU-protect cl_cb_session to fix use-after-free on session teardown")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 11 ++++-------
 fs/nfsd/state.h        |  2 +-
 2 files changed, 5 insertions(+), 8 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index 153490b866b04..ff51dd8c6f226 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1229,7 +1229,7 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 requeue:
 	if (!test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags)) {
 		task->tk_status = 0;
-		cb->cb_need_restart = true;
+		set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
 	}
 	return false;
 }
@@ -1252,7 +1252,7 @@ static void nfsd4_cb_done(struct rpc_task *task, void *calldata)
 		if (RPC_SIGNALLED(task) &&
 		    !test_bit(NFSD4_CLIENT_CB_KILL, &clp->cl_flags)) {
 			task->tk_status = 0;
-			cb->cb_need_restart = true;
+			set_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags);
 		}
 	} else if (!nfsd4_cb_sequence_done(task, cb)) {
 		return;
@@ -1285,7 +1285,7 @@ static void nfsd4_cb_release(void *calldata)
 {
 	struct nfsd4_callback *cb = calldata;
 
-	if (cb->cb_need_restart)
+	if (test_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags))
 		nfsd4_queue_cb(cb);
 	else
 		nfsd41_destroy_cb(cb);
@@ -1407,9 +1407,7 @@ nfsd4_run_cb_work(struct work_struct *work)
 	struct rpc_clnt *clnt;
 	int flags;
 
-	if (cb->cb_need_restart) {
-		cb->cb_need_restart = false;
-	} else {
+	if (!test_and_clear_bit(NFSD4_CALLBACK_REQUEUE, &cb->cb_flags)) {
 		if (cb->cb_ops && cb->cb_ops->prepare)
 			cb->cb_ops->prepare(cb);
 	}
@@ -1454,7 +1452,6 @@ void nfsd4_init_cb(struct nfsd4_callback *cb, struct nfs4_client *clp,
 	INIT_WORK(&cb->cb_work, nfsd4_run_cb_work);
 	cb->cb_seq_status = 1;
 	cb->cb_status = 0;
-	cb->cb_need_restart = false;
 	cb->cb_holds_slot = false;
 }
 
diff --git a/fs/nfsd/state.h b/fs/nfsd/state.h
index 36819145522c3..f8c8663475543 100644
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
 
-- 
2.53.0



