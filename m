Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913333;
	b=Msh9gwMpGw73xtjn9E3EvH5sYFURT0F/NBOJATKoqq9oTku1Us87CrqQkXy4JpGKUOq7
	 bjmVdxLdUwZTqcSO4rYcMEEkfUXN4ooi4cYhHVLOEdScE7oYNuWw5gKqNpby7ioZipsqZ
	 3o8Xzgyth0UJj0ddLuDqoAyJrm5qbwLWva92Mr98su5VYQb+b4A9Fn8a5amKjn4RUCxOQ
	 IRvDGFdfdtjoAhhYUkhaL35IQTqb76/GKJM4ZLAknpgiz7w0Vrx5E5oGI3rP6+faVCDkH
	 PQSH8sSkisgLWHbPPWF1f/ZVVR0+p6WCT+ca1zkYyz+fFHCvj6q0WBH9iAec2Woq/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xBJieGFWji+sN6f5ysr6TYsxrfGuMfzzGpf9PdYbyIQ=;
	b=QX7gSQyA0LjwmqXK2JuBmO7ibQdWqJEVaRbqz9CqHk6/qwb7md5c9V7YCSAXq71U2276
	 XFI10WBLvGP1wn7BgHcH4ICP/+qYbdKU0Z5jACk9//8N0sHDurge37ipi0bl7XG3Ip//2
	 jtgnWKQZqhSInXTwyeo9fFEwWtF/eTFJp6bfvdFPwsl5rlABq9PldRcy1cQi7Lgicdk4y
	 VJtlA08J3rij0CZH+rph2YYub4MURK9+kD72l/RXeT+42xIl1rSihCYbfn5AeRXYJWATn
	 xUwoowQTfvoNUcmwIxH156Z28K47Z73zCv4dYu3/+BLDoHuAZ7PHTnjVtIf1RKwjX+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D8ktJzjI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ADAE606A31A;
	Thu, 10 Dec 2026 14:35:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D8ktJzjI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 795BC1F0092B;
	Thu, 10 Dec 2026 14:35:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913333;
	bh=xBJieGFWji+sN6f5ysr6TYsxrfGuMfzzGpf9PdYbyIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D8ktJzjImESANAY0WCOsrlb4uF2IDTu/TcZsHsTmxUaKl1JyQL9KZxQFdCYooe4Dy
	 JSeVaHCrdVZmlDnEmiXrquT7JEY5P0lEnVrBBGibagMny2X8ZCoG8hRqf4xA8DiX5Y
	 kBoEVPWBaqQ2OrObnGDCjocanpSl3lRVZL04t3ek=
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
Subject: [PATCH 6.18 459/588] bnxt_en: Remove jumbo_remove step from TX path
Date: Thu, 10 Dec 2026 14:38:51 +0100
Message-ID: <20261210134043.595816993@linuxfoundation.org>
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
index 6ea04df46b292..4c6eb1bfbf072 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -522,9 +522,6 @@ static netdev_tx_t bnxt_start_xmit(struct sk_buff *skb, struct net_device *dev)
 			return NETDEV_TX_BUSY;
 	}
 
-	if (unlikely(ipv6_hopopt_jumbo_remove(skb)))
-		goto tx_free;
-
 	length = skb->len;
 	len = skb_headlen(skb);
 	last_frag = skb_shinfo(skb)->nr_frags;
@@ -14004,7 +14001,6 @@ static bool bnxt_exthdr_check(struct bnxt *bp, struct sk_buff *skb, int nw_off,
 			      u8 **nextp)
 {
 	struct ipv6hdr *ip6h = (struct ipv6hdr *)(skb->data + nw_off);
-	struct hop_jumbo_hdr *jhdr;
 	int hdr_count = 0;
 	u8 *nexthdr;
 	int start;
@@ -14033,24 +14029,7 @@ static bool bnxt_exthdr_check(struct bnxt *bp, struct sk_buff *skb, int nw_off,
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



