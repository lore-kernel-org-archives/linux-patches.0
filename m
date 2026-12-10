Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915699;
	b=Poln1ASybqXhNom7Xp5S4TKOl5AMYf6yJ+hCCMclfDJ+yeyD3Uur6yQ2oML5A9Lb4UYX
	 XeXJx4Aqnc4IRc74Xpdso2t5sjun7ft8lV889VUbWbUMGC2jM9bUwDhbxkFUYcnsk2VnL
	 v8Fj/3yVMvboB5sNNIjp5YKf4jKpJfp8NPkvDOUoll40MjtIqxbwCC6Nf8MKCU0gnKr+3
	 /ASRZboJwP9HM6HyUGVN3WbHelQLUeLEZgLGhU6V8VnUmXifrV/Jqyrz6seZqYt+EXfSW
	 zcRClqHSO8csifQSce8omRxXnChJlQ5B2V2LGQ9d1jCDgedDY43YeKZlUz3zShbZzkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9D4Xhi+nDS86w4GRHhpZV5WAS99sL5eGbYOQ3y/gv50=;
	b=VVFkDRuuk65QN6YGUWdgLVPpuiNwdBm3B7lUnC6+5ST8VyMw5JaleTbCOpFn9kj4F5o3
	 w3XDbRwkt/5nfCPJCrwk9g5CykKgZAwVjnRIWuRYMt5IQ1Ht8NFeMSDyMlcVcBMFve0cu
	 Tu3UKfnXQ65/m/CQvyu9HIpn/kaOSFhDnpgSJAN8qi1PM7Xq4OM3sJqa6z62nxkLqQNpZ
	 4VJdSrx8aqrfO10xi4gxMMAXOyc8wGNJRyrZTZ6Td4Il8kUEtq/okfkspnZvmGDzc+b4h
	 kUiukBvS3izQ2U9XDGmifitw30/GNa04f3fVTmEjQhDriFtqVEJLzGqdmfBdg3CJcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDkYosBF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 796BC606A31A;
	Thu, 10 Dec 2026 15:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nDkYosBF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB2A1F0092B;
	Thu, 10 Dec 2026 15:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915699;
	bh=9D4Xhi+nDS86w4GRHhpZV5WAS99sL5eGbYOQ3y/gv50=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nDkYosBFAGbFPn0ybFjUf/xVFW5KiEOy7z3IQJS6Xy7+8wGi3kO4LNJ2Ldt4qG0ib
	 awuSWEkEfrx5QJAKgZ1d5PmdrmUQGaXS/nxGwyXoWoLfZ8OHhrN17h4zWI2Q25SLNw
	 kNAcx1NIpeQPpNifoVcTjXGpYJd+ab1V0eFRI6Ws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hassan Sultan <hassansultan@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 125/502] net: gso: fall back to skb_segment when fraglist cannot satisfy checksum
Date: Thu, 10 Dec 2026 14:34:33 +0100
Message-ID: <20261210134026.520161862@linuxfoundation.org>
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

From: Willem de Bruijn <willemb@google.com>

commit ab5b219a7340b0083fca4ea4d55409d126512856 upstream.

skb_segment_list() keeps the original headers and checksum state of the
frag_list members. It ignores the checksum features and does not set up
the SKB_GSO_CB() checksum state. This breaks:

1. Outer tunnel checksums. __skb_udp_tunnel_segment() and
   gre_gso_segment() compute these with gso_make_checksum(), which
   reads stale SKB_GSO_CB() state, and needs an inner payload sum that
   skb_segment_list() does not compute.

2. CHECKSUM_PARTIAL packets, e.g., from veth or tun, sent to a device
   without checksum offload. Unlike skb_segment(), skb_segment_list()
   does not resolve these.

