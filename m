Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913442;
	b=JYYDrywdeosAzBfU2c6dKhEnGiz8bwURDH4ERApnOuATJJzgTE0ilPjwoXdkCYQK40vB
	 +PiQfll0J1zOIW2PIdYXJ/+MM53NkEJ03f+q5FWqSv2I2/9inZYKPYp67ZvloLDu7sG8n
	 toEIdkHWRqjEn4pGgcNNyVX0YPdIWSATzKz9nh31hrVEYAdO+nNl6sDf4Xc6sFrYBaD8C
	 /Ba4JjasgpCPrkj25yzgIG3H1xJsE+W854g8a3HpfFNv1nDEpKZgcY7vTJi0qMUtfcGnN
	 X54vF1NG43Rf+v22Gp5ygIBmtzZKrs3zSgBKoBm7p4pGlWVp4Kzh0hOzFOAMJRkm4Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eXHk4yjWN0Gfro3rZAbPO78JrkCnXh5iM1hC8wIKybg=;
	b=zIA6zYvurTeqP95mh6V8DmcPSTn2vtcEmc8yIvJ60HXCejX6lkNO2axZJxi0ww0d0EAY
	 g+FFqsktq44OqAaL3gn1UctHnQViBaVbQHy/F0A/ekTo8hOVDOa9NzPXM9hO2X7dSvZ9r
	 usTa0oxVyIcy57w4mLxHbP9kQJUJ/roMdwoMUV8k1OC2pjelnTR5OsWklHIJtTsKyNRnn
	 mtgqaPjMJaz7LWb1feS5IhuzjQnvSmXmEuJ9tuQRIQBHKK3Rwy2wjywf/yZ8LI58rXxy0
	 PjxO/8sLR9fU/ZZeUyuCjem7gcrmncEsiJp06xQybDzM2u7XRWjX05aUw6IVdKFW/Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DJe/hBUI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE97606A31A;
	Thu, 10 Dec 2026 14:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DJe/hBUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D5891F00936;
	Thu, 10 Dec 2026 14:37:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913442;
	bh=eXHk4yjWN0Gfro3rZAbPO78JrkCnXh5iM1hC8wIKybg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DJe/hBUIwIQdn9YnbmXhdVDcnNSl81O6w/RbhdDct7Qna4JN/SBtj73ENhoURQogI
	 pWX7730ywan8HeTb5f+YL/QekoOjjbSFa/+omu5HesNLSkDnhmYjyZiE9fYn/c4G45
	 JMg4g1yrBktslEvhTHk4b/3Lun3j728bhM1R6Vz4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 498/588] net: initialize sk_peer_lock in cloned sockets
Date: Thu, 10 Dec 2026 14:39:30 +0100
Message-ID: <20261210134044.613997764@linuxfoundation.org>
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
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/sock.c |    1 +
 1 file changed, 1 insertion(+)

--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2501,6 +2501,7 @@ struct sock *sk_clone(const struct sock
 
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
+	spin_lock_init(&newsk->sk_peer_lock);
 
 	if (lock)
 		bh_lock_sock(newsk);


