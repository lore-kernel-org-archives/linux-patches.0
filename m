Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436001;
	b=bANuS3BCpV+jBQVl7JT1jG9ydnAFRgPgmtQS9eVXqPnHk8X5atGcuneTdWQcRrzIp8XP
	 vbr7BcEhGol/YmW3H5WafVRldPoCL/RF9mPzBlsqjoPLq4Ek3Yd3FUrvo443/ui6ihlop
	 /Oy1mrx8BjOOAMNOiLKIYQodgPEJX6DUvNeJ1gbiOYtVWmvpbcFuZbNGpvpZA3CZz/ldX
	 K6mTRD0ytAu3xJEA4D0ZfPPK4SedSLXibw9jOZasjMXNcIZLUlw9rrTu2p0fZ2ZlOLC0+
	 x156YIaebneGP8R/r6JYEiN5SB/lNKm5ZetTf4D7xQzQp/tSQQr0uNzR714GAypqm7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436001;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3kkpsn6coia+sYCpL2Y8D7sxJCiWKjv7f7x+LPJHmL8=;
	b=cLAnXpGeK7rIJ8QYQLlUgniMwDf4f3k9Yw1+Oz2yhOl1SMyegOO18ICJMpqsMdzYNZNq
	 D1z87x+qKACMQugZDwBSHX430JBGlTku/ZFLfjs940KqokKW4WtKR2c1PZb8ZKU2azM4u
	 flOXfT8Sr07PFwzWEP70Zdcm4kV1AzbR9uQAfaY6gsF4V3UcTq03jT9HUROMmdjPDxpue
	 W5BsTYnuWrsFeZOh6Ri9c3O6uzeSXKEeT4O7vo0K46d5ZlNl16zr3/5dps7fFoytd4SLg
	 wf1sWLC/dVgGHLJfPtB9dWkLPGSk+KDPRcX4/gLNv2XFPTUH/Yjqf6kgGzyE0IS3Vrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RcLkn01A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 812DD606A31D;
	Wed, 16 Dec 2026 15:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RcLkn01A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6AC41F01562;
	Wed, 16 Dec 2026 15:46:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436001;
	bh=3kkpsn6coia+sYCpL2Y8D7sxJCiWKjv7f7x+LPJHmL8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RcLkn01An/CJsKCzjIoiupWIudWPriX0bqCAoeNPZL05ztw8UQc2TX4GlSoUgqLr3
	 4N6oXxJpTqiBDdCLcWTecHnEShSLjWf5YY4MgLttcPOB2lY/CDnuvMYn5W9StlcskS
	 6B9xs99TX+OOW/gTN7H+TcR51dP/9HmR/NKvWB0U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Manik Bajpai <manik.bajpai@intel.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: [PATCH 7.3 0898/1124] media: intel/ipu6: serialize vma_list accesses in the DMA ops
Date: Wed, 16 Dec 2026 15:50:39 +0100
Message-ID: <20261216145405.283509916@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Manik Bajpai <manik.bajpai@intel.com>

commit 870d766e75582759e2cb3d214a4c39aad4b031ea upstream.

The ipu6 driver's vma_list data structure may be accessed from several
processes simultaneously but there was no attempt made to serialise access
to it. Do that now to avoid possible corruption.

Fixes: 9163d83573e4 ("media: intel/ipu6: add IPU6 DMA mapping API and MMU table")
Cc: stable@vger.kernel.org
Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Hans Verkuil <hverkuil+cisco@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/media/pci/intel/ipu6/ipu6-dma.c |   44 ++++++++++++++++++--------------
 drivers/media/pci/intel/ipu6/ipu6-mmu.c |    2 +
 drivers/media/pci/intel/ipu6/ipu6-mmu.h |    2 +
 3 files changed, 30 insertions(+), 18 deletions(-)

--- a/drivers/media/pci/intel/ipu6/ipu6-dma.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-dma.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/cacheflush.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/iova.h>
 #include <linux/list.h>
