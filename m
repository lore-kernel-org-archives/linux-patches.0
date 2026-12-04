Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388955;
	b=hyFdFdO40iPBPaAJw4zdR1pVtw9qvSkZPuL18uCHzJpj1TfhC2EJucA2DycPnt2nmbBA
	 wKOKEoICSGIS4ktDGqm6jU8PG43K4glhQFZaYwS+2ikkyp3GFbeELd/vOXvuwT1kneSF6
	 PrQR7VqjMn4nPnFUuGGCjQKqcUs9o77lIYa9AKj5L0bYmd5U/Q2+LfIZZlZRhxCVr1iRM
	 TLutX6rTPBRe+qVTivFssYCL8rgO1U0w9mYfen79xPwmiW4vIDHt9r3z/k6ZCvScYKoNa
	 sFv4szlVaH1xRPGQiRkD9CgL9J1eGlYTp4iQLx34a2BgzrYT+Cbb9LrgU8P7vXrteTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tx+Dz5CnV2zRdMFeS46r+8hacWOqgusQx59L0T450hA=;
	b=aMw4MRWLVoG63tgc+CFJ9esn/DvY34yFx6IxEGzCXTzc0UfQcf0z4csqz2KGJoyWZMK2
	 oxpRa6h4bwvLJWbw2poqMqF1tFUcFiftsO1oc011xyrFk2sSJUCuV5aAj7M4An6b32PDF
	 /7NoUvT1fal8v8R82HYNs5wGLwdWk2wgymVjnvkynUYjRJT06TbtgUJpM2wo8eKk/1NYz
	 SJY5OkFDEiXOgTf87guZ+hDClxh8ICz02oRqWOp9QTfH22wAsmOxTm4H1tI+BoYpFFALR
	 dg9j2Mr9SLcil+k9CrUerDTAqgViuQdCaScSg5J7j1tdXK0/qLajpibrArxft9C7LOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sbcJ3AnI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB13606A322;
	Fri,  4 Dec 2026 12:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sbcJ3AnI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92601F000C2;
	Fri,  4 Dec 2026 12:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388955;
	bh=tx+Dz5CnV2zRdMFeS46r+8hacWOqgusQx59L0T450hA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sbcJ3AnI62OedCSf9CtUyU96AHfuEQ+enJmD5ysbuBVXt1fE8YzhHHGKWJ6ymzW53
	 9QZ3YjdgHtymx1jew+WU1fxXgZEcTWhQ3SEgf/bDkHKYpCQKr+wf2eCIN0mZn/DmKV
	 lYxCzudISwSNlSBFki1DDgvPdu3fNrQTHlRWUHtY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0814/1059] net: bcm4908_enet: unmap RX buffers on stop with their mapped size
Date: Fri,  4 Dec 2026 19:05:45 +0900
Message-ID: <20261204100705.115296505@linuxfoundation.org>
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
index f5824e72f66a0..f18954e63d58e 100644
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



