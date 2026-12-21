Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873297;
	b=mvNrqZCftdIB9l0THF2+F/jMTBRoKseGxsrqwltnZfRnqJ2xw7PXq+ibsBGgDF+hOpnL
	 +/hBH1mi6bgMWua59MS7GNm+v5c3N/+RuYU2G3r76LI+cvj1rGHcOc6RLraAibJijWtg2
	 yQhNw9Cm7bmBGz0pYlLSw6EflqEK63Sna7Nzw/r+MDEgri7FxCDUhcRL4XWstAe0eAFRC
	 T6PpkIODfcP3tJqQpoa4E610TZxcWBOF/LFz9sU2+sIxYTyUHozLZaGisZ4GiaHFq1qhN
	 Us1QV+T+MStLsIQIBcbmkHHDPytzvYcvw7UZ75zoyYw3LC6xtHDFDHjYJWraKSC6rkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873297;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3Kv1WIBKe2xBNXZcs+kulBl6UkIqJ1W8B44/gNASvV4=;
	b=YzJ5HH+xa4cTl30dtQbZY3XUZePJz7dmxJ4Z42CvXV5148ZZufp2Jejb7AjtjKstWJJI
	 FkHKeOj+clM4TLChWpKuIOU9u9E3lt70OCccROjnx2bmQ4qhpg6pArO6dv40DxMPr7FjR
	 /7Da0ztXhDJVDprLG7+WJ3z0CYj4a7C3AR5hkOln69Wf++v+45rykfmz1aqLiQvHBJVAR
	 iS5ksefzLkhZ1PS8Xu+WydiOCBwOpdNFB09zlh50Bc03MVU6ZmBu5fHvf5DsTT4DYC8BG
	 FX0j26Wz/sRdtppX+MJ82eS21TY3RtYWLjKF1ZvRk/GIGNNxNmSrhmu5lqzE/ZpeLQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcINp1cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71189606BA71;
	Mon, 21 Dec 2026 17:14:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JcINp1cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B0841F000DB;
	Mon, 21 Dec 2026 17:14:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873297;
	bh=3Kv1WIBKe2xBNXZcs+kulBl6UkIqJ1W8B44/gNASvV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JcINp1cxnMbia1LHu+H0JmATFVBDNwxvppJC2E8CtV+7t/EpK8yUqC7d9d0oUcERj
	 5WtqWaZUw1/zMmCmEw7S1n5nXfbU92OGRMCrn/GNNRRXO25aFdrA/2ZMvf0/rRxrCG
	 2kDwdV2GPxv5K8Ygqhmdu3WHqqY1bVgkTcTdRbti9CZC9gUha+k67KGbkr2eo65ewX
	 83hjIcwH3zCDQVLYjhfQ7IxaTJEDF2jtzruCB0ykuef/Ny3d1Fy78Yl56ylZizoJwK
	 ZbhXXseilJX8yy51N27c3rskGkzs/JJStwSBraY9e+OUkZ5S/nx8lwhEmd0RNuBNuJ
	 cvIXeN52xiYHw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: wait for async dio before dirtying folio in btrfs_truncate_block()
Date: Mon, 21 Dec 2026 11:49:29 -0500
Message-ID: <20261221171316.1184659-54-sashal@kernel.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 43a288219c8fdd0fe4f7537d78fcc9be5cc2eb10 ]

Sashiko reported that we race with async direct IO during fallocate and
truncation (to a larger i_size). For example for the truncation case:

         CPU0                            CPU1

  btrfs_setsize()
    btrfs_cont_expand()
      btrfs_truncate_block()
        __filemap_get_folio()
        btrfs_folio_set_dirty()
                                  iomap_dio_complete()
                                    kiocb_invalidate_post_direct_write()
                                      invalidate_inode_pages2_range()
                                      dio_warn_stale_pagecache()
                                        --> calls errseq_set() on the
                                            file's mapping
                                        --> triggers a warning in syslog

The warning is annoying to have in syslog/dmesg and it's something not
expected, but having errseq_set() called on the file's mapping results
in the next fsync to fails with -EIO (returned by the call to
file_check_and_advance_wb_err() made by fsync).

Fix this by having btrfs_truncate_block() call inode_dio_wait() when we
need to zero out the head or tail of a folio.

