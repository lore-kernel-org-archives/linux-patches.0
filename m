Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439674;
	b=aRyplUE07cUU9FABhNSpt+7cbXhq6MPFhJcY7NPp17dNvudX8EsS/+eo1M5UCEW1c0DI
	 3mzauFHGHxZZwfCtYH/ggRfxWFAot/NjLK0ERBerJspswRpXyEQsAEKG6FXIym7W5EeTw
	 bh0TwgUb6UWyJTijy1nwpRMC/pSMBWBgoYDF3SML4IlX3dWc3IOVltcIUPQ6S69ba5NFk
	 M08Zq9Z+fU0XAYVZ971WBLqglZJNybVmsjIqpzbb7XO729+j61EoHtmvFSvDqU/kf8ZRa
	 Pv8kwku1tsddmwARe0cYbtkEtPJ9lnlKr7KWqL4Z3PMYutbnt6GTPtSRRj/fpa5G5uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W3fU3fkGSWXO3w15Ul8zFwnHCZdJROmHocefQyJky2o=;
	b=vmPVdtbdpzJRxjwEqjY7VW4recnZSS3rdUpQ6B98WGuEclNDEgx0b69MAeBEnFlPffwB
	 kl0l2apoWtYsbHJBs4psS4IR5FVWV8l2HOeWoAajT9LNE+KEAx1vThp1JEuuDFHktmB2u
	 kdfWl03Pi/nXPCTizqPCFkdEP4AgteBHL9fL98LH4z9ZldSEuqI2zVUcmgIsCeIr8+vfI
	 ONvMR1A7SB+5NLr9vV9KUgKneZCJXTCMV2tE27g1mN3ENXwXhA4jjEc/0jUYCiOfWc5vW
	 yWxQ4cyaPX2EmhQVGjz/HVEd5LKmIxLW/7TqQy6l2bXcw/qofnJxEC9bZLf/bXQp40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CWjI2W29;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 029C2606A31D;
	Wed, 16 Dec 2026 16:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CWjI2W29
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 559621F00936;
	Wed, 16 Dec 2026 16:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439673;
	bh=W3fU3fkGSWXO3w15Ul8zFwnHCZdJROmHocefQyJky2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CWjI2W29tq9qInzFnhRdk2wy1vlA8v67xdBZAHHRv3F0WthuWQ5TzcDeD7iVod7/1
	 eIMpTp1WqOQuhGyYNCEBVGrxf0hetVHf8LYr7FwqukD867Amx9ZHIIcUJST/hPuLkY
	 kCv7246h4DuHVk4tqOO3Xs73jLoXfB4ZNCTHTt8o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Samarth Narang <samarth.colleges@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.18 781/986] mmc: sh_mmcif: unmap DMA buffers only after the transfer has stopped
Date: Wed, 16 Dec 2026 15:50:40 +0100
Message-ID: <20261216145347.637831745@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1158,15 +1158,6 @@ static bool sh_mmcif_end_cmd(struct sh_m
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
@@ -1195,6 +1186,20 @@ static bool sh_mmcif_end_cmd(struct sh_m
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
 


