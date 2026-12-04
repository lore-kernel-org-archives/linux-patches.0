Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383139;
	b=BazI2srdUOR6mePeC9TTXVLSWci/eeYd/0xoeCd/vxeRPcjBlluYcnw6FfT60hhqkmpN
	 1fMHgr6QaBcyzheeGNb0GnnaYtGh6BiCGMKwGBaQlHH6GfqCCaz6UBTOvPH5GYMOuzKe2
	 0cUTQ/WH9LpWYWB1ZsW97xxzYncz3H2R2rvWd/4bhJ6btkhUFg6qvvmjaF+rSgfT9Llr0
	 Kpg+qu4GJRyaaZDn1fzBh2NhO2yMWEuYUFkv2Eyd/CZMQsbSvrllJQlikwcPVIc1vvveg
	 Zg3GFJe5xOJ6ngwIo6lG06XRUnAPHe3qNvuZ/l2o8M+cmSDSle3HhQ2RCYOjt9pldSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G2r7EK0jnCTGKwJep6PbNbKjyXdfpjyU8L+EUUNM7JI=;
	b=LgTtdD2UttPwShS3cdEvljicaQMz+e42DLsySCyXj2MLnIBb3IGZD7VRU8E+Vu/96iBJ
	 1m/8wlVLbxts9LtYclY5Tnm9kBkfK4IxHh5idn3wE6tp41lwNeRcYDDox0wgAS34deFV9
	 nvX9f1UXz0vf3yb+Rr06/u5XNkxHLarsdEmm2f7JOfYmumMC196EE1lU0WSDZFnzdvN4j
	 u6eL0EkD2lv8UsbfcwfVU5/Ef1Hski2D8fFDzvXTaMUY6fQAoMe2MJD4Gmn2t8tajw9Xr
	 CKPNAVdMQOB6xLpCvOJiOC6gvsJT4RpG23dmZg2XdAGZ+jo/hyIvs4hEF4iFftmv+jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CBx2yStA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F192606A689;
	Fri,  4 Dec 2026 11:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CBx2yStA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 192CD1F00897;
	Fri,  4 Dec 2026 11:18:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383138;
	bh=G2r7EK0jnCTGKwJep6PbNbKjyXdfpjyU8L+EUUNM7JI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CBx2yStANIMA+zM9RHpE6ogu9YhttHXJ/+9SMG1IasNmyKyD18VYwgjubgtuPx86b
	 vW2aWXgetGr81AhH14Vr/c772ND3bU60LhcaZe3NrKt/4Tb5c6yO0dmPESqWLHmAFE
	 zmDJAoV+fbg+T6qSRcvsV745PK8q6hDBLAPT5I60=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 100/555] Revert "mm/hugetlb_vmemmap: fix incorrect vmemmap restore in rollback"
Date: Fri,  4 Dec 2026 19:02:23 +0900
Message-ID: <20261204100611.214856504@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

This reverts commit 4b7920465ee8e19fa0837ef26e64d7b2ee9d0bdd.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/hugetlb_vmemmap.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 52e68a7df2c88..1394c13c1516f 100644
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



