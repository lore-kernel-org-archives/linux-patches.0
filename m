Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870047;
	b=B/3lI5L2EGZsv6FlvFZPzh397VOZJlUc+TU5wL9RXRlRYOm1TR4DMsfJhz1q++ChJUqC
	 VM3o+thkwzylR2kI/LEY5H2bYxnnsVv9i2B893GZEZY/P8CkR27CWxQgtY1bIyYmqjw7h
	 MkH+tZ4mTgfSzARpY5ybarOovkJgesn3l5vWEIHggqdNhBbRgSWrLn0bnFE8lygRlT/eZ
	 6bAkEZ9ZHn6E4M5RVD32URBRQJo8oFuqppSB+FtQT53EyyI6oSaaShrFcT6cilWRLVSsf
	 iJuQenYX90ateuWSWYwOlcvvyW6Sk98J0hKO2d5hNFP3K2aIJcpLa5CbGowA+GBrscQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870047;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KM1wdI9cVEqs96tMP0Te/9H6t/T5uvF0OX7tjxWw+eI=;
	b=j0vUiNOl0XeHtXT6v2nsgnJQZnnCcLWk37kTvsRlDQYLq7c3UfC+siA2pQNAgCe1e3S3
	 PmfCSO+cv293x2dYUHltLuSyyX81E9kHXDbZG+V4Bpkx4VVBFuB4LBVhwvT9hcT4KJ88t
	 a4EqtfhIPADDgGZ3LgvZTH/UZe+OPEx5Dil72xBPBG6LITn+egAXe3Ab1tqtkjtgmttdA
	 noHWomeGtF/H5m/omjjGJi8BvQ7venqAUt/TFVxNiSWdhFpkcRZAHMps6aTVqqyPvi2DD
	 EOTlcp/m3RleDRXb2GPo/y8v63GF1t5nNuYpeSkpKraKhTnUwKz51Ab/OGhW+witHIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gwXL8Vpu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 772C0606A31A;
	Mon, 21 Dec 2026 16:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gwXL8Vpu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83BC1F000D9;
	Mon, 21 Dec 2026 16:20:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870047;
	bh=KM1wdI9cVEqs96tMP0Te/9H6t/T5uvF0OX7tjxWw+eI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gwXL8VpuxfBM7DC9vTOzGnCNh0mG7m5ziz+8rjJkJnL8ah3VhhEtB4ttHqEOoB3/f
	 No708ugXNkmtIfIYaocINKpnNCdSB8ET1mOPyKhd2FmdzY3TbtPZERKUeYY7qXF77C
	 uPezhq6kHPjS/KWHOqh4GheySrLqdfvqSbF/Z0Co=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rosen Penev <rosenp@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 281/336] net: bgmac: fix RX frame length check
Date: Mon, 21 Dec 2026 16:53:42 +0100
Message-ID: <20261221155109.910752826@linuxfoundation.org>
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



