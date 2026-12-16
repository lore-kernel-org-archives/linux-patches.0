Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441654;
	b=OWfmj0z858QicatFy12gkENiK5LM9g9nhQ4doggdc8UFAkiZGAWjS8XRCzTvr20odIsh
	 ot5AabApiiOthtz3hbwUsriy+xZjFNBQONqTrH/B3KzUo9HKiJLKllR+kWTRzqHSMxCWb
	 HgM6/lI0SUqLJuvvMVaOGIPGv5pbSPEwPjvxRd5vJeh34Nbrn/zx9VKclwUbxdySNrc4l
	 rQU+McjO3v1C7QHMvyU9+vjGEBlBrfii0gww8YIBF2p5RAxxhnjlWnw5M5iE4Le+2DLgb
	 XvDtKOmpaBFZzhdkQ1j4G9G3CoJzIvRg8rDaabd3GCtWaJLFIG3dJ7E45qS6/Se1V3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lHaSzFRwRvPS4ia11NHbfwe5sxMNUaEl60VUEh4buFY=;
	b=lRB7m/LzROPJmOusTqmZ8ldrZPMjO+lm471S0Oh//PuD+FK+v4jGWldFGzekTZmFlAKn
	 B1SVSsi75F1th1wpftMYQBVgmsrmGxtqqs9Nx7XCU4Y0+xEN//janW3DztbhK+AM+EwLl
	 ejdrkjnw7cF5d32D3NoImdJUh+RizU/TvatKU7+c50dgx8KvD06rElWKgOyJmVUF2AIR2
	 EW6DsLx0O7rBLHb6N3PdTdp8kYAK/hbvs32Lg21mV4wWvw3ebXdeRId5VXU3Z5DeKejb9
	 27YwN3JsqC8p9am7llHwawKBExC71YcywmSp0MBHWeT0q5X0wPgWD4Y/ZX18rpKaDyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V0r5p86Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE03606A31D;
	Wed, 16 Dec 2026 17:20:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V0r5p86Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD0C1F00936;
	Wed, 16 Dec 2026 17:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441654;
	bh=lHaSzFRwRvPS4ia11NHbfwe5sxMNUaEl60VUEh4buFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V0r5p86Q0PO8Ac9kRzH0eaLaalXnveLzUIHBTxDvdICPR5fxzUWYbzGw8lL+304C1
	 eBKc/AePJqB601XpsaMVDZppDMxLJIeoaux2LPLCEcr6IhjE0LFCrluQOAX4tnnL1Y
	 1I3KSh+vBLXC2r8FGn2x7W85tgfduha/iJUsa9Nk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	matthewkrebs8@gmail.com,
	jm5905938@gmail.com,
	Felix Kuehling <felix.kuehling@amd.com>,
	William Palacek <william.palacek@amd.com>,
	Philip Yang <philip.yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.12 500/747] drm/amdkfd: Check ownership of device pages for DMA mapping
Date: Wed, 16 Dec 2026 15:49:30 +0100
Message-ID: <20261216145319.434055994@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Felix Kuehling <felix.kuehling@amd.com>

commit 4f29c96e9f07f62aaf2656c62629b39ed569b2cc upstream.

This issue was raised independently in two contexts: pages from DAX
devices and pages from other GPU hives or inherited from other
processed. This patch addresses both concerns together along with
Sashiko comments raised for one of the previous reviews:
https://sashiko.dev/#/patchset/20261103-kfd-svm-foreign-vram-20261103-v1-1-d6282053cad3@gmail.com?part=1

Before treating a page as a zone device page belonging to the SVM range,
check that it actually belongs to that range based on the
zone_device_data. Non-private pages belonging to other devices or ranges
can be treated like system memory for the purpose of DMA mapping.

Cc: matthewkrebs8@gmail.com
Cc: jm5905938@gmail.com
Fixes: 1d5dbfe6c06a ("drm/amdkfd: classify and map mixed svm range pages in GPU")
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Tested-by: William Palacek <william.palacek@amd.com>
Reviewed-by: Philip Yang <philip.yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 643d58cf4b021a3db2edeb402190be2cb432a778)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c |   23 ++++++++++++++++++++++-
 1 file changed, 22 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -164,6 +164,7 @@ svm_range_dma_map_dev(struct amdgpu_devi
 	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
 	dma_addr_t *addr = prange->dma_addr[gpuidx];
 	struct device *dev = adev->dev;
+	void *zone_device_data;
 	struct page *page;
 	int i, r;
 
@@ -174,13 +175,23 @@ svm_range_dma_map_dev(struct amdgpu_devi
 		prange->dma_addr[gpuidx] = addr;
 	}
 
+	mutex_lock(&prange->lock);
+	zone_device_data = prange->ttm_res ? prange->svm_bo : NULL;
+	mutex_unlock(&prange->lock);
+	/* prange->svm_bo may change after this. If that happens, it implies
+	 * some kind of migration and invalidation that would be detected by
+	 * an HMM range sequence number change before the page tables are
+	 * updated
+	 */
+
 	addr += offset;
 	for (i = 0; i < npages; i++) {
 		if (svm_is_valid_dma_mapping_addr(dev, addr[i]))
 			dma_unmap_page(dev, addr[i], PAGE_SIZE, dir);
 
 		page = hmm_pfn_to_page(hmm_pfns[i]);
-		if (is_zone_device_page(page)) {
+		if (zone_device_data && is_zone_device_page(page) &&
+		    page->zone_device_data == zone_device_data) {
 			struct amdgpu_device *bo_adev = prange->svm_bo->node->adev;
 
 			addr[i] = (hmm_pfns[i] << PAGE_SHIFT) +
@@ -189,6 +200,16 @@ svm_range_dma_map_dev(struct amdgpu_devi
 			addr[i] |= SVM_RANGE_VRAM_DOMAIN;
 			pr_debug_ratelimited("vram address: 0x%llx\n", addr[i]);
 			continue;
+		} else if (is_device_private_page(page)) {
+			/* Device private memory from another driver or range.
+			 * This should never happen in practice but it's
+			 * theoretically possible after a process forks,
+			 * creates a new KFD context and, maps the same page
+			 * after the parent got a new COW page.
+			 */
+			pr_debug("Trying to map device private page from another device or range\n");
+			addr[i] = 0;
+			return -EINVAL;
 		}
 		addr[i] = dma_map_page(dev, page, 0, PAGE_SIZE, dir);
 		r = dma_mapping_error(dev, addr[i]);


