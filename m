Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444237;
	b=2g6d4C/37d77g/UI4G2MNdC55GMKagGVkSXEx0h70W0+JRfVP0rxJL/IEnfcHbhM6f4S
	 wy7aZORDSpIfJ1cL2AWHI9gUSfOHEG+V9o3KEND7DGezM2eoyCUBwBioOS31RsHhJUbfU
	 qVcR/kxttIm7n7oCXDHWjmk+CsW5q30eejO1/2W4OV58mMDRJCTsSgmkuvu1/PWrKPrzk
	 Af2h1whSpfDR4OQQwaVffGDajMTzLGw0qgE34EY/4GYUEgiDU2I8z6AobQj+j6or5fEJL
	 SqdmrKV4okqHEDnl+FFZJKvmD8BewlD4ijhUznwIsAG1qkoZI2Gjox7UM1UhzbXlqkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VrAZc9d73j7mAS7Jv0x5nysDW89RWOLIXYl4EGxPZQc=;
	b=sKmFsTTn7bmIXMbG8iiBluWL+yVYq7I63CUVbLGN6CsnSQJelnyx3a0f3Vt/wNWMBQ+R
	 Ms4Lfb13MLn3SHNNAww0txtm1ks/Ige5j3qx7l9WvPe5aIZpYLowPzB1uCOYwH/CV3wJM
	 TKIr4pEAqZkzIhRBGV8/Qoy/hQ2FWOvGMN+9fiO7R8jbPcCfAcvz++kQmaGr0kocmKaW6
	 j2D1zRqwq0KFOrMBaIJrWz9OOBg7pn+9h8ZRI2Y8ynLjnl0ur9T2gD43zs467vn727OBb
	 34p2lMpSYdvGeUMjsTeZ2Nb0peWpY0fRiGJpdbtAewkbEW8h0uGDe8FxedIeqf33Lxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LP+wKn3C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FC6606A6AF;
	Wed, 16 Dec 2026 18:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LP+wKn3C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A7DE1F02804;
	Wed, 16 Dec 2026 18:03:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444237;
	bh=VrAZc9d73j7mAS7Jv0x5nysDW89RWOLIXYl4EGxPZQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LP+wKn3CUP2Kao4mq1EKQbQ/LB1v5ftgTiIA2xQNRuCo0PnWSEFkRvbLEua8ENqDr
	 kfBHMT6lIbUE3Xp8m4crwEgvQAaiyV3WF7UcMHN7HGPTpLybWe1FDc+cu0UB4IVMCF
	 OP0Pi6ZbN9Eu5C3GoaT13lSO4Nocx5351Ly8QkQI=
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
Subject: [PATCH 6.1 011/540] mm/huge_memory: flush dirty file PMDs before removing rmap
Date: Wed, 16 Dec 2026 15:44:28 +0100
Message-ID: <20261216145246.528940000@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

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
[ sashal: Used the existing gather configuration in place of the missing delayed-rmap flag in the page-based zap_huge_pmd(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/asm-generic/tlb.h |  2 ++
 mm/huge_memory.c          | 25 ++++++++++++++++++++++---
 2 files changed, 24 insertions(+), 3 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index ac0c89a6df2c6..1efe6c510e59b 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -265,6 +265,8 @@ extern bool __tlb_remove_page_size(struct mmu_gather *tlb, struct page *page,
 				   int page_size);
 #endif
 
+#define tlb_can_delay_rmap() (!IS_ENABLED(CONFIG_MMU_GATHER_NO_GATHER))
+
 /*
  * struct mmu_gather is an opaque type used by the mm code for passing around
  * any data needed by arch specific code for tlb_remove_page.
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 08ea68bcf7461..95884406feb65 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1653,6 +1653,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 {
 	pmd_t orig_pmd;
 	spinlock_t *ptl;
+	bool flush_early;
 
 	tlb_change_page_size(tlb, HPAGE_PMD_SIZE);
 
@@ -1668,16 +1669,26 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 	orig_pmd = pmdp_huge_get_and_clear_full(vma, addr, pmd,
 						tlb->fullmm);
 	tlb_remove_pmd_tlb_entry(tlb, pmd, addr);
+	/*
+	 * Stale writable translations must be gone before writeback can
+	 * observe that this dirty file PMD has been unmapped.
+	 */
+	flush_early = tlb_can_delay_rmap() && !tlb->fullmm &&
+		      pmd_present(orig_pmd) && pmd_dirty(orig_pmd) &&
+		      vma->vm_file && mapping_can_writeback(vma->vm_file->f_mapping);
 	if (vma_is_special_huge(vma)) {
 		if (arch_needs_pgtable_deposit())
 			zap_deposited_table(tlb->mm, pmd);
+		if (flush_early && vma_is_fsdax(vma))
+			tlb_flush_mmu_tlbonly(tlb);
 		spin_unlock(ptl);
 	} else if (is_huge_zero_pmd(orig_pmd)) {
 		zap_deposited_table(tlb->mm, pmd);
 		spin_unlock(ptl);
 	} else {
 		struct page *page = NULL;
-		int flush_needed = 1;
+		bool queue_page = true;
+		bool force_flush = false;
 
 		if (pmd_present(orig_pmd)) {
 			page = pmd_page(orig_pmd);
@@ -1688,7 +1699,7 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 			VM_BUG_ON(!is_pmd_migration_entry(orig_pmd));
 			entry = pmd_to_swp_entry(orig_pmd);
 			page = pfn_swap_entry_to_page(entry);
-			flush_needed = 0;
+			queue_page = false;
 		} else
 			WARN_ONCE(1, "Non present huge pmd without pmd migration enabled!");
 
@@ -1702,6 +1713,12 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 
 			if (pmd_present(orig_pmd) && pmd_dirty(orig_pmd))
 				folio_mark_dirty(page_folio(page));
+			if (flush_early) {
+				force_flush = __tlb_remove_page_size(tlb, page,
+								     HPAGE_PMD_SIZE);
+				queue_page = false;
+				tlb_flush_mmu_tlbonly(tlb);
+			}
 		}
 
 		/* Remove the rmap after transferring the dirty bit to the folio. */
@@ -1711,8 +1728,10 @@ int zap_huge_pmd(struct mmu_gather *tlb, struct vm_area_struct *vma,
 		}
 
 		spin_unlock(ptl);
-		if (flush_needed)
+		if (queue_page)
 			tlb_remove_page_size(tlb, page, HPAGE_PMD_SIZE);
+		else if (force_flush)
+			tlb_flush_mmu(tlb);
 	}
 	return 1;
 }
-- 
2.53.0



