Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915600;
	b=Ju9JdFaewXVlw/5YE7JrNtiliLmCMlsHy2lI6GOJKIFax/Rvr7rHrwzO9j2UXlC2DBGI
	 tlJ6f2zqr8X0eoE7xWmtzM9Yw65ZnJS6+WPQ7P1A4G5JZp+swO3IMFQWjj0DuxvgVw0Yd
	 6xK7uwfZMA0VGxV08nIvfwgh+MoV9xXsY1Y/jDVpOmCDPk+YaSWcuidl1F92QAvI02UWd
	 6m6oOXv/jwcKt17iF5sv2nNjUYhAMQq2CZx2Yd/+BnX9KEmL+Rj1aXZViBSQZHYSvHut1
	 uaH+0QFzkrCqqwUbHGuHsly3T1SkLdEqAzvCAvfDrLEtqadi0TdwpBxQMZF5xxfekFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915600;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y7iLbZfqT869Hn49AfSFCuk5RfH28HeBsYastc6mXwQ=;
	b=RlhWE/3OEILW2+/49s2vwFPSh2weca67L/NX+Zc9QCx4OjoG+lzLt61nIui/QmceAcRG
	 QQ7C2Cl04P3NdFRvm0/6uiEETCLzxQKBcqhud8TxJA3FmG2bgwAQ1N4FuqdKBmr63a1b4
	 vW6ktIVKkj/pwe8mgdHhcgyC2G/QgFY1uGjLURQFhS/z/olPBM/vdaSFhPjeqWf+dKe5f
	 RUKN+vZmjiW78CEcaZ/rVygT0WMhM5adFBtA/r1baiWj2CA0RI4ynmID8rS65Gy+g5oR/
	 HpZJ7j2LzXPlU/cO4CQiV4AmCXCWKYWjJiOS+amHUBXvrtIJIJFW36wReI0Uq1CC0gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujp4osHV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB0F606A31D;
	Thu, 10 Dec 2026 15:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ujp4osHV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024FA1F00936;
	Thu, 10 Dec 2026 15:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915600;
	bh=Y7iLbZfqT869Hn49AfSFCuk5RfH28HeBsYastc6mXwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ujp4osHVn8UoxfEDFRactAxBtwusW1MVlL+K+E9vkunTt7g5X6CjpQQIdH8afZ4lt
	 6bPCNbOYTPq0Afq1XlBTl+OENGbNpTQP1xGhNwtVJDfTSlLENG43ZE9AWebCj+4Z+p
	 3K9JA6DmyUMM+ttFwWLIvseZjg8HPVygx/q8FT7M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Umang Pokhriyal <umangpokhriyall@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Peter Xu <peterx@redhat.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 090/502] userfaultfd: validate the whole range before changing write protection
Date: Thu, 10 Dec 2026 14:33:58 +0100
Message-ID: <20261210134025.584776187@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Umang Pokhriyal <umangpokhriyall@gmail.com>

[ Upstream commit 28ae0385b638f095109d282b927ac1a51f75c530 ]

mwriteprotect_range() checks each VMA as it walks the range.  When a later
VMA is not registered for write protection, or is a hugetlb VMA the range
is not aligned to, the call fails after the earlier VMAs were already
changed.  When unprotecting, userfaultfd_writeprotect() then skips
wake_userfault(), so threads blocked on those pages are not woken although
the pages are writable again.

An unprivileged process can trigger this with a range that spans an
unregistered VMA.  It hasn't been seen in practice; it was found while
reviewing the userfaultfd range ioctls with an LLM.

Validate the whole range first, as mrwprotect_range() already does.

Link: https://lore.kernel.org/20261104093457.152245-1-umangpokhriyall@gmail.com
Fixes: a1b92a3f1498 ("mm/userfaultfd: support WP on multiple VMAs")
Signed-off-by: Umang Pokhriyal <umangpokhriyall@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Peter Xu <peterx@redhat.com>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: <stable@vger.kernel.org>
[ sashal: the added and removed lines are upstream's; only the context differs: this tree has is_vm_hugetlb_page() for the hugetlb check and the mmap_changing pointer check of the older mwriteprotect_range() signature. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 99438f0950e3c..0a5c1dc97f62a 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -862,21 +862,26 @@ int mwriteprotect_range(struct mm_struct *dst_mm, unsigned long start,
 	if (mmap_changing && atomic_read(mmap_changing))
 		goto out_unlock;
 
+	/*
+	 * Validate every spanned VMA before changing any of them, so an
+	 * invalid range is rejected without changing part of it.
+	 */
 	err = -ENOENT;
 	for_each_vma_range(vmi, dst_vma, end) {
-
-		if (!userfaultfd_wp(dst_vma)) {
-			err = -ENOENT;
-			break;
-		}
+		if (!userfaultfd_wp(dst_vma))
+			goto out_unlock;
 
 		if (is_vm_hugetlb_page(dst_vma)) {
-			err = -EINVAL;
 			page_mask = vma_kernel_pagesize(dst_vma) - 1;
-			if ((start & page_mask) || (len & page_mask))
-				break;
+			if ((start & page_mask) || (len & page_mask)) {
+				err = -EINVAL;
+				goto out_unlock;
+			}
 		}
+	}
 
+	vma_iter_set(&vmi, start);
+	for_each_vma_range(vmi, dst_vma, end) {
 		_start = max(dst_vma->vm_start, start);
 		_end = min(dst_vma->vm_end, end);
 
-- 
2.53.0



