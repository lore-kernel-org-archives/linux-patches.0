Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205580;
	b=p5PnNLRYvQYMl98uU1eKcoM3OegxTqEYSmSQLEBNkI+I9eBEywdIDHYy7wcJ8KxCsojp
	 MWSMGBCyQERi1O73Y7MayjQqLEKudx06q7s1ngW29SPHcFAPrn7IxWkp3BFnm6wLDhMKP
	 fXVjn9dY8FOpC958aDW7uEbOi6WfuB272cOzGLniBGILWdu9NBiYt1wJ+A40ziLEQgpRr
	 gXtojR5XijlBJwQj7j/Fga/j3Gz3lQ5shjkXSBGVYx4Z8lfuU9o6B9O3bJRVza5ONUxHx
	 S0C+GMlMctEwmgSHEKGXxSgjtUEs77FeUg+KADmBIhalOpFP3w59H4kc96R16UePWxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bIXNs4g9mKt7GAdPCVjqpsMjRl76sSbQHi5FoAiGLEA=;
	b=xDt0lGN4rYzilh+a6niKRuv4Q+95s/sz6mE9Lzm60Eu2da43qN96fYXqAGd4d4i5wYma
	 s4IwEcMXoPT2bl9zNQZpT6Ml5tgjmI6jsoXiHjeCcP0jsLQp6e7/QDyirZHEdbSzZ7K4e
	 gZkDy7OhryOLnb8/wUmRUbC4ssJv2XWe7fvmSBOzlmbnoJ0bf7OnEAvMWwX/YMfCsxift
	 enfm15Tps9dlO8nDMbL9vJmfpSq71EiZ6suT/9OVorCpFIN2Id+PtyDF58KHyE53XEmBJ
	 Urter44Rv4JhVWGNIixkjkTkzaS29pboW2GxHivNQHUDBF6pQjFbvQPXYWaat6n6V2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq0vEH4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CECCD606A323;
	Wed,  2 Dec 2026 09:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hq0vEH4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A87E91F00926;
	Wed,  2 Dec 2026 09:59:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205580;
	bh=bIXNs4g9mKt7GAdPCVjqpsMjRl76sSbQHi5FoAiGLEA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hq0vEH4tPGWBzY/EsYAhv0xlQfOFuBvut8U6xE1U1FQr80lZ8vL58BjlCUMDRmaoy
	 SEOOpVlqtfMG8+jK1CN8kZDGiknfwR4iifWlZj+uMSkJ6t6aE9jq/UOWAp2AEyjnIa
	 Jk7JJFdENVIMqTY6rpnI2SvGw4/g0NBTuzWblfgEee8Yc0X37hicQM9kLAb6Zxa+Xj
	 noBC5Xt/WkcX+mkT5RfbReFbWNDR0FYA2C1ZsSyF8fMfO549xAiSiDuy5+TdCerwi7
	 +/zdVRDLqx8fqajC246lhc4vC9uKC6PPJnEcNf+k8MouKyY+zZLKfjBTgLKA2yur0l
	 4Wvv86G2VlBUQ==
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
Subject: [PATCH v11 20/23] swiotlb: Reject misaligned restricted DMA pools for CoCo guests
Date: Wed,  2 Dec 2026 15:24:43 +0530
Message-ID: <20261202095446.2029567-21-aneesh.kumar@kernel.org>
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

A restricted DMA pool is a firmware-described ownership boundary. Unlike
a pool allocated by SWIOTLB itself, its base cannot be moved and its
size cannot be rounded without claiming memory outside the reserved
region.

Confidential-computing guests may require private/shared state changes
to cover units larger than PAGE_SIZE. Passing a misaligned restricted
region to set_memory_decrypted() can therefore fail.

Validate both the physical base and the complete reserved size with the
common CoCo shared-range helper before allocating SWIOTLB metadata or
performing a state transition. Perform the transition through
cc_make_shared().

Cc: Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Robin Murphy <robin.murphy@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/swiotlb.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/swiotlb.c b/kernel/dma/swiotlb.c
index 83bd825a9a67..dbeb600cbf24 100644
--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -40,7 +40,6 @@
 #include <linux/pfn.h>
 #include <linux/rculist.h>
 #include <linux/scatterlist.h>
-#include <linux/set_memory.h>
 #include <linux/spinlock.h>
 #include <linux/string.h>
 #include <linux/swiotlb.h>
@@ -2025,6 +2024,14 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 		return -EINVAL;
 	}
 
+	if (cc_platform_has(CC_ATTR_MEM_ENCRYPT) &&
+	    !cc_shared_range_valid(rmem->base, rmem->size)) {
+		dev_err(dev,
+			"Restricted DMA pool must be aligned to %#zx bytes for memory encryption\n",
+			cc_shared_granule_size());
+		return -EINVAL;
+	}
+
 	/*
 	 * Since multiple devices can share the same pool, the private data,
 	 * io_tlb_mem struct, will be initialized by the first device attached
@@ -2073,8 +2080,8 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
 			int ret;
 
 			mem->cc_shared = true;
-			ret = set_memory_decrypted((unsigned long)phys_to_virt(rmem->base),
-						   (nslabs << IO_TLB_SHIFT) >> PAGE_SHIFT);
+			ret = cc_make_shared(phys_to_virt(rmem->base),
+					     nslabs << IO_TLB_SHIFT);
 			if (ret) {
 				dev_err(dev, "Failed to decrypt restricted DMA pool\n");
 				kfree(pool->areas);
-- 
2.43.0

