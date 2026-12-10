Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913062;
	b=AXYiupvlmjw8qYZ+i2lkBEBJhyse5V5bmjH6Ss53UF+zzKTY5n6iPyE2M5HYKGzgbxy5
	 vLva9IzgJPnPnqEXsPGeVHE+hG/ELEpljz7R8xHbWmDLiyzZXqaC/w+fQIisUxw5KgdDB
	 CTy1VhZKb22cBk4KIV3xBWb6Op/6U/zQXuT4yJmL38A6LS2ymQC8bstRHnNW6zfd4+pvz
	 /r8IZQcRNc1SURMO3UWOjvBHEVYwb74u1/tFy+RdwepsHfmY1ZyQQs7kS7YjiFFtGSdGd
	 mFNz+7mQmvQAvumCCkbvOAOIrRespDp33X0ZoZFWy6CkWsA08HVyYi/Bge+6zBnNy7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AFLhcY4hs6G/evDL9iaTgjUC6cidwGctYQCknzjOBMI=;
	b=ENAXCKCBlfN06gnTnw7DQBCZ/dg1I1koOqTzfLX1UjMUFKV3bNbXsI5t1Fh8oqjSSO2C
	 AjKDz6+tdy/FHJ/f17Bwbosn5FD01v0nnYUPLPgGVqLBK7OikTsabKahhLcIVApYGNLIp
	 pd6dYwh57kFCvdJXVKfBorS2SxwzdhpUmHpd17ZV/zgddZef51H/INTbTnYCt5LplE/tV
	 2c0Q773BEmP24MgtOz8XdRKYw01qQ9UdHoxpc1A9ipCof9eQNwdIl1Bu+Rm5kmoyQHtkC
	 iRYQSCnADnEnx25EmbyLtHxUCDfgLrOGILPQM6MgnMcCPocX7iC+CautkHFRpYIVy+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="EIjRMBP/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C8AA606A31D;
	Thu, 10 Dec 2026 14:31:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EIjRMBP/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6499E1F00A04;
	Thu, 10 Dec 2026 14:31:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913061;
	bh=AFLhcY4hs6G/evDL9iaTgjUC6cidwGctYQCknzjOBMI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EIjRMBP/y2rIlkcjLvcqb4PJAR1CIqd/+RDvnDR1xr/mDrfHZdNoi1pwaqCfhTfhd
	 7SeonvqhQXYle5m33ZQChnLxvDFYSzikee+2z5Su3IMFyaBMiFVy3Gzt2uwufmMkTr
	 D1jIZlR129MDzIGV1LApIlDrc/nhhdLKE8jE2rZg=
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
Subject: [PATCH 6.18 379/588] mm/page_alloc: apply per-task GFP context in bulk allocator
Date: Thu, 10 Dec 2026 14:37:31 +0100
Message-ID: <20261210134041.655152386@linuxfoundation.org>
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
index 72d45fe02661e..132eb5f43a428 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5261,6 +5261,7 @@ unsigned long alloc_pages_bulk_noprof(gfp_t gfp, int preferred_nid,
 
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
+	gfp = current_gfp_context(gfp);
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
 
-- 
2.53.0



