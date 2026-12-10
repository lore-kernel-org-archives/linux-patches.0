Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917523;
	b=EV4slhxRAy1S849KA9z5BlWkf9QhrenfHxl3p5XU+9Rbb6htpHhUYmCKCuYbh0ksCEI0
	 r5FQbERAjXafK/IdaqL567fdV9iBOgKYAlSur8QbyKtdO+OrU/y55fm4RE71ZVYrsI2Jf
	 GX0A/K6w+0ZJ6SgrGWhHhItI4k7xwXVXWfoKpzrkMQPSU3x8PjvKm978TXZ0Tw0tnwOZj
	 fuxuQzkuwoDwkAMuI69hQ93n4XmVsmAZJlUosfVsJ6W3ZYkwEbh8ZBexhF5r19nRJHzIE
	 IjZlH1UoyXJZwrFTsKpBnNkpHYZJvR+yl55Hctrb3jsQSjXHBx83jqVHqbNhGPnE7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nIfCP1+fgpWjCME7KXVPMM1rwzI9pRCpM3riGZCXBa4=;
	b=JOwjBNaQjx4Qghox860tcNCB5cgccACNCy9/nghhuWbBLhpjqhNlFgnePRMqQgHNgTog
	 TzkU+FQ81nRTg7dXmBE/Ebp2TP98bvxTgobv76XLRwIUFGb5pn1/XGWJNPU4lrZESsgb2
	 Bc80+2PfBJdbyGLQWWpjaU3zC8HUfT0FXPaQwuvMJNFg26cbsOwzwVKVsCOBzYH9U+17L
	 1RvoRpYEqNfEqihSG/VASrCiab4pq/v1n/7nb3t7mFP7TsgVstMxgESRfCAICOAibYo9u
	 McmmT/OQuFxPASmiX2rjc3e6qN0gSrcfhTLOfmuFB+3SliVCV2hJXeK4YIS+IN2d4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N7eEhKcg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C616A606A32D;
	Thu, 10 Dec 2026 15:45:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N7eEhKcg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAEA71F0092B;
	Thu, 10 Dec 2026 15:45:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917523;
	bh=nIfCP1+fgpWjCME7KXVPMM1rwzI9pRCpM3riGZCXBa4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N7eEhKcg56oLhlUEJFZSXZwD1dLok2zejpqNp2zY4Qug0yX/DbehQT+87ycQyPaOq
	 2JusGJsf+nj5h6wiO1q1AoHsoLD0o5guqpEK8Jr7u6U2H3x/I/zfd6anyjktR12gct
	 2A3KEFO1A0VgJEh2NDa5JCPAG2XE5yaLab6WFWcM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Olga Kornievskaia <okorniev@redhat.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 259/443] NFSv4: remember that the server may send CB_NOTIFY_LOCK
Date: Thu, 10 Dec 2026 14:37:42 +0100
Message-ID: <20261210134027.000930903@linuxfoundation.org>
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
[ sashal: Placed the new cl_may_notify_lock field in nfs_fs_sb.h outside the CONFIG_NFS_V4_1 block, to fit this tree's different surrounding context; the code change is otherwise identical. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/nfs4proc.c         | 2 ++
 include/linux/nfs_fs_sb.h | 1 +
 2 files changed, 3 insertions(+)

diff --git a/fs/nfs/nfs4proc.c b/fs/nfs/nfs4proc.c
index 634b4002a0768..1856667561249 100644
--- a/fs/nfs/nfs4proc.c
+++ b/fs/nfs/nfs4proc.c
@@ -3088,6 +3088,8 @@ static int _nfs4_open_and_get_state(struct nfs4_opendata *opendata,
 	if (server->caps & NFS_CAP_POSIX_LOCK)
 		set_bit(NFS_STATE_POSIX_LOCKS, &state->flags);
 	if (opendata->o_res.rflags & NFS4_OPEN_RESULT_MAY_NOTIFY_LOCK)
+		server->nfs_client->cl_may_notify_lock = true;
+	if (server->nfs_client->cl_may_notify_lock)
 		set_bit(NFS_STATE_MAY_NOTIFY_LOCK, &state->flags);
 	if (opendata->o_res.rflags & NFS4_OPEN_RESULT_PRESERVE_UNLINKED)
 		set_bit(NFS_INO_PRESERVE_UNLINKED, &NFS_I(state->inode)->flags);
diff --git a/include/linux/nfs_fs_sb.h b/include/linux/nfs_fs_sb.h
index 877d5523239cf..fae8ab5e4cf87 100644
--- a/include/linux/nfs_fs_sb.h
+++ b/include/linux/nfs_fs_sb.h
@@ -115,6 +115,7 @@ struct nfs_client {
 #if IS_ENABLED(CONFIG_NFS_V4_1)
 	wait_queue_head_t	cl_lock_waitq;
 #endif /* CONFIG_NFS_V4_1 */
+	bool			cl_may_notify_lock;
 #endif /* CONFIG_NFS_V4 */
 
 	/* Our own IP address, as a null-terminated string.
-- 
2.53.0



