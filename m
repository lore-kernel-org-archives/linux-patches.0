Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914138;
	b=NHWnE8oHz5QZmuLM18yJlA352hCV/6qMPRaqOUqixQqn8RtJLoJI/CcXWi81FrxmjYwT
	 mdP8ERbPzgewNmjCcByoXEbk6BxUrUmfT55BAUeoT3jVhzD/nRzLROvjt1sAlOQHGjrHj
	 8+EIascFQD8A19MlPN+W1PSWlSA/SKUavi+VRxYWyTQy072idHJ48QmLEc1N3h1MZapll
	 I5+WOr4b3aSD04b8zXMXXVRbZPIi18hpPkCFAW3vQBTGla46jc/XEIQy/K2+g4e0KFi5T
	 SmsZ0+Pz2r2GpsTdLNwd6/JAtrdipZfIhzQNxOogrYP3tRoH0RhXTB6cvdGS9fITtAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914138;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FnQWCDsEZVbuK7eJTJ8/+SYLvIaf7SiAATRXPaf8AuE=;
	b=s2M9+5EOrSwKq725iTYLTP1L75RY4yD3oSPdMH9t7AP59AnQOF0KctsdCBa7Acvq3fpm
	 jBiXb4tDcfPE26vHfeuAgKp8gDxMLu6u2nq6DQp0HACT9ASGLchI0gjsXReiHfsZhNBfX
	 bARC9RyJ5GN3wJm2G53MIy+78PZ2arTNtPH4bAM46iNvfoPJGv4/BAn9tERbUme8GnhSz
	 xGnHV+u72uZNpwk4t6wzy0Y5flNgnoEjAvptqFNPj5XgA1S4aoBgUJKlYqaSc1wWnGc7E
	 hlTrrD31uiY6HNasDmfTn3654l+QS3gnZ4LeckZg5E39zBEsjC8OLsLgqjYvSkqrFdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O88paY3L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95154606A336;
	Thu, 10 Dec 2026 14:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O88paY3L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06DE1F0092B;
	Thu, 10 Dec 2026 14:48:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914138;
	bh=FnQWCDsEZVbuK7eJTJ8/+SYLvIaf7SiAATRXPaf8AuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O88paY3L+avyTmxJelAikJJSmqa1dr5kqms5Yc/8Q+KUnquweK6Q6lJE2+xHfdX8e
	 0s3Ne+LRR9BrBhOJVst3hYBsBWafY2VXutQyAwuRbAxuTzSy3/ZEqnoolJUrgOiw+v
	 bv2za5gyT3jnA8I40NEcUzDFFkTMInQfWXppy8ow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.12 161/592] mm/mmu_gather: delay rmap removal on UP as well
Date: Thu, 10 Dec 2026 14:33:52 +0100
Message-ID: <20261210134036.559371259@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

commit 7260adf3a1225a9476f65b50162f0a37fd0831ae upstream.

Commit 5df397dec7c4 ("mm: delay page_remove_rmap() until after the TLB
has been flushed") introduced delayed rmap removal of dirty pages until
after the TLB flush, so writeback cannot clean a page that is still
writable through a stale TLB entry.

It skips this on UP, because on UP there are no remote TLBs (single CPU)
and because the PTL prevents preemption.

The PTL prevents preemption while removing the rmap, but the local TLB
flush is usually only performed after dropping the PTL.

Consequently, after dropping the PTL we could reschedule to another
thread of the same mm, which does not flush the TLB. A kworker could
then run into the original race with writeback: it cleans the folio,
but the other thread can still modify it through the stale TLB entries,
and these writes get lost.

Fix it by simply not special-casing UP. Now, only architectures that
select MMU_GATHER_NO_GATHER (s390) will skip delay_rmap handling.

Fixes: 5df397dec7c4 ("mm: delay page_remove_rmap() until after the TLB has been flushed")
Cc: stable@vger.kernel.org
Reported-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Closes: https://lore.kernel.org/r/avrxOt_GyXLXNqtR@gremlin
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Acked-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Link: https://patch.msgid.link/20261116-dirty_file_pmd-v2-1-571883053174@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/asm-generic/tlb.h |    6 +-----
 mm/mmu_gather.c           |    2 --
 2 files changed, 1 insertion(+), 7 deletions(-)

--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -272,23 +272,19 @@ extern bool __tlb_remove_page_size(struc
 bool __tlb_remove_folio_pages(struct mmu_gather *tlb, struct page *page,
 		unsigned int nr_pages, bool delay_rmap);
 
-#ifdef CONFIG_SMP
 /*
  * This both sets 'delayed_rmap', and returns true. It would be an inline
  * function, except we define it before the 'struct mmu_gather'.
  */
 #define tlb_delay_rmap(tlb) (((tlb)->delayed_rmap = 1), true)
 extern void tlb_flush_rmaps(struct mmu_gather *tlb, struct vm_area_struct *vma);
-#endif
 
 #endif
 
 /*
  * We have a no-op version of the rmap removal that doesn't
  * delay anything. That is used on S390, which flushes remote
- * TLBs synchronously, and on UP, which doesn't have any
- * remote TLBs to flush and is not preemptible due to this
- * all happening under the page table lock.
+ * TLBs synchronously.
  */
 #ifndef tlb_delay_rmap
 #define tlb_delay_rmap(tlb) (false)
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -48,7 +48,6 @@ static bool tlb_next_batch(struct mmu_ga
 	return true;
 }
 
-#ifdef CONFIG_SMP
 static void tlb_flush_rmap_batch(struct mmu_gather_batch *batch, struct vm_area_struct *vma)
 {
 	struct encoded_page **pages = batch->encoded_pages;
@@ -90,7 +89,6 @@ void tlb_flush_rmaps(struct mmu_gather *
 		tlb_flush_rmap_batch(tlb->active, vma);
 	tlb->delayed_rmap = 0;
 }
-#endif
 
 /*
  * We might end up freeing a lot of pages. Reschedule on a regular


