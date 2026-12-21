Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869257;
	b=RSEzEfS0z1JsRh3SY4d0ZjZsbRcZr+2QaIHSnIqrHND+Kq+ocbUdUxWffnJmHNyYIRqP
	 22eeN0u+pQThmJ1rO7sRIwo9Bgl5ZeEd5q2pjy/56G0BY3lxzOLoz6BMc+cmqz94hnO2I
	 AumjRXKmAS7yK+NgEUrld6KnQnRRP9AFVQN+vUtEzoQ8ZGVHvqSBM26/ctZ2uXbqtj2sk
	 cqYb8/x1BA1vmkC4At2O9hCXombc+16DDPDAi9NG+U3aNQLdTcCFdPCUGnqdQbJAxy5OT
	 bJAyct7dMmOxBkatcy9C5UqWhTBu/gNX2keA/jlOiUo1uB2rVqK5quXxdtm9/etS6Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0FkcLyApRGZhLtHq1DjpvXRWZH6gh6Ilb+qmOEtaT8=;
	b=deO2f5Hbqn8qPPvWQ3hzs0+0HbNN/u/pZW9pdARuE7er/bfh2eJqdjxI8nSGH3x7Jeuj
	 dMn1yBgUSIalEOv+Dpube/75wVeP7L/J/FyCsmaO3lHX0H7CkFsPKkJYYRvdMCa4spVEU
	 SV4q7lzkGTh49BrTNdn2+dKiRExoiJmwOnJD9YhMUXlNO8ptYLAUtXi+CkYZlb2+X8Q+4
	 KSZboIpbi8Wbva93gIrd10TDjxmfhiemNyJrLGhACQRDJu6kSO9V1R1UF8fAXuvWXP3XS
	 TVdY5JgEvOv1F8RyuOptCvmPraYf/FdvT3rlV90NWW7cUw8KsIt+YMAUF0WAB4ziWtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1t1zVaBr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52AEB606A333;
	Mon, 21 Dec 2026 16:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1t1zVaBr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A77731F000D9;
	Mon, 21 Dec 2026 16:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869257;
	bh=q0FkcLyApRGZhLtHq1DjpvXRWZH6gh6Ilb+qmOEtaT8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1t1zVaBrmnp9S2etrdKJ6M9yfgZk6PN6Y02h/aWqorr4bhb9jJjYdDkbc9vhX02gt
	 jK1XiDF5qgtvmaGBN0xzEypJZuTb7Fjnd12Cuv1meMgw3otpPG1urG6IOif4gwDlQt
	 wGjj1J8JbkUhJDAm7sw4kRffJ9t9UD3MowM23C0c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 325/359] net: bgmac: rate limit RX error messages
Date: Mon, 21 Dec 2026 16:53:45 +0100
Message-ID: <20261221155113.578595679@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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



