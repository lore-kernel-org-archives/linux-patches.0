Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386317;
	b=CflEwCl6frtdGfEjN4uQHjtEiau6eS7IkRliZ09Qcfteyz05efXJaAkwsyhEfSHlwO1G
	 lXYNWbLlJ4d5TXNsU/TB738NEIdy47ncjxb9eJiVeCOhw+N25Ez68zsZIe6wkmCbkf2mE
	 0y4FKk8rstQmpcQ+iTIGSPQgKnLQoz+x143KCJl59g+DhUrMeubq8xmnbgfwIbU6jTdAZ
	 ZhR+baBVbai8EncS7TB9Iz57S/MOX7RcrbHViFfbeumTpp9U12aY3CH6g18E75HzhDnc8
	 nsuoWZc6eMOb1bWKylFRj7E64Jcx16di9szE5+F1nC4EPsTvItedTAsxZTZkbb8WGnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1GxNwnP6qOUxkn99p4luByxjkFgeSv+xo5PBOp9Kvf0=;
	b=Rk4vQ4dksB4rplJMaOY6srZwT9vy6WW52bQygIpZ+MR6k150UWPDX2RfVv/GRZqgz+pD
	 MdKXmSJe1w5wztvO5/SXL0rwy0KDlGSoeJgb6TSY21j/0elhOzrfRCdYsFbnbUXaL9514
	 U/fvCqVhyAcdgSAHDm8jYz55S+pWmyfB35bZpF/n4Op6dKuKyf+1qm6Q36U1+NC+ao5Hg
	 dPiC765MXODxNtyHHGpxUUABeV+2CdB6bwbC4yZAM26z7CkXTPt4GGIoYjDUQwIu2P7Rf
	 HhBVuBUkg89OUmEMaSqt3npdf62oNudHUtfmyL7GlMsoCSjj51tcbEVujvzuxIlwCVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j1smhKKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B70606A32D;
	Fri,  4 Dec 2026 12:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j1smhKKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72F551F00897;
	Fri,  4 Dec 2026 12:11:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386316;
	bh=1GxNwnP6qOUxkn99p4luByxjkFgeSv+xo5PBOp9Kvf0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j1smhKKzddrVY6B45lC/YGUUY/n8soX0iCSGGKGMJFSKib/qiDn9b5xVq3fJXYX9G
	 McINDNCAfa74QLAic3OfM5wczRnUKFSSpvtrNnfmcxquTWCJcss9ZbnUOd2sJpxEAE
	 bDAWd7Oo2oy1sAkBI5atA/6Vo/Ven3oAoRGXSIn4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0895/1167] net: bcm4908_enet: drop a TX frame whose DMA mapping failed
Date: Fri,  4 Dec 2026 19:05:22 +0900
Message-ID: <20261204100725.515180141@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kordian Chmielewski <kudzo51@gmail.com>

[ Upstream commit e1d4683fb4cb9d7f45a17c43a56ba2d26ab91ec6 ]

When dma_map_single() fails, start_xmit() returns NETDEV_TX_BUSY with
the queue still running, after it has already stored the skb in the
slot. Documentation/networking/driver.rst treats NETDEV_TX_BUSY under
normal circumstances as a hard error, and a driver that returns it must
not keep any reference to the skb. Here the stack requeues the frame
and retries it while the slot still points at it. Drop the frame
instead: free the skb, count it as dropped and return NETDEV_TX_OK.
Map the buffer before the slot is touched.

Found by reading the code.

Fixes: 4feffeadbcb2 ("net: broadcom: bcm4908enet: add BCM4908 controller driver")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
Link: https://patch.msgid.link/20261113235847.517308-3-kudzo51@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index 92d2160d3e1fe..d6abdbabf5d05 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -537,6 +537,7 @@ static netdev_tx_t bcm4908_enet_start_xmit(struct sk_buff *skb, struct net_devic
 	struct bcm4908_enet_dma_ring_slot *slot;
 	struct device *dev = enet->dev;
 	struct bcm4908_enet_dma_ring_bd *buf_desc;
+	dma_addr_t dma_addr;
 	u32 tmp;
 
 	/* Free transmitted skbs */
@@ -555,12 +556,17 @@ static netdev_tx_t bcm4908_enet_start_xmit(struct sk_buff *skb, struct net_devic
 		return NETDEV_TX_BUSY;
 	}
 
+	dma_addr = dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
+	if (unlikely(dma_mapping_error(dev, dma_addr))) {
+		dev_kfree_skb_any(skb);
+		netdev->stats.tx_dropped++;
+		return NETDEV_TX_OK;
+	}
+
 	slot = &ring->slots[ring->write_idx];
 	slot->skb = skb;
 	slot->len = skb->len;
-	slot->dma_addr = dma_map_single(dev, skb->data, skb->len, DMA_TO_DEVICE);
-	if (unlikely(dma_mapping_error(dev, slot->dma_addr)))
-		return NETDEV_TX_BUSY;
+	slot->dma_addr = dma_addr;
 
 	tmp = skb->len << DMA_CTL_LEN_DESC_BUFLENGTH_SHIFT;
 	tmp |= DMA_CTL_STATUS_OWN;
-- 
2.53.0



