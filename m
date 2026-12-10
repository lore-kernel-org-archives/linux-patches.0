Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913788;
	b=LAbQuYLOL80BN4a4v51SCmWTfV0S2+ruWcfVAYTX8A4hr81s5Q/whLcSILtaRyKVsDl0
	 Agh4YQf5nrgwpg4VdWmFT/tSxqM1V6bsJ5VGdeEBJvIDMC5uiwmiM3sf7Xzfx+1jwXwgE
	 6OIIDvfizcIyGv4sHPiheMQbkm1Y+/TIjXZwla0jSIJxkaYpGHSJr9u6q60/ewB6Y3DJd
	 xSUTTJb1dk7Vrynq8bDkj9AxQYLcK5ZjJVJKqlNhDQk/WiXmNUbEUEOye5ap/fB095sZK
	 GgAgqsRdpqhGkL71Bkf5qWJzR7JXOXbeNueOR052HbVTBg8q/XrCrznqL7Fi7Xp0Gbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rF+WD4h6HvDId5NSbDbqmXVz1PLpZEoUHZzYyf0MfPI=;
	b=AR8qJ8SZzAuCHLDJA3idsJuxnbAO2TXwMIRixWhZ9h7T1vMAHm5RDWMKF+ZcI5sdsU+z
	 yW5TAJhKDswr4a0+POhqlpCMGCnWNSYd6HFRoThQjxSVDgvshhtt82XkADPYbwgRfnWCD
	 LdX3GMPre3u4eMueTJt0eWnDsY38rOIW3hFVYacFyZmYxlAVF6KY2+cGQUyMazxLnQd3A
	 50xD/EB6EUYm42sjvJd0pz8zuupnNn5D5IJ3+Uter4VRnfDnSg0nl/dZRX3fg8DjBDZvW
	 +TAO0UwoGODbvpUJjZpG4B2FUg+olhk6t3DuiTQgMJv+3rTTZSUtBCimzSroSioTKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OKo6vRY5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD366606A31D;
	Thu, 10 Dec 2026 14:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OKo6vRY5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 433091F00936;
	Thu, 10 Dec 2026 14:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913788;
	bh=rF+WD4h6HvDId5NSbDbqmXVz1PLpZEoUHZzYyf0MfPI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKo6vRY5IiRkc5A2ZIKBkVsMWpwBI8kxMoV9xaPgDxvHHOlIu9SzothDSgxpROb2p
	 kr5JxiI+TCwvtC9xnPNumm4oHXGLoTeisd0YB6woRuqfTFhDzK7xcUAfO6pzPUqN5v
	 yFG3bICSYXxba2c7Es+76+lJl7pTxzxtlGwGb6p4=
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
Subject: [PATCH 6.12 036/592] dma-pool: fix page leak in atomic_pool_expand() cleanup
Date: Thu, 10 Dec 2026 14:31:47 +0100
Message-ID: <20261210134033.244421305@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 985d6aa102b67..c7bbf32adeacf 100644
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