Sashiko reported this for fallocate and truncate and not for reflinking
(for example) because we have already called inode_dio_wait() before,
through the call to generic_remap_file_range_prep() from the VFS layer.

Link: https://sashiko.dev/#/bug/linux-05440703-4fc3-41f8-a693-9ffe4d9f4426
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checked-out tree is 7.3.6 (`v7.3.6-9106-gd1461b6bd0c5b`). Expanding
truncate, fallocate, punch hole, and zero-range on btrfs can race async
direct IO, mark the address space with `-EIO`, and make the next fsync
fail. The one-line wait belongs in this tree.

## Phase 1: Commit message forensics

**Step 1.1.** Subsystem `btrfs`, action `wait`. The subject says
`btrfs_truncate_block()` must wait for async direct IO before it dirties
a partial-block folio.

**Step 1.2.** Tags on upstream
`43a288219c8fdd0fe4f7537d78fcc9be5cc2eb10`:
- `Link:
  https://sashiko.dev/#/bug/linux-05440703-4fc3-41f8-a693-9ffe4d9f4426`
- `Reviewed-by: Qu Wenruo <wqu@suse.com>`
- `Signed-off-by: Filipe Manana <fdmanana@suse.com>`
- `Signed-off-by: David Sterba <dsterba@suse.com>` (btrfs maintainer; he
  committed it on 10 Dec 2026)
- No `Fixes:`, no `Cc: stable`, no `Tested-by`, no syzbot. That absence
  is expected for this review.

**Step 1.3.** A user hit a race between async direct writes and
fallocate or an expanding truncate. `btrfs_truncate_block()` dirties the
partial head or tail folio. When the direct write later completes,
`iomap_dio_complete()` → `kiocb_invalidate_post_direct_write()` →
`invalidate_inode_pages2_range()` fails on that dirty folio and
`dio_warn_stale_pagecache()` calls `errseq_set()` on the mapping. The
kernel logs a critical stale-page-cache warning, and the next `fsync`
returns `-EIO` from `file_check_and_advance_wb_err()`. Reflink is not in
the report because `generic_remap_file_range_prep()` already calls
`inode_dio_wait()`.

**Step 1.4.** This is an explicit race fix, not a cleanup disguised as
one.

## Phase 2: Diff analysis

**Step 2.1.** One file, `fs/btrfs/inode.c`, function
`btrfs_truncate_block()`. About 16 lines added: a comment and one call.
Single-file surgical change.

**Step 2.2.** Before, once the function decided the head or tail block
actually needed zeroing, it went straight to space reservation, folio
allocation, and `btrfs_folio_set_dirty()`. After, it calls
`inode_dio_wait(&inode->vfs_inode)` first. Early exits for fully aligned
ranges are unchanged, so the wait runs only when a partial block will be
zeroed and dirtied.

**Step 2.3.** Synchronization fix. In-flight async direct IO still owns
`i_dio_count` until `iomap_dio_complete()` has tried to invalidate the
page cache and then called `inode_dio_end()`. Waiting drops that count
to zero before the folio is dirtied, so completion no longer fails
invalidation and records `wb_err`.

**Step 2.4.** The change matches the documented `inode_dio_wait()`
contract: callers already hold `i_rwsem`. Shrinking truncate in
`btrfs_setsize()` already uses the same wait. The new call sits before
extent locks, folio locks, and transaction start.
`btrfs_finish_ordered_extent()` only takes `ordered_tree_lock` and
queues work; invalidation takes `address_space.i_mmap_rwsem`, which is
not btrfs's own `i_mmap_lock`. A DSYNC `generic_write_sync()` runs after
`inode_dio_end()`, so it blocks on the inode lock instead of nesting
under the wait. Regression risk is low.

## Phase 3: Git history

**Step 3.1.** On `v7.3.6`, the insertion point is the fall-through after
`need_truncate_head` / `need_truncate_tail`. That control flow comes
from Qu Wenruo's `8e4f21f2b13d6c` (26 Apr 2025). Partial-block zeroing
itself is much older (`btrfs_truncate_block()` dates to 2007). The
missing wait is the bug, and that code is in this tree.

