Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399917;
	b=drIyLXT/hKNrqsDwoBf8ABavDNV4zUiBiHH3NzHkpwbHoHFAVwvUvawo8pueg1Nwk1U3
	 aVK3Cw0ZIe9J+I0mwtunVCuoByXhzAtqXqCEL0Erc82HJXcZJ0P9L50TOHTHTDGD+D1H2
	 kviMBL/mbOCn16df5ZzRIGCJd3YCP+qBzS3xDMUbr7Z/CUU4yya4Xv5bN3c57XxrRwqcG
	 AsjSdQj83ezDzZO8FiETtLtqo5rm/3nztHZcVhssTlBA0ptKs5kuXlOsn2PMk6ld46jGG
	 XWV7hWfaSQHOxesG24XK+tlWlWvMf1XYUTsRP+5PXgylsB+iXqNfAwpBdxMTk6+ubSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399917;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uvVQbIT8Jt/ERvJK4apn/BspCaQrtR9Nb/kdjU5Ady8=;
	b=JGzMP+WAZHukEtSvdx85n5bqA3C+gZtRDdqXdmT7aJD0NhgidvMo4YjpbwKYzg4WU4do
	 652Pj4ZGyAQIoDJM3TdDkchOwitOlIppGEQrQyUEl0m+nvBu+7e6y++PsVOR3rZ2vp4Sp
	 fs+kqrdI0EEaZnprFCjHlGrqcAiKthwBMy96XLshc3AYL49rTeqWazfKmganVqIuo15i1
	 1xLm9Js1DgbVem0602Xoq5RJEPDRna29mJPlSZNS6BmPCDkwOZihCoEScEGOvpUVnP+Yx
	 cBzUOdZEomfehh/9G2PZedDEIg2oRMZAAsNKaQpS7mm6ItndVdeR++ksCHeJEyjgI6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lyd1FIfB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FBED606A31F;
	Wed, 16 Dec 2026 05:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lyd1FIfB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 446091F0156C;
	Wed, 16 Dec 2026 05:45:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399917;
	bh=uvVQbIT8Jt/ERvJK4apn/BspCaQrtR9Nb/kdjU5Ady8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lyd1FIfB59WVB2XQ6Gvv00T4YoO7K0yVe4uTjZ/XNTlLqBVOVaWENQnGtBhmTFVQH
	 kiGJftM0fREOV90qrnBawHXGiIjycRXjUsYob1ASrg0ws91Hiub8Ra5NoZjl9v9BPY
	 VYnliT04AyYXu+sFLc75jKsDEgnjh5+Ab43ZNfWT16FcygxopSRWLFSvIByv28N16E
	 dvhy5MN0095E9qcuFkFhd0M2UZzN6oVxzry3GMEUJTNbIPaviRj/K/yIu4cso7E2OO
	 EWwPHCNCEBmzUxgTkU7asKXcTwlpNOGNbK16QmXjVanoe4DhqOJzh9Jx+qQwb0LR50
	 3ZT2CUf11g5JQ==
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
Subject: [PATCH v12 28/37] dma-direct: Use CoCo shared allocation and release
Date: Wed, 16 Dec 2026 11:07:58 +0530
Message-ID: <20261216053807.127524-29-aneesh.kumar@kernel.org>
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

Use dma_alloc_contiguous() with __DMA_ATTR_ALLOC_CC_SHARED for CMA
allocations and alloc_cc_shared_node() for shared buddy fallback. Leave
allocation-size rounding to these helpers.

Have __dma_direct_free_pages() identify CMA allocations before selecting
the release path. Release CMA allocations through dma_free_contiguous()
with matching attributes, shared buddy allocations through
free_cc_shared(), and ordinary buddy allocations through
free_pages_exact().

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/direct.c | 128 +++++++++++++++-----------------------------
 1 file changed, 43 insertions(+), 85 deletions(-)

diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 16c3144004ad..eb8612fa5b1c 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -11,10 +11,10 @@
 #include <linux/scatterlist.h>
 #include <linux/pfn.h>
 #include <linux/vmalloc.h>
-#include <linux/set_memory.h>
 #include <linux/slab.h>
 #include <linux/pci-p2pdma.h>
 #include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 
 #include "direct.h"
 
@@ -81,26 +81,6 @@ bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
 		min_not_zero(dev->coherent_dma_mask, dev->bus_dma_limit);
 }
 
