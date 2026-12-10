Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911105;
	b=YjzCJnTrMFabxf/usrBRWWMtKPfmOTat0jmRsVcaZ2tdbbyejyGJePk62eOVhd0Bf3Rg
	 7vS5A3PUMf/4w/ZIqalrvYuoF7G2fxSMDnIqYXZq5l7fdW+AZAfOQiM2xsUVx4VucRFCh
	 4Tg1ciS+VgCyD9y7kM3IELdl7IJmu+c09Ud2HdDbHbKpp3JVUMV7Ab3mLo0KtvSjlr4V5
	 g/U7KuV3pFUUsf3R7WYvKiB3ZrT7Ct1Kq7eRO39NcwJHTnf3q22bnvBQCfpvtij4K7Bbz
	 WskgBQCg2f0H8VjhHJxjACEXBxPX/nYOSjUapxB5ehKCurR8BCg+W0/do3Dcts/+zgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1QfhMmiS9nMNanNXw9mcJTUtNyEwODD1mO2BdlyRyeo=;
	b=zAkK66Tlp4t6tvVeHsZSj0xsHGHIuOKdLHSs1N071HeOhNqlxF2a6J8iCm4LisW01QHw
	 fc1cOYQbpFqGq1UL8SIZQapTrnHgqWQTjtkOwUfTDmp7OWWIx+N0j9y5dIM0Y/CSiMfy1
	 wozwX6Uva18evPO8xilU1AN+zYfXuO5T0TUcWvFypVYNzTCynjaDRy5djIO8S41HJDsEG
	 DMSr3T5SNK2qT6Nw4hqw16/Oha/AvWe4OJXjmRq0xqnbkvojM38+6sdFcGBjt/TEds1Vc
	 73NWkYq1RjB7V+G9pU6m2CcPjn+rTamLCz25aU4FTB8PnAHzeFaia5N2UHVHxoaL1KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xWIrsdme;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E580606A330;
	Thu, 10 Dec 2026 13:58:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xWIrsdme
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6481F00A11;
	Thu, 10 Dec 2026 13:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911104;
	bh=1QfhMmiS9nMNanNXw9mcJTUtNyEwODD1mO2BdlyRyeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xWIrsdmeL3BWhAE8NqrqFGmJeprtJwaw0ZXzPO8M9ILhKCWRRk261cvpYGqp4Bjr9
	 2w677WrFH6h8Bfxc48kjxqg8deP9J1GPn45QL5gRUUiwM4Y1Z21u7/XaXR/H2DJAIP
	 KWbNA1NG+Y2celTZyFRI6r8+goaIXmiOMYvrNgug=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Akash Goel <akash.goel@arm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Steven Price <stevne.price@arm.com>,
	=?UTF-8?q?Adri=C3=A1n=20Larumbe?= <adrian.larumbe@collabora.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 349/509] drm/panthor: Fix iova_mapped_as_huge_page() for imported BOs
Date: Thu, 10 Dec 2026 14:38:16 +0100
Message-ID: <20261210134032.597870879@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Boris Brezillon <boris.brezillon@collabora.com>

[ Upstream commit b90f0094937e58a8dc46fac574eb85ac8da9b6cc ]

Imported BOs have no backing.pages array allocated, leading to a NULL
deref when iova_mapped_as_huge_page() gets called on them.

Implement this check through and sgt walk to reach the position of the
sgt targeted by a VA, and check that the DMA address is properly aligned
and the size remaining in the SG entry is bigger than a huge page.
This is basically matching the logic in vm_map_pages(), with get_pgsize()
being replaced by a simpler test, because we don't care about the pgcount
info.

Reported-by: Akash Goel <akash.goel@arm.com>
Fixes: 8e7460eac786 ("drm/panthor: Support partial unmaps of huge pages")
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Reviewed-by: Akash Goel <akash.goel@arm.com>
Reviewed-by: Steven Price <stevne.price@arm.com>
Reviewed-by: Adrián Larumbe <adrian.larumbe@collabora.com>
Link: https://patch.msgid.link/20260924-panthor-fix-partial-unmap-v2-2-59a68a1f9e14@collabora.com
Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/panthor/panthor_mmu.c | 44 ++++++++++++++++++++++-----
 1 file changed, 36 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/panthor/panthor_mmu.c b/drivers/gpu/drm/panthor/panthor_mmu.c
index 2d25c7481bacb..edaeb5ed1c40f 100644
--- a/drivers/gpu/drm/panthor/panthor_mmu.c
+++ b/drivers/gpu/drm/panthor/panthor_mmu.c
@@ -2291,7 +2291,6 @@ iova_mapped_as_huge_page(struct drm_gpuva *mapping, u64 va)
 {
 	struct panthor_gem_object *bo = to_panthor_bo(mapping->gem.obj);
 	u64 aligned_va = ALIGN_DOWN(va, SZ_2M);
-	const struct page *pg;
 	pgoff_t bo_offset;
 
 	/* If the 2M-aligned VA is outside the mapping being tested, we know
@@ -2301,16 +2300,45 @@ iova_mapped_as_huge_page(struct drm_gpuva *mapping, u64 va)
 		return false;
 
 	bo_offset = aligned_va - mapping->va.addr + mapping->gem.offset;
-	pg = bo->backing.pages[bo_offset >> PAGE_SHIFT];
 
-	/* In case of shmem backing, we know we can only have a huge mapping
-	 * if the bo_offset is 2M aligned, meaning we can skip the folio size
-	 * check if it's not the case.
-	 */
-	if (!IS_ALIGNED(bo_offset, SZ_2M))
+	if (drm_gem_is_imported(&bo->base)) {
+		struct sg_table *sgt = bo->dmap.sgt;
+		struct scatterlist *sgl;
+		unsigned int count;
+
+		/* If this is an imported BO, we have to walk the SGT and
+		 * check the dma address/size alignment to determine if it's
+		 * a huge map or not.
+		 */
+		for_each_sgtable_dma_sg(sgt, sgl, count) {
+			size_t len = sg_dma_len(sgl);
+			dma_addr_t daddr;
+
+			if (len <= bo_offset) {
+				bo_offset -= len;
+				continue;
+			}
+
+			len -= bo_offset;
+			daddr = sg_dma_address(sgl) + bo_offset;
+
+			return IS_ALIGNED(daddr, SZ_2M) &&
+			       len >= SZ_2M;
+		}
+
 		return false;
+	} else {
+		const struct page *pg = bo->backing.pages[bo_offset >> PAGE_SHIFT];
 
-	return folio_size(page_folio(pg)) >= SZ_2M;
+		/* In case of shmem backing, we know we can only have a huge mapping
+		 * if the bo_offset is 2M aligned, meaning we can skip the folio size
+		 * check if it's not the case.
+		 */
+		if (!IS_ALIGNED(bo_offset, SZ_2M))
+			return false;
+
+		return folio_size(page_folio(pg)) >= SZ_2M;
+	}
 }
 
 static void
-- 
2.53.0



