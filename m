Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915740;
	b=ultMR4HKwaZj1VhZCUbHU9cvC8SQQSnwxLpE0lg9ozH1XGyy/2gn6Wm1YaHx93G50D2Y
	 tMd+TLptTQz6dfa7hlXteVdlF1NsUDQRI2NY4yDeVDmZSjIQ7dJhrUDqwG+7IdG8fPZoZ
	 5e1qw/DOBi+btl+jpBTXTH5mzQDT34gz0OsBQ3aY0LhKCFp+T8HWHO4Th4HnC8NqMdpz3
	 2ofvchthGOGS0zq4BLbw0IgH6Gm026Dc/pFvwS1IBSPgKPNwRPuwo/DS1qCrIWCCFS55e
	 MnU3xV/NoVUbryREIP9h/QNQCcwkXkRQ7qn0DDsPuq6u/LWoQWoKdVYwSmJIFOZjDbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915740;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LRY76AgPl6fAH25Pt6kKCS71CP3wr3dogBbHdVEXi8=;
	b=cdvCKWYtqCht//4l5RIhQb1C/nX7SOybkEvGGxJAxVxDmFbMkMKU136bJTR12F1RJr4H
	 D2+9hFgy6HMs9ZS2N+2Zo8VmqtjploAbmR5Jqt2ryQNxsUsa2hIJdHLoywSTVuMEaHVWQ
	 S+5yxrUhUr6AZQ5T67d2OcQxf7Hsz6yjj1iaQpS+2r9yvHl+QZ5F4wXTacEGoVQjoCS8E
	 NgdhVmi3EDWtVm8DPawKpFzTiYi1FUupVqau2Gvc010yGUcSsMf/L6jDYES87vuILbqgE
	 QzdOtiOF9wOxH7igUQrUoAS9fxiH+Lzd+uyLySRhsK8XmA/4xbrx+WTfs3QirLh/kMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wy3BTra6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CFE606A31A;
	Thu, 10 Dec 2026 15:15:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wy3BTra6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD841F0092B;
	Thu, 10 Dec 2026 15:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915740;
	bh=5LRY76AgPl6fAH25Pt6kKCS71CP3wr3dogBbHdVEXi8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wy3BTra6nWImo9F5ehlVzQwQXPI3nUEbazn3ftRraqDMqezPzNkA0R65RE2P8ITdu
	 N6lJ2eM6kdf6dCKcvTWoWcmE27kAUMwXoZGPbh+NPrTLC1Nw0IgyCkwBqeJa7c+19S
	 IlqOdQ7NySNmbBJALRD2Zc51894xCML0rroPYlkw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.6 137/502] mm/mmu_gather: delay rmap removal on UP as well
Date: Thu, 10 Dec 2026 14:34:45 +0100
Message-ID: <20261210134026.839594904@linuxfoundation.org>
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
@@ -265,23 +265,19 @@ extern bool __tlb_remove_page_size(struc
 				   struct encoded_page *page,
 				   int page_size);
 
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
 	for (int i = 0; i < batch->nr; i++) {
@@ -81,7 +80,6 @@ void tlb_flush_rmaps(struct mmu_gather *
 		tlb_flush_rmap_batch(tlb->active, vma);
 	tlb->delayed_rmap = 0;
 }
-#endif
 
 static void tlb_batch_pages_flush(struct mmu_gather *tlb)
 {


