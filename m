Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399976;
	b=QlsZg6IpZfyWX0auGhw7LG22YsMqsDColJ5FForZfGa75elToSbgY2ABZxjVxIVqw0Rt
	 tIhEGp9iRV80u7uUnqwWpzKDXaAPnY6SWPPDsuXn3WeLz1dHHFrND9/4tnf3yYRWq50jf
	 4Tz3jf+S+Fy6APOYd4a8pJvtqxrMLcQL8wBH52H62P1uiQ1Ot5SSClzga+TvNz8B7c4FG
	 jmnQmk8yFuVd45IovspCIbECYlfWIwhXZJLvRFR+VChSbo6saE9q4A8KCV6xoush0flGU
	 mngrrZ96RK4f7sMUpDIWwahL0Gy2OWNrd6qDX9Eki8tKa6tRUgFnUfuYj5LoccFJifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1oQLBCZDR7gbBlrBhpa7eYVMozrpKqWzCLt0BOK5kes=;
	b=10RFzWPdrS90S4Yk0UHp+A/0nA2J0uSvfQtCNsQNi26wnjhjGLyOsmPxHIW6Eje4Wv/x
	 sRc1j0iimVvFsoWW//WQigzqQBVHkrY1sl3rNaTzVCY0BUs7dHBINjcDTWC3uYCm5qIHW
	 5+6HzbIcylSHmNxlRkCk7aJRuJLlTJlexf4M8I2UjDLSAHNNY8SUzi7IgflyS+DTVRRUL
	 miHZKVF4X9l1ncV+Td/mQtQiZRQDNEaLSRt3BZN/h1dZQupZZgK9fZYLJBQiWe3wJJfYw
	 TIn+VhGC3wFhvRhvz7DdmLDUe5OJGA5pygZv2UmA0u4CB+qwRofY3Y7z6Tdv4TtZSlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BT49k2gX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0127D606A31F;
	Wed, 16 Dec 2026 05:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BT49k2gX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDD251F00936;
	Wed, 16 Dec 2026 05:46:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399975;
	bh=1oQLBCZDR7gbBlrBhpa7eYVMozrpKqWzCLt0BOK5kes=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BT49k2gXKBIx3n4tjzhUjH6TNC/8FHlvHqZ+ikEAWE+hgehxduyyWB8NKYrvogZqC
	 Du9L3bRXZApiNkhMU+BzUSg6Y7lv+UAFg37LZZLlPvPfWxeNKHlht2dk4AgFIEmUxu
	 nWLB8qNPIqaIqu4N7vGsnhksxtAVkiBsB0XcXO2Keeuzm1A38Add01XYlpW6sUcxx+
	 wTEL5dWQffUbFjAa9IB6w1zknmtrbHyu6qe1IK0E3UxOmFCyiW0uKV1L27BzLtWQya
	 ZjLysNH/aE4sayaagSuI2NPyxOAp7C6fd2OadMcxsqHfhyPgrYSUb9IpbxVYoekmm/
	 8mggIJ6jbEBiQ==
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
Subject: [PATCH v12 32/37] swiotlb: Use CoCo transition helpers for early pools
Date: Wed, 16 Dec 2026 11:08:02 +0530
Message-ID: <20261216053807.127524-33-aneesh.kumar@kernel.org>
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

Use cc_make_shared() and cc_make_private() for early default-pool
transitions. These helpers validate alignment and size.

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 6aac6947890d..87902ae26a40 100644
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
@@ -707,7 +706,7 @@ void __init swiotlb_exit(void)
 		bool leak_pages = false;
 
 		if (io_tlb_default_mem.cc_shared &&
-		    set_memory_encrypted(tbl_vaddr, tbl_size >> PAGE_SHIFT))
+		    cc_make_private((void *)tbl_vaddr, tbl_size))
 			leak_pages = true;
 
 		memblock_free(mem->areas,
-- 
2.43.0

