Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917326;
	b=dvornEMupVm1KdILfscHu/f2yLzxBxtV+g4qW1sxrBCeJNGjNRwdPaobYnydbDbFosDS
	 gHt3AIZpFWCdGmE54LSN52ZnhNKN8LOgwCKT4Vk2b7Ci6TC4gyZqsv2ta9lI40fdEwZ86
	 QG6yEPszMu9yQtwfbh/3qc+FCDTN82lDLkp7Dkpww/5aOkgqhUYcEUtLXGEyhyxUJHUG/
	 2nKqNtBd19lbql2Y7WSe65t9+IgHu/0oce3NykJKDjYw1Nj3GCbd2IIxz5PbsMOTNHX7U
	 huhMVqh8qB4+PQZeOjTU1kKS2F1nAH/ybSBnj7u4XJuWeH9s6ir3IUr6WOc1YOeNy4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gXKgl4R0UpYFfqpSHQXppPQemR88cWvXwu51qCc16U0=;
	b=3I5DdoOarqpO7idCw8KlKOGyUNhL8FLpNRE9InI0SiaSne6MddRaWRLFLQHP1UfkBIGY
	 MoMRoDFzP+n8GjGVR1ZgXO3NS10BWhvS4VLntYJuIsLwzVKq9Rbh7GXDtntfhSji0K1Ih
	 EvfWC4ziFAzQQQHORDNfBnniT9m8/QoqLY1CSDlPYnM9LfMByMInKpT3wP/7S8MURAskR
	 1WiP05DSYWbcD2uT7yy4Tb5XHY9C1SjGHvK3YiX6R6zYRJYPoBs+8ieD+Dev9SOV82k40
	 ZRG2S7INFMwrxGc8f/VaGZwaMGuAoL22jg4bPXek2AmpxohpUu3Ff0bW3QSlzCWsKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mWJzeSXM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C7A606A31A;
	Thu, 10 Dec 2026 15:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mWJzeSXM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4DE41F0092B;
	Thu, 10 Dec 2026 15:42:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917326;
	bh=gXKgl4R0UpYFfqpSHQXppPQemR88cWvXwu51qCc16U0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mWJzeSXMGGrUXcNasitJrQr9QTPkJH2qfUKUogqRIEkmwjTLfSfT7mtQtJ5LmVxHO
	 Dzr3haD5XzjySrxDIHH6im2tUxQ5eH3cA1u7teBZSm2TdohbYdhmCgeDRImZjJyp/H
	 f5iC8kid8zsnThP8E9ERJVC6bb0PjwOY8ESeEXPM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 151/443] tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
Date: Thu, 10 Dec 2026 14:35:54 +0100
Message-ID: <20261210134024.072424920@linuxfoundation.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 431f957cb67c29426cd056bb2f3bbcbedb01c314 ]

Issue found by sashiko [1].

tcp_v4_syn_recv_sock() creates the child with tcp_create_openreq_child(),
which inherits icsk->icsk_ca_ops from the listener without taking a
reference. The reference is only taken later in tcp_ca_openreq_child().
If inet_csk_route_child_sock() fails in between, we go to put_and_exit
and tcp_done() ends up in tcp_cleanup_congestion_control(), which puts
the reference unconditionally. The one dropped belongs to the listener.

Seen with a listener using bbr (built as a module) and TCP_DEFER_ACCEPT:
make the route to the client prohibited once the handshake is done, then
let the client send data.

  WARNING: kernel/module/main.c:969 at module_put.part.0+0x97/0x160, CPU#1: swapper/1/0
  Modules linked in: tcp_bbr(OE)
  RIP: 0010:module_put.part.0+0x97/0x160
  Call Trace:
   <IRQ>
   module_put+0x13/0x30
   tcp_cleanup_congestion_control+0xae/0xe0
   tcp_v4_destroy_sock+0x103/0x360
   inet_csk_destroy_sock+0xb7/0x1e0
   tcp_done+0x146/0x1e0
   tcp_v4_syn_recv_sock+0x73a/0x9f0
   tcp_check_req+0x351/0x1130
   tcp_v4_rcv+0xe82/0x22e0
   ip_protocol_deliver_rcu+0x5f/0x340
   ip_local_deliver_finish+0x19f/0x3a0
   ip_local_deliver+0xc9/0xf0
   ip_rcv+0x1b1/0x1c0
   __netif_receive_skb_one_core+0xc4/0xe0
   __netif_receive_skb+0x23/0xb0
   process_backlog+0x27a/0x950
   __napi_poll.constprop.0+0x61/0x2c0
   net_rx_action+0x372/0x800
   handle_softirqs+0x109/0x570
   </IRQ>

Options considered:
 1. Take the reference in tcp_create_openreq_child(), see the diff below
    the "---". It adds a get/put pair on the passive open path.
 2. Point the child at tcp_reno (built in, no owner) on this error path,
    so the put becomes a no-op. It works but looks odd.

Instead, clear icsk_ca_ops on this error path and make
tcp_cleanup_congestion_control() skip a socket without a CA.

[1] https://sashiko.dev/#/message/20260606095014.2531B1F00893%40smtp.kernel.org

Fixes: 81164413ad09 ("net: tcp: add per route congestion control")
Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261124062625.264148-1-jiayuan.chen@linux.dev
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_cong.c | 3 +++
 net/ipv4/tcp_ipv4.c | 5 ++++-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_cong.c b/net/ipv4/tcp_cong.c
index 5ca2be0ef147b..a8f5a090fbaf3 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -222,6 +222,9 @@ void tcp_cleanup_congestion_control(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 
+	if (!icsk->icsk_ca_ops)
+		return;
+
 	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->release)
 		icsk->icsk_ca_ops->release(sk);
 	icsk->icsk_ca_initialized = 0;
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 4346e629e48a0..6061a553b99eb 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1559,7 +1559,7 @@ struct sock *tcp_v4_syn_recv_sock(const struct sock *sk, struct sk_buff *skb,
 	if (!dst) {
 		dst = inet_csk_route_child_sock(sk, newsk, req);
 		if (!dst)
-			goto put_and_exit;
+			goto clear_ca_and_exit;
 	} else {
 		/* syncookie case : see end of cookie_v4_check() */
 	}
@@ -1622,6 +1622,9 @@ struct sock *tcp_v4_syn_recv_sock(const struct sock *sk, struct sk_buff *skb,
 exit:
 	tcp_listendrop(sk);
 	return NULL;
+clear_ca_and_exit:
+	/* newsk holds no reference on the inherited CA yet. */
+	inet_csk(newsk)->icsk_ca_ops = NULL;
 put_and_exit:
 	newinet->inet_opt = NULL;
 	inet_csk_prepare_forced_close(newsk);
-- 
2.53.0



