Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874152;
	b=W64a6brxR6QzYO/9WuK4ahBezpncxmZML41CzqnOLlu81dmhQg3tcSHbBjDjTeVsRMk7
	 TEaSrEb7qB1Pxkyzf/PnGYlatatF/Q2XxEe++udeSequBRZyqJ7iB+na0R3SSNw/5YrXG
	 jzjK3b3P2VeV5H4UuHbIxkOFOCMf2XHN2Awh2GrM5Vd2MFkMcVpa0HiKCKUFLx+ZKAXIx
	 ekbgnQFYnOfOGsWxKEp9qGdR8Wz4jvPG325ivcJbW9qOIY9VP59qC5jodj2eSiJ4SKTwZ
	 TXxhv0bTvfdI9LTQNS9KpgMVpc1gKJVfK9CbFmOmLR4hp35do/bzzELehmCAIAdLQXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lIcKP7IH8kS7YUivcUho4b9BWcJKodefWQjo+pBrmcc=;
	b=JjvKRaW1U4J2m47ZOYa8mBRvVAdceiNBcppG+d99isay7MYaQM57Y7tPC1oKvdPmu3Ei
	 7j4MEY9Cd2DWNd3PTL11t+y3bfNEKbphk3Jps0imAXPs3eLxel88sapGutDW4kSdecgx6
	 jpxKfNfxg5DzXEJfaqX9G/dagbLWtMmwoEw3ts3rbg4HB2sZxXyjgDdF6gEmUFaCHoOwY
	 vXxW5X+9vdWA8flaARvuwO/kA8mMr8F8UfHWFPQehJjjTkGqGgGxaM4GLKhBZ5MEohLRX
	 HbeVlNzNy3z8PxlO7+RPoZXwSDBWvyxU4lEKo56aXeAbaz5tNsAEkUJ2ueIqp7lM1dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d54812mH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3722B6093EDD;
	Mon, 21 Dec 2026 17:29:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d54812mH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B791F008B4;
	Mon, 21 Dec 2026 17:29:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874151;
	bh=lIcKP7IH8kS7YUivcUho4b9BWcJKodefWQjo+pBrmcc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d54812mHLVEdBFfMq1v3ET0rmLhVl1tRthNheXge+zHos6miWGuPWWAe4O10qcgdQ
	 3QpciAC3QSFugNrR5iWeAMdh/+zgY2g+QEwNXyeYYutG7ndTdTXHPK9vPCxgLEXaHt
	 ZhsckwAWYS8fN7jEQFTfjlCftntDZISVbmifLrsrNRv8sMX20hBaEvMf6f2fYlf9ws
	 7NBE3vdxuQTZdkV8kLBSArpwts5yjNj2Ev+70ccusDLpREZay55N4zOUQiINuBh77Z
	 OiFdmCF5Hx0TbU96eppuxTsioV7CjTSJQsJoqWuzUIjCZCXNkGXpxAbR5A7mSiEwC0
	 rk+fXeulG+eKA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>,
	Alex <linuxkernel+co@alexs.space>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] btrfs: drop the link count of a subvolume inode when deleting the subvolume
Date: Mon, 21 Dec 2026 11:57:01 -0500
Message-ID: <20261221171316.1184659-506-sashal@kernel.org>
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

[ Upstream commit 016bbc403305b3d5d61e5a1b543bd69dc7c813c3 ]

When we delete a subvolume we don't drop the link count of the subvolume's
inode. This is harmless in general, however if someone is holding an open
file descriptor on the inode while and after the subvolume is deleted, the
subvolume will still be listed by btrfs-progs.

Example reproducer:

  $ cat test.sh
  #!/bin/bash

  DEV=/dev/sdi
  MNT=/mnt/sdi

  mkfs.btrfs -f $DEV
  mount $DEV $MNT

  btrfs subvolume create $MNT/sv

  echo "*** Setting up inotify ***"
  inotifywait -m $MNT/sv &
  sleep 1
  echo "*** Setup done ***"

  echo "*** Deleting subvolume ***"
  btrfs subvolume delete $MNT/sv
  echo "*** Subvolume deleted ***"

  echo "*** Sleeping and syncing ***"
  sleep 30
  btrfs filesystem sync $MNT

  echo "*** Listing subvolumes ***"
  btrfs subvolume list -d $MNT

  echo "*** Killing inotify and syncing ***"
  kill %1
  sleep 5
  btrfs filesystem sync $MNT

  echo "*** Listing subvolumes again ***"
  btrfs subvolume list -d $MNT
  echo "*** Done ***"

  umount $MNT

