Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912561;
	b=Xlw6HONYLTia8ojYi186/rwup2LePxKDvnXD4oGupUo+FejQ7XNaonYzEYKBq3CkfRze
	 1ndoLTF4WajT3VdXvWSNefKGunFFpRRsncxxGXEouX5698fdZwCihwwPKHe+SfeLY5L9r
	 0Ad55QYEWKzGPCA17mIDYT9JXiRvYSsHdYs9GIh1nJhI6jeNubquQsOBigJ9fVGmx2xx9
	 f8+Z5DP9crg9evBZGUaSOXb+FNso80NAjyG8Lv7t3P+O3zjqpeDcr0fAovAxSQum2ooyi
	 Wne1Zc4pGImp2xB3sUCWp7uFSlxY1xiFhY7QaU/wsswDUOUfcN0UWw6+CztegcfQLGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ta1e9ZIl5rAq6lilbbo/BhMsCBr+5Imvzbw+1c3NlzY=;
	b=dfgUQfDbltfbA7xhWJjneRdgiaQ4df6r2uFiEP05OTA8kE14fjhMwI3GH0gHb9OHoRaU
	 IcQesSk6x9EBy+YFk9zR09/S+/MIVpz5/UGv5rcwNX9De3zqWJS2MlMPqEyhoLLLyEHsY
	 ajuDtCyxYAMrdMLWPeJCgAZr0Ped5DXbIzPkveX7ChGYLj1cRzI/t8UOuB0DI0k1sVuH7
	 pcX2KSpgeEy9+ds2cERprNlb/IXmbCKGFpQXD7uD0fIz7inWK+0BTS+CQfEpp91e3ChKn
	 9oPYI1ETsP1EIggAWMdO6KDMpXPMLSQ+9ERv1OSWc8XAZGCD76S0RkwGABmnu1lmC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LAaLCxd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D361A606A325;
	Thu, 10 Dec 2026 14:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LAaLCxd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135E91F00A06;
	Thu, 10 Dec 2026 14:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912561;
	bh=ta1e9ZIl5rAq6lilbbo/BhMsCBr+5Imvzbw+1c3NlzY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LAaLCxd/xRZMNS3PeAxmiCwqoRB87G5Rbp0ma1EemchM8DbXhSVQuUm1L/w0iejRf
	 BthaVTQ74KLNPEE5gIwm/p8wzQv3QyiyB/Tw01tBx6TyuH0QLp7mBxCf7lv88mQSlD
	 hX1q/GR1YAfFMQdFKbrfKof61s1VVLGCfX8ACZrE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Olga Kornievskaia <okorniev@redhat.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 359/588] NFSv4: remember that the server may send CB_NOTIFY_LOCK
Date: Thu, 10 Dec 2026 14:37:11 +0100
Message-ID: <20261210134041.181829851@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Olga Kornievskaia <okorniev@redhat.com>

[ Upstream commit 4fdc29eb6730207b4a6f63f81575c7aa5c2a4ff1 ]

Two processes contending for a POSIX lock on one file see occasional
acquisitions of almost exactly 1, 3 or 7 seconds when the client holds a
delegation, although the holder releases within microseconds.

nfs4_retry_setlk() only parks a waiter on clp->cl_lock_waitq when
NFS_STATE_MAY_NOTIFY_LOCK is set. Otherwise it uses
nfs4_retry_setlk_simple(), which has no waitqueue at all and sleeps on a
bare timeout starting at NFS4_LOCK_MINTIMEOUT and doubling, so a waiter
that loses one poll waits a second, then two, then four.

NFS_STATE_MAY_NOTIFY_LOCK is set in _nfs4_open_and_get_state() from the
OPEN reply rflags. It describes the server, but is recorded per
nfs4_state and can only be learned from a reply. Once a delegation is
held, further opens are satisfied from it with no OPEN on the wire, so
o_res.rflags is zero and the new state starts out believing no callback
can arrive, even though the open that obtained the delegation was told
otherwise.

Record the capability on the nfs_client the first time an OPEN reply
carries it, and apply it to every state built for that client.
nfs_client is the right scope: the flag describes one server,
CB_NOTIFY_LOCK arrives on that client's backchannel, and cl_lock_waitq
is per nfs_client.

This also covers a case the per-state flag misses. After the delegation
is recalled the state has neither NFS_DELEGATED_STATE nor
NFS_STATE_MAY_NOTIFY_LOCK, so locks go to the server and the server does
send CB_NOTIFY_LOCK, but the client is in the backoff loop and ignores
it.

Fixes: a8ce377a5db8 ("nfs: track whether server sets MAY_NOTIFY_LOCK flag")
Assisted-by: Claude Opus 5
Signed-off-by: Olga Kornievskaia <okorniev@redhat.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
[ sashal: Placed the new cl_may_notify_lock field after the #endif closing the CONFIG_NFS_V4_1 guard in nfs_fs_sb.h, since cl_lock_waitq is wrapped in that guard here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/nfs4proc.c         | 2 ++
 include/linux/nfs_fs_sb.h | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 4b689334705ff..322dd70dfbb33 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3182,6 +3182,8 @@ static int _nfs4_open_and_get_state(struct nfs4_opendata *opendata,
 	if (server->caps & NFS_CAP_POSIX_LOCK)
 		set_bit(NFS_STATE_POSIX_LOCKS, &state->flags);
 	if (opendata->o_res.rflags & NFS4_OPEN_RESULT_MAY_NOTIFY_LOCK)
+		server->nfs_client->cl_may_notify_lock = true;
+	if (server->nfs_client->cl_may_notify_lock)
 		set_bit(NFS_STATE_MAY_NOTIFY_LOCK, &state->flags);
 	if (opendata->o_res.rflags & NFS4_OPEN_RESULT_PRESERVE_UNLINKED)
 		set_bit(NFS_INO_PRESERVE_UNLINKED, &NFS_I(state->inode)->flags);
diff --git a/include/linux/nfs_fs_sb.h b/include/linux/nfs_fs_sb.h
index 30ac384e011a4..4265dca7dc1f7 100644
--- a/include/linux/nfs_fs_sb.h
+++ b/include/linux/nfs_fs_sb.h
@@ -118,6 +118,7 @@ struct nfs_client {
 #if IS_ENABLED(CONFIG_NFS_V4_1)
 	wait_queue_head_t	cl_lock_waitq;
 #endif /* CONFIG_NFS_V4_1 */
+	bool			cl_may_notify_lock;
 #endif /* CONFIG_NFS_V4 */
 
 	/* Our own IP address, as a null-terminated string.
-- 
2.53.0



