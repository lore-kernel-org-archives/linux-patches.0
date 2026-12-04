Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381881;
	b=uKSCW85wzdx/1l95xW7q0Vo95bCmr5BFFEkJMRN0EZ6SFBxaeBwBKSpRVfPIDeP+DLKI
	 QYf7iQ/GSRf45HXRQnRd4wJXIDfzvzRcJxKrLAHbEmHKy1p85SYEK+472ZTMaebWhlMxM
	 97pquABG0TrprkQ8c38CE8ieaTn8uYkrhEq6heNbRIlxdwmqWU9kcfe2vgf1RXZlX+aSh
	 0sA+6o2U+1rnuuzor5txwxTnwP4tntpEXcwY4SSCTqYl2ID37i7RojPWFhNGdu5wQMvs1
	 QrUfCuJ6e5d06EGPCoJEwjiznEqJsCg+7Kzzmin6WHKe87nKq9BLlFUw/eNBz8GHOjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8n8YerlULaabGDhB6ZeByGzKWgyBUHOu8Ald7wbDl7s=;
	b=yaN9p63lBFvhq457o5CiYGCeaXWVX6k4Wixh3kraM+ofxwqenJagNug5KuyMueJ6mdq0
	 tpjxSQOWTU5ut1Ef/IU5LJtOJHx8yiZ/kkZfD/ojtpXY6RxT3Jvz5yiYKRNMlprx48Q4Z
	 1uyL+hLDz/FY5/OI7pny701LejPhNmAFremJpC5iENbl23MExPudvO8b1r4oOZ+o5Tsei
	 j6VPWrtmMfk/bJdQ+ButE4d74d3KN6arKWq0cSwKz85STRps1RzJdVMzhX9e5xkV1mz6O
	 uaxsN9SaMvQjJek3VIHvJsewcJtE3GL2iQ/ti2arexGVOc5JXIuOBlSkKhfMtyVdElQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t0qVpWB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F14E606A322;
	Fri,  4 Dec 2026 10:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t0qVpWB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C08F91F000C2;
	Fri,  4 Dec 2026 10:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381881;
	bh=8n8YerlULaabGDhB6ZeByGzKWgyBUHOu8Ald7wbDl7s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t0qVpWB25Crtufx7yuQ8DGrl4t2IzjooDeWvRlF9SJEp4TcQsutkXj5gqG4w7kgUW
	 75gSY1AgDvt86i2ojCw3J3ricLSQVSvv6jAhvn1Frd93HqgKzr5sKyjywbvW4TQRJ8
	 5H4cx9Ot5TNwqWzgenrf1JRtYcfse9HwlLLPFBcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 187/703] net: bcm4908_enet: unmap RX buffers on stop with their mapped size
Date: Fri,  4 Dec 2026 19:01:26 +0900
Message-ID: <20261204100632.838006179@linuxfoundation.org>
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
index 219368723a373..9e2eb386a8216 100644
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



