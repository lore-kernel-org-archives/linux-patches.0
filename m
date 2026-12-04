Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381561;
	b=vy8TvGW/NOB1k4Hs5WNt4K+CUXpSwURWPsBSt/D/O99AHbPpVybRqbK7UAFtBbH/+HbI
	 Gdv6pCPGIQHVnJ/7VzOWxGXohtad2s8b6tF2fXQKCrUMHBlRHSYRFA26j3/4X6KhqpWIH
	 JEFAE4yq3PPTmI/UjUEYhLevXVm8AwLAWG2y4wyG0oTBsPkN8L3dSib+Qr0FhICyXbCcn
	 N+4Vvtur5Mx75Zr0A/IVLgLEF3jCG964F6+MxGtH4WOO+itYh/98m/SSg6hyvMQs8Ea+f
	 nJl1KpwlPqliID2L3WM8ULiYpBzgEgurnI60XKVS94wKPOqansufzaL+ZHU13sEskwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381561;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JKlNQ6FLgly84hPtRrU9K+LVs4qOS6MkXrfmXxNL99E=;
	b=09XrIy2ZXU7ffcRXRHzWsNkugCg+Gp+qaT1NwR1Ya4CHEijGA3L4EpO6WDoGwmLwoHQx
	 rPtcaJX5/tkG/QQyoegUbrE7wZitQA1fYiSxUE1zSccCblPMvtlXHbRH55wMgHXf+Szoy
	 wSBbRG98nVr82XWkuThQD0/BaZ1CdVoypH+HOjox8U7SpNMVmpBUlScKxylvs0dIZoRP/
	 eWuin5OcamXNhFkqx0WR2zzCldXRbZNlm/29MamkDD3OReDdOCGKK0vdLtNss6UI/veIQ
	 pWiP8aCaxRlyZ0Rn/0sIkyYWmGPuWzlVp9qphRYpHoEPIomcztDZ3iuyuMLqT9E+xwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X1XqsGyT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19C2606A32F;
	Fri,  4 Dec 2026 10:52:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X1XqsGyT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E4FC1F0092C;
	Fri,  4 Dec 2026 10:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381561;
	bh=JKlNQ6FLgly84hPtRrU9K+LVs4qOS6MkXrfmXxNL99E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X1XqsGyTWWdUtyJXllA6YosALh8jVnKUrENc5J/6hUIRVncOF6J4Irkmi/ufn1Su1
	 RIK2GDRycyuZ5F3bz6z0Q/eotxYdYu6PRXSOe8X15lW4PfOeeHxlACiZmUgC9GR5Nf
	 uMUWLx9iVFfRNrVdW4dmKGkrKliNoTlua+WYcj/4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 078/703] Revert "mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback"
Date: Fri,  4 Dec 2026 18:59:37 +0900
Message-ID: <20261204100629.806644780@linuxfoundation.org>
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

This reverts commit d73f79d1a2c26a8cdf0558d9a0203ee64d9b4f51.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/hugetlb_vmemmap.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index efe4bcc85da2c..a39f9793df69a 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -207,8 +207,6 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
 
 	/* Remapping the head page requires r/w */
 	if (unlikely(walk->nr_walked == 0 && walk->vmemmap_head)) {
-		VM_WARN_ON_ONCE(!PageHead((const struct page *)addr));
-
 		list_del(&walk->vmemmap_head->lru);
 
 		/*
@@ -220,8 +218,6 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
 
 		entry = mk_pte(walk->vmemmap_head, PAGE_KERNEL);
 	} else {
-		VM_WARN_ON_ONCE(!PageTail((const struct page *)addr));
-
 		/*
 		 * Remap the tail pages as read-only to catch illegal write
 		 * operation to the tail pages.
@@ -236,28 +232,33 @@ static void vmemmap_remap_pte(pte_t *pte, unsigned long addr,
 static void vmemmap_restore_pte(pte_t *pte, unsigned long addr,
 				struct vmemmap_remap_walk *walk)
 {
-	struct page *src = pte_page(ptep_get(pte)), *dst;
+	struct page *page;
+	struct page *from, *to;
+
+	page = list_first_entry(walk->vmemmap_pages, struct page, lru);
+	list_del(&page->lru);
 
 	/*
-	 * When rolling back vmemmap_remap_free(), keep the copied head page
-	 * mapping and restore only PTEs currently pointing at the shared tail
-	 * page.
+	 * Initialize tail pages in the newly allocated vmemmap page.
+	 *
+	 * There is folio-scope metadata that is encoded in the first few
+	 * tail pages.
+	 *
+	 * Use the value last tail page in the page with the head page
+	 * to initialize the rest of tail pages.
 	 */
-	if (walk->vmemmap_tail && walk->vmemmap_tail != src)
-		return;
-
-	VM_WARN_ON_ONCE(PageHead((const struct page *)addr));
-
-	dst = list_first_entry(walk->vmemmap_pages, struct page, lru);
-	list_del(&dst->lru);
-	copy_page(page_to_virt(dst), page_to_virt(src));
+	from = compound_head((struct page *)addr) +
+		PAGE_SIZE / sizeof(struct page) - 1;
+	to = page_to_virt(page);
+	for (int i = 0; i < PAGE_SIZE / sizeof(struct page); i++, to++)
+		*to = *from;
 
 	/*
 	 * Makes sure that preceding stores to the page contents become visible
 	 * before the set_pte_at() write.
 	 */
 	smp_wmb();
-	set_pte_at(&init_mm, addr, pte, mk_pte(dst, PAGE_KERNEL));
+	set_pte_at(&init_mm, addr, pte, mk_pte(page, PAGE_KERNEL));
 }
 
 /**
@@ -323,7 +324,6 @@ static int vmemmap_remap_free(unsigned long start, unsigned long end,
 	 */
 	walk = (struct vmemmap_remap_walk) {
 		.remap_pte	= vmemmap_restore_pte,
-		.vmemmap_tail	= vmemmap_tail,
 		.vmemmap_pages	= vmemmap_pages,
 		.flags		= 0,
 	};
-- 
2.53.0



