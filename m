Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205566;
	b=ehcYERpJZXaetxuXq2v2IMq1nCotjCmMND553lvBYQJ2ODaHC4sX3VOQqdstMUbTEVwH
	 YbT6KksCUpGNb7oCrzBt4Mz6QxS+4Fz8Yfbt2ms+fNcqtZFe8MW7V3xO/OIvcgrApviBS
	 H17ewweQ2SZ0GqAfGWhyr+q3tzf6L7qeyHXg0d6doOkrc7hd3wguSffts3uaU6+zFWYKg
	 kQxco/WGAu6UdiGCgAxFFbUx7DyCP8tlqvGslGR1qZodTqO+8hLFxiO7DPZ/GMlvWgZLJ
	 QG7xGXNwixReyF3X7lEj+Ju2oxBN8X6Eb1qPyjEJG2mRz2U2sUw/kHXpg9rmIx41x4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205566;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=SRLZP9qRKy0jpobpcWC4qFjGnaLcw2r8Je7k09m73XM=;
	b=pnmZ2ncRLSQOJ/EHa6nK0NLWddMIuGr/CFFlRFd2qK8ukjTvfl1hmOX/GkmASwJpOICN
	 AnD73lvY43XfXrA4pLmik/tF32nkV+SxclDSKhtJ0YNfyzNNVs82W8jnfPERLGSy/ErLc
	 0Dqv1rH4VYR+ghqVqBHaQNfNRB9seckPEfRI611Ym6pK0AbpOswavwqzqKWFfZS4A6Jkp
	 BRmywkf1sD7shkTrabaHqffUgZo24fU+LdwFCgDXoeqi8Vqc5GvEAdFe9GeGBz1TfCZ5X
	 4lB14Wyw/9r1WORgRUmARoxV57m6Kywne+IszbkSGzBfeynOOcV0F1YSs3wcUOGzQww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yse2661w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF82606A322;
	Wed,  2 Dec 2026 09:59:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yse2661w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5666D1F00936;
	Wed,  2 Dec 2026 09:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205565;
	bh=SRLZP9qRKy0jpobpcWC4qFjGnaLcw2r8Je7k09m73XM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yse2661wvbWz9RqJeJxG6tA+y9dg69kZRq7HXrViE3aIA7XrbTDXj2xUXR1j7XfQV
	 3y8sD+GHW/qRFW3HD5eiOP4IsN73qwZtg0ZDiuN9Tyz+eW7Ob0ICKHUH/Avrk7/dTg
	 QHXhmbea0YvqLzP01sHbx9vwFudyrJn3WulhRQ2//ctwe/ZlCD+Qo9JJXIW6ybPzKC
	 nSraDT05ag8zyTlWRE6yEpjqxq6f9Wuy5Go2IHyEiskUbT8MfGcmPke4wCWOotCisi
	 MuJ5wQJMy53EBQcTOPx7aSV1Q2cbOuG60W+JuiEbj3XPv/0V+4XptZbCqhFvuPLvpc
	 7Cq9q4tCaCKcQ==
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
Subject: [PATCH v11 19/23] swiotlb: Use the common CoCo memory transition helpers
Date: Wed,  2 Dec 2026 15:24:42 +0530
Message-ID: <20261202095446.2029567-20-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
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

Replace set_memory_decrypted() and set_memory_encrypted() calls for the
default and dynamic pools with cc_make_shared() and cc_make_private().
The common helpers validate the alignment and size of each transition.

If sharing a dynamic pool fails, retain the backing pages without
attempting to make them private again. A failed transition can leave a
partially shared range, and making already-private pages private again
is not safe on every architecture.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 22 ++++++++--------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 2421efb4436a..83bd825a9a67 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -375,8 +375,7 @@ void __init swiotlb_update_mem_attributes(void)
 	if (io_tlb_default_mem.cc_shared) {
 		int ret;
 
-		ret = set_memory_decrypted((unsigned long)mem->vaddr,
-					   bytes >> PAGE_SHIFT);
+		ret = cc_make_shared(mem->vaddr, bytes);
 		if (ret) {
 			pr_warn("Failed to decrypt default memory pool, disabling it\n");
 			swiotlb_mark_pool_used(mem);
@@ -635,8 +634,7 @@ int swiotlb_init_late(size_t size, gfp_t gfp_mask,
 		goto error_slots;
 
 	if (io_tlb_default_mem.cc_shared) {
-		rc = set_memory_decrypted((unsigned long)vstart,
-					  (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
+		rc = cc_make_shared(vstart, nslabs << IO_TLB_SHIFT);
 		if (rc) {
 			leak_pages = true;
 			goto error_decrypt;
@@ -691,7 +689,7 @@ void __init swiotlb_exit(void)
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));
 
 	if (io_tlb_default_mem.cc_shared) {
-		if (set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
+		if (cc_make_private((void *)tbl_vaddr, tbl_size))
 			leak_pages = true;
 	}
 
@@ -752,15 +750,11 @@ static struct page *alloc_dma_pages(gfp_t gfp, size_t bytes,
 	}
 
 	vaddr = phys_to_virt(paddr);
-	if (cc_shared && set_memory_decrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		goto error;
-	return page;
+	if (cc_shared && cc_make_shared(vaddr, bytes))
+		/* leak pages on error */
+		return NULL;
 
-error:
-	/* Intentional leak if pages cannot be encrypted again. */
-	if (cc_shared && !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
-		__free_pages(page, order);
-	return NULL;
+	return page;
 }
 
 /**
@@ -836,7 +830,7 @@ static void swiotlb_free_tlb(void *vaddr, size_t bytes, bool cc_shared)
 
 	/* Intentional leak if pages cannot be encrypted again. */
 	if (!cc_shared ||
-	    !set_memory_encrypted((unsigned long)vaddr, PFN_UP(bytes)))
+	    !cc_make_private(vaddr, bytes))
 		__free_pages(virt_to_page(vaddr), get_order(bytes));
 }
 
-- 
2.43.0