When running this, the first subvolume listing still shows the deleted
subvolume and inotify does not report the subvolume as deleted:

  $ ./test.sh
  (...)
  Create subvolume '/mnt/sdi/sv'
  *** Setting up inotify ***
  Setting up watches.
  Watches established.
  *** Setup done ***
  *** Deleting subvolume ***
  Delete subvolume 256 (no-commit): '/mnt/sdi/sv'
  /mnt/sdi/sv/ OPEN,ISDIR
  /mnt/sdi/sv/ CLOSE_NOWRITE,CLOSE,ISDIR
  *** Subvolume deleted ***
  *** Sleeping and syncing ***
  *** Listing subvolumes ***
  ID 256 gen 9 top level 0 path DELETED
  *** Killing inotify and syncing ***
  *** Listing subvolumes again ***
  *** Done ***

Fix this by dropping the subvolume's inode link count when we delete a
subvolume.

After this, running the reproducer gives us:

  $ ./test.sh
  (...)
  Create subvolume '/mnt/sdi/sv'
  *** Setting up inotify ***
  Setting up watches.
  Watches established.
  *** Setup done ***
  *** Deleting subvolume ***
  Delete subvolume 256 (no-commit): '/mnt/sdi/sv'
  /mnt/sdi/sv/ OPEN,ISDIR
  /mnt/sdi/sv/ CLOSE_NOWRITE,CLOSE,ISDIR
  /mnt/sdi/sv/ DELETE_SELF
  *** Subvolume deleted ***
  *** Sleeping and syncing ***
  *** Listing subvolumes ***
  *** Killing inotify and syncing ***
  *** Listing subvolumes again ***
  *** Done ***

The subvolume is no longer listed after deleting it while inotifywait is
running and inotifywait reports the deletion.

