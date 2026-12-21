Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874991;
	b=Mj4VVBBoPYkt4SPsKfKNTg/z2eTR1iVn/3XfweJtfqZoS5j1EjeheTO0vaR9mqhMCUhr
	 9wtkfCv4WNksRtmN1fV6q3oJqSUoUgw7KRnJ/g8hp3+TsxE7ZpcSKE/Qx33g8dFHeDjZX
	 BwTrolNcOOPkcSkr4AyakKVuIfMTdHb7YrSuypinyMrF+3QDs/kQw7nBSIuI0wDXfOJwJ
	 h/xbobHEEKAhzxsYOF0WaCiy7K++cU7cyFpjWPeuDGnJ+KX2zfppEkJA4uAfiV/mSBIeT
	 GI/1VkOyUbd9Gn5FPgThsp0pkzCjcESb3GZM6fmbFR2sfGISiFtbq15I114eAEksSCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pE+cVJYFUHVKHB6P1pG7vq+a8ZhcByoA3Km5TZRPLl8=;
	b=B3lXNEwDoWwL0ZbS8hXnK+205JnfIKm5BuklreWlT5hXyHdYPfedElDpvNzhaEfd17h4
	 UxBensoJCB4V+Pmr7ci8amQYr5VPOQhkTLa+wVSAIRp2BXI5tcbSiWbhJth8mgljGhVN7
	 tozr+LnXPu0WpR80GH5oc+bNyHWDL4Vq/6LUrMyYfxrwJXTed4q0ry/91UlZ3jbueIb+X
	 CWMVO3uWkEhTqXoSi/+PZFl8KdStzTpDSY5wrPBmviLv1LMGABgmoZDqLftk8J5LcKFGm
	 sNN0Hm7zaT3hGzPtnDLb/ys7aj+byV6msPloT3FSZAG7+9dtpXXFeAfd4VP9efESGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBB7hCLZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910D460C6555;
	Mon, 21 Dec 2026 17:43:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WBB7hCLZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B20E1F000E8;
	Mon, 21 Dec 2026 17:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874991;
	bh=pE+cVJYFUHVKHB6P1pG7vq+a8ZhcByoA3Km5TZRPLl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WBB7hCLZwug0SWVKPGsXZTaeg9bNU420hE5LduTvXNUiEiSF4RfP3zC/lfNjpAXhU
	 3xLiSUAQSOAi+W4IMtaYzZXYBreH2Bc9PPhgn8FKq5jIQ56hLA/akyyYNwBPx37DZL
	 p8SOVhso7SngukhZGlNFkSNXzivvhOzCptS6Mjx+mlK05nhJmm1D9LjyvLHQZkB6EL
	 fceMfnc5s190eUm/5GPT3CVqmUza/pXwXiQGhdJFhLaAAywYC0zThubJ4eH99bkgCb
	 rnk2AcP9k5tbLNu+8sl2COX2DybQc0qhbLB7BK6bz4ZBJ5QF4NIzlG5iwlroADTZ3F
	 VYpdiXkbBNfUw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sanan Hasanov <sanan.hasanov@ucf.edu>,
	syzbot+e353ad4408c4f9fac965@syzkaller.appspotmail.com,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] minix: restore uptodate on bitmap buffers before redirtying them
Date: Mon, 21 Dec 2026 12:04:55 -0500
Message-ID: <20261221171316.1184659-980-sashal@kernel.org>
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

From: Sanan Hasanov <sanan.hasanov@ucf.edu>

[ Upstream commit 60e23b13980bbc950655ba3f0e819180aa82a8aa ]

The inode and zone bitmap buffers are read once at mount time and stay
pinned in sbi->s_imap[] and sbi->s_zmap[] until unmount. Their in-memory
contents are the authoritative copy of the allocation state.

