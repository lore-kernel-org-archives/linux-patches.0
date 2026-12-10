Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914141;
	b=TKT2U3qSi1xQekEIDlK6PCqv4xUk1Zn0WUAEjSQ9KmtVL6bnhgs9u+3KfkqBKNYMs8uh
	 NT5zF+rmOU5GS20vH/o8pQ4AUoI0TWx/ZoX6gOSuBTTJZT/7NN96gPRvo8h713Rdw53ba
	 U6z6Id9OQTo62/5NULGK5MApf6GPlE4lFdfwMkOcgw72D+oEf+BCT1tvk3UkPIrugDvO3
	 IbRWfflW5udOHL6YMWb+6EWJ1CIeUTAoYqgtEYH3qMV+iEGdLxzxIEtpdxeg7p+1pIB0g
	 rhmyLjzari5D6MSTo51IqHLZFH8uhrXebT7k+7zjG+x2sHEM0CMCQmtK7cWMTC1yXqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=85bFH0nwd2Re+5c+/8VfrQ106bfl4d+zAjgyAcu/WRc=;
	b=uRqlX9+I0nGa+LmjQirAyIGyJmXFu3Y6dIN3feG24cEmiV0Owxxt8IKDhcg+zDhDCsoI
	 NNskPIoScfbj3RyzBIQRLJ+eEg+AnyV8omLXuy2e9kxao6+6pf01g4cwkkEqz0eEbbz29
	 aM47yZ4I6UASheewPDeDNy/RKbnHIH6golR+g4qinHX7vcR62i1YmluvK7oLjtsZ649XQ
	 U4G49ev63iabr154z4rB+G1J4aDv4M3l4kIbKrNQSvR3Deu02t7LnvuNndUEA+eERp0fO
	 0qpRRTZZws1I9wMVMJ6i7dsMPdBjqVoIYWQE1KQV+rSu2A32X/eC7Smgo5PXTReRKmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GfYGWljI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF1F606A31A;
	Thu, 10 Dec 2026 14:49:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GfYGWljI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 995DB1F0092B;
	Thu, 10 Dec 2026 14:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914141;
	bh=85bFH0nwd2Re+5c+/8VfrQ106bfl4d+zAjgyAcu/WRc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GfYGWljI7kQcjZZYuaFxZDWSRm3YJbwlJGvFQccLotF++sU4uFfXVgJksjVnx34lO
	 Em9MK0f28PBCVRS+5X4JTXKWyxhHTkTQQV8kRfaBQ6zklVRkoAnhlxUBQMriwZIuzz
	 lrpOsR6MAf95R+GC+pXbHUjOBi4LBqxJqPTzRwJ8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.12 162/592] mm: flush stale TLB entries before installing a CoWed folio
Date: Thu, 10 Dec 2026 14:33:53 +0100
Message-ID: <20261210134036.585596193@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: David Hildenbrand (Arm) <david@kernel.org>

commit a643a82e27eeb681cff6f8c1270eb565579d6157 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/memory.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5095,6 +5095,12 @@ void set_pte_range(struct vm_fault *vmf,
 	/* copy-on-write page */
 	if (write && !(vma->vm_flags & VM_SHARED)) {
 		VM_BUG_ON_FOLIO(nr != 1, folio);
+		/*
+		 * Concurrent zapping might have dropped the PTL but not flushed
+		 * the TLB yet. Flush before installing a new folio.
+		 */
+		if (mm_tlb_flush_pending(vma->vm_mm))
+			flush_tlb_page(vma, addr);
 		folio_add_new_anon_rmap(folio, vma, addr, RMAP_EXCLUSIVE);
 		folio_add_lru_vma(folio, vma);
 	} else {


