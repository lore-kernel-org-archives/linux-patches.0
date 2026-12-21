Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869929;
	b=uENo1jMYfeaevRRB1v+fbpQZY1HM3hHSUD4kccqtBYvvQZYN3NIVPXhUtlDxQxfGvlqx
	 ofVd/B7Skcl4ostqRGwkN23uMN0FMiuMETqUWesOyce/AKNl/7rmHbOzmdwc9vrNEtu2K
	 LtRxdFysXW3eh4lyYnqh6gcZMxIAq1gIYZC6OAbGNGTj0B37M/0lrCU8SEAvtjuRp53vG
	 CflgP9/aHsNssxbiskFU0iFEhiQ6PcuXgrqaQqpnAIrSLSKDZXQgEQohW68Bdxt70wKEI
	 yRJ1zWgcBJw9J52XuPyFJI/qduBqpCswx/6BEZ/M+LWURydpbBtj+RyfX4Ss58brX+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869929;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7lxpeBiiHyfiSCRqYlMFb548NObc7imB0sCyB/cXOcM=;
	b=JFxQKRThnVQsIDx3SfdaVmjfyIMSutDwseIjxER1Xltux7LFJHI+82PwHPnlRoyA79PE
	 DnuriZ9Ofd48f/1JTvFl1xM6JDQutiKLo6eWAE8HwPzi+cKNWz/bGmxjK3mKln2NTiDnP
	 U00xF6cVBQrfgk0aNwpSTJwQLAEsdpQYG1BuxlfVUy9tIl3JaYKDbw2rue9FHykdcLbkK
	 osWxrSoffSzur3Iryv/uG5bD1vkwkWGFWVd/GIPU1zRotVKGVGbSDBCu0lztAhPsP46mR
	 4wJO+hTQd+5lnVNTx20vRB2U+1OjIbX7kc6tyYicznSkM/CISuEjiGODoM7tLqgToGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGAYZs0i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8D53606A31A;
	Mon, 21 Dec 2026 16:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bGAYZs0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36FAB1F000D9;
	Mon, 21 Dec 2026 16:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869929;
	bh=7lxpeBiiHyfiSCRqYlMFb548NObc7imB0sCyB/cXOcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bGAYZs0iYyquzf3AHo+hnIlTrw2mveCFVuS/T2syMmfynRWWvm6YzHAXignFT103x
	 dKP4zX/wHyf2k1+5cHD9WVauATNdaHqQ945HFHQ+XWYmoMllVoHy1Ew8NJldIx5Zvj
	 8/jbmhh1WAwonu/1eSrqyptnWNbkPAZ51YMqhyMI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julius Bairaktaris <julius@bairaktaris.de>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 234/336] net: gro: set the inner transport header of encapsulated fraglist packets
Date: Mon, 21 Dec 2026 16:52:55 +0100
Message-ID: <20261221155108.814457306@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Julius Bairaktaris <julius@bairaktaris.de>

[ Upstream commit 3acf14a8d26d0a39d691ec8b8ac385b5c0da51b9 ]

The fraglist branches of tcp4_gro_complete() and tcp6_gro_complete()
return before tcp_gro_complete(), and those of udp4_gro_complete() and
udp6_gro_complete() before udp_gro_complete_segment(). Only the latter
two set skb->inner_transport_header when skb->encapsulation is set:
commit d51c5907e980 ("net, gro: Set inner transport header offset in
tcp/udp GRO hook") added it to the regular branches only.

The TCP fraglist branch completes the inner flow of every tunnel that
GRO handles (UDP tunnel sockets, FOU/GUE, GRE, IPIP, SIT, ip6ip6,
ip4ip6): tcp4_check_fraglist_gro() and tcp6_check_fraglist_gro() do not
look at the encapsulation. The UDP one completes the inner flow of a
UDP tunnel socket, whose udp_gro_complete() clears encap_mark, and of
FOU/GUE, which clear it on receive; behind GRE, IPIP and SIT encap_mark
stays set and the aggregate completes through
udp_gro_complete_segment().

Such an aggregate keeps an inner transport header from earlier
processing. skb_gso_transport_seglen() computes the segment length from
it, so the MTU checks of ip_forward(), ip6_forward(),
ip_finish_output_gso() and ip6_finish_output_gso() compare a wrong
length with the MTU; qdisc_pkt_len_segs_init() drops the aggregate with
SKB_DROP_REASON_SKB_BAD_GSO when the offset lies in front of skb->data;
and __skb_udp_tunnel_segment() sets the inner transport header of the
packet it segments from it.

Set the inner transport header in the fraglist branches as well. The
transport header points at the inner TCP or UDP header there, as in
the regular branches.

With rx-gro-list on a virtio-net port of a router with VXLAN sockets,
1000 VXLAN packets per case (outer IPv4, 1400 bytes; inner UDP or TCP
over IPv4 or IPv6; outer UDP checksum zero or set) forwarded unicast
over a 1400-byte route reached the receiver 35 to 195 times per case on
net (2 runs of 12 cases), and 1000 times with this change (5 runs, one
with KASAN).

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: 8d95dc474f85 ("net: add code for TCP fraglist GRO")
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
Link: https://patch.msgid.link/8ed3779da909096d09806cc2f87d79a5c4b89bf6.1796548830.git.julius@bairaktaris.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_offload.c   | 3 +++
 net/ipv4/udp_offload.c   | 3 +++
 net/ipv6/tcpv6_offload.c | 3 +++
 net/ipv6/udp_offload.c   | 3 +++
 4 files changed, 12 insertions(+)

diff --git a/net/ipv4/tcp_offload.c b/net/ipv4/tcp_offload.c
index 279058e6750d9..8b54748ab9883 100644
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -497,6 +497,9 @@ INDIRECT_CALLABLE_SCOPE int tcp4_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV4;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index f5dc68873d655..b1b63b09646e9 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -980,6 +980,9 @@ INDIRECT_CALLABLE_SCOPE int udp4_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/tcpv6_offload.c b/net/ipv6/tcpv6_offload.c
index 6e8d84925be52..a0058a8026a8f 100644
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -91,6 +91,9 @@ INDIRECT_CALLABLE_SCOPE int tcp6_gro_complete(struct sk_buff *skb, int thoff)
 		skb_shinfo(skb)->gso_type |= SKB_GSO_FRAGLIST | SKB_GSO_TCPV6;
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
diff --git a/net/ipv6/udp_offload.c b/net/ipv6/udp_offload.c
index 046f13b1d77a1..cbfd814029824 100644
--- a/net/ipv6/udp_offload.c
+++ b/net/ipv6/udp_offload.c
@@ -178,6 +178,9 @@ INDIRECT_CALLABLE_SCOPE int udp6_gro_complete(struct sk_buff *skb, int nhoff)
 		skb_shinfo(skb)->gso_type |= (SKB_GSO_FRAGLIST|SKB_GSO_UDP_L4);
 		skb_shinfo(skb)->gso_segs = NAPI_GRO_CB(skb)->count;
 
+		if (skb->encapsulation)
+			skb->inner_transport_header = skb->transport_header;
+
 		__skb_incr_checksum_unnecessary(skb);
 
 		return 0;
-- 
2.53.0



