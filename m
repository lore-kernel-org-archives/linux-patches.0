Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445555;
	b=tsDuD9QmdM0QRkM2AwGZ6HFo83LjF5kyJoFMz5JHt3ODk29bLZpwY38kB+bZWSohkdf/
	 dQl4lIDEJg4P0x0lHxYhKdKOOYKEBzTaq3Xby1o4Z+blInojeNHYs808tFhswQq2OeQOA
	 J6p3DRRmOzBGM7zisHojwnLuUVlvnmti+w5vHWg8w+29hIXPPEMik3DbY9790wRwF7Y82
	 97nEVBfXZ4yVgLuA52/4Ocv7ijpQLGH7XymYdecqKsKZTiskhRCwHVIdxfzQnWn68IchI
	 Gox/6udKtWNQS3iEQt3q/D/zwCb1Zagmm4kiHi4ugy1it/j0T/iMiScpV40EQjg8GBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445555;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XSfaFxFWkhB47A5D/q9PUezPQHWH8ND5BOIXGnvnzKU=;
	b=PPKlEIoH2Ndxt2FPoteWzDLsjH3M/D1i8mhObyx6Yf6tzZtcBTD09jO088rZ7RZMd7gx
	 uUgtA65OlVmqQCaVhw+ssbkCo8YOq7lpCF1hY78kr+Uw7K88ukD3i1csAMx5odglKpJg1
	 xd4Qg9yDLlqwEqW+10adH9GHGcJN9ygLsmGRK1A8nAd1DfWnPrrW+bJNkGoqhpEU+YWVQ
	 X2Nk2m18K0g3+rz/kug26mw96kQx3J27w9TBQ4zu/UZxPwHL9i3DGs3VEiS/HNrkjI82/
	 gPwXrXV4lqJwVwoOWIyQJrkBZ6XWTe57NFxtKRAws39RaqDOTv0flI5aTsb3InanJqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="RuBTYVG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025D6606A31D;
	Wed, 16 Dec 2026 18:25:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RuBTYVG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD941F00936;
	Wed, 16 Dec 2026 18:25:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445554;
	bh=XSfaFxFWkhB47A5D/q9PUezPQHWH8ND5BOIXGnvnzKU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RuBTYVG/v8WszemRyJ9aLRe1NaFLKJwsgeslQCAIFlGlnIj06VT4lLKbj91tk+pDw
	 5yWyES9Kpe9wVTL/GnABZux2E079C+f5QSFLRLTIGXPyzyHmsG1MpoIFImI5iymsm0
	 BCqMWd3BPnDKKjpWcDNoYFt0BjkdmITmhN4cAe5A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Samarth Narang <samarth.colleges@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 503/540] mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped
Date: Wed, 16 Dec 2026 15:52:40 +0100
Message-ID: <20261216145300.116938582@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
@@ -1136,15 +1136,6 @@ static bool sh_mmcif_end_cmd(struct sh_m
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
@@ -1171,6 +1162,20 @@ static bool sh_mmcif_end_cmd(struct sh_m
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
 


