Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399845;
	b=cVrH5Fm3F0cJiGS21rgl8kEGl8aRD2CZjVn1g38xwDeMANR1myyqouUR+G3KkwfY+FFd
	 s4HxIwv/j4RAe1ZayX6Oo2mPpj64UQ1i+Mc3u2bv1IBNrDV5mfh3dqfW3RJAHs/EvUA6g
	 cyZojeeFIh/ldG+XEthhPOmnfQjDRXMBcl0bK8hRE8eZSmyAkq0TzBlnLDIYT6QFjPxi5
	 YnHEueZTkkfjRMOVM3JVNYxBldu2RWroODB2sLca4LTZM9M/iwDyCkW3b/uUzEQaZ6ZYM
	 VrJKJpAs/WMhrBx9MTHAvIxjC40kLEtCEjkIdPHDqYEkoDaDZzOEJTA9honmAZH3/ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Vnr3qfelvEKU9o9lwjnG/SKqQ0InlboLlk1CwDyCwTA=;
	b=Nviyz0CRSLkRvidv9Lfz+5cexx/Y1Bx4bZDLjU7Qn3bTB5XFiFGNRGRP23mBhIhcVgRk
	 Xm7NeRGesAYIMppJQ/U8jOa6t0lLbVk1XdODAe3Kz3I1RGo+0HJWDtbW02052Hm16cOBJ
	 UbgOrJnUqE0G+3SSZBi+mMz+UudhoP8bJ8mTPH8OsKjVkcRbZ159FYsbujmBX3VkBInDf
	 TnMU/J+0KfzTNQ3Xpcomolseb5Pw0hdOAgZC/4xgu5bnjYMUGMLCpT0Az+PU0j7P1dast
	 4ymM6tOBDvDkDB9JGSAdnHZViwd/GIsbD1lxFKWXxSfdn1nSDHTP/GemMESQ7hf9PsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCdm0aI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D8F606A31F;
	Wed, 16 Dec 2026 05:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WCdm0aI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDA1F1F01565;
	Wed, 16 Dec 2026 05:43:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399844;
	bh=Vnr3qfelvEKU9o9lwjnG/SKqQ0InlboLlk1CwDyCwTA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WCdm0aI4praw+JJYb8lSiGSDVwplkZVNmcXIzP2kOYiVc3FBtljgCdJEm1WYw+0/v
	 GUoBWekPmiu3Lu38R6RdArj5DyaTybdx62ohk51thNSdQCBOHsVm2VMaY90YH7DVzM
	 IG10gR3Nnfu8NWHO9vH1Sg6MLNh7xB6hd+HUFhH+9xsenL9QYnNha5KAFX+a4RLFy3
	 3Kk/KW91ej/JG7fOLJ61qKs9XQzlpLvYZtToeIklqFHPdf83c8o5oPQARlU+PGjlQ4
	 PRUCQugYX8sbrdPefwwnJEbZvY5IQZu0hR8p9FM1KZZObGzLKigqPkPLC7xh9G7rj+
	 wX+UyZWgj0Abw==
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
Subject: [PATCH v12 23/37] dma-contiguous: Support allocations without a device
Date: Wed, 16 Dec 2026 11:07:53 +0530
Message-ID: <20261216053807.127524-24-aneesh.kumar@kernel.org>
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

Allow NULL devices in dma_alloc_contiguous() and dma_free_contiguous().
Use NUMA_NO_NODE when no device is supplied and skip device-specific CMA
access. This prepares the shared CMA helpers for atomic-pool use.

Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 kernel/dma/contiguous.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
index f879878c7a8b..1ef120027055 100644
--- a/kernel/dma/contiguous.c
+++ b/kernel/dma/contiguous.c
@@ -425,7 +425,10 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 	unsigned int required_align = 0;
 	unsigned int align = get_order(size);
 #ifdef CONFIG_DMA_NUMA_CMA
-	int nid = dev_to_node(dev);
+	int nid = NUMA_NO_NODE;
+
+	if (dev)
+		nid = dev_to_node(dev);
 #endif
 
 	/* CMA can be used only in the context which permits sleeping */
@@ -439,7 +442,7 @@ static struct page *__dma_alloc_contiguous(struct device *dev, size_t size,
 		return NULL;
 
 	align = min(max(align, required_align), CONFIG_CMA_ALIGNMENT);
-	if (dev->cma_area)
+	if (dev && dev->cma_area)
 		return cma_alloc_aligned(dev->cma_area, size, gfp, align);
 
 	if (size <= PAGE_SIZE)
@@ -509,7 +512,7 @@ void dma_free_contiguous(struct device *dev, struct page *page, size_t size,
 	unsigned int count = PAGE_ALIGN(size) >> PAGE_SHIFT;
 
 	/* if dev has its own cma, free page from there */
-	if (dev->cma_area) {
+	if (dev && dev->cma_area) {
 		if (cma_release(dev->cma_area, page, count))
 			return;
 	} else {
-- 
2.43.0