@@ -119,15 +120,18 @@ void ipu6_dma_sync_single(struct ipu6_bu
 	struct vm_info *info;
 	struct ipu6_mmu *mmu = sys->mmu;
 
-	info = get_vm_info(mmu, dma_handle);
-	if (WARN_ON(!info))
-		return;
+	scoped_guard(mutex, &mmu->vma_lock) {
+		info = get_vm_info(mmu, dma_handle);
+		if (WARN_ON(!info))
+			return;
+
+		offset = dma_handle - info->ipu6_iova;
+		if (WARN_ON(size > (info->size - offset)))
+			return;
 
-	offset = dma_handle - info->ipu6_iova;
-	if (WARN_ON(size > (info->size - offset)))
-		return;
+		vaddr = info->vaddr + offset;
+	}
 
-	vaddr = info->vaddr + offset;
 	clflush_cache_range(vaddr, size);
 }
 EXPORT_SYMBOL_NS_GPL(ipu6_dma_sync_single, "INTEL_IPU6");
@@ -215,7 +219,8 @@ void *ipu6_dma_alloc(struct ipu6_bus_dev
 	info->pages = pages;
 	info->ipu6_iova = *dma_handle;
 	info->size = size;
-	list_add(&info->list, &mmu->vma_list);
+	scoped_guard(mutex, &mmu->vma_lock)
+		list_add(&info->list, &mmu->vma_list);
 
 	return info->vaddr;
 
@@ -255,22 +260,23 @@ void ipu6_dma_free(struct ipu6_bus_devic
 	if (WARN_ON(!iova))
 		return;
 
-	info = get_vm_info(mmu, dma_handle);
-	if (WARN_ON(!info))
-		return;
+	scoped_guard(mutex, &mmu->vma_lock) {
+		info = get_vm_info(mmu, dma_handle);
+		if (WARN_ON(!info))
+			return;
 
-	if (WARN_ON(!info->vaddr))
-		return;
+		if (WARN_ON(!info->vaddr))
+			return;
 
-	if (WARN_ON(!info->pages))
-		return;
+		if (WARN_ON(!info->pages))
+			return;
 
-	list_del(&info->list);
+		list_del(&info->list);
+		pages = info->pages;
+	}
 
 	size = PAGE_ALIGN(size);
 
-	pages = info->pages;
-
 	vunmap(vaddr);
 
 	for (i = 0; i < PHYS_PFN(size); i++) {
@@ -304,6 +310,8 @@ int ipu6_dma_mmap(struct ipu6_bus_device
 	size_t i;
 	int ret;
 
+	guard(mutex)(&mmu->vma_lock);
+
 	info = get_vm_info(mmu, iova);
 	if (!info)
 		return -EFAULT;
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.c
@@ -783,6 +783,7 @@ struct ipu6_mmu *ipu6_mmu_init(struct de
 	mmu->tlb_invalidate = tlb_invalidate;
 	mmu->ready = false;
 	INIT_LIST_HEAD(&mmu->vma_list);
+	mutex_init(&mmu->vma_lock);
 	spin_lock_init(&mmu->ready_lock);
 
 	mmu->dmap = alloc_dma_mapping(isp);
@@ -803,4 +804,5 @@ void ipu6_mmu_cleanup(struct ipu6_mmu *m
 	iova_cache_put();
 	put_iova_domain(&dmap->iovad);
 	kfree(dmap);
+	mutex_destroy(&mmu->vma_lock);
 }
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.h
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.h
@@ -8,6 +8,7 @@
 #define PSYS_MMID 0
 
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/spinlock_types.h>
 #include <linux/types.h>
 
@@ -47,6 +48,7 @@ struct ipu6_mmu {
 
 	struct ipu6_dma_mapping *dmap;
 	struct list_head vma_list;
+	struct mutex vma_lock; /* Serialize vma_list add/del/lookup */
 
 	struct page *trash_page;
 	dma_addr_t pci_trash_page; /* IOVA from PCI DMA services (parent) */


