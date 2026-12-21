Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875046;
	b=iyS3/w1CRtAkS6N0T7/kzg+hUkQipDV5LiKUOJchYQ1acVOJaJs8U/Uaog1zoDZmcnYm
	 KShBAvOlVsyI/3gypfosaakhsv556pK9tGpjfl7VikjJM6gq0mUDKEM9hrYBu1RMypf5G
	 5twOHHMD9I0EyPmViRJtAss2MFdiw1Qvv5PzqEnI1JBjcGbuuWuSxnRloSvoLIrgSfk5V
	 R7718Sikhjpfo4NqYH/5k19K9w/ayrkKduSw8tOwA+9U56CmZtXJB2/lNpv4Wwb+NUrLb
	 8VvfNIlDwcPa7HwGPQor2XahVsIrE709xG0wfbL2Lt01x1ij3Sr4TS+XsGllzYU6lAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875046;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=t0NtURXv2ZGqW9fMVBKPVVDjNuV/YSZEEbHnqgGCd4w=;
	b=jBnnOf1SLXK0xrzgqyafVYwEJEo7kMsT6C2ke3vwQM8iUGlJTwKOZjOaeoAOD4bMPQS1
	 v35uZ76VOh/ahQeQp860Mi8XqifHBqCx+7vku1gIWwW0cDcbAnGLUKD4vhhZoLMAyKp6q
	 2zSCk984MO99omyHN8v0dw8TopAnq2rFTvkhJ8Wg1yWE26XBXW8HOSgJspzw6DQDnLfPu
	 zgZ3gH/GQFtzj/IoxF85s9UwrQHP2YyBVsngTvvjet5CX6z+MNNDiXazpQpMoV8Jd9ayf
	 oo9FhnJNd/6UGRoQvktsMKhrP3DN6ljWhpaHvdlAYmkBtSUsrcwt+0CiGQLH6pigb+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDzi6hEr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD2FD60C9808;
	Mon, 21 Dec 2026 17:44:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDzi6hEr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C2D371F000DB;
	Mon, 21 Dec 2026 17:44:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875046;
	bh=t0NtURXv2ZGqW9fMVBKPVVDjNuV/YSZEEbHnqgGCd4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mDzi6hErtQHZLDs2XD0YSMPVlEYoB9wal8RIjIWnFzycnzoYvhV9XWolAHMGpiAsX
	 /uL6SVwhbQwJu0LY1j0t00Jp5l1ZssmnJBYkRvVZ1hG+UlNIb2CTiJqbb4jIyT5c90
	 NGex2KqcVYFZwNcF8bHyrLbXnQszJtFgw2nxII6A2F6XVHLe+nKYPP/90VGUoDO7Br
	 v4ouGgoKycR267hwH6jPyIfmgGPLaKXl5H9JnSZ8dGOASVZknHQ27QBYPYWU/ZEgup
	 B2J5SAENrPTp1LFsZyqKmNp5lw+BNX3nHgVzoypoNRa0U9ZDcRmyZXPwqHxVwMSR3E
	 kMtFjFv1HaRHg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] fs/ntfs3: do not force allocation for IOMAP_ZERO on a partial cluster
Date: Mon, 21 Dec 2026 12:05:25 -0500
Message-ID: <20261221171316.1184659-1010-sashal@kernel.org>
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

From: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>

[ Upstream commit 751e1ae6d28fde9bb54c42a1c0cd17951511948d ]

ntfs_iomap_begin() set 'rw' for IOMAP_ZERO whenever the end of the
range fell inside a cluster, forcing the sparse path to allocate
clusters in order to zero them.

Drop the IOMAP_ZERO case and only clamp clen_max when 'rw' is already
set.

Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Backport analysis: fs/ntfs3: do not force allocation for IOMAP_ZERO
on a partial cluster (mainline 751e1ae6d28fd, v7.4-rc1) for the local
v7.3.6 tree

The bug is a regression from v7.0, and this tree has it. When the end of
a zero range falls inside a cluster, `ntfs_iomap_begin()` forces
allocation in holes of sparse files. The upstream fix is 3 lines of
logic plus a comment, and it applies cleanly here.

### Phase 1: Commit message
- **1.1 Record:** subsystem `fs/ntfs3`; the verb is "do not force
  allocation". The stated intent is to stop IOMAP_ZERO from allocating
  clusters in holes.
