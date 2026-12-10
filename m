Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913319;
	b=Z2wDKk5Vwh97P2N7MmoCnWlf5R09GdQPPQifZc0WXLTCJD3dGY+v+3S2V6och1gxneBK
	 j6sz7IXNgrR6NFYcdWamvEgwe43v6Xr7SsSVEKBUrTwACc1f+tV+42Yog+9F/Bfo7+qQC
	 SKI+xQ+RrXnpu0gah0m8xA38heaZch4+GRcWSNU4sQC/mQMHENi3pXT8LIhX6rAxwskLP
	 hYeoDes9mBKeIXyTQQLLuK1ndbMuz8VXFkhvfAz+POWTFuzPxCvbGS3+vSvz2GG2w18Sq
	 Z/JoNs/dxejAhc9rzeygfJyCn0yKrgwjdb/9hkqTarSLwOzL9kFwvoEUW+F99qiI3+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KUxrbVs5ApxYDLpfH4NdTTESiyB9jDlU9ZymP75bUVA=;
	b=NcdEom0ZBuSwqM5PQx0f7v2Db8ekQinpTbABQ4F368NeGxCAI1XALnCLtig7XvaDioCX
	 RZSJUsLLiroZdVruf2x7PJS6wH/8qICfwcbNY/+HvS7N4Z+V57+REwpFNHkvb7h+uxRHR
	 ok+1Xi6VYa3lU4UH5KOWyJZz/DkkpTnHi2Hb6qH2U/h2p4Fhw83jsoP52p3VoWVqFZ1O5
	 MrgZfJfntmWHdbO4Y2ILWdS7v4iift1KkyQLGN5eIGMi/2KOem5ZLjyRDvororYfC1jYC
	 b089SpYsyE1d3viTmsDUwd3hfe8Sooo8BN2UVpCB7MbxPXVGd0nFpsJQeRwj+ltnv+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yHu8Xzwb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0210B606A32E;
	Thu, 10 Dec 2026 14:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yHu8Xzwb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 572421F00A07;
	Thu, 10 Dec 2026 14:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913318;
	bh=KUxrbVs5ApxYDLpfH4NdTTESiyB9jDlU9ZymP75bUVA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yHu8Xzwb1oGOfs61P8RGza8QQUA7y+L+RvtKH60LkgKRe1AgLXNNV7WWlVF7d9bXY
	 raAbGpzVfwGFEWo9j86iYJ4ivH+5MahG09ebBRcslkME90n4rqz77v3nXEYeha6cKL
	 pUcfN6XhpDpeZhiQoa7/50FCYBaEL741+NSJKhoo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 454/588] net/ipv6: Drop HBH for BIG TCP on RX side
Date: Thu, 10 Dec 2026 14:38:46 +0100
Message-ID: <20261210134043.462981654@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index 87ccc393721e8..4e4bfb221ea22 100644
--- a/net/core/gro.c
+++ b/net/core/gro.c
@@ -120,8 +120,6 @@ int skb_gro_receive(struct sk_buff *p, struct sk_buff *skb)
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



