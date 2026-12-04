Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380161;
	b=gPLHw7hancjNj1rrBYbqSFlGajz6Z/XkZIfJDJG/EMkQ/MdCs/y3vVCOr38niqzjpqdp
	 Z/uQZghzrmyncrUKfj6uzc/Dg1agXdCJ/0997w2WtM2+IxjxU/cZJVwxzgODL9Xx34N29
	 ewKHcL19/BJ+R8fF8OMVNULiFFJBmwlwRHD+5wvMRY3ABVKhvNLgSrrpD8onjFSxvArtI
	 MBrV7JKD2t3qwM9HPRShkE1nnjeSNFAKo4npArY3/346bfXtiwgowlGvndyQx+HQxQahl
	 T0VbDUdsL4nVhrjwEVqBr1xvYTx7RrlnWH8gQ9/3fe1ZBp0jUsX0tTCHLClY6TK9Cbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yklti5rNdTx3HRNgBGdzg7tmWWS0yUcdwyTtVMLirkc=;
	b=jAbXl/F8ikzFS+q+p2MPiz1cgcQ1GtIoepYnFikhhoB954upCkyCwZS8+G2aqQJH3Gsl
	 QjQxdFkgXsmscRKxBgDAna1GkpsCjajWIyWlrEWElYOsr3JUAlW0oFA7dpMhlY6Vlinu8
	 lKQnxOUBB7VU1a66LAqrYDuTbwjEAnic9og3RYrdANqqBGJiUfqvzGVPBqrm0Wtikb4t3
	 rxTQKInxtu3bnwlrGdwgwtmogjT3XWr7ytB/EY2+k49fT3pNsJpyGy38gLYcilJRA1Gxu
	 k3Gx0v1KevUbbiiYcbOZSuM0AR3l5LD4siH+wROPTuMmebYKvXtxk7sqq+0fK6x0lHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tLHeQcom;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD982606A6A1;
	Fri,  4 Dec 2026 10:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tLHeQcom
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E3401F00897;
	Fri,  4 Dec 2026 10:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380161;
	bh=yklti5rNdTx3HRNgBGdzg7tmWWS0yUcdwyTtVMLirkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tLHeQcom19HH5I9Eb4lW1ln4XudZ9JnCxJPsRwYM/DabWpr3QHstwMoWgcAFXrnSh
	 vOB3Zrlfw7spN8ROGT0mDosRwcjlhErvyDHFlQgtrRmZLdtKCJMHEbIP2h9mU6PQiO
	 RBDR+R6LR81NCMOaYP1Ku46rGVanA44jQB9ZylH8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Koichiro Den <den@valinux.co.jp>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 153/742] dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()
Date: Fri,  4 Dec 2026 19:00:17 +0900
Message-ID: <20261204100639.179919718@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 2d2baa36feeae..8d9fcb0bd809a 100644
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