**Step 3.2.** No `Fixes:` tag. The upstream commit is `43a288219c8f`,
committed by David Sterba. `git merge-base --is-ancestor 43a288219c8f
v7.3.6` is false, so 7.3.6 does not already contain it.

**Step 3.3.** Recent `fs/btrfs/inode.c` history on this tree is
unrelated btrfs fixes. Nothing else has to land first. v1 of the patch
waited in `btrfs_cont_expand()`; v2, which was committed, moved the wait
into `btrfs_truncate_block()` so punch hole and zero range are covered
too. Standalone.

**Step 3.4.** Filipe Manana is a long-time btrfs developer. Qu Wenruo
reviewed it. David Sterba (`MAINTAINERS`, BTRFS FILE SYSTEM) merged it.

**Step 3.5.** `inode_dio_wait()`, `iomap_dio_complete()`, and
`file_check_and_advance_wb_err()` all exist on `v7.3.6`. The hunk
context matches `v7.3.6:fs/btrfs/inode.c` exactly. No prerequisite
commit.

## Phase 4: Mailing list

**Step 4.1.** `b4 dig` found the series:
- v1 (19 Nov 2026): wait inside `btrfs_cont_expand()` — https://patch.ms
  gid.link/a6b31fe34ababf35e0d9577589890ad637b09e20.1795104168.git.fdman
  ana@suse.com
- v2 (19 Nov 2026): wait moved to `btrfs_truncate_block()` — https://pat
  ch.msgid.link/4881e4e5790a35e6e14af30198f4c83ae063dd6a.1795106352.git.
  fdmanana@suse.com

v2 is what was committed. The commit subject was updated to name
`btrfs_truncate_block()`. Qu Wenruo replied the next day with `Reviewed-
by:` and no changes requested. No NAKs and no stable nomination in the
thread.

**Step 4.2.** Recipients were the author and `linux-
btrfs@vger.kernel.org`. The maintainer committed it.

**Step 4.3.** The sashiko.dev link is a JavaScript app; the report body
did not come back from a plain fetch. The failure mode in the message
matches the code: `dio_warn_stale_pagecache()` in `mm/filemap.c` calls
`errseq_set(&filp->f_mapping->wb_err, -EIO)` and logs "Possible data
corruption due to collision with buffered I/O". `btrfs_sync_file()` on
`v7.3.6` returns that error from `file_check_and_advance_wb_err()`.

**Step 4.4.** Two revisions, one patch. v2 is self-contained and is the
merged version.

**Step 4.5.** No stable-list discussion showed up in the thread. Lore
search via the page fetcher returned 403, so a separate stable-list
search was not completed. Nothing in the review argues against a
backport.

## Phase 5: Call paths

**Step 5.1.** The only modified function is `btrfs_truncate_block()`.

**Step 5.2.** Callers on `v7.3.6`, all in process context and under
`i_rwsem`:
- `btrfs_cont_expand()` from expanding `btrfs_setsize()`
  (`do_truncate()` holds `inode_lock`), extending writes
  (`btrfs_write_check()`), fallocate, and clone
- `btrfs_fallocate()` and `btrfs_punch_hole()` (`btrfs_inode_lock()`,
  which takes `inode_lock`)
- `btrfs_zero_range()` from fallocate, same lock
- `btrfs_truncate()` for a shrinking truncate, which already called
  `inode_dio_wait()` in `btrfs_setsize()` before this

Reflink reaches `btrfs_cont_expand()` only after
`btrfs_remap_file_range_prep()` → `generic_remap_file_range_prep()`,
which already waits (`fs/remap_range.c`). A second wait there is
redundant.

**Step 5.3.** After the wait, the function reserves data and metadata
space, gets and locks the folio, waits for writeback and ordered
extents, then zeroes and dirties the partial block.

**Step 5.4.** Reachable from `truncate`, `fallocate`
(`FALLOC_FL_PUNCH_HOLE` and `FALLOC_FL_ZERO_RANGE` included), and
extending writes. Any task that can write the file can race those with
`O_DIRECT` `IOCB_NOWAIT`/async writes. `v7.3.6` `btrfs_dio_write()` uses
`__iomap_dio_rw()` without `IOMAP_DIO_NO_INVALIDATE`. Async completion
returns `-EIOCBQUEUED`, then `iomap_dio_complete()` invalidates and only
then calls `inode_dio_end()`.

