Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440599;
	b=QztkUpCju5M51hr5LtgIPg8kJ5L4xJ5Yc6TjHoNwhyOqSHX3siDZKckWCgU/SB6kcGgU
	 M3BkTFRQiqEzWRsveXsfmbuPKoMvBgaudr+PKLSavWQXUBW5+PwvMkBfNkgzR9FlDhAHY
	 6epjq0wl1KRhNYqvkiqbU3dgdiGAe2Bjkg4H/Tv52gT6wByqOcXt94lsqI3N6+/IxZDI+
	 A1dK225DeK1Jw6tlXIua+mtko6Uq2/vFjoc6/UcPPED3QlDlUJSadLbdJoze9ZjDcclBl
	 wFoo7NREsUgyTsmo3kZCdSdgeH08jbHUapSwCyiN+Igsuy5Y+jdrCFtWCUTlo42mMjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gw6OuxqFONheNEvDf/gZ+ZNGzxLK8uUQ/JioPkC+4Xk=;
	b=C0jLH50qB9qV8xMsAqTko9KhViCt3HI9kgjHrJZqr1w4h0z8bxaddmEWhfSzCBopLCck
	 HGlbFH9INp+twhhqCy4YmTVLqYk8Fyr2Kl0gHe0jdWJKJtkUzioGY0sT7JH/u5uQzyV9m
	 IoOcd1Kw3siHOS3K7DzlrP0b8c9+lfBMJWQovQ6SEVJKMw3IxEO2kXuleM/9xSDz7CvuC
	 Vripnu8P6SOBC+pxdFg51jd82eQFxLlN2kmhoOg7OozWOUQIROTv97jL/HmX32z2ao3rp
	 Ckh1NQBjg9bZETwlRQPrWnVYvKSkeeoi7VRSkzUfgZnROSsU5rcwz8Ks4ZwHQBSIFOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RCA5iP4p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63462606A31D;
	Wed, 16 Dec 2026 17:03:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RCA5iP4p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B38971F00936;
	Wed, 16 Dec 2026 17:03:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440599;
	bh=Gw6OuxqFONheNEvDf/gZ+ZNGzxLK8uUQ/JioPkC+4Xk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RCA5iP4pOYnZgnkRiqP30q+rLwjunzir6noirUfSUf54e+OtSL1h1u41kln02oLqe
	 mXQlWdCvaKQlFv/TcuZwgjo75vuw/HKdlef+bsbK7ND3Hh9UX85HvjEBEpj7FI/DMD
	 eNyDjXhk11HWxSi+3FN+jzyZm6Bad6BQGH8vaI7A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 125/747] tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
Date: Wed, 16 Dec 2026 15:43:15 +0100
Message-ID: <20261216145309.032294261@linuxfoundation.org>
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
index 9a180a3f54960..2a7c7660240dc 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -387,7 +387,7 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	sk = __inet6_lookup_established(net, net->ipv4.tcp_death_row.hashinfo,
 					&hdr->daddr, th->dest,
 					&hdr->saddr, ntohs(th->source),
-					skb->dev->ifindex, inet6_sdif(skb));
+					inet6_iif(skb), inet6_sdif(skb));
 
 	if (!sk) {
 		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev),
-- 
2.53.0



