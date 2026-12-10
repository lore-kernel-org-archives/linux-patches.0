Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917676;
	b=bVd2q//nXR/3AOqyUCaQ3a+OX04fqhfGGZc7yoauPCs3MbN1JyNCWxPfI7rHQWERSS/+
	 CtYU+zxfFPAiKGGd5q+jYjxul2hJhKfSF3BaYqyuseqF86HWpZr/hT75fzZoL4kACTTVv
	 x83taU3jhkHG/4UvgwZ4+zjuyIToxp2NxBgDSmoeaWBdgTG6bF8WEyg6Eot32QHlQvNJH
	 ih4jmPNcg2h0TgPn5mX+vKDHw3NAlNff9v9kbAVoNdjusfpVm9vhbb8i3GODOVJRxmixF
	 +kRZ/flOrYI/Phuw/HuDBdZXEow4pxzQrzM6Iu3lfNCJ/F2xhiAWkGcKS85JsD4pQZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917676;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vECyqIjYElo6Hh0bDyRUSm1wUmqdSxiwvUvAJLqtO9c=;
	b=QnV18NSrPZNuV1mZrn8+hkQu0xNxQwHKFS2JtnT1zzmuMFLXvM1rqc63QuGszFufB8Av
	 n+Ua2EVrpQa7SxvFHM8wjRLhuZLVUbzLf38LNOeEXW+AVHWzdGC0esY1WMburIK2Jjo98
	 mEl4cUubvmj1TsK9F4hEJ2E/mD4K9ZcWD/+RFbOsgbSaVALsANvoKTOi6iXRLUpUhHqIp
	 9JEkklZsv3i7Ikh05o+pq/LeDaehmhHIT4G34dQH6Wd8wkJ4Z9z9f2jrFlFdQkB59KBlT
	 T9yGVSpBPlFopjxlIC3qM6Jf+bx7/qjmDG9cogQDAb6LXt2qDa0HFwjPslbQqQvWXGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rxdfrJ4Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F69606A327;
	Thu, 10 Dec 2026 15:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rxdfrJ4Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73AD11F00936;
	Thu, 10 Dec 2026 15:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917676;
	bh=vECyqIjYElo6Hh0bDyRUSm1wUmqdSxiwvUvAJLqtO9c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rxdfrJ4ZL4GteVTXchTMjFG0EErZzy17KT1IIt8lr/VNfJaGzyF2vSuvvnwvtMVVQ
	 WdcwEmH4NGkEX22MYF+KgYnhTeG0El8wg6kz/XiozcbepGGRTm3GgPSjp4s6TFQTsN
	 GjBTyohJ+DW4jmYJ2Y/xt3IfodAy9USoRdDUaEGM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vishwaroop A <va@nvidia.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 275/443] spi: tegra210-quad: Unmap DMA buffers on transfer timeout
Date: Thu, 10 Dec 2026 14:37:58 +0100
Message-ID: <20261210134027.422384554@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Vishwaroop A <va@nvidia.com>

[ Upstream commit d04ad85dd8015713b0b2531b5b934fe67828d741 ]

tegra_qspi_start_dma_based_transfer() maps the client TX/RX buffers with
dma_map_single() via tegra_qspi_dma_map_xfer(). The matching unmap only
happens in handle_dma_based_xfer(), which runs from the interrupt bottom
half.

When wait_for_completion_timeout() expires and tegra_qspi_handle_timeout()
cannot establish that the hardware finished, it returns an error without
the bottom half ever having run. Both transfer paths then abort the
transfer with tegra_qspi_dma_stop(), reset the controller and clear
curr_xfer, but never unmap the buffers. Every genuine transfer timeout
therefore leaks the streaming DMA mappings for that chunk, which
gradually exhausts the IOVA space on systems with an IOMMU in front of
QSPI.

Unmap the transfer after stopping DMA on both timeout error paths. The
unmap is placed after tegra_qspi_dma_stop() so the DMA engine is
quiesced before the mappings go away.

The recovery paths that do reach handle_dma_based_xfer() unmap there
themselves. The preceding patch makes tegra_qspi_dma_unmap_xfer() a no-op
once the mapping is released, so this cleanup cannot unmap twice or run
against a chunk that was never mapped.

Fixes: 921fc1838fb0 ("spi: tegra210-quad: Add support for Tegra210 QSPI controller")
Cc: stable@vger.kernel.org # with "spi: tegra210-quad: Track DMA mapping state"
Signed-off-by: Vishwaroop A <va@nvidia.com>
Link: https://patch.msgid.link/20261026111412.3843954-4-va@nvidia.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-tegra210-quad.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/spi/spi-tegra210-quad.c b/drivers/spi/spi-tegra210-quad.c
index f13daca8d8d4c..04818832d9738 100644
--- a/drivers/spi/spi-tegra210-quad.c
+++ b/drivers/spi/spi-tegra210-quad.c
@@ -1162,6 +1162,7 @@ static int tegra_qspi_combined_seq_xfer(struct tegra_qspi *tqspi,
 					dma_ctl &= ~QSPI_DMA_EN;
 					tegra_qspi_writel(tqspi, dma_ctl,
 							  QSPI_DMA_CTL);
+					tegra_qspi_dma_unmap_xfer(tqspi, xfer);
 				}
 
 				/* Reset controller if timeout happens */
@@ -1270,6 +1271,8 @@ static int tegra_qspi_non_combined_seq_xfer(struct tegra_qspi *tqspi,
 				dmaengine_terminate_all(tqspi->tx_dma_chan);
 			if (tqspi->is_curr_dma_xfer && (tqspi->cur_direction & DATA_DIR_RX))
 				dmaengine_terminate_all(tqspi->rx_dma_chan);
+			if (tqspi->is_curr_dma_xfer)
+				tegra_qspi_dma_unmap_xfer(tqspi, xfer);
 			tegra_qspi_handle_error(tqspi);
 			ret = -EIO;
 			goto complete_xfer;
-- 
2.53.0