**Step 5.5.** The same wait is already used for shrinking truncate and
for reflink prep. This closes the expanding and hole-punch paths that
were missing it.

## Phase 6: This tree

**Step 6.1.** `v7.3.6` `btrfs_truncate_block()` does not call
`inode_dio_wait()`. Expanding `btrfs_setsize()` calls
`btrfs_cont_expand()` with no direct-IO wait; the shrinking side does
wait. `iomap_dio_complete()` and `dio_warn_stale_pagecache()` on this
tag match the race. The bug is in this tree.

**Step 6.2.** The pre-fix source at the tag matches the v2 hunk context.
Clean apply. No conflicting local edit of this sequence.

**Step 6.3.** No other commit on this tree adds that wait. Upstream
`43a288219c8f` is not an ancestor of `v7.3.6`.

## Phase 7: Subsystem

**Step 7.1.** Filesystem, btrfs. Important: every btrfs user, not every
kernel user.

**Step 7.2.** Actively maintained through 7.3. The missing wait is in
long-standing truncate/fallocate code, not in something added after
7.3.6 branched.

## Phase 8: Impact and risk

**Step 8.1.** Btrfs files that mix async direct writes with fallocate,
an expanding truncate, punch hole, zero range, or an extending write
that must zero a partial block. Databases and VM images do this.

**Step 8.2.** Needs an unaligned head or tail block plus an in-flight
async direct write whose completion invalidates that folio. A user who
can write the file can trigger it. No extra privilege.

**Step 8.3.** Failure is not an oops. It is a critical dmesg warning,
`wb_err` set to `-EIO`, and the next fsync failing. Invalidation failed
because the folio was dirty, which is the stale-page-cache collision the
warning calls possible data corruption: a later writeback of the zeroed
folio can overwrite the direct-IO data, or a buffered read can return
the cache instead of what direct IO wrote. Severity: high.

**Step 8.4.** Benefit is high for anyone who hits it: fsync stops
returning a false I/O error and the page cache is not dirtied under an
in-flight direct write. Risk is low: one wait, only on the partial-block
path, under a lock the API already requires, same pattern as the shrink
path already in this tree.

## Phase 9: Synthesis

For backporting: a real user-visible fsync `-EIO`, a stale-page-cache
warning that documents data-corruption risk, a one-call fix, maintainer
review, and the bug present on 7.3.6 with a clean context match.

Against: no `Tested-by` tag, and the trigger is a race rather than every
truncate. The race is the one the reporter hit, and the wait is the same
primitive this filesystem already trusts for shrinking truncate.

The bug-tracker page body itself was not readable (client-rendered). The
kernel side of the report was checked in this tree.

Stable rules:
1. Obviously correct and tested: PASS. The wait covers
   `inode_dio_end()`, which runs only after post-direct-write
   invalidation. Reviewed by Qu Wenruo and merged by David Sterba. No
   separate `Tested-by`.
2. Fixes a real bug: PASS. Reported race; fsync returns `-EIO`.
3. Important: PASS. False fsync failure and a failed page-cache
   invalidation after direct IO (high).
4. Small and contained: PASS. One call in one function.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS. `v7.3.6` has the buggy function and the
   same surrounding lines.

Not a device-id, quirk, devicetree, build, or documentation exception.
It is a straight filesystem race fix.

`inode_dio_wait()` in `btrfs_truncate_block()` stops async direct IO
completion from seeing a folio that this function just dirtied. On 7.3.6
that race still turns the next fsync into `-EIO` and logs a stale-page-
cache warning. The patch is small, uses a lock the callers already hold,
and applies as written.

Verification:
- [Phase 1] `git show -s 43a288219c8f` and `4edd2c9ab94b`: subject,
  Link, Reviewed-by Qu Wenruo, SOB Filipe Manana and David Sterba. No
  Fixes, Cc stable, Tested-by, or syzbot.
- [Phase 2] Diff is `inode_dio_wait(&inode->vfs_inode)` in
  `btrfs_truncate_block()` after the head/tail alignment checks and
  before `block_start` reservation. Working-tree lines 5066–5080 match
  that.
