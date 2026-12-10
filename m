Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913791;
	b=U3ziJhFtaj5KOmMjpyIEXZVjc2x1SXkZWCZGV+N2lr/lW0kBK4+oQAvyVcVt8OmefKIH
	 3cowFBZftHe8xoN3AesgFFzLNUbRjIIrNjpYNxmDJ0vPFiAb0OOSCFksAjo9SpuxPD8kG
	 YDhv/PdoCv4ExLIExzn4UxU6dK+65n3xfaP+69ggbmwhhKrtfBBHHtxof7OxQgzsWzhN8
	 kgcv12xupI4GYTKvy44dfep9vpHwd1DLfYA4CQVFoW4eXGA1VuiKhHB6MivT7TyLO2QKQ
	 ryj/fWsF34PJBcsEO1G9zFddko8+0+/Xxa1Mpp0Z+tVVXQ2Bf8HU1xAKrHiiZgTCb5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913791;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SpFZ4SFk5ReNOPoAdEL0+UgRtLLsgiuenRLFTwFWkcg=;
	b=NQwF4U/kE/rvrHM9Z09EHX2mNgZzncaAqdXNMk6mIvPbEcg8s9wMleTqKsyz+YzG8v1Y
	 7mSUoG1YTK3PwJxdOSCApqwa20d5cOtAm0E2RF4V1NmxoZZ6az7VD4j09Bwuo3Qblvl5T
	 dnS2adJ+iEFEuOGyUY3tGID5tpPKxhMksGG098RzkmmODan8keUXzg+tlCveUPOZ+/21B
	 DIIe/595ORv3/XoufZlbyLO0s7KVzBroRu3GMNY9m0MQTFZDyr5lTCq3FVPxBpX7imXRD
	 IF8TTvIJC1MgQJ14rRmP9D1wRRTsNR+TQSvr69Y+mjPO1EhOc6OVBzF88RQt/+tkc0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SwE8h/xu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D11A606A32E;
	Thu, 10 Dec 2026 14:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SwE8h/xu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CBF1F00A04;
	Thu, 10 Dec 2026 14:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913791;
	bh=SpFZ4SFk5ReNOPoAdEL0+UgRtLLsgiuenRLFTwFWkcg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SwE8h/xubaWTmQ75ep53eoa25vKVYR6q8kmbAZUCPEcPoCAWJOzrkEWpcsuirfcfG
	 wYgpQMeu4YAawSYfnS9LuejSHNHzrvuFwQ6682oSSBIsmiSrz0mvQDpi5McGL7Ik+a
	 fhV26h1U/fhbXb3o/8Tf335xS48T9c4PKt8Jdt6k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 037/592] dma-pool: release CMA pages on atomic_pool_expand() error path
Date: Thu, 10 Dec 2026 14:31:48 +0100
Message-ID: <20261210134033.271808172@linuxfoundation.org>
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
index c7bbf32adeacf..eeac181dcc4f4 100644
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



