Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910416;
	b=hThCVf0CauNK5LSyCRM+W1XPDvvOgdzb9D5tp6BeAwBaBsO6wRt4T8hvSK+zr2zx3zMN
	 UpGQrpOf4+jEN9f6Z63oZojclb4DZZKNlzva0T/5S3LznNWRh/6p9+TRH1843Z9vKtmio
	 NQcAQYRfxneEZPNJ+zGbV8V9FQT4mA1zKeLyGv8lh/xyjnaFLM23xkvlF1kFk9e5A8c5Y
	 snOxKE641RRzKoU+DMlg+3CBr09r27narZvxiP4oKwJ64LhqmBhTUx5Qi10jpZIqnAX6I
	 KlB5SM2Yh7fYVFDYNTqeUwtovYKU95BN77xjLIVnm9qch9DRNba2k6NtWlcuHfYYuSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1r9lJtAnWXLbks9WW74oW99qiE1p+PjQ30DCPFGk02c=;
	b=s8Vgq4K5ku1VyjROgNXStf77SEWnu7MGQeNOhdBiki+2SxrgbcCgninri0bzwIZ4mV3m
	 afujNrBWTWp71PzIFgmK6rTPB7Ns/w7LlpjOBKvig7xVeU52RoR+V9HZKm4y/b72OHv/v
	 8QczMYGEdwRe5lqp9nHIvGpiICBp3fpfsE1bA6Cw9UQVF1tRBmZr7kIz0C1BIoZwCN62r
	 3iD/fXbRUmPhm+tnQoYm4FFnYtRMTW0b5HzTXvS4BlmPmOafjUrSyxGfOtyfO3xh+2V/m
	 eGElL3ktGbFGV2vlaA13FNKtHrc+qjOlLAOKRrwkk4+5QgbboDxT8qmAMRn/b0cIHoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vNi52qh1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 970FD606A68F;
	Thu, 10 Dec 2026 13:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vNi52qh1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7CFC1F00A07;
	Thu, 10 Dec 2026 13:46:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910416;
	bh=1r9lJtAnWXLbks9WW74oW99qiE1p+PjQ30DCPFGk02c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vNi52qh10Q6FJiGXgxlcA2WRL6DvZyTeaj7tVDfJwKaRVvovp53N7pgcXJMk0ZYAv
	 nZCPOM6gn+JJl+sDLQvVh2gxWQYFYh4IWiPa9JtXIfmPvnaYZiy/ZPW9/6IwRYI2/E
	 5X9RI8BWIQ9/MKt1RRWc34wJcBOA0ucSdm222Zco=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 104/509] mm: flush stale TLB entries before installing a CoWed folio
Date: Thu, 10 Dec 2026 14:34:11 +0100
Message-ID: <20261210134026.132528040@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -5785,6 +5785,12 @@ void set_pte_range(struct vm_fault *vmf,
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


