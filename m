Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910380;
	b=JN1xXWZLLBQNbNefiAHJUOpB0dTbYE6iLZGeWkSc5uj6WnOzqn2IezlVN7Q4tkfruh5O
	 O6IFUz+olJxGcuYPCA32qNt5VIFrjov8wtxIg0cz26VS9tg+ayyxeAAyMT1DIBRfwSoaF
	 E/bjiD1MHQqEs44aOIDIPCqumP1Np2JXu2VnJsSOVG415Swqd+ItS2r3WrvZU2XadndKK
	 fSxmwfqPlQTz2pLHrukfqA0DCM1tCznzJd1PJ6+bjAPKDPdTaC3OEGYXcnSgr06fDKXQW
	 9YynHTW6ekMBAimrJ/sD+mnJci52N5PrQBKxTutam5ytU3mmKgk0EO52hcz+9zkmwSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OlxYxYA6xHqMJmdNpSpER6AalxBy0HhpvjI1PlefJxk=;
	b=R38qXzEfNisr5i2oaNiXDc/qwEI47tHFWQHNUqY4aGkfF5gj4PJ+kLYVJw5r/ZUdPsT5
	 /J4dGW9qewKugGc7HnmAvU/eoTh0vGOGamWw3J6nFX9OO2y1Bb6zQl6YETqOG767jSa6W
	 T1LWZqBuA4ZhBfASNCNChzkiBKh6mk2vqHHpgASWOF1LCrORbn7/gn+hcj1uZ6Z1dD88I
	 hH03lmZ1R4XZ4ejJMrp43mVX7HoKRdFBHv+2ugxTPiUsGhQoytW9kDDUKZaprfqFp7FpE
	 dCxcmWj2jK2Rozy7G5KpIu3BX2fkIZSYuQO7bnmZTu525nCF9TAILiSmFqnDJiTfINw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKVGagPH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B3A606A31D;
	Thu, 10 Dec 2026 13:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pKVGagPH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5F861F0092B;
	Thu, 10 Dec 2026 13:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910380;
	bh=OlxYxYA6xHqMJmdNpSpER6AalxBy0HhpvjI1PlefJxk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pKVGagPHfUJfoKymdVI3UeGdAKfAKFUYGFDRQl60jWU0AJuj/r5FUPV7u9m1Bc4Pn
	 CxT+1B40VPK+jaM9AJ3WjaaDJtanVznmN+eApjIIaRV57u8beW4Cnj7sacfy8zBMM2
	 zwhZW0RD90eQViiKOZIsod8bZVB1AFSfa0bfyqTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 075/509] net: gso: cow head on tcp fraglist fallback to skb_segment
Date: Thu, 10 Dec 2026 14:33:42 +0100
Message-ID: <20261210134025.333774261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Willem de Bruijn <willemb@google.com>

commit 3f137feaad8e56597493fc7dd2bc70a6248f9a69 upstream.

When tcp4_gso_segment() or tcp6_gso_segment() cannot use
skb_segment_list(), they fall back to tcp_gso_segment(), first resetting
th->check to the pseudo-header sum. This writes to skb->head without
unsharing it. If the skb is cloned, e.g., by a packet socket on a bridge
port, the other holders see the rewritten checksum.

Call skb_cow_head(), like skb_segment_list() and the UDP fallback
already unshare the head with skb_unclone() and __skb_linearize().
skb_header_cloned() is equivalent to skb_cloned() here, as GRO does not
set nohdr on the head of fraglist skbs.

Discovered by an AI code review agent. Reproduced on an unmodified
kernel with bridged veth devices and an AF_PACKET socket, and verified
in virtme-ng.

Fixes: 17bd3bd82f9f ("net: gso: fix tcp fraglist segmentation after pull from frag_list")
Cc: stable@vger.kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20261120044733.222627-2-willemdebruijn.kernel@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/tcp_offload.c   |    5 +++++
 net/ipv6/tcpv6_offload.c |    5 +++++
 2 files changed, 10 insertions(+)

--- a/net/ipv4/tcp_offload.c
+++ b/net/ipv4/tcp_offload.c
@@ -106,11 +106,16 @@ static struct sk_buff *tcp4_gso_segment(
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
 		struct tcphdr *th = tcp_hdr(skb);
+		int err;
 
 		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
 		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
 			return __tcp4_gso_segment_list(skb, features);
 
+		err = skb_cow_head(skb, 0);
+		if (err < 0)
+			return ERR_PTR(err);
+
 		skb->ip_summed = CHECKSUM_NONE;
 	}
 
--- a/net/ipv6/tcpv6_offload.c
+++ b/net/ipv6/tcpv6_offload.c
@@ -178,11 +178,16 @@ static struct sk_buff *tcp6_gso_segment(
 
 	if (skb_shinfo(skb)->gso_type & SKB_GSO_FRAGLIST) {
 		struct tcphdr *th = tcp_hdr(skb);
+		int err;
 
 		if ((skb_pagelen(skb) - th->doff * 4 == skb_shinfo(skb)->gso_size) &&
 		    !(skb_shinfo(skb)->gso_type & SKB_GSO_DODGY))
 			return __tcp6_gso_segment_list(skb, features);
 
+		err = skb_cow_head(skb, 0);
+		if (err < 0)
+			return ERR_PTR(err);
+
 		skb->ip_summed = CHECKSUM_NONE;
 	}
 


