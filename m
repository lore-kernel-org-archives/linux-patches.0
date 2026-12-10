Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914836;
	b=BpJPU6shQRWoGbBEbuxHS4/fBSpPflPFcM3DsDGRdIU2tr3H/pkNGDmDZPP2dfnDwhl8
	 AU+v3/PZW8NPVGuqdhA/MWfg3CIxcGDKouWjtOwy7OJTkNaZahyob6nU+Z3nxQNDuGsU3
	 PSEpaWRsxadSjkZ7Fjb0AuC3hoMK35hrsW3xiJJasymkxKgipXWfsNbhUzIeKEAR5dvoC
	 qksp/oXnylT+NE4paLbYT8p2eqXzgxtOnUZfKEu4gP1gbZcJvmfnH7NVOEfvpQ90eCXpZ
	 bQVjzq/WPnUAdnUI64nSgCunXggVYe751O1U5xetkbUPN0j1nLRR4PeG/7E8/neQKxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EJXOWeWHjFJOIUPUO0XX0Ar1C4UAslru5/+HM8l7JGI=;
	b=e7zRUEKw6gX7zTPMJQhQCTDUNUFd1aEB6oJ4Myr1Ow17hNeVoTayQJ52/5eTPUi57nnC
	 jTYaTjmpnZEkAXkwYr9wmbi8bpkUbX7NJsGfC9aKTl1gku0+TraPeLf2lrZZ+onzizDRg
	 lIGcEyrHZcXP0zIl4BeOdqQfiBdWnvRgRmTyasomRnkDEF6frne8xVvpxGe/MWh8mitL+
	 vnoaDMokJwyX28WSennx62/6EGtslT0A9PjqSGhMNlK+xI4wrcdbmws9uvuEVGrWyJELE
	 vAqTroGs2lhj2Qhmi/vBG08eGJudkvCoTTYVm0UJfiOLn+zxiZ2udkCulfX0dRuaZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jWBgO35e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DABCA606A689;
	Thu, 10 Dec 2026 15:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jWBgO35e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 379F51F00A10;
	Thu, 10 Dec 2026 15:00:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914836;
	bh=EJXOWeWHjFJOIUPUO0XX0Ar1C4UAslru5/+HM8l7JGI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jWBgO35evF1zBG7al62cQKhtBnvM5Dc0x5Hn+w1R6nmLBlq9o0NVaABALljqlt2T6
	 XHPimnOo5IfQJ/wgd7lJDoY/cd3SbF0EfgZB+mM/nW+YLfPhQc4kg3ZyWZ+iE17T9A
	 O/kolBp9gvXud6FzsaJBo4GZuUz8dukoYbubALcY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vishwaroop A <va@nvidia.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 409/592] spi: tegra210-quad: Unmap DMA buffers on transfer timeout
Date: Thu, 10 Dec 2026 14:38:00 +0100
Message-ID: <20261210134042.658492933@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Adapted timeout cleanup to drain the threaded IRQ before stopping DMA inline and keep it disabled until curr_xfer is cleared. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-tegra210-quad.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/spi/spi-tegra210-quad.c b/drivers/spi/spi-tegra210-quad.c
index ca91a69ea059e..7bbb2abf994a1 100644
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



