Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399816;
	b=b5QD6/ouktHF18HugmAGvAJdh0mxm7pZWxT24GlhwFtuUL81PSgzNFKDb+SK+0tDgZbx
	 7O1tF7YGoDbA08r+HaSuU252WTs7LAH+sCXH2W0XA65gQoUcGG5qdAiIZJJ8yLiorRTaI
	 enLERV1+LLhGOCuFnWb5BVQKAa0zPgXVrbs8LOegn2BPeD49cKZYa746IDVtceaTn0rzl
	 /7ImTOe17x3AjMfzCGvPROFktstr+h82U+S2LhYdRQYyHTF/o5QKbfmru0C5/gKRjePyD
	 0lJf/o4Z1mzLipxTnfYX2PBcRGFhdxQcrQkNns9D6nU9eCNa5W3PBb5vkuyZUZXFe4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TZbOog4z3EPahI4jQWUJR37C6jk05iyQhj6ZegQ7XU8=;
	b=oEw/rDkyKmbc28DE1j6l5+aMD3s1bo94klDSaWfFbMm/uI4itAtsiHRqtQUEH9/dtXuM
	 UkHQVIBKn6qm+qdxhWgyq9yQStDfLDpEFwhmnZa2lAavbk6CwPV1KTeXqXj71gGchQofK
	 4YGHGx6k5s6++WLlcyBiQtQ+D1dsBRIyr2sCZtiwnlJIeR+yXgKaqfWnfoyO0RndsNaNW
	 EJT+MzRWQpKlZUCyqxI2E3LNmKAXYPyjyeR4tPMNGKpQ9rOBBK8bWijg9vlaEX30gJmXE
	 thhT8u3qv6Zq30/ARDS3omMZQL8BKa3Yod6+5NRKBwGXnm+UQ16Drf0J9hUbcXimM3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asmHvKjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ABEF606A321;
	Wed, 16 Dec 2026 05:43:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=asmHvKjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 647391F01567;
	Wed, 16 Dec 2026 05:43:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399815;
	bh=TZbOog4z3EPahI4jQWUJR37C6jk05iyQhj6ZegQ7XU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=asmHvKjmpKBvcVFa0ZTRvp4SUbHL3q1VvOIGPnjlh8ekT/PTMGgo4XWgrmZyEK4xk
	 gZKeiezAwxaV3clYUjepAb0U8iPayBSwicLRpXB8Ja1jt/edpIwcMm98/GLx133IxV
	 mTT5nFzIqG0/SF6IRIOXnrj5igr2nxJ87RTzkZSRL5u9eATl556uJyhecTm3PnPvth
	 KSKqV1umX2e4dLmlDVc2u50mZEEduSK0zbO+jJQxZ7291ex0SWAtAgWYUdiNj6Ukgd
	 ITzqteODoEVd7oE+jyjdEB0Dym9ZbX7GQ0EVv0VpWe2CNu2AvPG4KYPgazuWAsz8rY
	 0xXKbv8gwOOOg==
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
Subject: [PATCH v12 21/37] dma-contiguous: Prepare allocation and free interfaces for shared memory
Date: Wed, 16 Dec 2026 11:07:51 +0530
Message-ID: <20261216053807.127524-22-aneesh.kumar@kernel.org>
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

Add a DMA attributes argument to dma_alloc_from_contiguous(),
dma_alloc_contiguous() and dma_free_contiguous(). Later patches use the
attributes to select shared memory and enforce shared-memory alignment.

Add an optional output to dma_alloc_contiguous() for the actual
allocation size. A follow-up patch uses it to let atomic pools use the
whole allocation without repeating sharing-granule rounding. Existing
callers pass NULL. Set the output only on successful allocation.

Cc: Robin Murphy <robin.murphy@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/arm/mm/dma-mapping.c   |  5 ++--
 drivers/iommu/dma-iommu.c   |  6 ++---
 include/linux/dma-map-ops.h | 15 ++++++-----
 kernel/dma/contiguous.c     | 54 ++++++++++++++++++++++++-------------
 kernel/dma/direct.c         | 13 ++++-----
 kernel/dma/ops_helpers.c    |  6 ++---
 kernel/dma/pool.c           |  2 +-
 kernel/kexec_file.c         |  3 ++-
 8 files changed, 64 insertions(+), 40 deletions(-)