Reported-by: Alex <linuxkernel+co@alexs.space>
Link: https://lore.kernel.org/linux-btrfs/18e431317f832f21-26f56778@a-workstation/
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `016bbc403305` to the checked-out v7.3.6 tree.** A Syncthing
user reported that deleting a watched Btrfs subvolume removed its name
but left the subvolume pending cleanup until Syncthing released its
watch. The local source has the same missing link-count update. Both
hunks apply cleanly, and the author’s before-and-after test demonstrates
that the watcher receives `DELETE_SELF` and the deleted subvolume clears
while the watcher is still running. [User
report](https://lore.kernel.org/linux-
btrfs/18e431317f832f21-26f56778@a-workstation/) · [Final patch and test
output](https://lore.kernel.org/linux-btrfs/1b1749d57e2b5be1c47b04937f5d
7b9e2546c178.1793994629.git.fdmanana@suse.com/)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `btrfs` is the subsystem. The verb is “drop.” The intent
is to decrement the subvolume root inode’s link count when deletion
succeeds. |
| 1.2 Trailers | In order, `Reported-by: Alex
<linuxkernel+co@alexs.space>`, `Link: https://lore.kernel.org/linux-
btrfs/18e431317f832f21-26f56778@a-workstation/`, `Reviewed-by: Qu Wenruo
<wqu@suse.com>`, `Signed-off-by: Filipe Manana <fdmanana@suse.com>`,
`Reviewed-by: David Sterba <dsterba@suse.com>`, `Signed-off-by: David
Sterba <dsterba@suse.com>`. No `Fixes`, `Tested-by`, `Acked-by`, or
stable `Cc` trailer. |
| 1.3 Body | Before the fix, `btrfs subvolume list -d` still showed
`path DELETED` after a 30-second wait and a filesystem sync. The watch
received open and close events but missed `DELETE_SELF`. After the fix,
it received `DELETE_SELF` and the first listing was empty. The commit
gives no kernel version. The linked report identifies a CachyOS 7.3.0
build. |
| 1.4 Hidden fix | The subject describes a bookkeeping operation. Its
user-visible purpose is to deliver a missing deletion event and allow a
watched subvolume to finish cleanup. The commit supplies output for both
effects. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `fs/btrfs/inode.c`, **9 additions, 0 removals**, two
functions. |
| 2.2 Hunk behavior | In `btrfs_delete_subvolume()`, the `!ret` path now
calls `drop_nlink(inode)` immediately before `d_invalidate()`. In
`btrfs_evict_inode()`, a root-directory inode with zero Btrfs root
references takes the existing `out` cleanup path before per-inode
truncation. |
| 2.3 Mechanism | Btrfs already set the deleted tree’s root-reference
count to zero, but left the VFS inode link count at one. The VFS tests
`i_nlink == 0` **and** an empty dentry-alias list before sending the
self-deletion event and clearing marks. A surviving inotify mark can pin
the inode, delaying dead-root cleanup. [Btrfs
deletion](/home/sasha/linux-cve/fs/btrfs/inode.c:4838) · [VFS
notification condition](/home/sasha/linux-cve/fs/dcache.c:459) |
| 2.4 Quality and risk | Both changes belong together. Dropping the last
link makes the old positive-link eviction shortcut inapplicable. The
second hunk preserves the appropriate cleanup for the deleted root,
whose B-tree is dropped as a whole. Its checks cover both the root-
directory object ID and zero root references. Both deletion callers hold
the target inode lock. [Local eviction path](/home/sasha/linux-
cve/fs/btrfs/inode.c:5623) · [Deleted-tree cleanup](/home/sasha/linux-
cve/fs/btrfs/transaction.c:2701) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | `76dda93c6ae2` introduced the destroy ioctl
with the missing decrement and the positive-link eviction shortcut. It
first reached v2.6.32, verified by release-tag ancestry and the original
code. `f60a2364a4ee` later extracted the shared deletion helper. This
dates the code defect. The directly verified runtime report is from
7.3.0. |
| 3.2 Fixes target | No `Fixes` trailer to follow. Inspection of
`76dda93c6ae2` independently established the origin, and `git merge-base
--is-ancestor` confirmed it is in local `HEAD`. |
| 3.3 Related history | `a79a464d5675` made empty-subvolume `rmdir()`
use this path. `3324d0547861` changed deletion locking and
`b7b1167c3635` simplified eviction exits. The current bodies retain the
defect. The recent file history showed no prerequisite in an adjacent
patch. |
| 3.4 Author | Filipe Manana is a regular Btrfs contributor. The path-
limited author log includes inode, xattr, and other filesystem fixes.
Local `MAINTAINERS` names reviewer David Sterba as Btrfs maintainer.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:5675) |
| 3.5 Dependencies | The local tree provides `drop_nlink()`,
`btrfs_ino()`, `BTRFS_FIRST_FREE_OBJECTID`, `btrfs_root_refs()`, and the
common eviction exit. The fix stands alone. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` found v1, v2, and v3. V1 put the
decrement in a helper also used by rename. V2 moved it into the ioctl
after review identified a rename `BUG_ON()` concern. V3 put it in the
shared deletion path to cover `rmdir()` and added the eviction guard. V3
was the latest revision found. Its executable changes match the commit.
A comment was reworded. [Revision notes](https://lore.kernel.org/linux-b
trfs/1b1749d57e2b5be1c47b04937f5d7b9e2546c178.1793994629.git.fdmanana@su
se.com/) |
| 4.2 Recipients and reviewers | `b4 dig -w` identified
`fdmanana@kernel.org` and `linux-btrfs@vger.kernel.org`. Qu Wenruo
reviewed v3 and suggested a named helper for the root-directory
predicate as a future cleanup. David Sterba’s review and sign-off appear
in the commit. No outstanding objection appeared in the retrieved
thread. [Qu’s review](https://lore.kernel.org/linux-
btrfs/18b6b846-6af3-4c77-ad3e-4f203dc86fea@gmx.com/) |
| 4.3 Bug report | One independent reporter, Alex, observed the problem
with Syncthing and reproduced it with `inotifywait`. Alex reported
missing `IN_DELETE_SELF` and `IN_IGNORED`, and the same behavior with
`rmdir()` on an empty subvolume. Releasing the watch allowed cleanup.
[Original report](https://lore.kernel.org/linux-
btrfs/18e431317f832f21-26f56778@a-workstation/) |
| 4.4 Series | Three revisions of one patch. Neither earlier revision
needs to be applied. |
| 4.5 Stable discussion | Searches of the stable archive by patch
subject and by `subvolume` with `inotify` returned no matches. The
retrieved review contained no stable nomination or stable-specific
objection. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `btrfs_delete_subvolume()` and `btrfs_evict_inode()`.
|
| 5.2 Callers | `btrfs_ioctl_snap_destroy()` and the empty-subvolume
branch of `btrfs_rmdir()` call the deletion helper.
`btrfs_evict_inode()` is the Btrfs `.evict_inode` callback invoked by
VFS eviction. [Destroy ioctl](/home/sasha/linux-
cve/fs/btrfs/ioctl.c:2451) · [Btrfs rmdir](/home/sasha/linux-
cve/fs/btrfs/inode.c:4897) · [Eviction registration](/home/sasha/linux-
cve/fs/btrfs/super.c:2535) |
| 5.3 Callees | Deletion calls `btrfs_unlink_subvol()`, zeroes the
tree’s root references, ends the transaction, invalidates the dentry,
and prunes aliases. Ordinary zero-link eviction can call
`btrfs_truncate_inode_items()`. The new guard takes the exit that still
calls `btrfs_remove_delayed_node()` and `clear_inode()`. |
| 5.4 Reachability | Both destroy ioctl variants and `rmdir()` reach the
fix. On last-alias teardown, `dentry_unlink_inode()` checks the link
count, then `fsnotify_inoderemove()` sends `FS_DELETE_SELF` and clears
the marks. When the last inode leaves a zero-reference Btrfs root, Btrfs
can queue that root for cleanup. A separately held directory descriptor
can still delay last-alias teardown. The author’s demonstrated result is
for an inotify watch. [fsnotify removal](/home/sasha/linux-
cve/include/linux/fsnotify.h:310) · [Dead-root
queuing](/home/sasha/linux-cve/fs/btrfs/inode.c:5865) |
| 5.5 Similar paths | Ordinary `btrfs_unlink_inode()` already decrements
the link count after successful unlink. Rename and exchange also use
`btrfs_unlink_subvol()`, confirming the review concern about placing the
decrement there. [Ordinary unlink](/home/sasha/linux-
cve/fs/btrfs/inode.c:4497) · [Subvolume rename](/home/sasha/linux-
cve/fs/btrfs/inode.c:8722) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected checkout | `git describe HEAD` returned **v7.3.6**,
commit `1a0388846138`. Its successful deletion path goes directly to
`d_invalidate()` with the link count still positive. Its eviction
function lacks the companion guard. [Deletion site](/home/sasha/linux-
cve/fs/btrfs/inode.c:4888) · [Eviction site](/home/sasha/linux-
cve/fs/btrfs/inode.c:5645) |
| 6.2 Backport difficulty | **Clean apply.** `git apply --check
--verbose` accepted both upstream hunks with a 15-line offset each,
including with the supplied 20 lines of context. No edits are needed. |
| 6.3 Equivalent fix | Inspection of both function bodies and the path-
limited history found no equivalent fix. The local source file matched
`HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, filesystem-specific. Both changes are
in Btrfs. The VFS and fsnotify code explain the effect but require no
changes. |
| 7.2 Activity | The latest 20 non-merge commits under `fs/btrfs`
included recent inode, extent, qgroup, and deletion fixes. Blame and the
original ioctl show that this particular omission is longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Btrfs users deleting watched subvolumes,
with a documented Syncthing case. The demonstrated configuration
requires Btrfs and userspace inotify support. |
| 8.2 Trigger and privileges | A watch persists across successful
deletion of the subvolume root. No timing race was needed in either
published account. An unprivileged user with sufficient directory
permissions can use `rmdir()` on an empty subvolume. Unprivileged use of
the destroy ioctl additionally requires `user_subvol_rm_allowed` and its
permission checks. Frequency in deployed systems is unknown. [VFS
permissions](/home/sasha/linux-cve/fs/namei.c:5493) · [Ioctl
permissions](/home/sasha/linux-cve/fs/btrfs/ioctl.c:2406) |
| 8.3 Severity | **MEDIUM.** The watcher misses the deletion event, and
the deleted subvolume can remain pending cleanup for the lifetime of the
watch. The evidence establishes a filesystem lifecycle defect. Neither
the report nor the test describes a crash, corruption, or security
impact. |
| 8.4 Trade-off | **Moderate benefit, low regression risk.** The fix
restores observable behavior for a real workload. The decrement is
confined to successful deletion, and the companion guard preserves
whole-tree cleanup. The principal risk identified in review,
decrementing a still-live subvolume during rename, was addressed before
the final revision. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting is the matching defect in
v7.3.6, an independent application-level report, the author’s before-
and-after test, subsystem review, and a clean application of both hunks.
The limiting factors are the filesystem-specific scope and the lack of a
local runtime test. The available evidence does not establish how many
installations are affected.

