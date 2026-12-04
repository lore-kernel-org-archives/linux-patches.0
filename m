Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386581;
	b=W1qPrquzvhAOB2ZpGFS06EimgIDLClclyg3Hu1SQ7+7eD0oN6DbpErRM1E+EHNaS1zbs
	 Tm096ZE0CqHxfC/+SBIq+lWerbCVEOHeedCy+dGyVHyG7Qc85D9X2nEJT4c9cuPq7ZcwZ
	 T2C0nVSPpyd7VPXziRY0Ot2wIb2iJGKmFpB2TmY39RKU68PPCM1C1/1F5rScbLRqUoSRD
	 Cc3vZuUb2Js1XDO2IjxvApkwY4MeDDfM6sSwCq7PXMKahB0hFHprMaB3Ld8xjCu8c2pQc
	 pbPTG1f2+foxBlJkKiKE9ArwTkkM0WB7ayL2rQ8KUkd8W15KqJ/8fU5dcdYDajXoQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OiSRbCsxPF3Xruwx8gsIFGpKdebbNmFVkzFcC+LBxDg=;
	b=LY1bEl8c8p42B8a/x8czeIKjplP0Ube6p/A5YapVAOWyFcMwwAwrWYwHI1J0EourIqQx
	 zLDgKqxlQI8z4ie2qNc6eB1Rk7dIqbgRuBckqjd2z5/cqy5XD4hOCBQwd51XX8RL8O4Zs
	 SLhQuGBEvF0TpuyIVoAL7zasuIzJ/M9boQ1jMZ92JnqQLHuuM3P4MJx3lHpNTHh01NW4q
	 R8mD2oAnhkipGehlvnUcC/QjcVnljEWGPa6xr2qJD117mRi+ArqoukiG3s7yOlh10738z
	 sw4ketDVLCLEERaH5Y8GKrYvDHkPibq7SWtatAEBiuHAnxnoOBBeQ0hrchyZpKRbrug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gLZrWKCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84DD8606A322;
	Fri,  4 Dec 2026 12:16:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gLZrWKCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEB971F00897;
	Fri,  4 Dec 2026 12:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386581;
	bh=OiSRbCsxPF3Xruwx8gsIFGpKdebbNmFVkzFcC+LBxDg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gLZrWKCdy9LIZ2fmGnfskHkRn/Vg3kerNQUPGa1EC31xJjNAxoV0dWpeCQxeytMqQ
	 CmpDBaOPiasuXvSjk8aMMnlmJgnxucevvpfe5MXRBCcPlTeIF2d5Lu5YxPZYsuB46F
	 zm697vXPnlyO1vU8J3k+ws68js2dzL2eG91/t1MY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: [PATCH 6.6 1022/1167] dma: swiotlb: Serialize restricted DMA pool initialization
Date: Fri,  4 Dec 2026 19:07:29 +0900
Message-ID: <20261204100728.826092159@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

commit 7ad92b81b415de806957b19828fc4777a9cf2216 upstream.

Multiple devices can share the same restricted DMA pool, in which case
the io_tlb_mem structure is allocated and initialized by the first
device attached to it and stored in rmem->priv. To avoid the potential
race, serialize the check and initialization of rmem->priv with a mutex.

Fixes: 0b84e4f8b793 ("swiotlb: Add restricted DMA pool initialization")
Closes: https://sashiko.dev/#/bug/linux-6fda7589-591d-4a68-b6e1-b1561f867319
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261026095423.966856-3-m.szyprowski@samsung.com
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/dma/swiotlb.c |    9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -35,6 +35,7 @@
 #include <linux/init.h>
 #include <linux/memblock.h>
 #include <linux/mm.h>
+#include <linux/mutex.h>
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
@@ -1720,10 +1721,12 @@ bool swiotlb_free(struct device *dev, st
 	return true;
 }
 
+static DEFINE_MUTEX(rmem_swiotlb_mutex);
+
 static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 				    struct device *dev)
 {
-	struct io_tlb_mem *mem = rmem->priv;
+	struct io_tlb_mem *mem;
 	unsigned long nslabs = rmem->size >> IO_TLB_SHIFT;
 
 	/* Set Per-device io tlb area to one */
@@ -1737,8 +1740,10 @@ static int rmem_swiotlb_device_init(stru
 	/*
 	 * Since multiple devices can share the same pool, the private data,
 	 * io_tlb_mem struct, will be initialized by the first device attached
-	 * to it.
+	 * to it. Serialize this, as devices may be probed concurrently.
 	 */
+	guard(mutex)(&rmem_swiotlb_mutex);
+	mem = rmem->priv;
 	if (!mem) {
 		struct io_tlb_pool *pool;
 


