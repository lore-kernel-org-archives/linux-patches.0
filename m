Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916572;
	b=V5Ly+aosthYvDDZ74D3yQpH1yQ9MDtE7Hs4kd0QdAMeT7R3SIta4L1/iWzlbQUYcz3OZ
	 eaG/YHw9Z2g3GL48z8qXUmtjkvqxnKef6QxyVDD+3++DSlwkOEYjqiQ0YspTzDo3zafqu
	 Gw3PJW/FtfDYNmy5n9st6eWXwjkg1DI7bIWb0Mz22TwK5WKAZvPF3oi6JWbINftPuvMtF
	 p3GBgJLtGMQdJeoEiWQoluCrdrQYOcjqKtLVQHbPgnA1FwwsNrxhrF0WOPivqBXX38wdV
	 j2fb3q/RMty5DlSWMJBwjarLfNfwX5FELM0nAFbdriMwK4kfpHK78GQEi0dDy6FYDTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoT32+wjAzySkcF9veINWOUJ8gTwoxowzPNvLdKF2d8=;
	b=mrLCH1yeihqv8ZTZjZ5J1389ePLyDqe9I/3x5F9fmULTgc0VzB71XNFuWwBS92Pa02JT
	 LaiEbyOq54j/CnGeyABMJyTfR8lz5nQ5DNQl2nZOb+1qyIeZ+QzKhQQRbLq6U5CG/YiKe
	 SGGiSfe8RYqgAyVWDR8NCZHgYi1J+BPMDAm3ZbI1mfEPuWyjD8VshtoXI9dhRJiQ61qYq
	 jSLVILM5M2DdQPRaFB/J+IX7blfriy5psPV0LYE2jVT5PAyjsF0i+xieZMGE4jaTxfU6R
	 qM/rvUVjYzA8pGJwtHoAUpkyFtx0gIVff7xzRrkbFUFTGeOADvcNw98nMlPB198pb9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gAv5N2H4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34859606A31A;
	Thu, 10 Dec 2026 15:29:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gAv5N2H4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A0F61F00936;
	Thu, 10 Dec 2026 15:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916571;
	bh=AoT32+wjAzySkcF9veINWOUJ8gTwoxowzPNvLdKF2d8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gAv5N2H415vcFrCUGRmjHoS0IgMpNQRyi/m8dr308nLG3le7Q5hf+YPz82g7JTudx
	 ne0K9J1eEf9i9B5bhJGPIvliJ0Qg5Z8Ls8MajofAWUe16i43+Luy80u9/NLZPbRyQz
	 hzsYuiBG8jkJVUPYmFOjmvwxgxGllMuLTU6KfV7Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 422/502] net/ipv6: Drop HBH for BIG TCP on RX side
Date: Thu, 10 Dec 2026 14:39:30 +0100
Message-ID: <20261210134034.359510916@linuxfoundation.org>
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
index e3bb10468061c..7d902112dde83 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -121,8 +121,6 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
 		if (NAPI_GRO_CB(skb)->proto != IPPROTO_TCP ||
 		    NAPI_GRO_CB(skb)->encap_mark ||
 		    p->encapsulation ||
-		    (p->protocol == htons(ETH_P_IPV6) &&
-		     p->mac_header < sizeof(struct hop_jumbo_hdr)) ||
 		    (p->protocol != htons(ETH_P_IPV6) &&
 		     p->protocol != htons(ETH_P_IP)))
 			return -E2BIG;
diff --git a/net/ipv6/ip6_offload.c b/net/ipv6/ip6_offload.c
index 5e8a4eb72dfb8..3cf0ef38bcd03 100644
--- a/net/ipv6/ip6_offload.c
+++ b/net/ipv6/ip6_offload.c
@@ -361,40 +361,14 @@ INDIRECT_CALLABLE_SCOPE int ipv6_gro_complete(struct sk_buff *skb, int nhoff)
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



