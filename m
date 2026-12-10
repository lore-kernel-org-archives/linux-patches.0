Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911775;
	b=Sv+QUbDancOPREzVcymOKJHcmRhJgaKkHzWKZOIojBU9u8wtqAiaadmM4rsSHCFgn24e
	 i9NiNj7UIKLWZ6k4des/1qq3x5ee27VF9ZfsXERV6jRhLJ5DMaiImtCTC0XWEDJslWLX7
	 uMiDcPD5zx1R8Hh8dKcrFJZUNRDNHrtLLOnAdm/B2WQUcedl8XT72iuri0iU18Cv88A+A
	 G+yMaQ+Gj2wyrEjBzFP2UWeVpuAyiafChEO+yn0B0j139/6Rzt/Nzjbq6AgthUFzkVdq5
	 4Td5ie19pvcPX2LABm9/qoaHuE/ymVnNsqliueGaNB5B4HA9vcanjHwRnmkPsF/qlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JoqR5E8451bQvbxEOV3KV62jS2Dmi5WAPhnZFIe8/YU=;
	b=l4b/qvz2vYQKfH6VykFtTV2jH6DeaQ9CNarFrwhz9OKmmYmRMkdN+/mkmwLkDARKO9O/
	 sqBKOrzqEyBYxB7pERD9nm0qjGGyfwdaNJmyUPmkriXJ7f1MaS/fUstuPCbbJSc8WXOga
	 GE8+HqCZnSeup9efcUPzrFAH/o8xFJxuTW4j07V+O80+k6PotAJir/uFKQLiWT0zlvMBZ
	 u0GaZVSM6DBwEuN2CZpWQiaCxl+nAo+aangLMbiTTqdM9ixD5ORsFubkcA0gSIiQyZfDO
	 onptjy/oRurtipOFizIA7r6T8JBLFXfILNkBKUlmyEFvLl7PvkiceIhY+10LxFw+eWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DtZ9HNF+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19BB9606A327;
	Thu, 10 Dec 2026 14:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DtZ9HNF+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F2551F00A11;
	Thu, 10 Dec 2026 14:09:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911774;
	bh=JoqR5E8451bQvbxEOV3KV62jS2Dmi5WAPhnZFIe8/YU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DtZ9HNF+nF5/xOnxX5BA2AkVQMORrZmDYUXqXUrU2k84Zjh5zgqi99JV2dJDe/641
	 /IkM/XeJjcQ9nMP0ePdcYaDE4pBpQLZYiY/WytTTF/qhwC5/I6OeFuZdwHDih17x1V
	 U4ANdt3w5qXZiJ4ofed1YGI5fe6Zls94Etf9PkIg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 078/588] nvmet-fc: clear the DMA address of the fod that failed mapping
Date: Thu, 10 Dec 2026 14:32:30 +0100
Message-ID: <20261210134034.079302311@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


