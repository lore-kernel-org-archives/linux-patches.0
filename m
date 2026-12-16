Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440299;
	b=4iD9F0xXFRHWdCSiFLj2O1GbW0pI3H8B27Eq3aMtOOBY8x05Nu6ec2IWWk3GR6ArKcu7
	 PEr3rFTHTEQ167gByWH5HUpEVAEhITR9/5vi0gt4HTIbWlindw69ub9jxtx5D4dFbCsLY
	 CtIVsvMglzt0O0tAD2/YUI9k8HzIu9PIhlA8lszEj/VHepjFHVap2unBykT0cS/StDhud
	 r5/OVCO3D2q2pitZGPyknrLwxU3SadOuHmhXirB/rm3fBUBSNFabAWn1QE7ooSwvkUpyR
	 Fvo3AbD/q0CIfl5V7ylCoI1ESXzMQROJpVC+FK3oQRhbhLIYyd31u2lCk9GFw09iFng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HFC0sNu4p8CmapzgkLM/mpzu38CQxJAlZCd276ljc+Q=;
	b=P1+kBL624edgCB7hxhwxqOewcKlWjIorOdTEy5utkhoJQUP2OPnAP8tm+jnaVUlkN1JV
	 Ebp4Fcw8jPhluWYGRln4e+ogvoxvbllaQi7n9NOqp3aupwhgr9AdOAEMwEiCk5Ydlhcsa
	 SJPXGHi0HPC+av1f8lJAE3BfMgFBkuiULsC9uYz/qfyZTDyEpYIZrnw4shzD2yFfSqEk+
	 y1G/MRypX4orrJ8ZwzfWAN9tR8aQLLfJByZNrehCZ6VsOseBLoE0l5tjWZUk3c5EDIQog
	 UVRiGzwgTCd6oO9DoMjsbT/wOzOM0YeJWYB5i5jWackFZ7PpRfl4h4jzUBTS6pPPD+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iocB59iv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE02606A322;
	Wed, 16 Dec 2026 16:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iocB59iv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A6B41F00936;
	Wed, 16 Dec 2026 16:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440299;
	bh=HFC0sNu4p8CmapzgkLM/mpzu38CQxJAlZCd276ljc+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iocB59ivEuHG9wlLL0CauLCs1gIoB1nc5hKzT3cgjeHpiYgo/SoIJ06NCdZJNDjer
	 pBSRoZRlFkZr4CLd62KrMZqO+At4WR+ziDURxcpw9AT4lFvu9VxaPPYWWDEk8H7QH5
	 /mB0rd3uzU41q/mfwei5VuhVIOFO6EmlikSQ/m5Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 003/747] net: initialize sk_peer_lock in cloned sockets
Date: Wed, 16 Dec 2026 15:41:13 +0100
Message-ID: <20261216145305.611071233@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
[ sashal: Adjusted the insertion context from sk_clone() to sk_clone_lock(), which calls bh_lock_sock(newsk) unconditionally. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 39be1b7243e94..fd313ad445ba7 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2437,6 +2437,7 @@ struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
 	}
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 	bh_lock_sock(newsk);
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
-- 
2.53.0