- [Phase 2] `mm/filemap.c` `dio_warn_stale_pagecache()` calls
  `errseq_set(&filp->f_mapping->wb_err, -EIO)` and prints the stale-
  page-cache critical message. `fs/btrfs/file.c` `btrfs_sync_file()`
  returns `file_check_and_advance_wb_err()`.
- [Phase 2] `fs/iomap/direct-io.c` `iomap_dio_complete()` invalidates,
  then `inode_dio_end()`, then optional `generic_write_sync()`.
  `inode_dio_wait()` documents that it must run under `i_rwsem`.
- [Phase 3] `git blame -L 5088,5105 v7.3.6 -- fs/btrfs/inode.c`:
  alignment logic from `8e4f21f2b13d6c` (2025), no dio wait. `git merge-
  base --is-ancestor 43a288219c8f v7.3.6` exit 1.
- [Phase 3] `git describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6.
- [Phase 4] `b4 dig -c 43a288219c8f -a`: v1 wait in
  `btrfs_cont_expand()`, v2 wait in `btrfs_truncate_block()`. `b4 dig
  -w`: To `linux-btrfs`. Mbox: Qu Wenruo `Reviewed-by`, no NAK.
- [Phase 4] curl of the sashiko.dev URL returned only the app shell.
  Report narrative not independently read.
- [Phase 4] Lore page fetch returned 403. Stable-list search not
  completed.
- [Phase 5] `git grep btrfs_truncate_block v7.3.6 -- fs/btrfs/*.c`:
  inode.c cont_expand and shrink truncate; file.c punch hole, zero
  range, fallocate. `do_truncate()` takes `inode_lock` before
  `notify_change`. `btrfs_inode_lock()` takes `inode_lock`.
  `generic_remap_file_range_prep()` calls `inode_dio_wait()` before
  clone.
- [Phase 5] `v7.3.6` `fs/iomap/direct-io.c` has `inode_dio_begin` and
  returns `-EIOCBQUEUED`. `v7.3.6` `fs/btrfs/direct-io.c` dio flags are
  `IOMAP_DIO_PARTIAL | IOMAP_DIO_FSBLOCK_ALIGNED` plus optional
  `IOMAP_DIO_BOUNCE`, not `IOMAP_DIO_NO_INVALIDATE`.
- [Phase 6] `git show v7.3.6:fs/btrfs/inode.c` `btrfs_setsize()`: expand
  path calls `btrfs_cont_expand()` with no `inode_dio_wait`; shrink path
  calls `inode_dio_wait()` after `truncate_setsize()`.
- [Phase 6] `v7.3.6` `btrfs_sync_file()` line with
  `file_check_and_advance_wb_err` confirmed.
- [Phase 7] `MAINTAINERS` BTRFS FILE SYSTEM maintainer is David Sterba.
- [Phase 8] Failure mode checked in code: warning plus mapping `wb_err`
  `-EIO` surfaced by fsync. Not a panic path.
- UNVERIFIED: full text of the sashiko.dev report; any stable-list
  thread beyond the linux-btrfs review.

**YES**

 fs/btrfs/inode.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 4a8fc72fc80de..71c0e5f5f6731 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -5083,6 +5083,22 @@ int btrfs_truncate_block(struct btrfs_inode *inode, u64 offset, u64 start, u64 e
 	if (!need_truncate_head && !need_truncate_tail)
 		goto out;
 
+	/*
+	 * Before zeroing the tail or head of the block, wait for any async
+	 * direct IO writes in progress to complete, otherwise if they complete
+	 * after we dirty the folio, they will trigger a warning when trying to
+	 * invalidate the page cache and call errseq_set() on the mapping (which
+	 * makes the next fsync fail with -EIO), because the folio is dirty:
+	 *
+	 * iomap_dio_complete()
+	 *    kiocb_invalidate_post_direct_write()
+	 *       invalidate_inode_pages2_range()
+	 *       dio_warn_stale_pagecache()
+	 *          --> calls errseq_set() making next fsync fail
+	 *          --> triggers warning
+	 */
+	inode_dio_wait(&inode->vfs_inode);
+
 	block_start = round_down(offset, blocksize);
 	block_end = block_start + blocksize - 1;
 
-- 
2.53.0

