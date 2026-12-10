Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916586;
	b=V3kaqV3eNfKJpk2wka5i3dSX+/wrZsLVBTTpK3sHRqwzQvS03UM1AO/wWH+rcQL/ReBW
	 Y8Axn3n08mBk71LD7ve5J+EB3MnxjhH9EbDaEGescsL0+4WBTFk11ytq3qSFlvKJxE3oJ
	 +HAbUehwxXKtiqcNwftITpx8AOdXUi2hwE0vk39lC/GEu3OT+NRu9v86AqM8i4eXcERVL
	 CTPiM+cJlHIvvxCNpgAcSYWkCRQT9keamSDLd6KlhRg/ufBCWg1+zTJ8i63qS85j1GVXu
	 B6PMiwybOrO5I5USBpz9mb7OjbzUCwFmsoDmoT0dRlQ7F1IaUsUr4XGNckY3S4ULYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XoAq+N5ny95VKoFkzXw4fh+fSHcsqXHDGOFP1cou3Vw=;
	b=QVgdC77rMejLsrdFOb3zrvtSuTqRsnSilLWvHUnm/PPKGCSB80MVv/HusSduDHPz7RYE
	 Avzex0t01tfhfNteFxz7K83yImhQhL+zAOrpEQx4F3p/wy+p1Ib6Eu0Ap73Y69C4ilZIr
	 8ZEakkQXfQj2H8p/HtLDfshEqgUxuOnqxxoU8fz9PeqPSvubChy5+FFsIUA8nNMWHdaSy
	 HDoEjLU4bIEjKq4IgYItwNKUS1O3TKQNLi/Rqk3qjBltszZ5gSyi1wNON1jJExKGfV2F8
	 gyIUGD0Uns98mV6TcYDnFJx/+IwAQT+rLbQyOrd/OGsw/w+dTEGzjM3MBxvs/NuZmCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmWFJZ93;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4887C606A336;
	Thu, 10 Dec 2026 15:29:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rmWFJZ93
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B841F00A12;
	Thu, 10 Dec 2026 15:29:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916585;
	bh=XoAq+N5ny95VKoFkzXw4fh+fSHcsqXHDGOFP1cou3Vw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rmWFJZ93p2D2GPx1I3rBqNrkvDZJcxx2i1bHx62dBTYWAE+QhcM/dUARyM1YCNhz/
	 mwHO3RIn2/ltb12J9R9sffWTVEAd+A9RkhicOeWJIsJOsbBd6q5q9Rzfo9nLOv2Pbe
	 aPX89GN1AwC3GUXXdU19hXrMzFCApUyo00cj7qQw=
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
Subject: [PATCH 6.6 427/502] bnxt_en: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:39:35 +0100
Message-ID: <20261210134034.481654238@linuxfoundation.org>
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
index 00df2b34ba742..34f20cf2ed8a2 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -432,9 +432,6 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 			return NETDEV_TX_BUSY;
 	}
 
-	if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto tx_free;
-
 	length = skb->len;
 	len = skb_headlen(skb);
 	last_frag = skb_shinfo(skb)->nr_frags;
@@ -11464,7 +11461,6 @@ static bool bnxt_exthdr_check(struct bnxt *bp, struct sk_buff *skb, int nw_off,
 			      u8 **nextp)
 {
 	struct ipv6hdr *ip6h = (struct ipv6hdr *)(skb->data + nw_off);
-	struct hop_jumbo_hdr *jhdr;
 	int hdr_count = 0;
 	u8 *nexthdr;
 	int start;
@@ -11493,24 +11489,7 @@ static bool bnxt_exthdr_check(struct bnxt *bp, struct sk_buff *skb, int nw_off,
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



