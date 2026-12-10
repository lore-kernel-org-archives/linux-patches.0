Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915100;
	b=h+sn1u2Ouvxfla3jLDzF8aYvcdrDflWRbjRlwUer2b5Zv5TXDFDXZJFkliULsDmz/6p0
	 3c5PDWLMNrhS5TSdzlv4AXLOUwFHBpbS5IH6M4k15wJjw4XMjdhI6Nju02f/FkTtrrRlj
	 lQuxA0RhuBNcAr9wM25ZhWUQ5ZvwqEJqJ11Cji480qmRz5Zz3Q7nkcyUGim1ZzoDEJi88
	 rXbeiCWJkZtiTgqdG+eYBP1nspCDiABeGYB2IvBB4tmPgmdOKeWWwkrOwl4ToHIOgXC/D
	 xZCbgXn6m+26dAaKJYN/eR8Kgjpx9zFEcLQVXvhQIAM3IZUCQyklti7C9BnuE1nKZSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kSVCwhdZZrngsjF0csCs5l+YmccUVbKacJjaGh8GDeE=;
	b=jMSHV4egUNvMPRh8iWLiy1e0Blg/eTOitUsHE6THP1S+zwUx/3EeH0pJFI7TljTNzmNe
	 296BDdFlTRBOrlzFL98cL29gobGmZ/LuHGKLt9k18xk5cFDbiJP0C4ZuhXflvkLOsx0wA
	 r1p7fPoz5mf1lK877eHsT5RCYwvJoOaE8E25n8ON8ioM+bxfmRZbixA3BYIG+kD//jCl4
	 swRyB9Hw3tIXy/oMvIniDfwtZBQwcxNlhP8UuJQHH7ptFRvu0ZtT/ZN3OpMFGfU0JWW3T
	 m7nVwdhBIvOBZliBXmGI+5LFX71NKqTbFaFk98hWTo32jI7xDCdBE5cfevFKM9qzliw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ovbJN8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58E1F606A31A;
	Thu, 10 Dec 2026 15:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2ovbJN8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3848E1F00A04;
	Thu, 10 Dec 2026 15:04:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915100;
	bh=kSVCwhdZZrngsjF0csCs5l+YmccUVbKacJjaGh8GDeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2ovbJN8wS+BHHo7fwdsfjadIKNDNEMzZhfjFxgnJmc02HBuRuLFZXS0qoYQdfuSdD
	 MGq0ae2iSRzi78KHkDR6q59E5puGWwsVbjqy74edWmyiH7uDBVDKumH9RPKFV0bj74
	 uuFgTcwBBNHmIpQKD47X0atFcK4eMJD5E323ZTUw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 502/592] net/ipv6: Drop HBH for BIG TCP on RX side
Date: Thu, 10 Dec 2026 14:39:33 +0100
Message-ID: <20261210134044.972335542@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 81be30c1f5f2bffda1f04c0efd0746af10b9643a ]

Complementary to the previous commit, stop inserting HBH when building
BIG TCP GRO SKBs.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260205133925.526371-4-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/gro.c         |  2 --
 net/ipv6/ip6_offload.c | 28 +---------------------------
 2 files changed, 1 insertion(+), 29 deletions(-)

diff --git a/net/core/gro.c b/net/core/gro.c
index f85b9c4c3fbd7..5ce56579b08d3 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -119,8 +119,6 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 		if (NAPI_GRO_CB(skb)->proto != IPPROTO_TCP ||
 		    NAPI_GRO_CB(skb)->encap_mark ||
 		    p->encapsulation ||
-		    (p->protocol == htons(ETH_P_IPV6) &&
-		     p->mac_header < sizeof(struct hop_jumbo_hdr)) ||
 		    (p->protocol != htons(ETH_P_IPV6) &&
 		     p->protocol != htons(ETH_P_IP)))
 			return -E2BIG;
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index ec59b378ba352..0ef409e4295e6 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -354,40 +354,14 @@ INDIRECT_CALLABLE_SCOPE int ipv6_gro_complete(struct sk_buff *skb, int nhoff)
 	const struct net_offload *ops;
 	struct ipv6hdr *iph;
 	int err = -ENOSYS;
-	u32 payload_len;
 
 	if (skb->encapsulation) {
 		skb_set_inner_protocol(skb, cpu_to_be16(ETH_P_IPV6));
 		skb_set_inner_network_header(skb, nhoff);
 	}
 
-	payload_len = skb->len - nhoff - sizeof(*iph);
-	if (unlikely(payload_len > IPV6_MAXPLEN)) {
-		struct hop_jumbo_hdr *hop_jumbo;
-		int hoplen = sizeof(*hop_jumbo);
-
-		/* Move network header left */
-		memmove(skb_mac_header(skb) - hoplen, skb_mac_header(skb),
-			skb->transport_header - skb->mac_header);
-		skb->data -= hoplen;
-		skb->len += hoplen;
-		skb->mac_header -= hoplen;
-		skb->network_header -= hoplen;
-		iph = (struct ipv6hdr *)(skb->data + nhoff);
-		hop_jumbo = (struct hop_jumbo_hdr *)(iph + 1);
-
-		/* Build hop-by-hop options */
-		hop_jumbo->nexthdr = iph->nexthdr;
-		hop_jumbo->hdrlen = 0;
-		hop_jumbo->tlv_type = IPV6_TLV_JUMBO;
-		hop_jumbo->tlv_len = 4;
-		hop_jumbo->jumbo_payload_len = htonl(payload_len + hoplen);
-
-		iph->nexthdr = NEXTHDR_HOP;
-	}
-
 	iph = (struct ipv6hdr *)(skb->data + nhoff);
-	ipv6_set_payload_len(iph, payload_len);
+	ipv6_set_payload_len(iph, skb->len - nhoff - sizeof(*iph));
 
 	nhoff += sizeof(*iph) + ipv6_exthdrs_len(iph, &ops);
 	if (WARN_ON(!ops || !ops->callbacks.gro_complete))
-- 
2.53.0



