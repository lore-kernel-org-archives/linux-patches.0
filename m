Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869259;
	b=UlxsZ+DbqJ6Gem7fNMN8UcGXqbGDA+pkU3ryDTF/1o0JwAccROxsSlJgGkO4WRgb/290
	 aSPIGEfN8BQw1jyQxgPeleFILxDEQSl2BkChDDD7CLEMbuKcOpi/JmkKDmCORxh3HvjvW
	 Pjd99xBXNDVb05lMmCM7k7fQAm7VTtjYOZx5mmfg528OLCjPwatgSQgzsyjcPBxsz8bKf
	 YNeZ7pXyI8OzKvFL4fcq1W+bClYMGNJSZdTNO0u60ajaHzQ4o0d8rLEurBF/0vr32/McM
	 Ortdt5a2Xx6ZolShmSBCi6jS865eqA7tBYlNOJ02MPjU845V7GmUpGhIQyRBmfH3+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2slRaR5vLJVdrrP9OK83UdiwAGnTYQmcLNTnfjE8D8s=;
	b=Z5GQJYTQBUk1nBCvR3b7cJcCWhRT++64L8/OncrrihiK9oOTTqRhs4bMdkA3GNwFXCoR
	 T7P41jl5tTWUVax3nPATe0o17k0x7eSy9/eVZ5PB+IEXN82AmZbeuHhpjVAp+Hr7BRcwh
	 zoM/i8VWkqZLYEONHys0Zj1Z+g6xeWtiXHFCdUdmXeh51m+6NyiUgUk7g8+X8t7a+i0u9
	 6kBu7BRWrvxq8rQYWTspdLbI3sCKn/CltrztDfagtzQjImBnMhqXHHPWRZxgeIS57YfFY
	 h1CyCcx2/ufWWDUM2sOxvJ/iXefg+jqijbP0rMmgeXyu9CuKEPDEoegL1Y+M/uhIAyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNBmJ21S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C32CE606A31A;
	Mon, 21 Dec 2026 16:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CNBmJ21S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FAD11F000D9;
	Mon, 21 Dec 2026 16:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869259;
	bh=2slRaR5vLJVdrrP9OK83UdiwAGnTYQmcLNTnfjE8D8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CNBmJ21SZcfUwsuYMmCtHY89IBqxzLf00m4dVomulJO5z03NtziMmKxDL0zfUH934
	 a4yvZfFIf82cSJOC6sIOPrXYksJfEUcD9q0nHEfaAT6yjt4AauYZPjOsXddh5q8pdo
	 lM9w/YvIMLFvSJhJrNTfsX51cT9Ovgg+2q9wHegM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 326/359] net: bgmac: fix RX frame length check
Date: Mon, 21 Dec 2026 16:53:46 +0100
Message-ID: <20261221155113.603335553@linuxfoundation.org>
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

[ Upstream commit c4d02c5edb1218ccb97c886b0ba2034689c677dc ]

While reviewing commit 77dac783f113
("net: bgmac: rate limit RX error messages"), Florian spotted that the RX
length sanity check compares the length reported in the RX header against
BGMAC_RX_ALLOC_SIZE. That is the size of the whole fragment, including the
space reserved for struct skb_shared_info. The data area handed to the
hardware is only BGMAC_RX_BUF_SIZE bytes, and the frame starts
BGMAC_RX_FRAME_OFFSET bytes into it, so at most BGMAC_RX_MAX_FRAME_SIZE
bytes of a frame fit in one RX buffer.

A corrupted length between those two limits passes the check, and the
following skb_put() runs past the skb tailroom and calls
skb_over_panic() instead of dropping the frame.

The check has no lower bound either. A length below ETH_FCS_LEN wraps
when the FCS is subtracted, so skb_put() asks for almost 64 KiB and hits
the same skb_over_panic(). A length that leaves less than an Ethernet
header makes eth_type_trans() parse bytes the hardware never wrote.

Reject lengths below ETH_HLEN + ETH_FCS_LEN or above
BGMAC_RX_MAX_FRAME_SIZE, and print the bad length.

Only compile tested. Not tested on hardware.

Fixes: 6a6c708469c9 ("bgmac: add check for oversized packets")
Signed-off-by: Rosen Penev <rosenp@gmail.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20261029173122.29636-1-rosenp@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bgmac.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bgmac.c b/drivers/net/ethernet/broadcom/bgmac.c
index 9ef7307edd41e..613b331d28401 100644
--- a/drivers/net/ethernet/broadcom/bgmac.c
+++ b/drivers/net/ethernet/broadcom/bgmac.c
@@ -460,10 +460,11 @@ static int bgmac_dma_rx_read(struct bgmac *bgmac, struct bgmac_dma_ring *ring,
 				break;
 			}
 
-			if (len > BGMAC_RX_ALLOC_SIZE) {
+			if (len < ETH_HLEN + ETH_FCS_LEN ||
+			    len > BGMAC_RX_MAX_FRAME_SIZE) {
 				if (net_ratelimit())
-					netdev_err(bgmac->net_dev, "Found oversized packet at slot %d, DMA issue!\n",
-						   ring->start);
+					netdev_err(bgmac->net_dev, "Found packet with invalid length %u at slot %d, DMA issue!\n",
+						   len, ring->start);
 				put_page(virt_to_head_page(buf));
 				bgmac->net_dev->stats.rx_length_errors++;
 				bgmac->net_dev->stats.rx_errors++;
-- 
2.53.0



