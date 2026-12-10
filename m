Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913469;
	b=bUnLXMEoeKYDgKlJu6gz5vmxQn8jRDn/lvjJ8kFIkXZgXtVi709gE96vp4ADMuph9xx2
	 lB0EL9bpL93Rgc1/XjTssjCOcb4/hH+wJMY/77nvNGbWVYfSmvKo5jtterTaEK+lYIMhY
	 HTpiuHbsqH+OgI7L5fZo6+QDGpgk4GlLBbZHiK4l01GXwWEtOO0lQ7hv0fqjeFbRXCN9M
	 hLRZqUR0XEXYkjTflCLeJTVigL2F9GiA4HdFpUO0u63A5HX0vFzHMZRY/IMEUuQZcI/bT
	 PK7IdDDlif8fgi7n6i+7AoetBzD0TwizmSamGqUIwAc/kGaL8WnQgC4Ezcw2YodS7cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9cNlxwd5pPz2UEgxh/tCmeMEbvj7o4tqYtQeJBlZNqA=;
	b=C+1s6e/VjcDr/hpc5G2kKKDS4BBO9QeFoeCG6lY1XUmADa+DSDF6JkpVgkjqzH/t/8db
	 wfhnfTAsxZvHpDF/sodTVgtlHV3+SNZGliCQS66PSVyq+IyfbU4uv5gamxAFB7vSYzf4w
	 jk7iZ3K6DSaIXpso6xAafnHTOBQzQHwC7Jk7+OvcoHmRDTP787Kj4sGDAtLCqSYLBGEji
	 MdZXL3Aq9sMtBbvpsRtAuhIgXEcVjgTAqANEDdNtka4OO4m3SGGiDYblp1a+VZ7y/OPWR
	 u5lg+E972N9XLu4U4pvwsw2w+bNoOE2U2xK19lXf5qmpkLgOknULQ1+/CUZIQSTAgvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BkulKMny;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC780606A31A;
	Thu, 10 Dec 2026 14:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BkulKMny
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C69B91F00936;
	Thu, 10 Dec 2026 14:37:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913469;
	bh=9cNlxwd5pPz2UEgxh/tCmeMEbvj7o4tqYtQeJBlZNqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BkulKMnyCC/GI3yd5OkoHMNpN9Njz3RxhNkupS1jlT5nEJaWbVjnRtpFcWx4KHrf6
	 MMCEwdG1Dwzv/P0EAh8hzgxM8Z8HQIiWyeF8FpySaYKSbQUMm9nCitj35zscCwYXD8
	 nivc76LsftHKr96OabHICgmVHqSM1SXSWnL4I7nQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	David Hildenbrand <david@redhat.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Hugh Dickins <hughd@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <zhengqi.arch@bytedance.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 507/588] mm: vmscan: simplify the folio refcount check in pageout()
Date: Thu, 10 Dec 2026 14:39:39 +0100
Message-ID: <20261210134044.828647203@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Baolin Wang <baolin.wang@linux.alibaba.com>

[ Upstream commit 4f8961b29501f40a044bba56f61cc9b7e9bbdf94 ]

Since we no longer attempt to write back filesystem folios in pageout()
(they will be filtered out by the following check in pageout()), and only
tmpfs/shmem folios and anonymous swapcache folios can be written back, we
can remove the redundant folio_test_private() when checking the folio's
refcount, as tmpfs/shmem and swapcache folios do not use the PG_private
flag.

While we're at it, we can open-code the folio refcount check instead of
adding a simple helper that has only one user.

Link: https://lkml.kernel.org/r/4cbbec5bb92397aa4597105f1f499aabf7a1901c.1758166683.git.baolin.wang@linux.alibaba.com
Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Acked-by: David Hildenbrand <david@redhat.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Hugh Dickins <hughd@google.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Lorenzo Stoakes <lorenzo.stoakes@oracle.com>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <zhengqi.arch@bytedance.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 4436e171b0a4 ("mm: vmscan: allow writeout of swapcache folios without anon mappings")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/vmscan.c |   16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -474,17 +474,6 @@ static int reclaimer_offset(struct scan_
 	return PGSTEAL_DIRECT - PGSTEAL_KSWAPD;
 }
 
-static inline int is_page_cache_freeable(struct folio *folio)
-{
-	/*
-	 * A freeable page cache folio is referenced only by the caller
-	 * that isolated the folio, the page cache and optional filesystem
-	 * private data at folio->private.
-	 */
-	return folio_ref_count(folio) - folio_test_private(folio) ==
-		1 + folio_nr_pages(folio);
-}
-
 /*
  * We detected a synchronous write error writing a folio out.  Probably
  * -ENOSPC.  We need to propagate that into the address_space for a subsequent
@@ -693,8 +682,11 @@ static pageout_t pageout(struct folio *f
 	 * block, for some throttling. This happens by accident, because
 	 * swap_backing_dev_info is bust: it doesn't reflect the
 	 * congestion state of the swapdevs.  Easy to fix, if needed.
+	 *
+	 * A freeable shmem or swapcache folio is referenced only by the
+	 * caller that isolated the folio and the page cache.
 	 */
-	if (!is_page_cache_freeable(folio) || !mapping)
+	if (folio_ref_count(folio) != 1 + folio_nr_pages(folio) || !mapping)
 		return PAGE_KEEP;
 	if (!shmem_mapping(mapping) && !folio_test_anon(folio))
 		return PAGE_ACTIVATE;


