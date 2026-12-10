Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914845;
	b=TP3Cz0/HSVwKbgIou7nApyJwIqt1K3IRAHQkZSfolQW9qdOoPtzdh+VFa6JvqsMVN8q+
	 cazqKmMFdjwFjbecsRhKUc0yb3mcPfKahDeiR0ccG+qDrAMZHRa85HLqCNrhDZlyeMFR9
	 1YM8gzpTrhCytRKtYL5DQ4UF/U41jPRN08wolDtq4CLmdm8FaRUBIYW7adI/zzfIaVi3F
	 4vIm0T1ueruhTnlxPtIgIn0+rXBn56jq20bOo9Q9oZZAY6XXNtFvTiZIEIVwCRlw8whTA
	 0I5difEKBTktv+ikXkV2lFanCnxqnDMCla4BGGAGCppt6hIaeNjSMJnWg3Osws15aGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N+RuQIqtY6sLUgolDHYughYFbUbN0TVD7C1gm1iVAz0=;
	b=nyIbw8c1cG4UFzS2y4lgJBSF0LLeq6CKateH/THsFHgchHm4lLH/97ZZk4BGmuxZWXTM
	 3G3UBifR4U5figzHEjE+hQqjx+5Ww5pCiAZb4isfpXPDJptmPuIFNBUq11419O/iaD/nS
	 z5t6UqFP2Dmt+QaFj1pKCKBwacjT+6pRHM/KUaTByZSOEN5OtI036n5c03bPwB2e2j0uo
	 Qa346/MmE6ArQGohwXkoQ4kOcb5UTAxN+43JseWUUWkaQZday6j44Tc58qhlkoBJlnoVK
	 dXe0gNc9ocsWLAsYx6Au7AmRzIqp1WPX/k7WvFMhmDG0U1lWDcrne+ldPIoLbkMe69A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdwTsey+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22729606A68C;
	Thu, 10 Dec 2026 15:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdwTsey+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FED51F00A13;
	Thu, 10 Dec 2026 15:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914845;
	bh=N+RuQIqtY6sLUgolDHYughYFbUbN0TVD7C1gm1iVAz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdwTsey+SvZpPjlNwSs13AZ43bttfe/yl5P9MUSO35jM14fusukin0HFf3G5i4XNn
	 00WWpBLQnYo3y8Wops5MzoSnKVsCuMW+PSoHPdaiel2/HbxNKkQg+qjR9FVVlxk0nU
	 T4g/AFGFnX5JfEiqNR0i27fBFuy8u2v4u9zTcvJM=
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
Subject: [PATCH 6.12 412/592] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()
Date: Thu, 10 Dec 2026 14:38:03 +0100
Message-ID: <20261210134042.730363231@linuxfoundation.org>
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
index 4cc138ca61dd8..c7e4f88a1d0a5 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4737,7 +4737,6 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	struct per_cpu_pages *pcp;
 	struct list_head *pcp_list;
 	struct alloc_context ac;
-	gfp_t alloc_gfp;
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
@@ -4777,13 +4776,12 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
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



