Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435284;
	b=2HKZfU+DWUlr/Wp5Z1+zlgVK0eGalkHtNwVOHV1JkyL7FoDAP2fM/JyEWyItLSST0vC4
	 FsCHVM9unbp4mOgWLvDTRZmz/UAd4HmcrARGLZQTtpBbN4IG6F7wSNe0KR7vIe8P/73a6
	 /mMGEFySpAzskKl23hkVkLwlTVVVEuo+Z/DXxSz5YS2DnSSiQMBtzaR2D96TgvMrXJ/0V
	 s6lBAOH22/WfdL99dtMN865Fd3psXOFdcoNW0sYmsxd4rQtZj1Nn2UO0NSvohpjB7SFuw
	 nJqgGJuQJ/mW/qbRVWXQjhYKuXvxXzDqCaDECkCrHdj/mYXe2Q5y2lU4jzWJTznbZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXmqA9OU0uIjXnJ5sfZX3hmiPG5Rv8/fMxqInXfjmrA=;
	b=zrx/e104//UUYg6E9FpQwxigWabylPPDdp9oZYO1OzmXK8FWu5uxVkdwQIDhwa41+zVd
	 kj7mOiZSjzqaMps28FBO/b+rszWa4Q2GhzK536AZ+mBfsUBn7das+rhen+Rq4lcIuV6tm
	 ywcS7/EGzv+u0xWqENRQAmBooT4VmW1Psd5FDb063N5eFJsjlPK0FyBjqwttp3blhM5p/
	 5CsombIadXRqHNag7VkJxYnT/EV7JKm2idPRj0ZKTQBdn90zcqM5fDJygNHyI+g5wyZKY
	 BkJtIN/4SSUap9xGHi9fTp8chVAn4jcC9mcrptQtNfiAbfHVdVYskZzrToshojyw+Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pyaQ8RoG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDD70606A31D;
	Wed, 16 Dec 2026 15:34:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pyaQ8RoG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34CA91F00936;
	Wed, 16 Dec 2026 15:34:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435284;
	bh=tXmqA9OU0uIjXnJ5sfZX3hmiPG5Rv8/fMxqInXfjmrA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pyaQ8RoG8OEOANriL+twGUtCO6w6xFCv9nAJ0/JnPv32Ml+i/ZYjZERJmuX2bx8Tr
	 1Yg4hwi9+q75CwPUBTMISSS6w5hZgk+8iYN6hOF36mK91ap6LZ8TZexpfgWnNbeM41
	 cqwIvGmnG8lrvpPH0R2f710lmDBPCAdIjc5SnbSk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xiaogang Chen <xiaogang.chen@amd.com>,
	Philip Yang <Philip.Yang@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0644/1124] drm/amdkfd: Fix a race issue at svm_migrate_copy_to_ram() error path
Date: Wed, 16 Dec 2026 15:46:25 +0100
Message-ID: <20261216145358.782112318@linuxfoundation.org>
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
@@ -678,6 +678,17 @@ out_oom:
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
 
@@ -786,11 +797,12 @@ svm_migrate_vma_to_ram(struct kfd_node *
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


