Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388252;
	b=lLo+U1gIsvz5Dd9TMZmRRGWp/MRYMJsGTTZUbGXcn13nLtcD2i5WQx+0o2boYhL0okMa
	 5s8fxHl9tePMyyS8orQAxsGEVZFHYP7UtR6OQcfUUxJdmldWvdFrFjVC/VhEjLDgFRiwA
	 CyCG6Wjv8eQDegliNDBb5FpDpIENgs9f/FR/eXDkVAfj0zze2ljhGW/RuHPrWBWpkvM1F
	 NO/nLmM52a6NGnv9BUOh6unhLaX3hISMUR6GdZBye4f0pHFZ5Mq/iJw4ENl/ex6fgBE2x
	 Fi5x0kf80Fg8zf+B5c0w0YkCAg1yQLQXqz6Jtr1OWebgSKoOisT7fxAErSz8C3cphFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sopUwC4GGf5mhsIV0ERssGMZ2wv15YLsauNCf++2WWU=;
	b=YDbqWxZWCZWMlK68WITXkwCZ9/uRX075su7CvNtG2EaI2z59/GZWeWD87ndSaG51X3+y
	 k7S52fW35Bp+zSF7YbEcuuSNQMtdwyzWGK8W61ugdQhfji6LoNg/GyBRdOFqOiuRez9kV
	 4AzXa/+5MqhSKaRxd+fNvS7WcoyM/qj15ZWrkg71ujRv8AquJWmPch2LlbKFxS1bYHdAV
	 a7uNnOx3u3z4HaMfEB55WoPQ7Ga4XiXVHtwM7hkka2PuYd/6SgpSkfruZsZSHBEC8bJqO
	 MQD2p1I1mbzgZ32JwZohy0GS0KppldFkD6pJwxGCyreIRhTqNFsGRLh8ZHd2u8hSwLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oofHZhWp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FF9606A32C;
	Fri,  4 Dec 2026 12:44:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oofHZhWp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25B811F000CE;
	Fri,  4 Dec 2026 12:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388252;
	bh=sopUwC4GGf5mhsIV0ERssGMZ2wv15YLsauNCf++2WWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oofHZhWpEUBzooNlRkw8i1BUZdHQr4/2P+8AsU2KWM6LCaioUisFGotwygHYQTIKf
	 arQcT2E6OQY05ci/jn6tMYujjDIHFka65LPyhCAlm56CiM8c50lRQ3H14iuhTVCBpN
	 yKYdGKqACDttDWvkYrv8Bg4Ag0nwR+HEfPEozdwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 0492/1059] net: mana: report RX checksum offload for IPv6
Date: Fri,  4 Dec 2026 19:00:23 +0900
Message-ID: <20261204100656.978147640@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>

commit bbcd02741c4cfbf9e1c59b1906f21ef772bd15eb upstream.

The hardware validates TCP and UDP checksums for both IPv4 and IPv6 and
reports the result in rx_tcp_csum_succeed and rx_udp_csum_succeed.
However, mana_rx_skb() also requires rx_iphdr_csum_succeed before it
sets CHECKSUM_UNNECESSARY. That bit is only set for IPv4 (since IPv6
has no header checksum), so IPv6 TCP and UDP traffic is always
checksummed again in software.

So, only look at the L4 result. For IPv4 this makes no material
difference since CHECKSUM_UNNECESSARY only covers the L4 checksum, and
ip_rcv_core() always verifies the IPv4 header checksum in software.

Between two Azure Standard_E16s_v6 VMs (VF enabled), IPv6 TCP and UDP
packets (including VXLAN over IPv6), now arrive with
CHECKSUM_UNNECESSARY instead of CHECKSUM_NONE, so GRO no longer
checksums them in software. Calls to __skb_gro_checksum_complete() on
the receiver during an 8 second iperf3 run:

                               before    after
  TCP/IPv4, 12.2 Gbps              23       28
  TCP/IPv6, 12.1 Gbps         8728419       25
  UDP/IPv6, 1.5 Gbps          1071380       20
  TCP/VXLAN/IPv6, 10.9 Gbps   7934373       18

Cc: stable@vger.kernel.org
Fixes: ca9c54d2d6a5 ("net: mana: Add a driver for Microsoft Azure Network Adapter (MANA)")
Reviewed-by: Haiyang Zhang <haiyangz@microsoft.com>
Signed-off-by: Hamza Mahfooz <hamzamahfooz@linux.microsoft.com>
Link: https://patch.msgid.link/20261109142856.779955-1-hamzamahfooz@linux.microsoft.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/microsoft/mana/mana_en.c |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/drivers/net/ethernet/microsoft/mana/mana_en.c
+++ b/drivers/net/ethernet/microsoft/mana/mana_en.c
@@ -1153,10 +1153,9 @@ static void mana_rx_skb(void *buf_va, st
 	skb_checksum_none_assert(skb);
 	skb_record_rx_queue(skb, rxq_idx);
 
-	if ((ndev->features & NETIF_F_RXCSUM) && cqe->rx_iphdr_csum_succeed) {
-		if (cqe->rx_tcp_csum_succeed || cqe->rx_udp_csum_succeed)
-			skb->ip_summed = CHECKSUM_UNNECESSARY;
-	}
+	if ((ndev->features & NETIF_F_RXCSUM) &&
+	    (cqe->rx_tcp_csum_succeed || cqe->rx_udp_csum_succeed))
+		skb->ip_summed = CHECKSUM_UNNECESSARY;
 
 	if (cqe->rx_hashtype != 0 && (ndev->features & NETIF_F_RXHASH)) {
 		hash_value = cqe->ppi[0].pkt_hash;