- **1.2 Record:** the only tag is Konstantin Komarov's Signed-off-by. He
  is the NTFS3 maintainer (MAINTAINERS, "S: Supported"). There are no
  Reported-by, Tested-by, Reviewed-by or Link tags.
- **1.3 Record:** the message says `rw` was set for IOMAP_ZERO whenever
  the range end fell inside a cluster, "forcing the sparse path to
  allocate clusters in order to zero them". It names no user-visible
  symptom and no kernel versions.
- **1.4 Record:** this is a real behaviour fix: zeroing a hole should
  not allocate disk space. The cover letter groups patch 05 with 02, 07
  and 08 as fixes to "cluster allocation and sparse file size handling".

### Phase 2: Diff analysis
- **2.1 Record:** one file, `fs/ntfs3/inode.c`, +7/−5, all in
  `ntfs_iomap_begin()`. The change is surgical.
- **2.2 Record:**
  - Hunk 1: `if (IOMAP_ZERO == flags && (endbyte & cluster_mask)) rw =
    true; else if (rw) clen_max = …` becomes `if (rw) clen_max = …`.
  - Hunk 2 fixes the indentation of a comment closer.
  - Hunk 3 adds a comment and braces around `if (!clen) return
    -EINVAL;`, with no behaviour change.
- **2.3 Record:** this is a logic fix in the allocation decision.
  - Before the fix, forcing `rw` passed `&new_clst` to
    `attr_data_get_block()`. For a SPARSE_LCN vcn in a sparse or
    compressed attribute, that allocates real clusters.
  - `zero` is false, so the allocation uses `ALLOCATE_ONE_FR`, not
    `ALLOCATE_ZERO` (attrib.c:1239): the new clusters are not zeroed on
    disk.
  - The extent then becomes IOMAP_MAPPED and iomap writes zeros through
    the page cache.
  - Without the forced `rw`, a hole maps to IOMAP_HOLE, which
    `iomap_zero_range()` skips with `iomap_iter_advance_full()`.
- **2.4 Record:** the fix is obviously correct. It restores the
  behaviour before v7.0: in the pre-delalloc code, `clen_max = rw ? … :
  1` and `rw` came only from IOMAP_WRITE. Regression risk is very low.
  - Holes have no dirty page-cache data to zero. Without delalloc,
    buffered writes to holes allocate at write time. With delalloc,
    dirty ranges map to DELALLOC_LCN, not SPARSE_LCN, so they are still
    zeroed.

### Phase 3: Git history
- **3.1 Record:** `git blame` puts lines 972–975 in 10d7c95af043b
  ("fs/ntfs3: add delayed-allocation (delalloc) support"). That commit
  is an ancestor of v7.0, v7.1, v7.2 and v7.3.
- **3.2 Record:** there is no Fixes: tag, but the culprit is clearly
  10d7c95af043b. Its diff shows the IOMAP_ZERO→`rw = true` branch being
  added. It is in this tree.
- **3.3 Record:** this is patch 05/11 of the "Bugfix and refactoring"
  series. It does not depend on the others. Patch 02 touches `attrib.c`
  for compressed frames, and patch 04 ("minor code cleanups") does not
  touch these lines.
- **3.4 Record:** the author is the subsystem maintainer.
- **3.5 Record:** `git apply --check` of 751e1ae6d28fd on v7.3.6
  succeeds; all hunks apply with a one-line offset. No prerequisites are
  needed.

### Phase 4: Mailing list
- **4.1 Record:** `b4 dig` failed with lore server errors. `lei` found
  the posting: `<20261009171704.11379-6-almaz.alexandrovich@paragon-
  software.com>`, `[PATCH 05/11]`, 2026-10-09, sent To:
  ntfs3@lists.linux.dev.
  - The full thread is 12 messages: the cover letter and 11 patches,
    with no replies, reviews or NAKs.
  - The committed diff matches the posted v1.
- **4.2 Record:** only the ntfs3 list was addressed, and the maintainer
  authored it. There was no external review.
- **4.3 Record:** there is no bug report or Link: tag.
- **4.4 Record:** the cover letter explicitly lists 05 among the
  allocation fixes. It is standalone.
