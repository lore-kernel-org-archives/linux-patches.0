Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399932;
	b=JLtWitwqtTtNLhX2nI/mWOLatJjRkocmlEjUiwT+GEPZpNvdMcd4uqjIP2s8pRX9l9Jd
	 yXJY+KYSb481Vm4KruHm0t4fZfUX5BkBhUSLFegtzdvAGUnvykubeNSwS/SErWXguZM8p
	 LvkuhrAk1ozEd/uNRbQqlo1spfhRvaRzdbrEWQNJkeagh5HVpQa63ylZewZj0zBh/vdh/
	 ladyqEsmr2TF9KqrIpjOdjuamMA9jLjoZdUvG73LVaoYYDcYwcn5p9CT9Hs3lxNcjBVgw
	 PeNRLKA/PNQw6XKGs0uc9yQvI0ENl3kUnGNU0MibO/NGgzETNjKpslrBgKYmcGTRQ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BWPZkRsqgytX82J3ry9wsENCJqTzhCeSDGnPhzVsWtA=;
	b=clQAJZT3CI8tgHDguJatIeZxiE5oTiMMe7y/yinJZj+dckaw3rIl7Y2pEBiROkDFflku
	 vWGGi8ctfAEwDIsJr3TeVHH6A2npxOd3qvEa1vJO3rMryhYPPOQGe4bD2U/pgcCBC4Dnj
	 qHbgJ0Exc/i5aSBftp2bXPEz9kRVkIIXMXIVyKn5c5yiEaCTHz1BN5NE4dWGUss7hsTau
	 e9c7XYplupvexrU7pExVdz3vYASD1T21e8FYr0xECqGsBNpHa2cazk5NRUHCa0xd5jPww
	 ly6XhXrC8S6vaPB1tsRtINvcWLIUPI/njyZwM6dCpVzgNCY4uhDTkkSWM7cGdp+Y6XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8pNox3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 678BA606A322;
	Wed, 16 Dec 2026 05:45:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ec8pNox3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E625D1F01566;
	Wed, 16 Dec 2026 05:45:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399932;
	bh=BWPZkRsqgytX82J3ry9wsENCJqTzhCeSDGnPhzVsWtA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ec8pNox3HmCCfV2I4TWvTGIrqyBy1c0AtsoTs13cGftqBJX2q0QsSzETqCdYl77yl
	 6HZIjnzBRLFAROx/++o6hewbS/ilDRTRA19z5o31doHFjDCiOUcJXIccJWbm5jjHi2
	 hpsRPfNxyi+xvxKZh/Fb+g8h/384bdb1GWdLILFYOTlzJWJNX5C71f6mNzQ4wDf338
	 97rip8B+2PnMgk80vz0OOGtXMyxmosCAy5TfWqnuYOnEo1rQHxAHgtMc59kJHiSi2b
	 xJQvIL9n6QG6VF7GCUwWNY1Nzcz7v1//D42Mn2koNOCZpLp8FeHK+jIv9hsPd8IrhT
	 GEPeILDhFHCJw==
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
Subject: [PATCH v12 29/37] swiotlb: Use the shared allocator for dynamic pools
Date: Wed, 16 Dec 2026 11:07:59 +0530
Message-ID: <20261216053807.127524-30-aneesh.kumar@kernel.org>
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

Allocate shared buddy pages with alloc_cc_shared() and release them with
free_cc_shared(), leaving sharing-granule rounding and memory
transitions to the common helpers.

Return the usable allocation size through swiotlb_alloc_tlb() and use it
for pool capacity and slot metadata. This allows SWIOTLB to use the
extra space from allocation rounding.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 80 +++++++++++++++++++++++++++-----------------
 1 file changed, 50 insertions(+), 30 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 786954bc5e6a..14c5ecfad1dc 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -22,6 +22,7 @@
 
 #include <linux/cache.h>
 #include <linux/cc_platform.h>
+#include <linux/cc_shared.h>
 #include <linux/ctype.h>
 #include <linux/debugfs.h>
 #include <linux/dma-direct.h>
@@ -711,42 +712,49 @@ void __init swiotlb_exit(void)
  * @bytes:	Size of the buffer.
  * @phys_limit:	Maximum allowed physical address of the buffer.
  * @attrs:	DMA attributes for the allocation.
+ * @alloc_size: Receives the actual allocation size on success.
  *
- * Allocate pages from the buddy allocator. If successful, make the allocated
- * pages decrypted that they can be used for DMA.
+ * Allocate private or shared pages from the buddy allocator.
  *
- * Return: Decrypted pages, %NULL on allocation failure, or ERR_PTR(-EAGAIN)
+ * Return: Allocated pages, %NULL on allocation failure, or ERR_PTR(-EAGAIN)
  * if the allocated physical address was above @phys_limit.
  */
 static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
