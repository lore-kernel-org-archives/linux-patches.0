Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916567;
	b=d7/+TJDeeZvrDSIa6JW1qxmGxch1cTyMNT+t1rwJo5ZK63o/fitY+WlX5IGZaSsqMHhf
	 PhDTJnokDRyjqb++Gqbfj3spO7h4Em+a4UfTDHGIAsNmKeEMjWguYch0+uFL76mAzsRmE
	 TflxLIqT995VwqysTuwJErLjOIVJ0FHeT5op+On8bqdxUZAlp6lVXAr8MGvIyeLo4SJ3j
	 gQMs5d8teexQfh4vEwvgW+6upRTY/3ij6ShH1r4aae6WiYeBB1ETaZP9fF66XhiOcqCoS
	 UpyPs1HrfEhmHCfhwn5eys6smL8iMHZj2EvThvktccL9ow+O5F/uPGQ/5+c97COkSAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lu/+TSTsWNW7+ltCjCotsKsnE6lwoSlzjpdJQY9+8S4=;
	b=dzHhz3dMQ62UwafTVERAHjo3+3esRSTUqC78E/sOoz8IcSFA47GOd+C/Zd48VWwSLKMk
	 G4ikcMcfco29UE8eafxOep3M6hzeqE5R3SDqTkIXtzoNVxjikSY9y7pnEGSKDILby/Epw
	 ebSqPWy6/RmLJHOtTlh59FD+BJYHw35Kr13La7SczzIIE7cnBACDI627eykwbKUzwvWWf
	 cJmsgsZuOpZ1CS1QTyMGvAkV+y70OjUrNTzZGOxZ5Lq0NmBIZoIFxRM5QxzRuLp1tpAKm
	 JxSSXjyv41SEpMpAYEcSng1CQai8o7nms/4f1MMCjnep4JLYG2HX8GDDiEtZDLne9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PyVX+dS2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03164606A31A;
	Thu, 10 Dec 2026 15:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PyVX+dS2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D2D1F00936;
	Thu, 10 Dec 2026 15:29:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916566;
	bh=Lu/+TSTsWNW7+ltCjCotsKsnE6lwoSlzjpdJQY9+8S4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PyVX+dS2bak0J+oHDTVERrwtPeizn3k/FI3ICcAe4eY8hhgh8C2Su6oCKBAWaydZz
	 A5eLcDEJgbwu0xpfQjxmolIvI1i4wtPj1mn9/n4o98jC1FAzI6RqHK+8N0sWJ8WKI6
	 9K12fBjdFS+9MztAIK5hBEtpOw3gqPW1KS6ICGd4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Jesse Zhang <Jesse.Zhang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 394/502] drm/amdkfd: keep the DMA addresses of a range intact if splitting fails
Date: Thu, 10 Dec 2026 14:39:02 +0100
Message-ID: <20261210134033.601808937@linuxfoundation.org>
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
[ sashal: Kept the existing helper call in svm_range_split_pages() because its older signature omits VRAM page counts. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_svm.c | 23 ++++++++++++++++++++---
 1 file changed, 20 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
index 65e9ec053d3a2..cd248f6e29c63 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_svm.c
@@ -943,7 +943,7 @@ svm_range_split_array(void *ppnew, void *ppold, size_t size,
 		kvfree(new);
 		return -ENOMEM;
 	}
-	kvfree(pold);
+	/* The caller frees pold once all arrays of the range are split */
 	*(void **)ppold = old;
 	*(void **)ppnew = new;
 
@@ -954,15 +954,32 @@ static int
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
+			/* new->dma_addr[] goes with the new range */
+			while (i--)
+				if (old_dma[i] != old->dma_addr[i])
+					kvfree(old_dma[i]);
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



