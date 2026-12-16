Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440080;
	b=yWPr9k8P4H6nM7kvwPjgYdnwG/jwNqSoE9tCWgbiwqxBhSa5F1B93cNr5rNx3a1iUvvh
	 KBn9SBXWlx68DKpGEntZ2oYhISHMyxmBzgjuKR6fIUVX4Hd8l3gbYDYGb/CQcn65ai5X4
	 PzxX9F8cZG6ko75Uxo91lKjSWuMRqG6xwMl2QtyiW3U7rAgWzKS0/vzUBpYCnhFIi8s9j
	 70NHm8i7mVxQ/o0rlqsKvrC7o6XRm6nw89JuuMjRQncRcYr5ZMGDhLQLWecpCUNSFew5x
	 fh504VDrnjVc5ZjUZiLqYPQV/eZ8HPPR5shNlRne6bNfhvJ4/NHSfll5oqiWP82X9xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yMFgDw8ofBaeS0prd2BtT7IpAKUKZpE2v09hz2zMvYo=;
	b=wev99oNnLkvGtsPtaQ/N5nYxBz3efY1NiSsd5rN2YPRtUMJ87eQ0cwso3tz4O0pfgQrs
	 X0FKl7viV3DtGK1yCYN6uoKCjR8MjRZ/N1p/+wq3GeN7/OfvnoXoIMr/k/e/70mGXjmsu
	 BykxA630al/El4fqyYXsoRURMO1CSdZQvVx34kOugcyGFr3rYaOzkA/yGx/YRI2XCrd27
	 dHRKrdieweAXtuEdnMN4Lu7aUCs+S2DNoG5rBJPloVUOsmr44Ry/gFTcf6Q1KGMoQ/6NB
	 V6sPIF1/pobrZbRyfdvxDKKyKbNkl7JI6VZHR+vPczbWU1FMRVFeuJPK/uM3lUZykWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VFN4x1Zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A462606A31D;
	Wed, 16 Dec 2026 16:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VFN4x1Zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03691F01562;
	Wed, 16 Dec 2026 16:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440080;
	bh=yMFgDw8ofBaeS0prd2BtT7IpAKUKZpE2v09hz2zMvYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VFN4x1Zcp1IeSYo4YWrjt0X2dJ7kIfiRJom7EzjwXr11/VDr0idTburV1HSCiYrZN
	 sUNaR9+O+Si4si4P96INK7BS7eg++VuKcDoTFLx1hZW3av5rgC+amvqL4klEhPs22x
	 ZFp8MS7lDwK5MV/KdYv8Qn1oQHU5+v0kmwI4tZbU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 888/986] psp: validate protocol before mutating skb in psp_dev_encapsulate()
Date: Wed, 16 Dec 2026 15:52:27 +0100
Message-ID: <20261216145350.242289897@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 28e71cb51cdfcbc0f37ef8011a5a1c7a49423faf ]

Code checkers / AI scans will complain that we have already modified
the packet by the time we realize that protocol is not IP.

Move the skb->protocol check to before skb_push()/memmove() so that
the skb is not left in a corrupted state when the function returns
false for an unsupported protocol. psp_dev_rcv() follows similar
pattern.

Today this path is unreachable because both in-tree callers (mlx5 and
netdevsim) only reach psp_dev_encapsulate() from TCP socket TX paths
where skb->protocol is always ETH_P_IP or ETH_P_IPV6, and both drop
the skb on a false return, anyway.

Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260428205352.1247325-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ad1ce01d218a ("psp: don't encapsulate ipv6 packets with extension headers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/psp/psp_main.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

--- a/net/psp/psp_main.c
+++ b/net/psp/psp_main.c
@@ -227,6 +227,10 @@ bool psp_dev_encapsulate(struct net *net
 	u32 ethr_len = skb_mac_header_len(skb);
 	u32 bufflen = ethr_len + network_len;
 
+	if (skb->protocol != htons(ETH_P_IP) &&
+	    skb->protocol != htons(ETH_P_IPV6))
+		return false;
+
 	if (skb_cow_head(skb, PSP_ENCAP_HLEN))
 		return false;
 
@@ -242,11 +246,9 @@ bool psp_dev_encapsulate(struct net *net
 		ip_hdr(skb)->check = 0;
 		ip_hdr(skb)->check =
 			ip_fast_csum((u8 *)ip_hdr(skb), ip_hdr(skb)->ihl);
-	} else if (skb->protocol == htons(ETH_P_IPV6)) {
+	} else {
 		ipv6_hdr(skb)->nexthdr = IPPROTO_UDP;
 		be16_add_cpu(&ipv6_hdr(skb)->payload_len, PSP_ENCAP_HLEN);
-	} else {
-		return false;
 	}
 
 	skb_set_inner_ipproto(skb, IPPROTO_TCP);


