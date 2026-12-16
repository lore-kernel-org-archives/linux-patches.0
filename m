Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443516;
	b=aOO8tDQ3pO2IkmU+d8em3ayRj/yWtSKMUWSDFiRsaGFjMEfDnyMkkOMmZ0YelOAltIgi
	 izD8YLlnoTxnreyJsY3A1VMvdVXxs9y9/paB6fVyFAxsRDteIyMghxyfwy97oHnKLsM1I
	 y8LSz0mrnl0Vvh2MziOygM3TjlwYTHLhqkAlvI+skD5obd+LNk2O3DF3ZID6oXWF0zihW
	 6xW1fkJ6xvSfrFojucPdu7MkhUTwZcACaEAy1nQZB5q4FWB/Q7AWHEzBHxWsHnHPefjNA
	 6Rk2L0dkLC1ZFRuUX3MGJZtlVCM/hNv0w5TG4bNqB1YFZ6DXa0R754MsJEJfuHpL1sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Frw/cb66FeDYJMbp5EqsHIL2sTNMoh8+QSqm7yVps1Y=;
	b=Fff5KZEFWLhhrwvAn89uFLZg7kMRhsa4KvCDqqPk4ZI2wtECEDvUqS8tMUaZebANli3m
	 g119jHt4BYiqFXkCTH9Uvif0trsBILIcn1IiKe/+L5yGaPidz7mZnvm6I7KqJfnB/Z8WF
	 NZOi8D9Y9JbW+RJ9DCJwPMOJ92AyGXyvPwY+mS2kvhkPdB6GxmiIT7IpE4eV+tfAM59YI
	 ol3tsWBCPh1XfwKqn+6z3oRdqSEnB1Gyk7eNvsBOrLYQOLtrBRiBkI1/3Hf+D1572Us++
	 bwfuwiTv+/s/PXudiSBMC4tZGTVpqbPyM6aaJupY6JBI/XEqDCXEWUswR5uDVTwthYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qIU7kfIC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE8C6606BE65;
	Wed, 16 Dec 2026 17:51:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qIU7kfIC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 144E11F0157D;
	Wed, 16 Dec 2026 17:51:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443515;
	bh=Frw/cb66FeDYJMbp5EqsHIL2sTNMoh8+QSqm7yVps1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qIU7kfICKh0GDoo0JXHQuj+6sA7iQNSP7DWwtvt51Xxwn8suTuOemwFgbZSMvQwHR
	 uiHluaQ+vNYodgrbPiOtWoWVoVIVHBCV1p4080bDzQAN/R/qx55IaI5bU9a7tEvvI/
	 H2iqtpqG9LvgZsdF6TIx33OACqubV9QKd8NPtPdE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 414/631] xfrm: move mark and oif flowi decode into common code
Date: Wed, 16 Dec 2026 15:49:50 +0100
Message-ID: <20261216145305.025825200@linuxfoundation.org>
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

From: Florian Westphal <fw@strlen.de>

[ Upstream commit 45f87dd6b309b29541224e8212591abb6d294406 ]

flowi4_oif/flowi6_oif and mark are aliased to flowi_common field, i.e.
all can be used interchangeably.

Instead of duplicating place this in common code.
No functional changes intended.

Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Stable-dep-of: f0c21f107b22 ("xfrm: fix selector matching for IPv6 atomic fragments")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/xfrm/xfrm_policy.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/net/xfrm/xfrm_policy.c b/net/xfrm/xfrm_policy.c
index 0097f162c7b9b..9ca844e03301b 100644
--- a/net/xfrm/xfrm_policy.c
+++ b/net/xfrm/xfrm_policy.c
@@ -3421,14 +3421,8 @@ decode_session4(struct sk_buff *skb, struct flowi *fl, bool reverse)
 	int ihl = iph->ihl;
 	u8 *xprth = skb_network_header(skb) + ihl * 4;
 	struct flowi4 *fl4 = &fl->u.ip4;
-	int oif = 0;
-
-	if (skb_dst(skb) && skb_dst(skb)->dev)
-		oif = skb_dst(skb)->dev->ifindex;
 
 	memset(fl4, 0, sizeof(struct flowi4));
-	fl4->flowi4_mark = skb->mark;
-	fl4->flowi4_oif = reverse ? skb->skb_iif : oif;
 
 	fl4->flowi4_proto = iph->protocol;
 	fl4->daddr = reverse ? iph->saddr : iph->daddr;
@@ -3499,7 +3493,6 @@ decode_session6(struct sk_buff *skb, struct flowi *fl, bool reverse)
 	struct ipv6_opt_hdr *exthdr;
 	const unsigned char *nh = skb_network_header(skb);
 	u16 nhoff = IP6CB(skb)->nhoff;
-	int oif = 0;
 	u8 nexthdr;
 
 	if (!nhoff)
@@ -3507,12 +3500,7 @@ decode_session6(struct sk_buff *skb, struct flowi *fl, bool reverse)
 
 	nexthdr = nh[nhoff];
 
-	if (skb_dst(skb) && skb_dst(skb)->dev)
-		oif = skb_dst(skb)->dev->ifindex;
-
 	memset(fl6, 0, sizeof(struct flowi6));
-	fl6->flowi6_mark = skb->mark;
-	fl6->flowi6_oif = reverse ? skb->skb_iif : oif;
 
 	fl6->daddr = reverse ? hdr->saddr : hdr->daddr;
 	fl6->saddr = reverse ? hdr->daddr : hdr->saddr;
@@ -3618,6 +3606,18 @@ int __xfrm_decode_session(struct net *net, struct sk_buff *skb, struct flowi *fl
 		return -EAFNOSUPPORT;
 	}
 
+	fl->flowi_mark = skb->mark;
+	if (reverse) {
+		fl->flowi_oif = skb->skb_iif;
+	} else {
+		int oif = 0;
+
+		if (skb_dst(skb) && skb_dst(skb)->dev)
+			oif = skb_dst(skb)->dev->ifindex;
+
+		fl->flowi_oif = oif;
+	}
+
 	return security_xfrm_decode_session(skb, &fl->flowi_secid);
 }
 EXPORT_SYMBOL(__xfrm_decode_session);
-- 
2.53.0



