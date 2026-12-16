Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436068;
	b=yRgKTVR39dHYrel3dp24WlFClvizm2znzOzTWX7YT2B5TsU/hV7wccxaEj9+Ff8PWSkL
	 I+FAQffPPEwesH4jDlyl+iWb+pYxjJ158q6iPf2AlLyzlEVtpQ6iQO7Wn1glV3N7HqNlg
	 +jVNV5vgf231vlmLpxCY9SZAgjMuauWbB+zOrtI3xcsGn02WDp6GPnUxMbGa5pQPgpVEj
	 l3pktzWzq4zJ0u6TfrduRnH9aWILz+QThgB3NAHoE7xDB9bxvpwq1MV/81m6kcD/dX55M
	 e9PawwdtzA+LjimEpTPjsLnxJEIACRuiu6p40DW7SbKilLZ0w5ClVCpzxq97iGT/xww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436068;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I828sjHDK1Y8f9KwP7QuLX52dUWzLAY88HbZ2cNbihA=;
	b=vqk5ioLPoHrbTuVym4fKSUzOLHdRevbmk7bh2rZJmUVO+Xpg0qycogyF1iiaVz2bNBkJ
	 scH/fAM6cZFAmF/6SQTrJkUkX6W4buJCnaNPjMBiktcYNfujsqk8TgeJqQ5V9iQNHYYKl
	 WRC6ZhQDWb4HqAAyCiQSUuzE26XLrGlE6Ee9ZP8rcrA58XHwsQgl6rcB5nUHDqtQgl9Ei
	 VlwUcdV0fLXGOmzY73mhCHGQxNcshy1VVRzJabD/MlmCLtyH56SmplJN5YpopgQ/h8xJk
	 5RdrdxDNActfpWiZv+PNURfFZaI1ZT9bdq/+AZmciMTgpA2cfy8prJJO8EeJngWnJ9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n6vZWMlb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5FA606A32E;
	Wed, 16 Dec 2026 15:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n6vZWMlb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78A4A1F01567;
	Wed, 16 Dec 2026 15:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436068;
	bh=I828sjHDK1Y8f9KwP7QuLX52dUWzLAY88HbZ2cNbihA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n6vZWMlbIlF+7hEgtHLDgto/2aJZZjL6TEfkN5gPcx4C+8HfxTWPiycB/pOwmnF2l
	 0jPIXpFK/xEPQSzPlkuRaNaWmNN5yuhGrSlWjowpkfkioYk0vf+1Qi3e7BdsNqsfKB
	 OYQ9XmJ3PJPT8eosZaLLyJPBwe6+XpXE3rP4lMr4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Samarth Narang <samarth.colleges@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0924/1124] mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped
Date: Wed, 16 Dec 2026 15:51:05 +0100
Message-ID: <20261216145405.940559986@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -1157,15 +1157,6 @@ static bool sh_mmcif_end_cmd(struct sh_m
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
@@ -1194,6 +1185,20 @@ static bool sh_mmcif_end_cmd(struct sh_m
 		data->bytes_xfered = data->blksz * data->blocks;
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
 


