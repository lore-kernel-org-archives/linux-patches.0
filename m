Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444774;
	b=k+ktljqzhVBl4LGDGJEfCfud5m0nh54O51or+x3vCOO3OWdgUVNlx9csOqS7RskdooEr
	 LqUy58txklPPATOcItXyZrOixHhfCfcGXPTyFZHVOLz29ik6oxvTATVuXcwFL5vZ0+NRi
	 xge83obKM9wMbYVB7FJoDnfcMzQhRT/e9uTm3VYPU5rZZQQjsUpfIHHNNWGKhY9G6e/Mo
	 Ha0Pny014+1Szy4Hbffi/VrZSWRJBz8l1VMgPqTifFTtNvxu196/b5aELpfiS5Y6+ripV
	 LRDkbljol82y0qzeDsm+9p/YQODWVPW8RUgdmjth+8Uryj+hE3Drv+mLXqBUPa2kXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444774;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LqMah/PRdXxyeUEOPMPqCXb/yKKNzRW//f5D/F4Fx+I=;
	b=jI9PcNxBMl/pJuV88v88V4TebS6kPeq1htLpzJ09Hd895BwJ0fmiXk0faUdQLOo0hH/0
	 Z0z66TFY4BmQiP6hI957nVkVmGcEr9jbFU8P1ulyyeT4Tyb7SgdXLLaMGETJTRY9Rq5pP
	 jVT7JzeH/sNFN/ZC3eC4ZAZApMU2o+ssP7gue71eXlRttqXCoweksEaLG9riohXOudrhc
	 bP4IwfKB5hq6/+RMORREpCCLaIC8SwqAVt0b8S4CrQEdRougC/KVWn3CBU3edGokLTrlY
	 x/kHxGevrmheJDzHSF47UwJ5mbpJoEvvirbjhqhwj6mocTnRLryHOz+DZvXEswnRypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AiPmjXqG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E76606A33F;
	Wed, 16 Dec 2026 18:12:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AiPmjXqG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65DE31F00936;
	Wed, 16 Dec 2026 18:12:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444773;
	bh=LqMah/PRdXxyeUEOPMPqCXb/yKKNzRW//f5D/F4Fx+I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AiPmjXqG/jn6B/LssM2lSBlUTpy4o+UYs14257ceCMu3x8VceW8Q9FcfyD7ux/8iv
	 LehZ0d0HmRfKuqM2E3Zm2euneiqkGDBDtqeHi+hJ2fN8GFw6yenXftSl5le0QvoAL7
	 VcTCjW+yk/qpo0XBSZKRKw45/C8unb0znptwLMZM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 226/540] ALSA: memalloc: Fix DMA allocation retry cleanup
Date: Wed, 16 Dec 2026 15:48:03 +0100
Message-ID: <20261216145252.523984630@linuxfoundation.org>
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
index 11ff1ee51345c..aa543d2a99ad2 100644
--- a/sound/core/memalloc.c
+++ b/sound/core/memalloc.c
@@ -289,17 +289,21 @@ static void *do_alloc_pages(struct device *dev, size_t size, dma_addr_t *addr,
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



