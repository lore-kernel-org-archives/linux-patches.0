Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437912;
	b=5pwteZMv5/EudD6kVh1FOmWSWRVf8dk47W5Of6EdTY/yZxnxA6QaC62OUoIj8uLD0sMx
	 TUASyDWRHaPRs0S9CdNAi9KTLAPnvQrbwz7nmlp+z2HDjltGHTDP0q+TUq0xVZoqEaTfT
	 monm68FCGCJWz7v3XugLEGWM8H/QGa5q7SDTXPxpZ1Oob8Gp3wLTEsyfrdjE+de7T3zcR
	 DChndSHWYBGXofCGH+GJADCiVvnFfRUhNTBEHWCau0DQVxUCEm7sg3uY7/jbQCGhxcqv+
	 1z0oIhYiGbxz8PZup37ssDIsXnYf9HyROe/tIo2tr41mTrXlNvfdBDCoQz2jPczFh+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JwVxs1q0tySL/UclaDntiSNBhSxcwfRBPVzEcphKR+M=;
	b=j1ClTvjsRimJgjSwfIwD2+WI0NM+AuRJ+UkbOXS/2l79UkeMD03MIV5SJi4sgH5C84mw
	 M/m+tNcXOAs4jZqgg+JxjUeVkqKWe0pMm3Y0B/WesaJ6XRsIBJ3DgxemTcF1W6P3qG7kg
	 qha97itwVygG7XesKtL+1qMlmwTL0t5e5rYCgGHQEnvv9zTQLq0XMC+V2SEEwG8o4kx68
	 lpZTB0ErGDHiyzuCCQtHNxdwII1VKY9Dqk5uqQeI+1UUPaPhV0UCaFzjRbx/8mA7BvcPc
	 41CSuijtVOCWEvcXqUXWdCJ//XzNuseg4sNeafKxP2cpjJE24KC8v+Tv2lT+IB0h+Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XSoFpIvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6DF9606A321;
	Wed, 16 Dec 2026 16:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XSoFpIvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B87641F00936;
	Wed, 16 Dec 2026 16:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437912;
	bh=JwVxs1q0tySL/UclaDntiSNBhSxcwfRBPVzEcphKR+M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XSoFpIvKmnkHcEeBMkE0zHo8+W/hMFOiTfU29fuXlwJlAYU6HKOWB+bcyZ1yxVepr
	 YkeYVfCFvKe1hEfR66lmX+M6ei7FdVm6Y2JVP9W3Zd6lHS5sw0yW8OnU7275tChTvD
	 /rSSP1DWn+oIhgALOsRn6wCi2HCk1ehP55IhrsTc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 156/986] ipv6: rpl: fix skb->csum updates in ipv6_rpl_srh_rcv()
Date: Wed, 16 Dec 2026 15:40:15 +0100
Message-ID: <20261216145333.295229261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Andrea Mayer <andrea.mayer@uniroma2.it>

[ Upstream commit 173237d180cff39879b057f3498ded6468dd33ca ]

With CHECKSUM_COMPLETE, ipv6_rpl_srh_rcv() does not update skb->csum
correctly. It decrements Segments Left and writes the next segment into
the IPv6 destination address before skb_postpull_rcsum(), which then
removes the modified bytes instead of the received ones. The same
happens on the loopback path, where skb->csum is not updated for the
Hop Limit decrement.
If the packet is then delivered on the same node and skb->csum was
computed in software, for instance by conntrack, UDP can drop the packet
as a checksum error. With skb->csum computed by the device, TCP can
instead log a "hw csum failure", as if the device had computed a wrong
skb->csum.

Fix this by updating the decompressed copy of the SRH instead, and by
writing the new destination address into the packet after
skb_postpull_rcsum(), which now covers all the bytes between the network
header and skb->data. On the loopback path, update skb->csum for the Hop
Limit decrement with csum_replace().
Since the SRH is updated in the copy, Segments Left and the destination
address are written into the packet after the pskb_expand_head() later
in the function, as the following commit needs. For the same reason,
when a loop is detected, the ICMP Parameter Problem now carries the
packet without the Segments Left decrement for the segment being
processed, as the other Parameter Problems of the routing headers do.

Found by manual code inspection, and reproduced in a VM without kernel
changes or error injection. Kuniyuki Iwashima also pointed out that
skb_postpull_rcsum() is applied to the modified header. With skb->csum
computed by an nftables ct rule, UDP can drop the datagrams sent through
RPL segments of the same node. With this patch, the datagrams sent by
the reproducer are delivered.

