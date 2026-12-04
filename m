Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388943;
	b=eGedCHTgHY/Zljkz3Whhq9/e1UBCKnez3ahOZxh88NaaxU0rwqwxIenmPQ4UY6cZBD+I
	 ZuQk4amdr7lYie7MZwjwFSMB8rpi+r6A5AbZfIUL+pOxn6nF0QseMXxwNgMyh4ZaYZyxp
	 YMVZgNdx2ROUHNCcSTu21nM1YSjHHmybfQn6w4+4nVcaQtG5ADOtSpRVAfaa6Trp6am+J
	 Wz816ILUumXzJYko2DRawVgG3y/69yWkG0nm9ljy1IRRrxVYCJbIOt21nxLdg/gZxN6ML
	 34+4LnvG+tlkjRN5dHlRR3nLWZtVxUp6WyMffVoRNgQCEhVQk9futuE3L311A1Lv/iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AfbSH4gMjlQlAIBnp4FShWMWoyPj2rq3Nrt7glCK9Ck=;
	b=KfSL9+GcpRzsO+qqt9eJNzW5RghdR5nflcbhh6vLzEXqtyjPQAzsoMEmPFrFXggHeHbq
	 C1yGyLQgSVwObGPMyZ1YeAU0bKpFmo6JkhmzY7oNRs9HalCoMKsDEi87IsxQ9Uo+4qXLt
	 ZE/r9Hjdy5c0NlCfbU8T9zwya2DhdrgiWiUa2fEVExJs3chyhUZza9JjcdzAoIcYk2OYJ
	 KLVr/48NxGbfpSc3e/wPOmQkESwVq+zhngjcJ+9aXCjD07HDDsA0N83IgLhH1Yok8SfAG
	 V8rOl2q+U2hGPsqB7y4TdLQUGlW1/FBO1nzzBn9urfnfq+wZiqxpjGrFgAKG4/RaybQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5+129NZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FFF3606A32D;
	Fri,  4 Dec 2026 12:55:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x5+129NZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A23B1F0093A;
	Fri,  4 Dec 2026 12:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388942;
	bh=AfbSH4gMjlQlAIBnp4FShWMWoyPj2rq3Nrt7glCK9Ck=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x5+129NZZ3E2CFlxsusA5LCBcF8AwVf/1saS6l9GRWWY95L5hSvfs+ZSAUZfzQmhH
	 LQskiic8pRkvg9DgTtCGz7FEosemqXyGMVp7ts0luATvOTVz5GTIR3X/QzJ6ZohHK0
	 9SqoyFGIRpwLgRhgfbiMt+cKJt5Z1zH6xFcQ9wBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0810/1059] net: bcm4908_enet: drop a TX frame whose DMA mapping failed
Date: Fri,  4 Dec 2026 19:05:41 +0900
Message-ID: <20261204100705.012346586@linuxfoundation.org>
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
index 0ac8f866a061f..04e5c919b1e84 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -526,6 +526,7 @@ static netdev_tx_t bcm4908_enet_start_xmit(struct sk_buff *skb, struct net_devic
 	struct bcm4908_enet_dma_ring_slot *slot;
 	struct device *dev = enet->dev;
 	struct bcm4908_enet_dma_ring_bd *buf_desc;
+	dma_addr_t dma_addr;
 	u32 tmp;
 
 	/* Free transmitted skbs */
@@ -544,12 +545,17 @@ static netdev_tx_t bcm4908_enet_start_xmit(struct sk_buff *skb, struct net_devic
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



