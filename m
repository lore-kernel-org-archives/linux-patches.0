Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917727;
	b=p50zbp6TyQUS+9+GhikvGiG7OGbbIvdIboPWC8ZpK/O7dRnJfIR/g28VkTvUa4ycR/fJ
	 kgCgw+yhN74hsIXVugj9acxozO81ZvJlWytUy8yzFSvd9YeVngr7IV0EarFOpRTUNYuSw
	 0mDoc9UqVptwQRCSCxNDHjSh8ildcnOjDp2BUdehmW49f6uGNkDQLfG6ZHKCGiFxSELR7
	 ruea88fGGrnblIMl/kuIVCLXyDQcIUeOrnc/4dhgMUOzJstk/9tSKWlbs8JQNKHtNMdAR
	 qlQdIP06CLfKRbmpdi8zthYrcOQPXvbX/9J2vTvIOnr1MALLfrSTwaQc5vYcq3FOyPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v611qIcuC+FG1WepP76PIIcJ+/xPKwTAUEn3aFmxpuE=;
	b=agcMn1VCVtTOCA/Yz3dN7eqRUQbuwguDBxjJRlxVeuoa65vB3P0iqtkgmX4nF5lefxDG
	 qEaCvHcEV5zNueBsAlEM7lKYu3sZoEY7/VrwwdDOrY+SiAFbBdOkUj08W3j6FDMfbvqJH
	 rF9RuBLGQG3a5Wddf378BYWkEsjgeT4FW1RlqxkvholmsJ/qOm7XTX3rznDFC7dUkptnU
	 1gmtbnyMG7Z3h7AaX1AdPypCXzbrGPyThtaHqpOrSO2TVfjgHRisti6xu3MGyp4kSDqD8
	 nU4x4V9olD3oauJRiqeTus80LgYfE2CcZ9pT3/reGaaW/h6l0QC8tb3UIrKPtLSVE4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G2mdFq0J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8A0606A31D;
	Thu, 10 Dec 2026 15:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G2mdFq0J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F3631F0092B;
	Thu, 10 Dec 2026 15:48:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917727;
	bh=v611qIcuC+FG1WepP76PIIcJ+/xPKwTAUEn3aFmxpuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G2mdFq0JeCjdBaUFRg4K/Ha7LSDgYMma/FWtL14CRrd1RypVPqe8LdN/NFyfRA5lQ
	 uZtzHvBpGBqTszxaCNkKT/IUfrDf6Osg6uSnR7Ci1jz9LlOIyxu82pWVYIEaOtiAWX
	 3D12HNq16JPWDFKDtpUe3Fg64l3elVxxJ5Q/CmoQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linfeng Sun <linfeng.sun.dev@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 332/443] vdpa_sim: serialize IOTLB updates with dataplane access
Date: Thu, 10 Dec 2026 14:38:55 +0100
Message-ID: <20261210134028.933219382@linuxfoundation.org>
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

From: Linfeng Sun <linfeng.sun.dev@gmail.com>

[ Upstream commit 8517ed4429a2eefd002dce00ea46e23e6714350b ]

The simulator translates IOTLB entries into iovecs or bvecs under
iommu_lock, then drops the lock before copying data. A concurrent DMA
unmap can delete the mapping and release its pinned backing pages while
the copy is still in progress, leading to a UAF in _copy_from_iter().

Use the existing simulator mutex to serialize DMA map changes with the
full backend work function. Also make vhost-vdpa stop device access before
unpinning the backing pages. Otherwise, waiting in the simulator DMA unmap
callback happens after the pages have already been released and cannot
protect their lifetime.

Keep iommu_lock for the IOTLB table itself and avoid adding a second
long-lived lock to the simulator.

I found this bug myself, though the patch was written with AI assistance.

Fixes: 2c53d0f64c06 ("vdpasim: vDPA device simulator")
Assisted-by: OpenAI-Codex:GPT-5
Signed-off-by: Linfeng Sun <linfeng.sun.dev@gmail.com>
Message-ID: <20260911-fix-vdpa-iotlb-lifetime-v3-1-8766d371748e@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
[ sashal: Replaced vdpasim->mutex with the existing vdpasim->lock spinlock in vdpasim_dma_map() and vdpasim_dma_unmap(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/vdpa_sim/vdpa_sim.c | 4 ++++
 drivers/vhost/vdpa.c             | 3 ++-
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/vdpa/vdpa_sim/vdpa_sim.c b/drivers/vdpa/vdpa_sim/vdpa_sim.c
index 68d63bb17cac9..28a017a67d380 100644
--- a/drivers/vdpa/vdpa_sim/vdpa_sim.c
+++ b/drivers/vdpa/vdpa_sim/vdpa_sim.c
@@ -659,10 +659,12 @@ static int vdpasim_dma_map(struct vdpa_device *vdpa, unsigned int asid,
 	if (asid >= vdpasim->dev_attr.nas)
 		return -EINVAL;
 
+	spin_lock(&vdpasim->lock);
 	spin_lock(&vdpasim->iommu_lock);
 	ret = vhost_iotlb_add_range_ctx(&vdpasim->iommu[asid], iova,
 					iova + size - 1, pa, perm, opaque);
 	spin_unlock(&vdpasim->iommu_lock);
+	spin_unlock(&vdpasim->lock);
 
 	return ret;
 }
@@ -675,9 +677,11 @@ static int vdpasim_dma_unmap(struct vdpa_device *vdpa, unsigned int asid,
 	if (asid >= vdpasim->dev_attr.nas)
 		return -EINVAL;
 
+	spin_lock(&vdpasim->lock);
 	spin_lock(&vdpasim->iommu_lock);
 	vhost_iotlb_del_range(&vdpasim->iommu[asid], iova, iova + size - 1);
 	spin_unlock(&vdpasim->iommu_lock);
+	spin_unlock(&vdpasim->lock);
 
 	return 0;
 }
diff --git a/drivers/vhost/vdpa.c b/drivers/vhost/vdpa.c
index 9a19730de85d3..e658ce08b99de 100644
--- a/drivers/vhost/vdpa.c
+++ b/drivers/vhost/vdpa.c
@@ -781,6 +781,8 @@ static void vhost_vdpa_pa_unmap(struct vhost_vdpa *v, struct vhost_iotlb *iotlb,
 	unsigned long pfn, pinned;
 
 	while ((map = vhost_iotlb_itree_first(iotlb, start, last)) != NULL) {
+		/* Stop device access before releasing the pinned pages. */
+		vhost_vdpa_general_unmap(v, map, asid);
 		pinned = PFN_DOWN(map->size);
 		for (pfn = PFN_DOWN(map->addr);
 		     pinned > 0; pfn++, pinned--) {
@@ -790,7 +792,6 @@ static void vhost_vdpa_pa_unmap(struct vhost_vdpa *v, struct vhost_iotlb *iotlb,
 			unpin_user_page(page);
 		}
 		atomic64_sub(PFN_DOWN(map->size), &dev->mm->pinned_vm);
-		vhost_vdpa_general_unmap(v, map, asid);
 		vhost_iotlb_map_free(iotlb, map);
 	}
 }
-- 
2.53.0



