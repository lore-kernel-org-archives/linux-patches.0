Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436131;
	b=g5MZGHx6iK3fF4IekabwRr/th5w+/jI+JKYnge3yuqhn7WfLrWQ1Ej7ZxawJwcslmCSY
	 nXSgKnQsxGU+pI7k2iy6Kh/Ogvu/qAX+vdEOzE8v0IL2As8QbVkQGpJSA/EpBaOBzoYls
	 dTrmmR5T1llKS1J2xcuRUu+vteVR7gs9oXne6zwBXeGyhz0eiklOp/wuv10qQxRPQc3/s
	 oO2D6iJNC/4lZIC8gy/nX5uEmYk5Q0/tr4Ra/hBw77wqWZhUSsK9NmnUMFcVxxOJJrq2w
	 zSvitvhuXykVcxRB8N5FnJKECovLynHtgovCn+PF/zuKZMrwKkR5Caelo9PO4cucM6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8dS2qDXnvkpOzQwVMan1eWr+2jK1uoPWARVodRzXv0=;
	b=G78/7kvq5z0vyq7ldCXMNhPespQo3EV4WCiGrWyJfn8m9y+2xqsgNJNboyVxdjMBtmRM
	 ePQnL/CmQfvHUfeVKyH+Vqxi+DOKfypLGCc3rx/HPJnOnDxXYDYTNktFF6AOdVtdnou5i
	 2BMVPXEMoSk5T9rwWUVmEhg9Dyz4aY2hlr7jF8zu6chf3pAXB8WZsTQKfflIoGO7CSlFL
	 xaFHkTHA04Rmn02M375ZeWqmn9GHqRm1RoUIhO8cPBGp+rV/RTC/3orJ7l+zRBFyiLcDr
	 rLzFAZAx4he0KGzrRnvo0In/elkrnV+I5AtLhVH/2ZoBBjfJbyZR7qLy7paSUpmuibw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1W4vyuwI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85C07606A338;
	Wed, 16 Dec 2026 15:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1W4vyuwI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0B1D1F01570;
	Wed, 16 Dec 2026 15:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436131;
	bh=D8dS2qDXnvkpOzQwVMan1eWr+2jK1uoPWARVodRzXv0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1W4vyuwIXn0WjeUTvOJhRLdCsFxLMGeSVesfZcEOHptrLlknn138ShTraz7BCH1d2
	 zBogGHb4+Yq15wQaqCdlfroY3m61Ks5sJ9gws8lv6NpB1lzieeC9zVNka2GmqNzImV
	 Cp5zyCaMFewJZQj6DHCTZGB6mnggsKBIaGe8uABs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Artem Novak <artem122novak@gmail.com>,
	Stefan Wahren <wahrenst@gmx.net>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 7.3 0908/1124] mmc: bcm2835: restore scatterlist after DMA setup failure
Date: Wed, 16 Dec 2026 15:50:49 +0100
Message-ID: <20261216145405.542568078@linuxfoundation.org>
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

From: Artem Novak <artem122novak@gmail.com>

commit 428260df6b8740cfbcbd83c6279109c996366d08 upstream.

The DMA preparation path shortens the final scatterlist entry
to reserve space for FIFO drain words.

If DMA mapping or descriptor preparation fails, the request
falls back to PIO, but the shortened scatterlist entry is left
unchanged. As a result, the PIO transfer may omit part of the
data, potentially causing corrupted or incomplete I/O.

Restore the entry's original length and clear drain_words
before returning to the fallback path.

This issue was found while investigating a kernel panic on
my Raspberry Pi server.

Fixes: 660fc733bd74 ("mmc: bcm2835: Add new driver for the sdhost controller.")
Cc: stable@vger.kernel.org
Signed-off-by: Artem Novak <artem122novak@gmail.com>
Reviewed-by: Stefan Wahren <wahrenst@gmx.net>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/bcm2835.c |   13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

--- a/drivers/mmc/host/bcm2835.c
+++ b/drivers/mmc/host/bcm2835.c
@@ -449,6 +449,8 @@ static
 void bcm2835_prepare_dma(struct bcm2835_host *host, struct mmc_data *data)
 {
 	int sg_len, dir_data, dir_slave;
+	struct scatterlist *trimmed_sg = NULL;
+	unsigned int original_len = 0;
 	struct dma_async_tx_descriptor *desc = NULL;
 	struct dma_chan *dma_chan;
 
@@ -480,6 +482,8 @@ void bcm2835_prepare_dma(struct bcm2835_
 		for_each_sg(data->sg, sg, data->sg_len, i) {
 			if (sg_is_last(sg)) {
 				WARN_ON(sg->length < len);
+				trimmed_sg = sg;
+				original_len = sg->length;
 				sg->length -= len;
 				host->drain_page = sg_page(sg);
 				host->drain_offset = sg->offset + sg->length;
@@ -495,14 +499,21 @@ void bcm2835_prepare_dma(struct bcm2835_
 				     &host->dma_cfg_tx);
 
 	sg_len = dma_map_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
-	if (!sg_len)
+	if (!sg_len) {
+		if (trimmed_sg)
+			trimmed_sg->length = original_len;
+		host->drain_words = 0;
 		return;
+	}
 
 	desc = dmaengine_prep_slave_sg(dma_chan, data->sg, sg_len, dir_slave,
 				       DMA_PREP_INTERRUPT | DMA_CTRL_ACK);
 
 	if (!desc) {
 		dma_unmap_sg(host->dma_dev, data->sg, data->sg_len, dir_data);
+		if (trimmed_sg)
+			trimmed_sg->length = original_len;
+		host->drain_words = 0;
 		return;
 	}
 


