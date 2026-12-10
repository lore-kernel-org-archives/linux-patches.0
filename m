Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916316;
	b=bgjR97ZQCY480+BXOUfKrxmoCDW0EaNpXhRe+PD4T0GXwQ3TlRaCCxIYBxmPrBrJ3Jcu
	 YeSDVK84pEf5tLn8rrHeFQcufMkmTC2VQtl4QDsx9aa80OegeiI6A3wiTFcKqU3MsXw4d
	 YYxF5TR2tPJ75URIG8BsXCTt7UnVKw7MD0cwAv+69AmrdNXtG1TCnIQ3mbiESa6YK3rJP
	 jTUokfT04mymyxNrITQHeWpEmwZrcZIHcZIbLoY5Me6klK1NYp4RkD2SJPg18TjBLeWq4
	 VOWuGhat0QD8Bo7M32qseiqXjs11WnXci96RCzaHt/Tc4xLdg+J2jLa5j9SBAf2yh4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916316;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+jDoMnv0BlXLIKXRujvek5C4VtGMFXuw6VnMKc3fj7U=;
	b=yo8U2JmlkyvPOKocYbS56HUIr1eTY4Yor4PYp4ejyFJMaHl1MdXK0QQgh/+f6jpQE04J
	 SrrmaxS6kxH/4dGwTf3G7fLHEhykEYUumaActZI1FwH1EKdCku0GdWl2LB5WLiT8upNHj
	 Ubj53kzkLFwHeJIBiXbVWaNLr0Dhg+u5EFj2ij6xpSjUQHU8i9I4jbi2XPYnI0AS6haL0
	 23tEuRPy61zYthyXppmKnmoZZ+IBvfAg5s+rRFWWXG111g99Djned3sQMXY3qrOVrMnLI
	 kmWen5MAcrc+KHge2mRAvvSH2vvcF8D41y77OEPNn/pZq053cRQjNdbkVFdRLUFv+Wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZFL0seWs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DF40606A31A;
	Thu, 10 Dec 2026 15:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZFL0seWs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEC821F0092B;
	Thu, 10 Dec 2026 15:25:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916316;
	bh=+jDoMnv0BlXLIKXRujvek5C4VtGMFXuw6VnMKc3fj7U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZFL0seWs4mEhHT1jRl9kHWq2g5EvAbSB0Ig6yb6I5qDYAqjy5QTn/hlf7NTW4iD1r
	 HN7pKJknfaAkHO0O1ZlanbSpbcWG2RwXbpxJPkopz9W2JX7q8QrYUfhIoMjj/Oc5ZL
	 JTkA3EfXVXA4FCV4iWG5ZN/TetKJtAU5Poml8VqE=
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
Subject: [PATCH 6.6 334/502] mm/page_alloc: apply per-task GFP context in bulk allocator
Date: Thu, 10 Dec 2026 14:38:02 +0100
Message-ID: <20261210134032.034687881@linuxfoundation.org>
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
index f2642673679dd..b62654499acee 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -4396,6 +4396,7 @@ unsigned long __alloc_pages_bulk(gfp_t gfp, int preferred_nid,
 
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
+	gfp = current_gfp_context(gfp);
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
 
-- 
2.53.0



