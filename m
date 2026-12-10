Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914847;
	b=SyKN79pEduRcWexjJMq28KB53/E7EUAwq3Ba0L9fZoYKe9cvm06Zm1Y9GN9sPH89+gSh
	 OTNomBR3Gy5eUv7Re367eUtyUzK8ANCs2dd99D+wRHR1Blg91aCypdieY+iaHjyflLvIU
	 CgAENkF8ZuXR35M9j5CgMo+TSYsdlGRcNRN2kh7Iv0etGwHCg5idQdMW2OLVMz5OwgAXF
	 1gKpz5qbM6/97l5LaZXTXu3AC7vXx63GR0Wn/6Mv66aCcGk8yyYLatN+AnYNjaYY54OrO
	 EAfQ6VasA4QdiCNf+EIExgHUrSw0Epw+yZBvDfQ43I6EtXJqctqCxFACyrRa9yCf8sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QU3n6LrKmW+ZDrtF8JGm00tWSfnpc8Wc/xswDJYzkuA=;
	b=ULh8VvxfGSRUhr5oZTiT1ojcXFaFK2/fQvWem751G4seNYxY3ROzro3RdN47Ys2IbfdA
	 pYu4gtADKshudGAtDt7sYVnGhqZOoL1Inc3Ys2sryPMvR4DOI45LNZcqa1ztqHni/2+ex
	 BxMP324XzJ2C/B30C0WxvoKHMLgPht6ECp55uZg+uf1Ze5YT46DD1WFHm4pnX84c2c17J
	 Zd4rhW5ULm+zkeiA/moQZisSfVbNbfa8qXFtvEn5X5Q2KDuWxL6cPkXd/Ns8Y6rZb39E4
	 e1X+0Q/bZ9UvhiZs367liT7Wl55hnYZXu41yTMxi3nNzRwMYCf7dOHpd1pMCJs3a8Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTAdz9aZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE9D8606A33B;
	Thu, 10 Dec 2026 15:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oTAdz9aZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 438C31F00936;
	Thu, 10 Dec 2026 15:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914847;
	bh=QU3n6LrKmW+ZDrtF8JGm00tWSfnpc8Wc/xswDJYzkuA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oTAdz9aZjJ6m/1oBVfZGsCzfqvUI4rcHVCWqE1UgOpQxRGO6kMY6uB8uWuTkiNARX
	 4G5Uz2uXU577vB3NeUEF6GfzFdj5NJn/VcWVACDRcyUHO+qmIYfFg8xNa8wCVZXqyb
	 1BDo47NhKNGshN9I1iQ93PGVryZ7UKdHbNBA/c34=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qiqi Liu <liuqiqi@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Zi Yan <ziy@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 413/592] mm/page_alloc: apply per-task GFP context in bulk allocator
Date: Thu, 10 Dec 2026 14:38:04 +0100
Message-ID: <20261210134042.753299302@linuxfoundation.org>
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

From: Qiqi Liu <liuqiqi@kylinos.cn>

[ Upstream commit 1372648980b8524a5747a2732e90b20d3db10c3c ]

alloc_pages_bulk_noprof() does not call current_gfp_context(), so per-task
scoped allocation constraints (PF_MEMALLOC_NOIO, PF_MEMALLOC_NOFS,
PF_MEMALLOC_PIN) are not applied on the bulk fast path.

By ignoring PF_MEMALLOC_NOIO and PF_MEMALLOC_NOFS, the allocation can
theoretically result in a deadlock.

Ignoring PF_MEMALLOC_PIN also has consequences: without clearing
__GFP_MOVABLE, prepare_alloc_pages() selects MIGRATE_MOVABLE for the PCP
list, and a task with PF_MEMALLOC_PIN set receives movable pages from the
bulk allocator.  Once pinned, these pages can no longer be migrated but
remain in MOVABLE pageblocks, violating the mobility contract.  This can
increase fragmentation and interfere with compaction or contiguous-memory
allocations, eventually surfacing as higher allocation latency or
allocation failures under memory pressure.

Found via review of the bulk allocation tracepoint hooks [1].

Link: https://sashiko.dev/#/patchset/20260907120949.418450-1-liuqiqi%40kylinos.cn
Link: https://lore.kernel.org/all/20260907120949.418450-1-liuqiqi@kylinos.cn/ [1]
Link: https://lore.kernel.org/20260915074928.327471-1-liuqiqi@kylinos.cn
Fixes: 387ba26fb1cb ("mm/page_alloc: add a bulk page allocator")
Signed-off-by: Qiqi Liu <liuqiqi@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Cc: Brendan Jackman <brendan.jackman@linux.dev>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Zi Yan <ziy@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_alloc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index c7e4f88a1d0a5..0e3a35e09a7b9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4780,6 +4780,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
+	gfp = current_gfp_context(gfp);
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
 
-- 
2.53.0



