Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387899;
	b=2u/RXV62XWbldImovP1yptXvxvN385/b+mppsXZrVqbR5oYF2lZX1g/AKDxyeJaByY6b
	 /Tlup8pgMJ3gqAbGrIAqS0TcEz8sVEj57/UIpC1PvdY6iQeNxhl3OTupaAWNotY7Dj91H
	 XqJOHTSAKvpGGZ6K5WMU+URY/vO0YjqLAxv3kv2l+ajH/XQ3kr4D2HEbfr61pmDnnCaZ6
	 2NE6ZYSrF81rz2/QoZtXFez1cn0DDgD9BzVGQFBY40gzHExTbwPv5yDPv6tJLlTin+QPW
	 oob0Xz54ZtGpfiIL2EQln5s0+LdaAa0MvVPwJVr6YHveiFSNJDvoE1pGxAAaST9KmaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387899;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aSRLBDGKeUfWtelDwP7uNjPm7lfqct72NPqJz95JBSs=;
	b=LRSDfslGTtOzKktgiCFANF3AyWO1cG/r9bUyTfOI0zOo8Om8fjirVtJ2yvm1H0/DVh7H
	 A+Z5maKyne2FOnRZQHoxvfFe0TSQS7A49xBhrTzl4faowJTponoNQt5YdfIQNdrH2RS8F
	 Z/bZ6U/PqFGvyAEox2p0FD+5fDJLZ5A0Ad+PsQ5AFhvQGBXpyeC7V2CF2E0ND0LHlMdtj
	 e+s5QllPBmM47iMT/NLtC2jn6zZ62tTXBhsRjrN9Svf5D0EXFnU1JvRIAuRorxZLUyJNf
	 pyqxNf0++533gKvze3AUZBqPcD6rcDaU2YuDtywixTQybIbkQiTVBLGpll6IkcK5iwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J3DvszCV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0944606A322;
	Fri,  4 Dec 2026 12:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J3DvszCV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B1CA1F000C2;
	Fri,  4 Dec 2026 12:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387899;
	bh=aSRLBDGKeUfWtelDwP7uNjPm7lfqct72NPqJz95JBSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J3DvszCVXLwz5hxguBuEFuwsvemaTX9mZ9iQUruOIBcsvb9AGv0SqCImJZiD6ZaQo
	 j6cq9JNxnnz3+7BMjruxTiM+9yQ+vhMADyZ3gbY6eKwTuorCUXmMGyuj6xVRmJIIzb
	 QNg56SOCwxTfX/Fboyuab1XpzAUwM+Nwfx5ODEUE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0402/1059] net: use the full socket in sk_mc_loop()
Date: Fri,  4 Dec 2026 18:58:53 +0900
Message-ID: <20261204100654.745253072@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>

[ Upstream commit 31b564f70d8819a1c11d0fd504fe582fc0e0f0cf ]

sk_mc_loop() is called from ip_mc_output() and ip6_finish_output2()
with skb->sk, which is not always a full socket:

- Since commit ca6fb0651883 ("tcp: attach SYNACK messages to request
  sockets instead of listener"), a SYNACK is attached to its request
  socket.

- Since commit 79636038d37e ("ipv4: tcp: give socket pointer to control
  skbs"), an ACK or RST sent by ip_send_unicast_reply() on behalf of a
  TIME_WAIT socket is attached to the timewait socket.

When such a packet uses a multicast route, inet_test_bit(MC_LOOP, sk)
reads inet_flags past the end of the request or timewait socket.

This happens for instance when a SYN with a multicast source address
reaches a listener, after being looped back with its dst attached, so
that ip_rcv_finish_core() skips the martian source check. A raw
IP_HDRINCL socket sending to a local address does this, as does
re-injection by nft dup or the iptables TEE target. The destination
can also come from a source route option, or from a route of type
multicast covering a unicast prefix.

BUG: KASAN: slab-out-of-bounds in sk_mc_loop+0x111/0x170
Read of size 8 at addr ffff88800f2b7f10 by task repro-raw/470
Call Trace:
 <IRQ>
 sk_mc_loop+0x111/0x170
 ip_mc_output+0x355/0x930
 ip_build_and_send_pkt+0xb87/0xc50
 tcp_v4_send_synack+0x500/0x6f0
 tcp_conn_request+0x2135/0x2d90
 tcp_v4_conn_request+0xa5/0x210
 tcp_rcv_state_process+0x136e/0x6920
 tcp_v4_do_rcv+0x339/0xb10
 tcp_v4_rcv+0x34ab/0x3ab0
 ip_protocol_deliver_rcu+0x6e/0x3e0
 ip_local_deliver_finish+0x34d/0x510
 ip_local_deliver+0x1bc/0x310
 ip_rcv+0x390/0x410
 __netif_receive_skb_one_core+0x199/0x1e0
 process_backlog+0x239/0x680
 __napi_poll+0xb5/0x650
 net_rx_action+0x980/0xd60
 handle_softirqs+0x17f/0x590
 do_softirq+0x3f/0x60
 </IRQ>

The buggy address belongs to the object at ffff88800f2b7d60
 which belongs to the cache request_sock_TCP of size 312
The buggy address is located 120 bytes to the right of
 allocated 312-byte region [ffff88800f2b7d60, ffff88800f2b7e98)

Use sk_const_to_full_sk(), which restores the behavior from before
the two commits above: a request socket uses the setting of its
listener, and a timewait socket gets the default (loop back), as the
per-cpu control socket used before had.

Fixes: ca6fb0651883 ("tcp: attach SYNACK messages to request sockets instead of listener")
Fixes: 79636038d37e ("ipv4: tcp: give socket pointer to control skbs")
Signed-off-by: Theodor Arsenij Larionov Trichkine <theodorlarionov@gmail.com>
[edumazet: rewrote the changelog, added the TIME_WAIT case]
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261012101029.927296-2-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Used sk_to_full_sk(sk) instead of upstream's sk_const_to_full_sk(sk), since sk_mc_loop() here takes a non-const socket and the TIME_WAIT mapping isn't present. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/sock.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/core/sock.c b/net/core/sock.c
index 211eb9ba9a29a..71b52da060e80 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -761,6 +761,7 @@ bool sk_mc_loop(struct sock *sk)
 {
 	if (dev_recursion_level())
 		return false;
+	sk = sk_to_full_sk(sk);
 	if (!sk)
 		return true;
 	/* IPV6_ADDRFORM can change sk->sk_family under us. */
-- 
2.53.0



