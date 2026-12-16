Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436926;
	b=bEWOdLv+WasptmkuDADIrmZZ4+2Vq/dwjuUX6taN0KIqq9U+1RUNVJH4nficshxZB44i
	 bDpdf/rsxwTefdvgOMPKFy4VT7fs/1B3zQXJLLTLcismoyNAWGPyTr0FONUeEBlWB3iNW
	 eYLItfk37n+MARcEZsZL6DZz5ossDTuQRjMBrV8h0XtBGAE9TdCAr1VGJsgYtcHp8xMNC
	 KftFLSJXa5hMc3IB8eTKJ9oToA3XuPkdyXZngTHAdpt0EFQihPlAIbsCjRd5Ap/RuV0tQ
	 vNLyQL2qkkfxZXrX/tEcSCN9/1IA95tYBMLFxt52JnvgJCjsk6R/ywd4WebLHKPzZEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436926;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZaVQ7tBaZ4wND+dQvNfyAReNHSowoEagmRW2KHKiFWg=;
	b=uGZ3ZCiGNNCxTBN/GobZ6t0xV9X8X027ypD04P0SPm5IF4xPuqUKp5+KA95gptw9uVqp
	 f3wsEO49S5Yv7bgjPXzfKdRnbwTZydxYdQmq9wbMA6s5aAKW4QyE+qddOPz7Z1lt4885M
	 cdcDSyWd4vwRikdT9ClL/QdZVaKbe4ROpu3T7oZoxnnM6gC+M7ZepGYN1BOU4+S9gA+3d
	 V+1VfPyIW4GbP6HW6lX7am3iuGQbHHi1rknV0SEMfMecCS4EHoxbPieX/yJZqbWUvv7Z7
	 s1lT+88aw1wpkbyh9wqj5MYh05SqZCT5auYrJvsAk+m/zeYd2YnTwgfYg0XxkoZe2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vqICpVQu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD54606A31D;
	Wed, 16 Dec 2026 16:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vqICpVQu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445711F00936;
	Wed, 16 Dec 2026 16:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436925;
	bh=ZaVQ7tBaZ4wND+dQvNfyAReNHSowoEagmRW2KHKiFWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vqICpVQurygaZUir1LUg7v+UInpircNtdaKY+llUINZjFIZ+FMc3ubAkbMEaGP+eE
	 hHROYkiHRJqi6cYFz+7Hwbb1aBgA2I4hxXSFSqaziKroJ9MjYXosIBpa64jSQJFki1
	 KXemkWW91VTAi+yCiFF3UZOqr9P8EBlN042H14BE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 100/986] ip6_gre: clear the optional GRE fields in ip6gre_header()
Date: Wed, 16 Dec 2026 15:39:19 +0100
Message-ID: <20261216145332.031513386@linuxfoundation.org>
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
index 17c5e9440bfa3..a3020853e9e50 100644
--- a/net/ipv6/ip6_gre.c
+++ b/net/ipv6/ip6_gre.c
@@ -1372,6 +1372,7 @@ static int ip6gre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	ipv6h = skb_push(skb, needed);
+	memset(ipv6h, 0, needed);
 	ip6_flow_hdr(ipv6h, 0, ip6_make_flowlabel(dev_net(dev), skb,
 						  t->fl.u.ip6.flowlabel,
 						  true, &t->fl.u.ip6));
-- 
2.53.0



