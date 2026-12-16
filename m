Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433203;
	b=FF60Vp8slzWK7VlthP8rp9Em6lsEs5+oXGjHZBIjzXNmotRScLhIhXtizAK04n/3k93g
	 8LLbhqC/H9Ppo7yjXjs7b0ElFhJFOFw+IdIeZfoWqMUi/dCWV+kezyr71SWnBx4ajVJ1B
	 iS5GDoyjZknNu6dbNF8zv5n+3q4PR6JJGW6+SJpGPGg+Lz+am6uyqvfbMEdNxbOLPtWiQ
	 2VLM2+oW1PAK9ZhHTiwRT1uDkR6+GCB7aCu/sR6F2Cfr5TOFwdWFA0nD41gpO4qhmmLXA
	 4+ke8lXx1VRZXan8z/0XLUusdjrU47aj86Gj7OHqKGldvqO6EmENOasO1xpE7z8sLMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433203;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h+keHxaBKffqKiMtSJMfXdZ0gWGQdGVZAhG8ZuJt/IY=;
	b=Stz7maFw13Pz1mBqGI4i+65ipdL9Ki2+fhT3lvtKXGO4KaM68Dt+UF71jD5IjIHzPIih
	 YTQUfDwh4LW+m8ttNKzt9SoTID1iu3EVqjBSUs41ETgy1TVy66obHdAueSg9Zo977l+Pq
	 9Rdlvy6hdM7BOCy3SCgZfx/flS4Alrz6hmimpVk8tHu2kvLpzzKLCY1nuUQneH5UDL1No
	 17sRhQ3FfCygQgSAZ8LhJXeEYFOoaHTVF2hzmk9Je8pRXIindflyCXSr81c7Day60KtKs
	 4FNjwDB9oXXTMIbsx0iYxpDyFFrTKYqXZloYFyx/XMFcmmOW3zMeFfI+smjY9Naiy+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y40Hv52P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8F79606A320;
	Wed, 16 Dec 2026 15:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y40Hv52P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 265EB1F00936;
	Wed, 16 Dec 2026 15:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433203;
	bh=h+keHxaBKffqKiMtSJMfXdZ0gWGQdGVZAhG8ZuJt/IY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y40Hv52P2zh9SNi53Sq4jopD3aGFKlYZuKTXhVRJBC7teoyk9x5POV4XdbC539KQn
	 E2mx25f3BQANNAC1oqUl0fIUszglKBtqwC9o9Ja9JYWnlIRFnz176KixQ90zXhdhx3
	 NrtbEGPE0WWiKLabbAHqy46465cch+lF07D/1owE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0073/1124] tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
Date: Wed, 16 Dec 2026 15:36:54 +0100
Message-ID: <20261216145344.478507920@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 1c634da101e31ff65c055ac1fe0534f9184a9345 ]

tcp_v6_err() passes skb->dev->ifindex to __inet6_lookup_established().

When ICMP is sent to a local address not on loopback device,
ip6_rt_get_dev_rcu() sets dst->dev to lo and ip6_rt_copy_init()
sets rt6i_idev to the actual device.

In ip6_rcv_core(), skb->dev is still lo, but IP6CB(skb)->iif
is set to ip6_dst_idev(skb_dst(skb))->dev->ifindex.

So skb->dev->ifindex is 1 while inet6_iif(skb) points to the
actual device.

Since tcp_v6_err() passes the wrong ifindex, such an ICMP error
is not delivered.

For example, this script creates a socket bound to tun0 and
generates ICMPv6 Port Unreachable to it, but the socket cannot
receive it and getsockopt() fails:

  --ip_version=ipv6
   0 `ip link set lo up`
  +0 `ip6tables -A OUTPUT -p tcp -j REJECT`
  +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
  +0 setsockopt(3, SOL_SOCKET, SO_BINDTODEVICE, "tun0", 4) = 0
  +0 connect(3, ..., ...) = -1 EINPROGRESS (Operation now in progress)
  +0 getsockopt(3, SOL_SOCKET, SO_ERROR, [ECONNREFUSED], [4]) = 0

Let's pass inet6_iif() to __inet6_lookup_established().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261128080700.3828378-9-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/tcp_ipv6.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index c15a106fb1e8d..79a7825b32404 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -418,7 +418,7 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 
 	sk = __inet6_lookup_established(net, &hdr->daddr, th->dest,
 					&hdr->saddr, ntohs(th->source),
-					skb->dev->ifindex, inet6_sdif(skb));
+					inet6_iif(skb), inet6_sdif(skb));
 
 	if (!sk) {
 		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev),
-- 
2.53.0