**9.2 Record:** The local stable rules accept a demonstrated bug that
bothers users. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS.** The local VFS predicate
explains the failure. The author demonstrated the corrected event and
completed cleanup. |
| 2. Real user-facing bug | **PASS.** Independently reported with
Syncthing and reproduced with `inotifywait`. |
| 3. Important issue | **PASS.** A persistent watch can prevent deleted-
subvolume cleanup and deprive the watcher of its deletion event. |
| 4. Small and contained | **PASS.** Nine additions in two functions in
one file. |
| 5. No new feature or API | **PASS.** Uses existing inode accounting,
notification, and cleanup interfaces. |
| 6. Applies to this tree | **PASS.** Both hunks passed the local
applicability check without adjustment. |

**9.3 Record:** No exception category applies. This qualifies as a
filesystem correctness fix.

**9.4 Record:** Take the complete two-hunk commit for v7.3.6. The
eviction guard is part of the fix.

### Verification

- **Phase 1.** Located the exact non-merge commit in `origin/master`,
  read its full message and trailers, and matched its before/after blob
  IDs to the supplied diff. The older local `master` lookup had returned
  no candidate.
- **Phase 2.** Inspected the full upstream diff, `--numstat`, and both
  local function bodies. Confirmed nine additions, the success
  condition, the two-part eviction predicate, and common cleanup. `git
  diff --check` passed.
