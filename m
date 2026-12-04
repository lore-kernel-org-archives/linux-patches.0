Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383391;
	b=ca4NoVqQElXDS+aPVUNM0jVon/nQPhNEuyeNEIPAre/H5Xom2moDpYQ1QttBHKkdhD/X
	 EqD8diVo1msuSXPXWMalPsroBIm7WKjghzt3fFJjPVlWKGJRC1Ro19wsUZ9+RNeRF4YS+
	 SiFb7QiqsT7+p7G5Xl2gT9ZzcMsAtCDd4TaMR6T4S8/VY1E7YKkcebT3sPVW6lm5CjMqX
	 qXql1KDAK2sGEY8BWxkB1olQAodwpx3Jp4GJs4j4mh2pBDY0124b2rsMCu1CP2Dwv/YP9
	 G7xD2BSN/R99cpmq+ii2INJ03zFKrbFQmJLAOe3oy/t0mFzLtTzn1+c+ZIyYzdu+30Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e7/MYPgvkt4WUeQJ7gJlBfkBNkFkp6iS8U3fqlAKoZU=;
	b=1gFPkkq/DLzQAKtvXBrZAEdgRoPAy8ghGremTVFJRnHA7sRtVlYXgpe/AIPyb1Ev7xbS
	 7vqJCwrVmGWdLKj2G0m9IkSb+NYbAKHstsMt/4H09Py/KH2ACfTTYsCpKFdrGQZDeMAu2
	 BJdX0C37SHDwHLLBCwYBtoyjYQSR4YEz3NXKwGo8DbapLYwCi+B0Rq+OlPaVi07SnG5s1
	 JD386Imv/pUqqe4+oFgnjzlUQJ2qtt3cFMwDaiz9v1a2owB6eKZ25E/NbXyQougjR7bj1
	 oqf4EiSQx8uqDmVHZNdlAx1q4OM0EU6XMbmS047gGVGCh7BXkr/TwbLSGVhHPhz766w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Xhh4QvU/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57612606A322;
	Fri,  4 Dec 2026 11:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xhh4QvU/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C184F1F000CE;
	Fri,  4 Dec 2026 11:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383391;
	bh=e7/MYPgvkt4WUeQJ7gJlBfkBNkFkp6iS8U3fqlAKoZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xhh4QvU/V1gV1EwmmExWq4G4YW4nZkPv8d8iJuJHVGh7EWcMtFirRiinBHDFPWzDg
	 Bkp/5TYx37WCWuj02SyuLvUaxUN7Zwrk1jWdpfSlKo1SubkQjBAtrm2lehR7pFZTIi
	 Lc1cuLy34DWhw9twzwfIalkztq7IwOW/hCijlOUE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 206/555] net: bcm4908_enet: publish the buffer address before OWN
Date: Fri,  4 Dec 2026 19:04:09 +0900
Message-ID: <20261204100616.318901158@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index a44ab9169d024..8456e35f6af82 100644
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



