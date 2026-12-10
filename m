Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916313;
	b=FeWBJHGtGA9BbsrkRNzO7jl6EOeV2iR80sItSidhnB8LP9fjBCeNe12+BZXtCghx/2+T
	 vkv5RA6s1SsAt3XtnjEUKdYwVNWAkeY97fkTksm0nHW6XE0EUImioN3IKV0RRIrdlIf2b
	 E1Tq7IRQpooEfgLjSRfVAXScwx15TOeq0hMgs3Y1zAQR3KC6QJbPdMhJgHOW6cj1UyzlK
	 zsBlgNZ4dOHH1/DQy3IEfZSJ26cCPj5guCqh6md9Vxi8cNsy+LL+oEaB3Jj7mzq5d1wpC
	 azggtFjeA6l8DFN3H/k2h14ztP+nD4BFAXLdOcriX3kZ3RaqrUyOM/M/xYktPL67SgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=72sieJDDqhSB+h5G1IgINMsoenp9maF/o2Njuo5Lzt4=;
	b=bQSlS3yYjWQVfWyLNsl6xUlk84AFlSADE9z3rj+9CibHzEusdXLKcz2n0RBR5Cgr2xVz
	 fVr4TQMFtI6mHHgMcs7O2PYnMcUaqiXcRMXbgEGyv5tOXZPVkeEI0AO3lOJfsNgzsSv23
	 GBt8d+TOuIP7AjcIOM8OLLC/5Ko75MSfxaDTMVtCjxgk8oe6g8hP0FPhfvMC4dQJinEk3
	 O4SLvhQANfsj3iBrmqnRwaaNyN+mKFha0PW0PHmt8Y7GG/3u7/npz3IaJsGGQaUhaj+kd
	 Yk/iVdjwhlPb19zVv+FWKE4DFBQTb4JTwIyQSuWbUZMHi8ls9D+LoLa0yoGn9gVp5qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d6Q4jlDA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD7F4606A31A;
	Thu, 10 Dec 2026 15:25:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d6Q4jlDA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D25691F00936;
	Thu, 10 Dec 2026 15:25:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916313;
	bh=72sieJDDqhSB+h5G1IgINMsoenp9maF/o2Njuo5Lzt4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d6Q4jlDAPYJQ+8V+xfi+ttgmFaj4cDmrEnfkXbfPL+syydJ89BC2vFSzTTzgPMgdj
	 40SKlDR1lIV8xplJYRKXfrIonwyaZH/qVanWFGVhZ65EAPKpijQEGR5SSlt/Vkdtac
	 QaCwa5uiuxuXSNeSB6+GeaLFvVpCdSAjaWgHd3xI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Brendan Jackman <jackmanb@google.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Vishal Moola <vishal.moola@gmail.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@suse.com>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 333/502] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()
Date: Thu, 10 Dec 2026 14:38:01 +0100
Message-ID: <20261210134032.007599575@linuxfoundation.org>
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

From: Brendan Jackman <jackmanb@google.com>

[ Upstream commit 1d05e1f6ac26263dc27cfb2796ef4e5e24e070f4 ]

These two variables are redundant, squash them to align
alloc_pages_bulk_noprof() with the style used in
alloc_frozen_pages_nolock_noprof().

Link: https://lore.kernel.org/20260331-b4-prepare_alloc_pages-flags-v1-1-ea2416def698@google.com
Signed-off-by: Brendan Jackman <jackmanb@google.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Vishal Moola <vishal.moola@gmail.com>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Reviewed-by: Anshuman Khandual <anshuman.khandual@arm.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Zi Yan <ziy@nvidia.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 1372648980b8 ("mm/page_alloc: apply per-task GFP context in bulk allocator")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_alloc.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index f9ba41abb3b63..f2642673679dd 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4353,7 +4353,6 @@ unsigned long __alloc_pages_bulk(gfp_t gfp, int preferred_nid,
 	struct per_cpu_pages *pcp;
 	struct list_head *pcp_list;
 	struct alloc_context ac;
-	gfp_t alloc_gfp;
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
@@ -4393,13 +4392,12 @@ unsigned long __alloc_pages_bulk(gfp_t gfp, int preferred_nid,
 		goto failed;
 #endif
 
+	zonelist_iter_cookie = zonelist_iter_sample();
+
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
-	alloc_gfp = gfp;
-	zonelist_iter_cookie = zonelist_iter_sample();
-	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &alloc_gfp, &alloc_flags))
+	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
-	gfp = alloc_gfp;
 
 	/* Read once; see get_page_from_freelist(). */
 	preferred_zone = zonelist_zone(ac.preferred_zoneref);
-- 
2.53.0



