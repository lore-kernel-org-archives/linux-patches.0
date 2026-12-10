Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910391;
	b=sfu1hg5wslYvbxo4xchrQ1PFnlygqtONBwCql+oDFi9h9DrXgJy52VtxzeRxvkgknYSL
	 SL6zXo+H0s8YoW0viq63ObbAzg2VeT8O9W00L15HJeDlrJM/VfBZ6gCkO/UvnWce/Xius
	 d2sONgjYxSZ8ERR9SqLI4azoGL4Ne82NLllW5b3/Y/wrkuO0Wd1PWPxIn752F07ihrL53
	 rAPMydeiOkV7PgkciqQTAxw45/hTLI9+HoHViA76fXooun9Y1rBnCZ7MqQ4jIOmHPNr4b
	 RYdQBFFLQDboqlxmdoV3Vzf2w/ZDB/kwUS9lY3KRXVS2ZkeBPcqso8MH1r393956Ibg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910391;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mvgbbavpgzb3tDKUAN3Nw/DCwCrHHNdZW8/eyLmPc88=;
	b=FKMcpoJKc8gdXElH4Og4ZACLYUSpV340FSVhl9WGd8UIT117eo/49oy5UJfVOJvoZ1kQ
	 wY0EVn07iRcIoPducLthxpM93OihagBeR/bDdOO/Qg1Zu9qthhl8TGL/yO7X8ThKrna9i
	 MOEpbp87s/ostrBzDEHn2wapB8spPoqcw4cL6rbyrKnCZ08nxNoa2+83RoB3+tV7oWjAD
	 SLUfDbNqxvQRV2RrivebrWUvTQjaQ9YToz+T2o6k3I2FFtmsLof3Vgi2cIgZhcHaF8tiv
	 r3QTXsZOxxxPCUAY+kczby6CTueofmqdrRhxR26SG7wMwo3rRMHoJaJ1j3FFe3i3Y9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FkTxxYqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C3B0606A325;
	Thu, 10 Dec 2026 13:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FkTxxYqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7E321F0092B;
	Thu, 10 Dec 2026 13:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910391;
	bh=Mvgbbavpgzb3tDKUAN3Nw/DCwCrHHNdZW8/eyLmPc88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FkTxxYqqMmEfj/ns9eLDAertS+Owm6yYTUruWmGoqdD+FnvPg8v84wwYnVH1mP8vk
	 mmh9ocYySmausqhb16gBwh8cnJn99WsU71sYbkQjW1fbv0up+JgICudl7sCswwm9rM
	 yYHRahzgMrr4dpl5B6VqLGyh7wt8V6UD2TN77zV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 096/509] mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
Date: Thu, 10 Dec 2026 14:34:03 +0100
Message-ID: <20261210134025.918467890@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

commit 18d1998802d770b29ec112175e0608f6c4bb0bdb upstream.

After MADV_FREE cleared the dirty flag of an anonymous folio, reclaim will
later free the folio without writing it back if no mappings are dirty.

If our folio is still in the swap cache, the swap entries then point at
swap slots that were never written, exposing stale content of the swap
device. Bad.

madvise_free_pte_range() therefore frees the swap slots first, and skips
the folio if that is impossible. madvise_free_huge_pmd() does not, and a
PMD-mapped THP can be in the swap cache if try_to_unmap() failed during
reclaim, for example due to a racing mlock().

Further, madvise_free_huge_pmd() checks whether the THP is mapped by
other processes before taking the folio lock. Another process that still
has swap entries for the THP can concurrently map it from the swap cache,
and we might end up clearing the dirty flag of a shared folio.

Fix it by factoring out the folio handling of madvise_free_pte_range()
into madvise_free_try_prepare_folio(), and using it for PMD-mapped THPs
as well. Hopefully this prevents further bugs.

For PMD-mapped THPs, this change implies:

1. We free the swap slots of a THP in the swap cache, and skip the THP if
   that is impossible.
2. We check the mapcount under the folio lock.
3. We no longer lock and check THPs that are neither dirty nor in the
   swap cache, just like for PTE-mapped folios.

For PTE-mapped folios, this means:

4. We check the mapcount once before taking the folio lock, to not lock
   folios that are mapped by other processes.

Only compile madvise_free_huge_pmd() with CONFIG_ADVISE_SYSCALLS to keep
!CONFIG_ADVISE_SYSCALLS builds working.

Chris and Sashiko reported the missing swap cache handling for PMD-mapped
THPs, the other issue was found by code inspection.

This has medium urgency.

Fixes: bd4c82c22c36 ("mm, THP, swap: delay splitting THP after swapped out")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/sashiko-outbox-202086@kernel.org/
Acked-by: Michal Hocko <mhocko@suse.com>
Acked-by: Usama Arif <usama.arif@linux.dev>
Link: https://patch.msgid.link/20261119-madv_free_thp-v1-1-a312919e1ee5@kernel.org
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/huge_memory.c |   19 +++++-----------
 mm/internal.h    |    1 
 mm/madvise.c     |   65 ++++++++++++++++++++++++++++---------------------------
 3 files changed, 41 insertions(+), 44 deletions(-)

