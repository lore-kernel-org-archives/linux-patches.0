Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910397;
	b=vBhgQrRjI8nGEKpujoWmO2oL/Ye3PbQZ0Lkl8mWxJ2xnUuZ8og/ePFdrGYNPcxnTQ/Ij
	 89fOhgFwowd8QELx71ZdtshCRHOfpX50EzKZ2ZgQ+uz4Rcv9OqrQduR5aCkccA4w6vXwk
	 koxNmCmwob5AkRsjBWw4VTCp2fBjoH527fN57GZ8HQek1bDufMGbexYK/tIwGBvTlfcLs
	 iIcncgQMni7zqIuPP8SBmo7gh24xacuasvMmkDo9gm26IdSM4MtIK6Mn8nVFkDZ2c7nnv
	 Q7IDeeEaKj93NGI7Corj7OC8/R585SIaYUB36H59uT1ZoPfHnSiG1FFwZ1n5L/rk60Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LSI/0XGenjC2pF3NjY6zaqNmp0FG5SkWpTV9DXii6wI=;
	b=YOGKQ4BXyJdbH5MMEUmvJPJ3b9/rmMGAdcRB9KRHj6d5mNWpyVxPiBQ9GonN4FClq3ZQ
	 5byKlWhyFxBxGS8Oi6tftNac2TzJihfa+n2vpa2Fprdsrp74NIXzpCoLC6Cpa5bJbt7IL
	 ljmd1egXhgJQwBwSZHLz+gjRdzI7Ip5cW23Dg0rLxv2oCZTtIxgHxrxYESjQfUAMDSEja
	 7XKR1SjDeVbjKbJ8jMP0t8V/Bx99uI1EtXDgs4preTWRWi4sxoB0JlXAJdTFbw/MIM5KZ
	 r/oWb1jhurqWbamhFAhD/FDTAzWZlz8+gpMan9RXwC0P5OfahIiDKnwHicTPMyW3O+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKsiPx1J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BD3C606A31D;
	Thu, 10 Dec 2026 13:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lKsiPx1J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 760BE1F0092B;
	Thu, 10 Dec 2026 13:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910397;
	bh=LSI/0XGenjC2pF3NjY6zaqNmp0FG5SkWpTV9DXii6wI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lKsiPx1JSqVpA5O3BzBiQXehcPhyLCHOvrsY37CBoRYNf9249GNL0Fw6+N9+mS+FT
	 DSBxW9H3fl6HfCb5ryxQxyJosDhSqZqoL+cKG+N0XkwcrHm2b52gEyDAtUu+LHUGYb
	 FGS9aFFDe6eEwSPwhCv0XWpexi+n1FDZi3zHxnP0=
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
	Kairui Song <kasong@tencent.com>
Subject: [PATCH 7.3 098/509] mm/mglru: fix a no-op lru_gen_clear_refs() call in lru_lazyfree()
Date: Thu, 10 Dec 2026 14:34:05 +0100
Message-ID: <20261210134025.971552077@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/folio.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)
---
 mm/folio.c |    6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

--- a/mm/folio.c
+++ b/mm/folio.c
@@ -620,12 +620,10 @@ static void lru_lazyfree(struct lruvec *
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


