Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797405481;
	b=3enjiGnp9RzC4vGsNLjgC6BHV/3L/9Ll7cOLctcaNFC2BKb0w0YE42TYXLOZguvtgp6J
	 j2Ze1YEBHylWoSmHz07VpQf0t8k0RbTg0WV2iQpIg0+kIVCD1hjgDH+o/miWZsWPjkA2C
	 wh8Vhj4lS78uqjOaIQAOrMp2oRkFtvNH2GNH77NfivxCFp90aLximlwJbeIsmCpXytBr8
	 jMy2JqU3WtDpn9+bJm+JOkJBj45PQN2gNyFkqnELZaTXW6qHUF+7dEbxBlgo1MzLCaFxO
	 R+15CuK3f4dZ1YWcsdt2eDCdyQk0c/bTIaqVj42wpfLgohCsmwI0AiWn58KDy2eQELQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797405481;
	h=Received:DKIM-Signature:X-Mailer:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=O7R1pxXoZKmIJaI6oaodEal1gMhMFWgYirwwH0Z5kFA=;
	b=DFQB64dlaV4eql+77muO3NxTZrLOFNzlOsJQmsMZjIbgiK5IgNY0iFH+mhC5Un2u8NIS
	 eRcwW+h/MbdsuoWzhSyEM4wJTlqcPGB28/NHbl7e/JezzPCnmwpoa6lppoKvtIZI4IZEb
	 dJtrY9gcurZiSKtHo6PC9k2CKEgrHOyRUcLvsBfQBQKlO5FCCDr32pEL3yeV8uzv2wHTN
	 Wst9s4Hg1P1+/9kKKmCe0cfo/3ZpMUTeDRsaaCg7eg+c+MQmvh096JViTyeGBvGjtFALJ
	 dDklWN+KdM7nm6cSINiSnfF3EDeaMZf2BS5LS6LcS7XxmKky5sMV8xcMmGLuX6X9AJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSnGGYPo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E120B606A692;
	Wed, 16 Dec 2026 07:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WSnGGYPo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1531F00936;
	Wed, 16 Dec 2026 07:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797405480;
	bh=O7R1pxXoZKmIJaI6oaodEal1gMhMFWgYirwwH0Z5kFA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=WSnGGYPoZDEUSW2jQ9T+oOw1PWjKopQbUejqFegMHdRNsNooAiHa73HG2y7eJR9Zz
	 SKn/rEc2jTauOsLQYQPp6r0dtAJHwg3DF37TLwh4NgURBfVVOqX1KUzkVT/D+FKrVQ
	 CbRjN+fnMsWKiGc/bVl/EOFnzij7zWVe6Wne87nHJgZZIfjXZ+wP+0sxE9eFnIyPqa
	 cwI3N0H96J/0Kvx5B3ph1rjbx5OiFJOnVSieT/UMtCEuxzpOELfbhKXYlOyf0ULZDD
	 tp1zmPq0Ek2jCA8bIwu5QoQem5Xf7BdrHZPZ4xkkM2+V5TmQ3hZFdZF6TG11qaHebj
	 V8Rubp6MdBAng==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <yq5ao6alkazv.fsf@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org>
Date: Wed, 16 Dec 2026 12:47:42 +0530
Message-ID: <yq5ald5pk82x.fsf@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:

