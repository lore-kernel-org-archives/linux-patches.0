Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386382;
	b=zJQjMCfpDio8jGva4gDhZnit+DslKMzWPqdRzeZW7AsMO4rCgWSWhsaUT0bPb7Ge9ngf
	 yc8sl4TfY9G2xLbK6sw5re1ZEKqHlCiMAM4U+fWr9i/vXYYX7M2BvYuOcpVs4V+9HA52O
	 KPNuN+P2fP3WYxyq8sZrr7HOqfViLuADNLjTe4vns6Vg/ymRTAbMuTog+kxOoNzl8jOGJ
	 t9DRGyS93ogp0y6KmELKSTS2xakq3PHAFu/4S7e7HoZ4TPr0lMkrUGd/eC/Of4cVeO0w2
	 xp+0EvTJGjJqdl9ig6W83Dl5361zk3facNaWQF/2uNFfqz7D95rz51kk6Zdq36DviCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386382;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=V87nxbfMT5d4MJhEIXoZw9WuW/5LZbh9okJj27pKdq0=;
	b=TQInN+3PpBlVybEr3DLn+heb7oqTuriyslQzup87dOLai8kksDgH2+1C4agBQ68pQbyP
	 OqUZsUX4e0OTEC7q55YUQmS+gKr998wYhBogC3WvL0GvrAaOQTjoKQt/pSjQBxQJ1h2Mk
	 G2fI5wr0fgxTxGt1IgzbqxXeOET9VN9WtofSoM4rOOt1pMC1fuECEe6Rv3fA1Opui4raV
	 Bte7HlYe3uAIA75pK2GFDAZJjMgamoD1z29eKO3vwbDUs1jVSbgwsA5Lba0jCkRX9F6Jp
	 eHUQxpMuUJpGFXQm38zFjyPMUxbcuIJbA73jU3d6bC4ccLnpEpyI9+BnFKi46ar6yVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vNBWv1jO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2FF7606A337;
	Fri,  4 Dec 2026 12:13:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vNBWv1jO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B401F00935;
	Fri,  4 Dec 2026 12:13:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386381;
	bh=V87nxbfMT5d4MJhEIXoZw9WuW/5LZbh9okJj27pKdq0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vNBWv1jOfmskV+Fl3bnKcnWFPG79J5vRdTHqhB35lawXu6ZrNdlDC9BoL3CNK4vRg
	 vQ80yI4BQy75gcauCVH8pXgmikD/o+sKtmgr5Wz7QJXy0oLe8QLNWhbs9icqjwfIzY
	 LiYeGoKwCnUAA640kN4jpVt0FUCUgQDjztGLwSrI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0898/1167] net: bcm4908_enet: unmap RX buffers on stop with their mapped size
Date: Fri,  4 Dec 2026 19:05:25 +0900
Message-ID: <20261204100725.596461490@linuxfoundation.org>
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

[ Upstream commit 1da02595e8d2647a04c2cdd4f668dee0b8ac1ae9 ]

Since the switch to build_skb() the RX buffers are mapped with
ENET_RX_BUF_DMA_SIZE and slot->len is no longer set for them, but
bcm4908_enet_dma_uninit() still unmaps them with slot->len. Use the
size they were mapped with.

Found by reading the code.

Fixes: 3a1cc23a75ab ("net: broadcom: bcm4908_enet: use build_skb()")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
Link: https://patch.msgid.link/20261113235847.517308-6-kudzo51@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index b98c2c59863c5..9dc944f6d69d1 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -334,7 +334,8 @@ static void bcm4908_enet_dma_uninit(struct bcm4908_enet *enet)
 		slot = &rx_ring->slots[i];
 		if (!slot->buf)
 			continue;
-		dma_unmap_single(dev, slot->dma_addr, slot->len, DMA_FROM_DEVICE);
+		dma_unmap_single(dev, slot->dma_addr, ENET_RX_BUF_DMA_SIZE,
+				 DMA_FROM_DEVICE);
 		skb_free_frag(slot->buf);
 		slot->buf = NULL;
 	}
-- 
2.53.0



