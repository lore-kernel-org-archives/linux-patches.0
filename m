Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442252;
	b=cDOyf/FAnfMhtWZTYoWjWlJ+DOkPCPXNGRePCAnjGdfmy/trCxxzG1BZHrv/zNj7SgT7
	 HsJ6n3NAz+B7jCKtAsWic2HfvWTlff2n3k9GHZI7088myAeqt9H4ijw5mFgM1CCc2SXoz
	 oXFCKzwOgZXk46NwAfpshDrVS7X5h7PdueyOPKNAA4+F0LzHjpkRLTDFVM81JyVDQBPkn
	 yseDMHeWvHXypxS6G7dBT5CTzg1r09QC7xqL2CE1LEYGkM+2BwutKshxkDKQUnDFppBWZ
	 VuCBed4dEoT1I2U2TM/I5vGPb1cyazDw06GyZxbmGWdOqWtzafw1TUV2a1ncJsfX5sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0hhTg8MrTWNbI44cp7k9v9pHD3KbCOIto6dgK0ZXU+c=;
	b=D/0cfgmSIZDJz1N+dgx/YErBY54boRgNFwaKDs1eUFl04KjX+k8DOEWVMZCXPGA8yQ5D
	 r/K2qjccMCTUySsW9J5cOytFuq04DRFZwA4D3hZ5ZBBmKXowokX9vhplZjRDdJk3/TX1B
	 dfkD9TADruiK3Yoiyuoj+NdFqfJKE+QfTU1yl2Wft1aDNEctQAijmxCLA9rptkPdQ9wAL
	 Yn/SboMkvdnYNn/ULERLPtCGbR2u1QLMihy59ww1A+TIIWi4nCqSUyH/hzvKtCxyVbJbd
	 hy3+xIEu6O0LBvSMApe1TuROIB1LvCTLOa6vP7rZXEr1MbwZdF+6anScS+e/yJR497A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fxg7wdjd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE847606A31D;
	Wed, 16 Dec 2026 17:30:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fxg7wdjd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBE371F00936;
	Wed, 16 Dec 2026 17:30:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442251;
	bh=0hhTg8MrTWNbI44cp7k9v9pHD3KbCOIto6dgK0ZXU+c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fxg7wdjdpF4rUK/5BwOVM31p0IK6JLIwFEdBAnZeYCyv/hE5eNZhJaXYKec8MTTdL
	 o3zK8mm+wH69hr/srt6HxXfeNGVGkOhYa8wol+W3pEBaJW49dkdGoV7AfhbmsieM1x
	 5D26LE0ggUm/+19+gMzyv4k6kriZySYnv+dO+jGg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Samarth Narang <samarth.colleges@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 676/747] mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped
Date: Wed, 16 Dec 2026 15:52:26 +0100
Message-ID: <20261216145323.589886848@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Samarth Narang <samarth.colleges@gmail.com>

commit 702e559583c042e660ca161ed6ce4fc7b668e826 upstream.

When sh_mmcif_end_cmd() is woken by a data error interrupt or a DMA
timeout, the DMA descriptor may still be active. However, the function
unmaps data->sg before clearing BUF_ACC_DMAREN/DMAWEN and calling
dmaengine_terminate_sync(), potentially releasing the mapping while the
controller is still accessing it.

Since data errors can be triggered by the card, a faulty or malicious
card may cause DMA accesses to continue after unmapping, potentially
affecting reused IOVA or SWIOTLB mappings or causing premature cache
maintenance on non-coherent systems.

Move the unmap after DMA termination so that the mapping remains valid
until the transfer has either completed normally or been terminated
synchronously.

Fixes: eae309836509 ("mmc: sh_mmcif: Terminate DMA transactions when detecting timeout or error")
Cc: stable@vger.kernel.org
Signed-off-by: Samarth Narang <samarth.colleges@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/sh_mmcif.c |   23 ++++++++++++++---------
 1 file changed, 14 insertions(+), 9 deletions(-)

--- a/drivers/mmc/host/sh_mmcif.c
+++ b/drivers/mmc/host/sh_mmcif.c
@@ -1173,15 +1173,6 @@ static bool sh_mmcif_end_cmd(struct sh_m
 	time = wait_for_completion_interruptible_timeout(&host->dma_complete,
 							 host->timeout);
 
-	if (data->flags & MMC_DATA_READ)
-		dma_unmap_sg(host->chan_rx->device->dev,
-			     data->sg, data->sg_len,
-			     DMA_FROM_DEVICE);
-	else
-		dma_unmap_sg(host->chan_tx->device->dev,
-			     data->sg, data->sg_len,
-			     DMA_TO_DEVICE);
-
 	if (host->sd_error) {
 		dev_err(host->mmc->parent,
 			"Error IRQ while waiting for DMA completion!\n");
@@ -1208,6 +1199,20 @@ static bool sh_mmcif_end_cmd(struct sh_m
 			dmaengine_terminate_sync(host->chan_tx);
 	}
 
+	/*
+	 * An error IRQ or a timeout wakes us up while the DMA transfer may
+	 * still be running: only unmap once it has completed or been
+	 * terminated above.
+	 */
+	if (data->flags & MMC_DATA_READ)
+		dma_unmap_sg(host->chan_rx->device->dev,
+			     data->sg, data->sg_len,
+			     DMA_FROM_DEVICE);
+	else
+		dma_unmap_sg(host->chan_tx->device->dev,
+			     data->sg, data->sg_len,
+			     DMA_TO_DEVICE);
+
 	return false;
 }
 


