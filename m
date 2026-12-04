Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386579;
	b=Vx0MfOaFiPVleMozmL2mHi83O82Te2fgwkxV3CUrKMGrBjfQqTXhXWVKc2nBBGWEjcz5
	 aY4L7DO+/GRUwAZCp6l9QICGIDr3ilr9DbEQusPVnidRDoFdhzbYq5uGDfGCqS/O0g6Hj
	 rNlbaMfc89hfR+VC3aJle5VuRj/DB3a6F9zhfE7Dgt1hAAMVWNTWPwQR6MAPNpUar91cN
	 D+dOFON+BSeVIIUgNjtHLQJVqpOhG7XdkViJISwkjPDJh8dgLHfYN3TPQmvMvak7vRt8h
	 flXvF1Iq3o69+iw4eT84i/dn0q/jKq6ldhVHN0/4ISRUxZJHyUl7tCt+oDo7Lo6WEsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KTi0fyePZ/2Qk5EGICibJR2q/To6qIsC7RRise/qtUg=;
	b=ljCRLt9G6+Dte46z3ux6qZsBBQGLOXWOW48lei205ZM8tht3R71yRUvfq1b10qu7RElP
	 uMppkm4AaiaqqzczWRbJRW+HU9hjaPkkVGcBKyPnZIqvd6K/thEyM1iqKo8xA9SaaPX+N
	 QUTJLOQDw4fOjX2qA7t7S+XKvvKMJngWPMadPsviX5w4LZmKyQCHiKngE9nvbCrDc0Rxw
	 /8TvuAWSBYTjc8suhkpjrE1Sr0Dw5je6lXMdbDX5KHHOKd66ouJKbqvU9i/HEbIPM1Jp7
	 edsMRbhxYsiWw/4vQEOmW3BOCSLJr+cSPFkVLXBrpqmBOyT9H2fTp91TQtnLN4VI2iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NtXAOuX2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34877606A334;
	Fri,  4 Dec 2026 12:16:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NtXAOuX2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0C901F000C2;
	Fri,  4 Dec 2026 12:16:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386579;
	bh=KTi0fyePZ/2Qk5EGICibJR2q/To6qIsC7RRise/qtUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NtXAOuX2SrjFBu9w++d2GUC8HyLm4xymA1PSCzwy7fMsI3KYd7MKyPojrYLXVUeiY
	 0hxiVyvR4BLhLEXXHa0YB3whg/pB7PYf3TGEx/gAj7gYvVmfLFHQcUzNZcpvH7pB77
	 ZF/6Y6eYkVTAM1AlxTYY2OfDf+1FFsibrxMjg3rk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>
Subject: [PATCH 6.6 1021/1167] dma: swiotlb: Properly tear down the default pool on exit
Date: Fri,  4 Dec 2026 19:07:28 +0900
Message-ID: <20261204100728.801255201@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


