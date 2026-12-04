Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381932;
	b=Ih5MdzKxxG1lJ3+MTbNVC69SiyNqeo1BI/PZz05u6pRjuGVdBbwh5MO2QM2uplzG3tPF
	 mSctISbuaDLSW8bsrJYPbo6DPPY9yMBDMdZ0oUU8tnekF5YLhKBrjhPi0jdu07KkreEVZ
	 XXnyXrIpL8uLYQ0BoD8BZ+0ICqYx0LlhPqVtIygK2ejW1U6bRThgjbCbP3f1Dtrk37UrG
	 nfk23/xsChyvGndZEkDCreoNwxA32ejn013hXkoCnl83Dg8eOsgDSv0PlYz+oVQxNTxaU
	 tmhlctpnztFjshIQjSShIiUQbHmqVWrUKb5Js/0X1ELE1pXQHhEngzX0XlyZKBDyXMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7V7meWmx2Pdkezxw3LDuX7IURXPHd+5ERaWvFU0SvqY=;
	b=GeHHD19IqL8t0IiAYq6KG2gHULqLL/I8hQ2909uBNGKWtKmJrvcoT8OQwkjXYnHDXzZi
	 hUhqtbNI5hn3xsqnTGy5bYz+PKcteHg6ro7tyy/vYmNfnxcF0zNG7csSLGhS2IF/XCnhc
	 ZEdquWvY7rw0WuP8zc/9pv3KS+cb2XbLpMPnyH+w0qFnlIOYAhgNqQF2uUDQVJmAB1zn0
	 nG1r7ikNazs/Yr1j0lj7pXZAFCziemVZ0FKcd875DvzvJD9kb8/N+pDKGmIyJVyIg/zHw
	 ijy+4F8BBo3nbUZWEmVlnVx/Qwq9jG64Ip5wZiaySEGHJrtQEpH2iaSj2ANIsPmiKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HkrlHavr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E578C606A322;
	Fri,  4 Dec 2026 10:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HkrlHavr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 565A41F000CE;
	Fri,  4 Dec 2026 10:58:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381931;
	bh=7V7meWmx2Pdkezxw3LDuX7IURXPHd+5ERaWvFU0SvqY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HkrlHavrUDTNaYKLwIQKYOcjr2DI4q+QhdyIQKcGixLVVsolrnYAAJDy2oIATCgWr
	 DEmlam6Qpom4nGN7tyN02VcMLyI4Bwqv6jpL62pfokYTSY/lmNwsYa1ve3ryinpqtl
	 k7ATCFeROXjhtRFruefvXEg49ZKoaFLH1tionhxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 184/703] net: bcm4908_enet: drop a TX frame whose DMA mapping failed
Date: Fri,  4 Dec 2026 19:01:23 +0900
Message-ID: <20261204100632.760578117@linuxfoundation.org>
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
index 1d5327daabc14..22ad0914ae46c 100644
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



