Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442613;
	b=jjkvG8DlZQI0Y9XVjwqaf02vJ00j5pGYbK/51iTJSWnnspYeyULOSUIVjLVkAFnctyK2
	 gX/CfgZZiNvtFlpsrl+gaDqMgh/SKCsvh3c+AFqc8oR6PMA2Xk68H3L5Yx45mFianrTlF
	 IuGaMHFwftZAyBYGe7kDxc/6ROe0E4Zyp56W3ZnizsbmB3+6xN0rLz6OgAY8bPYPtNxjm
	 xVwG3EQ1ayA+55N2XiS4n/e1EVHKy+JM+EwSAFl/alCrptPadWt/fpTKyBdPWZHsgYejT
	 oZiQjv2+vbaZkOLbkYqxfBXBVjaHhUxl2BAbjrIr0F4s4ilSuSkFITT0UXafBdJTlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442613;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RA9Alnglad4VbGnz2ObVFhcBK7U+XxBQOS+J2Qyk/Dg=;
	b=b8Vuc52249tZgRo4+rDN3F3qh1PeB9lKKs3O9GYnozbKU1UASomkuZYYWsWaQkClXdwy
	 bvE03vQuK3ukcZzL+lfFvIjXLN9kjeqs4rek/fGCaMXj7M6iHa9v80DYSmWM3h94xAd8t
	 zbmJTc0MQ+YaFyZSm26DqU1TRx2umhNvyONVa/5ph+5PDG4im9WSOxvxbmpAG7CB/bBHT
	 Iun+c0u2xTr9hv3fp/YzEoCPaDDNY7vGaMSbq7FbGToRMm3D+6ehiRC+c0aihVzmxaAad
	 QU1RWqBgtoPZaTBlsSmGi4CzTn9Dw8vGtC2KRRLO4RHbH3VzvKPrF+7EkDRVcAt892w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujbIg0jL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDA1606A31D;
	Wed, 16 Dec 2026 17:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujbIg0jL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CB791F00936;
	Wed, 16 Dec 2026 17:36:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442612;
	bh=RA9Alnglad4VbGnz2ObVFhcBK7U+XxBQOS+J2Qyk/Dg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ujbIg0jL8JYvc3iB1S9PT6UBh+7NxrouS01jr8Su/wFusSPvFEDcFGw5UHuEuGMI5
	 Vs46oYxaJg3IdUZyyp6+qYiRYX/xQuVQvV6b5xs0kEL5eKeAxGlVhxC/mtoIIXqUiq
	 Vhx2efuQkssguTTWohPpBjbRTlq9qD3/wWyodbIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 098/631] tcp: Pass inet6_iif() to __inet6_lookup_established() in tcp_v6_err().
Date: Wed, 16 Dec 2026 15:44:34 +0100
Message-ID: <20261216145256.694097870@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 6c41e0d18bec1..8fac727f7061c 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -389,7 +389,7 @@ static int tcp_v6_err(struct sk_buff *skb, struct inet6_skb_parm *opt,
 	sk = __inet6_lookup_established(net, net->ipv4.tcp_death_row.hashinfo,
 					&hdr->daddr, th->dest,
 					&hdr->saddr, ntohs(th->source),
-					skb->dev->ifindex, inet6_sdif(skb));
+					inet6_iif(skb), inet6_sdif(skb));
 
 	if (!sk) {
 		__ICMP6_INC_STATS(net, __in6_dev_get(skb->dev),
-- 
2.53.0