--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2422,6 +2422,7 @@ out_map:
 	return 0;
 }
 
+#ifdef CONFIG_ADVISE_SYSCALLS
 /*
  * Return true if we do MADV_FREE successfully on entire pmd page.
  * Otherwise, return false.
@@ -2457,20 +2458,12 @@ bool madvise_free_huge_pmd(struct mmu_ga
 		goto out;
 
 	/*
-	 * If other processes are mapping this folio, we couldn't discard
-	 * the folio unless they all do MADV_FREE so let's skip the folio.
-	 */
-	if (folio_maybe_mapped_shared(folio))
-		goto out;
-
-	if (!folio_trylock(folio))
-		goto out;
-
-	/*
 	 * If user want to discard part-pages of THP, split it so MADV_FREE
 	 * will deactivate only them.
 	 */
 	if (next - addr != HPAGE_PMD_SIZE) {
+		if (folio_maybe_mapped_shared(folio) || !folio_trylock(folio))
+			goto out;
 		folio_get(folio);
 		spin_unlock(ptl);
 		split_folio(folio);
@@ -2479,9 +2472,8 @@ bool madvise_free_huge_pmd(struct mmu_ga
 		goto out_unlocked;
 	}
 
-	if (folio_test_dirty(folio))
-		folio_clear_dirty(folio);
-	folio_unlock(folio);
+	if (!madvise_free_try_prepare_folio(folio, 1))
+		goto out;
 
 	if (pmd_young(orig_pmd) || pmd_dirty(orig_pmd)) {
 		pmdp_invalidate(vma, addr, pmd);
@@ -2499,6 +2491,7 @@ out:
 out_unlocked:
 	return ret;
 }
+#endif /* CONFIG_ADVISE_SYSCALLS */
 
 static inline void zap_deposited_table(struct mm_struct *mm, pmd_t *pmd)
 {
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -64,6 +64,7 @@ void lru_add_drain_cpu(int cpu);
 void lru_add_drain_cpu_zone(struct zone *zone);
 void folio_deactivate(struct folio *folio);
 void folio_mark_lazyfree(struct folio *folio);
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 
 /* mm/vmscan.c */
 unsigned long zone_reclaimable_pages(struct zone *zone);
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -660,6 +660,38 @@ static long madvise_pageout(struct madvi
 	return 0;
 }
 
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings)
+{
+	if (!folio_test_swapcache(folio) && !folio_test_dirty(folio))
+		return true;
+
+	if (folio_mapcount(folio) != nr_mappings || !folio_trylock(folio))
+		return false;
+
+	/*
+	 * KSM folios can gain new mappings at any time, so we must
+	 * not clear their dirty flag.
+	 */
+	if (folio_test_ksm(folio))
+		goto unlock;
+
+	/*
+	 * Check under the folio lock that the folio is exclusive: we own all
+	 * mappings, and there are no references from swap entries.
+	 */
+	if (folio_mapcount(folio) != nr_mappings)
+		goto unlock;
+	if (folio_test_swapcache(folio) && !folio_free_swap(folio))
+		goto unlock;
+
+	folio_clear_dirty(folio);
+	folio_unlock(folio);
+	return true;
+unlock:
+	folio_unlock(folio);
+	return false;
+}
+
 static int madvise_free_pte_range(pmd_t *pmd, unsigned long addr,
 				unsigned long end, struct mm_walk *walk)
 
@@ -752,37 +784,8 @@ static int madvise_free_pte_range(pmd_t
 			}
 		}
 
-		if (folio_test_swapcache(folio) || folio_test_dirty(folio)) {
-			if (!folio_trylock(folio))
-				continue;
-			/*
-			 * KSM folios can gain new mappings at any time, so we must
-			 * not clear their dirty flag.
-			 */
-			if (folio_test_ksm(folio)) {
-				folio_unlock(folio);
-				continue;
-			}
-
-			/*
-			 * If we have a large folio at this point, we know it is
-			 * fully mapped so if its mapcount is the same as its
-			 * number of pages, it must be exclusive.
-			 */
-			if (folio_mapcount(folio) != folio_nr_pages(folio)) {
-				folio_unlock(folio);
-				continue;
-			}
-
-			if (folio_test_swapcache(folio) &&
-			    !folio_free_swap(folio)) {
-				folio_unlock(folio);
-				continue;
-			}
-
-			folio_clear_dirty(folio);
-			folio_unlock(folio);
-		}
+		if (!madvise_free_try_prepare_folio(folio, folio_nr_pages(folio)))
+			continue;
 
 		if (pte_young(ptent) || pte_dirty(ptent)) {
 			clear_young_dirty_ptes(vma, addr, pte, nr, cydp_flags);


