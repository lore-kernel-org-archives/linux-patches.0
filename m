Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382528;
	b=xI/vslUSvyBvvR66Yqf4XNvQuAesYAvJ9ZYT8nEOFoZHKDiIkxDCN2qlXCtiyaXYZiSv
	 qTcz5ZXomgVGgMpuLGnY2/C+FnHccClXyIFDBra0gOJUArlcvRr9h8GuM+WlTJajltc1e
	 +1+Jc/jrRNnSxYCtaAAqp8cmPoAOe0hTzHitN82kg7dmPVLlSR3i8hMp/xoTnioRznEbb
	 2ZoK7R+fZ8/CD2fMAyNzD6Y4jQoioUzfKcGqoHJxni+vrDjMsS2QkulFsa8LrruP+IXLW
	 VEEq9pOEacpnPkhKFjgyeKEmv3qJOYn3MxzXUEBamhEPm0gheUndxejtk7czPKlU6DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382528;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ceemFc/CxacBRux7hBk9bwDaRP/SZ1qLSz56SKsQxAo=;
	b=JiBX1dHS6QigpvvPtXjUzplENQ1OoiioeHP8D9fVpYrXxEjWZq32atYlgEM7xQYODZC7
	 bSc6l1YGQjkOyqfzL8KooFg5kSemLv4edBeRzgknduYBHUnmyq8cZ7zUdqQIFFDgjpLRV
	 JNYOZN82bQM/PZyjsxqiebULL1Vu2+YUmsLoN+vx+/OFFA6l+EbbYt3JgBj5XvC7ifaWA
	 btDdsugP/iH3gp5+LGRzp6/azm/Rm7NYC/ndhIMn9ILKCFEMo4MytjdpMJRbwGrpDmgsN
	 k7oHUTyqHtsczOaqIvAyrjPSpw9KzcePpb3RAtRSp5ALbchfUMHVZFIBtvVfxQk6E6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqC37QKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B63B6606A32C;
	Fri,  4 Dec 2026 11:08:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RqC37QKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB8E11F000CE;
	Fri,  4 Dec 2026 11:08:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382528;
	bh=ceemFc/CxacBRux7hBk9bwDaRP/SZ1qLSz56SKsQxAo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RqC37QKYLPf1YUUI2chs9N7+liWnMNN7Vlz8drJ+vFh4uXva/1GAVaboAYXlgrVQj
	 bRJkfjdFG8mH3+h5hEy0InrGLCCPEDRZ6nfO5ziNubGh4bzKTW/w9UNUBiZzZ7mD0v
	 y6PVWuN7WQzf0EHsd+Sqy7G670PFHad9AKi3XPi0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 6.18 491/703] mm/rmap: fix PTE table overruns during batched unmap
Date: Fri,  4 Dec 2026 19:06:30 +0900
Message-ID: <20261204100640.865131823@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

commit d8bbf585893c7868234b71d7e7f32484ed0d8458 upstream.

With a folded PMD, pmd_addr_end() simply returns the supplied end.
folio_unmap_pte_batch() can therefore walk past the PTE table when
unmapping a large folio.

Folded PMDs are uncommon, but can occur even on arm64, for example
with 64K pages and a 42-bit virtual address space.

Use pte_table_clamped_end() to clamp the range to the PTE table and
VMA boundaries.

Fixes: 354dffd29575 ("mm: support batched unmap for lazyfree large folios during reclamation")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Link: https://patch.msgid.link/20261111-pte_table_clamped_end-v1-2-2dbe339c487a@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/rmap.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/mm/rmap.c
+++ b/mm/rmap.c
@@ -1868,7 +1868,7 @@ static inline unsigned int folio_unmap_p
 		return 1;
 
 	/* We may only batch within a single VMA and a single page table. */
-	end_addr = pmd_addr_end(addr, vma->vm_end);
+	end_addr = pte_table_clamped_end(addr, vma->vm_end);
 	max_nr = (end_addr - addr) >> PAGE_SHIFT;
 
 	/* We only support lazyfree batching for now ... */