- **4.5 Record:** I ran no stable-list search. No stable discussion was
  found in the thread.

### Phase 5: Semantic analysis
- **5.1 Record:** the only function changed is `ntfs_iomap_begin()`.
- **5.2 Record:** an exact `flags == IOMAP_ZERO` comes from
  `iomap_zero_range()` (buffered-io.c sets `.flags = IOMAP_ZERO`). ntfs3
  calls it from:
  - `ntfs_extend_initialized_size()`, reached from
    `ntfs_file_write_iter()` when `vbo > i_valid` (file.c:1301) and from
    the mmap path (file.c:446);
  - fallocate PUNCH_HOLE, to zero the unaligned head and tail
    (file.c:559, 577).
- **5.3 Record:** `attr_data_get_block()` →
  `attr_data_get_block_locked()` → `attr_allocate_clusters()`.
  Allocation only happens for `is_attr_ext()` attributes (sparse or
  compressed) and goes through `run_da` when the delalloc option is on.
  Delalloc is opt-in: it is not in the defaults in
  `ntfs_init_fs_context`.
- **5.4 Record:** `iomap_iter_next()` calls `begin(iter->inode,
  iter->pos, iter->len, …)`, so `endbyte` is the end of the whole
  remaining range on every iteration. The IOMAP_ZERO MAPPED case caps
  each extent at one page.
  - Result: a write from userspace at an unaligned offset past `i_valid`
    in a sparse file allocates every hole cluster in the gap, without
    zeroing them on disk, and zero-fills them page by page. Unprivileged
    users can trigger this on any sparse file they can write.
  - Punching a hole with an unaligned end can also allocate a cluster
    inside the hole.
- **5.5 Record:** the commented-out IOMAP_ZERO code around line 1051 is
  dead. I found no sibling instances.

### Phase 6: Local tree
- **6.1 Record:** the tree is v7.3.6, and the buggy code is present at
  inode.c:972–976 (introduced in v7.0).
- **6.2 Record:** the patch applies cleanly.
- **6.3 Record:** no equivalent fix is in the tree. linux-next has
  nothing after the commit that fixes or reverts it, and still carries
  `if (rw) {`.

### Phase 7: Subsystem
- **7.1 Record:** `fs/ntfs3`, a filesystem. IMPORTANT tier: it is used
  for Windows and dual-boot volumes and external drives.
- **7.2 Record:** very active, with large delalloc and iomap reworks in
  7.0–7.4. The regression came from that churn.

### Phase 8: Impact and risk
- **8.1 Record:** affects ntfs3 users with sparse files. Those come from
  the `sparse` mount option or are created by Windows; compressed files
  are partly affected too.
- **8.2 Record:** the trigger is common for sparse files: seek past the
  initialized size and write at a non-cluster-aligned offset, or punch a
  hole with an unaligned end. Unprivileged users can trigger it.
- **8.3 Record:**
  - The file silently loses its sparseness: the whole gap gets real
    clusters, unzeroed on disk, and is zero-filled.
  - That costs large I/O and latency, and can cause ENOSPC on large
    seeks.
  - Punch-hole allocates space instead of freeing it.
  - Severity: MEDIUM-HIGH (functional regression and space consumption).
  - Possible stale disk contents in clusters larger than a page is
    plausible but not verified.
- **8.4 Record:** the benefit is medium-high: it reverts a v7.0
  regression. The risk is very low: 3 logic lines that restore long-
  standing pre-7.0 behaviour. The ratio favours backporting.

### Phase 9: Synthesis
- **9.1 Evidence:**
  - For: a real regression whose culprit (10d7c95af043b) is in this
    tree; maintainer-authored; tiny; restores the old behaviour; applies
    cleanly; about 6 weeks in mainline with no follow-up fixes.
  - Against: no reporter, tester or reviewer; the commit message gives
    no user-visible symptom.
  - Unresolved: no runtime reproduction; the stale-data angle is
    unverified.
- **9.2 Stable rules:**

  | # | Criterion | Result |
  |---|---|---|
  | 1 | Obviously correct and tested | PASS. Correct by inspection and
  restores pre-7.0 logic; testing is only the mainline soak. |
  | 2 | Fixes a real bug | PASS |
  | 3 | Important issue | PASS (moderate): sparse files fill up, space
  and I/O blow-up, ENOSPC. |
  | 4 | Small and contained | PASS: +7/−5 lines, one function. |
  | 5 | No new features or APIs | PASS |
  | 6 | Applies to the local tree | PASS: clean apply. |

