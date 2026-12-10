Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917591;
	b=qSFwE1KVttxYwlsD7wpBaG1FHN0EsRmNfnXEvTpcMbVqJrhyZoqrUYa6q6L60p/6JVyX
	 BsbisBtebDMugqnKqmuvCzM3EooUljCSa1MDDL9Pu0wgvle8gnnI6Zj8wXjGJ8aEF7DgX
	 lyNYb+PkUqOfhMUXjKdqVZcfoxRh1C93h3EELiscLcCLW74Rcvsvr1qRFlRrjAvr+bdAb
	 T/pCfFqy8leOVeIDkdBfBJ9yoOBqI+E7spJBagrPpx+d/LMSf90calgE3TvnKK/RXSJwD
	 gRT6kITqEIqmZX4eJixvsvHAPKVbMgC4xyHrn9ywDNNNfIWNfQChsrlfi9IMqrLadCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ynpS4PRxHIQPBnAun+N7nMU/MjmMzaP82utxGp/q99g=;
	b=paK/liMTtGRa9zbEx869uruovOQ6DFAtVyujeaCeJwkfpp48Rl6QAYks2QvZqoT2x/zl
	 zlAjzgIvQBUKyFnTlwTkBATZTxiFPmmy+TIJX+SUQhA7Eyt4+zE4l4OjLv2jcW2fUWwdC
	 atBzUDRLTPa3YXMxd0B5U3fjRBVHw7Sor2CAvOWzIVn2PuF2eqfQNo3BexM0+nI4I466M
	 92+rE0f81WpRBdGN4JizE9ZBnw9ArWqnaWk651KuQ4myLPdgxHnCpry4999Pw/U1bbPAX
	 0y5brnA1bIoXjTQb+g9ZeMeLMZlhnqKIs7J/wFQ7AMojmPEScNJm7PGCaU7/WsJU/ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0EF0S4Qc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7B17606A31A;
	Thu, 10 Dec 2026 15:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0EF0S4Qc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E9AD1F00936;
	Thu, 10 Dec 2026 15:46:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917591;
	bh=ynpS4PRxHIQPBnAun+N7nMU/MjmMzaP82utxGp/q99g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0EF0S4QczLMq8HTca5WLGIV96sN6QdWpbwxI9x9JCJOLgePl5pJJ7W7kYuwWTvKhV
	 Pqxo4I2EH3UYP6B3u12x8MwmFNu9ZgogVVEE+r3mm+378t5JY8A+dWG7lILllKI5na
	 YVBWE/mnCCyz77tfuCvLwq/3rdf9UPVRFh3S1BzI=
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
Subject: [PATCH 6.1 285/443] mm/page_alloc: apply per-task GFP context in bulk allocator
Date: Thu, 10 Dec 2026 14:38:08 +0100
Message-ID: <20261210134027.689526398@linuxfoundation.org>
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
index 0ef368f209c27..402c9e739d2e9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -5541,6 +5541,7 @@ unsigned long __alloc_pages_bulk(gfp_t gfp, int preferred_nid,
 
 	/* May set ALLOC_NOFRAGMENT, fragmentation will return 1 page. */
 	gfp &= gfp_allowed_mask;
+	gfp = current_gfp_context(gfp);
 	if (!prepare_alloc_pages(gfp, 0, preferred_nid, nodemask, &ac, &gfp, &alloc_flags))
 		goto out;
 
-- 
2.53.0



