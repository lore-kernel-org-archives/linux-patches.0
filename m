Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399961;
	b=cQUyjdpoTxo0dVsoC1vjgKMBmgxf05c8Pb0LxiuJMrkmL8bz/JAJfy2//aq+toMW0jf4
	 +voQ/Z0pJTe6gWxkE41UFpiPs8vee49vE0qePM22UEljOzXHBXT7jQocU13PUuKwJ5AJE
	 rlULQrAZCOe3kBxwQt4ZiklOYpw0sDoeftJIvRJh6y5q34tznd8T6lTFwQdOp9Q15J0wr
	 LBv6uff/VJ399iSY6RAMQhbGdiJnEVjQgpCSLWXLQAJqhXUeNMAyDTxHElRaKfLaRD1gr
	 uN0AErWbpL8byVcVkQ1LkpBXhsF7TfG7ltjve8jCbrf6tap6Nfr+b3+P0VjASJkSviQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/RyvfbqzHta/sNP40F5MYOrpDpLkjO0CoJbx0yClfC8=;
	b=davpdJe90CzI4fqMAQuUsxwdYezDaWfRzCpUkX8q3fph0aJxoW7wQ0YhIPE+6NTgEHgU
	 2OjxG2haqzSB7FG36Hy11eFrjgsVxYbLoNegTj1Vp1IiZ6BdV0aElVDh8aTl3ooVfeALT
	 mQ9ZbcpQj/lutfDX8gxLu17uy2HIsA4YPsM8lQKD1huLcugOrqYZn01GOLJPSEU78tHF4
	 zcNNWWOuwsnKnjpSwXvlrSn/QOaY6CAKLn193G6dDcT1iy9GkO8LkB793jDYoDadnrDcz
	 WcnQwt0gsI/3dkcTMOBi4rQTa4td1V3YWXRwqVM+LSa7J7bm9lxoSewt6DjbMpv6Rrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="chpV/iON";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9047B606A31D;
	Wed, 16 Dec 2026 05:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=chpV/iON
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BC691F01567;
	Wed, 16 Dec 2026 05:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399961;
	bh=/RyvfbqzHta/sNP40F5MYOrpDpLkjO0CoJbx0yClfC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=chpV/iONP5gIyO3GsUQXFlndic5WBSW9M0P32JBBF+T/XFb7N0NiU1akZVwiA7v1I
	 YLt3+XwsftjaidQTR1v3yqJ+wvIGQbJw3x0loAo6V1QSU7agaD3wDeZrtXR8uqSxhX
	 oGxGNuxSEw9FHO3M+ujaDHOhxeackSDQJmUCLpV8CSqlIza0uwo1BipvNQr/9mvXuP
	 Kre/Ooe+n6YV1730z9LTpFpeoCpv0oHHj61NbebpHC0Vfs+3ZwoySm5xhXv/UYSou4
	 /LuKXi8Q1xGx0qO5dEUpyI2KX5rmX5y9ARoQXFrN6B4RnL05bHBoOre5XEXsKVi0hx
	 k5t6d6eXH3R3Q==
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
Subject: [PATCH v12 31/37] swiotlb: Align early pools to the CoCo sharing granule
Date: Wed, 16 Dec 2026 11:08:01 +0530
Message-ID: <20261216053807.127524-32-aneesh.kumar@kernel.org>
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

Align and size the early memblock pool to the CoCo sharing granule size.
Use the same rounded size when the pool is transitioned and released.
Leave the slot count unchanged here. The following patch makes the
allocation padding available to the SWIOTLB suballocator.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index c9468bbcb40b..6aac6947890d 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -369,7 +369,8 @@ void __init swiotlb_update_mem_attributes(void)
 
 	if (!mem->nslabs || mem->late_alloc)
 		return;
-	bytes = PAGE_ALIGN(mem->nslabs << IO_TLB_SHIFT);
+
+	bytes = ALIGN(mem->nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
@@ -436,8 +437,8 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 		unsigned int flags,
 		int (*remap)(void *tlb, unsigned long nslabs))
 {
-	size_t bytes = PAGE_ALIGN(nslabs << IO_TLB_SHIFT);
 	void *tlb;
+	size_t bytes = ALIGN(nslabs << IO_TLB_SHIFT, cc_shared_granule_size());
 
 	/*
 	 * By default allocate the bounce buffer memory from low memory, but
@@ -445,9 +446,9 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	 * memory encryption.
 	 */
 	if (flags & SWIOTLB_ANY)
-		tlb = memblock_alloc(bytes, PAGE_SIZE);
+		tlb = memblock_alloc(bytes, cc_shared_granule_size());
 	else
-		tlb = memblock_alloc_low(bytes, PAGE_SIZE);
+		tlb = memblock_alloc_low(bytes, cc_shared_granule_size());
 
 	if (!tlb) {
 		pr_warn("%s: Failed to allocate %zu bytes tlb structure\n",
@@ -456,7 +457,7 @@ static void __init *swiotlb_memblock_alloc(unsigned long nslabs,
 	}
 
 	if (remap && remap(tlb, nslabs) < 0) {
-		memblock_free(tlb, PAGE_ALIGN(bytes));
+		memblock_free(tlb, bytes);
 		pr_warn("%s: Failed to remap %zu bytes\n", __func__, bytes);
 		return NULL;
 	}
@@ -690,7 +691,7 @@ void __init swiotlb_exit(void)
 	io_tlb_default_mem.nslabs = 0;
 #endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
-	tbl_size = PAGE_ALIGN(mem->end - mem->start);
+	tbl_size = ALIGN(mem->end - mem->start, cc_shared_granule_size());
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (mem->late_alloc) {
-- 
2.43.0