- **Phase 3.** Ran bounded blame on both changed regions, inspected the
  original destroy ioctl and historical VFS link-count check, and tested
  release-tag and `HEAD` ancestry. Checked path-limited file, function,
  and author history plus `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Direct WebFetch
  failed and direct HTTP GET returned 403. Recovered and read the patch
  and report threads through `b4` and `lei`. Compared v3 against the
  commit after their patch IDs differed and verified the sole changed
  addition was comment wording. Confirmed the stable archive returned
  “No results found” for the targeted searches and returned messages for
  a control query.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source reads to trace ioctl dispatch, `rmdir`, inode locking,
  dentry teardown, mark pinning and removal, VFS eviction, and Btrfs
  dead-root cleanup. An initial search included a nonexistent
  `fs/notify/inode_mark.c` path. The relevant implementation was
  verified in `fs/notify/mark.c` and `fs/notify/fsnotify.c`.
- **Phase 6.** Verified the tag, `HEAD`, Makefile version, candidate
  ancestry, clean target file, and absence of both changes. Ran read-
  only application checks at standard and 20-line context. Both passed.
- **Phase 7.** Checked subsystem ownership, filesystem scope, and the
  latest 20 non-merge Btrfs commits in this tree.
- **Phase 8.** Checked Btrfs and inotify configuration, ioctl privilege
  and mount-option checks, and VFS `rmdir()` permissions. The severity
  assessment uses the observed missing events and delayed cleanup.
- **Phase 9.** Read the checkout’s stable rules and checked all six
  criteria. **Unverified locally:** no patched runtime or build test was
  performed. The workspace `.config` disables Btrfs and the running
  kernel differs from the target. Runtime evidence comes from the
  published report and author test.

**YES**

 fs/btrfs/inode.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 4498cf3994fbc..705e6b0635c96 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -4870,6 +4870,7 @@ int btrfs_delete_subvolume(struct btrfs_inode *dir, struct dentry *dentry)
 out_up_write:
 	up_write(&fs_info->subvol_sem);
 	if (!ret) {
+		drop_nlink(inode);
 		d_invalidate(dentry);
 		btrfs_prune_dentries(dest);
 		ASSERT(dest->send_in_progress == 0);
@@ -5629,6 +5630,14 @@ void btrfs_evict_inode(struct inode *inode)
 	if (is_bad_inode(inode))
 		goto out;
 
+	/*
+	 * For a deleted subvolume we drop the link count to 0 and we don't need
+	 * to truncate items in its btree (which is dropped all at once).
+	 */
+	if (btrfs_ino(BTRFS_I(inode)) == BTRFS_FIRST_FREE_OBJECTID &&
+	    btrfs_root_refs(&root->root_item) == 0)
+		goto out;
+
 	if (test_bit(BTRFS_FS_LOG_RECOVERING, &fs_info->flags))
 		goto out;
 
-- 
2.53.0