-static int dma_set_decrypted(struct device *dev, void *vaddr, size_t size)
-{
-	int ret;
-
-	ret = set_memory_decrypted((unsigned long)vaddr, PFN_UP(size));
-	if (ret)
-		pr_warn_ratelimited("leaking DMA memory that can't be decrypted\n");
-	return ret;
-}
-
-static int dma_set_encrypted(struct device *dev, void *vaddr, size_t size)
-{
-	int ret;
-
-	ret = set_memory_encrypted((unsigned long)vaddr, PFN_UP(size));
-	if (ret)
-		pr_warn_ratelimited("leaking DMA memory that can't be re-encrypted\n");
-	return ret;
-}
-
 static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
 		unsigned long attrs)
 {
@@ -114,17 +94,22 @@ static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
 	return page;
 }
 
-/* Backing can come from CMA or the exact-size buddy fallback. */
 static void __dma_direct_free_pages(struct device *dev, struct page *page,
 		size_t size, unsigned long attrs)
 {
-	dma_free_contiguous(dev, page, size, attrs);
+	if (dma_is_cma_page(dev, page))
+		dma_free_contiguous(dev, page, size, attrs);
+	else if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
+		free_cc_shared(page_address(page));
+	else
+		free_pages_exact(page_address(page), size);
 }
 
 static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
-		gfp_t gfp, bool allow_highmem)
+		gfp_t gfp, bool allow_highmem, unsigned long attrs)
 {
 	int node = dev_to_node(dev);
+	bool shared = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
 	struct page *page;
 	u64 phys_limit;
 	void *va;
@@ -132,18 +117,28 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 	WARN_ON_ONCE(!PAGE_ALIGNED(size));
 
 	gfp |= dma_direct_optimal_gfp_mask(dev, &phys_limit);
-	page = dma_alloc_contiguous(dev, size, gfp, 0, NULL);
+	page = dma_alloc_contiguous(dev, size, gfp, attrs, NULL);
 	if (page) {
 		if (dma_coherent_ok(dev, page_to_phys(page), size) &&
 		    (allow_highmem || !PageHighMem(page)))
 			return page;
 
-		__dma_direct_free_pages(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, attrs);
 	}
 
-	while ((va = alloc_pages_exact_nid(node, size, gfp)) &&
-	       !dma_coherent_ok(dev, virt_to_phys(va), size)) {
-		free_pages_exact(va, size);
+	for (;;) {
+		if (shared)
+			va = alloc_cc_shared_node(node, gfp, size);
+		else
+			va = alloc_pages_exact_nid(node, size, gfp);
+
+		if (!va || dma_coherent_ok(dev, virt_to_phys(va), size))
+			break;
+
+		if (shared)
+			free_cc_shared(va);
+		else
+			free_pages_exact(va, size);
 
 		if (IS_ENABLED(CONFIG_ZONE_DMA32) &&
 		    phys_limit < DMA_BIT_MASK(64) &&
@@ -209,7 +204,7 @@ static void *dma_direct_alloc_no_mapping(struct device *dev, size_t size,
 {
 	struct page *page;
 
-	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO, true);
+	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO, true, 0);
 	if (!page)
 		return NULL;
 
@@ -309,8 +304,12 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		return NULL;
 	}
 
-	/* we always manually zero the memory once we are done */
-	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO, allow_highmem);
+	/*
+	 * Private allocations are zeroed below; shared allocators return zeroed
+	 * memory.
+	 */
+	page = __dma_direct_alloc_pages(dev, size, gfp & ~__GFP_ZERO,
+					allow_highmem, attrs);
 	if (!page)
 		return NULL;
 
@@ -325,14 +324,6 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		set_uncached = false;
 	}
 
-	if (mark_mem_decrypt) {
-		void *lm_addr;
-
-		lm_addr = page_address(page);
-		if (set_memory_decrypted((unsigned long)lm_addr, PFN_UP(size)))
-			goto out_leak_pages;
-	}
-
 	if (remap) {
 		pgprot_t prot = dma_pgprot(dev, PAGE_KERNEL, attrs);
 
@@ -343,7 +334,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		cpu_addr = dma_common_contiguous_remap(page, size, prot,
 					__builtin_return_address(0));
 		if (!cpu_addr)
-			goto out_encrypt_pages;
+			goto out_free_pages;
 	} else {
 		cpu_addr = page_address(page);
 	}
@@ -370,15 +361,10 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	if (remap)
 		dma_common_free_remap(cpu_addr, size);
 
-out_encrypt_pages:
-	if (mark_mem_decrypt &&
-	    dma_set_encrypted(dev, page_address(page), size))
-		goto out_leak_pages;
-
+out_free_pages:
 	if (!swiotlb_free(dev, page, size))
-		__dma_direct_free_pages(dev, page, size, 0);
-	return NULL;
-out_leak_pages:
+		__dma_direct_free_pages(dev, page, size, attrs);
+
 	return NULL;
 }
 
