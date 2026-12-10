Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915246;
	b=kqLH/LA7hmPAjbBTVCD+Hmvp5KzhU905so0KDmjPxsQoPSfKAi/4MwilMllT1SSnV2mX
	 m1KJ1yLZfqxUDEFDdCeldMLvl97aNhIc3HhJN0JffX42kRnJVGD7xt7IL8YNAOZ+RLVnu
	 SyrJNNgoWelLxocSpdUT2H4ZS1z0Xije1i0tUMZFQlmc5Skbxt8m8OggzKXPm5mIEFYyZ
	 u4NJIYAxUFEa4QrcTTrwGrLEQZLtWA+V5kkTVSMNgyo+OwAvQUJhl/zRFM1fhGuI3nXkk
	 hs4LNAIffnBF0Mn8faBkRq6vdKcWIb55TJQXZbzuHbRJez4Lucn4sJlABqJ7bVVEHeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jljukGBU5WG+efhgv5ky7aXxJKOYqiR9YXqQaEbEAXU=;
	b=fMSvnsKZaX6dsP8rwmOjzktNGUrqmtw3Nq7iCkhozlvpBx3LI7FrOSJPi9IDr0dGK64u
	 RTGeP4YwByIIw0Rp4LXC2Es0+ifI9dL5Vye3ZwUBUbZw7WykJNDq4R1/8PhqkvaxwGm/h
	 ermKtSc3mHf68GcNktA9CuhjJ988aOmGtvLbWUqbTshINvpNePoN3jYnipeMD0cOjfFo2
	 Z5D8aLXaYXHZoIhvtfCYxHhRRulEwIylA4bCwAVZoMr5K5HKymBrz4YGbp4gk5XnrGWnT
	 2d1OEv3pDGE1U5G1WKGvKojrg8KZBpfwfnxSuO1vaIuL7LXX3kLCVADDkuGCThvW1Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mRZgO3RL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94625606A325;
	Thu, 10 Dec 2026 15:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mRZgO3RL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB2341F0092B;
	Thu, 10 Dec 2026 15:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915246;
	bh=jljukGBU5WG+efhgv5ky7aXxJKOYqiR9YXqQaEbEAXU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mRZgO3RLYv5BJFq5wPPfTvjGg0S0x+ikISwnmdVCpDU9QRk5YLQIUmgxqwiVwCcTK
	 ctsPxyBV3KlLB/mVbsDIV9VPiPGTyd3aAmjlDClJHRXx248C97knWHEABLtk3bNnQY
	 ATje8JVPA+dzkqCI4fNbWIZeFFFAVrjPG78ADzi4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <chuck.lever@oracle.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 517/592] nfsd: only check RPC_SIGNALLED() when restarting rpc_task
Date: Thu, 10 Dec 2026 14:39:48 +0100
Message-ID: <20261210134045.331223294@linuxfoundation.org>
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
[ sashal: Adjusted the NFSv4 callback -NFS4ERR_DELAY and retry_nowait: paths to fit this tree's nfsd4_cb_sequence_done(), requeuing the callback when RPC_SIGNALLED() is set. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfsd/nfs4callback.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/fs/nfsd/nfs4callback.c b/fs/nfsd/nfs4callback.c
index acfc31feccb4b..ec82217a7fca1 100644
--- a/fs/nfsd/nfs4callback.c
+++ b/fs/nfsd/nfs4callback.c
@@ -1321,9 +1321,9 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 		goto requeue;
 	case -NFS4ERR_DELAY:
 		cb->cb_seq_status = 1;
-		if (!rpc_restart_call(task)) {
+		if (RPC_SIGNALLED(task) || !rpc_restart_call(task)) {
 			rcu_read_unlock();
-			goto out;
+			goto requeue;
 		}
 		rpc_delay(task, 2 * HZ);
 		rcu_read_unlock();
@@ -1345,14 +1345,16 @@ static bool nfsd4_cb_sequence_done(struct rpc_task *task, struct nfsd4_callback
 
 	trace_nfsd_cb_free_slot(task, cb, session);
 	rcu_read_unlock();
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



