Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386002;
	b=iAgOy1KpEMOqxkyMc7GYM9Jr9Cj5fchpwxCLyIHD0Nbu14cV1PODrakFp/PE2ADYkops
	 8v5f6bZVq54hBINZJO4vXDKuh8i0u3ubW05NW9MmBFYgTBYvUiEQjKJ17v/A1fcfygHAp
	 R1rk2ip/myP3LWVQrJ5EveDJ5igqF76fXNI+BkKARk5IaJ4xofnsfElpeopTddlhZbvF/
	 b3kWMPz9o1NeTvA3cWIboEOtzJ0gw2GuQV7yWxog3KHv9OQeYzguInHuaPwx+BcXxvz14
	 Y/8OczjJxcIrILSHmw890riMbJn6stEQC4xvsJNNmHCaS0TIuOX5W6Irj3IeOGgK2LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386002;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U94cns3CDkiE0snl6kzy1NsmnmduJOkWQj/DZqt56NM=;
	b=vn4XR5tg6KLsB+ncxeUtdlDqelGhNy7bQXsSyOIbYJuDELgWE3oTfSxMRD4xNHUvE7p6
	 XX3Y4MAYTECjme7E0Q1pqs2Tgg47L0B3Sfy12w53yti1re6DB6Vd/E9mx/lSFfAeJEsc4
	 2n8H822l/AfKlNI/EozYWD72CNQO78wYCexAv/JpI0r2CiZzP4ZHFSKiIKMeOGsQQnCqO
	 a9vy/fxTI/SiD0vHIl+vlsrA4W53LT16aqm+STH9n6QosOJ6AprAzFnYY5+6up/O7FK4q
	 rYMGm3omGRVhaygKMyZMSwJJIEbjC7DdoXHXCC3gyEmdt65QxnMdeUtCHwRusUf6HZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FnjTZwuT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3E7606A337;
	Fri,  4 Dec 2026 12:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FnjTZwuT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4851B1F000C2;
	Fri,  4 Dec 2026 12:06:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386002;
	bh=U94cns3CDkiE0snl6kzy1NsmnmduJOkWQj/DZqt56NM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FnjTZwuTeoHbuRvWYTRQ/3qmeTA0QPizE9e2X6GQ7evQkrlUZ5ZsCx7+JtkOVmYqg
	 V2Fo+lk1Mm8QlKJQTsDrCiHX0odqx8xqgxcLNeQU/UIBCKIHngpaSnNfE7FYYIFZkO
	 8fe5GE9/QmBDt58PzzU9fRFoQ21PRI6RBmd/WJro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0784/1167] mm/page_alloc: retry alloc_contig_pages() when the zonelist is rebuilt
Date: Fri,  4 Dec 2026 19:03:31 +0900
Message-ID: <20261204100722.537660329@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Gregory Price (Meta) <gourry@gourry.net>

[ Upstream commit da0d7a895e9021dc2cffa90fb6fafd8b9379e544 ]

Onlining the first block of a zone rebuilds every zonelist in place,
shifting the slots after the new zone.
alloc_contig_frozen_pages_noprof() approves a slot by the caller's gfp
and nodemask, then loads the zone from it:

  CPU 0                             CPU 1
  alloc_contig_frozen_pages_noprof(GFP_HIGHUSER | __GFP_THISNODE)
    slot 0 (NORMAL1) approved
                                    online_pages()
                                      build_all_zonelists()
                                        [NORMAL1]
                                        -> [MOVABLE1, NORMAL1]
    zone = zonelist_zone(slot 0)    /* MOVABLE1 */
    alloc_contig_frozen_range(MOVABLE1 pfns)

A gigantic hugetlb page can then land in ZONE_MOVABLE, and a nodemask
caller can get a range from another node.  Gigantic pages are kept out
of ZONE_MOVABLE since commit 79b63f12abcb ("mm, hugetlb: do not allocate
non-migrateable gigantic pages from movable zones").

Check zonelist_update_seq before using each zone, and restart the walk
if it changed, as the hugetlb pool walk does.  Check again before
escalating to the pass that may migrate hugetlb pages, so a pass a
rebuild cut short is redone rather than escalated.

With kprobes holding the walk across the online, the base kernel put the
1G page in ZONE_MOVABLE in 3 of 3 runs, and this change put it in
ZONE_NORMAL in 3 of 3.  Direct GFP_KERNEL calls with nodemask {1} and
{2} got a ZONE_MOVABLE range and a node 1 range on base, 3 of 3 each,
and neither with this change.

Fixes: 5e27a2df03b8 ("mm/page_alloc: add alloc_contig_pages()")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Link: https://patch.msgid.link/20261101021340.2251928-11-gourry@gourry.net
Acked-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
[ sashal: Ported the zonelist-retry fix to alloc_contig_pages(), adding a retry: label and placing the final recheck before return NULL, since the HugeTLB escalation logic is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_alloc.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index d587f6a3f4b4d..77e2522a43ee2 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -6445,13 +6445,20 @@ struct page *alloc_contig_pages(unsigned long nr_pages, gfp_t gfp_mask,
 				int nid, nodemask_t *nodemask)
 {
 	unsigned long ret, pfn, flags;
+	unsigned int zonelist_cookie;
 	struct zonelist *zonelist;
 	struct zone *zone;
 	struct zoneref *z;
 
+retry:
 	zonelist = node_zonelist(nid, gfp_mask);
+	zonelist_cookie = zonelist_iter_begin();
 	for_each_zone_zonelist_nodemask(zone, z, zonelist,
 					gfp_zone(gfp_mask), nodemask) {
+		/* A rebuild may have shifted an ineligible zone into this slot. */
+		if (unlikely(check_retry_zonelist(zonelist_cookie)))
+			goto retry;
+
 		spin_lock_irqsave(&zone->lock, flags);
 
 		pfn = ALIGN(zone->zone_start_pfn, nr_pages);
@@ -6475,6 +6482,9 @@ struct page *alloc_contig_pages(unsigned long nr_pages, gfp_t gfp_mask,
 		}
 		spin_unlock_irqrestore(&zone->lock, flags);
 	}
+	/* Redo a pass that a rebuild cut short. */
+	if (unlikely(check_retry_zonelist(zonelist_cookie)))
+		goto retry;
 	return NULL;
 }
 #endif /* CONFIG_CONTIG_ALLOC */
-- 
2.53.0



