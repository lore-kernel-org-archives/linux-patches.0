Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441141;
	b=gGv+fi0Hob/hiQyP9PBuGucnBDKRV55KvDrWf2EIunT/BJAgdiU4aq+TX+26UpmwkkIh
	 bHEgBCJ04Dvb7c6jK1uMx7l+guDRbER10b+6cZzyR5lMvYqrhgkQcpXYG33RW6OX5X6NL
	 fRc0BTeOXO75Pn99Xe/06ydvLL5VvX8DYfRECUB2YFhN+/joIoCS2Ee6oWrjmWBLLi7tw
	 gQrWbP1lN7RtTcaexEQFG1IL99lpnL6ZTwUNWs8I9O9rKpXnlMrVFSS7X9netFzB/zexC
	 ulxn4rPL8lZAqw8cJLKU3c123nY+oi371m03k+z6m+qhyfYmB1kWraLesejRoBhm7ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441141;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=29zyfWf5vF6JaJSK66UfVa4gT44XCuWKTO/DFWQJRt8=;
	b=MsDlWutwC1thT0QtIGDa+f6yuQYowEPo/O/IeNEVirwpZQfeldIcWwowdB1lid2gY0hr
	 4r08KKXw/b5rGJnBrpt47BDDV6NwkhNmXva7aMexcG27WjxIqWCLfMkvIRuSSsjg3meak
	 zPke3almecHq4sxELhv2twjTw7cQtNIJHrgtJV8+miEkjQCHTPWf+00xRUBbAw8ee3Pdw
	 znUaDQcSBr3gczmfIfx3+Ck+PyLHiLnEjBbe0CGFnhp76uJWMaoB8tJ0aOzHuZLefTc5s
	 i6r+g8/OhJcYMMFdR4tT4ef/m/bM0NaF4nDWqjq87RRDXc3rWk8LOuPXsW8ageS+1aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ITSvZg/H";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE3B606A320;
	Wed, 16 Dec 2026 17:12:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ITSvZg/H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B2D21F00936;
	Wed, 16 Dec 2026 17:12:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441140;
	bh=29zyfWf5vF6JaJSK66UfVa4gT44XCuWKTO/DFWQJRt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ITSvZg/H2yDz4I5/csk5DWMtu5+VqV/MiB6bG0W/CvQD95fTZQBFjDTSEo8ozRO+S
	 QGIYZzi3bHfRcAcK18pMw3xSOf6FSax/PpYwDlZLS2SQSvLQG7ZOVo4/tcFCZM0d3w
	 M9dMtFvo3XHXhxxvmRWKfCSrvmKjsIKxToHG236U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 319/747] mm/mmap: fix VMA iterator range after a failed retry merge in __mmap_region()
Date: Wed, 16 Dec 2026 15:46:29 +0100
Message-ID: <20261216145314.566931923@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>

When ->mmap() changes the VMA flags, __mmap_region() retries the merge.
If that merge fails with -ENOMEM, it falls back to a __GFP_NOFAIL
mas_preallocate() so that the following vma_iter_store() cannot fail.
That preallocation relies on the iterator still describing [addr, end),
since commit 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling
in rare merge failure case") dropped the explicit vma_iter_config()
there.

Since commit 97f295d2d436 ("mm/vma: update VMA iterator state on error
in new VMA merge") in 6.12.119, a failed merge that moved back to the
previous VMA restores the iterator with vma_iter_next_range(). This
leaves the iterator on the range after the previous VMA. That is the
gap, which can extend past end, or, for a MAP_FIXED mapping over
existing VMAs, the first old VMA, which is still in the tree at this
point. Before that commit, the iterator was left on the previous VMA,
which is not [addr, end) either.

The NOFAIL preallocation is then done for the wrong range, and
vma_iter_store() writes the new VMA with a store type computed for that
range. In the MAP_FIXED case, old VMAs that should have been overwritten
stay in the tree after vms_complete_munmap_vmas() frees them. This leads
to a use-after-free of a vm_area_struct (for example in acct_collect()
at exit) and to bad page map reports.

Set the iterator back to the new VMA's range before the NOFAIL
preallocation. This also covers a failed merge that did not move back,
where commit_merge() left the iterator on the merged range.

This needs an allocation failure in the retry merge, so it is hard to
hit outside fault injection, which is how syzkaller found it. On
6.12.121 with KASAN, the reproducer crashes the unpatched kernel and
runs clean with this patch while the injected failure still hits the
retry merge. The mm selftests map_fixed_noreplace, mremap_test,
mremap_dontunmap, mlock2-tests and madv_populate give the same results
before and after.

This is a stable-only fix. The retry merge in __mmap_region() was
reworked upstream after v6.12 and mainline no longer has it there;
__mmap_new_vma() sets the iterator range right before preallocating. So
there is no upstream commit to backport.

Fixes: 3cb721578ad9 ("mm/mmap: fix __mmap_region() error handling in rare merge failure case")
Fixes: 97f295d2d436 ("mm/vma: update VMA iterator state on error in new VMA merge")
Cc: stable@vger.kernel.org # 6.12.y
Signed-off-by: Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/mmap.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/mm/mmap.c b/mm/mmap.c
index 388d0ab2c4907..19f5cfca23f25 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -1515,6 +1515,12 @@ static unsigned long __mmap_region(struct file *file, unsigned long addr,
 			 * ensure the allocation for the store succeeds.
 			 */
 			if (vmg_nomem(&vmg)) {
+				/*
+				 * The failed merge can leave the iterator on
+				 * another range, so point it back at the new
+				 * VMA's range before preallocating.
+				 */
+				vma_iter_config(&vmi, addr, end);
 				mas_preallocate(&vmi.mas, vma,
 						GFP_KERNEL|__GFP_NOFAIL);
 			}
-- 
2.53.0



