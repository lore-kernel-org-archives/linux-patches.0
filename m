Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917905;
	b=QQm458+M9VV/jEFqpOkMNWJJDC+8uf4dhPReXUQifeXqLCuKbG4jdV4ikKqeIsbjm4Ol
	 I3kBMwlYA278c8ypTUDamMB+r/H5A3ud+Ju07Q1dNRiR3muwXoUDHKRyugMfgVYmtF8g/
	 4S9o21mSGHQJN8p62ITryWAM+ZqEexX5BsA5615mFBittZcPRoz00krv58x8pDcndHsYi
	 1mFr31bJGEVBqyIvvjcWrfVYpqJmAiON3vK9fffvLclvCKI+cbuHqzPnJiSjrXERFd0mp
	 cNTceZs98j3bgMn46JJ/vzMVxOyXA8cTtyHGne9xosc4TnQDpnYTnABxlr2snbwhi7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T0i/Q6hWQAmqZ2+f8Yv6+9n2wxgKPQY2p7QcUwP3h08=;
	b=up1J/AG1onEFAKDhTQqO4AkF5W0m8hzwVysaJyCMTuak+UGvQUf3Oyu0tfoJWvY7OuOS
	 lnx4BMKRCc3FocuiQzrcQrirCBJ1x62RlTRXrLv9HmVSgNkpJw0emwWWUQALotpVFNEoC
	 jvDxEn+HU6LpI4Sa5N80m8Talz+fk8XSbtYr3/u7RknaBxhI0zYmpPGREfirSnxCwbC2f
	 8WYZl25icvaavS0qaehjA2b2nHZfxcz4TSj4hgWk9jHm7UL0YL4j7ENRVorm2Gqn1ejKe
	 QXQejJDSqNa9cP2Lp3kXcphzZjKPVlgni3iyUcyW2zmowa5EySehnYIEcjaHpHs0Q4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GmAuHFOr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C419606A31A;
	Thu, 10 Dec 2026 15:51:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GmAuHFOr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC3DB1F0092B;
	Thu, 10 Dec 2026 15:51:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917905;
	bh=T0i/Q6hWQAmqZ2+f8Yv6+9n2wxgKPQY2p7QcUwP3h08=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GmAuHFOrm7XoQ24hDQOMrL99yRI6IgC36OqPX8N6HUodnDyGJZm2RkQ3fURdbLnVf
	 xBeqZ5C1WT8YrAy0Lf+DMerl56o77ip2Z6qEGD3cZmvOBr4A0HbKWdPeHNPOxMj5Ka
	 iPSpO/hrEPFVJ3t5NolsNE17qgGFAUlIB9k3T/SA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 393/443] nfsd: only check RPC_SIGNALLED() when restarting rpc_task
Date: Thu, 10 Dec 2026 14:39:56 +0100
Message-ID: <20261210134030.523934525@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index c913148d07d23..c8c3a03297a98 100644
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



