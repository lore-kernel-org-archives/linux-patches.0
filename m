Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444206;
	b=iwfrOkXVtm9A0nw33OacKXFkiUsuKmHMYgabcBsdiWGYO/i63mfGdwDLXllc0pu2ICr8
	 uNgFPJ0uOOduDw1tLbSJ+Jx3YIlTdlrlwmFDuzbfyqvmAZ7hhgFdHxKWzPLiLGe8hvonA
	 3yzRxilmVshphSlvweI3UTUm25Q4lRSMj7Enfwxjs8kaWmtCeuMOGBrhqfyufAQ6XsY2c
	 CN/1pjdq6360vV1YGJr3o1tmAYXksWI7q1BnfDWFdk7mFLZuVuB2wV0QcXYe8AhoIqovl
	 sNt/oJaMf8ggQ8H9XJlbPPBPYHaJW9XyTxSJLQ+oal5MLzUV1FktkbwBZPAozMeg9Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4GXbzpr0OI0/ifpOtMUpbrsvVH+nlB15xuJuByGHXuE=;
	b=VFQTZbA/FqJSQw+3JC51TRZ5olC2fKqC/wzxMzTAPKshHqCONdTClZWsjCemB0P3awuL
	 XyselK5vIB6k0/fzR0VLoj9e195zcdTZyhNZBp+6wBS9heSqUPiJx/oWXTm8Fg3aIYA8c
	 mylPqUYfyfkdDrKRVFYaFDSz6QzayhkCuQg1tPXaYSnKmLxSlKTaj8IFbhPdz6XaN3TpZ
	 VkTFOaekFIStshDicZyQDdWW1NQbGh3HIHjOpj5J1EYk09hrvD7zQjLzZhvbza9ftT9Hy
	 USQFZppCzOaMEUo6Hd/rvW2/YVXzgm1+iysq79uwhoN2qcRQS0bx+tJMK5hIsyBNVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aiTst+Jh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A93D606A692;
	Wed, 16 Dec 2026 18:03:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aiTst+Jh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B2D31F00936;
	Wed, 16 Dec 2026 18:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444206;
	bh=4GXbzpr0OI0/ifpOtMUpbrsvVH+nlB15xuJuByGHXuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aiTst+Jheam1vEAXdRHA0Zm6XU79C4Zmmuzc5D/wYJbZ/sKCHU3gC3eDyPR8Joz7p
	 qK9PYbS6aAkbOFYsiWYXeoJnzPTWHeKapcvy1W3bSKfjufswPdNOU06NLDVPT8tOKc
	 qQm+uMcrUmzwRq0TnAsNghKE+eiuIXn/dtNX/BZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 030/540] ipv4: use check_net()
Date: Wed, 16 Dec 2026 15:44:47 +0100
Message-ID: <20261216145247.049338064@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit f12021e68a13f4f867b8d55212254f1f83f75e00 ]

Don't directly acess the namespace count. There's even a dedicated
helper for this.

Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner <brauner@kernel.org>
Stable-dep-of: 780a1d2de86a ("inet: reject unhashed sockets during timewait purge")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 4 ++--
 net/ipv4/tcp_metrics.c        | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index 3621cdb9e431c..ed4ebae379cb1 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -307,13 +307,13 @@ void inet_twsk_purge(struct inet_hashinfo *hashinfo)
 					     TCPF_NEW_SYN_RECV))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count))
+			if (check_net(sock_net(sk)))
 				continue;
 
 			if (unlikely(!refcount_inc_not_zero(&sk->sk_refcnt)))
 				continue;
 
-			if (refcount_read(&sock_net(sk)->ns.count)) {
+			if (check_net(sock_net(sk))) {
 				sock_gen_put(sk);
 				goto restart;
 			}
diff --git a/net/ipv4/tcp_metrics.c b/net/ipv4/tcp_metrics.c
index df3310bba8cff..22c80d0a6b50e 100644
--- a/net/ipv4/tcp_metrics.c
+++ b/net/ipv4/tcp_metrics.c
@@ -919,7 +919,7 @@ static void tcp_metrics_flush_all(struct net *net)
 		pp = &hb->chain;
 		for (tm = deref_locked(*pp); tm; tm = deref_locked(*pp)) {
 			match = net ? net_eq(tm_net(tm), net) :
-				!refcount_read(&tm_net(tm)->ns.count);
+				!check_net(tm_net(tm));
 			if (match) {
 				rcu_assign_pointer(*pp, tm->tcpm_next);
 				kfree_rcu(tm, rcu_head);
-- 
2.53.0



