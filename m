Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400048;
	b=V7mpId+WrrYW092x49rdTyM2d04Z+sAcCviUyCrpG8EflwAdJNpFMe4gSx4r5J/INBhW
	 aMmpknQBv1cZyahsm/ldl2HemVPL2F5IWuTIflKEf4J+kXLLiqE6+Zi5TSziPR4pGcRId
	 iQYnxmCq5/MeHsrEnJLDPPG61yLZeqmZzzr1uydWxAZpVgDnjp6WAsmHW3wjF8LkHg9kk
	 YOUv4iBKbj5g++vJ0EpntAQV1YHYex5yoLkdKYYkL5W3Evmnpgdl+xu2BF7w3CYMaYOAh
	 T4QcpRcHE98gNGPJUlI31aSzpuufEGJVQVyG11oz7IQP/W8FvaJo3LnIdK6UyneTmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=r6lNQJN0mB/0Og2hUX8O5k5csPVHMcLnGngh9eY3IfY=;
	b=vpg7hQwp7v4ERZxWNJrtXkqXYiRT5ruqAPCUmoI93dCmiKgdwURR9EtIhHRQnkTQgo5o
	 nksiBimFGWP5QLAEsD+2GCO2DV+uaVliboe41zQIylf1Y5IpLhNEozCRHu0w189ZKNc0V
	 B+aiN4qIIKKWJP6l+6GzeLp42dIyxiEHmi7oB2LFOlm0MSP+3yKZcDWBIXDRzsHufwe7B
	 1cHzTDgpjX2szouemCZDiCNCUi4gN1dp664y6fX0qMLBsESlQpw7fzV2bXL+gAXzAdeJr
	 7l13hB7YFt13VMH9cgQ+UOev6VPli+Nmx6KKTO9qO2QivwM+ON5AeQVBQ5gRdJv/kdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JO/Kx1yy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB867606A31D;
	Wed, 16 Dec 2026 05:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JO/Kx1yy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87D441F00936;
	Wed, 16 Dec 2026 05:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400048;
	bh=r6lNQJN0mB/0Og2hUX8O5k5csPVHMcLnGngh9eY3IfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JO/Kx1yyFT8PtG41zh0WerJ5Fyq1e32447k9a9USO66YzxpvX6hdyUQR0ycAz3fBS
	 Ik3IUoL2Vl6zJs0ddErObNHbOYRhnM5E+R9x5Y7BGpWvPoL1xsmAlxhxlXJQSzeIiV
	 CjnZlhOgJvQTbDKrqhG/+RGZEoP9EoR15MXZGaTpwa08YbUiud8xB4OWcK1YhOEaMn
	 iyffVfjQc2Dy2m7fsbe1YHr2Qt9nlhImwGdKOgFADk605ggXFbXLTwbFcezkUL0WBD
	 2n3MSArIrHK+wujh5ZXc+b3UjNWPGXwM5abXPxrng3tS4aY8um45fjHf/xxSn5xqtA
	 BCwCTtufJMcYw==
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
Subject: [PATCH v12 37/37] swiotlb: Make rounded early pool capacity allocatable
Date: Wed, 16 Dec 2026 11:08:07 +0530
Message-ID: <20261216053807.127524-38-aneesh.kumar@kernel.org>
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

Early SWIOTLB memory is allocated in whole sharing granules, but its
slot count still describes the original request. Return the allocated
slab count from swiotlb_memblock_alloc() and use it to size slot
metadata, select the area count and initialize the pool. Pass the
rounded slab count to the remap callback as well.

The recorded pool extent now describes the full allocation. Use it
directly for transitions and release without repeating granule rounding.
Late and dynamic pools already obtain their actual allocation size from
the allocation helpers.

Note:
For the current 64 KiB CCA shared granule size, SWIOTLB pool sizes are
already multiples of the 256 KiB IO_TLB segment size. Consequently, the
rounding does not change any runtime values on current CCA systems. It
instead makes the code express the intended invariant that pool metadata
describes the complete shared-granule-aligned backing allocation.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 30 ++++++++++++++++++++++--------
 1 file changed, 22 insertions(+), 8 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 9df16ac47c44..32908a559bcf 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -329,6 +329,15 @@ static inline unsigned long nr_slots(u64 val)
 	return DIV_ROUND_UP(val, IO_TLB_SIZE);
 }
 
+static unsigned long swiotlb_align_nslabs(unsigned long nslabs)
+{
+	unsigned long bytes = nslabs << IO_TLB_SHIFT;
+
+	bytes = ALIGN(bytes, cc_shared_granule_size());
+
+	return bytes >> IO_TLB_SHIFT;
+}
+
 static void swiotlb_mark_pool_used(struct io_tlb_pool *pool)
 {
 	unsigned long i;
@@ -369,7 +378,7 @@ void __init swiotlb_update_mem_attributes(void)
 	if (!mem->nslabs || mem->late_alloc)
 		return;
 
-	bytes = ALIGN(mem->nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
+	bytes = mem->nslabs << IO_TLB_SHIFT;
 
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
@@ -435,11 +444,12 @@ static void add_mem_pool(struct io_tlb_mem *mem, struct io_tlb_pool *pool)
 }
 
 static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
-		unsigned int flags,
+		unsigned long *alloc_nslabs, unsigned int flags,
 		int (*remap)(void *tlb, unsigned long nslabs))
 {
+	unsigned long aligned_nslabs = swiotlb_align_nslabs(nslabs);
+	size_t bytes = aligned_nslabs << IO_TLB_SHIFT;
 	void *tlb;
-	size_t bytes = ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
@@ -457,12 +467,13 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 		return NULL;
 	}
 
-	if (remap && remap(tlb, nslabs) < 0) {
+	if (remap && remap(tlb, aligned_nslabs) < 0) {
 		memblock_free(tlb, bytes);
 		pr_warn("%s: Failed to remap %zu bytes\n", __func__, bytes);
 		return NULL;
 	}
 
+	*alloc_nslabs = aligned_nslabs;
 	return tlb;
 }
 
@@ -475,6 +486,7 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 {
 	struct io_tlb_pool *mem = &io_tlb_default_mem.defpool;
 	unsigned long nslabs;
+	unsigned long alloc_nslabs;
 	unsigned int nareas;
 	size_t alloc_size;
 	void *tlb;
@@ -499,14 +511,16 @@ void __init swiotlb_init_remap(bool addressing_limit, unsigned int flags,
 		swiotlb_adjust_nareas(num_possible_cpus());
 
 	nslabs = default_nslabs;
-	nareas = limit_nareas(default_nareas, nslabs);
-	while ((tlb = swiotlb_memblock_alloc(nslabs, flags, remap)) == NULL) {
+	while ((tlb = swiotlb_memblock_alloc(nslabs, &alloc_nslabs, flags,
+					     remap)) == NULL) {
 		if (nslabs <= IO_TLB_MIN_SLABS)
 			return;
 		nslabs = ALIGN(nslabs >> 1, IO_TLB_SEGSIZE);
-		nareas = limit_nareas(nareas, nslabs);
 	}
 
+	nslabs = alloc_nslabs;
+	nareas = limit_nareas(default_nareas, nslabs);
+
 	if (default_nslabs != nslabs) {
 		pr_info("SWIOTLB bounce buffer size adjusted %lu -> %lu slabs",
 			default_nslabs, nslabs);
@@ -693,7 +707,7 @@ void __init swiotlb_exit(void)
 	io_tlb_default_mem.nslabs = 0;
 #endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
-	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
+	tbl_size = mem->end - mem->start;
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (mem->late_alloc) {
-- 
2.43.0

