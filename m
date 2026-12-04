Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382438;
	b=Kk4UgmXLFBSUq22rG2KP3xS2Bwh2W0RCCQk37eu2NhwOkyu/TOYQOuQMJ8yj9S9v98o4
	 4vJcXT28yaYiaavoB6OSUw18r5LaDX0e8FL4h0Pj/qnPrt99yvsTNghOejRABDdJYlQlA
	 jdtK056BjWYavkY+f4x3gKwrRUzNh5UqMAIje12sv1y1u3s+9oWAVxpy+T4InydqPodIG
	 qREmuSuywFFQdf5fZYYsG3+GfRypiADGaCZDQGzo5xVDokyA7qb2VwPEa+4im2Iot3YYK
	 0kHfx5pX9co6c4jPVSwbXOHz0z27SQ30aJI/Tnkb/1YqxRFitqMI3o/n8cTI4oXTbfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382438;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tpbbIKvkE9OOOgly8tLx5IBmfKVlXS8aJsudiMIHXmg=;
	b=ndF3tMCKCN0GbntXgEESCXZZ648XRuV3GMmxWXy7ohgO68vbjaWhv87pGpV2H1Q9pePJ
	 6hclPujtT3vS7nplSEzbyB+QgAPYfxHad08ktYbsHdvqhL40DBPUU6Kr0EOYcRCYJU1pa
	 qrxBHi8/wtszK7v7AsbkmeEMO3LjohukNjaJEnzSIIomDheO6HiNKhjafTQJl2v/pYJCC
	 ckeI20ImQylAM+W3fZZzG7MUpgF/cPJYDpCQVYot9lUg9pvMYBG/TLPET2nsAqLCC4y0j
	 +lmC0gKSByaz0s6CEKAbX6S3h9jyXYM8X0gK4p5zHukZ1z/o1OkrqwANabJXfPpiUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hjl/3IDy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C673606A335;
	Fri,  4 Dec 2026 11:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hjl/3IDy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2DAB1F00897;
	Fri,  4 Dec 2026 11:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382438;
	bh=tpbbIKvkE9OOOgly8tLx5IBmfKVlXS8aJsudiMIHXmg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hjl/3IDyedd7/Eyf28gnGjHnFk5v8fNC7GeYg5UVgpV500pWlENz/WnI6EBqX2iwo
	 ZPvyXkmv6eDYeIu1UHGMdadcqcN8IVtJslsqK1vdOMfhLwQFccigsuMNfZ+aklUcYU
	 lqb6JvbhvrB9pzuMwcYN70FLs34w5/A7sS2tPZSM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: [PATCH 6.18 412/703] dma: swiotlb: Properly tear down the default pool on exit
Date: Fri,  4 Dec 2026 19:05:11 +0900
Message-ID: <20261204100638.792985066@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Marek Szyprowski <m.szyprowski@samsung.com>

commit 7d4a177d0d9bc0ca04caec9293ccb902a853cc47 upstream.

With CONFIG_SWIOTLB_DYNAMIC enabled, the default memory pool is added to
the io_tlb_default_mem.pools RCU list during initialization. When an IOMMU
takes over DMA translation, swiotlb_exit() tears the default pool down and
clears it with memset(), but leaves its node on the pools list. The list
then contains a zeroed entry with a NULL next pointer, and any later walk
of the list, for example mem_used() when reading the io_tlb_used debugfs
file, dereferences an invalid pointer and crashes.

swiotlb_exit() also leaves the io_tlb_default_mem fields that describe
the pool. io_tlb_default_mem.nslabs and can_grow stay set, so
is_swiotlb_allocated() and is_swiotlb_active() keep returning true, and
swiotlb_find_slots() can schedule dynamic pool allocation after teardown.
Without CONFIG_SWIOTLB_DYNAMIC, a later mapping can reach the zeroed
defpool and hit BUG_ON(area_index >= pool->nareas). Before the pool data
was split out of struct io_tlb_mem, swiotlb_exit() cleared the whole
structure, including nslabs.

Clear can_grow and cancel any pending dyn_alloc work, then remove the
default pool from the list and subtract its slots from nslabs, and wait
for an RCU grace period before clearing it, so that no reader can still
see it. Without CONFIG_SWIOTLB_DYNAMIC, reset nslabs directly.

As a result, with CONFIG_SWIOTLB_DYNAMIC swiotlb no longer silently keeps
working through dynamic or transient pools after an IOMMU has turned it
off, so for example dma-iommu bouncing for untrusted devices reports that
bounce buffers are inactive, as it did before the dynamic pools support.

Fixes: 158dbe9c9a3d ("swiotlb: separate memory pool data from other allocator data")
Fixes: 62708b2ba405 ("swiotlb: add a flag whether SWIOTLB is allowed to grow")
Fixes: 1aaa736815eb ("swiotlb: allocate a new memory pool when existing pools are full")
Closes: https://sashiko.dev/#/bug/linux-f75998aa-65ea-4596-9bb4-fa83773012a3
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261109170603.385791-1-m.szyprowski@samsung.com
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/dma/swiotlb.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/kernel/dma/swiotlb.c
+++ b/kernel/dma/swiotlb.c
@@ -537,6 +537,17 @@ void __init swiotlb_exit(void)
 		return;
 
 	pr_info("tearing down default memory pool\n");
+#ifdef CONFIG_SWIOTLB_DYNAMIC
+	io_tlb_default_mem.can_grow = false;
+	cancel_work_sync(&io_tlb_default_mem.dyn_alloc);
+	spin_lock(&io_tlb_default_mem.lock);
+	list_del_rcu(&mem->node);
+	io_tlb_default_mem.nslabs -= mem->nslabs;
+	spin_unlock(&io_tlb_default_mem.lock);
+	synchronize_rcu();
+#else
+	io_tlb_default_mem.nslabs = 0;
+#endif
 	tbl_vaddr = (unsigned long)phys_to_virt(mem->start);
 	tbl_size = PAGE_ALIGN(mem->end - mem->start);
 	slots_size = PAGE_ALIGN(array_size(sizeof(*mem->slots), mem->nslabs));


