Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440288;
	b=wOHcg0ByLfOKyh7MEAhEba8It2ImZXHP5PsGyPgICsCp0REKf2abn3zVWt7xSZmSRcDL
	 iVf1nusTCO6HK/QbO95Shk3Hc9FGGMixsF/kvJaF8WJmq2VhaKJVLvOMyV3BZKi1TSnZ5
	 gaRBZx6m6k+57MTj5d92joflTElUQ+Knft9UPo5w6VRRMqoNoLFI+1j2Z5SEE/JtdCyAJ
	 DpoG5dnzs9fpEwCF7RJvw3+IEwFEngct9jw9SkAoUNaq11ZzwZqDOF4iT1RiiVHd0OOkH
	 E4scWaNyla1K2lmoLwGAJL/Y8vO0+asACTFh2Za1KUgOBnKkRbRN+u1YZn0hKUuNR8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nTqG7sQPuoeR8lMWSmdgFMVpuYWMJxCLTrScnapIYvg=;
	b=ATKQuImZQm0dhhFkuhXxvYBCMwoMpuUhDab/7/JFLHorub8RFvfN0EBWV/jGqr4M+xHi
	 KjGR3G4Krc1hg4YqzdNEN9EgqpZ2drUaBii2Bfoycs9dvpW2eVBDq59XsKhJH/CRl6lpQ
	 hF/ozqyLf97nPhNaU9IVV7PtKdrQKqwUg9BUfviFwt90ZZK2QXw0zrjpC8iynaGOScfly
	 XaeoC7Le7WYdysIpC52q3ci6AjERaP2KKFVxU1Sn40z6sZeFZW8yefQvZfEQ5rjT6Ucak
	 fr7GcHqEwyANRzoH7hH0euwPLgraofJSO0CWcTStUwIoMtjAYXUGJTa9y8u1KMSEwaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qB1iUj3M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7214B606A31D;
	Wed, 16 Dec 2026 16:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qB1iUj3M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859531F01562;
	Wed, 16 Dec 2026 16:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440288;
	bh=nTqG7sQPuoeR8lMWSmdgFMVpuYWMJxCLTrScnapIYvg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qB1iUj3MjnVWZtu7BZRAWcC8Nm3xiBQcMnOdzebSez3B4WRb/gW9/WGZK1t43/NnB
	 k5Km4gVScFEh+6PUceH0OuRAcxNM339IJis7zWyWYtRHvHe6pzC/+kqsHs+Yy6YEFC
	 BaHu11BB+6cTFG82Mpj3l5xDWaVGjmZjLauoOyUM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Alistair Popple <apopple@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 008/747] mm/migrate_device: fix use-after-free of the anon rmap
Date: Wed, 16 Dec 2026 15:41:18 +0100
Message-ID: <20261216145305.743742598@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lorenzo Stoakes (ARM) <ljs@kernel.org>

[ Upstream commit 11990871862e699dd41f16a77cd5bcefe33883db ]

A munmap() of anonymous memory can result in a use-after-free of the
anonymous rmap if a concurrent device memory migration occurs and the
migration runs without the mmap_lock held.

This can occur for a long-term pin of device-coherent memory, or a driver
evicting its device memory by PFN.

Consider:

    eviction                        munmap()
    ========                        ========
    migrate_device_range()
      migrate_device_unmap()
        try_to_migrate()
                                    zap the migration entry
                                    unlink_anon_vmas()
                                      last VMA: free the anon_vma
    migrate_device_finalize()
      remove_migration_ptes()
        /* locks and walks the freed anon_vma */

If munmap() runs before try_to_migrate() instead, the folio is no longer
mapped and gets no migration entry. The walk still runs, and follows the
stale folio->mapping to the freed anon_vma.

Resolve this by pinning the anon rmap of each folio which possesses one in
migrate_device_range(), migrate_device_pfns() and
migrate_device_coherent_folio() before its PTEs are replaced, and
unpinning it once the walk is done.

A folio which is no longer mapped cannot be pinned and has no migration
entries to remove, so skip it rather than migrating it.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: e778406b40db ("mm/migrate_device.c: add migrate_device_range()")
Cc: stable@vger.kernel.org
Reviewed-by: Zi Yan <ziy@nvidia.com>
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-9-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Placed anon_vma pinning at the existing lock sites in migrate_device_range() and migrate_device_coherent_folio() because the PFN-lock helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/migrate.h |  1 +
 mm/migrate_device.c     | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 002e49b2ebd98..311c51e8ce2f7 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -169,6 +169,7 @@ static inline int migrate_misplaced_folio(struct folio *folio,
 #define MIGRATE_PFN_VALID	(1UL << 0)
 #define MIGRATE_PFN_MIGRATE	(1UL << 1)
 #define MIGRATE_PFN_WRITE	(1UL << 3)
+#define MIGRATE_PFN_ANON_RMAP	(1UL << 5)	/* mm internal */
 #define MIGRATE_PFN_SHIFT	6
 
 static inline struct page *migrate_pfn_to_page(unsigned long mpfn)
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index d655f3c0f3e76..ab47aa593a8a3 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -426,6 +426,8 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 
 		folio = page_folio(page);
 		remove_migration_ptes(folio, folio, 0);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(folio));
 
 		src_pfns[i] = 0;
 		folio_unlock(folio);
@@ -850,6 +852,8 @@ void migrate_device_finalize(unsigned long *src_pfns,
 		if (!folio_is_zone_device(dst))
 			folio_add_lru(dst);
 		remove_migration_ptes(src, dst, 0);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(src));
 		folio_unlock(src);
 		folio_put(src);
 
@@ -918,6 +922,16 @@ int migrate_device_range(unsigned long *src_pfns, unsigned long start,
 		}
 
 		src_pfns[i] = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+		/* Keep the anon rmap alive until migration entries are removed. */
+		if (folio_test_anon(folio) && !folio_test_ksm(folio)) {
+			if (!folio_get_anon_vma(folio)) {
+				src_pfns[i] = 0;
+				folio_unlock(folio);
+				folio_put(folio);
+				continue;
+			}
+			src_pfns[i] |= MIGRATE_PFN_ANON_RMAP;
+		}
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
@@ -940,6 +954,14 @@ int migrate_device_coherent_folio(struct folio *folio)
 
 	folio_lock(folio);
 	src_pfn = migrate_pfn(folio_pfn(folio)) | MIGRATE_PFN_MIGRATE;
+	if (folio_test_anon(folio) && !folio_test_ksm(folio)) {
+		if (!folio_get_anon_vma(folio)) {
+			folio_unlock(folio);
+			folio_put(folio);
+			return -EBUSY;
+		}
+		src_pfn |= MIGRATE_PFN_ANON_RMAP;
+	}
 
 	/*
 	 * We don't have a VMA and don't need to walk the page tables to find
-- 
2.53.0



