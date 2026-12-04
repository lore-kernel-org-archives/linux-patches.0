Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379711;
	b=JYU7fFLoduPCzmVvyKTC3e+54ffU3NnKsjgL6gBUWKBsMc/XvkzhdAa1gv0JBE2E7lLG
	 plMdWZLh8LzgccRYN450yCB9kp6EM4gMeFxX/m9+VOPfpbHnoMWz8tm0Pa0pGCU2w8m3w
	 sQVRwBfvfXPsggByQvvEq0/bjxRyQnpk+IR7spA0gBA3nWVradhxN4/Orwc6bLiP6hNnj
	 wp4uSIcASe8brniC05KWiNIEhEEwadcXWuvjJi3fzKGVyZthEKQr0fnuGHJX/D0HOmHM9
	 5wiY0o5j9Fp+Cg/9nsZ8eDdNHpIPeHKGBc9StBbYXCFFmO1VkjS+dvYw4W996wXAloQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379711;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=idRLWRGqXkJsryuv5fPckO8PbHVRvK4bsw3owiaH21c=;
	b=CuzKTpttouNld/V9qO9ygiWcjODhip8ggvVwdgtiZMDpii6CYsYpkKNjY6h380CZStQJ
	 3Cx4UTDJejOq/YEQZ9kP8Tfq55dmWlWq4k5c4bFb4B/JvXcJHGcLj4ylOaO7sbllNK8UW
	 97tZIuQdBM6VFZJbVSen58M/76TiDTo/9nDh+5dDVT4/wLEZHpNqSsw1UnNMlZFIEz1Oz
	 ZZHta06hCBZig0+NwP8leEIWA0zqOtdMmAeInq90HeQwqDt0JLO1FQS7NIx2/TMOxRFUp
	 KTMMo3pVOTk9UYylE2Nq3/uRwzMAIWHkbmtmrVP1mD7KGpsbAj40gzzG5XBv0k+6PZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qTITJLzE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B1D606A32D;
	Fri,  4 Dec 2026 10:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qTITJLzE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A66C81F000C2;
	Fri,  4 Dec 2026 10:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379711;
	bh=idRLWRGqXkJsryuv5fPckO8PbHVRvK4bsw3owiaH21c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qTITJLzER+DqDPY6bCEdBjxJCIAHnZXHB8rOHfijGPc3eaXyIj8WxBZhiXNKsO2dv
	 HacE8IbNHYxPzDGC45JUl6Jsz24UlK14Q/mDLQp1sGRB5GHLPrqgUnlbwHJq7Juswl
	 nsVh1eW2Ed0D3jujLCN7MIntnJp6+wjdF1mzy494=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Zhi-Jun You <hujy652@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0055/1167] net: ethernet: mtk_wed: free up rings during detach
Date: Fri,  4 Dec 2026 18:51:22 +0900
Message-ID: <20261204100703.516731902@linuxfoundation.org>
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

[ Upstream commit 5b8d12512cbd3495dbd8c38e8047bb5d716f0f3f ]

During __mtk_wed_detach, rx_ring and tx_wdma aren't freed up.

Fix this by add them to mtk_wed_free_rx_rings.

This patch is pulled from mtk-openwrt-feeds to address Sashiko's review
and edit to rely on ring->desc instead of an extra flag.

Link: https://github.com/mediatek/mtk-openwrt-feeds/blob/main/25.12/files/target/linux/mediatek/patches-6.12/999-wed-04-Fix-reinsert-wifi-module-cause-memory-leak-issue.patch
Fixes: 4c5de09eb0d0 ("net: ethernet: mtk_wed: add configure wed wo support")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/message/179000700034.2160803.10594281691384015089%40kernel.org
Signed-off-by: Zhi-Jun You <hujy652@gmail.com>
Link: https://patch.msgid.link/20261026-wedfix-v6-3-a52f6b15d2fc@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mediatek/mtk_wed.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/ethernet/mediatek/mtk_wed.c b/drivers/net/ethernet/mediatek/mtk_wed.c
index 981292ef8f7fc..0e4d0e9811e7c 100644
--- a/drivers/net/ethernet/mediatek/mtk_wed.c
+++ b/drivers/net/ethernet/mediatek/mtk_wed.c
@@ -478,6 +478,14 @@ mtk_wed_free_ring(struct mtk_wed_device *dev, struct mtk_wed_ring *ring)
 static void
 mtk_wed_free_rx_rings(struct mtk_wed_device *dev)
 {
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(dev->rx_ring); i++)
+		mtk_wed_free_ring(dev, &dev->rx_ring[i]);
+
+	for (i = 0; i < ARRAY_SIZE(dev->tx_wdma); i++)
+		mtk_wed_free_ring(dev, &dev->tx_wdma[i]);
+
 	mtk_wed_free_rx_buffer(dev);
 	mtk_wed_free_ring(dev, &dev->rro.ring);
 }
-- 
2.53.0



