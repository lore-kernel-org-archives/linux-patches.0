Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913297;
	b=IksBvm4uybTFEw4D9k7fO4xWqJ4T9rgFxTe1gpPJ1f1QUtvyL7isNAZzraE5Xdtn4Gi3
	 zRLMJxv0GBfvz+yntCvSHh5IBi7SgfJtQLAe7Nvp+F8cSh0E4WmwgTr3PGev+sGk8o6B3
	 +z2cLKNL5tSOHbsvxiFDGKU//25O0HQsLym7oJ94DyFhgccYdAL/OCiD04XAEHQNSNyvD
	 U3z4mA3CDZBjDVgK5se2zSbEQlwbaoNHzm39U295Dy65D1YEd0m+VeJ/EGAr0HbuMaYgp
	 gLQn8qRC15jSY+SLdVPjlh32xeuf4B93m7fAbSKv3i0nwWq+DZw8DvYHLfDS3ho7F9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zacj0/l8/2Y1qmpoqzN7Zti4GM1q9QnpPOSHo/9R0hw=;
	b=HRTST4yDJyFKxk5TxOxWUxO37pH+PQMhdEETN5rfoCJbwiD9PgujPvUMqSIQtWQpFc1B
	 y7iF93I0TynSo0CPP0FK8LDsFL8/gSrDuxsq6cLZ642i93bK033mSrD8RY4vnFWQ6mCL0
	 I3e9F8uAWmYfK/MykMoSzCDqiq4PaiPaNoeaV6iE6ecelRaftdRFxWnqhpPK2uQJ2ZuO1
	 d0BwOUp5wWY5sJ+DMIybSFTHQ1pH9sfMoIsWL3cmjabGcGvhGur4sRorpsy7oTe/ziYz6
	 KTPl43mdkOPQsY0gKR+ueENQnRTbVgmTiSgdhdpjfi686RW6lV/afSzKdbGMm7vPeog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SD1H3qod;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FF1606A31A;
	Thu, 10 Dec 2026 14:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SD1H3qod
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EAA1F00936;
	Thu, 10 Dec 2026 14:34:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913296;
	bh=Zacj0/l8/2Y1qmpoqzN7Zti4GM1q9QnpPOSHo/9R0hw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SD1H3qodPoqtBrHb/0xwL4TpiMCXanUWShxySy9H6xbabMvvGCKbWyr46tqJVtukn
	 B0fVzzMmMkW0LnQz9YmgiJmSUqP4xPj+30BI4JOl0Z71aq6KJUMaZZ5/9O+J5XgjWf
	 N14pz5MzajwVAi+skXfxZV0XwD8Rifyh3fhm5RwQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hui Zhu <zhuhui@kylinos.cn>,
	Andrew Morton <akpm@linux-foundation.org>,
	Barry Song <baohua@kernel.org>,
	"Liam R. Howlett (Google)" <liam@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Yu Zhao <yuzhao@google.com>,
	Kairui Song <kasong@tencent.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 447/588] mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()
Date: Thu, 10 Dec 2026 14:38:39 +0100
Message-ID: <20261210134043.288018691@linuxfoundation.org>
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

From: Hui Zhu <zhuhui@kylinos.cn>

commit 448293c44d86abaff45d6f6919e6056ad97eaa31 upstream.

lru_lazyfree() calls lru_gen_clear_refs() after lruvec_del_folio(), but
lru_gen_del_folio() has already cleared LRU_GEN_MASK, so folio_lru_gen()
returns -1 and lru_gen_clear_refs() exits at its "gen < 0" check without
clearing the refs or PG_workingset.

A MADV_FREE folio therefore keeps the state it had before madvise(2),
even though madvise_free_pte_range() has already cleared the accessed and
dirty bits of its PTEs.  lru_gen_folio_seq() places it one generation
younger, and PG_workingset puts it in the last tier, so sort_folio()
promotes and protects it instead of evicting it and charges it to
lrugen->protected[], which read_ctrl_pos() uses to balance anon against
file reclaim.  __folio_inc_gen() clears the refs but not PG_workingset,
so this repeats every time the folio reaches the oldest generation.  If
the folio is redirtied first, ttu_anon_lazyfree_folio() keeps it and
lru_gen_eviction() packs the stale state into the shadow entry, so a
later refault is promoted to the youngest generation.

Call lru_gen_clear_refs() while the folio is still on the generation
list, as deactivate_file_folio() and folio_deactivate() already do.  Its
return value only says whether the folio is in the oldest generation,
which lru_lazyfree() does not need because it re-adds the folio below.
Keep folio_clear_referenced() unconditional: the classic LRU needs it,
and it also covers the folios that lru_gen_clear_refs() skips.

Link: https://patch.msgid.link/20261109021611.22247-1-hui.zhu@linux.dev
Fixes: cc8ec7be78ff ("mm/mglru: optimize deactivation")
Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Suggested-by: Barry Song <baohua@kernel.org>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Yu Zhao <yuzhao@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: <stable@vger.kernel.org>

 mm/swap.c  |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/swap.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/swap.c b/mm/swap.c
index 20209e0efc2cd..1a4ab2f9ebf29 100644
--- a/mm/swap.c
+++ b/mm/swap.c
@@ -642,12 +642,10 @@ static void lru_lazyfree(struct lruvec *lruvec, struct folio *folio)
 	    folio_test_swapcache(folio) || folio_test_unevictable(folio))
 		return;
 
+	lru_gen_clear_refs(folio);
 	lruvec_del_folio(lruvec, folio);
 	folio_clear_active(folio);
-	if (lru_gen_enabled())
-		lru_gen_clear_refs(folio);
-	else
-		folio_clear_referenced(folio);
+	folio_clear_referenced(folio);
 	/*
 	 * Lazyfree folios are clean anonymous folios.  They have
 	 * the swapbacked flag cleared, to distinguish them from normal
-- 
2.53.0



