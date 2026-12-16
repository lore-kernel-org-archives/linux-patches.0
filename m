Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435304;
	b=SPqginn/NrpTE+HjeZJeUfBR3O79WQwt7X9YWJ6F0p5WMIJzIkwVxEdzW+X14GlRQypK
	 77bxTqvYypw+Eq6o8GHeeza5DlqdocyeOMqgQIb0gwdPqju9v4wmQGBPUa0XGu6W71n1d
	 14CtsCUf0pCeuDu3l5Am3XCu+7+mJoKaHZheKS6B91vT+llDsS0PamJnu/FyS8lM0GJip
	 MqvVqHGhKCtcZQ/9fOBmbM6cehd/NQfrgPwMe0S5XFtc1fK3mbBeJ8aJYu0cdkTK9Xl8n
	 AUg3x80VXk96aHcTOdfr9RfUPbx9gF1aicjFjl2JZkRBo54HUGOujdvHvepOg0p89dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zufEUzGkpTim+1Nj1YzQM9G9qmNv74u11aZVAVsz9Gk=;
	b=dCT25SJkaJ80PH52YdI2Bp95D9Hky6tBwTq7qmbhYC/3GhsALt28suhdLsvjgIm54u2e
	 /bosGjy5thIArIGkMaTw0H6nz0CVYxcDfuk98ug5Xh3bX+ZRrsie4OlEJ84b7Y8k+v6WP
	 hdWqmhldzKWvRMq5SVvuXH/UR+hT8BDK0CzWYDNOZGSLJghFuptIBcvk9FzS82YjyccyZ
	 jI5AGUEdeJrYlZrrTOpMVQTFtTdoGC7fUx+WwOmR1f8Exbj4eIPADm6HV/3phPeNuXm79
	 CVo+FtKda4lZ4X2iz5TdIcwlFwXmDcXKaTTi3RBPT+oRmVPs9Z1DissiBVu0GCPVbRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J5g5UOJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97819606A324;
	Wed, 16 Dec 2026 15:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J5g5UOJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBF931F01562;
	Wed, 16 Dec 2026 15:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435304;
	bh=zufEUzGkpTim+1Nj1YzQM9G9qmNv74u11aZVAVsz9Gk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J5g5UOJzqHtEmUglyAuyt9hPUnjuS0u8l4ZyTq6J+W50lkerFTO1Fz3726uzwUVMS
	 CvHq07pcdBhaVmVIu1BnRBEoDFjcK0j0P/L06CK2Sq2owYkYX2voy6JNHrv0uiw7KF
	 o8jIhTUflTegghMwJ6Bz5EotO0ep27pBb6VBAFT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiaogang Chen <xiaogang.chen@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0651/1124] drm/amdkfd: Swap order of svm_range_dma_unmap_dev and migrate_vma_finalize
Date: Wed, 16 Dec 2026 15:46:32 +0100
Message-ID: <20261216145358.963285673@linuxfoundation.org>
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
@@ -456,14 +456,13 @@ svm_migrate_vma_to_vram(struct kfd_node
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
 	kfd_smi_event_migration_end(node, p->lead_thread,
@@ -797,12 +796,12 @@ svm_migrate_vma_to_ram(struct kfd_node *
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


