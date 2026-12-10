Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910299;
	b=0f3sVRdLJlpQzNOvwTBXsmTcXDm20pZG88h0DSMwMSrIz4ysmXjOyM2GZm8rn5TaErMd
	 PteZVCiryR5BlvWxxET9DDt9uHgzCTyTFIVEuNhMNh4oLAivVdlNCKY37j9JOetQLtAk3
	 gtGOs2NXHH+/u9tZItU38eGTiKEOxGgpE29qX2O7y+g7UxRvs0bfe76FlsrB7S/93qzqZ
	 m8RdnOtYKsoeB42zpRUPWE/bQEuUUqnps4VmV1cvbWmdbQEtrZiR7dggd9mZCfxfAirfR
	 +HbD/TDmA7IxJEplnaqYQY+7sL/+3+cD8a+iJ946hdeL+DFDS9bhaYqhMYtEpLf3CNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6ejxEBDPBg96nmdz57wuRmDAqA6sSAxeuPNDAGd/fwg=;
	b=UK945jWCG76Mzfw3EWItlV7mjiYQuu4ArUos0mM/xyt5RZVVifSk2upo1J/ij9/DtBbS
	 54oY8QGNhQ+lOwIMjoq02RzHUe4HqOofc0bj8m9LvnCClPiqEBbEkMIF80Y8WxTMwDfK1
	 KWZhhY5FpQ06CpK1IvFBLCUJhxvbr2Y3pp666e4Nzt+QxLJztplVKW9BVbi6vySgbLARk
	 5p8W0CRBKXfZAQwul71XILKmOBGeyaDmPfHGPBqxFdls0O7us4R5NHiDLN7J4GXtOcgml
	 ww/NxdS7Df9DpVhPYWQmssadNVFmBmJbHyBBJdrRPsGTZVhx4wBvsw9aU7JKC+ogmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EUHti8JI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A82D606A31A;
	Thu, 10 Dec 2026 13:44:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EUHti8JI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A8151F0092B;
	Thu, 10 Dec 2026 13:44:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910299;
	bh=6ejxEBDPBg96nmdz57wuRmDAqA6sSAxeuPNDAGd/fwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EUHti8JIVitR8k7+bfTgfSz6PjXKqoZkDS4rwgufIQmJlUipMZqh/vCUiIo5y1K+7
	 mIcm9be8fREnLd0RRs9HowM+tSLI9H4YsBQj67Zp5R4tBF8Lm6241E3Nd6xP3ujaWj
	 D2keNbQLjEvmWBVO3XOadSfAhzaB0twwJXxxTY+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 062/509] nvmet-fc: clear the DMA address of the fod that failed mapping
Date: Thu, 10 Dec 2026 14:33:29 +0100
Message-ID: <20261210134024.962912353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -635,6 +635,7 @@ nvmet_fc_prep_fcp_iodlist(struct nvmet_f
 		fod->rspdma = fc_dma_map_single(tgtport->dev, &fod->rspiubuf,
 					sizeof(fod->rspiubuf), DMA_TO_DEVICE);
 		if (fc_dma_mapping_error(tgtport->dev, fod->rspdma)) {
+			fod->rspdma = 0;
 			list_del(&fod->fcp_list);
 			for (fod--, i--; i >= 0; fod--, i--) {
 				fc_dma_unmap_single(tgtport->dev, fod->rspdma,