diff --git a/arch/arm/mm/dma-mapping.c b/arch/arm/mm/dma-mapping.c
index fb2eb0ed7bb8..22888880b832 100644
--- a/arch/arm/mm/dma-mapping.c
+++ b/arch/arm/mm/dma-mapping.c
@@ -398,7 +398,8 @@ static void *__alloc_from_contiguous(struct device *dev, size_t size,
 	struct page *page;
 	void *ptr = NULL;
 
-	page = dma_alloc_from_contiguous(dev, count, order, gfp & __GFP_NOWARN);
+	page = dma_alloc_from_contiguous(dev, count, order, 0,
+					 gfp & __GFP_NOWARN);
 	if (!page)
 		return NULL;
 
@@ -866,7 +867,7 @@ static struct page **__iommu_alloc_buffer(struct device *dev, size_t size,
 		unsigned long order = get_order(size);
 		struct page *page;
 
-		page = dma_alloc_from_contiguous(dev, count, order,
+		page = dma_alloc_from_contiguous(dev, count, order, 0,
 						 gfp & __GFP_NOWARN);
 		if (!page)
 			goto error;
diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 78742aeba932..cc45449d9d9b 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -1627,7 +1627,7 @@ static void __iommu_dma_free(struct device *dev, size_t size, void *cpu_addr)
 	if (pages)
 		__iommu_dma_free_pages(pages, count);
 	if (page)
-		dma_free_contiguous(dev, page, alloc_size);
+		dma_free_contiguous(dev, page, alloc_size, 0);
 }
 
 void iommu_dma_free(struct device *dev, size_t size, void *cpu_addr,
@@ -1646,7 +1646,7 @@ static void *iommu_dma_alloc_pages(struct device *dev, size_t size,
 	struct page *page = NULL;
 	void *cpu_addr;
 
-	page = dma_alloc_contiguous(dev, alloc_size, gfp);
+	page = dma_alloc_contiguous(dev, alloc_size, gfp, 0, NULL);
 	if (!page) {
 		cpu_addr = alloc_pages_exact_nid(node, alloc_size, gfp);
 		if (!cpu_addr)
@@ -1672,7 +1672,7 @@ static void *iommu_dma_alloc_pages(struct device *dev, size_t size,
 	memset(cpu_addr, 0, alloc_size);
 	return cpu_addr;
 out_free_pages:
-	dma_free_contiguous(dev, page, alloc_size);
+	dma_free_contiguous(dev, page, alloc_size, 0);
 	return NULL;
 }
 
diff --git a/include/linux/dma-map-ops.h b/include/linux/dma-map-ops.h
index afaf2c12189b..7bf99f837bbf 100644
--- a/include/linux/dma-map-ops.h
+++ b/include/linux/dma-map-ops.h
@@ -99,11 +99,13 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
 		phys_addr_t limit, struct cma **res_cma, bool fixed);
 
 struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
-				       unsigned int order, bool no_warn);
+		unsigned int order, unsigned long attrs, bool no_warn);
 bool dma_release_from_contiguous(struct device *dev, struct page *pages,
 				 int count);
-struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp);
-void dma_free_contiguous(struct device *dev, struct page *page, size_t size);
+struct page *dma_alloc_contiguous(struct device *dev, size_t size,
+		gfp_t gfp, unsigned long attrs, size_t *alloc_size);
+void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
+		unsigned long attrs);
 
 void dma_contiguous_early_fixup(phys_addr_t base, unsigned long size);
 #else /* CONFIG_DMA_CMA */
@@ -125,7 +127,7 @@ static inline int dma_contiguous_reserve_area(phys_addr_t size,
 	return -ENOSYS;
 }
 static inline struct page *dma_alloc_from_contiguous(struct device *dev,
-		size_t count, unsigned int order, bool no_warn)
+		size_t count, unsigned int order, unsigned long attrs, bool no_warn)
 {
 	return NULL;
 }
@@ -136,12 +138,13 @@ static inline bool dma_release_from_contiguous(struct device *dev,
 }
 /* Use fallback alloc() and free() when CONFIG_DMA_CMA=n */
 static inline struct page *dma_alloc_contiguous(struct device *dev, size_t size,
-		gfp_t gfp)
+		gfp_t gfp, unsigned long attrs, size_t *alloc_size)
 {
 	return NULL;
 }
+
 static inline void dma_free_contiguous(struct device *dev, struct page *page,
-		size_t size)
+		size_t size, unsigned long attrs)
 {
 	free_pages_exact(page_address(page), size);
 }
diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index 90937dc7c627..70fb55392e65 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -358,6 +358,7 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
  * @dev:   Pointer to device for which the allocation is performed.
  * @count: Requested number of pages.
  * @align: Requested alignment of pages (in PAGE_SIZE order).
+ * @attrs: DMA allocation attributes.
  * @no_warn: Avoid printing message about failed allocation.
  *
  * This function allocates memory buffer for specified device. It uses
@@ -366,7 +367,7 @@ int __init dma_contiguous_reserve_area(phys_addr_t size, phys_addr_t base,
  * function.
  */
 struct page *dma_alloc_from_contiguous(struct device *dev, size_t count,
-				       unsigned int align, bool no_warn)
+		unsigned int align, unsigned long attrs, bool no_warn)
 {
 	if (align > CONFIG_CMA_ALIGNMENT)
 		align = CONFIG_CMA_ALIGNMENT;
@@ -397,22 +398,8 @@ static struct page *cma_alloc_aligned(struct cma *cma, size_t size, gfp_t gfp)
 	return cma_alloc(cma, size >> PAGE_SHIFT, align, gfp & __GFP_NOWARN);
 }
 
-/**
- * dma_alloc_contiguous() - allocate contiguous pages
- * @dev:   Pointer to device for which the allocation is performed.
- * @size:  Requested allocation size.
- * @gfp:   Allocation flags.
- *
- * tries to use device specific contiguous memory area if available, or it
- * tries to use per-numa cma, if the allocation fails, it will fallback to
- * try default global one.
- *
- * Note that it bypass one-page size of allocations from the per-numa and
- * global area as the addresses within one page are always contiguous, so
- * there is no need to waste CMA pages for that kind; it also helps reduce
- * fragmentations.
- */
-struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
+static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
+		gfp_t gfp, unsigned long attrs)
 {
 #ifdef CONFIG_DMA_NUMA_CMA
 	int nid = dev_to_node(dev);
@@ -443,18 +430,49 @@ struct page *dma_alloc_contiguous(struct device *dev, size_t size, gfp_t gfp)
 	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
 }
 
+/**
+ * dma_alloc_contiguous() - allocate contiguous pages
+ * @dev:   Pointer to device for which the allocation is performed.
+ * @size:  Requested allocation size.
+ * @gfp:   Allocation flags.
+ * @attrs: DMA allocation attributes.
+ * @alloc_size: Optional output for the actual allocation size, set only on success.
+ *
+ * tries to use device specific contiguous memory area if available, or it
+ * tries to use per-numa cma, if the allocation fails, it will fallback to
+ * try default global one.
+ *
+ * Note that it bypass one-page size of allocations from the per-numa and
+ * global area as the addresses within one page are always contiguous, so
+ * there is no need to waste CMA pages for that kind; it also helps reduce
+ * fragmentations.
+ */
+struct page *dma_alloc_contiguous(struct device *dev, size_t size,
+		gfp_t gfp, unsigned long attrs, size_t *alloc_size)
+{
+	struct page *page;
+
+	page = __dma_alloc_contiguous(dev, size, gfp, attrs);
+	if (page && alloc_size)
+		*alloc_size = size;
+
+	return page;
+}
+
 /**
  * dma_free_contiguous() - release allocated pages
  * @dev:   Pointer to device for which the pages were allocated.
  * @page:  Pointer to the allocated pages.
  * @size:  Size of allocated pages.
+ * @attrs: DMA allocation attributes used for allocation.
  *
  * This function releases memory allocated by dma_alloc_contiguous(). As the
  * cma_release returns false when provided pages do not belong to contiguous
  * area and true otherwise, this function then does a fallback
  * free_pages_exact() upon a false-return.
  */
