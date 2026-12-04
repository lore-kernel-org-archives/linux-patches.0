Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387939;
	b=CX0mCqmpgD3CNE6CLOq3BEdenpHHFWzs6+XiHiLBpZlhgtzdvjZkoKa/MsWZ5CFefwip
	 lusE9yaCHogCS+hpBmJyqePKn4xHyxEuV8P+Qvn1oGNs/CjWl6PV4DnZj5+1Q93pSmeUb
	 M0QG/VTcyPJPgrwiY0xWm+Pi4Vd+JwsHdVDKquDnvyMDE5ROenxVkrA/WgAYV7XS3RGte
	 kOE9l/WxMZsGrfoKqV3oiuuJ/fsgpJx6XK9KFjBgW+1OOnMcIYgNxtFJpYvH9QT5a5LZ5
	 6+K5+rEmUm9X6LHzxgS29golp+R+8f4x0fBMSvXfgCzrKfVqCqckpYd+2wQc52+Y1gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387939;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rHWheHCfQH9NXoKxzzqVpgiXE8guixNEdvo+2GZXQoQ=;
	b=O8G7UHMhQKHtavz2kCzHrmB+PZg2fvZv9QMTkr2FAzK1/iEHDjgzKSEaoKcHYy9f5aD0
	 4++c4VMpcpBFHG+bJXRcaMnKKXO9tFS8JCVxbF5KEsbfL+D41frSvkWjkaz+x4XBhrbxu
	 kAmvrDMBvxF7WWcUgtKMJLj3FhT3LVmAAJqHc21aXBj7mi5btWk5hZ5Yrxa3VYO+jHdHK
	 D/PmMqZMvYcT3g2lBiPhiP0KcWS757hoNn6StdfMAP+V8fY1e4pSFOEtd+PhZazMy2CME
	 qHIqVsjf/9dzb1Q6Sn0FI4X0bl1U4tIH8VKvMv68zcqtwm54L+I9BM8kMuf3znn4tUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFIBG73M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B88B5606A334;
	Fri,  4 Dec 2026 12:38:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFIBG73M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B601F000CE;
	Fri,  4 Dec 2026 12:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387939;
	bh=rHWheHCfQH9NXoKxzzqVpgiXE8guixNEdvo+2GZXQoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eFIBG73MLw6eEou4xk2ZEKpzhD2lrCjtIUCfyGYoKsD3cutRWl0uJ7FXO513gYXwZ
	 rBk6fHVkKAfy+xvz9D0SmOjg0q8FUP1Wh7c4LS21TThhbwdY/mKlirmpAhqT1n//0h
	 W/soyLIARHAjcWv8OvA1cxw9irbzCP0+ro2FWl3I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0421/1059] netfilter: flowtable: reset transport header after nf_flow_encap_pop()
Date: Fri,  4 Dec 2026 18:59:12 +0900
Message-ID: <20261204100655.236959544@linuxfoundation.org>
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

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[ Upstream commit 08f7882637f2db5b98f521498eeaf94770383a6e ]

nf_flow_encap_pop() pulls vlan/pppoe or ip tunnel headers and resets the
network header, but leaves the transport header pointing into the removed
outer header. Reset the transport header to the inner L4 header, otherwise
later consumers (e.g. GSO segmentation) parse a bogus header.

Fixes: 4cd91f7c290f ("netfilter: flowtable: add vlan support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: adjusted context for the missing flowtable ctx struct, using the local offset variable and two-argument nf_flow_encap_pop() in the IPv4 and IPv6 hook functions. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nf_flow_table_ip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 92c7ef1f0052b..887dae959fbf3 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -394,6 +394,7 @@ nf_flow_offload_ip_hook(void *priv, struct sk_buff *skb,
 
 	nf_flow_encap_pop(skb, tuplehash);
 	thoff -= offset;
+	skb_set_transport_header(skb, thoff);
 
 	iph = ip_hdr(skb);
 	nf_flow_nat_ip(flow, skb, thoff, dir, iph);
@@ -656,6 +657,7 @@ nf_flow_offload_ipv6_hook(void *priv, struct sk_buff *skb,
 	flow_offload_refresh(flow_table, flow, false);
 
 	nf_flow_encap_pop(skb, tuplehash);
+	skb_set_transport_header(skb, sizeof(*ip6h));
 
 	ip6h = ipv6_hdr(skb);
 	nf_flow_nat_ipv6(flow, skb, dir, ip6h);
-- 
2.53.0



