Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400005;
	b=LzexhbeIebu+qwDkpJz4dGtPgicizLfEtra5YfpRqIJ3e6sNuaQe6UoqjeGQzir3BFrm
	 DvPUJ1Eoigfzo05g8VLkIMJoLo3pS0Dv75glQVAqbQ2f0IILeQ939JnJqnYgo3UGGIIe9
	 3D9mkNpN8v/Tvs0ZfZBTr8QX4JMT+H2X7f6Zj40+gj1bv5V26MSZJUh0wpFJ0SLKxmBkO
	 AKSIQUcAQqkHLYSn2IJOhFC9Eg1Z+AY6eKHPfNBuM/BPH/uz8Kmft5Qy4fiQFejPz0Uf1
	 HE9xE4vSt19LQhjR/mydqqOV3LiNWYsOsFk6k9U8sQOEDPJ7WUvzEDemK3a7SapEXQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400005;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RM6MrW/m149RRvxomSEGzEvVd9g1fITFCROsu+MhTIo=;
	b=d9cSxC61rIyzCHOXA28k7t7ZvTk+fZBTH1s4Yt1PFDYZq/Dufk02PKx5n4BTwl9RgrW4
	 QlrOvLGqknpk3XVLdSSXtNb7lmzPxVQ4tWAyNY78QXy7KM+C5dCrbMdmOgHluExf3L6yv
	 EXA40mW14IlXHD5VF6BuTZTxxsxnbsNXFF98xwbVKQ5dZ9spoPY1xpArqecteMUq9Gv23
	 EI4fG6DLj73kMYfdilDizMxct+orSsgQ+rtzgkt8Bz4DX1Q8IJIjJy8HW/ZFXGAizY67O
	 U0dGE69hYeKa7rjVwtqbHwfETVkvCcU+Wz2fwHuTaSRlS1SX3nl+tAgw07Z7QxXgAcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csl+CQLV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED100606A31D;
	Wed, 16 Dec 2026 05:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csl+CQLV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9E6D1F01568;
	Wed, 16 Dec 2026 05:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400004;
	bh=RM6MrW/m149RRvxomSEGzEvVd9g1fITFCROsu+MhTIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=csl+CQLV94STP1kr4NcKWQY0XP5QgfnEOul25UJAu95S8OkVTRDqOKEYXptMJQicT
	 PY4tbwWOK/fA3Mhmj44qAh0vULM8CLPKV2ly77yM1hwSO6op9xckxZB4vHF9FfRmsN
	 OZF4LL2gj/A30eTN+rscZgBKaP5Dusu9Z4aNjCZoPvtk8NnDD5sHhXFeFRC7GpZR3S
	 /lHeMm/cuGLLgGIK/HhRysbDNWM+jzEqxFHjMaRWUFrXeCNDWogABYkZH4vRn/1NXU
	 rA6A0vNFjfpuWmHHv+gEqIu6jreVlZAoF/5Ee9jzyuoJ7UDjT5tGHEY5ioEjPAa2yI
	 0gtVMKAsTZF0w==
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
Subject: [PATCH v12 34/37] swiotlb: Reject misaligned restricted DMA pools for CoCo guests
Date: Wed, 16 Dec 2026 11:08:04 +0530
Message-ID: <20261216053807.127524-35-aneesh.kumar@kernel.org>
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
index 18ed9652aeb1..9df16ac47c44 100644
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
@@ -2053,6 +2052,14 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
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
@@ -2101,8 +2108,8 @@ static int rmem_swiotlb_device_init(struct reserved_mem *rmem,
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

