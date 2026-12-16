Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442433;
	b=naoqRjnf+ezkOuTmjqXVYnNEI1ogICRzCInA3AwEUEiaYvCBrD86YUgSmacRWnzQBxkh
	 yC/pdn+PRZMokUgv3tfJsijeq3CsJ8noTU+emyA4nKApS97SgKUk32ewX/wz+K8mkmanK
	 sk55hCOnW77YgBuiHTQmTDIm9r60UfeSi5eoUip5ZgDFpR2ariuf9Ksd8Ik5ib2N6MeCf
	 S38U2AR+A4OAgq1vqD6B/ssR4732EX3MrlzePqd8OkUsAzPzWBNVP5TX20Igu/Vyo/Oty
	 mjmrb5OPAWhaKzID3OsYvoGhM2EC3ManSt+LRVfl+p1qmxd7Lk0UELciWtbanPynptA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=0BbtTfeyYniH+A8QYuJNgmOc+SZ9GD+vsLKnkRkfotQ=;
	b=1DgFlwafrzlMpJfhU8nz1zm9QRU65EV94g1iPHsF+cHv/NzZmB1pPEig3dhkqCfbDtGC
	 sn1l7bwhfypUR+NHf6nnZQt3xQ888CBr6sTSZapFZWGTG0uvbo7cGwmKO0pWr+78KyhlH
	 vXVETDQ6lme8CAAbN2r+P19WswMIWiOuY7knEjwJoxLuUVSTT9kGzCiA++e4p1kuMEVnH
	 R0J2JSrtEpBewKGfPgObn9E1kvV+nyXD6ZU20Y9O9CCF/SxHRJmqvCDuKdBKree+PT1pL
	 YqFzKQcz8USpNexayykOuJAqdDlztmw/p7seGYrJwgWVkvmy5YY39lX9UbG1RCjf84g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5Pznm55;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04413606A320;
	Wed, 16 Dec 2026 17:33:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R5Pznm55
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55B7C1F01562;
	Wed, 16 Dec 2026 17:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442432;
	bh=0BbtTfeyYniH+A8QYuJNgmOc+SZ9GD+vsLKnkRkfotQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5Pznm55Dl4yg9Wx7+1FABPsMDtNhLWYSwBWiMgOPMybHOzuMyNOrYPr9R/v+B8wr
	 q7BW0IvxHcd70my8itVqlhKRtMTLw2Wow6wMt2T2p17EGs6gZpmjYRET18OH9gOnqi
	 DFRBtJXw4d6ogZ2sIr3Lm5q7QXzMlGWjP9Y9S++0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 007/631] mm: flush stale TLB entries before installing a CoWed folio
Date: Wed, 16 Dec 2026 15:43:03 +0100
Message-ID: <20261216145254.040375126@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit a643a82e27eeb681cff6f8c1270eb565579d6157 ]

Zapping PTEs in zap_pte_range() defers the TLB flush until after dropping
the PTL for clean page-cache folios.

A concurrent write fault in a MAP_PRIVATE mapping can then CoW the
page-cache folio and install a new anon folio without a prior TLB
flush:

	CPU0				CPU1
	LOAD(ADDR)
	 -> #PF
	    installs R/O PTE -> A
					fuse_open()
					 -> invalidate_inode_pages2()
					    -> zap_pte_range()
					       clears R/O PTE
					       // delayed flush
	// Other CPUs (incl CPU0) still cache ADDR -> A
	STORE(ADDR)
	 -> #PF
	    do_cow_fault()
	    copies A to B, installs R/W PTE -> B
	    // no TLB flush: PTE was none

CPUs with stale TLB entries will still read from the old folio while writes
go to the new folio, until the TLB is flushed.

We really must process pending TLB flushes if we are not faulting the
same folio back in.

Fix it by flushing the TLB before installing an anon (CoW'ed) folio in
set_pte_range() if a TLB flush is pending. Zapping itself stays as fast
as before.

Other faults are not affected: unmap_mapping_*() users only remove
folios from the page-cache after their own TLB flush, so until then, a
refault maps the same folio again. The exception is a concurrent
invalidation that removes the already-unmapped folio from the
page-cache before the zapper flushed the TLB; that is an unlikely corner
case that we'll not handle for now.

Note that we don't care about MADV_DONTNEED followed by a new read
fault, as MADV_DONTNEED only guarantees its semantics once the operation
completed. CoW faults will flush the TLB either way.

For example, imagine that MADV_DONTNEED zaps a page-cache folio and
doesn't flush the TLB (but still holds a reference). If the page-cache
replaces the folio, a new read fault might map the new folio without
flushing the TLB. That's okay, as MADV_DONTNEED did not complete yet.
Same applies to MADV_DONTNEED of CoW'ed folios when re-faulting the
page-cache folio.

Memory reclaim, which removes folios from the page-cache before performing
its own batched TLB flush, will be handled separately.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reported-by: Cenk Yılmaz <cenk@deepfinresearch.com>
Debugged-by: Cenk Yılmaz <cenk@deepfinresearch.com>
Cc: stable@vger.kernel.org
Tested-by: Cenk Yılmaz <cenk@deepfinresearch.com>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261118-file_folio_flush-v1-1-e9e739ed14e0@kernel.org
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Adjusted the context in set_pte_range() to place the upstream lines between the single-page assertion and the three-argument folio_add_new_anon_rmap() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 6a4b6832457e2..3e77e4e867268 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4423,6 +4423,12 @@ void set_pte_range(struct vm_fault *vmf, struct folio *folio,
 	if (write && !(vma->vm_flags & VM_SHARED)) {
 		add_mm_counter(vma->vm_mm, MM_ANONPAGES, nr);
 		VM_BUG_ON_FOLIO(nr != 1, folio);
+		/*
+		 * Concurrent zapping might have dropped the PTL but not flushed
+		 * the TLB yet. Flush before installing a new folio.
+		 */
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_page(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr);
 		folio_add_lru_vma(folio, vma);
 	} else {
-- 
2.53.0