@@ -386,7 +372,6 @@ void dma_direct_free(struct device *dev, size_t size,
 		void *cpu_addr, dma_addr_t dma_addr, unsigned long attrs)
 {
 	phys_addr_t phys;
-	bool mark_mem_encrypted = false;
 	struct io_tlb_pool *swiotlb_pool;
 	unsigned int page_order = get_order(size);
 
@@ -397,9 +382,6 @@ void dma_direct_free(struct device *dev, size_t size,
 	if (force_dma_unencrypted(dev))
 		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
-	if (attrs & __DMA_ATTR_ALLOC_CC_SHARED)
-		mark_mem_encrypted = true;
-
 	if (dma_direct_use_no_mapping(dev, attrs)) {
 		/* cpu_addr is a struct page cookie, not a kernel address */
 		__dma_direct_free_pages(dev, cpu_addr, size, 0);
@@ -427,10 +409,6 @@ void dma_direct_free(struct device *dev, size_t size,
 
 	phys = dma_to_phys(dev, dma_addr);
 	swiotlb_pool = swiotlb_find_pool(dev, phys);
-	if (swiotlb_pool)
-		/* Swiotlb doesn't need a page attribute update on free */
-		mark_mem_encrypted = false;
-
 	if (is_vmalloc_addr(cpu_addr)) {
 		vunmap(cpu_addr);
 	} else {
@@ -438,21 +416,11 @@ void dma_direct_free(struct device *dev, size_t size,
 			arch_dma_clear_uncached(cpu_addr, size);
 	}
 
-	if (mark_mem_encrypted) {
-		void *lm_addr;
-
-		lm_addr = phys_to_virt(phys);
-		if (set_memory_encrypted((unsigned long)lm_addr, PFN_UP(size))) {
-			pr_warn_ratelimited("leaking DMA memory that can't be re-encrypted\n");
-			return;
-		}
-	}
-
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
 		__dma_direct_free_pages(dev, dma_direct_to_page(dev, dma_addr),
-					size, 0);
+					size, attrs);
 }
 
 struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
@@ -482,38 +450,34 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 		goto setup_page;
 	}
 
-	page = __dma_direct_alloc_pages(dev, size, gfp, false);
+	page = __dma_direct_alloc_pages(dev, size, gfp, false, attrs);
 	if (!page)
 		return NULL;
 
 	cpu_addr = page_address(page);
 setup_page:
-	if (mark_mem_decrypt) {
-		if (dma_set_decrypted(dev, cpu_addr, size))
-			goto out_leak_pages;
-	} else {
+	if (!mark_mem_decrypt)
 		memset(cpu_addr, 0, size);
-	}
 
 	*dma_handle = phys_to_dma_direct(dev, page_to_phys(page),
 					 attrs & __DMA_ATTR_ALLOC_CC_SHARED);
 	return page;
-out_leak_pages:
-	return NULL;
 }
 
 void dma_direct_free_pages(struct device *dev, size_t size,
 		struct page *page, dma_addr_t dma_addr,
 		enum dma_data_direction dir)
 {
+	unsigned long attrs = 0;
 	phys_addr_t phys;
-	void *vaddr = page_address(page);
 	struct io_tlb_pool *swiotlb_pool;
+
 	/*
 	 * if the device had requested for an unencrypted buffer,
 	 * convert it to encrypted on free
 	 */
-	bool mark_mem_encrypted = force_dma_unencrypted(dev);
+	if (force_dma_unencrypted(dev))
+		attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
 
 	/* If page is not from an atomic pool, dma_free_from_pool_page() fails */
 	if (IS_ENABLED(CONFIG_DMA_COHERENT_POOL) &&
@@ -522,16 +486,10 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 
 	phys = page_to_phys(page);
 	swiotlb_pool = swiotlb_find_pool(dev, phys);
-	if (swiotlb_pool)
-		mark_mem_encrypted = false;
-
-	if (mark_mem_encrypted && dma_set_encrypted(dev, vaddr, size))
-		return;
-
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		__dma_direct_free_pages(dev, page, size, 0);
+		__dma_direct_free_pages(dev, page, size, attrs);
 }
 
 #if defined(CONFIG_ARCH_HAS_SYNC_DMA_FOR_DEVICE) || \
-- 
2.43.0

