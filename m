Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381839;
	b=yhDC0HoXsJMQ6Q1plDPgGOKDNNbLNnkbr1R4Rl4aOlZh3dsjH0tORiVjfv7LjXgleTLH
	 0qDOyAnhIKQFptd6QKVE9Di9Z17X5ZK7RQmkqneZlD1xn8MJGYh8CQJSM0CMizK9m+8qB
	 6ssowEqxV7sJ+VK8DfbDVP2AU5rI87rO8KODdA6aV+nJ6YgS8w5YOZeqxtbI7dFkdrUSt
	 9TzEFTWGqqan0PjNEMJGCXUNiprEerD0vbCErOFRXnkZSu43zS9DErhBqY5g8dO+Fukfb
	 SJ3SJV2IByjgfUIaJBuVyt/vfw4WRnw/omGpmbZVOysREfxwia29JbHXQsdHwUVJaJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9ZQ8el4RUOgsMV25ooGkaDHv57ZCXNl3Ojl4Pqv7XX0=;
	b=nir2y37kGdA6MtlZKcM65K1sxx4ueLKE7SjK6VK/McEwRr7ye1pmn67M+8T1iHB9mPOm
	 x63OzGOKD5yOUG3zfGqXiNr2JBLoLVNn2tSAyUi0etRSvBzvCd7LsbAbFbe2CN4XzlIIM
	 FIUS8VnAX5uR/7vqxhyQ1cDe2ei/kwij43k5qmjX+OmyV+sR3SFCtm8Wm6oHex0hskNoU
	 2w63Yg1QE9GQ0kqd8qi/RfgI1PJuKWoFKEYF6UXtpKKON1tQ6YVKEYkjzRf9+8VKUDzAU
	 W+bSfjdEFF5I/1sIt/3Je0SZYANyjAuMAQiQ3ckw20YUPv14rr/yrWb9wwPtHzKwirA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CmJM8lZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAAD7606A32C;
	Fri,  4 Dec 2026 10:57:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CmJM8lZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4374C1F000CE;
	Fri,  4 Dec 2026 10:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381839;
	bh=9ZQ8el4RUOgsMV25ooGkaDHv57ZCXNl3Ojl4Pqv7XX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmJM8lZcWd2OUDlhNpQDAJ6uLYJfr8mA7rxlEYBsAhyzLuN8IqBUYbNf2QMcti9Ve
	 xvUkYTcHNdQC7rgs76SPg3p2qMwEjU6/OXQKZzJGieFve310QuIgpFvaSZ6hj8S2q2
	 8sj8BzkozAxTaGGBvNg9Uumn4KUxLZKYfNDMHNEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Koichiro Den <den@valinux.co.jp>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 197/703] dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()
Date: Fri,  4 Dec 2026 19:01:36 +0900
Message-ID: <20261204100633.094452093@linuxfoundation.org>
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

From: Koichiro Den <den@valinux.co.jp>

[ Upstream commit 0ca154b10168d8874b871edf5510640c51b326c3 ]

Call dma_descriptor_unmap() right before dma_cookie_complete() in the
threaded IRQ completion path. Without this, streaming DMA mappings
attached to the descriptor are never released and may eventually exhaust
DMA mapping resources (e.g. IOVA with an IOMMU or bounce-buffer slots
with SWIOTLB), leading to dma_map_* failures.

Also ensure dma_descriptor_unmap() is called in rcar_dmac_chan_reinit()
(error/terminate path) to avoid the same type of leaks.

Fixes: 87244fe5abdf ("dmaengine: rcar-dmac: Add Renesas R-Car Gen2 DMA Controller (DMAC) driver")
Signed-off-by: Koichiro Den <den@valinux.co.jp>
[wsa: moved unmap before cookie completion, added Fixes tag]
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Link: https://patch.msgid.link/20261012123020.11320-7-wsa+renesas@sang-engineering.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma/sh/rcar-dmac.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/dma/sh/rcar-dmac.c b/drivers/dma/sh/rcar-dmac.c
index c1ce3b0ae74da..27536d669e151 100644
--- a/drivers/dma/sh/rcar-dmac.c
+++ b/drivers/dma/sh/rcar-dmac.c
@@ -842,6 +842,7 @@ static void rcar_dmac_chan_reinit(struct rcar_dmac_chan *chan)
 
 	list_for_each_entry_safe(desc, _desc, &descs, node) {
 		list_del(&desc->node);
+		dma_descriptor_unmap(&desc->async_tx);
 		rcar_dmac_desc_put(chan, desc);
 	}
 }
@@ -1651,6 +1652,7 @@ static irqreturn_t rcar_dmac_isr_channel_thread(int irq, void *dev)
 	while (!list_empty(&chan->desc.done)) {
 		desc = list_first_entry(&chan->desc.done, struct rcar_dmac_desc,
 					node);
+		dma_descriptor_unmap(&desc->async_tx);
 		dma_cookie_complete(&desc->async_tx);
 		list_del(&desc->node);
 
-- 
2.53.0



