Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873978;
	b=vYff9Dpp9lU1k2+IXreP0ub+DG9xprG07wLp1NvGwNL7Gm4AABST0nsgpnrL5+UrQDrd
	 zK6mcCRhMxPqfbr4548MDXgCo/YBJoJXDi+VgMRk61VjIBIxZbyGk062S03Q27uBKykqa
	 MYS13VKyIindfwBiNL1CtHynlDZLAMvj/4YGujHFvnKcypHs3UJqoxcLLphxiSnbRq1AF
	 8C8rKBhFuB4dLYC3NxfHsaA5+PTP1OuzclqconDm4XJ3B9pT+guhueLler81es0bYLQ2G
	 u7P6nVXpn+ZhHstzzjG/xOVFE7AlRdfKwNA72+WtbTOnfqi/cc5eAJT5+W6ugn85Ctw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873978;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=8wYzkbi6Jb2IcluSMSevYh21NdzdLw5ZhToewHCNlbM=;
	b=wIRmYpj9bTNCEpZEU05mg+HFe4oyiUgZCnU/9IX/7r3JuOElb8lynQwN1G/r0DceQW1I
	 kEjkJaqjrbontLha2DD9oxZ92/bfMjDjwArNj1+9G3HQ8pRtB6xKDnaf3mxuJsS1Fhnot
	 W9x0RVSWaAWtgvTh68lJqFTecvLKu92IPqUFREapiaANqzco383YNYBH1nD9Wuei0prDB
	 dXzAnLPGHjN25jmBhl/V1ayy1ncuuwUrhURaUaXRj3a9cWMjeu/sJaDniXUEsb8RaMvkS
	 QqcHi21mpgCANSOjTo6LWBJsSKxxqEImn6AGtLGQ8Mm4W/0KSJRFJe7grAXhBolowKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmIcnJ+9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B602A606AB3F;
	Mon, 21 Dec 2026 17:26:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EmIcnJ+9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94B861F000D9;
	Mon, 21 Dec 2026 17:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873978;
	bh=8wYzkbi6Jb2IcluSMSevYh21NdzdLw5ZhToewHCNlbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EmIcnJ+92SAUQbWJEGktDJPrb5J4BQia4hTpejF9OE2+THK7ijpC/WCdlJOphuQU1
	 DmoPTnWa/sxqmg9Y+wPk0J8W+n9yUjcSBozWP7onztorAPXmkghBMlI/rz/GC2P7TU
	 SbJpoqtAWyyX7kMvuXtf/Dq8ml5U/uRZaqq33mlZXzN6OAAdFkag/toC2l45MVnAJ4
	 mtyZvFfgHSD/6UF2e0lOZb9Qq8nq2pvUcCsbtUEzQNXmrFkqDmZDzJCJZdL3/6sTYr
	 j0u3TM3iE6+yXkPLA5QAzQ8JaABlS9cnnZsq9x6fIk9x587ts5vJnAi+1wLfB6k836
	 O+OEaGZXbOEbw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tal Zussman <tz2294@columbia.edu>,
	Alex Markuze <amarkuze@redhat.com>,
	Ilya Dryomov <idryomov@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	xiubli@redhat.com,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ceph: use iov_iter_extract_bvecs() for direct I/O
Date: Mon, 21 Dec 2026 11:55:31 -0500
Message-ID: <20261221171316.1184659-416-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Tal Zussman <tz2294@columbia.edu>

[ Upstream commit 25f66aa5fc5b5b6a38aba8ea8c1cb48b9a3fcc26 ]

ceph_direct_read_write() builds its bio_vec array with
iov_iter_get_pages2(), which takes a reference on each page rather than
pinning it. As the page is not pinned, fork() does not copy it early for
the child and page migration is free to move it. If a process forks
while a direct read is in flight and the parent then writes to the page,
the parent gets a fresh copy while the read completes into the original,
which now belongs to the child. The read reports success and the parent
never sees the data.

