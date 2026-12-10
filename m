Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914096;
	b=vwcXXZPyRfifAYLSH4qseV+8PONkTKpquhQNNTtizyq+puPAI4iydFRC/3YFIYLgnKwn
	 lTCo/WOgRfSvT1yVQwa8cSyrxR6wfiQDeferTow9QXn81YJKphS6sx++24PlFmMvzzT8i
	 SlAfZqyui2XzM44Gy6M3yn8OSboe0rjhs6o1Lz8142Yr+zmPtMUuS8F7BsmJmM2ctbY1a
	 9DU5cEel/MxcYD605brrLM74A9umaCHqtg8a4NpnvBj5gpc7xO/GlG5JhtggbTMcVagb9
	 eyDkaxhdJlHS1wxMItSSCo7ZvSAU8mPa1x8aaviE0dfWa3iuI3nBcxICV/ystG8/2Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xbMsoKIELI0Oas2gFv1yL9bimsRCGxQaylAo5Z2t6WY=;
	b=zmRhSy8PmvToQbmHmZcwKaU0FUKhHReCzXv2kCk5BTg+yUzayWiI8xhPLFGQ+Y2txEzW
	 ec9sGZuAFDrzkoJ3dBIGvtSu1BtZldmCHXM12SLp5nnwArtIMBYaSk8TTqBFLJj/UX2Pn
	 s4fu53whomGkkPIQQG5j4vIvDvwuEU+3V/qlYqBwEWLUR0dd4oGg3JxdH6PupYokCcKgr
	 820Y3VSurOR1m7UcLtoLfss/fIhl/ohyswOubkuvYG9XmsjUnSBwX9M8ZEm7RnCcdMY80
	 Qtga6COUvvchDmldpZJYjm1cQK1XcXYZA5XV9C3/zfkvVMUHOJvn9ASkjAtkthCLe9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HR5zc9xt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A90D606A31A;
	Thu, 10 Dec 2026 14:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HR5zc9xt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3FD1F0092B;
	Thu, 10 Dec 2026 14:48:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914096;
	bh=xbMsoKIELI0Oas2gFv1yL9bimsRCGxQaylAo5Z2t6WY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HR5zc9xt/siiaK0VTsn4ptGuiDKBoqFzCsPYVtPL+5JgTDhgcOLdcYlX0H4Se/oVq
	 aLNEDrar3nt3R7J3ftl2UVQ8r1pK1rVV5eSx8YELqSTsek4nfpKoEnkVx1fU4FDLrX
	 UMToz3G2DHz+MJtCMZUsVQPmlTxjlkgCYx/LcUTA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.12 139/592] nvmet-fc: clear the DMA address of the fod that failed mapping
Date: Thu, 10 Dec 2026 14:33:30 +0100
Message-ID: <20261210134035.981868716@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit 735f59e7de3499858d434c92a941a95dfc16dba4 upstream.

When fc_dma_map_single() fails for one fod, nvmet_fc_prep_fcp_iodlist()
unmaps the preceding entries and clears their rspdma, but leaves the
DMA error value in the failing fod itself. The queue is still set up,
and nvmet_fc_destroy_fcp_iodlist() walks the whole fod array, so the
non-zero error value passes the "if (fod->rspdma)" check and is handed
to dma_unmap_single().

Clear rspdma on the failing fod as well.

Fixes: c53432030d86 ("nvme-fabrics: Add target support for FC transport")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fc.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -638,6 +638,7 @@ nvmet_fc_prep_fcp_iodlist(struct nvmet_f
 		fod->rspdma = fc_dma_map_single(tgtport->dev, &fod->rspiubuf,
 					sizeof(fod->rspiubuf), DMA_TO_DEVICE);
 		if (fc_dma_mapping_error(tgtport->dev, fod->rspdma)) {
+			fod->rspdma = 0;
 			list_del(&fod->fcp_list);
 			for (fod--, i--; i >= 0; fod--, i--) {
 				fc_dma_unmap_single(tgtport->dev, fod->rspdma,