Extend the existing fallback to skb_segment() for modified geometry and
SKB_GSO_DODGY, from
commit 17bd3bd82f9f ("net: gso: fix tcp fraglist segmentation after pull
from frag_list"), to when:

- skb_tnl_header_len() is non-zero: UDP, GRE and MPLS tunnels (case 1).
- the features cannot checksum a CHECKSUM_PARTIAL packet (case 2).
- skb->encapsulation is set: encapsulations not seen by
  skb_tnl_header_len(). For example, ESP with xfrm offload in transport
  mode, as skb_segment_list() does not copy the ESP header and IV to
  the frag_list members. IPIP and SIT are excluded too, for simplicity.

Share this test between TCP and UDP in skb_gso_fraglist_ok().

This moves some correctly handled tunnel traffic to the slower
skb_segment(). Fraglist GRO is off by default.

Discovered through analysis by an LLM. Reproduced on an unmodified
kernel and verified with LLM-generated reproducers in virtme-ng.

Fixes: 9fd1ff5d2ac7 ("udp: Support UDP fraglist GRO/GSO.")
Fixes: bee88cd5bd83 ("net: add support for segmenting TCP fraglist GSO packets")
Cc: stable@vger.kernel.org
Reported-by: Hassan Sultan <hassansultan@google.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261120044733.222627-3-willemdebruijn.kernel@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/gso.h        |   33 +++++++++++++++++++++++++++++++++
 net/ipv4/tcp_offload.c   |    5 ++---
 net/ipv4/udp_offload.c   |    5 +++--
 net/ipv6/tcpv6_offload.c |    6 +++---
 4 files changed, 41 insertions(+), 8 deletions(-)

--- a/include/net/gso.h
+++ b/include/net/gso.h
@@ -3,6 +3,7 @@
 #ifndef _NET_GSO_H
 #define _NET_GSO_H
 
+#include <linux/netdevice.h>
 #include <linux/skbuff.h>
 
 /* Keeps track of mac header offset relative to skb->head.
@@ -37,6 +38,38 @@ static inline int skb_tnl_header_len(con
 		SKB_GSO_CB(inner_skb)->mac_offset;
 }
 
+/**
+ * skb_gso_fraglist_ok - test whether skb_segment_list() can segment an skb
+ * @skb: SKB_GSO_FRAGLIST skb to segment
+ * @features: features for the output path
+ * @hdrlen: transport header length
+ * @proto: network protocol, for checksum offload
+ *
+ * Return: false if the skb must be passed to the more general skb_segment().
+ */
+static inline bool skb_gso_fraglist_ok(const struct sk_buff *skb,
+				       netdev_features_t features,
+				       unsigned int hdrlen, __be16 proto)
+{
+	/* Geometry modified, e.g., by a pull from frag_list */
+	if (skb_pagelen(skb) - hdrlen != skb_shinfo(skb)->gso_size)
+		return false;
+
+	if (skb_shinfo(skb)->gso_type & SKB_GSO_DODGY)
+		return false;
+
+	/* Tunnel headers and outer checksums are not rebuilt */
+	if (skb->encapsulation || skb_tnl_header_len(skb))
+		return false;
+
+	/* Checksums are not resolved in software */
+	if (skb->ip_summed == CHECKSUM_PARTIAL &&
+	    !can_checksum_protocol(features, proto))
+		return false;
+
+	return true;
+}
+
 static inline int gso_pskb_expand_head(struct sk_buff *skb, int extra)
 {
 	int new_headroom, headroom;
--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -105,11 +105,10 @@ static struct sk_buff *tcp4_gso_segment(
 		return ERR_PTR(-EINVAL);
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
-		struct tcphdr *th = tcp_hdr(skb);
 		int err;
 
-		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
-		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
+		if (skb_gso_fraglist_ok(skb, features, tcp_hdrlen(skb),
+					htons(ETH_P_IP)))
 			return __tcp4_gso_segment_list(skb, features);
 
 		err = skb_cow_head(skb, 0);
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -358,8 +358,9 @@ struct sk_buff *__udp_gso_segment(struct
 		 * the frag_list skbs still have the IP family we segment for,
 		 * as their network headers are not rebuilt.
 		 */
-		if ((skb_pagelen(gso_skb) - sizeof(*uh) == skb_shinfo(gso_skb)->gso_size) &&
-		    !(skb_shinfo(gso_skb)->gso_type & SKB_GSO_DODGY) &&
+		if (skb_gso_fraglist_ok(gso_skb, features, sizeof(*uh),
+					is_ipv6 ? htons(ETH_P_IPV6) :
+						  htons(ETH_P_IP)) &&
 		    ip_hdr(skb_shinfo(gso_skb)->frag_list)->version == (is_ipv6 ? 6 : 4))
 			return __udp_gso_segment_list(gso_skb, features, is_ipv6);
 
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -8,6 +8,7 @@
 #include <linux/indirect_call_wrapper.h>
 #include <linux/skbuff.h>
 #include <net/gro.h>
+#include <net/gso.h>
 #include <net/protocol.h>
 #include <net/tcp.h>
 #include <net/ip6_checksum.h>
@@ -107,11 +108,10 @@ static struct sk_buff *tcp6_gso_segment(
 		return ERR_PTR(-EINVAL);
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
-		struct tcphdr *th = tcp_hdr(skb);
 		int err;
 
-		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
-		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
+		if (skb_gso_fraglist_ok(skb, features, tcp_hdrlen(skb),
+					htons(ETH_P_IPV6)))
 			return __tcp6_gso_segment_list(skb, features);
 
 		err = skb_cow_head(skb, 0);


