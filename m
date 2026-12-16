Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435443;
	b=fYIs6xwo9JqtBDWnPqLjbNo5LvoFhmIFpZjqRH61n3RK/ALGQAoayD+JiOnaBrT7VZE9
	 WMGKHDdf9eHk2AaSSj73IbyHDwi381PKa7wtanrzWAdtpcm201JA0c676PDEXdqNcOIat
	 04QZEqHT9X30/jU+ZGbCVn5SE3EPU39PbLmjhBV0D1taCUD/X6qUuc5FckadE7EwVFxQC
	 Lu3rPQxdD1d1s8KqE60L8ujd1/XHg7ks/0HQ9wdcHoc6rHpVze9Pwc/eRv4/ffhk8UglQ
	 HN32W5ZqZh2bWRpuEqNuCt3QFIAVMueGq9s6jPD39ZfEf01jWfCRfVHAQ41ulQJ7DOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435443;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M300MgN2+8xezvHY4RlPX0+BQCcdyTmJ7O2pAPQJ6Qw=;
	b=elBqR07VWTFub/G1pvXsozBDOz8aLq6iuoF5VEWPjI9nxjxK8ZPXETVm/Xm2W5q0O3cu
	 EfbjP/nTT3/6GC8ysqzxtfEIzLeia5F3ixi28PvaW7V/UrC5dJwJCEh0qA7mGaeFU/N0R
	 vA2COKdNkfGS7ZM/+2nm7EDOjpAFs7xkVwpM5NEBxkHgY9NwEfyb/W4ge5t3JQNCV2iZl
	 qPtK6VMsI3sldd/Sew6MnLdmDKJSoJtXVBkAxgxCjnk9I6WDZB6axuQa47Ov0rhjTZb7N
	 Wp0CtlCU+rUXwOkdzTiksH7MI/2skq4ShMPhjOiRwyIJksKK4i/qjdq4KHMVsEMhH7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jGubqGHy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D7E0606A31D;
	Wed, 16 Dec 2026 15:37:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jGubqGHy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1C61F00936;
	Wed, 16 Dec 2026 15:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435443;
	bh=M300MgN2+8xezvHY4RlPX0+BQCcdyTmJ7O2pAPQJ6Qw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jGubqGHyEGsM79ZJOMrrHUPFlmyN0ZiXa+JIyOZ9Ay9sHWL0sXP0zKecOIRXWTA9k
	 pwUhV3STZ8MxZi9ynPAtR7fVVsGlP6KluDyCv+aK/R6UnXckOoG8pGN+uTdIfs0CUf
	 A1ZifXenxABenbft0+MrqXDspbPSF3zV45ZY6gmM=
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
Subject: [PATCH 7.3 0654/1124] drm/amdkfd: Check ownership of device pages for DMA mapping
Date: Wed, 16 Dec 2026 15:46:35 +0100
Message-ID: <20261216145359.043202468@linuxfoundation.org>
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
@@ -163,6 +163,7 @@ svm_range_dma_map_dev(struct amdgpu_devi
 	enum dma_data_direction dir = DMA_BIDIRECTIONAL;
 	dma_addr_t *addr = prange->dma_addr[gpuidx];
 	struct device *dev = adev->dev;
+	void *zone_device_data;
 	struct page *page;
 	int i, r;
 
@@ -173,13 +174,23 @@ svm_range_dma_map_dev(struct amdgpu_devi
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
@@ -188,6 +199,16 @@ svm_range_dma_map_dev(struct amdgpu_devi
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


