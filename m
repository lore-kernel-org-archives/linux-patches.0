Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399569;
	b=UWX/2e7b6JKeXhVpW98Fgm+fujNlkIWSoWaz+HLX+82Yw4QIxnFxRFtMTThu144ZO7Tj
	 PBwqzup2lennDq2iHlkB2l7W0HHzbm2Vz1flN33Krd/X3XWlVeEARUC2KS8XKsFKxVD+f
	 NqFjWpscwt9KLeUjVqp+iQuLSSfx2X9HmfYacSlvAYTMuAgEG+P8N0DTQKFIQb6S5xd4X
	 i0ReOxCG9IPclnQanhw3Zbnaspdh8bhW42fNJm2ArC5/mjwuPrY5FfVFGOIoc1eYof6N9
	 JlnAjZJsAuXrGo/ZZbwR3oOOI0indhrEIoXx6M9JeY/DKHr6VxoTx0z0b4BUWb+Wx2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6X/sqK7BgDLv+vqJNQXcdDfMAkyAbs+N39t97C4Xbsc=;
	b=nRFo+H/jixZarsHu3y9ZBWsfQrVTRxA3+IXJ3Hdbmc3nhC7ZmAjNENU7lfwlpWjmdeP4
	 lZG8jj68HM0FMZxB/WEKF4HCoCIKvgfVyMNQz6GRQSYsvNnqBncFgN267YZOm0BRo7B3L
	 IH8t4JUBXBWUfwre5MMsCXzXieks4Gw1A46vxBAzS9YbTHwBOXUkMyJErsZrMWCqy9yZr
	 Tv35msxwkTrt/BT2dNBY5lN7INK6Ttq9WPZimYRDX2epLraspI71VL8n5/uJuBlb48l+Q
	 BO5r9uv0yJHvlYgMepQg6Sgo9ehlR/L4gk8pzQzmdGa/9G62p2XJdymitalKVioUCZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jllW6wt1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B014606A31D;
	Wed, 16 Dec 2026 05:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jllW6wt1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09E021F00936;
	Wed, 16 Dec 2026 05:39:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399568;
	bh=6X/sqK7BgDLv+vqJNQXcdDfMAkyAbs+N39t97C4Xbsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jllW6wt18ogzvCT2/X67K9Y2/QuealhR0NEMiKXV0FrISm8K0ySxm46l1QFpAJ+1+
	 ALzCsYW6eBvkaleOktV1Hx/PXgpgaNZTlkGBYJNhcdLBfd0JquaLujb8LJNpefEZqv
	 XtZOpiO8pTfV8c+GChKnXGSqInNDdQGP3xpNNbCIR3eaGmVq225NngFmFylNxQqCaY
	 DJjtpPFQVghKAu8Z6vFJ1R8fULnHT+l6S8J2whniJFXY6pvDT1WYskPWjbArvyLtC5
	 Z37waDwJ6bAxKByw7l1fcasuj1kIHMIv52Boime6sEqydvfzLbr4rtfyQJye3eTswL
	 g7lXTNoHMfl2g==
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
Subject: [PATCH v12 04/37] s390/mm: Clear memory before making it shared
Date: Wed, 16 Dec 2026 11:07:34 +0530
Message-ID: <20261216053807.127524-5-aneesh.kumar@kernel.org>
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

The comment in share() warns that sharing operates on whole pages and
can expose unintended data to the hypervisor. Memory whose previous
contents must remain private therefore needs to be cleared before
uv_set_shared() makes it accessible to the host.

The common CoCo allocator masks __GFP_ZERO because a private-to-shared
transition may modify memory contents, and currently clears the
allocation after sharing. On s390, that ordering could expose previous
contents before the clear.

Clear the range in set_memory_decrypted() before calling
uv_set_shared(). This also establishes the zeroing guarantee that
subsequent patches will use to remove redundant caller-side clears.

Cc: Alexander Gordeev <agordeev@linux.ibm.com>
Cc: Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>
Cc: Vasily Gorbik <gor@linux.ibm.com>
Acked-by: Christian Borntraeger <borntraeger@linux.ibm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/s390/mm/init.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/s390/mm/init.c b/arch/s390/mm/init.c
index be7e009e7b59..fdacd9380286 100644
--- a/arch/s390/mm/init.c
+++ b/arch/s390/mm/init.c
@@ -129,6 +129,13 @@ int set_memory_encrypted(unsigned long vaddr, int numpages)
 int set_memory_decrypted(unsigned long vaddr, int numpages)
 {
 	int i;
+
+	/*
+	 * uv_set_shared() exposes existing contents to the host; see the data
+	 * leakage warning in share() in asm/uv.h. Clear private data first.
+	 */
+	memset((void *)vaddr, 0, (size_t)numpages << PAGE_SHIFT);
+
 	/* make specified pages shared (swiotlb, dma_alloca) */
 	for (i = 0; i < numpages; ++i) {
 		uv_set_shared(virt_to_phys((void *)vaddr));
-- 
2.43.0

