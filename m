Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916007;
	b=u97M2hMEX3D+mzc0vuLo+kYjJCy6/mpGOHFdi01+g8XCK2w8uGelO7earXkFdNSYGBVO
	 AY3lydmXjPjZXhp62Nv2UiPy7aGCY7UBBevv3fffjdkxy0P4gEONDK4gu9mWZP0A+i38c
	 5V/eeOF9VqYZwzHmXTEehURBPKwri0fFXfNhKQM1SJJ1cfKDunV0DFimMkmowLGgerweI
	 22Mwgrr22FmFZR+raKRWhYKqqlzhr76KbG3joR5W2q4njvEnxisYQ6TOpLbQg8Zcht2Xu
	 0Zk1Rcsc5aeHZH5mDMB8miGlAh1EOcfFKW3Py2LWtaBG0+wJBJGc2WneLPLC5ovK1Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916007;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DsaX266Asayy+MqSYTcoutN8TShY6lmJjwwZRFO4FM0=;
	b=cm3Gyxp3N93Awtm4J5zH6E7XadMC1+Ubfwc/W2K+7Fg7CUJMLOMdjSifSeEDn1h9Wquw
	 So+3vMMpY0T+CX6jjKDTZvXy0lGVHi98jsAKp8NgQJxT9zs/iZt7pHKYVVpO2cIVQYw54
	 mG6WjpqG3D/+q/bszo4UI426Pr6JxHHyRpHaQz7Ux6OZTgPRmVijipKnUgsSMkJo/5QgI
	 PsP7Hgr61ESzVmVdDG7mO4MzSEdztjORjRnQ+7aoGtUx4Yae15EX/mRoYAGIoCi128vQr
	 B6NO1WMQXa0py5rOVzsQQQEgcWG8owup8FinY63lL3RYfd19ew0sTQe4jg4/+mLl9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K2lU5v6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04AA606A330;
	Thu, 10 Dec 2026 15:20:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K2lU5v6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D15AB1F00A04;
	Thu, 10 Dec 2026 15:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916007;
	bh=DsaX266Asayy+MqSYTcoutN8TShY6lmJjwwZRFO4FM0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K2lU5v6PA8QYz+bGfX65Nvgj1KjJ0xElaq9wkY2ARRVjckqzTB4HIoq3FGYuqHP/N
	 NzA4y+LkMIhjgc6NmWeKYor1Z39DtA84lJw/IKfd1ACfwuGqSojL0YNfgXSKSTeJq0
	 R9iNrkfuPzNMx05olA73I0TXF4T4SgQKOTlzoIDo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 191/502] tcp: fix CA module refcount underflow in tcp_v4_syn_recv_sock()
Date: Thu, 10 Dec 2026 14:35:39 +0100
Message-ID: <20261210134028.270603730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index a3d4b0b29dc35..723ef29d20737 100644
--- a/net/ipv4/tcp_cong.c
+++ b/net/ipv4/tcp_cong.c
@@ -273,6 +273,9 @@ void tcp_cleanup_congestion_control(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
 
+	if (!icsk->icsk_ca_ops)
+		return;
+
 	if (icsk->icsk_ca_initialized && icsk->icsk_ca_ops->release)
 		icsk->icsk_ca_ops->release(sk);
 	icsk->icsk_ca_initialized = 0;
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 59b3e88b5efeb..19d1aa7fc46be 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1616,7 +1616,7 @@ struct sock *tcp_v4_syn_recv_sock(const struct sock *sk, struct sk_buff *skb,
 	if (!dst) {
 		dst = inet_csk_route_child_sock(sk, newsk, req);
 		if (!dst)
-			goto put_and_exit;
+			goto clear_ca_and_exit;
 	} else {
 		/* syncookie case : see end of cookie_v4_check() */
 	}
@@ -1673,6 +1673,9 @@ struct sock *tcp_v4_syn_recv_sock(const struct sock *sk, struct sk_buff *skb,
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



