Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383380;
	b=d3QZ58X5OqsiV4CGUcH/1P5cwwYsFCKiPGvm53tfFSNMjFHjJK5RznT4KB8652xcRpiO
	 L7BXsCtKD/CFG7cqkfYJP0/PuvWYKqJv6x+kbHAb0W0Ex76NTnD1t2Tj+Meco58XzP2la
	 DcLM4ay/oBlHExcBf0gkeVY4dqrdpqpVsunLqKHMxbu1xYqB01kH8hpPCiRF9U2jfCNFs
	 06kkBvxTRzNfA5j9JDgtkcB500ayWmxEgEWPi8k1muSbKJJ3N6vwrGe9ubI0ja0A2BIgm
	 23A/io0/kcIehTWh02wZl0nME7ZkqoBz9oKbAuZF2PSFgEYr222q2InerEN1E90vsMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383380;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9YJvR0dZHAtjOoqh5Q/HICfgKprUqWT7F6HHriZRcgk=;
	b=i7y4SO9VbnuaIRnSS6dR78fh+mmai0XyCnT1NO7CP2YfZZ1Vcpuj0tQlJBKAQVWDtYrS
	 ZLpgIGfAirXl4V9wmQgCEgQDktq+kkRNBtBxG9HeVOEinqBB8etyzs7G6I9lyz7GtRoDL
	 CJA92ec8fJd8nuO3/1kmKGMsnzPuOkRj2SnLMvXtkddfW+OWRfWI/Rdvmfk9plcpkLwrp
	 NQuHxGIGKfUpxHok6zI0bfE3ltPR7qDsxyukI/ZHKH3qtNo2YUoCy6tKw3Kn3JCtR8RLG
	 y3pq4Y5ndU3uOnUxfGjWiiBcZs+6Xt7+XKuEn/4d+w0/x5vIem7N8qDmwaQbmBCfJWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T89jaWvR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B65606A322;
	Fri,  4 Dec 2026 11:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T89jaWvR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB251F000C2;
	Fri,  4 Dec 2026 11:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383379;
	bh=9YJvR0dZHAtjOoqh5Q/HICfgKprUqWT7F6HHriZRcgk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T89jaWvROmJcvDnvzpzHptRu26S/MTVAXIjZ7pvUzbdgAQAcklEq27kBxWY4ADtZW
	 JNhUyBeF8ySK3XHUmcckeEXImXnO3cTIs016/4hthxSGWr/9MmKIhWaiPqQySm4V/L
	 fP4PdCVygddWfXKIz0cttxJWg+mjRvTY2Zw3r5fk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 202/555] net: bcm4908_enet: drop a TX frame whose DMA mapping failed
Date: Fri,  4 Dec 2026 19:04:05 +0900
Message-ID: <20261204100615.972589795@linuxfoundation.org>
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
index c661a752e2d57..e666af7fa28a6 100644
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



