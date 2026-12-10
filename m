Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910419;
	b=xQwQLaN2DkgV3npbICp1PAmAtNB34TSMdEN3FNflS9dx99AjO42hGvFbWr1s6EEZjoQy
	 YmSd04REKWK9V/V5482FHlvepKyW+Nhs1+6F7jfj/zEHdZ+GlUORMzDhHGXMRwc5xdlg1
	 w2WSavnU3Reyc+sb5yrXBYcq2BtWy/DrMeCSUTxHfcdRed5zeWF97L2bQbcY8UINftOnG
	 3/aXbSHJNMr6EjZy0D0Jrd3Ue0KIMumHDZFoYvkepbj9VLLzbnpUUdZNRudU5HfIjhi0C
	 0N+d/dv/4kxvz3WpbjdMPSOz9XnMzv4RFeGYkSsCjyVGyHYh37Z78iaaryCtbl+2zWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+YKk/z8L2OcCOvwE5vSTZZXv20At6A+suENDuL6c7i8=;
	b=rXVCBu3vs+yRyqvCr8qT7GodQxP/zfFQcf4VKt3Kg1Qo6QjC4lhKnErvv3UE4wPuTNQj
	 pYymI2MHRn2PsTgkERfdilrkyqef73nWG8n/kcXq57AHIi+U1/FpQFNnMfIk+4xzotoDJ
	 RvtHBsteLPdjyzQ3ydm4wfJO9ss8WpyX1N1wteJEBXw+dyvFW65RUShdHr9GD9Dk8rrRm
	 AAYy9NANsYsSxI0/st7hUC1CHT5HMQdJPlSfrCnYMZC4rZXPSIoPdsodbVGStF+O0uU1c
	 rNy268wGu2xvV3UhwbS+5IJNgXKXdQGIE6j+uWOInhe+qspinftFsDwRrTV4BgPg5zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pbzvqncx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132D8606A32E;
	Thu, 10 Dec 2026 13:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pbzvqncx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71E7E1F00936;
	Thu, 10 Dec 2026 13:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910418;
	bh=+YKk/z8L2OcCOvwE5vSTZZXv20At6A+suENDuL6c7i8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pbzvqncxk20DgOLOmHv7S2Zt5zMjrVW7s4rKFk+7Tw+3byNQ+pBToAfeOiUAMBQVt
	 yOEa7GRsRK37CLy1cQ823fAFHXX2AGgtE+rak9RSK1tiCIUAycjKybhi4tOEwzgqv8
	 PJF5wcUT6DrgjtQg2zs7cUB5z0ayf+OSRx5FEGDk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Mason <mason@kernel.org>,
	"Muchun Song (ByteDance)" <muchun.song@linux.dev>,
	Johannes Weiner <hannes@cmpxchg.org>,
	"Harry Yoo (Meta)" <harry@kernel.org>,
	Dave Chinner <david@fromorbit.com>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>
Subject: [PATCH 7.3 105/509] mm: list_lru: fix NULL deref when a folio moves to the root memcg
Date: Thu, 10 Dec 2026 14:34:12 +0100
Message-ID: <20261210134026.158327263@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Shakeel Butt <shakeel.butt@linux.dev>

commit f6ed0f2a03045e4a059a9e6c14befa40c88e68fb upstream.

folio_memcg_list_lru_alloc() makes sure that a folio's memcg has its own
lists in a list_lru, such as the THP deferred split queue.  It looks up
the folio's memcg twice: a fast path under RCU checks if the lists exist,
and a slow path takes a reference and allocates them.  The fast path
returns early for the root memcg, which uses the global lists.  The slow
path does not check for the root.

The memcg can change between the two lookups: when a cgroup is removed,
its folios are moved to the parent memcg.  If the folio is moved up to the
root in between, the slow path gets the root, and __memcg_list_lru_alloc()
dereferences the root's parent, which is NULL.

Users see a NULL pointer dereference oops while a THP is allocated, such
as in a page fault, in khugepaged or at swap-in.  tmpfs huge pages are
affected too, and for them the oops can also happen in reclaim, for
example in kswapd.  The task that hits the oops is killed, or the machine
panics if panic_on_oops is set.

The race is narrow: the folio has to be moved up to the root right between
the two lookups.  For example, its cgroup is directly below the root and
is removed, or has its memory controller disabled, at that moment.

Fix it by checking memcg_list_lru_allocated() again in the slow path, like
the fast path does.  It returns true for the root, which needs no lists of
its own.

Link: https://patch.msgid.link/20261112061231.2469026-1-shakeel.butt@linux.dev
Fixes: ae64f07a6a40 ("mm: list_lru: introduce folio_memcg_list_lru_alloc()")
Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Chris Mason <mason@kernel.org>
Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Reviewed-by: Harry Yoo (Meta) <harry@kernel.org>
Cc: Dave Chinner <david@fromorbit.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/list_lru.c |   11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)
---
 mm/list_lru.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/list_lru.c b/mm/list_lru.c
index d1d256822ccc..ca8de3793166 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -645,9 +645,16 @@ int folio_memcg_list_lru_alloc(struct folio *folio, struct list_lru *lru,
 	if (likely(res))
 		return 0;
 
-	/* Allocation may block, pin the memcg */
+	/*
+	 * Allocation may block, so pin the memcg. If the folio's cgroup
+	 * was removed after the check above, the folio has moved up to a
+	 * parent memcg. That memcg may already have its lists, or may be
+	 * the root, which uses the global lists and has no parent. So
+	 * check again before allocating.
+	 */
 	memcg = get_mem_cgroup_from_folio(folio);
-	res = __memcg_list_lru_alloc(memcg, lru, gfp);
+	if (!memcg_list_lru_allocated(memcg, lru))
+		res = __memcg_list_lru_alloc(memcg, lru, gfp);
 	mem_cgroup_put(memcg);
 	return res;
 }
-- 
2.56.1



