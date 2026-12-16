Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442368;
	b=l5DoXyxQ/kL+VW4LhCZJwXwNOCWMxbIL459lZbM+qOROiho1jAnQqko+pMgz7ePKxRqL
	 Jq0vcSmbjIRhn9i3rTDKp/Emzjr2p4UGhkwAFRUhnXvpn3nTYDUM/SDKMaHXgpFKxsPEB
	 T69ekItvm9CNFEsP2YFZr/n6pPx+mIiU2/ypa559Y1fI5gXxKYsINcLhTDsTWI4J0sy0R
	 y/qQErYPjlJNXit4uSa+5Ri8gwGnCkVC1s9eXIzDkyeT32MZZ9bM56h8IbG/RgoHCCNtd
	 wR4hrmoZ2TVIlIJHHA7a6CvQkRZBWmpf/Mky0fA4UO/lniUY/U0rjWeT8Mlr0dmcjXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442368;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LDJ8X9VK2ppp+8iRhc26SIjWRI+6Atgsyqyy/A+jCns=;
	b=wseaYNVmeqOjgnaHP5LoilJdrWTsohwMnblYnFJoJV7Ovi6aoPD56jRsEWcOpfITtH3M
	 PQ/ZRCcU/rA8FUsh8tzvJb4mn5Pm6JGg3lTY4n2eziE0OkGJ7+mZoQUFNp5CQq9djFdRO
	 c3OkRxSFeUuZSRpeqxag+F8XX+vxUIeAdhfO5Kd7r3Cya2QZvUewJ1egUwHrPPyQWMTv3
	 glJMoYM/1lhUuuUClVhaRrW3N6USGhEYR9RnTZJJApdlgeifLr3sEBm57B6ugiCcBM8oD
	 ytIBJAaMk8rN3lsYfEO/RIfYCVzX4z3TzWSc61wu/BhsW0fw/ja+m+mzNFeQP56YQ0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBGH3JZM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6D45606A31D;
	Wed, 16 Dec 2026 17:32:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aBGH3JZM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17FAF1F00936;
	Wed, 16 Dec 2026 17:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442368;
	bh=LDJ8X9VK2ppp+8iRhc26SIjWRI+6Atgsyqyy/A+jCns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aBGH3JZMGtotAMnxMtEihT8zL7O9cSbzPZGD1Aywrpxv3do6a3j+/90oHy9N0fCx3
	 WMWBPot2NBD+5yjtsfWOlBQW/4k36GHQ82S8HnCEtU3SRbz8HXUJgM8tt6AbLUBfXG
	 +In35bKHYVxTyd8GkeK5oCJmQFlj8w60JbSo0s14=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 004/631] net: initialize sk_peer_lock in cloned sockets
Date: Wed, 16 Dec 2026 15:43:00 +0100
Message-ID: <20261216145253.959114877@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index dd69056ba2738..698f51d86a9df 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2353,6 +2353,7 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	}
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 	bh_lock_sock(newsk);
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
-- 
2.53.0



