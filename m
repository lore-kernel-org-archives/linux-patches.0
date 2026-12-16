Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399874;
	b=4E17tfACDpJuBRSTpscnaXGSYBJUxbvRKVQMs/DqJWV6S7uz3Ts3+m54q9ug6ZmWl8xN
	 iNwS24YpsKr6aOPEHRB7E49QfdHRGx3M4uZuPp29ElGavyK32DNMfbJIgXlc2nj9pEJUz
	 OgiBZ7LT/zhcsYskQ1j/tnrr7aRRVv6ZTkmPhahi5BBS0xVe8ev9UbWnAB2cUHqZFr9pK
	 44cVxSCBrMOALrHRXgWNTsII6HCqVG4qNct9x2GrNIJc9i3SlrGQm9dsmBVIKxQuhGbZy
	 acPmpac93eEvZZIjebpE+qckNWVXoo0tqfJ22kJglMbbDsge3+w5SsY4EOu1RGzNJ5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gxCb4GkWxFrq2SeJQ6bNMz+frEogMEP7eW9VtPbnMlY=;
	b=oBD0jcDHnMhBmttcdIy/cZBVTTf8LKsEVyHLyNWf8dHLfSrLc4rwQhfWp+PHLoI7gt8k
	 18MWrgfratfyjhj4MTX7ro7sfIqGDI/M2mJhU2DJEPrudroT6oFeS1CD/FYKgDNsK/HMI
	 nUrGKHd9BbSPWJL+FFFMdyPAhloSy7XRuUdV11JIQLWqgTuZm7tsjiZIlgMWkqiUQszau
	 wejUyY/xl2L5Pw0Q4v7BOU3+/HTsCd4ifw5Llw9hM5mKpTTolz1AIQLGOz4byZo+kHLjc
	 EfoYkoTfAQYgCjrE4cpbCh9AKHrVy2co3m39CYeLXuY09q6/zx3IF25GACZmeYFBIfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKwCpVI2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E681F606A31D;
	Wed, 16 Dec 2026 05:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cKwCpVI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1D701F00936;
	Wed, 16 Dec 2026 05:44:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399873;
	bh=gxCb4GkWxFrq2SeJQ6bNMz+frEogMEP7eW9VtPbnMlY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cKwCpVI2DY8FZro/4Eb1cng/YDYnPqzPkB9Xb91AIS0lcnp5NVY+HxafY2jR5AiE7
	 WqUHQlVngaOjyxSlMmDlMA11fai77fkNrh5atwO1FxslFQ28ISn8vVKWBHOERcwQfi
	 Pf6lKa52nIo1FEWAT2rLL2VLvZYaHhSUJxKVmpD+FsA6hHfpi3+Na4rY/UK/H51geS
	 2//2dVzha+EuhS0AE1IWmPV004OoP1fEu0+KYO7XzNC/T+3cqojvxPjM8pF2hZFViq
	 9NhO0a78lJblqzBQei8uFrGUcH6zJNrM2AV0s6UNTKANybXsO22JlKRHdR6uPzHbE6
	 5ZZOJmMHEJDVw==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v12 25/37] dma-pool: Use CoCo shared allocation helpers for atomic pools
Date: Wed, 16 Dec 2026 11:07:55 +0530
Message-ID: <20261216053807.127524-26-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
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

Use dma_alloc_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED for shared
CMA allocations and alloc_cc_shared() for buddy fallback. Obtain the
actual CMA allocation size from dma_alloc_contiguous() and the shared
buddy allocation size through cc_shared_alloc_size(). Use that size for
mapping, pool registration and accounting.

Atomic DMA pools never free their backing memory, so there is no need to
track whether an allocation came from CMA.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/pool.c | 85 +++++++++++++++++++++++++++++------------------
 1 file changed, 53 insertions(+), 32 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 088149b99103..372183bde445 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -4,12 +4,12 @@
  * Copyright (C) 2020 Google LLC
  */
 #include <linux/cma.h>
+#include <linux/cc_shared.h>
 #include <linux/debugfs.h>
 #include <linux/dma-map-ops.h>
 #include <linux/dma-direct.h>
 #include <linux/init.h>
 #include <linux/genalloc.h>
