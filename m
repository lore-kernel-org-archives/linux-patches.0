Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917589;
	b=zL9/PIn1rsPHnklzzrHOf1c+AiSx/gh8DWRsa7idOQzrTjzbxiF8gLb8pTjMcrdEPG77
	 SU3gUH/KROjN2ImAhcqOdjsHYMPGJd3HpxtIu5+Su+I2JAcUqxNVbot+ihdubZFvMZCJc
	 EpMeV3erLgNqx+D5qG7toSEo0+VjDp1PARSHhAa5bwX6S0noB76rw7AbZmNKLklhas3Oz
	 WyBVTU7RvT9T5rgBwIPGd/1miccQOivaqa0OyJWLbQBsAtDeDUD/tttWVWLDWygFQR3xN
	 aT74UHTjAyAqloBV+TMecJ2yz6E7wHRv/LJYjx4AtarxME8tWA58vnabcotfN15QMJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2W67O2XZkpfZhkDJav+tteJCIzSGBpziGa2e1T5Q4w=;
	b=Hzhy40aM1BgC42wQkbqvgAYKHAq2trQdBuE51rkF6jKULVMZl7C7JGn5nDAndzmDJKH8
	 zFA4Xyv+dAyPwMBdc1vULBLIQizc7QLsJgrSGwvGsu8GZK9VqAC9vWPG3Yg584jZLOC44
	 gvlsaJX6deieKWHXMYn4u0DJIIGWBPqaGOAsFc4i2aZbQUZHjHqqQVtHZaZRm80oBjp8l
	 JcVRy6gZBE3Jbf74uhgURf17NZE54lVd5nh7dicVNas6c4i+vCK4OPXiQ72qJtOcPGtzB
	 1gBQIZDNLtfOO1fDU9ebE4vOEh9o8HWv92411//cMhCFii5yqa7ueNnmC0HA+c1pYvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tDljHS1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246D9606A31A;
	Thu, 10 Dec 2026 15:46:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tDljHS1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80B001F0092B;
	Thu, 10 Dec 2026 15:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917589;
	bh=L2W67O2XZkpfZhkDJav+tteJCIzSGBpziGa2e1T5Q4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tDljHS1NI0Rhff2UVazDn3YCY9s1GYpmLP4wMY3T8LcQBYjpY9u6ecHiuF645/wU2
	 eAjp8WA53OX0UbSZTHXwsrFySEaxJ0AnWh3d3gb7MzzaQEopzcBY0PeQCz9elQ7abn
	 UUFodnn+L/VajYhOQjfTKdTdrvCDN8VlF8O1wMAI=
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
Subject: [PATCH 6.1 284/443] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()
Date: Thu, 10 Dec 2026 14:38:07 +0100
Message-ID: <20261210134027.662114023@linuxfoundation.org>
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

Also move the zonelist iterator cookie sample ahead of the
gfp_allowed_mask line so that the follow-up change to this function
applies cleanly in this tree.

Stable-dep-of: 1372648980b8 ("mm/page_alloc: apply per-task GFP context in bulk allocator")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_alloc.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 49dd1d679ccd6..0ef368f209c27 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5499,7 +5499,6 @@ unsigned long __alloc_pages_bulk(gfp_t gfp, int preferred_nid,
 	struct per_cpu_pages *pcp;
 	struct list_head *pcp_list;
 	struct alloc_context ac;
-	gfp_t alloc_gfp;
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
@@ -5538,14 +5537,12 @@ unsigned long __alloc_pages_bulk(gfp_t gfp, int preferred_nid,
 	if (static_branch_unlikely(&page_owner_inited))
 		goto failed;
 #endif
+	zonelist_iter_cookie = zonelist_iter_sample();
 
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



