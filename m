Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917869;
	b=ZtOf8nr2icSccw209sxTYQkdUbwwSwRapliW1+hWeAT7/R6xl+SjeYUKeXGyp5O24VWl
	 Q4/RZN1ohWNbk51rQdQk3GJPmeXe+dsGWwptyyMZG1pqviXpyiTMmPBItTMCynwget91a
	 iFve6Y+EnSdox+/UdRlgGovfh73MtJaRed1l8L2gKbpAUXWfCu5kN9qVOVCV4HKGiJljY
	 meR+bKOJjh7j1lzPHcGQ16FApkX8MCV/Vw/RiFR00G+6YOcHreb3xrhawlP+x4cqsvXsQ
	 olBkC5oNnxrK+ZFGpyzsA2gHiYEplYzvuBfA+ZK6iXqp/afmRreviegb0NOD09lLUVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hliVIDL1myd8/+DmXrismiLp8aIO6TDYY3V2DwDWhzg=;
	b=GX3m7h+EsnYJPa8rv89fNZCC7F7edMEBBpWiys8cWBnorYeuffnoLNKq56f5M/eKi7tE
	 pYpi8G4bBVUkZqaav+p02sRaERKTAp5IHi5X74OcJQKnvAwr439kwZ31UOFO2uO52da8z
	 CxjOjd/Vs5jxVZrv+vyx5OechPr+RODEvdZL+z/z7nlm75YAut35fDnGW1i+4R96C3KQE
	 S3IsWbDt3eh63Laf58+hXFm4M2loPNMSQTyFeqviuph1mg04WLpakt6nqMxxYNNbeC3+b
	 XdU1iNF58/BEuohK8/YT1pJ6SZoki5m5g6OXcxVrb6NP0vIcU8fTIM0KHY94DSpYyOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TIc0SSVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE238606A31D;
	Thu, 10 Dec 2026 15:51:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TIc0SSVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5141A1F0092B;
	Thu, 10 Dec 2026 15:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917868;
	bh=hliVIDL1myd8/+DmXrismiLp8aIO6TDYY3V2DwDWhzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TIc0SSVLKQA3cksI4Rc+2eU6gERXteFjlNoq6ROy70rSePlx8KhgwG06FFgOkGAon
	 nYF4xReC7Mr8+qjADcxuyCdnVaRZVQPhA77ctZyS43U54JODuT71Vq/LT5H6Ow8/gH
	 Q6lYaW8Ti8J1QjNHKu502+tm24O17Z0cby5H5ujU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 355/443] drm/amdkfd: keep the DMA addresses of a range intact if splitting fails
Date: Thu, 10 Dec 2026 14:39:18 +0100
Message-ID: <20261210134029.532913967@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jesse Zhang <Jesse.Zhang@amd.com>

[ Upstream commit 63b42ad2fdd371ae4a86658295943d60a86a519b ]

svm_range_split_pages() splits the DMA address array of one GPU after
the other, and each split replaces the old range's array by a shorter
one. If a later GPU's array can't be allocated, the old range is left
with the arrays of the earlier GPUs already shortened, but with its old
size. Unmapping it then walks past their end.

On navi31 with its iGPU, an SVM range accessible by both GPUs, and
unmapping a page in its middle with allocations failing in turn through
failslab:

  BUG: KASAN: slab-out-of-bounds in svm_range_dma_unmap_dev+0x13f/0x170 [amdgpu]
  Read of size 8 at addr ffff88819ac32800 by task kworker/8:1/171
   svm_range_dma_unmap_dev+0x13f/0x170 [amdgpu]
   svm_range_dma_unmap+0x119/0x2c0 [amdgpu]
   svm_range_free+0x312/0x520 [amdgpu]
   svm_range_handle_list_op+0x326/0x500 [amdgpu]
   svm_range_deferred_list_work+0x338/0x790 [amdgpu]
  Allocated by task 2749:
   svm_range_copy_array.constprop.0+0x55/0x190 [amdgpu]
   svm_range_split+0x388/0x17b0 [amdgpu]
   svm_range_unmap_split+0x254/0x370 [amdgpu]
   svm_range_cpu_invalidate_pagetables+0xb29/0x11d0 [amdgpu]
  The buggy address is located 0 bytes to the right of
   allocated 2048-byte region [ffff88819ac32000, ffff88819ac32800)

Split the arrays of all GPUs first and only replace the old ones once
all succeeded. With that the 2759 unmaps of the same sweep give no
report.

Fixes: f80fe9d3c114 ("drm/amdkfd: map svm range to GPUs")
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Jesse Zhang <Jesse.Zhang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 3cbd0b498ac18821ec01c08e39050a4d22ea9eeb)
Cc: stable@vger.kernel.org
[ sashal: Adapted rollback to free both temporary DMA array copies per completed split and clear the new range's pointers so cleanup preserves live mappings. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 27 ++++++++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index e436ab99f3a4a..a62098cdf07a5 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -889,7 +889,7 @@ svm_range_split_array(void *ppnew, void *ppold, size_t size,
 	d = (new_start == old_start) ? new_n * size : 0;
 	memcpy(old, pold + d, old_n * size);
 
-	kvfree(pold);
+	/* The caller frees pold once all arrays of the range are split */
 	*(void **)ppold = old;
 	*(void **)ppnew = new;
 
@@ -900,15 +900,36 @@ static int
 svm_range_split_pages(struct svm_range *new, struct svm_range *old,
 		      uint64_t start, uint64_t last)
 {
+	dma_addr_t *old_dma[MAX_GPU_INSTANCE];
 	uint64_t npages = last - start + 1;
 	int i, r;
 
+	/*
+	 * Split the arrays of all GPUs before replacing any of them, the old
+	 * range must stay intact if one fails.
+	 */
 	for (i = 0; i < MAX_GPU_INSTANCE; i++) {
-		r = svm_range_split_array(&new->dma_addr[i], &old->dma_addr[i],
+		old_dma[i] = old->dma_addr[i];
+		r = svm_range_split_array(&new->dma_addr[i], &old_dma[i],
 					  sizeof(*old->dma_addr[i]), old->start,
 					  npages, new->start, new->npages);
-		if (r)
+		if (r) {
+			/* The old range still owns the DMA mappings. */
+			while (i--) {
+				if (old_dma[i] == old->dma_addr[i])
+					continue;
+				kvfree(old_dma[i]);
+				kvfree(new->dma_addr[i]);
+				new->dma_addr[i] = NULL;
+			}
 			return r;
+		}
+	}
+	for (i = 0; i < MAX_GPU_INSTANCE; i++) {
+		if (old_dma[i] == old->dma_addr[i])
+			continue;
+		kvfree(old->dma_addr[i]);
+		old->dma_addr[i] = old_dma[i];
 	}
 
 	return 0;
-- 
2.53.0



