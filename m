Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379715;
	b=xcY4T0YrZQARcvhmXiG4TZ7fNlN/f5noGZ7ctUtCg1Cio6MMQ0iDF1imrQJIHJE8m6Ig
	 AcNLqIUbQFneqAF0CFVTNPJJOCdykIjR+yaaG5XewA0U1w062i9zkuaNtX6lJHjY7/Rhl
	 nghQ6B4Gz4DkMiizRloXEFvRkin3HRo82A19BMyXyN36RPbMNmIQh8z7OEn9XOoOMDm3v
	 WEBVvD7qkVpI7ybxT1ii+0ZohykbSWJ9n6kNe3+kaOUID8JAF98tjM1iHNoWx+I8lgOBu
	 uqj5SC7JlR5+XMRrbeO5nSSlpV1VSanKALY5F7wuR7MqmudZQbKVIFA6Hr/i0F5UYjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379715;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7lnhfWmu0EGER29lpsCqSBZl1Sn5sZGFvUZq6K4XvW8=;
	b=uZlj4qSvtGRTejge+YLv2iFFV55rt7+ZzpbPP1mtBFKJHwNmxR6LPtOFl5q+KLpHac8f
	 ofuwEnOAnhK0VEZvCQh8/9C5Q09W7Choc04uN0BUJQJqoauOc3MNu1RM0dyua4W7v5Te/
	 U9nTuDQmRl44fgVbFYoMt2DapAbhJrSXk8CjBRdPC8KmDN+IzTY9iodpehXKTLVjLZ2b4
	 JlR2dKaBgjXzWOHMap6J2qNI3E1lYCF2a7WsKLwt3KwT2eH+IqXxKqpIZnYopjax9QDwU
	 pyRjdAWmZpOdTLAIvUWqmdojGoc3jzYWle2s4rh5F3xXyOC+5MojNAe6ULL4N+UXbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PamSV5Im;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6184606A322;
	Fri,  4 Dec 2026 10:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PamSV5Im
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B8451F000CE;
	Fri,  4 Dec 2026 10:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379715;
	bh=7lnhfWmu0EGER29lpsCqSBZl1Sn5sZGFvUZq6K4XvW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PamSV5Ims1b9o3UurQxIoiHfaZALJFI1ruTSFGSzE6XmxjxwRHEWiL/VjVmM7ifRx
	 1ZfhL4mQ2JcOoi8n+byFvlSPA9KpWtdTHEYf2EKKR0+EUrda18MVVI7moohXa0FNs2
	 pReptkJ4YZixRIYcpn4l3sM3/0QR9TBnXZhweE3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhi-Jun You <hujy652@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0057/1167] net: ethernet: mtk_wed: setup WDMA_RING_TX(0) for non-DBDC MT7986
Date: Fri,  4 Dec 2026 18:51:24 +0900
Message-ID: <20261204100703.567005880@linuxfoundation.org>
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

From: Zhi-Jun You <hujy652@gmail.com>

[ Upstream commit dd6efae5529107cc8db277eaeaff5c5f15e6bc15 ]

WDMA_RING_TX(0) is required to set MTK_WED_WDMA_RING_TX for WED RX
but on a non-DBDC MT7986 it is never setup because idx is 1.

Setting MTK_WED_WDMA_RING_TX with WDMA_RING_TX(1) is not feasible because
WED still tries to send through WDMA_RING_TX(0). This is verified with
register dump.

Fix this by calling mtk_wed_wdma_tx_ring_setup if wed is v2 and
rx_ring[0] is not allocated and reset tx_wdma[0] if it's already
allocated also add error messages and bail when mtk_wed_start fails.

Fixes: 4c5de09eb0d0 ("net: ethernet: mtk_wed: add configure wed wo support")
Signed-off-by: Zhi-Jun You <hujy652@gmail.com>
Link: https://patch.msgid.link/20261026-wedfix-v6-4-a52f6b15d2fc@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mediatek/mtk_wed.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
index 6f1033705bbcf..2f59ad04357a6 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed.c
@@ -1466,7 +1466,20 @@ mtk_wed_start(struct mtk_wed_device *dev, u32 irq_mask)
 
 	for (i = 0; i < ARRAY_SIZE(dev->rx_wdma); i++)
 		if (!dev->rx_wdma[i].desc)
-			mtk_wed_wdma_rx_ring_setup(dev, i, 16, false);
+			if (mtk_wed_wdma_rx_ring_setup(dev, i, 16, false)) {
+				dev_err(dev->hw->dev, "wdma rx ring %d setup failed\n", i);
+				return;
+			}
+
+	/*
+	 * non-DBDC MT7986 allocates only rx_ring[1] and tx_wdma[1] during setup
+	 * but tx_wdma[0] is also needed for WED to function.
+	 */
+	if (mtk_wed_is_v2(dev->hw) && !dev->rx_ring[0].desc)
+		if (mtk_wed_wdma_tx_ring_setup(dev, 0, MTK_WED_WDMA_RING_SIZE, !!dev->tx_wdma[0].desc)) {
+			dev_err(dev->hw->dev, "wdma tx ring 0 setup failed\n");
+			return;
+		}
 
 	mtk_wed_hw_init(dev);
 	mtk_wed_configure_irq(dev, irq_mask);
-- 
2.53.0



