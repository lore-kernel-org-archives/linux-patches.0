Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910446;
	b=q3LFzP+NobgmPiekQIGPW21J4cTHwoDg4UGJhQT16WeuKKA9N3aXtR1LN8Ej3I9HkPxb
	 nITW5AHU3mkkhw/LxWtcjut/6V18cmSZnBPHgjYTxLVaGHPMA/tLt8asPLacYZ+jRoqhz
	 NQdhavkalcfUFUGrwAqxZUgi79opcRtmEgMCa+aJYz66+GFCF+t/3UDtH/GcTgByPttzG
	 BJYHNT/dv0U/gAljtxfsAXBj468DfuMfPJhe8mMP/PY1kvfRFWFR9ZcUBCwOEaStmdxsU
	 ICrJfGmrQObZSux7uWghy1RWvPfkM883gquQhZRmIFHNvkGxEqnlNRNmx7wKOxrWeAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BYIiFf0atQOyEBBQ7uiE62yvQfotC7TeyltY0icGxEo=;
	b=k9XW6SW9PElzHtRAzXW2GdfRhljeUBOwmjzgCfrlwfVy0fqu9Ml3Z7aUj7azXsUu1nVW
	 4ShXb8NhleaZJ3pgzbXbdGqJo3Meaz/3GPny9/WcJ2yEwQYuvO9tJDnRBrW7GoaYqjZyM
	 Pa9tp17wGkYMXlUzgYciViq9m0rsGKtyHGv0qkYt9johiw6xiceOwdmL6tk9ERHXxk3jH
	 UZ6zs5gXmqsJK3Cq8nBb8pRaI0X1IHF85ITJ5Z/f2AUs5s2VjOxW+X8e0XN2ta2ILnxpv
	 F2sn77NbjmzWHzvKSdW37OeAG4uBLUH/eK6VcEfa6WPiZOv3snwpA8UILfLfC0H8Qjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b3APBjhT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2465606A32E;
	Thu, 10 Dec 2026 13:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b3APBjhT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1361B1F00A04;
	Thu, 10 Dec 2026 13:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910446;
	bh=BYIiFf0atQOyEBBQ7uiE62yvQfotC7TeyltY0icGxEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b3APBjhTkbScuCB6oMbmDef75iyO510tL6Y3+QWd/dccN7xfH90GKL9vGSwdlE4Nh
	 nelGanmTsRIFt7F5TM2LV5dR6dPoO4yUmr4lXw02NxVyIvWYTCg04v53nJphI/Kf3o
	 RFr4/5239/l6/Fw9AUo/zS/FXZX5y8ZTennsp/Ng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 078/509] net: initialize sk_peer_lock in cloned sockets
Date: Thu, 10 Dec 2026 14:33:45 +0100
Message-ID: <20261210134025.421833919@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Henry Martin <bsdhenrymartin@gmail.com>

commit ff73a2bb558f1279aa7d9c83285f93d2d644e558 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/sock.c |    1 +
 1 file changed, 1 insertion(+)

--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2522,6 +2522,7 @@ struct sock *sk_clone(const struct sock
 
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 
 	if (lock)
 		bh_lock_sock(newsk);


