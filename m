Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911814;
	b=G6CmDiHzdmsfMgwO2vnXwXKE3DC39xuRaB2tn7TXSWW2E5szlRBeRG3lWcZkOmy7W1qI
	 YEOrgETfyFSRMFFJh4lzJFVxenqEnDcXZCOMVEzWbGFOHvzCYfZ0Vq7UXa23ZdkvcKgnm
	 gNZbL6xQ2c8sYI5pA3hvV7gEx6MlFTUQ5HaVz0G5/+abG5r32fXxNQv2AH2gPpWQE0T8D
	 rN4zj3SfdsP8olwuypAWezqusegSByWwsuRQc24YQuUXdRupMQxIcyLJWICuxbqTwKxgm
	 UnA/+9SVIKU2Sq1zdEJSG+A4lNyvr51SPjfV+ZYuk00mYiPOkszLqrQ7dwODI8S2Omg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7CTPD9Qp09mazY9s8L8w48k8z/qNHk6UXXvzt34Czh4=;
	b=rZLLrDcIbexoVt42KZmQ5mpebr7u4fY771lWD+W0VJ18E7uqL8qXG1niK4ncY18jWRho
	 PbkLoF6XwOpI06f1TIl4I5g7B1SKTJsb1teQOjEjYvfXJffixEjli8e74zKMkPENk4sVq
	 2OZ2cgLoF68Wgk/Kx1K3eY5skxEddrLImtR2tcSuJeks+bS0pHuG6bpxBnI/WM2BWCyMd
	 0LUQfak45Xc5gkcoWuo2XBCj40S/2yKsgguGyuH9djAAOXCJpAEye5b3F8sZRnw7l4c+K
	 k2KwYwlPa924/ygc9EH8JoQAnApVYdolb7MIdbALo60phSEVnRyJZ8bks4ZkkIclXyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V+Eebb6p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187C3606A31A;
	Thu, 10 Dec 2026 14:10:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V+Eebb6p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 562801F0092B;
	Thu, 10 Dec 2026 14:10:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911813;
	bh=7CTPD9Qp09mazY9s8L8w48k8z/qNHk6UXXvzt34Czh4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V+Eebb6p/rTXq2XR7m9Woyp7L1CJg4plCeePm+NQ1iHya7OxGd/2SU7OiTmfSpjwF
	 X/MvIQ5hBLFa9fn9IyyiHnysH9jwC5KEVFCbPqeL8ZyZdHCrJVYzhSYQ0IFo1R2ctG
	 R518kXV0FeQz5j/Epub802bWzz7it6PiCpMx3TL0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 091/588] net: gso: cow head on tcp fraglist fallback to skb_segment
Date: Thu, 10 Dec 2026 14:32:43 +0100
Message-ID: <20261210134034.416137983@linuxfoundation.org>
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
@@ -180,11 +180,16 @@ static struct sk_buff *tcp6_gso_segment(
 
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
 