Fixes: 8610c7c6e3bd ("net: ipv6: add support for rpl sr exthdr")
Suggested-by: Kuniyuki Iwashima <kuniyu@google.com>
Signed-off-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Link: https://patch.msgid.link/20261206184514.38-2-andrea.mayer@uniroma2.it
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/exthdrs.c | 34 ++++++++++++++++++++++------------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/net/ipv6/exthdrs.c b/net/ipv6/exthdrs.c
index f680df587769c..5a2e222cdf901 100644
--- a/net/ipv6/exthdrs.c
+++ b/net/ipv6/exthdrs.c
@@ -488,6 +488,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	struct net *net = dev_net(skb->dev);
 	struct ipv6hdr *oldhdr;
 	unsigned int chdr_len;
+	struct in6_addr addr;
 	unsigned char *buf;
 	int accept_rpl_seg;
 	int i, err;
@@ -551,9 +552,6 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return -1;
 	}
 
-	hdr->segments_left--;
-	i = n - hdr->segments_left;
-
 	buf = kcalloc(struct_size(hdr, segments.addr, n + 2), 2, GFP_ATOMIC);
 	if (unlikely(!buf)) {
 		kfree_skb(skb);
@@ -562,6 +560,8 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 
 	ohdr = (struct ipv6_rpl_sr_hdr *)buf;
 	ipv6_rpl_srh_decompress(ohdr, hdr, &ipv6_hdr(skb)->daddr, n);
+	ohdr->segments_left--;
+	i = n - ohdr->segments_left;
 	chdr = (struct ipv6_rpl_sr_hdr *)(buf + ((ohdr->hdrlen + 1) << 3));
 
 	if (ipv6_addr_is_multicast(&ohdr->rpl_segaddr[i])) {
@@ -578,17 +578,16 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 		return -1;
 	}
 
-	swap(ipv6_hdr(skb)->daddr, ohdr->rpl_segaddr[i]);
+	addr = ohdr->rpl_segaddr[i];
+	ohdr->rpl_segaddr[i] = ipv6_hdr(skb)->daddr;
 
-	ipv6_rpl_srh_compress(chdr, ohdr, &ipv6_hdr(skb)->daddr, n);
-
-	oldhdr = ipv6_hdr(skb);
+	ipv6_rpl_srh_compress(chdr, ohdr, &addr, n);
 
 	skb_pull(skb, ((hdr->hdrlen + 1) << 3));
-	skb_postpull_rcsum(skb, oldhdr,
-			   sizeof(struct ipv6hdr) + ((hdr->hdrlen + 1) << 3));
+	skb_postpull_rcsum(skb, skb_network_header(skb),
+			   -skb_network_offset(skb));
 	chdr_len = sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3);
-	if (unlikely(!hdr->segments_left ||
+	if (unlikely(!ohdr->segments_left ||
 		     skb_headroom(skb) < chdr_len + skb->mac_len)) {
 		if (pskb_expand_head(skb, chdr_len + skb->mac_len, 0,
 				     GFP_ATOMIC)) {
@@ -597,9 +596,10 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			kfree(buf);
 			return -1;
 		}
-
-		oldhdr = ipv6_hdr(skb);
 	}
+
+	oldhdr = ipv6_hdr(skb);
+
 	skb_push(skb, chdr_len);
 	skb_reset_network_header(skb);
 	skb_mac_header_rebuild(skb);
@@ -608,6 +608,7 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	memmove(ipv6_hdr(skb), oldhdr, sizeof(struct ipv6hdr));
 	memcpy(skb_transport_header(skb), chdr, (chdr->hdrlen + 1) << 3);
 
+	ipv6_hdr(skb)->daddr = addr;
 	ipv6_hdr(skb)->payload_len = htons(skb->len - sizeof(struct ipv6hdr));
 	skb_postpush_rcsum(skb, ipv6_hdr(skb),
 			   sizeof(struct ipv6hdr) + ((chdr->hdrlen + 1) << 3));
@@ -622,6 +623,10 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 	}
 
 	if (skb_dst_dev(skb)->flags & IFF_LOOPBACK) {
+		/* payload_len, nexthdr and hop_limit */
+		__be32 *hlim_word = (__be32 *)ipv6_hdr(skb) + 1;
+		__be32 old;
+
 		if (ipv6_hdr(skb)->hop_limit <= 1) {
 			__IP6_INC_STATS(net, idev, IPSTATS_MIB_INHDRERRORS);
 			icmpv6_send(skb, ICMPV6_TIME_EXCEED,
@@ -629,8 +634,13 @@ static int ipv6_rpl_srh_rcv(struct sk_buff *skb, struct inet6_dev *idev)
 			kfree_skb(skb);
 			return -1;
 		}
+		old = *hlim_word;
 		ipv6_hdr(skb)->hop_limit--;
 
+		if (skb->ip_summed == CHECKSUM_COMPLETE)
+			csum_replace(&skb->csum, (__force __wsum)old,
+				     (__force __wsum)*hlim_word);
+
 		skb_pull(skb, sizeof(struct ipv6hdr));
 		goto looped_back;
 	}
-- 
2.53.0