If writeback of one of these buffers fails, the buffer write completion
handler marks a write I/O error and clears BH_Uptodate. The next bitmap
update then calls mark_buffer_dirty() on a buffer that is no longer
uptodate and trips:

  WARNING: fs/buffer.c:991 at mark_buffer_dirty+0x299/0x410
  ...
   minix_free_block fs/minix/bitmap.c
   free_data fs/minix/itree_common.c:272 [inline]
   truncate fs/minix/itree_common.c:321 [inline]
   V1_minix_truncate+0x310/0x10c0 fs/minix/itree_v1.c:61
   minix_evict_inode+0x1c9/0x260 fs/minix/inode.c:52
   evict+0x624/0xb50 fs/inode.c:822
   minix_mkdir+0xdc/0x120 fs/minix/namei.c:136

syzbot hits this by shrinking the loop device under a mounted minix
filesystem so that bitmap writeback fails, then letting a failed mkdir
evict the new inode and free its blocks.

Since the buffer data is still valid, do what ext2 and ext4 do for their
long-lived superblock buffers: clear the write I/O error and set the
buffer uptodate again before dirtying it, so the bitmap is written out
again on the next writeback. Do this under the buffer lock so it cannot
interleave with a write that is still in flight and about to fail. The
original failure has already been logged and recorded in the block
device mapping by mark_buffer_write_io_error(), so clearing the per-buffer
flag does not hide it.

Reported-by: syzbot+e353ad4408c4f9fac965@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=e353ad4408c4f9fac965
Signed-off-by: Sanan Hasanov <sanan.hasanov@ucf.edu>
Link: https://patch.msgid.link/20261019013645.40834-1-sanan.hasanou@gmail.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this commit (upstream 60e23b13980bb) to v7.3.6:
a syzbot-reported warning, a 26-line fix in one file, and it applies
cleanly.

## Phase 1: Commit message forensics
**Step 1.1.** Record: [minix] [restore] [mark the pinned inode/zone
bitmap buffers uptodate again before redirtying them after a failed
writeback]. "Restore" here means fixing a broken state, so this is a bug
fix.

**Step 1.2.** Record: tags present:
- `Reported-by: syzbot+e353ad4408c4f9fac965`
- `Closes:` link to the syzkaller report
- the author's `Signed-off-by:` (Sanan Hasanov)
- `Link:` to the patch.msgid submission
- `Signed-off-by:` Christian Brauner (VFS maintainer)

There are no Fixes:, Cc: stable, Tested-by or Reviewed-by tags. That is
expected for this review.

**Step 1.3.** Record: the inode and zone bitmap buffers are read at
mount and stay pinned in `s_imap[]`/`s_zmap[]`. A failed writeback calls
`mark_buffer_write_io_error()` and `clear_buffer_uptodate()`. The next
bitmap update then calls `mark_buffer_dirty()` on a buffer that is not
uptodate, which fires `WARN_ON_ONCE(!buffer_uptodate(bh))`
(fs/buffer.c:991). The message includes a full stack trace through
evict, truncate and `minix_free_block`.

**Step 1.4.** Record: this is an explicit fix, not a disguised one.

## Phase 2: Diff analysis
**Step 2.1.** Record: one file, fs/minix/bitmap.c, +22/-4. It adds a
static helper `minix_mark_bitmap_dirty()` and changes four call sites:
`minix_free_block`, `minix_new_block`, `minix_free_inode` and
`minix_new_inode`. Scope: a surgical fix in a single file.

**Step 2.2.** Record:
- **Before:** a plain `mark_buffer_dirty(bh)` on a buffer that may have
  lost BH_Uptodate.
- **After:** under `lock_buffer`, if the buffer is not uptodate, clear
  BH_Write_EIO and set BH_Uptodate, then dirty it and unlock.
- The memory copy is authoritative, so setting uptodate again is
  correct.

**Step 2.3.** Record: category is (g) logic / error-recovery handling.
- It stops the WARN on every later bitmap update after a write error.
- It brings the buffer state back in line, so the next writeback writes
  the bitmap again.

