Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441219;
	b=ERkqbj1edOb5/EEyZj1bTnuptOb4p/yyyRVdDcbA1b384bUU7mOuEXi7EMvPKDCviKZR
	 A5fyzn+JxBkH39yD1oUiuDSw76LU7CWNO06Otgx9TRP1WRu8zNPLlIMVTGp8RG3MMJLr/
	 FWloBmSh2P2EWsnzB5WnD/OaNAnDij0NM4tSkojGUYH8oC5c1E1wm5sR0shYHGZdhAfUN
	 u2asvUlWkyTYU4EZndU7qS3HMrY1yv5zrpKZRjc5gCbE8FeSbVDtgIV0NTN5WCMBYaTH6
	 pHUrq1gHa9mxxFvIT4MjP5n52ijMOLdVTgCqFwHZ8RgIu8/QquuACSiIncyRICMdXrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441219;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x40YrwcvH7ONJm8C3vIhAZiyEH97ofefX+4AO7OZuXE=;
	b=RLyStON8aM3Nn6G3XjJQk/Ihv5qv95T9RvorgxQFwZCB1M6zUd+fWla6+kTI+R10eAO4
	 RHbQyDiofqqRxftDCL0wQybw7nNTn059js49jWFzNIiVHnZ5kRgIL09lRdoCX412s84HT
	 13oEpQCo8yRks8e8GT+v3ceRZF2bvHzCrS6xTrxFXPT1rJqS+m6k8hjV+usksom7fmpk/
	 uphu7Ly+ArL5pcbvlGfFeoXe/0Qgg6eyKkwRUafSaBoyFmWzSFCKh2jhAUDnVxT55WcdF
	 HVa+eh5QfNluuP6K07331aLibTU9tGkAzbfRRPhsgCMHH5h9Z93teG2VbSzbSeZpmyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zo0bm2ir;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61D0606A69D;
	Wed, 16 Dec 2026 17:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zo0bm2ir
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 444001F01562;
	Wed, 16 Dec 2026 17:13:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441218;
	bh=x40YrwcvH7ONJm8C3vIhAZiyEH97ofefX+4AO7OZuXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zo0bm2ir6N7DhvJVZH/fXL4Fdz51L0Vjy80W371uj5nkk6O9Sn566el6K1eocAa2R
	 V7FZVpKK+ZoTK9+HqClDHJjgNGns9CSDqhLjHQw8a3N0fu/NpLTwe9gx+WfoTHmJUT
	 kzN7tAo787Ny5FsaG4HSb7iRGgdqz1KHoCEuSMmM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 308/747] ALSA: memalloc: Fix DMA allocation retry cleanup
Date: Wed, 16 Dec 2026 15:46:18 +0100
Message-ID: <20261216145314.252039896@linuxfoundation.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 9a4a81718b057eb8768ea87aceacafdfaf3a8b38 ]

do_alloc_pages() retries allocation with lower DMA zones when the
allocated address exceeds the device's coherent DMA mask.

However, the previous allocation is not freed before retrying,
leaking the allocated pages.

Also, if no suitable DMA zone is available, the function can return
an allocation outside the device's DMA mask.

Avoid retrying GFP_DMA32 after GFP_DMA has been selected, and skip
the DMA mask check when the coherent DMA mask is unset.

Free the allocated pages before retrying and return NULL when no
suitable allocation can be obtained.

Fixes: dd164fbfdc20 ("ALSA: memalloc: Drop special handling of GFP for CONTINUOUS allocation")
Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Link: https://patch.msgid.link/20261119104859.2807-1-sreekuttan2156239@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/core/memalloc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/sound/core/memalloc.c b/sound/core/memalloc.c
index e2887c9a24631..df42015715b86 100644
--- a/sound/core/memalloc.c
+++ b/sound/core/memalloc.c
@@ -294,17 +294,21 @@ static void *do_alloc_pages(struct device *dev, size_t size, dma_addr_t *addr,
 	if (!p)
 		return NULL;
 	*addr = page_to_phys(virt_to_page(p));
-	if (!dev)
+	if (!dev || !dev->coherent_dma_mask)
 		return p;
 	if ((*addr + size - 1) & ~dev->coherent_dma_mask) {
-		if (IS_ENABLED(CONFIG_ZONE_DMA32) && !(gfp & GFP_DMA32)) {
+		if (IS_ENABLED(CONFIG_ZONE_DMA32) && !(gfp & (GFP_DMA32 | GFP_DMA))) {
+			free_pages_exact(p, size);
 			gfp |= GFP_DMA32;
 			goto again;
 		}
 		if (IS_ENABLED(CONFIG_ZONE_DMA) && !(gfp & GFP_DMA)) {
+			free_pages_exact(p, size);
 			gfp = (gfp & ~GFP_DMA32) | GFP_DMA;
 			goto again;
 		}
+		free_pages_exact(p, size);
+		return NULL;
 	}
 #ifdef CONFIG_X86
 	if (wc)
-- 
2.53.0



