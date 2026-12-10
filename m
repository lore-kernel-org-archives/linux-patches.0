Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914029;
	b=gS4x96Xs1DlqtIBfbSVdyX4tolgAa9OiEPpz2pB7L1eTYTnWK33Iupi8aPz+LDUIZ4Cq
	 VfR0kzXxJ+YMgH9UddC4ajKrMsfUSh2+zNt6+ktccLDYY33Ng/ZWfmJA0+GD9SSZBL8nI
	 b2dYngGe/7vI9VUClm67G77CsTCWsuAxBz9IQB+cfGfLBsB6C7M8ylGirDw9Ha0uwTfMe
	 c9Po6pABMSAMdLz8GKQeZmNqbLSdJfFKxo2/n65Xn9c4T4BFaP1StKOS7SdIwvUDSSRFG
	 GS8MdzcN88clV0Tg/CsOT2fv5BXTL6JSPE09gwKbB3de4ZcxZ8Pe4NQnraS8PxxG51A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oJkIuDBjrJADbn36nm+tBuPaOvvD90ozlZ/yVGgTo/M=;
	b=oqMTUU7nz29vMdyFT/G+Sg/7KhKpyGZaocE9lvJGs7mn8EfGWUXvLNKooIcTtq7V9sCk
	 kGtzBynTZWyHpz+Hz4wlBY+TMAUHKvMYVVfZ8E5LKVtcGz1KUYYS3Ml/kCm93uRFKPVYX
	 FOYT8Cb/6V+1aArhIa6fLnemUHRXnCcXPQptfd7krIC9z6h0HSIMT6OiPQkgV3bo5vD7t
	 KILa8nuq1UvNF31c7DPw4YnRxPZxy/A14xtr5v955fPAgfTUofV921euU+Za5s3XWZGy6
	 Q4iACS/ohfIewLm0M1p5RygvBAY9VBQ17XvU0idZk7DHrShbqVA8MjLh2gX+JNi+0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZ82xiMi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6853B606A31D;
	Thu, 10 Dec 2026 14:47:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZ82xiMi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 851B21F0092B;
	Thu, 10 Dec 2026 14:47:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914029;
	bh=oJkIuDBjrJADbn36nm+tBuPaOvvD90ozlZ/yVGgTo/M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZ82xiMi84E6Z4wcsjs5YOEHeWA8LIZugtGgPNR0MbajvKD2OKSeN7B4Lk/b1ccQ9
	 7AkKLntAHVSRhZ+a4b2fkdyPAoqoqGKLpUXxVYzWlxcrRM0O4hzYSYUwp2rKBvxA0g
	 DA/bRUrndkKNi30C2VRdtuBECs8ilhBsVQJuQ+Xs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Andrea Arcangeli <aarcange@redhat.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 122/592] userfaultfd: clear the inherited uffd bit in move_swap_pte()
Date: Thu, 10 Dec 2026 14:33:13 +0100
Message-ID: <20261210134035.526532849@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>

[ Upstream commit 50abb4245e1ecdd679aef504543bdbc055dc9247 ]

UFFDIO_MOVE on a swapped-out page installs the source PTE at the
destination unchanged, so a uffd bit set on a write-protected or
RWP-protected source lands in a destination VMA that was never
registered for either.  Nothing clears it there, and userspace sees:

 - /proc/<pid>/pagemap reports the page as uffd-tracked (bit 57), both
   while it is swapped out and after it is faulted back in.
 - MADV_COLLAPSE fails with EINVAL on a range containing it, because the
   collapse scan bails on a swap entry with the uffd bit set.
 - With CONFIG_PAGE_TABLE_CHECK, faulting the page in warns.
   do_swap_page() carries the bit into the present PTE and, since the
   destination isn't WP-registered, also makes it writable:

   WARNING: mm/page_table_check.c:202 at __page_table_check_ptes_set+0x185/0x1e0
   Call Trace:
    set_ptes+0x67/0xc0
    do_swap_page+0x990/0xfe0
    __handle_mm_fault+0x7d0/0xeb0
    handle_mm_fault+0x9c/0x250
    do_user_addr_fault+0x207/0x650
    exc_page_fault+0x65/0x150
    asm_exc_page_fault+0x26/0x30

Reaching it takes UFFDIO_MOVE out of a WP- or RWP-protected area into
one that isn't, on a page that is swapped out at the time.  It hasn't
been seen in practice.

A resident page doesn't carry the bit, because move_present_ptes() builds
the destination PTE from dst_vma->vm_page_prot.  Clear it on the moved
swap entry as well, then re-arm it if the destination is RWP-registered.

The WP case has been there since v6.8, where UFFDIO_MOVE was added.

Link: https://lore.kernel.org/20261003103030.63380-1-donggeunyoo.kernel@gmail.com
Link: https://lore.kernel.org/20261003103030.63380-2-donggeunyoo.kernel@gmail.com
Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Signed-off-by: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Assisted-by: LLM
Cc: Peter Xu <peterx@redhat.com>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Andrea Arcangeli <aarcange@redhat.com>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Shuah Khan <shuah@kernel.org>
Cc: Kiryl Shutsemau <kas@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/userfaultfd.c |    1 +
 1 file changed, 1 insertion(+)

[ sashal: Replaced pte_swp_clear_uffd() with the older pte_swp_clear_uffd_wp() and added the line after the existing CONFIG_MEM_SOFT_DIRTY block, since the RWP re-arm code and pgtable_supports_soft_dirty() are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index a5e876e0cfc67..ddb32c322174c 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1139,6 +1139,7 @@ static int move_swap_pte(struct mm_struct *mm, struct vm_area_struct *dst_vma,
 #ifdef CONFIG_MEM_SOFT_DIRTY
 	orig_src_pte = pte_swp_mksoft_dirty(orig_src_pte);
 #endif
+	orig_src_pte = pte_swp_clear_uffd_wp(orig_src_pte);
 	set_pte_at(mm, dst_addr, dst_pte, orig_src_pte);
 	double_pt_unlock(dst_ptl, src_ptl);
 
-- 
2.53.0



