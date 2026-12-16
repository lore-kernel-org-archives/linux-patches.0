Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439081;
	b=svAzwgWnbaNdDMZeMDirJ9E562/CZqHnh5dgYN+ZNLH5wKwpYrLU6leDiot2XNyEBrQW
	 PG54Z5TN+AFHRZDPFwEgE1pFAjWU1RD1y/NBPITuIW2IfKlz8SYzROk9icq5WjzZng9gM
	 /FpQTpsFn7Vo9LOU66RDgi4gsQKM+EG6wpe+jI3q70GgGFtPW84L33BhVVKMwLFjI3a01
	 yxTDOeT37mcdx9juonm7AUZteHLa7Ah0Ll3/5i/woXtSzzZ/Q5wi9xDBcyVQ8EIdNna0u
	 lDyto9gsLeTys52iZB5WmxHH4dN9z79Z5E379xPg/UfScf+GWyXEZLTGaXQ/g41JmUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=INZa0WmfoszJ1yH8RlcgtgKoVtXMM63Jf3mxUKcQZKw=;
	b=MVzBPhe8H1c/VpW6ZFgDVNgGFWOkPgb+lHN6XFyZVBgU8BzAQNOYbMGHTNJ5BT/hddFy
	 bvHRcEn9+ubwDrahAzd7KEuPgdjR5YtZUj9VBCCSvGqt/0EHmGDcNe4rcMEP/UXgc8GFZ
	 BnHC2095mmi5XUy/h7L4IU3w/wlXwE8rzhn0qQxr64IiTCVLh9BI+YUmVFWYQmOzLkI2M
	 uEIvUhv29yt8vjSZNGB2iUVTCyRGtd8Dmdg8nmY2N9fM6H09vyg+iEerq2MdLV+IituU3
	 xWpXVHMCTiMN+X2+EE4FnqP/Gw1pAe3gN6dm1gPIP8668FsDSRRkQhDSm5R3xnYKWAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jhvTsQXm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D2D606A31D;
	Wed, 16 Dec 2026 16:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jhvTsQXm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 341EC1F01562;
	Wed, 16 Dec 2026 16:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439081;
	bh=INZa0WmfoszJ1yH8RlcgtgKoVtXMM63Jf3mxUKcQZKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jhvTsQXmmePm2ZP+FnuYqUYALNi3Cr1j21r3xZIC6sNBbzhbCjioorfWAayOFWQjo
	 hFAo6q9iEx8eg23anpO1yLQISN/YrCup8l3l2sOo3CJa8XbfCP3t+HbYvZZxGTqSNt
	 XL+EYzVIMeq9gx7NKMCVe1r7xbgKpGH8ktISNWNU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiaogang Chen <xiaogang.chen@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 6.18 554/986] drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path
Date: Wed, 16 Dec 2026 15:46:53 +0100
Message-ID: <20261216145342.215219372@linuxfoundation.org>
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

commit affd5345aa4fbda5cc51c5be64958a0dafe851c4 upstream.

The destination pages were freed while SDMA copies queued earlier
could still be writing into them, and while they were still DMA
mapped. The mappings were only removed later by the caller's
svm_range_dma_unmap_dev().

With swiotlb, the BIDIRECTIONAL unmap copies the bounce buffer back into
a page that may already be reused.

With an IOMMU, the GPU still has a valid bus address that points at a page
now maybe owned by another user. Any SDMA write still in flight, corrupts
that page.

So, wait on the fence first, then dma unmap before release buffer.

Signed-off-by: Xiaogang Chen <xiaogang.chen@amd.com>
Reviewed-by: Philip Yang <Philip.Yang@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit bb85fb52e8a0dba2483dc57d61e6c2789c43f2c0)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_migrate.c |   18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_migrate.c
@@ -671,6 +671,17 @@ out_oom:
 			put_page(dpage);
 		}
 
+		/*
+		 * Copies queued before the failure may still be writing into
+		 * the destination pages. Wait for the last SDMA fence (copies
+		 * on the entity complete in order), then remove the device DMA
+		 * mappings, before the pages go back to the allocator.
+		 */
+		if (*mfence) {
+			dma_fence_wait(*mfence, false);
+			dma_fence_put(*mfence);
+		}
+
 		/* release previous allocated sys pages and unmap dma address */
 		while (i--) {
 
@@ -779,11 +790,12 @@ svm_migrate_vma_to_ram(struct kfd_node *
 	mpages = svm_migrate_successful_pages(&migrate);
 	pr_debug("migrated/collected/requested 0x%lx/0x%lx/0x%lx\n",
 		 mpages, cpages, migrate.npages);
-
-	svm_migrate_copy_done(adev, mfence);
+	if (!r)
+		svm_migrate_copy_done(adev, mfence);
 	migrate_vma_finalize(&migrate);
 
-	svm_range_dma_unmap_dev(adev->dev, scratch, 0, npages);
+	if (!r)
+		svm_range_dma_unmap_dev(adev->dev, scratch, 0, npages);
 
 out_free:
 	kvfree(buf);


