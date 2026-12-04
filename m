Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386296;
	b=iA13ICSB01iTRC+VBPmDE9uCLYiyAENYLuZmM6GZxZTgdZ6pLWZFn6PMsnAzsm5O4dJT
	 kAINoIAKlUkTnDAoDt3WEeRD0XOgsLaAHTjWe9T3cE8d4+1VDA7EexJaeI+Ibp2+7kFY0
	 E+P7kEBKHs6xHh/RjSMxcMP2UxooUQ5vmWDJHIhMKjSyAu3owI78W2Kd7cPDkBI2Ynwau
	 hQy8JymowIr4cufXkM1fU9PVRtmVFJyR9fEPGIKAPbGdf5npkKjmALOF9ZkuR7iJsO5F7
	 aob/BmeJadf2wezq/sqmhaY6DKIKIKvjgi2TGlv9lA4DbFYsYHFO6CYjqq+nuv5eSvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HVB2zqpYaqZJ2Womw1ahakwD6oaYmyyEapnfMpd1llQ=;
	b=vZDH5ppNUMGtx7FLuoI9oicY/mG8MlzWGNz2/Yitsxpk2DPaQV9O25x+wIUfOu0iNdAc
	 YPTM8EQDemJbLZlf4xeO8egr7LIIbnmECH/EL/NtrDSv94AGHzakike61c7tks2mIVXS3
	 zWgIPgLaUtOI+fVMmWo5UTJ4quydOXeIHMar09JenLFg5zVsv1R1lthXgbjQnfhni9jFZ
	 YHqsRf1bI+mxPQry86Dn6KXIVxYpiHx10CMd1Vn/J0ZzzhAODtS1fwxp0x0zefHvr/SO5
	 8EUQpmDQvmpRTAcK+KouZpHpwv3ppYx6YgyFDR6CzXwwDHMPHRiDZfTpgFh58ccI0Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+aWrzkt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D4E606A32C;
	Fri,  4 Dec 2026 12:11:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z+aWrzkt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C2581F000C2;
	Fri,  4 Dec 2026 12:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386295;
	bh=HVB2zqpYaqZJ2Womw1ahakwD6oaYmyyEapnfMpd1llQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z+aWrzktnZ0uGju3C9LQUJdKOH9VdmCl84EJ2JDHXRV0pC/KeBOlnuqtpH+x72GbX
	 XLjjtBLjAhRaDCyIrA3cLdXiMmzPJP8cI66dahbuZk9+H1M1x9HQ+tGJR5S7XZzF47
	 M4uyNb9a3pMbBNMYt5stekuo8l2lkg4rG16aDu2s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Koichiro Den <den@valinux.co.jp>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0904/1167] dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()
Date: Fri,  4 Dec 2026 19:05:31 +0900
Message-ID: <20261204100725.750753029@linuxfoundation.org>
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
index 046920ed514e4..84cecbb3efe53 100644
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



