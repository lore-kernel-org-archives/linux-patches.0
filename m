Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384473;
	b=rOXY00V8LhpRpBlwpYS/Dg2ulWmYAKDMZmKxFCRnjXEm2cY3OB4ebarvdM49FVQnMmJq
	 xuTUKl4GlT764jQ0p02yV4V6dqy5gm4b/aQCN8MQuUCrH/49CO5NmXaTGEssN6+Xr74pj
	 XSuJncQNHTiELOpzvCuRudY/dG1I/J1wPq1i6g0YVEOE8fJPl2vfSH2Y/48VBMwhCKTaS
	 ob+QCAVF1vxXcj/qjG3xP/HFJjgTaOerCe1Y2IyOhjUHUF1y4lArtgmPr8+3DGGJzJ5ER
	 9eKqExaQQCvUwh5O+jF+IwBcgtsK4MvWUjz90JGdeqsFaM7eHCcZJkZjZKwBjOB/L0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ieuswVJgvcToXHVD4pKUU+IcsbzKKS2Z//8j/WE67vs=;
	b=ZVAvPgD1TlDG5s4Um8vR+G9D4Nqrq7a9v6MmDpxxWmfsM51x3Lmtj8ZNVvMrvcfLBt/F
	 N10Ga/YJpl+Jvlyx41GoD787YBmpZBb3yC0vgm3k1UGcfw3H/TJdJhaznfF49Yjgw5bYf
	 Hw3CXnEbb2MWltOMwwlvClsrQrXY0HZMg7Tt16rJmA+NxNrblPRFntJ0dyPpIVpZnpLo0
	 R0G0kwA/HbfUl+2pFH3sQaALGyMGCgEWj4T+fguRfZbs7JxnkKPezqEKACruQpjNtZDjM
	 oYPaWLOy/IP1ys6EaRn6BgShPx1UVnB7gF0i+Fv6d96mx3ZQY3Dktn+ph0+tVxzW9Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bh0zRykV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1E59606A339;
	Fri,  4 Dec 2026 11:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bh0zRykV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6942A1F000CE;
	Fri,  4 Dec 2026 11:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384472;
	bh=ieuswVJgvcToXHVD4pKUU+IcsbzKKS2Z//8j/WE67vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bh0zRykVNAasFNAF2Ms2BOdtWjkoJ+HDzrw+3KrvhWLr8j4zPyqXBJEZIhULDyPce
	 kHVbltA4/aPFNtKAL+uiP0X9MMRoktrgSfu84ZEbZVeFCCw7FPZDBaaywM8WEt4Eh/
	 g8EUndD650B+WLS5/vSVxXaKAle/pgJSHLJSemrQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Frederic Konrad <fkonrad@amd.com>,
	Srikanth Boyapally <srikanth.boyapally@amd.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0166/1167] spi: cadence-quadspi: Fix race between DMA completion and transfer start
Date: Fri,  4 Dec 2026 18:53:13 +0900
Message-ID: <20261204100706.402418827@linuxfoundation.org>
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

From: Frederic Konrad <fkonrad@amd.com>

[ Upstream commit 059518f775baecc9803fc97787bd0b17558f8047 ]

In cqspi_versal_indirect_read_dma(), the DMA transfer is started by
writing CQSPI_REG_INDIRECTRD_START_MASK to the indirect read control
register. Under certain timing conditions, the DMA completion interrupt
may be triggered and complete the transfer before the completion
structure is reinitialized.

This creates a race where the completion event is lost, causing
wait_for_completion_timeout() to time out even though the transfer has
already completed, resulting in errors such as:

  spi-nor spi0.0: CS0: operation failed with -110

Fix this by reinitializing the completion structure before starting the
DMA transfer, ensuring that any completion event generated after the
transfer begins is correctly observed.

Fixes: 1a6f854f7daa ("spi: cadence-quadspi: Add Xilinx Versal external DMA support")
Signed-off-by: Frederic Konrad <fkonrad@amd.com>
Signed-off-by: Srikanth Boyapally <srikanth.boyapally@amd.com>
Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Link: https://patch.msgid.link/20261104071958.2405117-1-radhey.shyam.pandey@amd.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-cadence-quadspi.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/spi/spi-cadence-quadspi.c b/drivers/spi/spi-cadence-quadspi.c
index 33090e69ec215..b8d810e95945a 100644
--- a/drivers/spi/spi-cadence-quadspi.c
+++ b/drivers/spi/spi-cadence-quadspi.c
@@ -895,11 +895,11 @@ static int cqspi_versal_indirect_read_dma(struct cqspi_flash_pdata *f_pdata,
 	writel(CQSPI_REG_VERSAL_DMA_DST_CTRL_VAL,
 	       reg_base + CQSPI_REG_VERSAL_DMA_DST_CTRL);
 
+	reinit_completion(&cqspi->transfer_complete);
+
 	writel(CQSPI_REG_INDIRECTRD_START_MASK,
 	       reg_base + CQSPI_REG_INDIRECTRD);
 
-	reinit_completion(&cqspi->transfer_complete);
-
 	if (!wait_for_completion_timeout(&cqspi->transfer_complete,
 					 msecs_to_jiffies(max_t(size_t, bytes_to_dma, 500)))) {
 		ret = -ETIMEDOUT;
-- 
2.53.0



