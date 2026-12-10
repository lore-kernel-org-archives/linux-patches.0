Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917066;
	b=V5l5xriB4ycxB4zRKmLcH8JQic1nLoBsZ82UHPwMsjQktibfOYMCyXjyRiaWXqLcKSMq
	 f9wO/q43rGU0jKIZtR3tp6eTt4MrL9enVh/PZJjJibrLDvaJUzaDTXBKNOSEoRGqgwWw3
	 p0cNGetWeE+hsSm0tt26EDXYK2XbHfJxXfoe/m77zARvM+h/jL87GEfpZQbFq6JYYrB5s
	 dYkCbjn6SAUzB88odnQAQiN52GE6cNDOhMZf+FRfs1SA5mIQgLsSasC00JMKkRgIStIBs
	 X/5MW6YMMLZ58/cdYh+i+7FQ7NYIzPGvupfwAdWuFbUOoDWsMXLp8AaMAxHJO9YQ2HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cUdemKGLRfsG2a9Mgmr7qWrbta7EnXUO5voeEKi7g4E=;
	b=wCoEdhXO+GnAjxQiv4789TcXhv/j9jRbrLvVTytOVj3qOBT3sFwxm5XHnoNHHfJRkip2
	 Hhgglehu+2fp+64eRTA2ffGn2xXiPq3n3bigJQV1FtQWWujDg3+IGWvml4HFFd8e1XNeJ
	 OcM7nlDc0Mqj6by1pRM+t1zz50lEDhk7SMZfPflHLLpaoY0jEDwSd5Elj/E/JGfzrdgYO
	 jvnLbg/qzISIDFPQmUeCSBH5MGCEB/hjbc26P3Pn1+jZzlAYnFDE75WwbK7CSDcIKJun/
	 ysclrLcLHKsjTDDTuT2TXBW4Tk467u4u/gG3uzr62hQn3bVMdy+6ELGrCIOlkH5AFqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iwp6CZN3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72293606A331;
	Thu, 10 Dec 2026 15:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Iwp6CZN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4FC41F00936;
	Thu, 10 Dec 2026 15:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917066;
	bh=cUdemKGLRfsG2a9Mgmr7qWrbta7EnXUO5voeEKi7g4E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Iwp6CZN3J40UQU+HKwwCqtjZw/WKVXtqY9cY0vheYpTG4SxdsSlheJ3A8atuM6UiO
	 V1RxPemffMndJ9vgXDniKYMig3sQ6/s/TH1hzgy+VkHdFwfErMshvz8IxGP0q2yZy1
	 JUioiaV3D2DZh7EUg3M9gZeW1/g0U9Re8qCVS+V8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 097/443] net: gso: cow head on tcp fraglist fallback to skb_segment
Date: Thu, 10 Dec 2026 14:35:00 +0100
Message-ID: <20261210134022.547696228@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -105,11 +105,16 @@ static struct sk_buff *tcp4_gso_segment(
 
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
@@ -107,11 +107,16 @@ static struct sk_buff *tcp6_gso_segment(
 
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
 


