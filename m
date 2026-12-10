Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913475;
	b=5LTTks+X767Cty4F2xf45Rc9VtDjgFk6jngm9zV4WZvJHWmtnMKfTftJoNg+i8JTBiLD
	 SrcnLgKGoFoLMlYvP3vPjOyPQNO9zcDaFkI42+cTgqYqflt/wtr5PFUG9s5sa315sYADS
	 lOk/E2p/z4ChlL/NDbj/KH2hVQ06ZN2QUybZg2zw8+CMNUbJguS7M7kO3l9JDoUrqWzHD
	 jcLTRI6PKMVhYdx6nyss6L+hJz0GY7Sjxqpp3BUUwW3OOdfsgb5pQpNB5+kHb+CXlNf+j
	 c0jJvuG2124NOcO4R/S4m4ZxKUSn9L5mj5mG9uNQQu8Ut3dIi3OvebBcF7e3ZfGN5Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913475;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CEFckZZxpmDaLcKau6zD8OZY0OKzrVl0IuK3zCJKW9A=;
	b=5kR6iK4v5KC8IvX64l9MAE9oAhRZYKbskwrp286AObx8zS/7ecEk325Z40mkW0rN/zvS
	 ml2ES05Js+vPu0WqHzOat2bHGHocSPxHJj/Tg8UqreDgjjLN2rB9Gn1l06PAJgulhdmKv
	 W1f4FcvT55Eg9rKOfkuInmCgFeMGgma5AP0lffy6TntmMQKzsY12xtC7mDmLYr8C8ImQc
	 6t5dJxtW5zkV4EGrnUxuT+C4nXz4oi89hnU7xydUlxKnLINbXNvR2mpMGP9vRHSy/en/C
	 dQiz8DwJ6I551zQx/Y5OEWLPJKeliZKWNnNXvkZro+XkjKFh86o16G55iQ6naow9ghQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="S/wuGvvg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5E3606A31D;
	Thu, 10 Dec 2026 14:37:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S/wuGvvg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F57B1F00A04;
	Thu, 10 Dec 2026 14:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913474;
	bh=CEFckZZxpmDaLcKau6zD8OZY0OKzrVl0IuK3zCJKW9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S/wuGvvgN8vz0/m9QQZ3ake59Fbs52JLIng4SWehyhJAevSssys+KYKlwTq3kX2qL
	 MGezToe+CKqRlvzhTCMhI4zUKnvqYpnGqAeLQEQfRiT8wOOPjJsk/UPqUDJR78xdiC
	 BKm0yLNlPUAJNTcyrKKpbfKc4axGqvUNUZkhKkmM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kiryl Shutsemau <kas@kernel.org>,
	Chris Mason <mason@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 509/588] mm/huge_memory: flush dirty file PMDs before removing rmap
Date: Thu, 10 Dec 2026 14:39:41 +0100
Message-ID: <20261210134044.877294311@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit c818150bf00b0b42ff02bffc6a2c36d4f0ff7a52 ]

Unmapping a file PMD can lose concurrent stores when it races with
writeback. zap_huge_pmd() removes rmap and drops the PMD lock before the
gather flushes the TLB. Writeback can then clean the folio while another
thread can still write through a stale writable TLB entry. Those stores
do not fault and dirty the folio again. Filesystem DAX has the same
problem with its dirty tags.

