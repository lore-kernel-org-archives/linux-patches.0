Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383384;
	b=KOwHVq2QSg5hmkql3nqF8yt2PB/dIfMXvLnQgFQn3M5misP4S/RokyFqyvFjGH350Gtv
	 hQ+EgylE7gCSpMqMQeutlA09cmH7iUHaCKdP3DRgffT5j1icQzlyihpK3Zh+VVvGUnWMT
	 hedl5UFJfdDJkhNk9ervZiMaTqYWHcUttwQoIN+IplqUISbNuUWq+6ataS+51itlt6Jim
	 hbiYCk8lcekyDT13OhTjHhaNDI9CXEUxN13kEnLaed83senVZMkisub8tID+gf+RJXLjQ
	 wqW3R9VcCX876FWo5auCNCbZeQNxwFti79tdEijmp9M7Kqp2iQmrzJ7oFs3MboVifRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383384;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e7GCDTyaK4zEnsT/aLKAZu8nMKCtNjk/rwRQ3/T3sqQ=;
	b=Rrrv7U0IBiUG/crUfg2sJYU9FacOxG+OgClwg32edWycI5DSv7hkXOEydNSVaPsSZmgq
	 TGG44zMc4bGtUPDx6IfCQz9oxEEBWnpNw1F8fk9KKKy5B4EdU+SUPNca5pbz5935PLHnH
	 YlOTLCCWi/Xjn4SyKYLfcijeNlnQMcO79MnFhdSs8heM3eIauKT7IUrg7rP2coZUYXw9H
	 YnISs0Ngq3lC1m3mexnnmKfBP5VRRSn5EICvnvJvQ4vpRxGknCne8BL8djbdfSHl4Cuq0
	 YO/yOCqVllB+TWeMUeBeX5HlCZRDlarJ1Vb8ur0MmUy7qe9CXO8qofbkNMprAT4othw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JPXwH81G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62812606A322;
	Fri,  4 Dec 2026 11:23:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JPXwH81G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEC461F000C2;
	Fri,  4 Dec 2026 11:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383384;
	bh=e7GCDTyaK4zEnsT/aLKAZu8nMKCtNjk/rwRQ3/T3sqQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JPXwH81GPhFpBhJLWfzQJt6jxKGdujMz5qzscpEX9Mt1mhxrH9nMBrnTm1q0eSREO
	 HEFvotd+9bI14vL80WUdBfpHjGlyQvp4UOALtMag1RKeAHD/IEkrzyMsFyzbiPFeHY
	 51yz8O/i0/fOTH/jSGdUGk7E7sWKoFvtfcrQDzUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Kordian Chmielewski <kudzo51@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 204/555] net: bcm4908_enet: unmap the buffer of a dropped RX frame
Date: Fri,  4 Dec 2026 19:04:07 +0900
Message-ID: <20261204100616.110269382@linuxfoundation.org>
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

From: Kordian Chmielewski <kudzo51@gmail.com>

[ Upstream commit 1b48d619448c8425bd907722784f08e4e8fa4c5b ]

When poll_rx() drops a frame (too short, or not in a single buffer),
it frees the buffer without unmapping it first, so the memory goes
back to the page allocator while still mapped for the device. Unmap it
as the path for good frames does.

Found by reading the code.

Fixes: 4dc7f09b8bec ("net: broadcom: bcm4908_enet: fix RX path possible mem leak")
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Kordian Chmielewski <kudzo51@gmail.com>
Link: https://patch.msgid.link/20261113235847.517308-5-kudzo51@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcm4908_enet.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/broadcom/bcm4908_enet.c b/drivers/net/ethernet/broadcom/bcm4908_enet.c
index af68b479d805d..d531bb56703e2 100644
--- a/drivers/net/ethernet/broadcom/bcm4908_enet.c
+++ b/drivers/net/ethernet/broadcom/bcm4908_enet.c
@@ -661,6 +661,8 @@ static int bcm4908_enet_poll_rx(struct napi_struct *napi, int weight)
 
 		if (len < ETH_ZLEN ||
 		    (ctl & (DMA_CTL_STATUS_SOP | DMA_CTL_STATUS_EOP)) != (DMA_CTL_STATUS_SOP | DMA_CTL_STATUS_EOP)) {
+			dma_unmap_single(dev, slot.dma_addr,
+					 ENET_RX_BUF_DMA_SIZE, DMA_FROM_DEVICE);
 			skb_free_frag(slot.buf);
 			enet->netdev->stats.rx_dropped++;
 			break;
-- 
2.53.0



