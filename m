Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915202;
	b=KtZ2An6Qa2q+VJ3ntIO5ofIYWU2i0IsB2/ozgWdE1O32gncWSd0oJkR6F5IGaiHdkMCm
	 U7i96TudMqOBEXUAVhquADBIB6g7dGCEFi8fx3uSRKx7awJW0HVNkYpiRLCVkNaIWAQtS
	 WiE1wSoc+j6EXTeg3ptuU10PER2xuRe4DNVtl7K99xSURqJwqXauROGl67ZXPrwB450sE
	 hHSHmYwlFqnUzaUI6piwoxeuvR/Xb+SG1JNSssqWYIxLPe9VOmB86RYUbKqcOm/7k9yT5
	 wiGDVJ5i77xLbR+2Z0spqpaOd3Q7P44y3QO3NbvRKAykB2+Ge2/1DLnLPTYddrYh3Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915202;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMMJaP2WBzRCnEQ5Ql3N7Bedi5tmB7bxk4i7UFFT1kM=;
	b=VB5/uJr/qIW8WO8ziC8VdEnVV2LUUxyuzVWvaYipeUYRgCLkMhV+ksSY2I1UIrwM80lM
	 rxNLe7sgeaTkZt19i1YA1eNXToKqEBNHzKbe35DHa4WYCByKJK7051nuYFkAdp2Ai/RJa
	 0ugxXkA/6vXeUXrtpn0Cm7yVyoTlIWhQZNUg+KeVX02aELuNuSauve8KA/IzUwJ4Z5xQK
	 ZhZwRnDwl8n55apJ3sCiw1kAye+1tIO0LVWeNfFxzLEtzPH3ZiKdM7DRUkiv7ZeQFW9yM
	 0Mw6Thkz5x8mfeC/K6DHaIRPQajdxa5jNyqHr3irirIeZk9tiTnGJ/wQY+V0ASJPw1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bdh7gFrQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E2F606A331;
	Thu, 10 Dec 2026 15:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bdh7gFrQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADA311F00A04;
	Thu, 10 Dec 2026 15:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915202;
	bh=hMMJaP2WBzRCnEQ5Ql3N7Bedi5tmB7bxk4i7UFFT1kM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bdh7gFrQJdbEEpB9zG8Fr51Z/asMgdjl8FjUmZ7mEGKD8IDkFWvu3J3FbiHd1VQA4
	 peChNMJ12iw6/zpRJ5ECcQiOqcguqEleDQ4nctVSLtzf3hQyUIikYULecNoXNGew9D
	 W5EKJ3K0PhUwbTJ28qYvNvOFoMjjidlzQShyFNVY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	VEGA <vega@nebusec.ai>,
	Sashiko <sashiko-bot@kernel.org>,
	Luxiao Xu <rakukuip@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.12 539/592] netfilter: bridge: detach conntrack template on invalid IP frames
Date: Thu, 10 Dec 2026 14:40:10 +0100
Message-ID: <20261210134045.863726466@linuxfoundation.org>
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

From: Luxiao Xu <rakukuip@gmail.com>

commit 75dc1bad7897766e722e1552e5408e2497d6be36 upstream.

A bridge rule such as nftables `ct zone set` can attach a conntrack
template with IP_CT_NEW to an skb before nf_ct_bridge_pre() runs. When
a frame has an ETH_P_IP or ETH_P_IPV6 protocol, nf_ct_bridge_pre()
performs header pull, length trimming, and nf_ct_br_ip_check() /
nf_ct_br_ipv6_check() validation before invoking defragmentation and
nf_conntrack_in().

If any of those six checks fails, nf_ct_bridge_pre() returns NF_ACCEPT
immediately without passing the skb to nf_conntrack_in(), which would
normally clear skb->_nfct and drop the template reference on parse
failure. Because nft_ct_get_eval() evaluates NFT_CT_STATE from ct and
ctinfo before rejecting template objects, the retained template causes
malformed, truncated, or wrong-version IP frames to match `ct state new`
instead of `ct state invalid`.

Jump to a shared error path that calls nf_reset_ct(skb) before returning
NF_ACCEPT on all IPv4 and IPv6 header/length rejection paths so the
template reference is released and the frame is treated as invalid,
even on kernels without downstream template filtering in ct readers.

[ While at it, drop packet if pskb_trim_rcsum() fails, when memory is
  exhausted. --pablo ]

Fixes: 3c171f496ef5 ("netfilter: bridge: add connection tracking system")
Cc: stable@vger.kernel.org
Reported-by: VEGA <vega@nebusec.ai>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/patchset/3cf187b612fd78f8835fa9dad870326ce380f82f.1785479514.git.zhilinz@nebusec.ai
Signed-off-by: Luxiao Xu <rakukuip@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Acked-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/bridge/netfilter/nf_conntrack_bridge.c |   16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

--- a/net/bridge/netfilter/nf_conntrack_bridge.c
+++ b/net/bridge/netfilter/nf_conntrack_bridge.c
@@ -258,28 +258,28 @@ static unsigned int nf_ct_bridge_pre(voi
 	switch (skb->protocol) {
 	case htons(ETH_P_IP):
 		if (!pskb_may_pull(skb, sizeof(struct iphdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = skb_ip_totlen(skb);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ip_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV4;
 		ret = nf_ct_br_defrag4(skb, &bridge_state);
 		break;
 	case htons(ETH_P_IPV6):
 		if (!pskb_may_pull(skb, sizeof(struct ipv6hdr)))
-			return NF_ACCEPT;
+			goto invalid;
 
 		len = sizeof(struct ipv6hdr) + skb_ipv6_payload_len(skb);
 		if (pskb_trim_rcsum(skb, len))
-			return NF_ACCEPT;
+			return NF_DROP;
 
 		if (nf_ct_br_ipv6_check(skb))
-			return NF_ACCEPT;
+			goto invalid;
 
 		bridge_state.pf = NFPROTO_IPV6;
 		ret = nf_ct_br_defrag6(skb, &bridge_state);
@@ -294,6 +294,10 @@ static unsigned int nf_ct_bridge_pre(voi
 		return ret;
 
 	return nf_conntrack_in(skb, &bridge_state);
+
+invalid:
+	nf_reset_ct(skb);
+	return NF_ACCEPT;
 }
 
 static unsigned int nf_ct_bridge_in(void *priv, struct sk_buff *skb,


