Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916302;
	b=KWIxSa5WP+CQWFl1mSUNg1jNa5i6BOQ2OQZtHFFYDfxOJ41Ogaf2D+3/E/lX8kgWcCDJ
	 4p36svK86+o/izUZmE6AaJWG3UYq9rfVZRj5/l59QTQfaXxg2qYPuY8WF9kI5oMc6Dw6M
	 K6pWCplNGKtBeIiZ/VlVjXHL90aFa9NChcbQxtWz4n5AjS05dwd++GV3iZom0G2e+RRLq
	 eydk42QAZ4g5NCNL4wnnbTnBeuI30ZLdITZwMrrxhdatj9epCIHk+jYIC6BAe3eKLMLVU
	 bS+7MLj+JbjkOZ7SA5XpjY2RNRHuuUJas/7Q81KRyMmCb/mmMgitpJc9XGxznoN7Qgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZR9lGLTuwq2fJU+oR7kMI6gSWjVz9N3aD1tASvpaOrg=;
	b=Zh8udMRx4P32vSqi2Rk8mOJV/zL3K2Nev+ORtWcnerNIa3IJCEnDKAjAJTWN1APnpgNu
	 eX+PQab1BvEuyvW/e/tL5ST8HpDUsbKQ5PVjANQxfegMfKeOmtWey/OBbWh/PwVO8kVtw
	 zN4flcPKMgT79jV3Kuq29P1HhuF776mI/1z2fcgmEZMzSmAJVZBqQgOEiXKUvtbHHA/SL
	 mr5OjSiQ5nXy+Gl2Gov7OZNgkY2zjARO+ZQ4qxR0Gx7297tveEug32vhbkjAkzJRL4Gng
	 i99cbCHnP0TmDrRc3QAyuYMcaCIxQrkKB6EAz9jQhxK1N2kjIqX7XgecHZE7wdrxpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nEMFk7Qc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27BFF606A31D;
	Thu, 10 Dec 2026 15:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nEMFk7Qc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3669D1F00A14;
	Thu, 10 Dec 2026 15:25:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916301;
	bh=ZR9lGLTuwq2fJU+oR7kMI6gSWjVz9N3aD1tASvpaOrg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nEMFk7QczOnTcZv+/SM/A9jmpqRI7YTgQG9W+yC675zgq2Ep6fujT/XSHfMW53l1j
	 h0jKvx75ilU/3DZoQF7uLpFtGmQdIneS/D4C0j8TOtTwqsledyxYyunPxlPNtW+aRX
	 mIpzkHAQRje5H2rHF7Ol9b8OcfyhdZeu4pOh8k0g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vishwaroop A <va@nvidia.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 329/502] spi: tegra210-quad: Unmap DMA buffers on transfer timeout
Date: Thu, 10 Dec 2026 14:37:57 +0100
Message-ID: <20261210134031.901005830@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Replaced tegra_qspi_dma_stop() calls with inline DMA shutdown while the threaded IRQ is disabled. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-tegra210-quad.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/spi/spi-tegra210-quad.c b/drivers/spi/spi-tegra210-quad.c
index 75841e0dc20a3..51a7f400efbfc 100644
--- a/drivers/spi/spi-tegra210-quad.c
+++ b/drivers/spi/spi-tegra210-quad.c
@@ -1143,6 +1143,9 @@ static int tegra_qspi_combined_seq_xfer(struct tegra_qspi *tqspi,
 			if (WARN_ON_ONCE(ret == 0)) {
 				dev_err_ratelimited(tqspi->dev,
 						    "QSPI Transfer failed with timeout\n");
+
+				/* The IRQ thread can unmap and start another chunk. */
+				disable_irq(tqspi->irq);
 				if (tqspi->is_curr_dma_xfer &&
 				    (tqspi->cur_direction & DATA_DIR_TX))
 					dmaengine_terminate_all
@@ -1169,6 +1172,7 @@ static int tegra_qspi_combined_seq_xfer(struct tegra_qspi *tqspi,
 					dma_ctl &= ~QSPI_DMA_EN;
 					tegra_qspi_writel(tqspi, dma_ctl,
 							  QSPI_DMA_CTL);
+					tegra_qspi_dma_unmap_xfer(tqspi, xfer);
 				}
 
 				/* Reset controller if timeout happens */
@@ -1177,6 +1181,8 @@ static int tegra_qspi_combined_seq_xfer(struct tegra_qspi *tqspi,
 						      "device reset failed\n");
 					tegra_qspi_mask_clear_irq(tqspi);
 				}
+				tqspi->curr_xfer = NULL;
+				enable_irq(tqspi->irq);
 				ret = -EIO;
 				goto exit;
 			}
@@ -1275,11 +1281,18 @@ static int tegra_qspi_non_combined_seq_xfer(struct tegra_qspi *tqspi,
 						  QSPI_DMA_TIMEOUT);
 		if (WARN_ON(ret == 0)) {
 			dev_err(tqspi->dev, "transfer timeout\n");
+
+			/* The IRQ thread can unmap and start another chunk. */
+			disable_irq(tqspi->irq);
 			if (tqspi->is_curr_dma_xfer && (tqspi->cur_direction & DATA_DIR_TX))
 				dmaengine_terminate_all(tqspi->tx_dma_chan);
 			if (tqspi->is_curr_dma_xfer && (tqspi->cur_direction & DATA_DIR_RX))
 				dmaengine_terminate_all(tqspi->rx_dma_chan);
 			tegra_qspi_handle_error(tqspi);
+			if (tqspi->is_curr_dma_xfer)
+				tegra_qspi_dma_unmap_xfer(tqspi, xfer);
+			tqspi->curr_xfer = NULL;
+			enable_irq(tqspi->irq);
 			ret = -EIO;
 			goto complete_xfer;
 		}
-- 
2.53.0



