Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870045;
	b=n/8eL9QWxLTOW5yXacUMuTQ1J57uGUmpi4C8Eyviz5D0ctpdvu5xb8dpIoYNH6AMjj2k
	 DAYViklya0T36cKrJ2JFa/C89jg7YI3HHP4vtKhvbMiHiwjV4qrzTgszL3tyZjk+mljvB
	 7hQs2rhDYetjkZbNwrE81QkLrzKz6fEkkksJVnL32NwgS9NJ+DQGOJQLy9UWGUbHkLYVT
	 YJWvusmz3wMLrgY95DNkZ3Nr8/pzCOcvnbfx73MChFbeNuMrR/vexJLfsPAy9RNV9L0Mx
	 GCWde7gjbWRiRTnsPNSRHYvXN1LtpzPPTO/wQCXs9twEsXtdazuJxtedXB3M8BPR1Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870045;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GAzKfrn2Vjdvc3TfbBhnS3G5Y8/iwyGks+S7X3Cn7So=;
	b=MwbbI0LPjVN7bobm5XIUkZkEc/d2dNtew1Ei+9BgMTRVFQyEbEWqhmYPxufVbFhWcp4Y
	 6l4QSaBXq49E3yl91v3xyIv65PfSdjkj/OJCGAU2sVI3KkUnUnkHuLH2j7AwVjfFZyjFQ
	 IECEYsLkFexBJ2p8agTZYZfm0mOzQ+fLGzL6t5/9etXdYXPSaNuXiCOpbQxCDX4aOXWnI
	 2zmBeYM3W+jhuwSc+n09lFMZRCbS+Xc6D69/15h32MNrleE3kU4F4wNjWTCi1KWAAPMe3
	 aG2qN7++6pcLv+ak9d6xP3NYqoqfmK3YKUp0Ky15EMNKrLE3MENChHDjL06pK7rje8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTHEWCIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15F6606A31A;
	Mon, 21 Dec 2026 16:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTHEWCIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED851F000D9;
	Mon, 21 Dec 2026 16:20:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870044;
	bh=GAzKfrn2Vjdvc3TfbBhnS3G5Y8/iwyGks+S7X3Cn7So=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wTHEWCItBZ8ncRks1Mc3/0B/fkMGGHhGRjMg8rUNmhuW5wstrCLxnKQCUSkPlyt+s
	 h204CPwbdISMrrRg+TPDCyoKlozCMLle9MEXn/5r4AvLsW+jHm5YWTaNT8fAnDk3Bw
	 RSwBGibNL08kWb3OaOoQmLyKExCEsRTk3a/FpYFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 280/336] net: bgmac: rate limit RX error messages
Date: Mon, 21 Dec 2026 16:53:41 +0100
Message-ID: <20261221155109.888522348@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Rosen Penev <rosenp@gmail.com>

[ Upstream commit 77dac783f113dcc4576efca6f4391d7324c0b1fc ]

When the RX ring is full the RX FIFO overflows. With RX overflow
continue enabled, the DMA engine then writes one frame with a bogus
length (always 0x45c2 on a BCM4716), which the driver drops with
"Found oversized packet at slot %d, DMA issue!".

Under sustained overload this happens on every NAPI poll. On an Asus
RT-N16 a 950 Mbit/s UDP stream to the router printed about 1450 such
lines in 20 seconds. The messages are printed from NAPI context, so
with a serial console the router spends most of its time printing.

The frames are already accounted in rx_length_errors and rx_errors.
Rate limit both RX error messages. With this change the same flood
printed 60 lines while rx_length_errors counted 14297 dropped frames.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261018231629.39734-1-rosenp@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: c4d02c5edb12 ("net: bgmac: fix RX frame length check")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bgmac.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
index 409155fe8df0d..9ef7307edd41e 100644
--- a/drivers/net/ethernet/broadcom/bgmac.c
+++ b/drivers/net/ethernet/broadcom/bgmac.c
@@ -452,16 +452,18 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
 
 			/* Check for poison and drop or pass the packet */
 			if (len == 0xdead && flags == 0xbeef) {
-				netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
-					   ring->start);
+				if (net_ratelimit())
+					netdev_err(bgmac->net_dev, "Found poisoned packet at slot %d, DMA issue!\n",
+						   ring->start);
 				put_page(virt_to_head_page(buf));
 				bgmac->net_dev->stats.rx_errors++;
 				break;
 			}
 
 			if (len > BGMAC_RX_ALLOC_SIZE) {
-				netdev_err(bgmac->net_dev, "Found oversized packet at slot %d, DMA issue!\n",
-					   ring->start);
+				if (net_ratelimit())
+					netdev_err(bgmac->net_dev, "Found oversized packet at slot %d, DMA issue!\n",
+						   ring->start);
 				put_page(virt_to_head_page(buf));
 				bgmac->net_dev->stats.rx_length_errors++;
 				bgmac->net_dev->stats.rx_errors++;
-- 
2.53.0



