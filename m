Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916569;
	b=eimaoxnCM4/kdwlW4kQd4O5t7aAw8kXSGyhpTOEIq2aMtGZrAsZS45fbDXctfGVjLcN+
	 dtzMvsv7NpGmAnlZSfGyvxhFutWoxTjam42yZWozTmlWlAUMtOX6Xwuk1oknhHsyPH//n
	 rd/mIcd7CAiicQcVn3OKg5Mppfiixq66GP+ISffRtCxC7yy63FWXS5Lg8aCjYMyl+BXzj
	 ae3Q3Mq4OFQ2G43aFmwRdQId5bUEZnhSxZ0gYi4Tko9q0y/u1MdSunLCVsApep+z9ClIa
	 9Dmd1JI120f+fmmzvg5ud4obhsuX3sMHGAFoOdTRQ/yjDutIAGWRTULvUV6ehUeUImA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lEoN3pv4utS6AWazyygVI9uThSdIyAu11vR9l3CccQ4=;
	b=rvR9GkNTwnw11oC9U1wxgV0cKPrchX0cj4TyN9uwRql6TDk6VqEn+OtbbncdJhxhSIQ0
	 RTinQWl00TI9Xk7gLbFHSO3fUNVi1ZAzbI8ncvLy6r/UqBJ2Nc9bPYVW2tM1urJ5NNSBm
	 P78yEKmXmzhyYafQpnUsNs+i7h1f+7hQji/Kil7aXADZoGtPhLHZw6tREsRA3BJJLL8Xt
	 Kdd6QbrjtqJeA1WxPIwnH4tY6rZsB/0SViUYbR3rTYQ6uKjAXd9PrmRz5FfX0+d53apIZ
	 SwnBKtvS4r8C780J1XLBsxk8yDgZcXH3RWGvKY+0ZYGLLccmXc+R77g2RNYT3bIKwwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UEEXdZHP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FF2606A31A;
	Thu, 10 Dec 2026 15:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UEEXdZHP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DCAF1F00A07;
	Thu, 10 Dec 2026 15:29:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916569;
	bh=lEoN3pv4utS6AWazyygVI9uThSdIyAu11vR9l3CccQ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UEEXdZHPQNv9SXGCyiii+MSXNpciiCVvnixEj2N/83Wx402inPsrajTXjY8xszJ4v
	 VuZjKo7Lt/tNsUpxOR6eqDcIK2TbiG/Vd41pafvlyK6AnDF+CNxwoBgbXdZgEEdTcc
	 Po0qy8RQz4dqPHf3mPS7cn16r7jd2dzc9xPrpXEI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 421/502] net/ipv6: Drop HBH for BIG TCP on TX side
Date: Thu, 10 Dec 2026 14:39:29 +0100
Message-ID: <20261210134034.334960250@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 741d069aa488866ae8425f87ad270ed3815ccaac ]

BIG TCP IPv6 inserts a hop-by-hop extension header to indicate the real
IPv6 payload length when it doesn't fit into the 16-bit field in the
IPv6 header itself. While it helps tools parse the packet, it also
requires every driver that supports TSO and BIG TCP to remove this
8-byte extension header. It might not sound that bad until we try to
apply it to tunneled traffic. Currently, the drivers don't attempt to
strip HBH if skb->encapsulation = 1. Moreover, trying to do so would
require dissecting different tunnel protocols and making corresponding
adjustments on case-by-case basis, which would slow down the fastpath
(potentially also requiring adjusting checksums in outer headers).

At the same time, BIG TCP IPv4 doesn't insert any extra headers and just
calculates the payload length from skb->len, significantly simplifying
implementing BIG TCP for tunnels.

Stop inserting HBH when building BIG TCP GSO SKBs.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-3-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/ipv6.h  |  1 -
 net/ipv6/ip6_output.c | 18 ++----------------
 2 files changed, 2 insertions(+), 17 deletions(-)

diff --git a/include/linux/ipv6.h b/include/linux/ipv6.h
index 915548699da86..fe63b8ffe9adf 100644
--- a/include/linux/ipv6.h
+++ b/include/linux/ipv6.h
@@ -168,7 +168,6 @@ struct inet6_skb_parm {
 #define IP6SKB_L3SLAVE         64
 #define IP6SKB_JUMBOGRAM      128
 #define IP6SKB_SEG6	      256
-#define IP6SKB_FAKEJUMBO      512
 #define IP6SKB_MULTIPATH      1024
 };
 
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 4b05b714bd84f..ec1ca26677de5 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -192,7 +192,6 @@ static int __ip6_finish_output(struct net *net, struct sock *sk, struct sk_buff
 
 	mtu = ip6_skb_dst_mtu(skb);
 	if (skb_is_gso(skb) &&
-	    !(IP6CB(skb)->flags & IP6SKB_FAKEJUMBO) &&
 	    !skb_gso_validate_network_len(skb, mtu))
 		return ip6_finish_output_gso_slowpath_drop(net, sk, skb, mtu);
 
@@ -269,8 +268,6 @@ int ip6_xmit(const struct sock *sk, struct sk_buff *skb, struct flowi6 *fl6,
 	struct in6_addr *first_hop = &fl6->daddr;
 	struct dst_entry *dst = skb_dst(skb);
 	struct inet6_dev *idev = ip6_dst_idev(dst);
-	struct hop_jumbo_hdr *hop_jumbo;
-	int hoplen = sizeof(*hop_jumbo);
 	struct net *net = sock_net(sk);
 	unsigned int head_room;
 	struct net_device *dev;
@@ -283,7 +280,7 @@ int ip6_xmit(const struct sock *sk, struct sk_buff *skb, struct flowi6 *fl6,
 	rcu_read_lock();
 
 	dev = dst_dev_rcu(dst);
-	head_room = sizeof(struct ipv6hdr) + hoplen + LL_RESERVED_SPACE(dev);
+	head_room = sizeof(struct ipv6hdr) + LL_RESERVED_SPACE(dev);
 	if (opt)
 		head_room += opt->opt_nflen + opt->opt_flen;
 
@@ -308,19 +305,8 @@ int ip6_xmit(const struct sock *sk, struct sk_buff *skb, struct flowi6 *fl6,
 					     &fl6->saddr);
 	}
 
-	if (unlikely(seg_len > IPV6_MAXPLEN)) {
-		hop_jumbo = skb_push(skb, hoplen);
-
-		hop_jumbo->nexthdr = proto;
-		hop_jumbo->hdrlen = 0;
-		hop_jumbo->tlv_type = IPV6_TLV_JUMBO;
-		hop_jumbo->tlv_len = 4;
-		hop_jumbo->jumbo_payload_len = htonl(seg_len + hoplen);
-
-		proto = IPPROTO_HOPOPTS;
+	if (unlikely(seg_len > IPV6_MAXPLEN))
 		seg_len = 0;
-		IP6CB(skb)->flags |= IP6SKB_FAKEJUMBO;
-	}
 
 	skb_push(skb, sizeof(struct ipv6hdr));
 	skb_reset_network_header(skb);
-- 
2.53.0



