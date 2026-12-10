Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917808;
	b=QMFA/26DlhzOytljkU1+4aidKZfJeAcnsX57GT1bTmaPH9Xp4DMEKA1nCptNsbwDd1WO
	 G+CF1ZJ+dalgH/Vx/LKmDQj8nR0DDXo2KFiPPJ2+vV5GXbtvyUhpeSC7jMpAJojulT6mn
	 IruaL6yVr4I1UA5OGJITpjSPz4QhP/MRtyD7JOaiJxu+efE5sxUxoskpLfx45xmlpzRh7
	 9oetEK5Q/aHibQ8SQgeDug0ZDhBNnOIjsnRAW7/0di9RkgYbfY9I87Ku1Q2IE3OFzl0ci
	 /vLi4uLzITAYlEDf6Hba2f57277v2M7roP/TmBPBRQlveojWNfXmOa0o4sganx+cvgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917808;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MyzuRuIYBDAA59y5Nm4xNqalwjpadXI8DdQ9WRBER/I=;
	b=dhNrDz7CN8eiIbkIqDRwqg4BPD2MVkpfoh3MXSC98VQjvJBh4qEkZ2XHL3ZPZn9fayFN
	 H3OPIE5HzQostLy+sYM94e+r1AW2ktOK/EeYz0SyNiAYQmKeampHKOPUuwlO4+l0gSj+I
	 Hs+7rMleHT9u5yNAS5FMGOwl7fS13emJwogyEFSo0FgULAhtLTa6JHUdSax/JD7YPWmGQ
	 d0x2m+EsN1iWSrycAN8tn85/c2jaokYljs00iwoDJNvbCyGFDg+g16WyK17awtzKiCL7V
	 dALqQXtaVKpTTCugnneUpOqFGGtl8phvWLNd4D6lpg82TdEQDXlYQNmSdU8hwel8qog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zj3bod84;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62902606A31D;
	Thu, 10 Dec 2026 15:50:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zj3bod84
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B05E11F0092B;
	Thu, 10 Dec 2026 15:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917808;
	bh=MyzuRuIYBDAA59y5Nm4xNqalwjpadXI8DdQ9WRBER/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zj3bod84e6mamqp3Rclquo8NZ8Dr0LCmEVDx2MZgO4Fx31BpNcpGqoU/6ff/jg3G2
	 QLrNrtejjYGV0IYRjD8Qe7xzn2LTnHx2+yRSevxmP12kU709LQqr/Myj8/koF4YYJC
	 zvt78QPwi/q7DpwFMqRCUi4h83e9V9vPheG0q6k8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Lance Yang <lance.yang@linux.dev>,
	Pedro Falcato <pfalcato@suse.de>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 362/443] mm/mmu_gather: flush pending references early before the folio limit
Date: Thu, 10 Dec 2026 14:39:25 +0100
Message-ID: <20261210134029.718208149@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit 317bd7d28b248fd4d4e14614d7c30b17a36ef4d7 ]

When a task zaps mappings (e.g., MADV_DONTNEED), it can drop the PT lock
and defer dropping the folio references. In the meantime, page faults
can refault pagecache folios, creating more references for the same
folios. These deferred references can build up over multiple VMAs.

Let's just request a flush after enqueueing folios whose refcount reached
a certain threshold. Start flushing well before new references are refused,
regardless of the caller's privileges.

When returning "true" from __tlb_remove_folio_pages_size(), PTE zapping
will flush the TLB before dropping the PT lock, but drop the references
afterwards. Refaults can still race with that, but flushing early reduces
the risk of letting others hit the limit.

This is a temporary measure until we have something better.

Reported-by: Chris Mason <mason@kernel.org>
Fixes: 800d8c63b2e9 ("shmem: add huge pages support")
Fixes: 99cb0dbd47a1 ("mm,thp: add read-only THP support for (non-shmem) FS")
Fixes: 793917d997df ("mm/readahead: Add large folio readahead")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Pedro Falcato <pfalcato@suse.de>
Link: https://patch.msgid.link/20261112-refcount_overflow_stable-v4-3-ad3deef0bd23@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Adapted the folio refcount check to run after __tlb_remove_page_size() queues each page. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/asm-generic/tlb.h |  6 +++---
 include/linux/mm.h        |  2 ++
 mm/memory.c               |  4 ++--
 mm/mmu_gather.c           | 10 ++++++----
 4 files changed, 13 insertions(+), 9 deletions(-)

diff --git a/include/asm-generic/tlb.h b/include/asm-generic/tlb.h
index 7fda5a1ff5d3a..ac0c89a6df2c6 100644
--- a/include/asm-generic/tlb.h
+++ b/include/asm-generic/tlb.h
@@ -72,9 +72,9 @@
  *  - tlb_remove_page_size() / __tlb_remove_page_size()
  *
  *    __tlb_remove_page_size() is the basic primitive that queues a page for
- *    freeing. __tlb_remove_page() assumes PAGE_SIZE. Both will return a
- *    boolean indicating if the queue is (now) full and a call to
- *    tlb_flush_mmu() is required.
+ *    freeing. __tlb_remove_page() assumes PAGE_SIZE. Both return true when
+ *    a call to tlb_flush_mmu() is required, either because the queue is
+ *    full or a folio is near its refcount limit.
  *
  *    tlb_remove_page() and tlb_remove_page_size() imply the call to
  *    tlb_flush_mmu() when required and has no return value.
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 279c121ef6b3c..5f8df67cf32be 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -1133,6 +1133,8 @@ static inline bool put_devmap_managed_page(struct page *page)
 #define folio_ref_zero_or_close_to_overflow(folio) \
 	((unsigned int) folio_ref_count(folio) + 127u <= 127u)
 
+#define FOLIO_REF_COUNT_FLUSH_LIMIT	(INT_MAX - (1U << 27))
+
 /**
  * folio_get - Increment the reference count on a folio.
  * @folio: The folio.
diff --git a/mm/memory.c b/mm/memory.c
index ee7faf817fbee..e1d63349fae30 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -1513,8 +1513,8 @@ static unsigned long zap_pte_range(struct mmu_gather *tlb,
 	pte_unmap_unlock(start_pte, ptl);
 
 	/*
-	 * If we forced a TLB flush (either due to running out of
-	 * batch buffers or because we needed to flush dirty TLB
+	 * If we forced a TLB flush (either to release batched
+	 * references or because we needed to flush dirty TLB
 	 * entries before releasing the ptl), free the batched
 	 * memory too. Restart if we didn't do everything.
 	 */
diff --git a/mm/mmu_gather.c b/mm/mmu_gather.c
index a6b55fa23fd68..0e7377ed8d7f1 100644
--- a/mm/mmu_gather.c
+++ b/mm/mmu_gather.c
@@ -89,11 +89,13 @@ bool __tlb_remove_page_size(struct mmu_gather *tlb, struct page *page, int page_
 #endif
 
 	batch = tlb->active;
-	/*
-	 * Add the page and check if we are full. If so
-	 * force a flush.
-	 */
+	/* Add the page before deciding whether we need to flush. */
 	batch->pages[batch->nr++] = page;
+	/* Flush pending references well before the refcount can overflow. */
+	if (unlikely((unsigned int)folio_ref_count(page_folio(page)) >=
+		     FOLIO_REF_COUNT_FLUSH_LIMIT))
+		return true;
+
 	if (batch->nr == batch->max) {
 		if (!tlb_next_batch(tlb))
 			return true;
-- 
2.53.0



