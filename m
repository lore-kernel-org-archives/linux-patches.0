Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382456;
	b=liRDMoM2oCsDH4ugMW2nsAztMOZOycJ0D+hoByBUjt6A4baueNv2Esj0XnGYIQkvroR6
	 dfQRsO4Nh5kYunUaSUILJwjZyxiehCkCj2EsPcH1lBuA3Em4onJFaz4PeSnOZSbGXN3p7
	 +ji34dD0WErpfimxnIF8REVLh7CKmmYdQGpHwvSbMAS40JPEi+PoGkVQ6qASUktUfm7kN
	 yydtgpAg53urOsYHKC0NL3o5XbeKEBT3X/sZQRskNaqYM6Wm6Ivcd14+7tlU+5YLBZDEp
	 ASE8gqO7DlOptT4Rcx89n/Q3nFqsPxmLgWSsuIbjlDc43fcWlojeP9wLnE/+1xIsRvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382456;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X4+2aOrFL3Dlh/IsPZWOiI+cDOYBc8kDGuLV0nsMkc0=;
	b=XQm/4Yy3Yg0OSuU3/ooW5t03cJnXDPRIarQiSVHR4wFFR3H90XujIFb6mu9CPFPwJe5Y
	 l1MGkxkJ1vcFvrE7QGuheBOaIMQ3MnEY8SEII2VWtnPdPGE878dwTWSNc2KbTxMTIrzWe
	 85MgYB5h2SjyjE6BDa4ps/iXkgYJcokyizNza63wvNsmzKMrPoa7igzf3mefWjXutKlUV
	 mYR6uRk70ZdfpwgdsJ41qu9FMIubU7N7Ege69+MdiOtEksva1IkSbPoeLm1vjNAV+8HzN
	 lEmKgHLLmYHzIWK6sLiOXLGLI8IT1psuDyFGtIJFSfK5+q6RK4otLZ/pQQ7QhD3AYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="p+w9ffl/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EA02606A330;
	Fri,  4 Dec 2026 11:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+w9ffl/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17CD81F00897;
	Fri,  4 Dec 2026 11:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382456;
	bh=X4+2aOrFL3Dlh/IsPZWOiI+cDOYBc8kDGuLV0nsMkc0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p+w9ffl/5QAPHGA4XVTEq4ws15rG174Q1pPU4b5+OrjPMIeB3d1eR8Hii8XfIQ4z8
	 QNYzlOnUDcu4qNTTciTW1K20uCKsq/mX5bkxYqvrlEDzu37JnLTxeKWY7Kn7gCG+Sz
	 cRTXE06SW5LtmCRm7VXHyfTaErMzLkgsY+RSpkpE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lance Yang <lance.yang@linux.dev>,
	Jason Gunthorpe <jgg@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.18 463/703] iommufd: fix cleanup when adding memfd folio pins fails
Date: Fri,  4 Dec 2026 19:06:02 +0900
Message-ID: <20261204100640.097413654@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

commit b8ba6cc9943222676d46ac77d3d3de2685a55bf8 upstream.

folio_add_pins() can fail after memfd_pin_folios() succeeded pinning a
folio. Upcoming folio refcount limit checks will make this easier to
trigger.

Let's fix three problems in the error handling:

1. pfn_reader_release_pins() uses the allocated array size instead of the
   number of folios returned by memfd_pin_folios(). With large folios,
   cleanup can unpin uninitialized entries. Remember the number of returned
   folios and use that during cleanup.

2. pin_memfd_pages() returns on failure without releasing the pins acquired
   by the current call. Release the per-page pins for folios already
   expanded into the page array, and the single pins for the remaining
   folios.

3. pfn_reader_next() returns on failure before updating batch_end_index,
   even if the batch already contains successfully expanded folios. Update
   it before propagating the error so cleanup releases those pins as well.

Fixes: 92687c793644 ("iommufd: pfn_reader for file mappings")
Cc: stable@vger.kernel.org
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-4-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/iommu/iommufd/pages.c |   15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -758,6 +758,7 @@ struct pfn_reader_user {
 	struct file *file;
 	struct folio **ufolios;
 	size_t ufolios_len;
+	unsigned long ufolios_count;
 	unsigned long ufolios_offset;
 	struct folio **ufolios_next;
 };
@@ -777,6 +778,7 @@ static void pfn_reader_user_init(struct
 	user->file = (pages->type == IOPT_ADDRESS_FILE) ? pages->file : NULL;
 	user->ufolios = NULL;
 	user->ufolios_len = 0;
+	user->ufolios_count = 0;
 	user->ufolios_next = NULL;
 	user->ufolios_offset = 0;
 }
@@ -820,6 +822,7 @@ static long pin_memfd_pages(struct pfn_r
 
 	offset >>= PAGE_SHIFT;
 	user->ufolios_next = user->ufolios;
+	user->ufolios_count = nfolios;
 	user->ufolios_offset = offset;
 
 	for (i = 0; i < nfolios; i++) {
@@ -836,8 +839,12 @@ static long pin_memfd_pages(struct pfn_r
 			} else {
 				int rc = folio_add_pins(folio, npin - 1);
 
-				if (rc)
+				if (rc) {
+					unpin_user_pages(user->upages,
+							 upages - user->upages);
+					unpin_folios(user->ufolios + i, nfolios - i);
 					return rc;
+				}
 
 				while (npin--)
 					*upages++ = folio_page(folio, offset++);
@@ -1180,14 +1187,14 @@ static int pfn_reader_next(struct pfn_re
 			return -EINVAL;
 
 		rc = pfn_reader_fill_span(pfns);
+		pfns->batch_end_index = pfns->batch_start_index +
+					pfns->batch.total_pfns;
 		if (rc)
 			return rc;
 
 		if (WARN_ON(!pfns->batch.total_pfns))
 			return -EINVAL;
 
-		pfns->batch_end_index =
-			pfns->batch_start_index + pfns->batch.total_pfns;
 		if (pfns->batch_end_index == pfns->span.last_used + 1)
 			interval_tree_double_span_iter_next(&pfns->span);
 
@@ -1242,7 +1249,7 @@ static void pfn_reader_release_pins(stru
 		if (!user->file) {
 			unpin_user_pages(user->upages + start_index, npages);
 		} else {
-			long n = user->ufolios_len / sizeof(*user->ufolios);
+			const unsigned long n = user->ufolios_count;
 
 			unpin_folios(user->ufolios_next,
 				     user->ufolios + n - user->ufolios_next);