-#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/workqueue.h>
 #include <linux/cc_platform.h>
@@ -82,46 +82,68 @@ static bool cma_in_zone(gfp_t gfp)
 	return true;
 }
 
+static struct page *atomic_pool_alloc_single(struct dma_gen_pool *dma_pool,
+		unsigned int order, gfp_t gfp, bool *from_cma, size_t *alloc_size)
+{
+	size_t size = PAGE_SIZE << order;
+	unsigned long attrs = 0;
+	struct page *page;
+	void *addr;
+
+	*from_cma = false;
+
+	if (dma_pool->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+
+	if (cma_in_zone(gfp)) {
+		page = dma_alloc_contiguous(NULL, size, gfp, attrs, &size);
+		if (page) {
+			*from_cma = true;
+			*alloc_size = size;
+			return page;
+		}
+	}
+
+	if (dma_pool->cc_shared) {
+		addr = alloc_cc_shared(gfp | __GFP_NOWARN, size);
+		if (!addr)
+			return NULL;
+
+		*alloc_size = cc_shared_alloc_size(addr);
+		return virt_to_page(addr);
+	}
+
+	page = alloc_pages(gfp | __GFP_NOWARN, order);
+	if (page)
+		*alloc_size = size;
+
+	return page;
+}
+
 static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			      gfp_t gfp)
 {
+	unsigned long attrs = 0;
 	unsigned int order;
 	struct page *page = NULL;
-	bool leak_pages = false;
+	bool from_cma;
 	void *addr;
 	int ret = -ENOMEM;
 	pgprot_t prot __maybe_unused;
 
+	if (dma_pool->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
+
 	/* Cannot allocate larger than MAX_PAGE_ORDER */
 	order = min(get_order(pool_size), MAX_PAGE_ORDER);
 
 	do {
-		pool_size = 1 << (PAGE_SHIFT + order);
-		if (cma_in_zone(gfp))
-			page = dma_alloc_from_contiguous(NULL, 1 << order,
-							 order, 0, false);
-		if (!page)
-			page = alloc_pages(gfp | __GFP_NOWARN, order);
+		page = atomic_pool_alloc_single(dma_pool, order, gfp, &from_cma,
+						&pool_size);
 	} while (!page && order-- > 0);
 	if (!page)
 		goto out;
 
-	/*
-	 * Memory in the atomic DMA pools must be unencrypted, the pools do not
-	 * shrink so no re-encryption occurs in dma_direct_free().
-	 */
-	if (dma_pool->cc_shared) {
-		ret = set_memory_decrypted((unsigned long)page_to_virt(page),
-					   1 << order);
-		/*
-		 * On failure the encryption state of the pages is unknown,
-		 * so they must not be returned to the page allocator or CMA.
-		 * Leak them intentionally.
-		 */
-		if (ret)
-			goto out;
-	}
-
 	arch_dma_prep_coherent(page, pool_size);
 
 #ifdef CONFIG_DMA_DIRECT_REMAP
@@ -134,7 +156,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 			__builtin_return_address(0));
 	if (!addr) {
 		ret = -ENOMEM;
-		goto encrypt_pages;
+		goto free_pages;
 	}
 #else
 	addr = page_to_virt(page);
@@ -150,14 +172,13 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 remove_mapping:
 #ifdef CONFIG_DMA_DIRECT_REMAP
 	dma_common_free_remap(addr, pool_size);
-encrypt_pages:
+free_pages:
 #endif
-	if (dma_pool->cc_shared &&
-	    set_memory_encrypted((unsigned long)page_to_virt(page), 1 << order))
-		leak_pages = true;
-
-	if (!leak_pages &&
-	    !dma_release_from_contiguous(NULL, page, 1 << order))
+	if (from_cma)
+		dma_free_contiguous(NULL, page, pool_size, attrs);
+	else if (dma_pool->cc_shared)
+		free_cc_shared(page_to_virt(page));
+	else
 		__free_pages(page, order);
 out:
 	return ret;
-- 
2.43.0

