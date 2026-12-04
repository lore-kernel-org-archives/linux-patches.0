Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386293;
	b=ifYXNEGAcCTeQAGQZ4J4rM2ZKM7G2GrnIB05gnIOrQT5cfrhmIOPS6+4JfPuraWLYnQ/
	 C9UD140ITyU21/HgRtmmlVA6s2Q5N64iCu3XPgATX8beu9C4SqiEpBXl1Y5Zvnb0d85n6
	 A9A/8CREO6sbDeUtLRBgecPNbx/295/G2hlaXRK0axf7/mGbSgbBTxaqhdgF8x/8+95aK
	 El2vKdEvVD/IpVxViTVe+yL7/h8qG0uy2K3JIVFC37ifvOhxn2a+DNPMbAD3CByH7r4Ij
	 ydVU7Y3EjvpC+2BibH9R2bgz/z2tWj3iDhMIXBYWjZMYF7FWjCasEND8GlL+gjKLXCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386293;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIc4Pb543To6ZbEY9EoL88XMXymx3mcTayeiG9WQRcY=;
	b=a6niZJWdq4PeTQKxen30FD0t2L5TKOfuczrY7kEgplb3v42TieUW6E8WxiQT/ekNdVsZ
	 cdL7o7MtEq0YGjEBwiRygYJrXHLVh1LWWWCchX+moKqvZkPQE9TethLz0SeZLzrVFZIIb
	 TNKyez2k+1g6/iqhEtl5leiQWRcyjJGM/9iWSUoAGIDz5G3/T2rsRZRq+WUv1e34xyVW5
	 MdkOizDSGMwo/WSLz5cUY+TyDG/1FAQVRLP/xw6WkZMRaUYxrRmbGhH/FxkQqjGqIw5eG
	 GRTeAcSJM1YrdT13KSlUtB8Mp/hkA02rKAqf4d3NUbv2JyAlIobbKB0RY4HnRuFmpzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IuoJ9Mv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4E40606A322;
	Fri,  4 Dec 2026 12:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IuoJ9Mv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 371131F00936;
	Fri,  4 Dec 2026 12:11:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386293;
	bh=aIc4Pb543To6ZbEY9EoL88XMXymx3mcTayeiG9WQRcY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IuoJ9Mv4MXsztO/q4eB/fJI+oHLxppEUdtS3UlBXgagzcc4Y6UOgqRch0Wvy99ekC
	 9Qd2jW2w3grpno3EJng+4oERSuUoAjVxe8FR7l7f5Agkxhpo1ZsMxbR82tETg4TISF
	 XLBN8sunJwJZWyVRA3nJlXGnZ8xWkGJeH/GrvKGE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Shurong <zhang_shurong@foxmail.com>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Frank Li <Frank.Li@nxp.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0903/1167] dmaengine: rcar-dmac: Fix PM usage counter imbalance
Date: Fri,  4 Dec 2026 19:05:30 +0900
Message-ID: <20261204100725.724195828@linuxfoundation.org>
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

From: Zhang Shurong <zhang_shurong@foxmail.com>

[ Upstream commit d3c108c095712a3b7eab292ef7ea9a57ff5cd5d7 ]

pm_runtime_get_sync will increment pm usage counter even it failed.
Forgetting to putting operation will result in reference leak here. We
fix it by replacing it with pm_runtime_resume_and_get to keep usage
counter balanced.

Fixes: 87244fe5abdf ("dmaengine: rcar-dmac: Add Renesas R-Car Gen2 DMA Controller (DMAC) driver")
Signed-off-by: Zhang Shurong <zhang_shurong@foxmail.com>
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Link: https://patch.msgid.link/20261012123020.11320-6-wsa+renesas@sang-engineering.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/dma/sh/rcar-dmac.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/dma/sh/rcar-dmac.c b/drivers/dma/sh/rcar-dmac.c
index 641d689d17ff1..046920ed514e4 100644
--- a/drivers/dma/sh/rcar-dmac.c
+++ b/drivers/dma/sh/rcar-dmac.c
@@ -1068,7 +1068,7 @@ static int rcar_dmac_alloc_chan_resources(struct dma_chan *chan)
 	if (ret < 0)
 		return -ENOMEM;
 
-	return pm_runtime_get_sync(chan->device->dev);
+	return pm_runtime_resume_and_get(chan->device->dev);
 }
 
 static void rcar_dmac_free_chan_resources(struct dma_chan *chan)
-- 
2.53.0



