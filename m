Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381909;
	b=roHc+q3xvpnDzLAmOlxv0F49NAENKX5nrDnc8L80tM+SteqxvsvZq72cfplVQXCIZJWG
	 suHTfTOOLamF9doqzbQ96NVS/pyqQmRDSDgRQznvGXQ70uTn1mY14I1UBD5tiqUdGMEU2
	 /6Cu7hGcwNxAyWRkuUA+PCazeJBnU8ZNDnMoU+EUURWQU6f1WnLXTPsZrNQnWBSf+ooc+
	 ud6c56EYruME+s1/GfooANRkogKR0eZkiIhsGBfhBtGhSg0ZgSxlorNGGAQzW4lmDxH8x
	 UorxB9vUDfD3TEZR0JsPN7zKzeQk2dSZcSoYT1idvCgzQ47bKHxjnOvvTim44aSvfbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381909;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QK+1z4hMBc8KGWZ5ECZSPrXPpWmaVwpaPH4feNI1lho=;
	b=3hD2fMP9xHUH2MZzhC0+WQ672473EtxHaB2Nw3A0MxhNnXRvan7cTHtVE5//gD2Vril1
	 TFa0waugQzbg1IkNql37DHBITsi9kJKmabQPGA2TJE1oCP7tpkssWWz/CBGeZIyLtz4N6
	 MoEUc2deoO4suhvrSMu8ZYiTnY6EVZ9f79Qrjf7isrAv05YWcS6p48Dl/UzFJw9DFj9Dc
	 E44/8l85YQJP/Sky5pc4ZG/PHdSiFux2+qLISciNUH+jn6pnb1er5la7GE9AUG2z/uSMA
	 1GnqmQXLrRKwJubbPolrCf0wyRvmd/DrHA36MQ98ZpANN7i28lD47yUJVShmFwadE/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KPvgXvhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D67606A32D;
	Fri,  4 Dec 2026 10:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KPvgXvhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C2271F000CE;
	Fri,  4 Dec 2026 10:58:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381909;
	bh=QK+1z4hMBc8KGWZ5ECZSPrXPpWmaVwpaPH4feNI1lho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KPvgXvhkOm2sSQxr6YbxKuVDbi71gypVG/KWjwb2E/MBBZwCfwNfEEHFqjrqNxpV1
	 Vl3BxvlZJHtTTtPF/tN7K06MO4VURsiU7CoWs2KS9oupve2iwF2xbIjLST0llKHGel
	 SsJSu94yC0ym0NyZbTivS9Up/NIg+r161mT5Tj8s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 188/703] net: bcm4908_enet: publish the buffer address before OWN
Date: Fri,  4 Dec 2026 19:01:27 +0900
Message-ID: <20261204100632.863184955@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Kordian Chmielewski <kudzo51@gmail.com>

[ Upstream commit 4d47e6c2f3ceb638d4ea5c21e304b20f526255bd ]

bcm4908_enet_dma_alloc_rx_buf() hands a descriptor to the DMA by
writing its control word, with DMA_CTL_STATUS_OWN, first and the new
buffer address second. If the DMA read the descriptor between the two
stores, it would write the next frame into the old buffer, which
poll_rx() is turning into an skb. start_xmit() writes the address
first, but nothing orders the two stores, and the descriptors live in
coherent memory, where arm64 may make them visible in either order.

Write the address first on both paths and order it before the control
word with dma_wmb(). In poll_rx(), read what the DMA wrote only after
seeing OWN clear (dma_rmb()), as Documentation/memory-barriers.txt
describes for descriptors shared with a device.

Found by reading the code; I have no test that shows the DMA reading a
descriptor while it is being refilled.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
Link: https://patch.msgid.link/20261113235847.517308-7-kudzo51@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 9e2eb386a8216..0ac778e40a8f1 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -291,8 +291,10 @@ static int bcm4908_enet_dma_alloc_rx_buf(struct bcm4908_enet *enet, unsigned int
 	tmp |= DMA_CTL_STATUS_OWN;
 	if (idx == enet->rx_ring.length - 1)
 		tmp |= DMA_CTL_STATUS_WRAP;
-	buf_desc->ctl = cpu_to_le32(tmp);
 	buf_desc->addr = cpu_to_le32(slot->dma_addr);
+	/* Hand the descriptor to the DMA only once it holds the new buffer */
+	dma_wmb();
+	buf_desc->ctl = cpu_to_le32(tmp);
 
 	return 0;
 }
@@ -613,6 +615,8 @@ static netdev_tx_t bcm4908_enet_start_xmit(struct sk_buff *skb, struct net_devic
 	netdev_sent_queue(enet->netdev, skb->len);
 
 	buf_desc->addr = cpu_to_le32((uint32_t)slot->dma_addr);
+	/* The DMA must not see OWN before the buffer address */
+	dma_wmb();
 	buf_desc->ctl = cpu_to_le32(tmp);
 
 	bcm4908_enet_dma_tx_ring_enable(enet, &enet->tx_ring);
@@ -647,6 +651,8 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 		ctl = le32_to_cpu(buf_desc->ctl);
 		if (ctl & DMA_CTL_STATUS_OWN)
 			break;
+		/* Read the rest only after the DMA gave the descriptor back */
+		dma_rmb();
 
 		slot = enet->rx_ring.slots[enet->rx_ring.read_idx];
 
-- 
2.53.0



