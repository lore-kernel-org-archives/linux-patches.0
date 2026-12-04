Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383405;
	b=fwjQJ1iFoTI3nHgRK3jIvvaR2y5S3RUcTQMUnpkOVpM/kh7Ipp+4RW5OHsiOZtPF19+r
	 0NRBISrUg6wjy0jGKhef0XDKUjGHNyUC5bMWJoMM4hQNFmoBJUH8Pi2FvkX7QJAWjMjGL
	 jKJrtWeU6fDNKEqItJH6oK5eJtqtNRzT/vIQPkcvhLwe78J431G7cNIRaH/OxFuRvGhvp
	 6rsefAadaGd1IkYMAb8HqrIMmlRnniOY4klvF8WiKs0kw0S0Rl2eDeJjhCE25wYgXOhWe
	 NThJHO3rGtRON2BUf+IgAxemfgZu7SxeUmjTdOlH2kXezIUTCcOMqQxKeQ8XbJ0rMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XdfRVOU0h7twtvAeULa2c0kwOh1YOK8s5zjQy4vtDmY=;
	b=Z4Vcr5bnnApQ5a/LKQbMa8UzhzYndnLWLjsgoL23bEP0DAK/rhTyJ7wL5uT60tjajc92
	 Wo00GpYQnc5uy4mE1Wx4qdls53Okx1zytC0Hhswdr5xpLIR0Xe4crqB7Si/oETL9Px1aY
	 FV1bHlnulRlM6nM20xmVuDhOm6eCzfdZf5fm/ucYQR6/looPbN7e6o6ITESW2WHgDU+j7
	 RPLq0HQWA1Usm1dNH264HeRNZazgVmGmEMdCIznH5XQ9T+0mZLtQHqf7mlYEUpmFwIhgF
	 ipviko/BxzV9e0MN0TSxqUPekLXBUNRFpeDwdUEw1ldbz4KHvQ7V9f+nPWd5PWfJNpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYVTleB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31655606A322;
	Fri,  4 Dec 2026 11:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oYVTleB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DE051F000C2;
	Fri,  4 Dec 2026 11:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383405;
	bh=XdfRVOU0h7twtvAeULa2c0kwOh1YOK8s5zjQy4vtDmY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oYVTleB2bJnxBLUyevOgQh4rUUBK0PufrfyvXPlRP1ZVKY6x5IscKzy09eMvmnDfN
	 7a27Ue0m/IcABffGLgn6a+jP4uVAToXoIYUOdU/mLIHzRUbLE/uFQz0vVDxThnB8+B
	 87phNBEikzHlV+7zcMBLvDk0b/exZxJcVXvKyf6g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Koichiro Den <den@valinux.co.jp>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Frank Li <Frank.Li@nxp.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 212/555] dmaengine: rcar-dmac: Add missing dma_descriptor_unmap()
Date: Fri,  4 Dec 2026 19:04:15 +0900
Message-ID: <20261204100616.867707534@linuxfoundation.org>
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
index 5388115e8f52f..0465715891bd1 100644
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



