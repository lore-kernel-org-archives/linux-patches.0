Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442419;
	b=np86e07XZ5YokVkYQElu/AcvvLOmDYm6FkBxoHcoPOhGnxQPxWkPnKlVkq4A7MF0r3B6
	 GGczxw+83fzAU3ZXOlj3+TAgdC3OkWIdvZ+5hx/4OhARDDU7WhuS9ea9C9SX/4oRdRlbJ
	 DWc7A6uCinDWn67N1TZbYC5pY9gJiEefOCziTMA4ugNPXK1CFUU/kEe8Hkhq3zg5Ly302
	 QX/tVWhwI3qI1vVP9zRNXK92YWCL9LxmbVca0isaWRyloPhKVrA7+ttVnOyilQpd8BCO2
	 ivfxvOPunUz6XB4O5MCVJJMvx22UqH8YGO2A6MbEWJzoe6IenjiVhrLZfg1awIW+zpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442419;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0EgoZk16Zsbo/mmu/NyJZ9/vUQc4egt0ffxOJb14+SU=;
	b=3DUmuHvIaG+WpT9cZcX1qlnM89xenY3O5roLQFesTt/dXajiGkg1F7QUU2A1AOLc9lSj
	 OJTJMEvpUFy8fk3Q3FusZ/HrDBdZracdTy709Uwsc8H2eEQtnDAsZ+vmWEyrK37XiGryp
	 3nfUiQ1hF0y5M/S/rTGBtTTcsfm3BWAdoQk7iHexYkdmu3pv6+qhNO2OhMyItA7Ix19YR
	 gqUDlnX9bISmWp9X0LQo2/5qJ17AEhdttGEqFbIcsJKoLQaKwdZ0FJOG26bE41MnAV2cP
	 BSH+CEt4GwqNeT8T0/27cfqiVL/VWLg0U/pSgiWXuwyxYj4dsWOdbKLIvHSzvetHJtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOUYWsLC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EA05606A31D;
	Wed, 16 Dec 2026 17:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOUYWsLC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84CA11F00936;
	Wed, 16 Dec 2026 17:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442419;
	bh=0EgoZk16Zsbo/mmu/NyJZ9/vUQc4egt0ffxOJb14+SU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GOUYWsLCKYgw1dgppQtI5jgDBQoMG7qI4R8SqeCHp0e9jRKzSI6F6q9kHLN4k3g8o
	 SQ2sSKIJe6HInIkrEHLMU4b2BFDt1Bj9wotPP4XELzivopMMcOKrmzh5a83UeT+Ug9
	 OrkT35irIv0zNSuR6cCKmAPf8QIbspfODoF4OiVU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	Barry Song <baohua@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Zi Yan <ziy@nvidia.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 029/631] mm/huge_memory: use NOFS when allocating while splitting folios
Date: Wed, 16 Dec 2026 15:43:25 +0100
Message-ID: <20261216145254.707999318@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit b4f63023d7cc2cd824f982a6f76ceb462b51fed7 ]

Splitting a file folio might allocate memory for the xarray and call
filemap_release_folio(). If either ends up in direct reclaim or
compaction with __GFP_FS, we can deadlock on the folio lock.

For example, when reclaim evicts the inode through the dcache shrinker
it can wait in truncate_inode_pages_final() for the folio that we hold
locked:

    try_split_folio()
      folio_lock(A)
      split_folio_to_list(A)
        xas_split_alloc()
          try_to_free_pages()
            super_cache_scan()
              prune_dcache_sb()
                iput_final()
                  evict()
                    truncate_inode_pages_final()
                      folio_lock(A)

This example requires that nothing else holds a reference on the inode,
and can be triggered most easily with FUSE, which evicts inodes on the
last reference.

We really must not allocate with __GFP_FS while holding a folio lock. As
Willy explains [1], direct compaction can also trigger deadlocks.

Further, xas_split_alloc() charges the XArray nodes to the memcg, and on
cgroup v1, memcg reclaim waits for file folios under writeback if
__GFP_FS is set. That can deadlock if writeback waits for a folio lock
that we hold, for example with ext4.

Let's fix it by splitting folios in a NOFS scope, so callers don't have
to care. A NOFS scope also covers allocations that filesystems make with
their own gfp flags, for example in filemap_release_folio().

On NFS, splitting folios with pending writes or ongoing writes to
fscache might now fail slightly more often, until these writes have
completed. On netfs, only folios that are being written to fscache are
affected. All fairly irrelevant.

This has medium urgency.

Fixes: 6b24ca4a1a8d ("mm: Use multi-index entries in the page cache")
Fixes: eef88fe45ac9 ("s390/uv: Split large folios in gmap_make_secure()")
Fixes: 789763523fb4 ("xarray: honor XA_FLAGS_ACCOUNT in xas_split_alloc()")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Barry Song <baohua@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Link: https://lore.kernel.org/r/awSgk1VTUsiVQOAT@casper.infradead.org [1]
Link: https://patch.msgid.link/20261124-migrate_reclaim_deadlock-v2-1-03cc147e1e36@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Moved the NOFS scope from __folio_split() to split_huge_page_to_list(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/huge_memory.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index 95862ef79a409..4b5b22f4f3796 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2702,6 +2702,7 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	struct mem_cgroup *memcg, *old_memcg;
 	struct anon_vma *anon_vma = NULL;
 	struct address_space *mapping = NULL;
+	unsigned int nofs_flags;
 	int extra_pins, ret;
 	pgoff_t end;
 	bool is_hzp;
@@ -2718,6 +2719,14 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	if (folio_test_writeback(folio))
 		return -EBUSY;
 
+	/*
+	 * We might allocate memory while holding the folio lock. Direct
+	 * reclaim or compaction could try evicting the inode, isolating and
+	 * locking our folio, or wait for writeback on cgroup v1, to then
+	 * deadlock on folio locks.
+	 */
+	nofs_flags = memalloc_nofs_save();
+
 	/*
 	 * switch to folio's memcg as xarray node allocation can happen and
 	 * needs to charge to it.
@@ -2859,6 +2868,7 @@ int split_huge_page_to_list(struct page *page, struct list_head *list)
 	set_active_memcg(old_memcg);
 	xas_destroy(&xas);
 	count_vm_event(!ret ? THP_SPLIT_PAGE : THP_SPLIT_PAGE_FAILED);
+	memalloc_nofs_restore(nofs_flags);
 	return ret;
 }
 
-- 
2.53.0



