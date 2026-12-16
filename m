Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442113;
	b=mp8aNH7Qwo3uhZy0C1ke8A/h4K1XAx6gC2m0UwAv/L5Fa3wAeN43MujkeaQbR6Gzx/tj
	 RAG+MA9oMtUb3ErXI4TD/EG1zKGOXHfsDQXb/UkB3e9lGrOsFs45gW4PmsiNNmSckC/tq
	 8B8x1eCS6BLJK6pGE7KzRe06ThKyzK/sEkNMSP/YEpaBXwXiQGw6e50AmsqPPcv/tmy/V
	 mDrnJp1GYXM12vM1YAI4DMsK8x7aFUA5CsnOcvjnfNaaBo9emYMEeXTk/UlTvlKhBEfg2
	 9dXrAN3GupRg4/6xhfNdQ8zglk9hoI3pbwxkHdTP+JbHEI511XmBHjQq2ltpAzCn7dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442113;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ygPhSv4hjFvkqakoQObNq26NCD0Tu4b9hyYllU7/5S0=;
	b=bqGFEBw2E+fHNzh3csl5mAhSyjz+o4ztNE4Z0b59H7loyRRGnAa1VEoS48E7gJbWXCxK
	 fHpPTD9klN5WG66T4Dh7Rex6jS7NfwnWFLTLFw6bfjdTviHr9q3XzOv2pR3MzHBokSC2S
	 Ey6xJfR3k8F7nt0shtpegA1MG7yJ88w2bunftzWtbyr7J02fcBSqR6PHeKNQ1dOSsXWZ3
	 tdLd+FN3VgIqGvl0k1ChFNROfbmSbIN4qL1tRrFcP7CFYBRLfzDCGOxAcCRbqfyyjMfbT
	 oUIYen3SdaGoKyaxh0CH6LeQBisTN77Z7fh5GVf/uXOBEQ6j38gG6fcdjQQUBLmN+IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8PqslOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68CA2606A31D;
	Wed, 16 Dec 2026 17:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g8PqslOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA801F00936;
	Wed, 16 Dec 2026 17:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442113;
	bh=ygPhSv4hjFvkqakoQObNq26NCD0Tu4b9hyYllU7/5S0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g8PqslOGV7jpf06Lwg6lSwpDCx1sK3DZygqFQzTb9+bP5apQcHFhpCotzBxGYJwEO
	 OyXEnyx9VsS96NrNY4gB+PXwL2p2CWUybKDmPS0kPwAmg1au/n7cehsXhkpYypE/4k
	 KOoZkJ56BhQAPcF2xOsbym/TVFcNzWBEMKgkolC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 664/747] memstick: ms_block: fix double free in msb_ftl_initialize() error path
Date: Wed, 16 Dec 2026 15:52:14 +0100
Message-ID: <20261216145323.315170862@linuxfoundation.org>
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

From: Thomas Fourier <fourier.thomas@gmail.com>

commit 28c026de19715af0cb170e067277bbfbd4e56c3e upstream.

When one of the allocations in msb_ftl_initialize() fails, the function
frees msb->used_blocks_bitmap, msb->erased_blocks_bitmap and
msb->lba_to_pba_table but leaves the pointers set. The caller
msb_init_card() fails and both of its callers (msb_probe() and
msb_resume()) call msb_data_clear(), which frees the same three pointers
again.

Do not free them in msb_ftl_initialize().

This bug was found statically and is theoretical.

Signed-off-by: Thomas Fourier <fourier.thomas@gmail.com>
Fixes: 0ab30494bc4f ("memstick: add support for legacy memorysticks")
Cc: stable@vger.kernel.org
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/ms_block.c |    6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

--- a/drivers/memstick/core/ms_block.c
+++ b/drivers/memstick/core/ms_block.c
@@ -1352,12 +1352,8 @@ static int msb_ftl_initialize(struct msb
 			      GFP_KERNEL);
 
 	if (!msb->used_blocks_bitmap || !msb->lba_to_pba_table ||
-						!msb->erased_blocks_bitmap) {
-		bitmap_free(msb->used_blocks_bitmap);
-		bitmap_free(msb->erased_blocks_bitmap);
-		kfree(msb->lba_to_pba_table);
+						!msb->erased_blocks_bitmap)
 		return -ENOMEM;
-	}
 
 	for (i = 0; i < msb->zone_count; i++)
 		msb->free_block_count[i] = MS_BLOCKS_IN_ZONE;