Commit 5df397dec7c4 ("mm: delay page_remove_rmap() until after the TLB
has been flushed") fixed the same race for PTEs by adding delayed rmap
removal to the mmu_gather infrastructure. The PMD path still removes
rmap before flushing.

Flush the TLB under the PMD lock before removing rmap for dirty file
PMDs. Skip the early flush at address-space teardown, when no users
remain, and for mappings without writeback, including shmem and device
DAX.

Use tlb_can_delay_rmap() to share the PTE path's architecture checks.
On s390, clearing the entry already handles TLB synchronization, and
__tlb_remove_page_size() immediately drops the mapping reference, so
rmap must be removed first. Make the predicate side-effect-free and set
the gather's delayed_rmap flag when an entry is actually queued for
delayed rmap removal.

Queue the folio before the early flush, while the gather still has a
valid range. Keep batching references and drain a full batch only after
dropping the PMD lock. The early flush resets the gather's TLB state,
so draining the batch does not flush that range again.

Although writing to files through mmap is generally discouraged,
unmapping such mappings may become slower: each dirty file PMD now
requires a TLB flush under the PMD lock. Future work should properly
extend the delayed-rmap machinery to PMDs and hold the PMD spinlock
across multiple entries, so their TLB invalidations and rmap removals
can be batched.

Fixes: 4b4bb46d00b3 ("dax: clear dirty entry tags on cache flush")
Cc: stable@vger.kernel.org
Reported-by: Kiryl Shutsemau <kas@kernel.org>
Closes: https://lore.kernel.org/linux-mm/aoWw_iKEDLjKL2jr@thinkstation/
Reported-by: Chris Mason <mason@kernel.org>
Link: https://git.kernel.org/linus/5df397dec7c4c08c23bd14f162f1228836faa4ce
Suggested-by: Lance Yang <lance.yang@linux.dev>
Suggested-by: Usama Arif <usama.arif@linux.dev>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Fixes: 2d6692e642e7 ("drm/i915: Start writeback from the shrinker")
Signed-off-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261116-dirty_file_pmd-v2-2-571883053174@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Applied the folio-removal changes directly in zap_huge_pmd() because the upstream helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/asm-generic/tlb.h |   10 +++-------
 mm/huge_memory.c          |   23 +++++++++++++++++++++--
 mm/memory.c               |    2 +-
 mm/mmu_gather.c           |    2 ++
 4 files changed, 27 insertions(+), 10 deletions(-)

--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -292,11 +292,7 @@ extern bool __tlb_remove_page_size(struc
 bool __tlb_remove_folio_pages(struct mmu_gather *tlb, struct page *page,
 		unsigned int nr_pages, bool delay_rmap);
 
-/*
- * This both sets 'delayed_rmap', and returns true. It would be an inline
- * function, except we define it before the 'struct mmu_gather'.
- */
-#define tlb_delay_rmap(tlb) (((tlb)->delayed_rmap = 1), true)
+#define tlb_can_delay_rmap() (true)
 extern void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma);
 
 #endif
@@ -306,8 +302,8 @@ extern void tlb_flush_rmaps(struct mmu_g
  * delay anything. That is used on S390, which flushes remote
  * TLBs synchronously.
  */
-#ifndef tlb_delay_rmap
-#define tlb_delay_rmap(tlb) (false)
+#ifndef tlb_can_delay_rmap
+#define tlb_can_delay_rmap() (false)
 static inline void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma) { }
 #endif
 
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2344,6 +2344,8 @@ int zap_huge_pmd(struct mmu_gather *tlb,
 	} else {
 		struct folio *folio = NULL;
 		int flush_needed = 1;
+		bool delay_rmap = false;
+		bool force_flush = false;
 
 		if (pmd_present(orig_pmd)) {
 			struct page *page = pmd_page(orig_pmd);
@@ -2373,13 +2375,28 @@ int zap_huge_pmd(struct mmu_gather *tlb,
 			 * Use flush_needed to indicate whether the PMD entry
 			 * is present, instead of checking pmd_present() again.
 			 */
-			if (flush_needed && pmd_dirty(orig_pmd))
+			if (flush_needed && pmd_dirty(orig_pmd)) {
 				folio_mark_dirty(folio);
+				/*
+				 * Remove rmap after the TLB flush if stale TLB entries
+				 * could still be used to write to a mapping that
+				 * supports writeback.
+				 */
+				if (!tlb->fullmm && vma->vm_file &&
+				    mapping_can_writeback(vma->vm_file->f_mapping))
+					delay_rmap = tlb_can_delay_rmap();
+			}
 			if (flush_needed && pmd_young(orig_pmd) &&
 			    likely(vma_has_recency(vma)))
 				folio_mark_accessed(folio);
 		}
 
+		if (delay_rmap) {
+			force_flush = __tlb_remove_page_size(tlb, &folio->page,
+							     false, HPAGE_PMD_SIZE);
+			tlb_flush_mmu_tlbonly(tlb);
+		}
+
 		/*
 		 * Only present folios are rmappable. Remove the rmap after
 		 * transferring young+dirty to the folio.
@@ -2390,7 +2407,9 @@ int zap_huge_pmd(struct mmu_gather *tlb,
 		}
 
 		spin_unlock(ptl);
-		if (flush_needed)
+		if (force_flush)
+			tlb_flush_mmu(tlb);
+		else if (flush_needed && !delay_rmap)
 			tlb_remove_page_size(tlb, &folio->page, HPAGE_PMD_SIZE);
 	}
 	return 1;
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1655,7 +1655,7 @@ static __always_inline void zap_present_
 		ptent = get_and_clear_full_ptes(mm, addr, pte, nr, tlb->fullmm);
 		if (pte_dirty(ptent)) {
 			folio_mark_dirty(folio);
-			if (tlb_delay_rmap(tlb)) {
+			if (tlb_can_delay_rmap()) {
 				delay_rmap = true;
 				*force_flush = true;
 			}
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -168,6 +168,8 @@ static bool __tlb_remove_folio_pages_siz
 	struct mmu_gather_batch *batch;
 
 	VM_BUG_ON(!tlb->end);
+	if (delay_rmap)
+		tlb->delayed_rmap = 1;
 
 #ifdef CONFIG_MMU_GATHER_PAGE_SIZE
 	VM_WARN_ON(tlb->page_size != page_size);