> Alexey Kardashevskiy <aik@amd.com> writes:
>
>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:
>
>  [ ... 59 lines skipped ... ] 
>
>>> @@ -92,6 +95,21 @@ static int atomic_pool_expand(struct dma_gen_pool *dma_pool, size_t pool_size,
>>>   	int ret = -ENOMEM;
>>>   	pgprot_t prot __maybe_unused;
>>>   
>>> +	if (dma_pool->cc_shared) {
>>> +		int err;
>>> +
>>> +		err = cc_shared_round_size(pool_size, &shared_size);
>>> +		if (err)
>>> +			return err;
>>> +
>>> +		pool_size = shared_size;
>>> +		min_order = get_order(cc_shared_granule_size());
>>> +		if (min_order > MAX_PAGE_ORDER)
>>> +			return -E2BIG;
>>> +
>>> +		attrs = __DMA_ATTR_ALLOC_CC_SHARED;
>>
>>
>> am I correct to assume I can ditch https://lore.kernel.org/r/20260916115159.1938195-10-aik@amd.com now?
>>
>
>
> It is not clear to me why that change was needed before. We should
> already be marking things correctly. This patch passes attrs to
> dma_alloc_from_contiguous().
>


I think I now understand why this is needed. We should do something
similar to swiotlb_map() here. How about the following?

commit 2b5bfcdcc874f0e14669b7aa09f7f4cf521ebe6b
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
Date:   Wed Dec 16 12:14:15 2026 +0530

    dma-direct: Derive SWIOTLB allocation attributes from the pool
    
    A restricted SWIOTLB pool can contain shared memory even when
    force_dma_unencrypted() is false for the device. For example, an SME
    host may attach a shared pool to a device that supports encrypted DMA.
    
    Return the pool's sharing state through swiotlb_alloc() and use it when
    checking the DMA mask and constructing the DMA address. This allows the
    allocation to succeed with addressing that matches its backing memory.
    
    Also use the pool's sharing state when mapping the buffer into
    userspace. The allocation attributes are local to the allocator and are
    not passed back by a later dma_mmap_attrs() call. Add
    is_swiotlb_shared() so this check works for any SWIOTLB pool, with a
    stub when SWIOTLB is disabled.
    
    Fixes: d5fd03cdd6c0 ("dma: swiotlb: track pool encryption state and honor DMA_ATTR_CC_SHARED")
    Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

diff --git a/include/linux/swiotlb.h b/include/linux/swiotlb.h
index 5f24edf47b68..f0e22644ba85 100644
--- a/include/linux/swiotlb.h
+++ b/include/linux/swiotlb.h
@@ -176,6 +176,12 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
 	return NULL;
 }
 
+/* Report the backing memory state for an address in a SWIOTLB pool. */
+static inline bool is_swiotlb_shared(struct device *dev, phys_addr_t paddr)
+{
+	return swiotlb_find_pool(dev, paddr) && dev->dma_io_tlb_mem->cc_shared;
+}
+
 static inline bool is_swiotlb_force_bounce(struct device *dev)
 {
 	struct io_tlb_mem *mem = dev->dma_io_tlb_mem;
@@ -206,6 +212,12 @@ static inline struct io_tlb_pool *swiotlb_find_pool(struct device *dev,
 {
 	return NULL;
 }
+
+static inline bool is_swiotlb_shared(struct device *dev, phys_addr_t paddr)
+{
+	return false;
+}
+
 static inline bool is_swiotlb_force_bounce(struct device *dev)
 {
 	return false;
@@ -290,7 +302,7 @@ extern void swiotlb_print_info(void);
 
 #ifdef CONFIG_DMA_RESTRICTED_POOL
 struct page *swiotlb_alloc(struct device *dev, size_t size,
-		unsigned long attrs);
+		unsigned long *attrs);
 bool swiotlb_free(struct device *dev, struct page *page, size_t size);
 void swiotlb_free_from_pool(struct device *dev,
 		phys_addr_t tlb_addr, struct io_tlb_pool *pool);
@@ -301,7 +313,7 @@ static inline bool is_swiotlb_for_alloc(struct device *dev)
 }
 #else
 static inline struct page *swiotlb_alloc(struct device *dev, size_t size,
-		unsigned long attrs)
+		unsigned long *attrs)
 {
 	return NULL;
 }
diff --git a/kernel/dma/direct.c b/kernel/dma/direct.c
index eb8612fa5b1c..5dc54ba84101 100644
--- a/kernel/dma/direct.c
+++ b/kernel/dma/direct.c
@@ -70,10 +70,10 @@ static gfp_t dma_direct_optimal_gfp_mask(struct device *dev, u64 *phys_limit)
 	return 0;
 }
 
-bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
+static bool __dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size,
+		bool unencrypted)
 {
-	bool require_decrypted = force_dma_unencrypted(dev);
-	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, require_decrypted);
+	dma_addr_t dma_addr = phys_to_dma_direct(dev, phys, unencrypted);
 
 	if (dma_addr == DMA_MAPPING_ERROR)
 		return false;
@@ -81,12 +81,18 @@ bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
 		min_not_zero(dev->coherent_dma_mask, dev->bus_dma_limit);
 }
 
+bool dma_coherent_ok(struct device *dev, phys_addr_t phys, size_t size)
+{
+	return __dma_coherent_ok(dev, phys, size, force_dma_unencrypted(dev));
+}
+
 static struct page *dma_direct_alloc_swiotlb(struct device *dev, size_t size,
-		unsigned long attrs)
+		unsigned long *attrs)
 {
 	struct page *page = swiotlb_alloc(dev, size, attrs);
 
-	if (page && !dma_coherent_ok(dev, page_to_phys(page), size)) {
+	if (page && !__dma_coherent_ok(dev, page_to_phys(page), size,
+				       *attrs & __DMA_ATTR_ALLOC_CC_SHARED)) {
 		swiotlb_free(dev, page, size);
 		return NULL;
 	}
@@ -292,7 +298,7 @@ void *dma_direct_alloc(struct device *dev, size_t size,
 	}
 
 	if (is_swiotlb_for_alloc(dev)) {
-		page = dma_direct_alloc_swiotlb(dev, size, attrs);
+		page = dma_direct_alloc_swiotlb(dev, size, &attrs);
 		if (page) {
 			/*
 			 * swiotlb allocations comes from pool already marked
@@ -441,7 +447,7 @@ struct page *dma_direct_alloc_pages(struct device *dev, size_t size,
 						  &cpu_addr, gfp, attrs);
 
 	if (is_swiotlb_for_alloc(dev)) {
-		page = dma_direct_alloc_swiotlb(dev, size, attrs);
+		page = dma_direct_alloc_swiotlb(dev, size, &attrs);
 		if (!page)
 			return NULL;
 
@@ -640,7 +646,8 @@ int dma_direct_mmap(struct device *dev, struct vm_area_struct *vma,
 	const pgoff_t pgoff_end = vma_end_pgoff(vma);
 	int ret = -ENXIO;
 
-	if (force_dma_unencrypted(dev))
+	if (force_dma_unencrypted(dev) ||
+	    is_swiotlb_shared(dev, PFN_PHYS(pfn)))
 		attrs |= DMA_ATTR_CC_SHARED;
 
 	vma->vm_page_prot = dma_pgprot(dev, vma->vm_page_prot, attrs);
diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 32908a559bcf..bcd6782f450b 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -2000,7 +2000,8 @@ static inline void swiotlb_create_debugfs_files(struct io_tlb_mem *mem,
 
 #ifdef CONFIG_DMA_RESTRICTED_POOL
 
-struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
+struct page *swiotlb_alloc(struct device *dev, size_t size,
+		unsigned long *attrs)
 {
 	struct io_tlb_mem *mem = dev->dma_io_tlb_mem;
 	struct io_tlb_pool *pool;
@@ -2011,9 +2012,6 @@ struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
 	if (!mem)
 		return NULL;
 
-	if (mem->cc_shared != !!(attrs & __DMA_ATTR_ALLOC_CC_SHARED))
-		return NULL;
-
 	align = (1 << (get_order(size) + PAGE_SHIFT)) - 1;
 	index = swiotlb_find_slots(dev, 0, size, align, &pool);
 	if (index == -1)
@@ -2027,6 +2025,12 @@ struct page *swiotlb_alloc(struct device *dev, size_t size, unsigned long attrs)
 		return NULL;
 	}
 
+	/* Derive DMA addressing and CPU mappings from the pool's memory. */
+	if (mem->cc_shared)
+		*attrs |= __DMA_ATTR_ALLOC_CC_SHARED;
+	else
+		*attrs &= ~__DMA_ATTR_ALLOC_CC_SHARED;
+
 	return pfn_to_page(PFN_DOWN(tlb_addr));
 }
 

