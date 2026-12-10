Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917049;
	b=Eb1LgqII21ovHEXwfmQo6JGN7iwUWmRgnY+JzeygABkEdXDC0w5CV5YRw7uUX6xwHmM2
	 zHK9qaBw+bOW9gKbke40ObB95ZGRjdQcHip60HsRXqGCYJogvpVx5V6YeFYSyitUYv6ku
	 YMVquB97QqfMMqEP+UhNFO50Nx8gGwLHZ7M+A/kRlJxxnrilpLB+AHJhTNb9Cg+QvEqF7
	 T5TBU88NjA2TK0NRIfA8V9M2csAKdrsFNmB70d9gE8kkQptM7imWp2SChybXOhFLdkIB3
	 mMOcKacOHm69D+XhQy7yGBqAcC/3o+bCgbutWGNmboKwb2LyNWOYCzxbHKU4gtK6drg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2ULZ18zyJXKp3QZLCvsERG2R39qEOf1YKCnrgS9BplA=;
	b=S52S84Z+xLPoD06v+xVRGQZqBPzVHycg5pXrcVWf2AdQbH5meG4/KNybyq4Qde/FkDhV
	 CrqWONDnq7vsqbdqqO0D+RAZ8Zt7IZEs1Ez6/UfCCXPuvvkA/X9gHlpa6KqwXQx1DuLWk
	 Uigbdx4019fmB7FFI651uaRLPa/H9wCHJMc/Je5lz7MopaGbHcM7OWSgTDwK8/1my3ZbN
	 2RgWd80/TCtlu1dUzw64LkygWkVMWBfxVH1+xO9YTj+irJd0HxvuStNRrkkKi3iaTHKm/
	 hBfr+azsIkGqagl1rYdXw5CZ69hhNgs3khGrlzu0525aLvo/Sm+aEZ2F9E1Y1eyvwGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HYOW8xH2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE31F606A31A;
	Thu, 10 Dec 2026 15:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HYOW8xH2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C4451F00A04;
	Thu, 10 Dec 2026 15:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917049;
	bh=2ULZ18zyJXKp3QZLCvsERG2R39qEOf1YKCnrgS9BplA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HYOW8xH2MFfJgXNQmYSdQf70B+z7NLv5WRKtHn73sDhIFu6crydvarsJdrkqbS6wQ
	 gEFZOMBawASPzE/SzIcmwqFER7kQbnOpbmV6pcWrXwZ9RWCbDJ06IOOxCe9Uqu9t8A
	 ZYFOdxSeGBkBIh3xwX+QljUK7oRnDtmSmcyFLmTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.1 091/443] nvmet-fc: clear the DMA address of the fod that failed mapping
Date: Thu, 10 Dec 2026 14:34:54 +0100
Message-ID: <20261210134022.392076212@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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