- **9.3:** no exception category applies.
- **9.4:** YES.

### Verification
- [Phase 1] Read the commit message from 751e1ae6d28fd: only the
  author's Signed-off-by. MAINTAINERS lists him as NTFS3 maintainer.
- [Phase 2] Read `ntfs_iomap_begin()` in this tree (inode.c:939–1135)
  and `attr_data_get_block()` / `attr_data_get_block_locked()`
  (attrib.c:953–1330). Confirmed `zero ? ALLOCATE_ZERO :
  ALLOCATE_ONE_FR` and that `ALLOCATE_ONE_FR` does not zero.
- [Phase 2] Read `iomap_zero_range()` in fs/iomap/buffered-io.c: HOLE
  and UNWRITTEN extents are skipped with `iomap_iter_advance_full()`.
- [Phase 3] `git blame`: lines 972–975 come from 10d7c95af043b, which is
  an ancestor of v7.0 through v7.3. `git show 10d7c95af043b` confirms it
  added the IOMAP_ZERO branch; the old code tied `rw` only to
  IOMAP_WRITE.
- [Phase 3] `git log v7.3..751e1ae6d28fd~1 -- fs/ntfs3/inode.c`: the
  intervening commits do not touch these lines. `git apply --check`:
  clean.
- [Phase 4] `b4 dig`: lore server error. `lei q` found `[PATCH 05/11]`
  with message-id `<20261009171704.11379-6-…>`. The 12-message thread
  has no replies. Read the cover letter, which lists 05 as an allocation
  fix, and patch 02, which is independent.
- [Phase 5] `include/linux/iomap.h:382`: begin is called with
  `iter->pos, iter->len`. The callers of `iomap_zero_range` in file.c
  are at 320, 559 and 577; `ntfs_extend_initialized_size` is reached
  from `ntfs_file_write_iter` (1301).
- [Phase 5] Delalloc is not in the default mount options in
  `ntfs_init_fs_context`; only the `delalloc` option sets it.
- [Phase 6] `git describe`: v7.3.6. linux-next still has `if (rw) {`,
  and nothing references 751e1ae6d28f after it.
- UNVERIFIED: no runtime reproduction. I chose not to mount ntfs3 on the
  host or build a test kernel. The gap-allocation behaviour is derived
  from reading the code.
- UNVERIFIED: whether unzeroed forced clusters can expose stale disk
  data when clusters are larger than a page. This did not drive the
  decision.

**YES**

 fs/ntfs3/inode.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs3/inode.c b/fs/ntfs3/inode.c
index 6a1db7d57cc8b..834dc5ac0c4b4 100644
--- a/fs/ntfs3/inode.c
+++ b/fs/ntfs3/inode.c
@@ -969,9 +969,7 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 		}
 	}
 
-	if (IOMAP_ZERO == flags && (endbyte & sbi->cluster_mask)) {
-		rw = true;
-	} else if (rw) {
+	if (rw) {
 		clen_max = bytes_to_cluster(sbi, endbyte) - vcn;
 	}
 
@@ -979,7 +977,7 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	 * Force to allocate clusters if directIO(write) or writeback_range.
 	 * NOTE: attr_data_get_block allocates clusters only for sparse file.
 	 * Normal file allocates clusters in attr_set_size.
-	*/
+	 */
 	no_da = flags == (IOMAP_DIRECT | IOMAP_WRITE) || srcmap == WB_NO_DA;
 
 	err = attr_data_get_block(ni, vcn, clen_max, &lcn, &clen,
@@ -988,8 +986,12 @@ static int ntfs_iomap_begin(struct inode *inode, loff_t offset, loff_t length,
 	if (err) {
 		return err;
 	}
-	if (!clen)
+	if (!clen) {
+		/* Looks like file is broken.
+		 * It is marked as bad via _ntfs_bad_inode 
+		 */
 		return -EINVAL;
+	}
 
 	if (lcn == EOF_LCN) {
 		/* request out of file. */
-- 
2.53.0