-		u64 phys_limit, unsigned long attrs)
+		u64 phys_limit, unsigned long attrs, size_t *alloc_size)
 {
-	unsigned int order = get_order(bytes);
 	bool cc_shared = attrs & __DMA_ATTR_ALLOC_CC_SHARED;
+	unsigned int order = get_order(bytes);
 	struct page *page;
 	phys_addr_t paddr;
 	void *vaddr;
 
-	page = alloc_pages(gfp, order);
-	if (!page)
-		return NULL;
+	if (cc_shared) {
+		vaddr = alloc_cc_shared(gfp, bytes);
+		if (!vaddr)
+			return NULL;
+
+		page = virt_to_page(vaddr);
+		bytes = cc_shared_alloc_size(vaddr);
+	} else {
+		page = alloc_pages(gfp, order);
+		if (!page)
+			return NULL;
+
+		bytes = PAGE_SIZE << order;
+	}
 
 	paddr = page_to_phys(page);
-	if (paddr + bytes - 1 > phys_limit) {
-		__free_pages(page, order);
+	if (paddr > phys_limit || bytes - 1 > phys_limit - paddr) {
+		if (cc_shared)
+			free_cc_shared(vaddr);
+		else
+			__free_pages(page, order);
+
 		return ERR_PTR(-EAGAIN);
 	}
 
-	vaddr = phys_to_virt(paddr);
-	if (cc_shared && set_memory_decrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		goto error;
+	*alloc_size = bytes;
 	return page;
-
-error:
-	/* Intentional leak if pages cannot be encrypted again. */
-	if (cc_shared && !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		__free_pages(page, order);
-	return NULL;
 }
 
 /**
@@ -757,15 +765,19 @@ static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
  * @phys_limit:	Maximum allowed physical address of the buffer.
  * @gfp:	GFP flags for the allocation.
  * @vaddr:	Receives the virtual address for the allocated buffer.
+ * @alloc_size: Returns the usable buffer size on success.
  *
  * Return: Allocated pages, or %NULL on allocation failure.
  */
 static struct page *swiotlb_alloc_tlb(struct device *dev,
 		struct io_tlb_mem *mem, size_t bytes,
-		u64 phys_limit, gfp_t gfp, void **vaddr)
+		u64 phys_limit, gfp_t gfp, void **vaddr, size_t *alloc_size)
 {
 	struct page *page;
-	unsigned long attrs = mem->cc_shared ? __DMA_ATTR_ALLOC_CC_SHARED : 0;
+	unsigned long attrs = 0;
+
+	if (mem->cc_shared)
+		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
 
 	*vaddr = NULL;
 	/*
@@ -777,8 +789,12 @@ static struct page *swiotlb_alloc_tlb(struct device *dev,
 		if (!IS_ENABLED(CONFIG_DMA_COHERENT_POOL))
 			return NULL;
 
-		return dma_alloc_from_pool(dev, bytes, vaddr, gfp,
-					   attrs, dma_coherent_ok);
+		page = dma_alloc_from_pool(dev, bytes, vaddr, gfp, attrs,
+					   dma_coherent_ok);
+		if (page)
+			*alloc_size = bytes;
+
+		return page;
 	}
 
 	gfp &= ~GFP_ZONEMASK;
@@ -787,7 +803,8 @@ static struct page *swiotlb_alloc_tlb(struct device *dev,
 	else if (phys_limit <= DMA_BIT_MASK(32))
 		gfp |= __GFP_DMA32;
 
-	while (IS_ERR(page = alloc_dma_pages(gfp, bytes, phys_limit, attrs))) {
+	while (IS_ERR(page = alloc_dma_pages(gfp, bytes, phys_limit, attrs,
+					     alloc_size))) {
 		if (IS_ENABLED(CONFIG_ZONE_DMA32) &&
 		    phys_limit < DMA_BIT_MASK(64) &&
 		    !(gfp & (__GFP_DMA32 | __GFP_DMA)))
@@ -817,9 +834,9 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
 	    dma_free_from_pool(NULL, vaddr, bytes))
 		return;
 
-	/* Intentional leak if pages cannot be encrypted again. */
-	if (!cc_shared ||
-	    !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
+	if (cc_shared)
+		free_cc_shared(vaddr);
+	else
 		__free_pages(virt_to_page(vaddr), get_order(bytes));
 }
 
@@ -834,8 +851,9 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
  * @gfp:	GFP flags for the allocations.
  *
  * Allocate and initialize a new IO TLB memory pool. The actual number of
- * slabs may be reduced if allocation of @nslabs fails. If even
- * @minslabs cannot be allocated, this function fails.
+ * slabs may be reduced if allocation of @nslabs fails, or increased to use
+ * allocation padding. If even @minslabs cannot be allocated, this function
+ * fails.
  *
  * Return: New memory pool, or %NULL on allocation failure.
  */
@@ -865,7 +883,7 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 
 	tlb_size = nslabs << IO_TLB_SHIFT;
 	while (!(tlb = swiotlb_alloc_tlb(dev, mem, tlb_size,
-					 phys_limit, gfp, &tlb_vaddr))) {
+					 phys_limit, gfp, &tlb_vaddr, &tlb_size))) {
 		if (nslabs <= minslabs)
 			goto error_tlb;
 		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
@@ -873,6 +891,8 @@ static struct io_tlb_pool *swiotlb_alloc_pool(struct device *dev,
 		tlb_size = nslabs << IO_TLB_SHIFT;
 	}
 
+	nslabs = tlb_size >> IO_TLB_SHIFT;
+
 	slot_order = get_order(array_size(sizeof(*pool->slots), nslabs));
 	pool->slots = (struct io_tlb_slot *)
 		__get_free_pages(gfp, slot_order);
-- 
2.43.0

