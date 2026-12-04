Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380738;
	b=yYP8kaxBQ+Pq77XLqDHdwYrcp60bS5aybH+7yxxUBq2XIYkfTfmc14lJkbOIujeI8/nj
	 TqOxUOplVx2c2C6bqyh5LeaJzQfDYNvYRC5wc5l5I3PUw9eVG3z0QRc3Lyag1a9ij7pEL
	 sRwfE0V2yddAcmUwcxqorFHd7nav1CyLWdkB1RrwaNNocYA+J0Up12kks9MZoYNpjAxvO
	 DIId7Oihexp7U0CEJ8uWDnund0Uo0YwwbjEej2nB+9iK2du0uNPcqX72BYqSp+V8UlKI2
	 vCmHr6uhua9wodYHYjSFGmBL+ueZ99OOsS89SGmsmK+1KzvnZCIEzObBOevSur3LTfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ab64J1Lokz1ll+LOEKbVwuOgkX1W6pnFdNNt3DNxLo=;
	b=LCmmKyaOu7TWLUg1ee1INsGVT8uT7WwtrEwKLhpgfaHtXxj/z0s7E4LjHF5ZUx8gVgPN
	 7PdaL45TBfq9RoJnbootqkEfmx/Ro+WkkI56Ll/nRJi4xu/qAI9dtfbvIkIOAk9v9eirk
	 TEqRZVp1f0ra5bezWoS17m1zcUZUYvYcgzRixjIdWHBSXOkdHIK2P120YghlyWFVmdmUT
	 6yWN/z5ucIyglIdU0TVsb1TEebnfx4lD1bCYg6Mo6xLrUSGWm4uhR+m+ZgN09W3F85fD5
	 H0EA+8JBARrjxZ3+iRwqY9Vyz7WvnwjBic+c7SuRot1YTry1Un8wZdwu3pUDADHPe8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r9WjdSJm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E28E606A332;
	Fri,  4 Dec 2026 10:38:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r9WjdSJm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0F1F1F000CE;
	Fri,  4 Dec 2026 10:38:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380738;
	bh=7ab64J1Lokz1ll+LOEKbVwuOgkX1W6pnFdNNt3DNxLo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r9WjdSJmG0xIRI8Z6NkKsBf2ndvyMR2ycjOJgH4oanV+S9njnczAofn/HIefkiBLa
	 D3KJxSm286HDe2/QK/i4RRI9SmiIJpyIvAKC782VlghWWqi84+GPhZQAglou+eDR7M
	 qNUXNfj+5tcVV1SwnJr5uL9/cnHmC/zesftp3z7o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Apurv Mishra <Apurv.Mishra@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 396/742] drm/amdkfd: Dont reuse a VRAM page that is still referenced
Date: Fri,  4 Dec 2026 19:04:20 +0900
Message-ID: <20261204100645.612768770@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Apurv Mishra <Apurv.Mishra@amd.com>

commit 8cd5429d429eced2441173b3306f7e137a4dc31f upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c |   20 +++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -295,16 +295,26 @@ svm_migrate_copy_to_vram(struct kfd_node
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


