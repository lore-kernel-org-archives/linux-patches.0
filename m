Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913982;
	b=iq1u2k+71Z5N74xQTw7+ygnMK5rHaPfZw9JyNQiliJmhLQqmr91OhZG2C8S9MZIZDUJI
	 50UIqbpnH2YOOtdVOkqtgGjG0/79t6fyPinVkkTYzcKaXSTR/t+SDFwRo+kBahjJHEKeg
	 rlGM/Qbpt1JgllsG/UOXEdlijCkCjLvo0zT1+zgWMkKW99ew2+KNM4cfEzrjR/8F3Fsgl
	 6DhdzaJ/e9mFF6BpXrbbKWo8XrD5zhdNME2zJiPBt9Zi7nHTjygkS1cAWve4K0+w7r5lY
	 Y83juSehFH72fp2xFo4XZdznDijqXMlJtKXjRaBG7EMMEVFj6oazRt+cRu8knyIlizA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WovBPyKg7qj8B3M0zLuzZbyDsbapZQM7k2v2wbbSObQ=;
	b=KsldG2jWMg/SP3sfHm3+xBqIl9V0P8SUZNChZB0mF8HFii0hW5tLIZZ/fVURLRHakJBm
	 WsSXAThe+78lJV1jYxgUrbbufWlqaut+T7Mb/mYWb17do3uCmcf5S3lxrzebdGZkI8AfS
	 aaBxFsBxG3MvQbj64h3khv2luDF8vB1dgV+oWsWSFKihJvWbEcJaxCmk0EHYEyE7CZOSM
	 dEFIU0RfnDavY8pSUzYh4WK0VJpYPzcUqg4RSNEzKepI5HJfyYGzUcokBBZ7H9wV9QPxR
	 LRruAToJsL2pERkooY3CtbokK27BlqrVATI1lkkQFxG9cZvUZg3GK4dnJl6NHpA1RLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DACyKLpf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8036C606A31A;
	Thu, 10 Dec 2026 14:46:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DACyKLpf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99051F0092B;
	Thu, 10 Dec 2026 14:46:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913982;
	bh=WovBPyKg7qj8B3M0zLuzZbyDsbapZQM7k2v2wbbSObQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DACyKLpfPolu//E9tutIeFUVgvIbgFcLXrQS3tvIFAyXRg8ArZrwqYJ6WeKZukbfk
	 8xmEazjyHVljnLNOcv/u2GFFgXY7eueddiDpBXRL//PF7FrH0ibOEOhJK7F79bSQv1
	 ou2XrQodCSPTR+DDtdrDnmyarmQEbh/j6/Mydf9c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Tal Zussman <tz2294@columbia.edu>,
	Peter Xu <peterx@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 106/592] userfaultfd: clear uffd state in child PTEs if uffd is released during fork
Date: Thu, 10 Dec 2026 14:32:57 +0100
Message-ID: <20261210134035.085696266@linuxfoundation.org>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

[ Upstream commit 111894c595a078d8481db34f3355e8531990668e ]

With UFFD_FEATURE_EVENT_FORK the userfaultfd context is duplicated for the
child process, the child VMAs are registered with the new context, and
uffd protection state from the parent PTEs is copied into the child.

If the parent's userfaultfd is released before the fork event is read,
userfaultfd_release_new() resets the VMA flags but keeps uffd state in the
child PTEs.

This leaves the child's VMAs in an inconsistent state: they are not
registered with userfaultfd but their mappings carry uffd protection
state.

If the child registers the range with userfaultfd again, the stale state
turns into protection the child never asked for.

When a write fault makes such a PTE writable without copying the page, the
uffd bit remains set and page_table_check_pte_flags() warns about it.

Split resolving of the uffd PTE state out of userfaultfd_clear_vma() and
call it from userfaultfd_release_new() before resetting the VMA.

Link: https://lore.kernel.org/20261031-uffd-prot-bits-fork-event-v2-1-c448e57df417@kernel.org
Fixes: f369b07c8614 ("mm/uffd: reset write protection when unregister with wp-mode")
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Tested-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Tal Zussman <tz2294@columbia.edu>
Tested-by: Tal Zussman <tz2294@columbia.edu>
Cc: Peter Xu <peterx@redhat.com>
Cc: <stable@vger.kernel.org>
[ sashal: Replaced the change_protection() based clearing, which also handles RWP, with a userfaultfd_clear_ptes() helper that calls uffd_wp_range() for WP-only VMAs, and the flags use vm_flags instead of new_vma_flags. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/userfaultfd.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index f592f92c74079..f6be2a4134b96 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1918,6 +1918,18 @@ void userfaultfd_reset_ctx(struct vm_area_struct *vma)
 	userfaultfd_set_ctx(vma, NULL, 0);
 }
 
+/*
+ * Clear uffd state from a WP range. Call this before dropping the
+ * registration, as it needs the VMA flags to know what to resolve.
+ */
+static void userfaultfd_clear_ptes(struct vm_area_struct *vma,
+		unsigned long start, unsigned long end)
+{
+	/* Reset ptes for the whole vma range if wr-protected */
+	if (userfaultfd_wp(vma))
+		uffd_wp_range(vma, start, end - start, false);
+}
+
 struct vm_area_struct *userfaultfd_clear_vma(struct vma_iterator *vmi,
 					     struct vm_area_struct *prev,
 					     struct vm_area_struct *vma,
@@ -1934,9 +1946,7 @@ struct vm_area_struct *userfaultfd_clear_vma(struct vma_iterator *vmi,
 	if (start == vma->vm_start && end == vma->vm_end)
 		give_up_on_oom = true;
 
-	/* Reset ptes for the whole vma range if wr-protected */
-	if (userfaultfd_wp(vma))
-		uffd_wp_range(vma, start, end - start, false);
+	userfaultfd_clear_ptes(vma, start, end);
 
 	ret = vma_modify_flags_uffd(vmi, prev, vma, start, end,
 				    vma->vm_flags & ~__VM_UFFD_FLAGS,
@@ -2035,8 +2045,10 @@ void userfaultfd_release_new(struct userfaultfd_ctx *ctx)
 	/* the various vma->vm_userfaultfd_ctx still points to it */
 	mmap_write_lock(mm);
 	for_each_vma(vmi, vma) {
-		if (vma->vm_userfaultfd_ctx.ctx == ctx)
+		if (vma->vm_userfaultfd_ctx.ctx == ctx) {
+			userfaultfd_clear_ptes(vma, vma->vm_start, vma->vm_end);
 			userfaultfd_reset_ctx(vma);
+		}
 	}
 	mmap_write_unlock(mm);
 }
-- 
2.53.0



