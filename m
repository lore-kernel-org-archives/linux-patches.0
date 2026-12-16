Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443129;
	b=MJW+K31j3MJnTOrhrhoHk3XAbcSOWRQ4G+TtaFeJQ00pBBzZoMwASq2a26SI2EI+DbcB
	 rervqIvWcdM2mKx+TwU+iZOjZZYMOo5VgsCLQYZa2yU6ysuj/2lJhdiR2NMuiwP9IBeKU
	 UHW+x+RnHRcFoJfXLW2cMycgrfdp4FqLqeC+gJc9mBHhDQHO7CIj/lhRwHSbP6/BeDoCK
	 TIl7rtOx+a5IAq44FdgdlBa+ll1D9Gk8T5HU87l9w8BaGu9tVDyR5rzobzbmEK/KO9Qzg
	 fzbYV7P/tXcQdnc8+AUgg3ZOIqHw+xYZaPPfunhf/xI0IG1N1WogAcjsnUAh9KipGMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=on5hzX8TV9Vmz/CrkdW6Lo6Mi1x9WlZB7MZE+7NcygE=;
	b=eDnnYbJyggfPbDJuXYqw3rj4fQnXSlnoq9AH2LTiYgO/qfoO++/LItqVJZn/6HNBsLKW
	 QnBeozTSGINA5ss/5lDKIugpCI478+56IB5d1U9LqlgmnsN/EVh7xNvnZa/XkyGUjc7wZ
	 C7/5DcVkyRYi6rX4VXKU8kwOx7oaTfx9KNdiVXHsIGMlsWkOJQooDCLl+HFvdST1Lafru
	 xbkkul5wEGdaDs6HxBYBZcN2/NLdbwR53OlUQMuEVHf2l84y8x6OhUxJYIjuGByKdv2x7
	 zwjtFW1dl619+4LTFAozE20oUk2fApMbyGPDf4YYIPGOp/2xbHNe8rhwDIU+8ZXPgeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TqmsJaI+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD61606A31D;
	Wed, 16 Dec 2026 17:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TqmsJaI+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61F021F01562;
	Wed, 16 Dec 2026 17:45:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443129;
	bh=on5hzX8TV9Vmz/CrkdW6Lo6Mi1x9WlZB7MZE+7NcygE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TqmsJaI+O6pnkeqiyrNVO39t/dNBUVjLoZitl+eU0HNbj/O3RePwABoz+6eGhX2EL
	 Fb3iwn0pEIkK7e58gb/+QcMJJ39+WEdrapFWkg4hTieE3xwJzjnASPCFKmersd/yjF
	 qoGsKRoIzejtmyv5BVbMzptr5wO3bgV5Y9UMiMD0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 243/631] ALSA: memalloc: Fix DMA allocation retry cleanup
Date: Wed, 16 Dec 2026 15:46:59 +0100
Message-ID: <20261216145300.586037242@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index f901504b5afc1..b1f9d87a0a1c5 100644
--- a/sound/core/memalloc.c
+++ b/sound/core/memalloc.c
@@ -288,17 +288,21 @@ static void *do_alloc_pages(struct device *dev, size_t size, dma_addr_t *addr,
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



