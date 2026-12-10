Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911800;
	b=ptdcgXcQVs5nrsCFJOxockByI4WGLoGaV4UpFj4xfl/hh72kTmNNo/3ksWSLNsO9nIwT
	 p5CRI5kiaFE2tE6Sd3XqdsXJWL2y2iRE2avPWzv5SBV4yE/rheo4w2dG32EyTfmj5deg4
	 NKEZfrbydEV/kSevn09EQGzBcT4UXtHruyVY0ycyXcBbFj42u5KnQSQPlI719Xud5DehS
	 xIIDHrDVQ1xhZXk4vH0eWnGxLO/fjUJK4Gs7DyyU5t0Lv0e2LvIY7RXTgI3XoKu0AAa0j
	 9ZktwE20PAHm1FCUkUO5p4h9nLCMZIv3eBNE1fGcuwk9dTMO6dzDkLVRGuRQcf1JSYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911800;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i6cekXelCw8QDd0zMSzl+ommIJMEGtU9gYA4WlzvczY=;
	b=pl1Xk0A+WdkgTWRzl41DHn7E3f6Z2aXhQr7rLLjZjmTRssBoB7SAb87fxXqzU3B3ohep
	 pAO2KCLqHTs52t07/rniXY44WnwrWLTJ/wKh+QDJhKC6BFBOS9bgP6dedMr6MsB94VOPi
	 E7zpUTRSO59FplOGJtslxtDWkS4kmoPRDvqAKFYB8J5OmX0JrMdwVssRQagjfOG9JMCfT
	 IDpMc+jCS4o+lCZwZrECEw+V88WSVnJxu+ETfXfELuLnrQ8UE5vCdD59n8MHPsZU9R8oE
	 BwdVloVkSEE5fdh4Cv9ez4vWQ75hksSLlHn8jRkpTL6R1RUZI2JbRZZ9ziM3LHchTsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=feN38+o2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6ED606A31A;
	Thu, 10 Dec 2026 14:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=feN38+o2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 309551F0092B;
	Thu, 10 Dec 2026 14:09:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911799;
	bh=i6cekXelCw8QDd0zMSzl+ommIJMEGtU9gYA4WlzvczY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=feN38+o2vVzb4BGz2HDpEkALtxk2CZf+gwd39GQzCDtOjnNZKcyu/4CH6yV8n0D3F
	 2fRpEe7hWsM5hKiEE8ZWq3xMH94NOZ2aUc7biBwk4f3jG2Hu4xQRyBsL9LG6muW62O
	 UF4D0+PRlt5kPiuXatcp/K8Vobp+RV/nHAE4yjrs=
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
Subject: [PATCH 6.18 060/588] userfaultfd: clear the inherited uffd bit in move_swap_pte()
Date: Thu, 10 Dec 2026 14:32:12 +0100
Message-ID: <20261210134033.579419934@linuxfoundation.org>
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
index 3e84c6fc3ec5a..989e814c818da 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1189,6 +1189,7 @@ static int move_swap_pte(struct mm_struct *mm, struct vm_area_struct *dst_vma,
 #ifdef CONFIG_MEM_SOFT_DIRTY
 	orig_src_pte = pte_swp_mksoft_dirty(orig_src_pte);
 #endif
+	orig_src_pte = pte_swp_clear_uffd_wp(orig_src_pte);
 	set_pte_at(mm, dst_addr, dst_pte, orig_src_pte);
 	double_pt_unlock(dst_ptl, src_ptl);
 
-- 
2.53.0



