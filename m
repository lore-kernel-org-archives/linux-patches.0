Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440610;
	b=LO2wVY8VHw0/Ar+4ZV7eqLh1VeyrQG80UPmbURJQcwHrCJPb1qVFZT6rEUUd+pRc8IvC
	 nOAmHxPugKfHaUYaN9xV08TDPJrJV8djtUbcJqoix8ziUHOmr6stgJHf6AIjB9Sw16Xin
	 bHceGEixu/ZW68MZvI/DFIR5KyrQ2UPtPn9Ab6KT0gkR9/hu4hvOwNKfcrUyYD25TB+wy
	 +nnt5sid2BktvN0HGbeDQuUwD7/Sb71FlGZDijW47MsAD4cfwZSo/dAZoduWZWZRTtW4M
	 qb26S4AXizcigr/Eru1C5nTqZIsv2hMTqcR9XkIvuWCZATwfgsglSWOD8ctELdNMWjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PHzex9rlX7z2wRKelM87qryzgmr7xA3fMxLceCw04gs=;
	b=rF6dPwGX+EkWF5chnNyNG2h9h1pWqzg0TQm4teWW90Q2sdvta47lzXpW1Sacn7PRR05X
	 ayz07mvQY+8o5iKxNjcvXlUt6tDDqRAOyC/sYnSjLRgYG8+23oaITQJBWeAuhcF9V8XQL
	 kxXR0XG9iCayxoLdFSJqlMFkVqM3FYvaGHU6UF1EgR0LAMscluRLLNSib6Sb0TdAl9tgG
	 xdaYFxwragu/mkxA1FFOToezsU5swWHp8yBQw3MuENeqMAe8IBv7w4M6hYIYQ4d3q2Wsn
	 VxtpsgxFM5fdempnMtXVJ/sduut4KIFD/kYU/JknY3GfIw1LIEPWjhdK9wJu3EbSOqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fK03aSQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88703606A31D;
	Wed, 16 Dec 2026 17:03:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fK03aSQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3EB11F01562;
	Wed, 16 Dec 2026 17:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440610;
	bh=PHzex9rlX7z2wRKelM87qryzgmr7xA3fMxLceCw04gs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1fK03aSQJ//yq/APs5D1vKoe+mx3olhq2POfM4ujGj5llrDONInjQwQvI7y8Gqhmd
	 Tdi1HycN76TGsjgjiXVdRmIDuFlfIUVoJzB+ZT7CsbuQYObg5AiDoT2EDoGJTwicId
	 ZSbPubh0dvuSJP8p2PwpUObbtLSQ9ThRplxsxfcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 129/747] ip6_gre: clear the optional GRE fields in ip6gre_header()
Date: Wed, 16 Dec 2026 15:43:19 +0100
Message-ID: <20261216145309.154511760@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit aac2d3a2eb42e55f0e13e42c1d093600a1ef81d4 ]

ip6gre_header() pushes the outer IPv6 header and t->hlen bytes of GRE
header, but fills in only the IPv6 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: c12b395a4664 ("gre: Support GRE over IPv6")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/17e06d085fe6b995d91ebea6e46965820acfcb52.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/ip6_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv6/ip6_gre.c b/net/ipv6/ip6_gre.c
index 9cb3c1fea4c91..4f1b1030cd41f 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1401,6 +1401,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	ipv6h = skb_push(skb, needed);
+	memset(ipv6h, 0, needed);
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
-- 
2.53.0



