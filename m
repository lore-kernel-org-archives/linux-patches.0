Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915672;
	b=cWESQEdBrtIvoSjeVLy7W3LphvVru2EseO+p0GLhwHzq8OyJjI28rHGzJBHov0Ao02nA
	 4JlESXVZrVNC8N4DfRqh1GAKYjJEELK8cZKavPo0u1EPemRaHCbYH1u3V7srDVNeriGoa
	 D3vS1QBbsGAJz5vuhXZosKIsp2Sru4QSGzrzAGXhFaDA7ochx5XKfLDvErmig77G7fKfI
	 CeHm35tHIBLpB11xhi9UP0W9SyCWT0nTRc73bkhYQGDZcTwfhc5QZoAgRlgm8ZdaaGASY
	 ONzIGA8DvixLvTrr+1RJ7aosJa51SPmH7XaWlu9NakLTVVVS7w7V00fDCCPMus7FT1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ev19yKCbhXMk7Y3oF5utHGeu5BrLLigrOXIyLPTyDKQ=;
	b=M/WhbdVbI887zLxGGdl/ElSglChWEv9V0N++hb776rSLD4M3iZ+oofORZJw5VBRIZIbU
	 TyrELnnC8Sn8gX9ig2RYT9KrkP4M0mpuj0I0LItsQI94rcDKKFtkgZ8FhqECofL8gKGlD
	 8EnciOPQqsQgnER2zQl9jSgfnfvsLw9p3XeGMYrwgRSss3DCYTc7UGSUnyQii/EjF5ZBy
	 zBZleeuUz7nDZxmPuJHDaKB+x9mz/Hz2dA4mxHuCktP2vMdKDGWWvK4u53Xt2QCCdd4Ov
	 h5MZAWPJosldFWhAhXSa+iMbUjc1YKbNELBcOj5wFku4LzYeBr7V6OaefF9UQuVJ5VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=peBbR43W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56806606A31A;
	Thu, 10 Dec 2026 15:14:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=peBbR43W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2EF41F0092B;
	Thu, 10 Dec 2026 15:14:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915672;
	bh=Ev19yKCbhXMk7Y3oF5utHGeu5BrLLigrOXIyLPTyDKQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=peBbR43Wz2WHX40yqPfl11RnGxas4vxJkti0G8umQR0IoR+jWpw1pkiom3HoEB9nr
	 jGA1ITyruZp+mgElEPgQk+uimgVZpRPsZSLBctUw1MEE3buiH8NpOmBem159fPGjai
	 Mh7KbQiHWaoiSJXgmTjNURApNugAp3ur+10TF2fo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 117/502] nvmet-fc: clear the DMA address of the fod that failed mapping
Date: Thu, 10 Dec 2026 14:34:25 +0100
Message-ID: <20261210134026.310060022@linuxfoundation.org>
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
@@ -640,6 +640,7 @@ nvmet_fc_prep_fcp_iodlist(struct nvmet_f
 		fod->rspdma = fc_dma_map_single(tgtport->dev, &fod->rspiubuf,
 					sizeof(fod->rspiubuf), DMA_TO_DEVICE);
 		if (fc_dma_mapping_error(tgtport->dev, fod->rspdma)) {
+			fod->rspdma = 0;
 			list_del(&fod->fcp_list);
 			for (fod--, i--; i >= 0; fod--, i--) {
 				fc_dma_unmap_single(tgtport->dev, fod->rspdma,


