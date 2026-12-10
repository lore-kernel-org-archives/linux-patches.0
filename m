Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912617;
	b=d2Swh6CGMtfUI3qeSZuLvZVefSaMqlxu8+ueSkP6XdwN5LjBfyfmcNSgRQ/Hg2m3iy56
	 B2pa47d/MSFz8oKleSi7C+NcV2tqif1qQ/mV3ieMVV32QAxzjUnhTqb0qbQGDBKaERVJb
	 vAjARzDsBhbpDlT7zBode3ZCo+KKPT067I7rJJ1LD+twMbCQMkSb4nKnWoZdwQ03SQBHw
	 H6L3DRSFFvbdpjCPsbM+E7QD/2UPvonxiBiJewhXl149nJgB2VrEuyZGF5eKWQxi9dLiW
	 6mZMJ9WgmkootcJkusvmfHNvf+7fSau8rLVOQLLQOwCQfX6+XezcQXwAEa5VzNqgI5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912617;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G4NaDFpUY9oOTtKIjeUq2kJJFlNPRTiSsCEhMEoigdo=;
	b=YzmkMaakIbE4bwWaZ3v9u8AVZ0ohxxL7WprOZtBbbUb5hR4WU+NduvA0pyK1z+hf2A+V
	 nECjuSpK1/sFMDetZSctXDNK3pbmIBhCL0tFuryE2jVLVDgeX/36MOx6Cze6JMKJ3ju7K
	 gcsWSalvcs6asvBGDrdIsMU1DXMzv8szz09LFbe3bZI2v9dbrSbw5btDxW3bTQDw92V+6
	 b7WH0NRys6spzhb9OPYrFCLgjaeaPooYMdGs8/qufbD8z3GthPo8TpwRkUTx0gtKsCtP4
	 VYsn7mkK+8GNXywXhxSwcgLLIU6S3HRsOK87VHjkK53MYIfURuvLL+wFwoAH9fM5mlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1neNQSgw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E86F9606A31A;
	Thu, 10 Dec 2026 14:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1neNQSgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AEB61F00A15;
	Thu, 10 Dec 2026 14:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912616;
	bh=G4NaDFpUY9oOTtKIjeUq2kJJFlNPRTiSsCEhMEoigdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1neNQSgw9ovr74Eza2tqHd29m3Kymf4s6M+8CiNeVV8/4FTXw5bOmaw0XyLYnvG88
	 jjGSmX2PIQhRElP9tkJL02MxM2EyzbVXRZm4qALOGBnnhCZcul6RS9j33V/Mh1StWR
	 ihux6XEK8sdZOeHcTJcCshfMje50tXMuwvNxald0=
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
Subject: [PATCH 6.18 378/588] mm/page_alloc: cleanup flag vars in alloc_pages_bulk_noprof()
Date: Thu, 10 Dec 2026 14:37:30 +0100
Message-ID: <20261210134041.632516810@linuxfoundation.org>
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
index e280185877805..72d45fe02661e 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5218,7 +5218,6 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 	struct per_cpu_pages *pcp;
 	struct list_head *pcp_list;
 	struct alloc_context ac;
-	gfp_t alloc_gfp;
 	unsigned int alloc_flags = ALLOC_WMARK_LOW;
 	unsigned int zonelist_iter_cookie;
 	int nr_populated = 0, nr_account = 0;
@@ -5258,13 +5257,12 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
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