-void dma_free_contiguous(struct device *dev, struct page *page, size_t size)
+void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
+		unsigned long attrs)
 {
 	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
 
diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index 9518ca3b09fd..b892592ee831 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -125,13 +125,13 @@ static struct page *__dma_direct_alloc_pages(struct device *dev, size_t size,
 	WARN_ON_ONCE(!PAGE_ALIGNED(size));
 
 	gfp |= dma_direct_optimal_gfp_mask(dev, &phys_limit);
-	page = dma_alloc_contiguous(dev, size, gfp);
+	page = dma_alloc_contiguous(dev, size, gfp, 0, NULL);
 	if (page) {
 		if (dma_coherent_ok(dev, page_to_phys(page), size) &&
 		    (allow_highmem || !PageHighMem(page)))
 			return page;
 
-		dma_free_contiguous(dev, page, size);
+		dma_free_contiguous(dev, page, size, 0);
 	}
 
 	while ((va = alloc_pages_exact_nid(node, size, gfp)) &&
@@ -369,7 +369,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 		goto out_leak_pages;
 
 	if (!swiotlb_free(dev, page, size))
-		dma_free_contiguous(dev, page, size);
+		dma_free_contiguous(dev, page, size, 0);
 	return NULL;
 out_leak_pages:
 	return NULL;
@@ -395,7 +395,7 @@ void dma_direct_free(struct device *dev, size_t size,
 
 	if (dma_direct_use_no_mapping(dev, attrs)) {
 		/* cpu_addr is a struct page cookie, not a kernel address */
-		dma_free_contiguous(dev, cpu_addr, size);
+		dma_free_contiguous(dev, cpu_addr, size, 0);
 		return;
 	}
 
@@ -444,7 +444,8 @@ void dma_direct_free(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, dma_direct_to_page(dev, dma_addr), size);
+		dma_free_contiguous(dev, dma_direct_to_page(dev, dma_addr),
+				    size, 0);
 }
 
 struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
@@ -523,7 +524,7 @@ void dma_direct_free_pages(struct device *dev, size_t size,
 	if (swiotlb_pool)
 		swiotlb_free_from_pool(dev, phys, swiotlb_pool);
 	else
-		dma_free_contiguous(dev, page, size);
+		dma_free_contiguous(dev, page, size, 0);
 }
 
 #if defined(CONFIG_ARCH_HAS_SYNC_DMA_FOR_DEVICE) || \
diff --git a/kernel/dma/ops_helpers.c b/kernel/dma/ops_helpers.c
index 5cdf3f60cf47..debd85b75911 100644
--- a/kernel/dma/ops_helpers.c
+++ b/kernel/dma/ops_helpers.c
@@ -66,7 +66,7 @@ struct page *dma_common_alloc_pages(struct device *dev, size_t size,
 	struct page *page;
 	phys_addr_t phys;
 
-	page = dma_alloc_contiguous(dev, size, gfp);
+	page = dma_alloc_contiguous(dev, size, gfp, 0, NULL);
 	if (!page) {
 		void *va = alloc_pages_exact_nid(dev_to_node(dev), size, gfp);
 
@@ -83,7 +83,7 @@ struct page *dma_common_alloc_pages(struct device *dev, size_t size,
 		*dma_handle = ops->map_phys(dev, phys, size, dir,
 					    DMA_ATTR_SKIP_CPU_SYNC);
 	if (*dma_handle == DMA_MAPPING_ERROR) {
-		dma_free_contiguous(dev, page, size);
+		dma_free_contiguous(dev, page, size, 0);
 		return NULL;
 	}
 
@@ -102,5 +102,5 @@ void dma_common_free_pages(struct device *dev, size_t size, struct page *page,
 	else if (ops->unmap_phys)
 		ops->unmap_phys(dev, dma_handle, size, dir,
 				DMA_ATTR_SKIP_CPU_SYNC);
-	dma_free_contiguous(dev, page, size);
+	dma_free_contiguous(dev, page, size, 0);
 }
diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 5e8cf12e8222..088149b99103 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -99,7 +99,7 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
 		pool_size = 1 << (PAGE_SHIFT + order);
 		if (cma_in_zone(gfp))
 			page = dma_alloc_from_contiguous(NULL, 1 << order,
-							 order, false);
+							 order, 0, false);
 		if (!page)
 			page = alloc_pages(gfp | __GFP_NOWARN, order);
 	} while (!page && order-- > 0);
diff --git a/kernel/kexec_file.c b/kernel/kexec_file.c
index b668ce8d68ee..5bcba818f046 100644
--- a/kernel/kexec_file.c
+++ b/kernel/kexec_file.c
@@ -702,7 +702,8 @@ static int kexec_alloc_contig(struct kexec_buf *kbuf)
 	if (kbuf->image->type == KEXEC_TYPE_CRASH)
 		return -EPERM;
 
-	p = dma_alloc_from_contiguous(NULL, nr_pages, get_order(kbuf->buf_align), true);
+	p = dma_alloc_from_contiguous(NULL, nr_pages,
+				      get_order(kbuf->buf_align), 0, true);
 	if (!p)
 		return -ENOMEM;
 
-- 
2.43.0

