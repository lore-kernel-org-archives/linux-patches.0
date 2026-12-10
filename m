Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916535;
	b=5NErTaiiEdFx4v8+SKjYhXwBYXrJzKuKV/HH1yVaoIk/gjZ3I6hTvWT46rGo31aTTz3j
	 8a/giCT5xa18k3KIF5fjbFbLtsmCcfotrWJ3WNiZgdg+8ojYR540Zp0rHDUGZ+2wmv7rv
	 OraQWMwowNqMdFhSbRjPkJ71GH6dcOL7ksb/Rk667cDq/pKr6OHqFCEWPOZmk1uDKykkr
	 WAD5fRDZtroEZmhIqbHvMH2LX9cxTVqVkIc0/BfwdXPKp5F4Ib3XtRQOGBbAG317V/hcm
	 hoepgubaztzlG2UJ9geu0YPTg7weQbBsQLfeWGv5gLCR0eZu2gH8MWZXdBt0A4R7HeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v2ht7z5U9Bd4u/Uj72unLq/t+oixR6Peq5qzYt+ISuc=;
	b=NVrrUWOArtuKkYcpcQbnfPanUn3iPyJR2hxxKRhAja1ycqzSkiN7xfwY1iKkq+ro6A9o
	 SoYk45NAHPEU49sTYoJ56pEH+gj5B+gPwYackGtQqo4gBK525aoMQn/90dadaexs9KC5o
	 xuqRAuYycwHSVBrDw8CdbLx0OzJLJdcyfH/gyE4PNiUXC+fDikMKYQ+1agY1ObVqXBbvu
	 iABKsLNDvJpon4h0PpYhCq40vDHmT6BNEvHLdnCLLW7FfMTnGLUAayaNRWQaUhqoRh9JW
	 fpsh29uJk1nW4z8Kz29ai7vFHVVm171JC9ivSuCqWysc0WrGk0jc0+J6hK/ewXDZ1fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgWIWJBV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74B8D606A31D;
	Thu, 10 Dec 2026 15:28:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgWIWJBV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9C571F00A04;
	Thu, 10 Dec 2026 15:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916535;
	bh=v2ht7z5U9Bd4u/Uj72unLq/t+oixR6Peq5qzYt+ISuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qgWIWJBVTyjisKBTxTBz8cJsJ0C0N0bgXhbZ5i/RHjh0T2ElxlZOW9LSx9l7+1Y8P
	 fFpuJHUCQlhgh9JyLQVzPohiEoDzbGuhgR3Lnz1VrN5b/WDo0b+uKZeYPv9XiaRSkt
	 PWkHh6LAamNVbq2HEADFIPRfCtjWc7cNVNs1CcB8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Apurv Mishra <Apurv.Mishra@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 393/502] drm/amdkfd: Dont reuse a VRAM page that is still referenced
Date: Thu, 10 Dec 2026 14:39:01 +0100
Message-ID: <20261210134033.575790482@linuxfoundation.org>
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

From: Apurv Mishra <Apurv.Mishra@amd.com>

[ Upstream commit 8cd5429d429eced2441173b3306f7e137a4dc31f ]

In svm_migrate_copy_to_vram(), skip VRAM pages with a non-zero refcount
and leave those pages in system memory for this migration.

When an svm_bo is reused, a VRAM page can still be held by an in-flight
CPU fault (do_swap_page -> svm_migrate_to_ram). Migrating to VRAM then
re-initializes the page via zone_device_page_init(), resetting its
refcount. The fault's late put_page() frees the page mid-migration, so
migrate_vma_finalize() never restores that PTE. It is left pointing at a
freed system page and hmm_range_fault() hits BUG_ON in
pfn_swap_entry_to_page() (swapops.h).

Signed-off-by: Apurv Mishra <Apurv.Mishra@amd.com>
Reviewed-by: Philip Yang <Philip.Yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 1f19aa7acacbce35584dd8f75a30880096fda6a4)
Cc: stable@vger.kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c | 20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
index 3a294f8c9caf7..4fad0f4bb11bb 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -301,16 +301,26 @@ svm_migrate_copy_to_vram(struct kfd_node *node, struct svm_range *prange,
 	amdgpu_res_first(prange->ttm_res, ttm_res_offset,
 			 npages << PAGE_SHIFT, &cursor);
 	for (i = j = 0; (i < npages) && (mpages < migrate->cpages); i++) {
-		struct page *spage;
+		struct page *spage = migrate_pfn_to_page(migrate->src[i]);
 
 		if (migrate->src[i] & MIGRATE_PFN_MIGRATE) {
 			dst[i] = cursor.start + (j << PAGE_SHIFT);
 			migrate->dst[i] = svm_migrate_addr_to_pfn(adev, dst[i]);
-			svm_migrate_get_vram_page(prange, migrate->dst[i]);
-			migrate->dst[i] = migrate_pfn(migrate->dst[i]);
-			mpages++;
+			/*
+			 * A reused svm_bo page may still be held by a CPU fault.
+			 * Reinitializing it would free it under this migration,
+			 * so leave this page in system memory.
+			 */
+			if (page_ref_count(pfn_to_page(migrate->dst[i]))) {
+				dst[i] = 0;
+				migrate->dst[i] = 0;
+				spage = NULL;
+			} else {
+				svm_migrate_get_vram_page(prange, migrate->dst[i]);
+				migrate->dst[i] = migrate_pfn(migrate->dst[i]);
+				mpages++;
+			}
 		}
-		spage = migrate_pfn_to_page(migrate->src[i]);
 		if (spage && !is_zone_device_page(spage)) {
 			src[i] = dma_map_page(dev, spage, 0, PAGE_SIZE,
 					      DMA_BIDIRECTIONAL);
-- 
2.53.0



