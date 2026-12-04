Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380225;
	b=DKm2Y2c26zyaaRAbPepwMS3RpjjpRwOXdsw5cIHBLs/XStQNc7x2R8oeJc6NZJIEN9Sa
	 T/wNw5HDsnr0SoNrvvBiREdZ45102vevB3thpWtD8cuvP7VkC89G+OjriG4cFqJpyABK0
	 0bPXWMKCTpKMpTuPQdDKQbO6ORzH7/qnWyxQ0t6oqZEqmFklnTnq7LkgjbGlTZJJRmPf9
	 YsW1S1GC9BjtAO46br3sQ0fjacfEm1mre9vjyR7e7Q6uAX7aZub8iutt0B3JkDi4VnD6K
	 kMSVHPytqPiA3qtlntZ+HH0QpIoihfmyg0+Uj4VUmFjP/kNkPyd8x72L0Lh6bY2Yjqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380225;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5sC6HhcvxUejMlMqR1nF3rYjfAaANccxxLXudkZBcQU=;
	b=4zLfdyEYhsxcl5pl2cTBDEVICsR7LAt0outCyz+ItzPWikDQZWT7i+NDV0uIQQ83hPQ2
	 +CSc9svPi779y5m7VPHfrjcVZMkon1/VD3NsQtY3po7BurmQLMcP8bG0A74jgXorexmvr
	 Vm6H8Tifnp6NWTAcU4lpDgX1QNPONJNwMH10Kt8AbGI+MFewPfoqhIOt/IJncPX7QrXtv
	 qQT8HYEfyDi5B9M1HUg9LbZJqXPn4XjWN5qPeCgq5qqQ4FzdVhYt/NcKUIontBv0XeUe6
	 Naw1mHl7qlg/lmTQZVZC4vuaGH4JNn6LZk1lQY+CQ6CDYH4DmzhE1yqoTetiSvlZZaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DL1BRlKz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9764A606A32F;
	Fri,  4 Dec 2026 10:30:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DL1BRlKz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D997E1F00931;
	Fri,  4 Dec 2026 10:30:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380225;
	bh=5sC6HhcvxUejMlMqR1nF3rYjfAaANccxxLXudkZBcQU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DL1BRlKzIxqJy/t53y3PTRAUOlomq2ZWYztnRKW5OXAPnCZVZI1iNr7XOuHBbAlUM
	 f1gcgi4zAQohjKM5u1KMqfippSKPgzdEG7+gIrmV61p9QXVpJ+oTvq1oU49Oo1mjPr
	 zdn96Fp8M40isA3flNCGRFqHpMjDULAh+ZtT2ewM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 140/742] net: bcm4908_enet: drop a TX frame whose DMA mapping failed
Date: Fri,  4 Dec 2026 19:00:04 +0900
Message-ID: <20261204100638.845323726@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 60f711e8ce189..b1738d954b91a 100644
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



