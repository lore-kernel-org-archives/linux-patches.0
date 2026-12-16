Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443577;
	b=tT0jOi6LPji/IZDSSoWj7KA/BgrFrLKS2Q0cBCPMzZGvyIat90Uxrgh7reM14tP0zd0d
	 2YOdhGefdiJa/NmR5yYoxCP9duKCJ1D9J7rEg0mGA2dj15+vNJaPooLsFu1+JH+MX8guP
	 GZKbfgTwVYXBx+B1JQvyeqqFLxeu5NmoyeooTR4VvFr1CCj6EMsnsXehSVF+hOds0xd/m
	 7KzaT3EMFoiIYe49UVYswLjnxsfWfO06SXVI82z9aEgykROS6cac9FQxnaXMBuyo91CGE
	 yviIXv6FzSb5q2uBLu63VvIf4azuG5ESmYFYF/82BB48CCRppSa0WWmsXLc6wS2JOMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lxN4b9R2Qk8SXBLPae0HGA+B9cpAijfOuIKAZ1mPvts=;
	b=f/n5SpZTnFngp9/3QCg5Xd821bwXZXe6Q4XyYMghSAsaud2pdx9tGROAEsH4B5pNez9r
	 qIcYDj64xTqCwjWrXGtOusC/A1/UzjBMyFDvmhhzt8XKBrnoEs3zSKFtzHFrNEI8870Wx
	 CjdigaQGwx88IpuxGTVBBFGlmAPCZ+uAZFTkAWQfo09mK2gFYX3nug+qVKHZTkqaA1sTC
	 C0FyWHvGOll2ws/GnR8vecqpjuVvTpswDULt1iiTsMQVEn7gnOMBwwKp3pgQOFAanT1GM
	 QcSu8Ufrlv/roloX/i43qv/xhQDRKkjNsfsu36CUSq2QQnNtqiIC7WUhbX+z5zi9oig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="B/VFthCe";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 198E0606A31D;
	Wed, 16 Dec 2026 17:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B/VFthCe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DF041F00936;
	Wed, 16 Dec 2026 17:52:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443576;
	bh=lxN4b9R2Qk8SXBLPae0HGA+B9cpAijfOuIKAZ1mPvts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B/VFthCeDHQxOnW3nUDQ4Zix/62LG5rpmrfOwJqY1e0IkHf50GoxiSwOyj1iTUNsS
	 55F5QW2VV+R3iFWqXMTosay2GJ0keB56HuDzaAyQJxDfWj8UMO98XSWs+K8pvqO/bI
	 mnb+t/nJUR/zgyzwBuodjXoNSuZ0lG3fdJyQviKY=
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
Subject: [PATCH 6.6 434/631] drm/amdkfd: Check ownership of device pages for DMA mapping
Date: Wed, 16 Dec 2026 15:50:10 +0100
Message-ID: <20261216145305.525849469@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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


