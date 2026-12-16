Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445640;
	b=0rRdIRYTHQXcHU9zQY+8Sod1L9VqIyJmOG+xbcvHAxa6zVae+wWKfPqOE7/CPU+CF+mG
	 5NSLuLKrkWmt2c27TLNc9vmhrHAKDGncP7F5SSLxpE2p7QvAq/rsBvKyUy1oJgVp45tye
	 d6l/3hSbMbhnNXQlXUVrYZ9VDF0sQItvj+EdlYWDX1Q2hj+yDzblCWPFLekSS00RsZmme
	 fW/jytLRrDykk6YqL/DOe/OEtxTo/kmfl2Mg0SDVjF9SQrI95thCBpEWcaEGQI+40b/tD
	 hBzUD/A4sbYib/KyR+TlKG5ZLzRPPjIvqygeaQ0sWPPKDr9ApEq3s+UUobv3Vg0F/PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DUdLDano5M8aY9H7X05wjkQfIxUJj11DpFNiCqvTQ84=;
	b=Lf8mc9vxOPVwaxy93KeycSx2XOZy02iu2yVF3SiaZIYzODWV3F6MSSzegII8mBG8XgTT
	 Npg2lU+WrzZomjjqfra0pXsw7Bv+2FsTlROkaLKiEWbVBkLMDTofAwvUaHyFAFm24Rfx8
	 FERPJXSHxABh0JkU/yP1fIwgbOADoBC5ozsZH99Ngu0boqPOhTJz98u2LoU4EhB3TJNuA
	 MHKfy/o0daWUeSDTmoii2vJp7D6T9E1OnqLpOlBRvewI3c9feSZ4Tp0xkiVl2AVgqj5mj
	 oy24lUdc6PBszqkVcvUr9Gy+r+920CjXf9nNnrEYDOZ85SAt2Lx9OBVci+TcLeekM9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DdtIRp5L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA559606A31D;
	Wed, 16 Dec 2026 18:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DdtIRp5L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEAB01F00936;
	Wed, 16 Dec 2026 18:27:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445640;
	bh=DUdLDano5M8aY9H7X05wjkQfIxUJj11DpFNiCqvTQ84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DdtIRp5L9VgwfExf2LO9UOXpj4AHy21GD9VkTbGmrbVbrb9UtabEM50bCHUBzHlLj
	 rJE+8SPVmMtbWCofwSBzB8lmmtcV1jqMDGA4rqRgCSiZyLKRWbZoHezbhBw6k8Ev4v
	 rV3krtU31W0ZJE6LM70Jb7Utzh9lgUmZeW4iCfe0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Fourier <fourier.thomas@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 495/540] memstick: ms_block: fix double free in msb_ftl_initialize() error path
Date: Wed, 16 Dec 2026 15:52:32 +0100
Message-ID: <20261216145259.893688897@linuxfoundation.org>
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


