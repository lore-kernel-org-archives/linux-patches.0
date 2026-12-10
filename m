Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915441;
	b=2W7KRk66InS13+yFj+EHFJs7iOqKB1cjA0RnmMq/Du6RDYleV0O6W6MvMgf64IMq5Lt3
	 1/fSdUQt6xvB/sQSjv6aZb4Hmq2TEKAZKmj7qaHFriRD7548Mie0bRUCg85bofrb8no0m
	 xJSAE7q4kZzjs4ltNXdlRL2oTm3226n/3DnbLjj25yLY1v6rnWqq8RJdX8Fa2pG6/WbHJ
	 WxTgWI8Wo1JY+wBBeMppUxLJ58Pq17nXGMhz6aakl05ZUqS108BhhyfiJixJluZVBA9Yo
	 27XyP6MSWB132CPKWFM1hsDFYrShxCqItoCuEoQ3q+zNOQAv8I/qxWciOGgB1ToilXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915441;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D366hTecccbqZ4P06a9ZX5X+LKllxUCTArhmBwGIRGQ=;
	b=D/A+d350VytefTGu6cQWrgGx32JrPfTLCQ5QyT4faOprZxRLJ8eJibeZA2uMBgD5rQuP
	 jU7sXvpQJnufvECbpnaCtOh2nPY9X30Yu7KRBWXjU3XynFlR3FEOqS+ikEhQxwzWAQYa7
	 NxkPEvD5XdiYw5ajYdFssm39h7uoje5GSm9IW0saXUFmfwVVkTsQTaZSstsczv2kSdDGs
	 mDN0wbuVWE/au3DNPFE2BM2HSxCEAGaEPKd0Kwh60lMOaio+MN6MyMFU+UreowTe7Asbz
	 gQoYke8WETlyLppRhbugxXO5qCC2uBxZuvqteihyqiUiRx6zjvIn5aMoynjoKtpdQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yo4bzEiQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646DD606A31A;
	Thu, 10 Dec 2026 15:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yo4bzEiQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2F691F0092B;
	Thu, 10 Dec 2026 15:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915441;
	bh=D366hTecccbqZ4P06a9ZX5X+LKllxUCTArhmBwGIRGQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yo4bzEiQEgMOstauo5yXLCJPG3eMWhrLBuILLKjz+efXa+nD8IA2DT5S3hMLoLIc3
	 cgQj1kfXtg0nx2QiOR9Ntq9hppQy5P1CXdlxAzUkUleRXOmizJN2zEhBJHGepIRtBE
	 cVhlJ70YBGigIDEjaUwsAb1++Yd8tAP9w1GRccAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 035/502] dma-pool: release CMA pages on atomic_pool_expand() error path
Date: Thu, 10 Dec 2026 14:33:03 +0100
Message-ID: <20261210134024.070369446@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit ca010d38da7bf05a4572a54c2c16d6d64a758c3a ]

atomic_pool_expand() may allocate the pool backing pages from CMA via
dma_alloc_from_contiguous(), but the error path unconditionally frees
them with __free_pages(). This hands CMA pages to the buddy allocator
while leaving them marked as allocated in the CMA bitmap, permanently
leaking CMA capacity on every failed expansion.

Try dma_release_from_contiguous() first and fall back to __free_pages()
only for pages that did not come from CMA, as the code did before CMA
allocation was temporarily removed from the pool.

Fixes: d7e673ec2c8e ("dma-pool: Only allocate from CMA when in same memory zone")
Closes: https://sashiko.dev/#/bug/linux-fdfc6e83-15e4-4980-9818-691b034397e7
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261026095423.966856-5-m.szyprowski@samsung.com
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/pool.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 7c55405c8d0da..e3cf0f0c3db60 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -140,7 +140,8 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 	dma_common_free_remap(addr, pool_size);
 free_page:
 #endif
-	if (!leak_pages)
+	if (!leak_pages &&
+	    !dma_release_from_contiguous(NULL, page, 1 << order))
 		__free_pages(page, order);
 out:
 	return ret;
-- 
2.53.0