Switch to iov_iter_extract_bvecs(), which pins user pages with FOLL_PIN
and borrows kernel pages without taking a reference. This is the same
conversion the block layer did in commit a7e689dd1c06 ("block: Convert
bio_iov_iter_get_pages to use iov_iter_extract_pages") and fuse did in
commit 738adade96b2 ("fuse: Fix missing FOLL_PIN for direct-io").

Since iov_iter_extract_bvecs() coalesces contiguous ranges within a
folio into a single bio_vec, release per folio in put_bvecs() with
unpin_user_folio(). Unpinning is done based on
iov_iter_extract_will_pin().

The bio_vec array no longer needs to be zeroed. put_bvecs() used to walk
all npages entries and skip those with a NULL bv_page.
iov_iter_extract_bvecs() counts the entries it fills, so return that
count instead and don't go past it. The array is still sized by npages,
as that is the worst case of one bio_vec per page. Cap npages at
USHRT_MAX to match the type taken by iov_iter_extract_bvecs().

This also replaces the deprecated set_page_dirty_lock() with
folio_mark_dirty_lock() and drops the on-stack page array.

Tested against a Ceph 19.2.3 cluster with KASAN, lockdep and DEBUG_VM
enabled. A reproducer issues an 8 MiB O_DIRECT read (libaio and blocking
pread, with and without THP), forks while the read is held in flight by
pausing the OSDs, has the parent write to every page of the buffer,
and verifies the result. Without this change the parent loses the read
data in every variant, and with it the data is intact. The AIO and
direct I/O xfstests in the generic group pass as well.

Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Alex Markuze <amarkuze@redhat.com>
Signed-off-by: Ilya Dryomov <idryomov@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: ceph: use iov_iter_extract_bvecs() for direct I/O

The local tree is **v7.3.6**. The upstream commit is 25f66aa5fc5b, first
in v7.4-rc1.

### Phase 1: Commit message
- **1.1** Subsystem `ceph:` (fs/ceph). The verb is "use", which reads
  like a cleanup, but the body describes a silent data-loss bug in
  O_DIRECT reads. Record: [ceph] [use/convert] [pin user pages for
  direct I/O instead of taking refs]
- **1.2** Tags: Signed-off-by Tal Zussman (author); Reviewed-by Alex
  Markuze (Red Hat, ceph developer); Signed-off-by Ilya Dryomov (ceph
  maintainer). There is no Fixes:, Reported-by:, Link: or Cc: stable.
  Record: maintainer-applied, one R-b, no reporter tags.
- **1.3** Bug: `iov_iter_get_pages2()` takes a page reference but does
  not pin. If the process forks while a direct read is in flight, fork()
  shares the page COW instead of copying it early. A later write by the
  parent (to any byte of that page) gives the parent a new page, and the
  read lands in the old page, which now belongs to the child. read()
  reports success but the parent never sees the data. The author's 8 MiB
  O_DIRECT reproducer (libaio and pread, with and without THP) lost the
  data in every variant without the fix and kept it with the fix. The
  generic AIO/DIO xfstests pass. Record: silent data loss / corruption
  of read results; root cause is the ref-vs-pin semantics.
- **1.4** This is a hidden bug fix: the same FOLL_PIN conversion the
  block layer (a7e689dd1c06) and fuse (738adade96b2, "Fix missing
  FOLL_PIN for direct-io") made.

### Phase 2: Diff analysis
- **2.1** One file, `fs/ceph/file.c`, +33/-48. Functions touched:
  `__iter_get_bvecs`, `iter_get_bvecs_alloc`, `put_bvecs`, `struct
  ceph_aio_request` (+`pinned`), `ceph_aio_complete_req`,
  `ceph_direct_read_write`. Record: single-file, surgical conversion.
- **2.2** Changes, before → after:
  - Extraction: per-page `get_pages2` into a 64-entry on-stack array,
    then `bvec_set_page` → `iov_iter_extract_bvecs()` (FOLL_PIN for user
    memory, no reference for kernel iters, contiguous pages in a folio
    merged into one bvec).
  - Array: allocated zeroed with `npages` entries and the full array
    walked → sized to `iov_iter_npages(iter, USHRT_MAX)`, with only the
    `nr_vecs` filled entries returned and walked.
  - Release: `set_page_dirty_lock` + `put_page` →
    `folio_mark_dirty_lock` + `unpin_user_folio(folio, nr_pages)` when
    `iov_iter_extract_will_pin()`.
  - `should_dirty` semantics unchanged: `iov_iter_extract_will_pin() ==
    user_backed_iter()`.
- **2.3** Category: lifetime/retention bug (ref vs pin, a COW-on-fork
  data-loss class). Record: [data corruption] [pages pinned so fork
  copies them for the child and the parent keeps the DMA target]
- **2.4** Quality is good. It uses the same release pattern as
  `block/bio.c` (`unpin_user_folio(bvec_folio(bv), npages)`, verified at
  bio.c:1180/1212/1250).
  - The USHRT_MAX cap is never reached: rsize/wsize ≤
    `CEPH_MSG_MAX_DATA_LEN` = 64 MiB, about 16K pages at 4K.
  - Hitting `entries_left == 0`, or a 0 return from the pgmap break,
    falls back to a partial `size`, which the caller already handles
    with `osd_req_op_extent_update`.
  - ITER_BVEC callers (io_uring fixed buffers, loop) keep their pages
    alive themselves, as they do for the block layer.
  - `bytes <= 0` also closes a theoretical spin on a 0 return.

  Record: low-moderate risk; it changes page-retention semantics in the
CephFS DIO path.

### Phase 3: Git history
- **3.1** Blame: the bvec machinery is from fc218544fbc800 (2018) and
  `iov_iter_get_pages2` from 1ef255e257173f (2022, Al Viro rename). The
  bug is long-standing and present in this tree.
- **3.2** There is no Fixes: tag. The bug is inherent to the original
  design, and the FOLL_PIN fork semantics it relies on are long in-tree.
- **3.3** Commits that touched file.c after this tree
  (HEAD..origin/master): `ceph_in_snap()` helper (651a3ccd0bf7a),
  lazyio, folio conversions. Only `ceph_in_snap` touches the patch
  context, and it is context only. Record: standalone, no prerequisites.
- **3.4** The author contributes to ext4/vhost/ceph. The commit was
  applied by the ceph maintainer.
- **3.5** Dependencies: `iov_iter_extract_bvecs` (91b73c4581828, in
  tree, body byte-identical to mainline), `unpin_user_folio`,
  `folio_mark_dirty_lock`, `bvec_folio`, `iov_iter_extract_will_pin` and
  `kvmalloc_objs` are all present in HEAD. Record: applies standalone.

### Phase 4: Mailing list
- **4.1** `b4 dig`: a single v1 at
  https://patch.msgid.link/20260905-b4-ceph-extract-
  bvecs-v1-1-b1cf2c92b671@columbia.edu. The applied version is the only
  revision.
- **4.2** The patch went To Ilya Dryomov, Alex Markuze and Slava
  Dubeyko, Cc David Howells, Christoph Hellwig and ceph-devel. hch:
  "looks good from the iov_iter_extract_bvecs usage point of view" (he
  deferred on ceph details). Alex Markuze gave R-b. No NAKs and no
  stable nomination.
- **4.3** There is no external bug report; the reproducer is the
  author's.
- **4.4** Standalone single patch. A sibling NFS conversion series
  (a2bb86ade0bc1 and others) landed in the same cycle without stable
  tags; it is independent.
- **4.5** A lei search found no stable-list discussion of this patch.

### Phase 5: Semantic analysis
- **5.1–5.3** `iter_get_bvecs_alloc` and `put_bvecs` are used only by
  `ceph_direct_read_write()` and the AIO completion
  `ceph_aio_complete_req()`. The messenger walks the bvecs with
  `bvec_iter_bvec()` (messenger.c:798), which splits multi-page bvecs
  per page. rbd already feeds multi-page bio bvecs through the same
  path, so coalesced bvecs are safe there.
- **5.4** Reachable from userspace: `read()`/`write()`/AIO/io_uring on
  an O_DIRECT CephFS file → `ceph_read_iter`/`ceph_write_iter` →
  `ceph_direct_read_write`. It needs no privilege, only a CephFS mount.
- **5.5** The same bug class was fixed in block, fuse and nfs, so this
  is a systematic issue.

### Phase 6: Local tree
- **6.1** The buggy `iov_iter_get_pages2` + `put_page` code is present
  (file.c:119, 180-191).
- **6.2** `git apply --check` fails on one hunk because of context only:
  `ceph_snap(...) != CEPH_NOSNAP` here vs `ceph_in_snap()` upstream.
  `patch -F3` applies all hunks with "Hunk #6 succeeded with fuzz 1". In
  a scratch worktree (now removed), the patched `fs/ceph/file.o` built
  cleanly with defconfig + CEPH_FS=m and W=1, with no warnings.
- **6.3** No earlier fix for this bug is in the tree. There are no
  follow-up fixes referencing 25f66aa5fc5b in mainline up to v7.4-rc5.

### Phase 7: Subsystem
- **7.1** fs/ceph is a network filesystem: IMPORTANT, but limited to
  CephFS users.
- **7.2** It is actively developed, and the DIO path is mature.

### Phase 8: Impact and risk
- **8.1** Affected: CephFS users of O_DIRECT, such as databases, QEMU
  with cache=none, and AIO apps.
- **8.2** Trigger: fork() (including system()/popen from another thread)
  while a direct read is in flight, followed by a parent write to any
  byte of a buffer page. Timing-dependent but realistic, and any
  unprivileged user can hit it.
- **8.3** Failure mode: silent loss of read data. Severity HIGH/CRITICAL
  (data corruption with a success return).
- **8.4** Benefit: closes a silent data-corruption window. Risk is low-
  moderate: about 80 lines in one file, using a helper that is identical
  to mainline and already used by block, with no follow-up fixes. Ratio:
  favorable.

### Phase 9: Synthesis
**For backporting:**
- It fixes real, reproducible, silent data loss.
- It follows established precedent (block, fuse).
- It was reviewed by a ceph developer and hch, and applied by the
  maintainer.
- It was tested with KASAN, lockdep and DEBUG_VM plus xfstests.
- It is a single file, has no follow-ups, applies with context-only fuzz
  and compiles cleanly on 7.3.6.

**Against backporting:**
- It is a conversion rather than a minimal patch, and it changes page-
  retention semantics.
- The maintainer did not tag it for stable.
- The trigger is narrow, and the open(2) man page has historically told
  users not to fork during O_DIRECT.

**Unresolved:** I could not run a runtime test against a Ceph cluster.

**Stable rules:**
1. Obviously correct and tested: PASS (reproducer + xfstests; same
   pattern as bio.c).
2. Fixes a real bug: PASS.
3. Important issue: PASS (data corruption).
4. Small and contained: PASS (+33/-48, one file).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (fuzz 1, context only; compile-
   verified).

**Exception category:** none applies.

**Verification:**
- [Phase 1] Read 25f66aa5fc5b in full: no Fixes/Reported-by/Cc stable;
  R-b Markuze, SoB Dryomov.
- [Phase 2] Read `iov_iter_extract_bvecs()` (lib/iov_iter.c:1923-1989):
  pins via `extract_pages`, merges contiguous pages per folio, unpins
  the unused tail, and the pgmap break can return 0 only when `nr_vecs >
  0`.
- [Phase 2] Confirmed `iov_iter_extract_will_pin() ==
  user_backed_iter()` (uio.h:420), so `should_dirty` is unchanged.
- [Phase 3] git blame: code from fc218544fbc800 (2018) and
  1ef255e257173f (2022).
- [Phase 3] `git describe --contains`: v7.4-rc1~25^2~34.
- [Phase 3] The helper's body is identical between HEAD and
  origin/master (diff of the function).
- [Phase 3] 14b007e178811, b0d8d56b7c93e and 3a6381f254ed8 (helper
  validation fixes) are in HEAD.
- [Phase 4] `b4 dig -a`: v1 only. Thread mbox has 3 messages: hch on API
  usage, Markuze R-b, no objections.
- [Phase 4] lei search: no stable-list discussion of this patch.
- [Phase 5] Messenger uses `bvec_iter_bvec`, which handles multi-page
  bvecs. rsize/wsize max is 64 MiB (super.h:63-66, libceph.h:98), so the
  USHRT_MAX cap is never reached.
- [Phase 5] block/bio.c uses the same `unpin_user_folio(bvec_folio())`
  release pattern.
- [Phase 6] `git apply --check` failed on context. `patch -F3` applied
  with fuzz 1, the only difference being `ceph_snap() != CEPH_NOSNAP` vs
  `ceph_in_snap()`.
- [Phase 6] Scratch worktree build of `fs/ceph/file.o` (W=1) succeeded
  with no warnings; the worktree was removed afterwards.
- [Phase 6] grep for 25f66aa5fc5b in origin/master and linus-next: no
  follow-up fixes.
- UNVERIFIED: no runtime test against a Ceph cluster on 7.3.6.

The fix closes a real silent data-corruption bug in CephFS O_DIRECT
reads. It is self-contained, uses an in-tree helper that matches
mainline exactly, applies with context-only fuzz, and builds cleanly on
this tree.

**YES**

 fs/ceph/file.c | 81 ++++++++++++++++++++------------------------------
 1 file changed, 33 insertions(+), 48 deletions(-)

diff --git a/fs/ceph/file.c b/fs/ceph/file.c
index bd3e3f5c269e8..1c5055a3a9487 100644
--- a/fs/ceph/file.c
+++ b/fs/ceph/file.c
@@ -95,52 +95,32 @@ static __le32 ceph_flags_sys2wire(struct ceph_mds_client *mdsc, u32 flags)
  * need to wait for MDS acknowledgement.
  */
 
-/*
- * How many pages to get in one call to iov_iter_get_pages().  This
- * determines the size of the on-stack array used as a buffer.
- */
-#define ITER_GET_BVECS_PAGES	64
-
 static ssize_t __iter_get_bvecs(struct iov_iter *iter, size_t maxsize,
-				struct bio_vec *bvecs)
+				struct bio_vec *bvecs, unsigned short max_vecs,
+				unsigned short *nr_vecs)
 {
 	size_t size = 0;
-	int bvec_idx = 0;
 
 	if (maxsize > iov_iter_count(iter))
 		maxsize = iov_iter_count(iter);
 
+	/* iov_iter_extract_bvecs() only handles one iov_iter segment per call */
 	while (size < maxsize) {
-		struct page *pages[ITER_GET_BVECS_PAGES];
 		ssize_t bytes;
-		size_t start;
-		int idx = 0;
 
-		bytes = iov_iter_get_pages2(iter, pages, maxsize - size,
-					   ITER_GET_BVECS_PAGES, &start);
-		if (bytes < 0)
+		bytes = iov_iter_extract_bvecs(iter, bvecs, maxsize - size,
+					       nr_vecs, max_vecs, 0, 0);
+		if (bytes <= 0)
 			return size ?: bytes;
 
 		size += bytes;
-
-		for ( ; bytes; idx++, bvec_idx++) {
-			int len = min_t(int, bytes, PAGE_SIZE - start);
-
-			bvec_set_page(&bvecs[bvec_idx], pages[idx], len, start);
-			bytes -= len;
-			start = 0;
-		}
 	}
 
 	return size;
 }
 
 /*
- * iov_iter_get_pages() only considers one iov_iter segment, no matter
- * what maxsize or maxpages are given.  For ITER_BVEC that is a single
- * page.
- *
- * Attempt to get up to @maxsize bytes worth of pages from @iter.
+ * Attempt to extract up to @maxsize bytes worth of pages from @iter.
  * Return the number of bytes in the created bio_vec array, or an error.
  */
 static ssize_t iter_get_bvecs_alloc(struct iov_iter *iter, size_t maxsize,
@@ -148,22 +128,20 @@ static ssize_t iter_get_bvecs_alloc(struct iov_iter *iter, size_t maxsize,
 {
 	struct bio_vec *bv;
 	size_t orig_count = iov_iter_count(iter);
+	unsigned short nr_vecs = 0;
 	ssize_t bytes;
 	int npages;
 
 	iov_iter_truncate(iter, maxsize);
-	npages = iov_iter_npages(iter, INT_MAX);
+	npages = iov_iter_npages(iter, USHRT_MAX);
 	iov_iter_reexpand(iter, orig_count);
 
-	/*
-	 * __iter_get_bvecs() may populate only part of the array -- zero it
-	 * out.
-	 */
-	bv = kvmalloc_objs(*bv, npages, GFP_KERNEL | __GFP_ZERO);
+	/* Worst case is one bio_vec per page */
+	bv = kvmalloc_objs(*bv, npages, GFP_KERNEL);
 	if (!bv)
 		return -ENOMEM;
 
-	bytes = __iter_get_bvecs(iter, maxsize, bv);
+	bytes = __iter_get_bvecs(iter, maxsize, bv, npages, &nr_vecs);
 	if (bytes < 0) {
 		/*
 		 * No pages were pinned -- just free the array.
@@ -173,20 +151,24 @@ static ssize_t iter_get_bvecs_alloc(struct iov_iter *iter, size_t maxsize,
 	}
 
 	*bvecs = bv;
-	*num_bvecs = npages;
+	*num_bvecs = nr_vecs;
 	return bytes;
 }
 
-static void put_bvecs(struct bio_vec *bvecs, int num_bvecs, bool should_dirty)
+static void put_bvecs(struct bio_vec *bvecs, int num_bvecs, bool should_dirty,
+		      bool pinned)
 {
 	int i;
 
 	for (i = 0; i < num_bvecs; i++) {
-		if (bvecs[i].bv_page) {
-			if (should_dirty)
-				set_page_dirty_lock(bvecs[i].bv_page);
-			put_page(bvecs[i].bv_page);
-		}
+		struct folio *folio = bvec_folio(&bvecs[i]);
+		unsigned int nr_pages = DIV_ROUND_UP(bvecs[i].bv_offset +
+						     bvecs[i].bv_len, PAGE_SIZE);
+
+		if (should_dirty)
+			folio_mark_dirty_lock(folio);
+		if (pinned)
+			unpin_user_folio(folio, nr_pages);
 	}
 	kvfree(bvecs);
 }
@@ -1295,6 +1277,7 @@ struct ceph_aio_request {
 	size_t total_len;
 	bool write;
 	bool should_dirty;
+	bool pinned;
 	int error;
 	struct list_head osd_reqs;
 	unsigned num_reqs;
@@ -1439,7 +1422,7 @@ static void ceph_aio_complete_req(struct ceph_osd_request *req)
 	}
 
 	put_bvecs(osd_data->bvec_pos.bvecs, osd_data->num_bvecs,
-		  aio_req->should_dirty);
+		  aio_req->should_dirty, aio_req->pinned);
 	ceph_osdc_put_request(req);
 
 	if (rc < 0)
@@ -1530,14 +1513,15 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 	struct ceph_osd_request *req;
 	struct bio_vec *bvecs;
 	struct ceph_aio_request *aio_req = NULL;
-	int num_pages = 0;
+	int num_bvecs = 0;
 	int flags;
 	int ret = 0;
 	struct timespec64 mtime = current_time(inode);
 	size_t count = iov_iter_count(iter);
 	loff_t pos = iocb->ki_pos;
 	bool write = iov_iter_rw(iter) == WRITE;
-	bool should_dirty = !write && user_backed_iter(iter);
+	bool pinned = iov_iter_extract_will_pin(iter);
+	bool should_dirty = !write && pinned;
 	bool sparse = ceph_test_mount_opt(fsc, SPARSEREAD);
 
 	if (write && ceph_snap(file_inode(file)) != CEPH_NOSNAP)
@@ -1600,7 +1584,7 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 			}
 		}
 
-		len = iter_get_bvecs_alloc(iter, size, &bvecs, &num_pages);
+		len = iter_get_bvecs_alloc(iter, size, &bvecs, &num_bvecs);
 		if (len < 0) {
 			ceph_osdc_put_request(req);
 			ret = len;
@@ -1609,7 +1593,7 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 		if (len != size)
 			osd_req_op_extent_update(req, 0, len);
 
-		osd_req_op_extent_osd_data_bvecs(req, 0, bvecs, num_pages, len);
+		osd_req_op_extent_osd_data_bvecs(req, 0, bvecs, num_bvecs, len);
 
 		/*
 		 * To simplify error handling, allow AIO when IO within i_size
@@ -1622,6 +1606,7 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 				aio_req->iocb = iocb;
 				aio_req->write = write;
 				aio_req->should_dirty = should_dirty;
+				aio_req->pinned = pinned;
 				INIT_LIST_HEAD(&aio_req->osd_reqs);
 				if (write) {
 					aio_req->mtime = mtime;
@@ -1689,7 +1674,7 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 				int zlen = min_t(size_t, len - ret,
 						 size - pos - ret);
 
-				iov_iter_bvec(&i, ITER_DEST, bvecs, num_pages, len);
+				iov_iter_bvec(&i, ITER_DEST, bvecs, num_bvecs, len);
 				iov_iter_advance(&i, ret);
 				iov_iter_zero(zlen, &i);
 				ret += zlen;
@@ -1698,7 +1683,7 @@ ceph_direct_read_write(struct kiocb *iocb, struct iov_iter *iter,
 				len = ret;
 		}
 
-		put_bvecs(bvecs, num_pages, should_dirty);
+		put_bvecs(bvecs, num_bvecs, should_dirty, pinned);
 		ceph_osdc_put_request(req);
 		if (ret < 0)
 			break;
-- 
2.53.0

