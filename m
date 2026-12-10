Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916860;
	b=1NnCa2TKXGSyxE0IHiRD86uN9cwcGbfW5GK+U2wHV75ee2tAxAWVI4fQyCalrvEVG/eX
	 VzRQM5wdhSX4mjhLHwQIrBX5tPMy7VaLt8at3Jv8+Oj5pgwaxtd/ExqsyXjR846dxWPV/
	 WaJdsuKZg0MPx08DFBI6I6LVd6S6i4PQsHC7sohO2gkkm1ctLlcOlBMggzP3jO0C4KFlP
	 waRU7gAbU4Znsz499vMnd9QIVhT1peUnfa+3U3Rwl1y0zJxXGKrfk3YH9XHh7zmjvJtfC
	 sYZcq5hpatavt4Kt68yAuZQ1xPJSOQ+ag4mIi7Bky394Z68MG+AQlZNKhyuFfypnGIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916860;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vmoQ0kFn+E/yXw7TJcJc2RJ827KusbbN4LuU5SQ2lto=;
	b=BBNe/jd4TAq/44wG0PwX0Bp85agLXPrfrqdHG6Du4iLdchzzvV/bmHAWfK4Rf+1yqszr
	 cqHTa7SRJJpKIIXcQxqYxbNoDrzBE60EjpUmd7I/irbi4XTRAOdaO0uEOEvKbk7kYDrhI
	 8685/aB0bkOXdvvGIEviFhFwFKD2K9BeGG9C8q2Yeltwf6lflz+xYuYmukTLxsOC4n2EZ
	 p7YD6dZyX6XapBmqmC1JlxFUlCW2KD6bJbELgAY6gt7jmO6Lb8Y57C3lRH0RVtolVE0D+
	 /6lo3MEMl/eCUO3fwjrn3j0XZHYiJ/fKDe4d1kGIcTvSzHHD65lLEbCZ4RwBxFvnNtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PUyhEGyW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C559360A263A;
	Thu, 10 Dec 2026 15:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PUyhEGyW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E626A1F00A21;
	Thu, 10 Dec 2026 15:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916860;
	bh=vmoQ0kFn+E/yXw7TJcJc2RJ827KusbbN4LuU5SQ2lto=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PUyhEGyWWybIqS0ArdJhVaSeSlQPP0eTgqteusaBc2x0UcTHSkljB4mW131tDsuWI
	 iRCH17DbaBQY694L8r4XBI3neH/IxR03RNlC9/5F5C64wd7CDSYXcAqp0YUb8VSx5F
	 nScITXY3LBjBc3Wo5mjjpx/NQgTeo/9f3rZLyIG8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 018/443] dma-pool: release CMA pages on atomic_pool_expand() error path
Date: Thu, 10 Dec 2026 14:33:41 +0100
Message-ID: <20261210134020.318909669@linuxfoundation.org>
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
index 47cd8c6df9362..c480d2224bbc6 100644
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



