Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915115;
	b=LZsydvPX84mWqGmkS8+3CGAdL8pZy7aKSKylZi9v1meJUWTTm2Dh3t9p8pP43Bv6KFrD
	 f60QdExQGP2vCxAlRlWuP/DHWpblPqZCLeE6bmUgwodNbXGlUMz/nfaGUXhwCCWTBvJ9C
	 MBEOg4p+mzPWfRuWcO3qo23HiRt+Fl8DtZZfPK/dOuLN9LaOMqAZYwU7b3WNi+GwfpWfh
	 NnryOPEHJXxnFG7LECuF83VYHYO41rh54wpjtSOhZRxA9UHhMgo3S2CK3B1FPDKZGLAbd
	 u8qRS6xSGcMGgZYxVichB+deoJIN7XFToEcqfAFFx5Qnk4uWEwa9RivrIwLlz97UxSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915115;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5FFz4SHvt3Mt90ru++jN4pVyGMpx6Lte/JpsAOsWgpE=;
	b=cme32TEKQPGclMZxhzdzlvbQhQu+lufFoEn6cCgT9CfcIk01k0akH/XTeDmKjuzIh15q
	 in7ik+WVgLpZheUuvk3P2DzkoWHLdAdCaHhXt35KyZZa3KC1bnhG/PJTIA+v/wS0kuVp9
	 QehNTXKlE68N237qLPBZCCzsVmYDJBksVVTvcd86MIVLds8iDX0/Oel7XbNfTuhVOwoOh
	 zfZJFgbjR5SfRihW9XmNXcvp1ooQGiZCDznz4TByud1bWGqlTu1eWLL7wb9nfkCll37JI
	 8jXBxdCy9OOIHJsWdg9cGWhHerDNByRmT/eNeMxB+V0IoRGBZvURe6qzKrYqbRG8QsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tgpKnL6D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 584E1606A31A;
	Thu, 10 Dec 2026 15:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tgpKnL6D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABECE1F0092B;
	Thu, 10 Dec 2026 15:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915115;
	bh=5FFz4SHvt3Mt90ru++jN4pVyGMpx6Lte/JpsAOsWgpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tgpKnL6Dt/JVqCjLaitx7t6pfqPnBBemYLqd/SOkUIAp7qD4oiiiiUXDIJJ1FDyyU
	 j3k2FhW3fdLYMKmBqIhqQ1PpJ1qhx9EgnFYoDHZqvgAlzTwQp6xgFIB6khDX4PEbab
	 0qWI+BrDdUTFX5BE1HB6WhH3KPAp+Yzp4NFPDm0E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alice Mikityanska <alice@isovalent.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Eric Dumazet <edumazet@google.com>,
	Michael Chan <michael.chan@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 507/592] bnxt_en: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:38 +0100
Message-ID: <20261210134045.090577632@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

[ Upstream commit 3f1bff1d7fd2458c40147275c91650f7f1b4a7a2 ]

Now that the kernel doesn't insert HBH for BIG TCP IPv6 packets, remove
unnecessary steps from the bnxt_en TX path, that used to check and
remove HBH.

Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Link: https://patch.msgid.link/20260205133925.526371-9-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 21 ---------------------
 1 file changed, 21 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 51272fb72dca6..41a974c4833e0 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -493,9 +493,6 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 			return NETDEV_TX_BUSY;
 	}
 
-	if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto tx_free;
-
 	length = skb->len;
 	len = skb_headlen(skb);
 	last_frag = skb_shinfo(skb)->nr_frags;
@@ -13329,7 +13326,6 @@ static bool bnxt_exthdr_check(struct bnxt *bp, struct sk_buff *skb, int nw_off,
 			      u8 **nextp)
 {
 	struct ipv6hdr *ip6h = (struct ipv6hdr *)(skb->data + nw_off);
-	struct hop_jumbo_hdr *jhdr;
 	int hdr_count = 0;
 	u8 *nexthdr;
 	int start;
@@ -13358,24 +13354,7 @@ static bool bnxt_exthdr_check(struct bnxt *bp, struct sk_buff *skb, int nw_off,
 		if (hdrlen > 64)
 			return false;
 
-		/* The ext header may be a hop-by-hop header inserted for
-		 * big TCP purposes. This will be removed before sending
-		 * from NIC, so do not count it.
-		 */
-		if (*nexthdr == NEXTHDR_HOP) {
-			if (likely(skb->len <= GRO_LEGACY_MAX_SIZE))
-				goto increment_hdr;
-
-			jhdr = (struct hop_jumbo_hdr *)hp;
-			if (jhdr->tlv_type != IPV6_TLV_JUMBO || jhdr->hdrlen != 0 ||
-			    jhdr->nexthdr != IPPROTO_TCP)
-				goto increment_hdr;
-
-			goto next_hdr;
-		}
-increment_hdr:
 		hdr_count++;
-next_hdr:
 		nexthdr = &hp->nexthdr;
 		start += hdrlen;
 	}
-- 
2.53.0



