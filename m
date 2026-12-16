Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400019;
	b=e2lmu+3tQM6hWW+0OGWenT+1Y6M0P/c7wzeJKunocnmnW27NpF5VMkw26fWnfAkidOoP
	 ckyneDzJlvoPkl4qWeIWYAV7NJT/yysGy5r7m/Y1ritF/d4jfsm9kPqLUPDfepqXC2vRI
	 2Cfefywy9pnigCdpbUfcoVDjRNn9QrdIsx1FiCu3P0NJyI9WapmWqgl43G0/fFqZQfqDR
	 2JifbvTinKzlYDo0MmGb6DpENFh390xMOzJ100B1wwv45LT5Q94tqw8Z2+d3dJ+qTfqKk
	 nit/xJC/jmveC4shl8djJHzbf8wdjFjGNN9oHd+g37qFBrO0AaPFIKRNJLfW6ogHQ9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=srbiEm3xXpozI8KvXMccKgyMxmK7iWwt8PKQ7CvYxL8=;
	b=BnlWnOmhqSfu14oVVtqcyWcZlW/fs4o7yKjsSHOAS1ncqkZ6+ES+9f5MrhjkSQ2J3+DD
	 IvOkCUL3resqdotJwa5Goh4X/9HdzyjXVyZTke2B9pr3suZ9FjhfFtkppkS9bLMqqMx06
	 9Stcd4duvfaovzW7xjOrBUslRy3zH+uOobHt7QV3/vZgtqtDFyODzqYhUNF+rNuEB2DnH
	 5dVNmJhDyYR8oHo8IXUgBVKt/glXDG0qxIeyypPW6shF1VtNc19n1Dsq1/DnVRRtM2RZz
	 8kerSyPmfedMu5MG+fpF9emn40ZhMRkC653Y5fnn53hyviTyxh4Xxhn5PG8QjdFkquQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh1WAt55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AB18606A31D;
	Wed, 16 Dec 2026 05:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kh1WAt55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AC131F01562;
	Wed, 16 Dec 2026 05:46:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400019;
	bh=srbiEm3xXpozI8KvXMccKgyMxmK7iWwt8PKQ7CvYxL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kh1WAt551kzQ/7QW9VvsYuxp6vIaMEgVzgctSi385x6KAd4GHAQisJTbk8QhXeQGR
	 t3u+7uv1nxbYUJ1LDv/QuwjBCiSZdPY3MRLIqpAUKWFRDyNIX9U8mX6KZC6VIYsoPO
	 UTXOPvk/++T0nQvVU9EgcS0MKH9yMU9w/ckEFpsbVnCSWylDCGPgfqKilQwoqiG0hr
	 q2tJRVZjO38nJbE+iPR/Kt9Y3vknhQTvTAQtbrnRDJ70M2kVqMpQwBQfoddjGEVb2c
	 5FM9shsPvUTPPV2331xGFuA7Y3XkRSJggFjpv5NI8ieDF8kUxMlllT5vSyDJhRlDan
	 nOBifIXFALIXg==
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
Subject: [PATCH v12 35/37] dma-buf: system_heap: Limit scatterlist entries to the buffer size
Date: Wed, 16 Dec 2026 11:08:05 +0530
Message-ID: <20261216053807.127524-36-aneesh.kumar@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shared allocations may be rounded up to the architecture sharing
granule, making the final allocation larger than the remaining buffer
length.

Describing the full allocation in the scatterlist would include padding
beyond the dma-buf size. Scatterlist helpers such as sg_page_count() use
sg->length without checking the buffer length. Consumers that allocate
arrays based on the buffer length but fill them by walking the
scatterlist could therefore overflow those arrays.

Track the remaining buffer length when constructing the scatterlist and
limit each entry to that length. The heap retains ownership of the whole
backing allocation and releases it normally.

This prepares the heap for allocations rounded to the sharing granule.

Cc: Sumit Semwal <sumit.semwal@linaro.org>
Cc: "T.J. Mercier" <tjmercier@google.com>
Cc: "Christian König" <christian.koenig@amd.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 drivers/dma-buf/heaps/system_heap.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..b5b8cdf65f23 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -406,6 +406,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 	struct system_heap_buffer *buffer;
 	DEFINE_DMA_BUF_EXPORT_INFO(exp_info);
 	unsigned long size_remaining = len;
+	unsigned long sg_remaining = len;
 	unsigned int max_order = orders[0];
 	struct system_heap_priv *priv = dma_heap_get_drvdata(heap);
 	bool cc_shared = priv->cc_shared;
@@ -454,7 +455,11 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 
 	sg = table->sgl;
 	list_for_each_entry_safe(page, tmp_page, &pages, lru) {
-		sg_set_page(sg, page, page_size(page), 0);
+		unsigned long sg_len;
+
+		sg_len = min_t(unsigned long, page_size(page), sg_remaining);
+		sg_set_page(sg, page, sg_len, 0);
+		sg_remaining -= sg_len;
 		sg = sg_next(sg);
 		list_del(&page->lru);
 	}
-- 
2.43.0

