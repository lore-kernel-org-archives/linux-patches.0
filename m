Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444215;
	b=g/m0O63WURMdx7ycyclga4gA4m8saBRsccQJxxt1MDZF6dzI6n4Uv5zsPbNmSRnR8kTp
	 a58DyE4rm/R6bU10wW6MMlxpblw4TIB9NQ5LqteJdbHynvUXXDWJl3Dc/YRkInqIkrZzx
	 rrecZ3L7JRsiSPLrJhU/qPzQ+F4lUcIXLnCCGXqC4QPCGQ9TvjtcWK/VYO+3xH8GBo56n
	 d5WI2hYf8Fv8y83TxYzCxZaHZgFiUoxjPjEPgDbU94QONrjzpsD3RTvVzgF0ekbbeg11L
	 VaH5uBVI9MFj+N+zg3Gi04wNtWvC5K8hPy23uLRJkeQgZgaH16Livt2vYU3rtUs8zOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444215;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=InrTYLgOS6DlCaMB2AiAcsATWNrBHGbWtoxB6PhINEA=;
	b=D92J3bINECzBTrl9tQOQCK/LmV8BBCyn8UNoWzewnnIYVU6PIbNCC7HdmmmnnCVD0Zv1
	 HnpJXueECCbCpM2MUzrXNGSPA5pPXof0Lzk8vwLmjJoFKBynhkORJUZQaUeoLaylqajEh
	 ta5Xky8Bl5H+Z19hh+Vd5uVCj/MtcoF40bJX2M6sYNhpq8GXRJeIlEk1P/sv3zOFIb6ap
	 /mnrkS3IY5bV8O9dfd9/cESzOvRv2SK6deo1lyBLdzppQFABKXvawr6VNdwgaZCvGPpzI
	 9axvyNpI8B1a7ouezRElQwvRX8Ruaen+LbtI83zgByAikl2FVM9ND5qbmiSmecrAJUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNk1xCMy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07C4760A261B;
	Wed, 16 Dec 2026 18:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wNk1xCMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA0C1F01566;
	Wed, 16 Dec 2026 18:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444214;
	bh=InrTYLgOS6DlCaMB2AiAcsATWNrBHGbWtoxB6PhINEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wNk1xCMyeYyYkg+wMEHbqhT+VlJ9f+oPELDlhw8/c+FmVqzdPewhgz1dWEYICvMgb
	 f3OqUs3YdP0pY7BOePMQonFbmKg+4O0n+YXinsFhOPdyXCqONErLj/zUS+HBGXwg3d
	 +z3E7Q4550HAA4UpA78iaYlBk2D2Om/HSsyQDmf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 006/540] net: initialize sk_peer_lock in cloned sockets
Date: Wed, 16 Dec 2026 15:44:23 +0100
Message-ID: <20261216145246.390836738@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

[ Upstream commit ff73a2bb558f1279aa7d9c83285f93d2d644e558 ]

sock_copy() clones a struct sock with two memcpys that both include
sk_peer_lock.  sk_clone() re-initializes sk_lock, but nothing resets
sk_peer_lock, so a clone created while the parent's sk_peer_lock is held
inherits the lock in the locked state.

The first getsockopt(SO_PEERCRED) on such a child spins forever in
queued_spin_lock_slowpath().  spin_lock() disables preemption, so the
task never schedules and its CPU stops reporting quiescent states; RCU
grace periods then stop and callers of synchronize_rcu(), such as
expand_files() from accept(), hang.

Initialize sk_peer_lock explicitly for the clone.

This issue was discovered by Tencent CodeBuddy Security.

Fixes: 35306eb23814 ("af_unix: fix races in sk_peer_pid and sk_peer_cred accesses")
Cc: stable@vger.kernel.org
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261118101752.1989502-1-bsdhenrymartin@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Adapted the sk_clone() hunk to sk_clone_lock(), where bh_lock_sock() is unconditional. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 90d0c50f83e26..7c7dd844a1bfa 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2273,6 +2273,7 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	}
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 	bh_lock_sock(newsk);
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
-- 
2.53.0



