Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916516;
	b=Vrg7zJSk3Z5wZ65qeHLGbIZTOm6q+f7NTPROgFps4uGLfPLT4U1NWMlwLzp56Kghc8VR
	 Wc4swOXGmUInP96TEtbhK481pQXfY2+PaYuVI9qeOT6PH5UIpNyOQJDBTH+nrWbn48R64
	 e6eGtkE8Oy3OU1LJRuPng8F0c7gInEqy9Pi2Z6Ab7F4ZfzvtmvcMZP5oBEFcOBkDDanzp
	 FPBs1NSyfYCXJJ7YZVSMVjGJczCAvUXyOhtmLnYpl5HBCdjLOg/u8VDQ9JVnLeRaLf9l3
	 cdYAwYmU3RJFkXmSaKJFFmYO+MnMIEw5bgr/y5Op71cpvT66R9S7+n5ghvbbFL4a5ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K6/WaihiVH2u616T0volgxg5590JkxvyaKEzEh1HDjo=;
	b=TE485CGboYGJr31ouJkJyIpDN81UW6c+CrjoLOWDc+lpdfYTQ+joEfBR46/G1DGM7avC
	 HeTVa/Y0xg23aUxYG6ZYcvNdYFaB4KYZqn5WWHBlNebOQ7O7ThCPHuORQ4zoVImyRuACK
	 gSJR5QxXyrS7LSegGBASnj7Gh7fqkFj6MQiFSDlUNINTum/aqHuGyO1c0e31Leat9zu4A
	 SZ93hBg47Kt7fDdl/MOb+nTK2MxqRBLUTlLFiyHHKdVqCoqkTbXwmk2ACAgA/AkSAIAYY
	 +z0FAdFyczLuQDp8Pzg/2FcXfYhHXWQEUeq27WDYA1/QYlzFdFz/ZTkwGepm4EtWqYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pLZ9gISa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2ABC606A31A;
	Thu, 10 Dec 2026 15:28:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pLZ9gISa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 410F41F00A04;
	Thu, 10 Dec 2026 15:28:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916515;
	bh=K6/WaihiVH2u616T0volgxg5590JkxvyaKEzEh1HDjo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pLZ9gISaaWuNhZrA68KfqRxOXS9vCPCCaG9sRZ7JdX4IHFXHHz/LFteud3VqIyWM+
	 g6wS3FyybFvyEAvRmmQ91RDyAqIajTmV4lPbTdSnuHfpauK82r9ro/hdEWA8/KId6J
	 yLWh0tHp7XT2OpJ/QRbHUjOJEiPE1M4awR6kTC74=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 404/502] mm/mmu_gather: flush pending references early before the folio limit
Date: Thu, 10 Dec 2026 14:39:12 +0100
Message-ID: <20261210134033.861369461@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit 317bd7d28b248fd4d4e14614d7c30b17a36ef4d7 ]

When a task zaps mappings (e.g., MADV_DONTNEED), it can drop the PT lock
and defer dropping the folio references. In the meantime, page faults
can refault pagecache folios, creating more references for the same
folios. These deferred references can build up over multiple VMAs.

Let's just request a flush after enqueueing folios whose refcount reached
a certain threshold. Start flushing well before new references are refused,
regardless of the caller's privileges.

When returning "true" from __tlb_remove_folio_pages_size(), PTE zapping
will flush the TLB before dropping the PT lock, but drop the references
afterwards. Refaults can still race with that, but flushing early reduces
the risk of letting others hit the limit.

This is a temporary measure until we have something better.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-3-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Moved the refcount check from the multi-page folio path to just after each single-page enqueue in __tlb_remove_page_size(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/asm-generic/tlb.h |  6 +++---
 include/linux/mm.h        |  2 ++
 mm/memory.c               |  4 ++--
 mm/mmu_gather.c           | 10 ++++++----
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index 4a8a0e363af50..9cbcf89840ab9 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -72,9 +72,9 @@
  *  - tlb_remove_page_size() / __tlb_remove_page_size()
  *
  *    __tlb_remove_page_size() is the basic primitive that queues a page for
- *    freeing. __tlb_remove_page() assumes PAGE_SIZE. Both will return a
- *    boolean indicating if the queue is (now) full and a call to
- *    tlb_flush_mmu() is required.
+ *    freeing. __tlb_remove_page() assumes PAGE_SIZE. Both return true when
+ *    a call to tlb_flush_mmu() is required, either because the queue is
+ *    full or a folio is near its refcount limit.
  *
  *    tlb_remove_page() and tlb_remove_page_size() imply the call to
  *    tlb_flush_mmu() when required and has no return value.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 8bce7f49b6e99..edd6e52e85ee2 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1444,6 +1444,8 @@ static inline bool put_devmap_managed_page(struct page *page)
 #define folio_ref_zero_or_close_to_overflow(folio) \
 	((unsigned int) folio_ref_count(folio) + 127u <= 127u)
 
+#define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
+
 /**
  * folio_get - Increment the reference count on a folio.
  * @folio: The folio.
diff --git a/mm/memory.c b/mm/memory.c
index a3f48457a2446..35a9457042bad 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1523,8 +1523,8 @@ static unsigned long zap_pte_range(struct mmu_gather *tlb,
 	pte_unmap_unlock(start_pte, ptl);
 
 	/*
-	 * If we forced a TLB flush (either due to running out of
-	 * batch buffers or because we needed to flush dirty TLB
+	 * If we forced a TLB flush (either to release batched
+	 * references or because we needed to flush dirty TLB
 	 * entries before releasing the ptl), free the batched
 	 * memory too. Come back again if we didn't do everything.
 	 */
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index f1989cdadca4a..985be8c34f903 100644
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -126,11 +126,13 @@ bool __tlb_remove_page_size(struct mmu_gather *tlb, struct encoded_page *page, i
 #endif
 
 	batch = tlb->active;
-	/*
-	 * Add the page and check if we are full. If so
-	 * force a flush.
-	 */
+	/* Add the page before deciding whether we need to flush. */
 	batch->encoded_pages[batch->nr++] = page;
+	/* Flush pending references well before the refcount can overflow. */
+	if (unlikely((unsigned int)page_count(encoded_page_ptr(page)) >=
+		     FOLIO_REF_COUNT_FLUSH_LIMIT))
+		return true;
+
 	if (batch->nr == batch->max) {
 		if (!tlb_next_batch(tlb))
 			return true;
-- 
2.53.0



