Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381074;
	b=aYEp76W9kpxJpISHQohHZsPKrvjKIzl4ZjESwdhx6uEUYZZGWhKUiGJ+5no0uHg1o3KF
	 1Hb4mj0/6k7GRYcAF04b0mLcnrjIQ2xo3Ye0CIWKMiw3t64A0zsmXWtnQusRnffRwJRwG
	 nR1QnTIokdYAXLlRr1VZ+giRBaallPRMqVEOGyO82kj4pAvT/O6GN93m2ASibeCLCl9A7
	 Exf1H7u2XxVThqqmL+GkRlXdpP4e50xjLiobWmfZJRQoe48/fX8Lgf4JeDAuZW2ZbCRQH
	 Z3BH8BBV6VziNuPQQo9CzaxdhQG6ObQ7uWwRFmlOtzbF+CFUcFM6AXFhFtbzOvfmw4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ojjBz1J/yhlucq3SQ5Z+OytfgHEBIQCR6l97/pqqXms=;
	b=V9RFxjQD+RxlKsUhWZCh3Xqcf6M1VPvP5QN1UZnFWHAud0JDWuRXCSggQ/aOmrGpbxNY
	 7ocQ9Qxx6WqNYJqJx3uRUiDYBMgkBx2/PefxBCQU7KxjrXGRFkVz7VyvsdqeMcMUkl919
	 mA8OVxErUoZJv9FXuCQkk2tkKicPfPfRn6pSIHOGba/gFSO+DsIxiZmLUiF4xvAXavKVH
	 +FvDzRCNSLGXehHO60XUeJJk8hWScOGp9zvFLaa0iNurVfDhdSHJlCNXfHh9WHRzdP4ap
	 LH0h4MVrRJwIM6vV/kLXURXVQG9u/69MGraFF/oJaE53rVXuWG8OSbF/kMdWHi9Ir9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nfpH+tw0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9777B606A322;
	Fri,  4 Dec 2026 10:44:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nfpH+tw0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C273E1F000CE;
	Fri,  4 Dec 2026 10:44:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381074;
	bh=ojjBz1J/yhlucq3SQ5Z+OytfgHEBIQCR6l97/pqqXms=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nfpH+tw0zv0PyLuuphPZOFH57P5RJM7Cduk/ewpxc/VNCLM+SvokyHPxaC887vqBS
	 DhWDaX5+S4yOHoycnDAHmDM66A0uk+Mn+VkRWsM53qp9phc9uNmYEQ4OUWeszLCKW4
	 JvHaPfpMCdEk3YJIBFYAEOvp5NHbKi+6fwr8i7Yc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 547/742] mm/rmap: fix PTE table overruns during batched reference checks
Date: Fri,  4 Dec 2026 19:06:51 +0900
Message-ID: <20261204100649.690136717@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

commit 2d9b9352ef885837f246225e9b814a05e9ed2a4a upstream.

With a folded PMD, pmd_addr_end() simply returns the supplied end.
folio_referenced_one() can therefore walk past the PTE table when
checking references to a large folio.

Folded PMDs are uncommon, but can occur even on arm64, for example
with 64K pages and a 42-bit virtual address space.

Use pte_table_clamped_end() to clamp the range to the PTE table and
VMA boundaries.

Fixes: 52e054f71840 ("mm: rmap: support batched checks of the references for large folios")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Link: https://patch.msgid.link/20261111-pte_table_clamped_end-v1-3-2dbe339c487a@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/rmap.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -975,7 +975,7 @@ static bool folio_referenced_one(struct
 			pteval = ptep_get(pvmw.pte);
 
 		if (pvmw.pte && pte_present(pteval) && folio_test_large(folio)) {
-			const unsigned long end_addr = pmd_addr_end(address, vma->vm_end);
+			const unsigned long end_addr = pte_table_clamped_end(address, vma->vm_end);
 			const unsigned int max_nr = (end_addr - address) >> PAGE_SHIFT;
 
 			nr = folio_pte_batch(folio, pvmw.pte, pteval, max_nr);


