Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916977;
	b=2v7CEzd9P5m4dw/rTNRxV5mOxNI5otJqs8cFhZtx34+LiIB5QycSMEAERP+1+2X+Wkc0
	 CySB9fbfDUnLQV2y6Oj44VFOyKqkUOmaH6TYcJn9WEUqik8AZcJGa22RY+1aGxMmlrEkF
	 cW101cgVcDCYNR/GptRLeDOcnu+UmGugypvfT4wrQtlsRdkfjdsWDnNvUt9Krx24OAxpo
	 SYdCxQEDj8+jDK6Od6YQPMIg8TMREJeI73HxB0rZTO1uC3WiqMtQtp2ytCKoOJP8P5/A5
	 7lEk2PT2O4NM9b+LTfR9lwQahGbRZt4HNxEKX0Ma+DoWFJgKWC7diuPzMd3hSmren1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fRvKV+rxFEKBs/w+1lOm50IzFdjHxPiGyhbMvJg25v8=;
	b=UmeM3loyVIAIsPPpmlmo3Coxm9YteQP2oYFmK5jz885LdLgg8kIzFpk9z2YGpsKelAXg
	 GK4IZyEb1C8JagIRVoRPSZytCxzt2l2BnPE4LtTc/rESzkQ5RaAP57qMfcMsdKu3TzfrC
	 A5hWO1MH96PBvCHGVUaWrThv3UUiPvSIkrIhgOUNAPUE4/2GcGNNL+w4fyV4ypreKyuyS
	 zgB67aFh8xX4HH5LUiq1FghIbv0655w2Dh6eC++cVI2usKfnamaTQj9WE1JeQC1Wu5L2M
	 w27WLaSQ2k5ha7VwPVvLrOd6lmJoYygQXzR7nNW3wyyynGtS2XfxeDKNJkhuAyJq9Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DiL18ibR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425EE606A31D;
	Thu, 10 Dec 2026 15:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DiL18ibR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7CA1F00936;
	Thu, 10 Dec 2026 15:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916976;
	bh=fRvKV+rxFEKBs/w+1lOm50IzFdjHxPiGyhbMvJg25v8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DiL18ibRXx1AMrXHpR+pZkrr0Ryh1b84B/VkZ6+hBblOpWVMN5yvuTkB1e+4cHvvE
	 HAV9+IbuX2A7/hU+03xepkgcygo8/7uTNMO64+yHS24r+AM2WRUsEZcncy4YEOTDBV
	 PWcJfyDqRxJaKnX7AzcN3R6u3xsmx/7SKtPpfJyM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jason Gunthorpe <jgg@nvidia.com>,
	Michael Kelley <mhklinux@outlook.com>,
	Mostafa Saleh <smostafa@google.com>,
	"Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 017/443] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Thu, 10 Dec 2026 14:33:40 +0100
Message-ID: <20261210134020.293815672@linuxfoundation.org>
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

From: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

[ Upstream commit 0510cb5b23037dbaaf57b8ddd6af32cbfc173ef2 ]

atomic_pool_expand() frees the allocated pages from the remove_mapping
error path only when CONFIG_DMA_DIRECT_REMAP is enabled.

When CONFIG_DMA_DIRECT_REMAP is disabled, failures after page allocation,
such as gen_pool_add_virt(), jump to remove_mapping and return without
freeing the pages.

Move __free_pages(page, order) out of the CONFIG_DMA_DIRECT_REMAP block so
that cleanup paths always release the allocation.

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Tested-by: Michael Kelley <mhklinux@outlook.com>
Tested-by: Mostafa Saleh <smostafa@google.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
Link: https://lore.kernel.org/r/20260717180442.110954-3-aneesh.kumar@kernel.org
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Stable-dep-of: ca010d38da7b ("dma-pool: release CMA pages on atomic_pool_expand() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/pool.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 3037a260ad36d..47cd8c6df9362 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -81,6 +81,7 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 {
 	unsigned int order;
 	struct page *page = NULL;
+	bool leak_pages = false;
 	void *addr;
 	int ret = -ENOMEM;
 
@@ -115,8 +116,10 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 	 */
 	ret = set_memory_decrypted((unsigned long)page_to_virt(page),
 				   1 << order);
-	if (ret)
+	if (ret) {
+		leak_pages = true;
 		goto remove_mapping;
+	}
 	ret = gen_pool_add_virt(pool, (unsigned long)addr, page_to_phys(page),
 				pool_size, NUMA_NO_NODE);
 	if (ret)
@@ -130,14 +133,15 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 				   1 << order);
 	if (WARN_ON_ONCE(ret)) {
 		/* Decrypt succeeded but encrypt failed, purposely leak */
-		goto out;
+		leak_pages = true;
 	}
 remove_mapping:
 #ifdef CONFIG_DMA_DIRECT_REMAP
 	dma_common_free_remap(addr, pool_size);
 free_page:
-	__free_pages(page, order);
 #endif
+	if (!leak_pages)
+		__free_pages(page, order);
 out:
 	return ret;
 }
-- 
2.53.0



