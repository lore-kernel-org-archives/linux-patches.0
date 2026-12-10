Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917819;
	b=W8yWifZPLD+uAYBbFjA1Ff4QvkY/ROt11/1OU5aHwYE5uMxzRlSyxSMObjlCorAwCtQF
	 ufcdPYBDcv+IS93gCson/PPkMQNahyLCCYi+hMddd4Rt9beKAqRVezWvkGf1Z6jFPFNg6
	 c4wr7EfQ6VzIqIgXs7QQUZ9zerD0EVWsfAB6bz8hG/QhYBO7SMQHlpaFfJT8jFlEwsWH8
	 T5Q+MrAlzxAxOeeHmrWmZYMiwNV/gAPKSp44RwuHDCvzg1rLmXKI85YJDbyRvweN1ogVG
	 dahSaL5c9x73fyeck89QmdLQhqn51US/mj+hfS49kA0w3acBVaqyalnBdsE4fNl9mKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917819;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cq4IrPiJ7kHAeWqLhXucRMyqNUIgmA++w7zDnwh09Kg=;
	b=Y7+MXqtzz+AtDN0fu8g9UulDoZDWo2+EGzz03iqBhHUxxsa+WYKE4kwz4p9i+t+JeAS1
	 8KUnl6r4f72fmBosKmlb3b02Fd8MNALdzBKV5AQcxyjUtbAG2V4OQBkUjNmtrDeCSiPkv
	 /W44mbWA+c4RYjEcBtXKq09tzFCHEJFfqCe9mfblihHKEcplfLmIZEJ40Rxp9ql/PSdR0
	 N6NjHFzUZvS4aUvcXDDz42KEVSFuRd8SNMpe4YiDJYd6bIv/91LgnKLo9Lze14q97i7aJ
	 HHJg/XLPKIZTdfwKqAT/GM/EBb5WgczAj15N1TbaqdHA3wJjEqCU0DRN7FmS4sWzbMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lypJwGSL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989C9606A325;
	Thu, 10 Dec 2026 15:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lypJwGSL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC68F1F0092B;
	Thu, 10 Dec 2026 15:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917819;
	bh=Cq4IrPiJ7kHAeWqLhXucRMyqNUIgmA++w7zDnwh09Kg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lypJwGSLj2l/zDRaqCPgpyBQ0XqZvWO4pF2+Oj9Hdk76N+K+F/wp/gndmHzsiYo1d
	 2HSpQ9cAwKIw74/0f/ukSWpAGcaIamLtWYKsiiPsHlBEINY+HNqOp+Hufz8gXz4NLv
	 p3KZyrtCd6I9U7nb0ZaBWXEKUZDNBla71GjjGSuY=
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
Subject: [PATCH 6.1 366/443] userfaultfd: clear uffd state in child PTEs if uffd is released during fork
Date: Thu, 10 Dec 2026 14:39:29 +0100
Message-ID: <20261210134029.823245449@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the userfaultfd_release_new() change to the existing inline fork cleanup in userfaultfd_event_wait_completion(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/userfaultfd.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/userfaultfd.c b/fs/userfaultfd.c
index 3b75d42338846..c99398f68bd1b 100644
--- a/fs/userfaultfd.c
+++ b/fs/userfaultfd.c
@@ -649,6 +649,9 @@ static void userfaultfd_event_wait_completion(struct userfaultfd_ctx *ctx,
 		mmap_write_lock(mm);
 		for_each_vma(vmi, vma) {
 			if (vma->vm_userfaultfd_ctx.ctx == release_new_ctx) {
+				if (userfaultfd_wp(vma))
+					uffd_wp_range(mm, vma, vma->vm_start,
+						      vma->vm_end - vma->vm_start, false);
 				vma->vm_userfaultfd_ctx = NULL_VM_UFFD_CTX;
 				userfaultfd_set_vm_flags(vma,
 							 vma->vm_flags & ~__VM_UFFD_FLAGS);
-- 
2.53.0



