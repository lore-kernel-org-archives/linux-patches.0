Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444240;
	b=4MTm3A/sv/BEWXSWmjL0CFe+96fBJ4yipun+wvY8/B8rrufVZPenCcZ2Zhg4fUeD5qP/
	 FtBgRDnDbwTqJvmJCTPyY77vsBzc7rm9EkslRAJtelKl6JGjMozxGP7rKBQsGdbRfafS/
	 vPzSEHVT9H1IOlKzZu3X6eNQ+t8GWugnyu1Lam034Rviell5yOCANg4MsdebB6Metq8wg
	 zmxYPRIjZxx6Hq0HZIJlZ1gT8t5SQeuT2xGDHK6MWhj8UcKQ5GhStX4y6V4T+iBp67tdu
	 NpT4FpKHQoAW8Yc/L8Aom4JvB9BZVNO4GWgMWF1pMrcG8Z9Q/AeyRV/qtjn3Pv7Nayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=omz7wsIWFSOjDhWox8cqCYgLAopbvmKm741fqTnCtlQ=;
	b=hWFnVtt50KFMj2SXjKELlwyX66RHM3u3jVa/KraL09ktuhExE0M8d2vtS4SCmHuyvh7s
	 FTxB7enGoLWmN4E5hkOUto174KXEl71VzLzav/RnE0FKhl7DdL2V/33i9AHf3r176l5lY
	 mamtRhw7x4MP7gCnCNBT2teTA8QjAaWabFN93dnynbPlgVNB7hR0WWyede1Pw9HkNJQ+S
	 LKAvF20hea7Pc1dKuSQBYPPMvA6idBINYJk2+jrEygxR777R6wlPFAInfGrJYzHrb7tWi
	 HoYPiuLkhDopOfNOSQc752VnHZW2ss4kZZrxP2xyaNqp7K//u2iJPelr1G0B4fs2Iyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=naSwFkcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AF0E606A326;
	Wed, 16 Dec 2026 18:04:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=naSwFkcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D58C1F01808;
	Wed, 16 Dec 2026 18:03:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444240;
	bh=omz7wsIWFSOjDhWox8cqCYgLAopbvmKm741fqTnCtlQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=naSwFkcLMBFyLAm6m6DApbiyP2OlBsf2NnZ3J4LSY1/loKPhqOQtpDmvwW6HB4w66
	 CcbO/ZleIbLyWAp3WwIEFh0cBgFRllC/e2mI34iYcjwOxwedH+SBx+CRx1ReOX5kK/
	 ipF4oB4TH6HaHQYkKY6Pg54CkuBNNJhitTTdE9Xo=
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
Subject: [PATCH 6.1 012/540] mm/migrate_device: fix use-after-free of the anon rmap
Date: Wed, 16 Dec 2026 15:44:29 +0100
Message-ID: <20261216145246.556739983@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
[ sashal: Inlined the anon rmap pin and unpin helpers in the page-based migration paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/migrate.h |  1 +
 mm/migrate_device.c     | 22 ++++++++++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/include/linux/migrate.h b/include/linux/migrate.h
index 7376074f2e1e3..dc4acf1bb40c7 100644
--- a/include/linux/migrate.h
+++ b/include/linux/migrate.h
@@ -153,6 +153,7 @@ static inline int migrate_misplaced_page(struct page *page,
 #define MIGRATE_PFN_VALID	(1UL << 0)
 #define MIGRATE_PFN_MIGRATE	(1UL << 1)
 #define MIGRATE_PFN_WRITE	(1UL << 3)
+#define MIGRATE_PFN_ANON_RMAP	(1UL << 5)	/* mm internal */
 #define MIGRATE_PFN_SHIFT	6
 
 static inline struct page *migrate_pfn_to_page(unsigned long mpfn)
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index cd7248a2c8c23..37c817399fdff 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -430,6 +430,8 @@ static unsigned long migrate_device_unmap(unsigned long *src_pfns,
 
 		folio = page_folio(page);
 		remove_migration_ptes(folio, folio, false);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(folio));
 
 		src_pfns[i] = 0;
 		folio_unlock(folio);
@@ -861,6 +863,8 @@ void migrate_device_finalize(unsigned long *src_pfns,
 		if (!folio_is_zone_device(dst))
 			folio_add_lru(dst);
 		remove_migration_ptes(src, dst, false);
+		if (src_pfns[i] & MIGRATE_PFN_ANON_RMAP)
+			put_anon_vma(folio_anon_vma(src));
 		folio_unlock(src);
 		folio_put(src);
 
@@ -928,6 +932,16 @@ int migrate_device_range(unsigned long *src_pfns, unsigned long start,
 		}
 
 		src_pfns[i] = migrate_pfn(pfn) | MIGRATE_PFN_MIGRATE;
+		/* Keep the anon_vma alive until remove_migration_ptes(). */
+		if (PageAnon(page) && !PageKsm(page)) {
+			if (!folio_get_anon_vma(page_folio(page))) {
+				unlock_page(page);
+				put_page(page);
+				src_pfns[i] = 0;
+				continue;
+			}
+			src_pfns[i] |= MIGRATE_PFN_ANON_RMAP;
+		}
 	}
 
 	migrate_device_unmap(src_pfns, npages, NULL);
@@ -950,6 +964,14 @@ int migrate_device_coherent_page(struct page *page)
 
 	lock_page(page);
 	src_pfn = migrate_pfn(page_to_pfn(page)) | MIGRATE_PFN_MIGRATE;
+	if (PageAnon(page) && !PageKsm(page)) {
+		if (!folio_get_anon_vma(page_folio(page))) {
+			unlock_page(page);
+			put_page(page);
+			return -EBUSY;
+		}
+		src_pfn |= MIGRATE_PFN_ANON_RMAP;
+	}
 
 	/*
 	 * We don't have a VMA and don't need to walk the page tables to find
-- 
2.53.0