**Step 2.4.** Record: the fix is obviously correct and follows the
existing ext2 pattern. In fs/ext2/super.c:1239-1252,
`ext2_clear_super_error` does the same `clear_buffer_write_io_error`
plus `set_buffer_uptodate` on its long-lived superblock buffer.
- The regression risk is `lock_buffer()`, which can sleep.
- I checked all four call sites. Each one runs after
  `spin_unlock(&bitmap_lock)`, and the itree callers run outside
  `pointers_lock`: `splice_branch` calls free after `write_unlock`, and
  `truncate`/`free_data`/`free_branches` hold no lock.
- The error is not lost: `mark_buffer_write_io_error()` has already
  recorded it in the mapping with `mapping_set_error`.

## Phase 3: Git history
**Step 3.1.** Record: the `mark_buffer_dirty(bh)` lines in bitmap.c date
back to `^1da177e4c3f41` (2.6.12-rc2). The WARN in `mark_buffer_dirty`
came in with 787d2214c19bcc (2007). The bug is old and present in this
tree.

**Step 3.2.** Record: there is no Fixes: tag. The bug is a long-standing
interaction between old code and the buffer layer.

**Step 3.3.** Record: upstream has a few later minix commits:
- ff4e824eba982
- ccb8bbf93985d
- 1037134824e9d
- fc9577079df8a

None of them is a prerequisite. The fix stands alone; `b4 dig -a` shows
a single v1 patch.

**Step 3.4.** Record: this is the author's only commit under fs/ in
origin/master. The maintainer applying it (Brauner) carries the weight.

**Step 3.5.** Record: the fix uses only `lock_buffer`, `unlock_buffer`,
`buffer_uptodate`, `clear_buffer_write_io_error`, `set_buffer_uptodate`
and `mark_buffer_dirty`, all long-standing. There are no dependencies.
`git apply --check` succeeds on v7.3.6.

## Phase 4: Mailing list
**Step 4.1.** Record: `b4 dig` found
https://patch.msgid.link/20261019013645.40834-1-sanan.hasanou@gmail.com,
v1 only. Brauner replied "Applied to the vfs.fixes branch", so the
maintainer treats it as a fix. There were no NAKs or objections.

**Step 4.2.** Record: Brauner, Jan Kara, Al Viro, linux-fsdevel and LKML
were all on the recipient list.

**Step 4.3.** Record: the syzbot report "[syzbot] [fs?] WARNING in
V1_minix_truncate (2)" is against v7.3-rc6 (b88c841d1164). syzbot later
found a C reproducer on 58161ead29e5. The console shows "IO error
syncing minix inode" followed by `!buffer_uptodate(bh)` at
fs/buffer.c:991.

**Step 4.4.** Record: no series; standalone.

**Step 4.5.** Record: a lei search of the stable list found no specific
discussion; the only hits were unrelated release announcements.

## Phase 5: Code semantics
**Step 5.1.** Record: `minix_free_block`, `minix_new_block`,
`minix_free_inode`, `minix_new_inode`, plus the new helper.

**Step 5.2.** Record: callers:
- **Block bitmap functions:** `alloc_branch`, `splice_branch`,
  `free_data` and `free_branches` in itree_common.c, reached from
  get_block (write path) and truncate.
- **`minix_new_inode`:** create, mknod, symlink and mkdir in namei.c.
- **`minix_free_inode`:** `minix_evict_inode`.

**Step 5.3.** Record: the callees are plain buffer-head flag helpers. No
allocation is involved.

**Step 5.4.** Record: the path is `mkdirat` → `vfs_mkdir` →
`minix_mkdir` → `iput` → `evict` → `minix_evict_inode` →
`V1_minix_truncate` → `free_data` → `minix_free_block`. It is reachable
from syscalls on a mounted minix fs after any bitmap write failure.
Mounting minix needs CAP_SYS_ADMIN.

**Step 5.5.** Record: ext2 already uses the same pattern for its
superblock buffer.

