Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383702;
	b=YAabyI+8aWITcvBAakwIXBD9WE+xiHo16wjRE71NGAr3k1VTVogVLQFOp4K7ynGr57I2
	 iTNJpgaSEGch1x/YXhxdXGyCRvWiVQ4Ovb2ObDamnePzVB5uXg5xIWpRFDNKS3hDtpVby
	 0ndc4IlgMQr2ZzlFURsBBw1SBNauuNnIJPEls0dFQR/aPSCmArGL2+U5ZbRQq4rgGgbOr
	 bMpe5xKtqrbEWUiGxeFR9geEqAZhrH5KUPRYRpFb1mr+EbyiNGionyQxZYulf6bM43FGC
	 4NkgJkKB3njepI6wQXNV1LYNI4D/UpT1cMFblGm2oIq+iFK3QtC+bTEn6dAARHp2D+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g+n4yFvDvEzJUbTl3PYwpFjlMiKLsgfJmALw2XUiNkw=;
	b=McYewS8u6T3/DfZ9XSnD2kgOWoWcLQDEHDZ8+6N8Fyy1pAT0qCdJRPXJhomX1YWg9QsI
	 CXHGHVm0ewvuC0f/BOaXT+bIrG9Fr+94TwRDj3/1yLcIO2PY9F+hfU4dC5H5BaymAbymL
	 zIP+6na203SiefT0RwT5GtcCTAhzWJK+QtPuU36bnjZFTjbTz3hx0ayUtIjYOtZpi7n7v
	 bS5kEKdiEf22Nh8JwiC+WpoXyZQ2OLqFWClKY/TDlAtyaCGXQmtEv44TeaSuyMHJicfcb
	 Xd2bneseyHCkm0KtyIhacnh8vRpyzLtulwNrRt99SKTQR7qfXVxJHcLJYC+fLs6yx6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kTjifR1R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BF5606A322;
	Fri,  4 Dec 2026 11:28:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kTjifR1R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 735711F000C2;
	Fri,  4 Dec 2026 11:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383701;
	bh=g+n4yFvDvEzJUbTl3PYwpFjlMiKLsgfJmALw2XUiNkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kTjifR1RCbUE78Em5H4O1gmLUaztYt4E0NotyO1/1cgRyWp9OaySxlYGpgZDlsK+b
	 xUsLFspe2bO54guSLT97zh2LaSKtFV/JTwfUMM+/ZM+bttn8MZY9PlSeJmgIfzA5Ph
	 SUHIXM/9uCvn+heiMfWl023HhvUFpsWwLuLKsCPg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Apurv Mishra <Apurv.Mishra@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 336/555] drm/amdkfd: Dont reuse a VRAM page that is still referenced
Date: Fri,  4 Dec 2026 19:06:19 +0900
Message-ID: <20261204100622.724976380@linuxfoundation.org>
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
@@ -277,16 +277,26 @@ svm_migrate_copy_to_vram(struct kfd_node
 			 npages << PAGE_SHIFT, &cursor);
 	mpages = 0;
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


