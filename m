Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439146;
	b=NOwgFftPBalltr1axp/so1bxL63Jcbbs+7cz9LCqBO94kuXptsnMEdYnGvqABPzWlMbw
	 QBsFC1RaoDoHfLZ4IQ7UfItPSBCvu1f3vMLUCgpecmTboQWWoqJZ1UaAJcctsDz2yUtQI
	 AnKGMd+duetJKrRoSfszzXOemgl9Wt2Ic0gAeXiG2ghhGTY2G1bTzfopZyY8im2P8pVyf
	 WQDSSEuiutTrnQbjaRIGpOZma7OFMTfRtdA38UdJJfp8zCz0L4ngDiSYW5H9P8UkjDq8X
	 lsSKlE1LEl6eN2WJ1EefkS302c4qzqjXpy1xS+v5w7jdPCe6VXXRta2tOTPjrgyhKfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUdv9l2dM6t435b3u3DSCVhNPCpT+zrnCAFnsAH/AgY=;
	b=11RqedZ1kzgAH/ZUju0CVN69Kr3JB1i7UPWd6zL1HrEJdCiMVb3B0iZh1NesYWXsP1Zy
	 qOBgN583Swp0twKat0/uzm/5XPjE4bRlvnANEIREe3ksidgws5xTbkEH0VjzvEA9AGZMN
	 suFIU5BUGbq5t11V7A3w3ONnMevlsGFo7tSIvP5rU9M89pAApxxpkY+Aq8OLqHqOKp0eA
	 M4aEIZJi9En24aBHMx3IxOvb8T1TD5bQTfB5p1TjXqicRZE7gL13+J1ui6u1badBCQ4s9
	 OZG/ujqQajXisfeBKhwE0d5YJHd4ZKDQuMOvn5ciFRWJfBXWBk1WzW56MpR8WD7CrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mQRymBlT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACAD6606A322;
	Wed, 16 Dec 2026 16:39:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mQRymBlT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032E11F0156E;
	Wed, 16 Dec 2026 16:39:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439146;
	bh=TUdv9l2dM6t435b3u3DSCVhNPCpT+zrnCAFnsAH/AgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mQRymBlTpcFap4FxUjLOmY5jK8SymKIdaUeU47nA5UBm2OBWI6Kj4dEHBfyzclwSI
	 nfbFePwBVYQ2Q4jBer7MW5R5c2F2pslm2+tErahTi1sUPjTIZ0NC9/3yccBYmh+qCQ
	 VFsL7v1BOSc57/U8ZvD73crnCKNaFrfD1g/olWY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiaogang Chen <xiaogang.chen@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 557/986] drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_finalize
Date: Wed, 16 Dec 2026 15:46:56 +0100
Message-ID: <20261216145342.280102535@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xiaogang Chen <xiaogang.chen@amd.com>

commit e88805eec2975dccf772d77c33c12da08b5305cb upstream.

svm_migrate_vma_to_vram() on success: migrate_vma_finalize() releases the old
system-RAM source pages. Only after that they are DMA-unmapped.

svm_migrate_vma_to_ram() for slots that failed to migrate: finalize frees the
newly allocated dpages, and the unmap comes afterwards.

Every mapping uses DMA_BIDIRECTIONAL. With swiotlb, that kind of unmap copies
the bounce buffer back into the original page, and by wthen the page may belong
to someone else. With an IOMMU, the IOVA stays valid for a short window after
the page is freed. During the window GPU may write into the pages that may
belong to someone else.

So, swap svm_range_dma_unmap_dev and migrate_vma_finalize at both migration
direction to make dma unmap happen before sys ram pages got released.

Signed-off-by: Xiaogang Chen <xiaogang.chen@amd.com>
Reviewed-by: Philip Yang <Philip.Yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 9129b06b4721b4bc96db3b0fb92bdc24f0360501)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c |   11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -450,14 +450,13 @@ svm_migrate_vma_to_vram(struct kfd_node
 	migrate_vma_pages(&migrate);
 
 	svm_migrate_copy_done(adev, mfence);
+	svm_range_dma_unmap_dev(adev->dev, scratch, 0, npages);
 	migrate_vma_finalize(&migrate);
 
 	mpages = svm_migrate_successful_pages(&migrate);
 	pr_debug("migrated/collected/requested 0x%lx/0x%lx/0x%lx\n",
 		 mpages, cpages, migrate.npages);
 
-	svm_range_dma_unmap_dev(adev->dev, scratch, 0, npages);
-
 out_free:
 	kvfree(buf);
 	kfd_smi_event_migration_end(node, p->lead_thread->pid,
@@ -790,12 +789,12 @@ svm_migrate_vma_to_ram(struct kfd_node *
 	mpages = svm_migrate_successful_pages(&migrate);
 	pr_debug("migrated/collected/requested 0x%lx/0x%lx/0x%lx\n",
 		 mpages, cpages, migrate.npages);
-	if (!r)
-		svm_migrate_copy_done(adev, mfence);
-	migrate_vma_finalize(&migrate);
 
-	if (!r)
+	if (!r) {
+		svm_migrate_copy_done(adev, mfence);
 		svm_range_dma_unmap_dev(adev->dev, scratch, 0, npages);
+	}
+	migrate_vma_finalize(&migrate);
 
 out_free:
 	kvfree(buf);


