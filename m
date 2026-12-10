Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913985;
	b=auOAjHe9R2x0jJYcyJxbc4AKyobvLa9HIF+sgWuF+pvyzbNA+ymaJaNLtd/3768dMVbW
	 s7RVsGtVMOwtnL6VBx5jrbPG8yNBrnpjHhy4UayimcPwbX3COGUqVRpK/eIBn0orIMEM/
	 NgMfhaSrcSLRSpoEbpIc/dtCzGQCGbTXEGutbIZlg7/NUGPUlWi7TB66ldBwiOfycE+4i
	 ZNrDshIG+pIqPDfkLkTBi0zMWp6UFJ5ukJIlF178ik0rc+OuoLBkWRq5oc/ayKpAcNdQr
	 AEelyozyL9+ccM5611N7yR/0AoLMKb1r7myjM6HQRbTJX63heTepkFHd4MTTsSjKkkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0DLBwxKUfxqzLI3jLOTLlwrDXTmfwy2HRpPzkfPEcAk=;
	b=rDR23S0JVfKBPXyp/SOq88IgVyDO518w2T0qq3OCbMsfVQWdPM8r/C2UIPapgq/q6rfu
	 qGv4pg79uqI9TwMTWH2fZrNMPHdPar7fnZGN9skERamVlB1dTWpEbzVvrZgscY2nHPVBN
	 7heyuRJBPqRvIdaZswSSPnUWhoVeBOFDRkYXHY5Dr6yb6TnDPWZxIL99QZI3cZe8umOrm
	 T3SChDyejy/a0/JQXa7Fd61HV1Z5j+ca4ghhjZlVeua0DTSyjxIJl/Stwy9vahyXPVFMs
	 Ydq2Vz6pAAsF3Awf3ND3rLVMkUvrEg06uTPT9PjkHkgIvlbkIkvBnCY2QbJcnFsT8Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nhO0BBB2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EE03606A31A;
	Thu, 10 Dec 2026 14:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nhO0BBB2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764051F0092B;
	Thu, 10 Dec 2026 14:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913985;
	bh=0DLBwxKUfxqzLI3jLOTLlwrDXTmfwy2HRpPzkfPEcAk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nhO0BBB2k8l42vfUsTTGiDlqRN51j9x2Y9vV/5lGpbW2i4/FzcUzpNBWwK9TI8q5A
	 18LbTviarWGre2G9gcYXHkNbRMEXRg0aIltB3DQ5q5zFzjrv5Pt31iXVy1JyeJ2V+1
	 EMXWNdKGH40KowPPeD5l+ivEnmCUjn1A2rkl29aw=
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
Subject: [PATCH 6.12 107/592] userfaultfd: validate the whole range before changing write protection
Date: Thu, 10 Dec 2026 14:32:58 +0100
Message-ID: <20261210134035.112093402@linuxfoundation.org>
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
[ sashal: adapted the hugetlb VMA check to use is_vm_hugetlb_page() instead of vma_is_hugetlb(), and adjusted hunk context for mwriteprotect_range() not being static. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index f6be2a4134b96..a5e876e0cfc67 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -965,21 +965,26 @@ int mwriteprotect_range(struct userfaultfd_ctx *ctx, unsigned long start,
 	if (atomic_read(&ctx->mmap_changing))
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



