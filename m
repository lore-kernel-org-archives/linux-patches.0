Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910402;
	b=l2GPuPOmBrYKJXpId8mm+y5TuOu2s5Hj7rZcQY8xi3POy9oRhAWGltpCqR9EhZviK1kK
	 sZ9gIkiZEsHinh5N/+Z01Z/wL6ltouOmHlXhtVWvBG+eqb0AHYs/BvT7QWSRK+Js8K92G
	 xY1nHgebFCjPkyYzSL7gNVv651O7EDRr6H10GvrfmvFqyVEKCaC1Z0IPrEgoKdSAsRHfx
	 h+z9SC+SaY9bG4D1QklyMBthDzemBzbERo5escHBIEEN5YX8I+v2W3syY3M5vgFbbXKxn
	 jYkKrklnrWW7KqzNQsSb6qU/FE98KIQ9TGAJOfLkuwA84Lk738851Us39JfR4wkLcyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/6P5th8XK5bimBjfRb9t1LcHiGPth0a3jxhbwgXOiYA=;
	b=GzKhUhsYFDf/UTqd+5dH8hD03y9vyd0m4phSrnurpcl4I3VXNOclzSAdueksbRTuvG4S
	 OZsRH6DCx1ibpN0hffN/eGT3EsrFZE2NysySUMVvv5ek4Gpld4ChTVxXFO0Fwgr3tPCe+
	 fasMBC9Ev+6ENqU3boJ2G3N2VG/JvE6VeAIoDe7K+OK+EfyoaSiJ9XB8M8MJOIteuUTS2
	 JGyKSS04E5YkJZP5Bi0EgxjbPC/3IergGvOH6dl/dJnP/JdDJNM4zvLxetexbD8Kd2p2w
	 LtvGEwim+yo+DcSy+iS1Cf7lNTaFuo+DsjMCaY8AMBvINtmhpOQcPrpknb+iUwtq6tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H5qTQahx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E4E606A31D;
	Thu, 10 Dec 2026 13:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H5qTQahx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22C0E1F0092B;
	Thu, 10 Dec 2026 13:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910402;
	bh=/6P5th8XK5bimBjfRb9t1LcHiGPth0a3jxhbwgXOiYA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H5qTQahx2vvCPNwnhHPas/ptD0r26zScds5qoZ1IxXkel9p8jcP4/Q9X8ViIREgI/
	 YNbMdQEJ1oi2XJOMzfqwWBJloslU5HRH9hyu+WsGk36eM+M7r6gE9LH3AhV2CupNEy
	 /WGJwAFc3xfwO7cjdnOjwUzg4wvEwS4TGaJzoBIw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 100/509] mm/mmu_gather: delay rmap removal on UP as well
Date: Thu, 10 Dec 2026 14:34:07 +0100
Message-ID: <20261210134026.023902957@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -295,23 +295,19 @@ extern bool __tlb_remove_page_size(struc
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
@@ -49,7 +49,6 @@ static bool tlb_next_batch(struct mmu_ga
 	return true;
 }
 
-#ifdef CONFIG_SMP
 static void tlb_flush_rmap_batch(struct mmu_gather_batch *batch, struct vm_area_struct *vma)
 {
 	struct encoded_page **pages = batch->encoded_pages;
@@ -91,7 +90,6 @@ void tlb_flush_rmaps(struct mmu_gather *
 		tlb_flush_rmap_batch(tlb->active, vma);
 	tlb->delayed_rmap = 0;
 }
-#endif
 
 /*
  * We might end up freeing a lot of pages. Reschedule on a regular


