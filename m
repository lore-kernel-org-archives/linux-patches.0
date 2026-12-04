Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383028;
	b=f1Q6iAq4iNtv3PrTQuTuAi53A3RHeFMNY/+u0i5pTnE6xsm5lzi94y0THzc4o+oxkqHK
	 Y+w5DTKWFY5LVI22W/1/mXAXMuylTPqSfYtPuvBjr1TYBNS0JDt7+woliIf/ySJF0TQsI
	 2krYIf4dbgM4tpoMSVPNYkrp6BRZEMg00YU82QNoezyZ8DNba2BwEA/aBEU4te1/iMwmH
	 MzlCDSXiVSxgRc6Bq9D24/3Udlw3mer/X22CU9+IiLwkNglVM8Mb/8rEkfkEPllr8MjUK
	 5t8oIae7K/wFSeiW3VzR3d6dvT+qulX0UBUuK8XsHwZLxzYlg7Eqf3e5Ob+F91Rfovw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kfv0Q4Aqzqn2a/dcFWLr+BLunySsDftEMvXfs++erkw=;
	b=DlG+hLmjPh5NwLqKo1aA8D5iv5WTN3EkFHl9zOrQBqYaomdoFfCujSZNQ8Fnx/o4nt6f
	 PldroReu6xhXJYLU0jduZ8TqcH+JbLhrPlLprJW97vFnAYuatsNRXXFXDIqhXwBbUi/YC
	 3A9W5GTKF7KDzKPR2U9HibDH7cqtax02KAAw5WSo28y8/+AE907upqKzlGkVFcEbsT5wp
	 XV8zk3CpKCey86axcJy/+HvdxlD6W2cUegs/cMfmtD8uiVV0vpdB2/PmcuiZSOi4oshOY
	 gr9pqP9k7KkFHim29CS53iXSDwkB7A6qXfI4vSiReIildr7WIdXxJwIduSZrdq4/M6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="f/0+dWNf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62B65606A332;
	Fri,  4 Dec 2026 11:17:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f/0+dWNf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABB01F00A06;
	Fri,  4 Dec 2026 11:17:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383028;
	bh=Kfv0Q4Aqzqn2a/dcFWLr+BLunySsDftEMvXfs++erkw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f/0+dWNfYa5DfTzk5LbTkssF7YIMZ9CWc7+GKdsTQIn+u3VSqpQepj2iixO5IiY7h
	 tT1iUaCBY2DaNra24fSvErKcxllQX8W5KyfNygmROXKJ0uP0lnwubuwT7Vj3RJtrxz
	 yHeXRCe8Z1m4gtIx/YV6Ep+f+3oUC07K4QbteBl0=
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
Subject: [PATCH 6.18 696/703] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Fri,  4 Dec 2026 19:09:55 +0900
Message-ID: <20261204100646.356414875@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/dma/pool.c |   10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -81,6 +81,7 @@ static int atomic_pool_expand(struct gen
 {
 	unsigned int order;
 	struct page *page = NULL;
+	bool leak_pages = false;
 	void *addr;
 	int ret = -ENOMEM;
 
@@ -115,8 +116,10 @@ static int atomic_pool_expand(struct gen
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
@@ -130,14 +133,15 @@ encrypt_mapping:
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


