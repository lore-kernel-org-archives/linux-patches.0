Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436890;
	b=AqA/0/jpg9qt32zOauhVQmitsSZNFHgxo+sZgsIVW4iTjGzhUiNxv6P+g+aLY7oCU2pb
	 ybvJ0+it4q4DFoX5yaFjdyuE3xbmN92hwHeOV4gTG+rqJc4s2oMUScj/bDHMSsluv0it7
	 K+n8iilMbQ8ulzXVqn0dAoL8LqfOQvCFdPCo01mTWE7k4tyJ3gjw50QDYr1sZt3ldiql/
	 BG+SCArVyR8KDDaeMzX6oIcB/7SLoIqgjsiQJFlvEv8Vaa0w9Z4kqp3pYulWrnshKH2m5
	 BQfonnmzGRkv41K736BQlAhJNhCblEPcRqwGF1r2B8rXyvnYk1v+/r25NupMe9xFKSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436890;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0UTu//Lew7pJ2lZOCzjdi54T6oTfOwicz9/+GTUbGcs=;
	b=x1Wc/qQpCJxUb1jIHv+cu3+BtuyGr19FUEFxdpKgdZ2LYoeKwNXSPfLpqFpRgJQ21JMl
	 njDI8qW0ck/f2G/gamW1zUQhiXXfdknWSeYPfehl/KcEPBhjEIjyA08f8d0Y6Y2ebbBki
	 Ko5kYIOuxAf6mrIFXWLGt41Jv96RMUvzWxhbIJSVkZ95j/5aMZv06DqZ4rFI5eQ0F5FcT
	 32YxDruPbRSR5FFVjq561zXiBLx3jHQuvtVVvcnSNSaNHnrN93BLpnuY4ZWkU8qOoTLEJ
	 VG3pBucJf/8V7ubMPwBycSV6Gzt1ksttGNOgwhUm+sd1QLxovRo6DN1ZXyl5n2xwz0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PqmxYdj4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60DD0606A33A;
	Wed, 16 Dec 2026 16:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PqmxYdj4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BCC51F00936;
	Wed, 16 Dec 2026 16:01:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436890;
	bh=0UTu//Lew7pJ2lZOCzjdi54T6oTfOwicz9/+GTUbGcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PqmxYdj41LTQdgC2EHAFvLcWH9h/xXUBAuqglPd3C9SJwosllQ6vl60J3kk0kHQTV
	 ZkbbHLb2BOCp0rVyZgDwDraobSbUlHPQtODWDj62AGOHC+PInRfJwYZPklkGubxTVd
	 tpEep5RcAu6uDLyzBzIyfKidfPaWVeX57Lk0vsdA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 093/986] tcp: Check ip_sk_accept_pmtu() in tcp_v4_err().
Date: Wed, 16 Dec 2026 15:39:12 +0100
Message-ID: <20261216145331.878959356@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit a5da643d2a8ada9b842901b70644683c1a9c94eb ]

Currently, tcp_v4_mtu_reduced() checks ip_sk_accept_pmtu()
after calling inet_csk_update_pmtu(), which is too late.

Even if we configure a socket not to perform Path MTU
Discovery with IP_PMTUDISC_INTERFACE, ICMP_FRAG_NEEDED
can overwrite MTU.

The last getsockopt() returns 1200 MTU:

  --ip_version=ipv4
   0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
  +0 bind(3, ..., ...) = 0
  +0 listen(3, 1) = 0
  +0 < S 0:0(0) win 65535 <mss 1460,sackOK,nop,nop,nop,wscale 8>
  +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 9>
  +0 < . 1:1(0) ack 1 win 257
  +0 accept(3, ..., ...) = 4
  +0 setsockopt(4, SOL_IP, IP_MTU_DISCOVER, [4], 4) = 0
  +0 getsockopt(4, SOL_IP, IP_MTU, [1500], [4]) = 0
  +0 write(4, ..., 1000) = 1000
  +0 > P. 1:1001(1000) ack 1
  +0 < icmp unreachable frag_needed mtu 1200 [1:1001(1000)]
  +0 getsockopt(4, SOL_IP, IP_MTU, [1500], [4]) = 0

Let's check ip_sk_accept_pmtu() in tcp_v4_err() as done
in tcp_v6_err().

Note that inet_sk(sk)->pmtudisc is configured locklessly,
so we do not recheck it in tcp_v4_mtu_reduced().  This is
same with tcp_v6_mtu_reduced() too.

Fixes: 482fc6094afa ("ipv4: introduce new IP_MTU_DISCOVER mode IP_PMTUDISC_INTERFACE")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261128080700.3828378-6-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_ipv4.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index f28f654cb08af..15b646c487ee5 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -393,7 +393,6 @@ void tcp_v4_mtu_reduced(struct sock *sk)
 		WRITE_ONCE(sk->sk_err_soft, EMSGSIZE);
 
 	if (inet->pmtudisc != IP_PMTUDISC_DONT &&
-	    ip_sk_accept_pmtu(sk) &&
 	    inet_csk(sk)->icsk_pmtu_cookie > dmtu) {
 		tcp_sync_mss(sk, dmtu);
 
@@ -592,6 +591,9 @@ int tcp_v4_err(struct sk_buff *skb, u32 info)
 			if (sk->sk_state == TCP_LISTEN)
 				goto out;
 
+			if (!ip_sk_accept_pmtu(sk))
+				goto out;
+
 			WRITE_ONCE(tp->mtu_info, info);
 			if (!sock_owned_by_user(sk)) {
 				tcp_v4_mtu_reduced(sk);
-- 
2.53.0