## Phase 6: Local tree
**Step 6.1.** Record: the tree is v7.3.6 (Makefile 7.3.6). All four call
sites exist exactly as in the diff context. The trace line numbers match
this tree: buffer.c:991 is the WARN, and namei.c:136 is the `iput` on
`minix_mkdir`'s error path.

**Step 6.2.** Record: applies cleanly (`git apply --check` → APPLY_OK).

**Step 6.3.** Record: no earlier or alternative fix is in this tree.

## Phase 7: Subsystem
**Step 7.1.** Record: fs/minix is a peripheral filesystem, but it gets a
steady stream of syzbot fixes.

**Step 7.2.** Record: the subsystem is mature with low activity, so the
bug is long-standing.

## Phase 8: Impact and risk
**Step 8.1.** Record: users who mount minix filesystems.

**Step 8.2.** Record: any bitmap writeback I/O error, such as a shrunk
loop device, a pulled USB stick or a transient media error, followed by
a bitmap update. syzbot reproduces it reliably with a C reproducer. It
needs privileges to mount.

**Step 8.3.** Record:
- A WARN on every boot-lifetime where this happens; it is a panic when
  `panic_on_warn` is set, which syzbot and some hardened setups use.
- Without the fix, the bitmap buffer also stays not-uptodate with
  BH_Write_EIO set, so its later state is inconsistent.

Severity: MEDIUM.

**Step 8.4.** Record: benefit is moderate: it fixes a syzbot-
reproducible WARN and restores correct buffer state. Risk is very low:
22 lines in one file with a known-good pattern, and the call contexts
allow sleeping. The ratio is favorable.

## Phase 9: Synthesis
**Step 9.1.** Record:
- **For:** syzbot report with a C reproducer; small, obviously correct
  fix; applied to vfs.fixes by the maintainer; mirrors ext2; clean
  apply; the bug has existed since 2.6.12.
- **Against:** minix is niche; the failure is a WARN rather than an
  oops; triggering it needs mount privileges plus an I/O error.
- **Unresolved:** I did not trace whether bdev writeback writes a not-
  uptodate dirty buffer, or whether a later read could overwrite the in-
  memory bitmap. This does not drive the decision.

**Step 9.2.** Record:
1. **Obviously correct and tested:** PASS. Maintainer-applied, ext2
   precedent, syzbot reproducer.
2. **Real bug:** PASS. syzbot report on v7.3-rc6.
3. **Important:** PASS (borderline). It is a WARN, which becomes a panic
   with `panic_on_warn`, plus inconsistent bitmap buffer state after an
   I/O error.
4. **Small and contained:** PASS. +22/-4 in one file.
5. **No new features or APIs:** PASS. Only a static helper is added.
6. **Applies to this tree:** PASS. Clean apply.

**Step 9.3.** Record: none of the exception categories applies; this is
a plain bug fix.

**Step 9.4.** The fix is a small, surgical correction for a syzbot-
reproducible warning, accepted on the maintainer's fixes branch. It
applies cleanly to this tree, has no prerequisites and carries minimal
risk.

## Verification
- [Phase 1] Read the upstream commit 60e23b13980bb (origin/master): its
  tags are syzbot Reported-by, Closes, Link, and Brauner's SoB.
- [Phase 2] Diff: +22/-4 in fs/minix/bitmap.c across the four call
  sites. The ext2 equivalent is at fs/ext2/super.c:1239-1252.
- [Phase 2] fs/buffer.c in this tree: line 991 is
  `WARN_ON_ONCE(!buffer_uptodate(bh))`. `bh_end_write` (lines 209-210)
  and the async write end (lines 414-415) call
  `mark_buffer_write_io_error` and then `clear_buffer_uptodate`.
- [Phase 2] Locking: `bitmap_lock` is released before each dirty call.
  In itree_common.c, `splice_branch` frees after `write_unlock`, and
  `truncate`/`free_data`/`free_branches` hold no lock. `lock_buffer` is
  safe at every site.
- [Phase 3] git blame: the `mark_buffer_dirty` calls date to
  `^1da177e4c3f41` and the WARN to 787d2214c19bcc (2007).
