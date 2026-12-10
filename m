Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913450;
	b=KNW8b/HPpP2PXR5d+kpdajfmZs4y6/Ct1BzZMnBzIHsqB305xnawBFXwiQ5EbA3uiJmG
	 +BwE4FwjX7E49jjaUXxa5U9NkhWjv40/431CJjn9P15EYsmZWdy5JHPOH6a4wCVl16SQd
	 H8OIgFaD3r8fffQXXev7qoBNWLFwa8TYynFtWxnxqEbGLIGz0iEXq97NHnRvpYHhz5q5n
	 AoSHS7dJwr25ztEc1PpvqOT9L3aHvJnTHVXNJiTWGpHs0/1rcMWO4dHprmzEhDiUzfS7g
	 MkzZ06agDMW3dPWvMsPErskrUS6f/wWoPJPzjQ0mORN+lX5FTru2Vve0DkgAeOmT1FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b7C6jb4yj5hnEqnVfmcB9Ekw8aLZI4iCbSPxUnHUAek=;
	b=uRv4RfDub4VTy4gXnoiGZKbRo6DnibBfXu6yufhtzApis6oozpvmvPbnOqH7P9/i0vel
	 Oipy1smBVvM9lsNQSOY/LJq98kvGQj1Zz+gHpCIzXNqh0n91DRZXr9S+9RbGugynqmr9t
	 qYt2TWhddYULm2uh7JiDvCUHNyOoJXUV/O8SbtTlMbf3UysrV3a8FG5YsNGHOjf9TSZEY
	 Nc4JxsibOQJcff4hqg1jTOZXE91oNw63WgGB+pbb3xWqjHGSrPp/Tc06Pm1MHH9o5fEtq
	 tO+vlBDI87/gAmCgsD2h8Y7kaonbp2CP/7oJzMAFD7g/rvGkAMfo7hFt+PUkDHyY/3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UBEfkLis;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B089606A31A;
	Thu, 10 Dec 2026 14:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UBEfkLis
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1C21F00A04;
	Thu, 10 Dec 2026 14:37:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913450;
	bh=b7C6jb4yj5hnEqnVfmcB9Ekw8aLZI4iCbSPxUnHUAek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UBEfkLisLEPmSP9rNjzu4iT9aGOK2g6OHWCqjFmh+qqE+ljJ8ZRxQFOd2RnXy6HTQ
	 ICWf4UeowKO+uu921pGs0d0psbGJmBB3hP1AatWUgF+mAwBKKxihiVuOQl3axWvxmf
	 0TGddLwu9dSCqWwt1BVUT+LJ6xRX8ARsT4P8mE/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Usama Arif <usama.arif@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 501/588] mm/madvise: fix MADV_FREE handling for PMD-mapped THPs
Date: Thu, 10 Dec 2026 14:39:33 +0100
Message-ID: <20261210134044.688022652@linuxfoundation.org>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

[ Upstream commit 18d1998802d770b29ec112175e0608f6c4bb0bdb ]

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
[ sashal: Placed the helper prototype beside existing folio declarations because folio_mark_lazyfree() is declared in a different header. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/huge_memory.c |   19 +++++-----------
 mm/internal.h    |    1 
 mm/madvise.c     |   65 ++++++++++++++++++++++++++++---------------------------
 3 files changed, 41 insertions(+), 44 deletions(-)

--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -2236,6 +2236,7 @@ out_map:
 	return 0;
 }
 
+#ifdef CONFIG_ADVISE_SYSCALLS
 /*
  * Return true if we do MADV_FREE successfully on entire pmd page.
  * Otherwise, return false.
@@ -2267,20 +2268,12 @@ bool madvise_free_huge_pmd(struct mmu_ga
 
 	folio = pmd_folio(orig_pmd);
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
@@ -2289,9 +2282,8 @@ bool madvise_free_huge_pmd(struct mmu_ga
 		goto out_unlocked;
 	}
 
-	if (folio_test_dirty(folio))
-		folio_clear_dirty(folio);
-	folio_unlock(folio);
+	if (!madvise_free_try_prepare_folio(folio, 1))
+		goto out;
 
 	if (pmd_young(orig_pmd) || pmd_dirty(orig_pmd)) {
 		pmdp_invalidate(vma, addr, pmd);
@@ -2309,6 +2301,7 @@ out:
 out_unlocked:
 	return ret;
 }
+#endif /* CONFIG_ADVISE_SYSCALLS */
 
 static inline void zap_deposited_table(struct mm_struct *mm, pmd_t *pmd)
 {
--- a/mm/internal.h
+++ b/mm/internal.h
@@ -442,6 +442,7 @@ void folio_rotate_reclaimable(struct fol
 bool __folio_end_writeback(struct folio *folio);
 void deactivate_file_folio(struct folio *folio);
 void folio_activate(struct folio *folio);
+bool madvise_free_try_prepare_folio(struct folio *folio, int nr_mappings);
 
 void free_pgtables(struct mmu_gather *tlb, struct ma_state *mas,
 		   struct vm_area_struct *start_vma, unsigned long floor,
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -659,6 +659,38 @@ static long madvise_pageout(struct madvi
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


