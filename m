Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385151;
	b=I6cAxPjUFqowQydb2yyQWBvP/zrQNIOclqS/eayBzoMd4Mn7/U5JxRin+xsWTcFEp4e8
	 A+HxFwToUFrQElaNVNuxI9eEEcaaKm6AuyAHXbZ/WUlHCkOFxQbBkH/Cw39e2hzS0r5On
	 YNKgHdDYfZVoIxq1yaVT0Qtjs5VGELNImMSxpzEW98TuwpBCbdzGWcn01qxWSzmzga1wa
	 ghuWHrpYzNoxLUkaLqO61D9zLobDgB2IT7NTkFJSnlnYTGaHl+miJ+u9b3m1CvddNoBKR
	 4BG9J2lrr/A97LNJAH5nswCIcRR2eGy8qWdJjWTyeT8ojhJY92HbMkctnPENZxcwC0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385151;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4QQpjUAjH8r6hy9eYJet9rG3FlTLFRKVsiPLK/1V1dk=;
	b=tKLvGf6jIne6Wmc/QuJpWNOfqrYOVJ6prHwxXZ/c/uTeOYYNk3hOTWzNPw2Dr1p4Kc/z
	 mtzG04AcIqLP511A2AvrDjuMOAsYpXEWDc2hT3fX8QA6ai+GE6F6Al18WV1snOQGYAFbe
	 z5dq7KXR9n9jT/jgPpMSLcZn2v4Ca3LcKTiUahdxALnbfvuLOiYd/zw1s2gj3N445lwJT
	 pTfqT9yHAfkIzA/CTnAfcscpcvtk5rxxnkNvNpHRYI8Wmomxn+VbFrzpOLYG9Rzz9zRln
	 86/Txj3tk482hAi5UyFARKFU3s4UvTERkfBOQreBLkETNyWB3r+0N68ew5qr/q0Pmhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="IR/jqZZh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768F5606A322;
	Fri,  4 Dec 2026 11:52:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IR/jqZZh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF5FA1F000C2;
	Fri,  4 Dec 2026 11:52:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385151;
	bh=4QQpjUAjH8r6hy9eYJet9rG3FlTLFRKVsiPLK/1V1dk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IR/jqZZhsQ0hEpdG20ZRpcoWAc1bBpC9PsLkTjAcFuKeEU1jW4SXI7M7Ihmd5Z8ui
	 eCdESMgX9T8U8u70akHCCmjQVZAIdvzHMQEOYeBkSny19GQJA6zGn8x0ndxiG+BIfX
	 iJJploQdjzu3chnT1PUWuvr6PSyFixAycS7nfJUo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0439/1167] netfilter: flowtable: reset transport header after nf_flow_encap_pop()
Date: Fri,  4 Dec 2026 18:57:46 +0900
Message-ID: <20261204100713.450454567@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[ Upstream commit 08f7882637f2db5b98f521498eeaf94770383a6e ]

nf_flow_encap_pop() pulls vlan/pppoe or ip tunnel headers and resets the
network header, but leaves the transport header pointing into the removed
outer header. Reset the transport header to the inner L4 header, otherwise
later consumers (e.g. GSO segmentation) parse a bogus header.

Fixes: 4cd91f7c290f ("netfilter: flowtable: add vlan support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
[ sashal: Kept this branch's two-argument nf_flow_encap_pop(skb, tuplehash) call in the IPv6 hunk context, since the ctx argument and IP tunnel support don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nf_flow_table_ip.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index 9ca4c96b30d0e..dee36aaf5b399 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -418,6 +418,7 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 
 	nf_flow_encap_pop(skb, tuplehash);
 	thoff -= ctx->offset;
+	skb_set_transport_header(skb, thoff);
 
 	iph = ip_hdr(skb);
 	nf_flow_nat_ip(flow, skb, thoff, dir, iph);
@@ -700,6 +701,7 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 	flow_offload_refresh(flow_table, flow, false);
 
 	nf_flow_encap_pop(skb, tuplehash);
+	skb_set_transport_header(skb, sizeof(*ip6h));
 
 	ip6h = ipv6_hdr(skb);
 	nf_flow_nat_ipv6(flow, skb, dir, ip6h);
-- 
2.53.0