- [Phase 3] `git log v7.3..origin/master -- fs/minix/` shows no
  prerequisites.
- [Phase 4] `b4 dig -a`: only v1 exists. `b4 dig -w`: Brauner, Kara,
  Viro and fsdevel were included. The saved mbox shows Brauner's
  "Applied to the vfs.fixes branch".
- [Phase 4] lei: the syzbot report against v7.3-rc6 includes the trace
  and a C reproducer on 58161ead29e5.
- [Phase 4] lei on the stable list: no specific discussion found.
- [Phase 6] `git describe` gives v7.3.6, and `git apply --check`
  succeeds. The trace line numbers (namei.c:136 `iput`, buffer.c:991)
  match this tree.
- UNVERIFIED: the effect of a dirty, not-uptodate bitmap buffer on later
  bdev writeback or reads. It is not used in the decision.

**YES**

 fs/minix/bitmap.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/fs/minix/bitmap.c b/fs/minix/bitmap.c
index deac05472befc..3d5691111183d 100644
--- a/fs/minix/bitmap.c
+++ b/fs/minix/bitmap.c
@@ -39,6 +39,24 @@ static __u32 count_free(struct buffer_head *map[], unsigned blocksize, __u32 num
 	return sum;
 }
 
+/*
+ * The bitmap buffers stay pinned for the lifetime of the mount and their
+ * in-memory contents are authoritative.  A failed writeback clears
+ * BH_Uptodate on them, so restore it before redirtying the buffer instead
+ * of tripping the warning in mark_buffer_dirty().  The buffer lock keeps
+ * this from racing with a write that is still in flight.
+ */
+static void minix_mark_bitmap_dirty(struct buffer_head *bh)
+{
+	lock_buffer(bh);
+	if (!buffer_uptodate(bh)) {
+		clear_buffer_write_io_error(bh);
+		set_buffer_uptodate(bh);
+	}
+	mark_buffer_dirty(bh);
+	unlock_buffer(bh);
+}
+
 void minix_free_block(struct inode *inode, unsigned long block)
 {
 	struct super_block *sb = inode->i_sb;
@@ -64,7 +82,7 @@ void minix_free_block(struct inode *inode, unsigned long block)
 		printk("minix_free_block (%s:%lu): bit already cleared\n",
 		       sb->s_id, block);
 	spin_unlock(&bitmap_lock);
-	mark_buffer_dirty(bh);
+	minix_mark_bitmap_dirty(bh);
 	return;
 }
 
@@ -83,7 +101,7 @@ int minix_new_block(struct inode * inode)
 		if (j < bits_per_zone) {
 			minix_set_bit(j, bh->b_data);
 			spin_unlock(&bitmap_lock);
-			mark_buffer_dirty(bh);
+			minix_mark_bitmap_dirty(bh);
 			j += i * bits_per_zone + sbi->s_firstdatazone-1;
 			if (j < sbi->s_firstdatazone || j >= sbi->s_nzones)
 				break;
@@ -216,7 +234,7 @@ void minix_free_inode(struct inode * inode)
 	if (!minix_test_and_clear_bit(bit, bh->b_data))
 		printk("minix_free_inode: bit %lu already cleared\n", bit);
 	spin_unlock(&bitmap_lock);
-	mark_buffer_dirty(bh);
+	minix_mark_bitmap_dirty(bh);
 }
 
 struct inode *minix_new_inode(const struct inode *dir, umode_t mode)
@@ -252,7 +270,7 @@ struct inode *minix_new_inode(const struct inode *dir, umode_t mode)
 		return ERR_PTR(-ENOSPC);
 	}
 	spin_unlock(&bitmap_lock);
-	mark_buffer_dirty(bh);
+	minix_mark_bitmap_dirty(bh);
 	j += i * bits_per_zone;
 	if (!j || j > sbi->s_ninodes) {
 		iput(inode);
-- 
2.53.0

