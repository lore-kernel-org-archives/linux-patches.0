Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874267;
	b=MQeDSASaQwEZkGNtFEHSy83xAmXUGg/a1fK5OcU/dEHHY/QYRYlvPnSNm1H3sX+dUkta
	 lF1emN0imhWzJHkgyvTxdm1n3ca/7pVf2YXB/H+rSH+D8VrmpFPF+WzdrqKZ7iW/Zbwvx
	 oRX69T9lLl3eSLBSXdcezcW2kPu4Qbq7CA/vwxjRMzb2p4XPu3P0SI4jiIOIRG74icAo/
	 Qx5C+mslQgzaXf3umUtsTDCxtkthJLohTfV23EcdeWD0nt2iJo4kw2dGLFSBYppKV9SxA
	 yocoKCU2g5gp5gHqyQSfa6KZE3jZzVxAYXkmiQhgq/6wdnhF5f3YT/eWbyZBAzKdMzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=im3VreUFnYC/z8K+2UJVnCVYajVhCu0168DMnSgKlTI=;
	b=RziuIGkb4NC2PtaySuSobtJQRqw2+OFoqjQShZzls7YKi7dToInN5IdAw99Y91gSoQrq
	 ykyuQ7XG1+kEXN5nkNBXdWG2TNyi+fXOpkipKZEDTLlm5fE8iRPbFYPWYeTk1kwkiTpCi
	 IPa+nMRGF6M9vdqRoxlZgezoNOPjNvpwL9mmmZdSKdo+EM9FtuOjtxJdZT0h+lk2QRGCW
	 MPl5CcmDu4z9TBpwEuV4EIooZTKEJIBxZAJpLN212nUSzzaC2lQgDPalZgMzmRj08fT+t
	 I/nFuL5sEXGbsz+3dGQhbji1cYXQKBAMrXtSqZBDXDMPfmCmdCx1DjsT7+aSpuu93uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QHC/5CMy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF94606A64D;
	Mon, 21 Dec 2026 17:31:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QHC/5CMy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57F231F00AC4;
	Mon, 21 Dec 2026 17:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874267;
	bh=im3VreUFnYC/z8K+2UJVnCVYajVhCu0168DMnSgKlTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QHC/5CMyw7IHHobPuV6dNgxn6lOEmdNOs0hNrPoIf8roq/6uHTgHuPfcGdSSRqztI
	 /I7d8x6cwUDIcH/fb5NsygBHGcJtr7CtTAi//VHytubwOFeBkHe+xAzgykgLJH80hX
	 7xTa/VJJp8oQCsqRCaJNCBfkZhL8U1Qk6NRBkOQ1o0Xk/cW8DR/ZUQEIzx7urIECg1
	 xQz/TgvDyQhp3ykMtgzJ0veOGM8N/UlXo70G92EmJmixl0auqgAqROdi6wuNrCT/Zg
	 27Toe6WwNCePo9tBYQlk+9B9XyOwAGTcIZB9elTsfPgymWY+xETACfJxx6MYcMG6y9
	 AH0+YL3B+Vqmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] btrfs: defrag: fix missed extent when the lookup lands on the next inode
Date: Mon, 21 Dec 2026 11:58:06 -0500
Message-ID: <20261221171316.1184659-571-sashal@kernel.org>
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

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 4ceb4d457f3e3516b8c5ecf959543419d6f9942e ]

In defrag_get_extent(), if @start is inside the last extent of an inode
and the next inode's items are in the same leaf, btrfs_search_slot()
points to the next inode's item.

The code then checks the item at the current slot to decide whether to
go one slot back, which is never an EXTENT_DATA of our inode in this
case. So the extent covering @start is skipped and we return NULL.

Fix it by checking the previous item instead, which is the one that can
cover @start.

Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The buggy slot check is in this 7.3.6 tree, and the upstream fix is not.
Defrag silently drops the last extent of a file when the lookup offset
falls inside that extent and the next inode shares the leaf.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [btrfs defrag] [fix] [do not skip the extent that
covers the lookup offset when `btrfs_search_slot()` lands on the next
inode in the same leaf]

**Step 1.2:** Tags on the upstream commit
`4ceb4d457f3e3516b8c5ecf959543419d6f9942e`:
- Reviewed-by: Filipe Manana `<fdmanana@suse.com>`
- Signed-off-by: Qu Wenruo `<wqu@suse.com>`
- Signed-off-by: David Sterba `<dsterba@suse.com>`
- No Fixes:, Reported-by:, Tested-by:, Cc: stable, or Link: on the
  committed patch
- Sasha Levin’s Signed-off-by on the local cherry-pick is pipeline
  metadata and is ignored

**Step 1.3:** Record: `defrag_get_extent()` misses the extent that
covers `@start` when that extent is the inode’s last `EXTENT_DATA` item
and the next inode’s items sit in the same leaf. `btrfs_search_slot()`
then points at the next inode. The code decides whether to step back by
reading that slot, which is never this inode’s extent data, so it stays
put and returns NULL. The user-visible result is that defrag skips a
real target. No version range or stack trace is given. The root cause is
checking the current slot instead of the previous one.

**Step 1.4:** Record: This is an explicit bug fix, not a cleanup. The
cover letter calls it a corner case, but the mechanism is a wrong index
on a normal lookup path.

## Phase 2: Diff analysis

**Step 2.1:** Record: `fs/btrfs/defrag.c`, one function,
`defrag_get_extent()`. Upstream stat is 8 insertions and 2 deletions.
Single-file surgical change.

**Step 2.2:** Record: Before, a non-exact hit re-read `path.slots[0]`
and stepped back only if that item was this inode’s `EXTENT_DATA`.
After, it reads `path.slots[0] - 1` and steps back only if that previous
item is this inode’s `EXTENT_DATA`. The perfect-match path and the later
scan loop are unchanged. This is the normal defrag lookup path, taken
for both `btrfs_search_slot()` and `btrfs_search_forward()`.

**Step 2.3:** Record: Logic bug. `btrfs_bin_search()` returns 1 and sets
the slot to the first key greater than the search key
(`fs/btrfs/ctree.c`, slot set to `low`). If `@start` is strictly inside
the last extent, that next key belongs to the next inode whenever the
inodes share a leaf. `BTRFS_INODE_ITEM_KEY` is 1 and
`BTRFS_EXTENT_DATA_KEY` is 108, so the current slot fails the old test.
The extent that actually covers `@start` is the previous item. Callers
treat NULL as “stop”: `defrag_collect_targets()` breaks out of its scan.

**Step 2.4:** Record: The fix matches the comment that was already there
(“go one slot back”). The old second `btrfs_item_key_to_cpu()` re-read
the slot loaded a few lines above, so it could not see the previous
item. Stepping back one slot is safe: if that extent ends at or before
`@start`, the existing loop advances with `btrfs_next_item()` and still
builds a hole or returns not-found. No locks, no API, no on-disk format
change. Regression risk is low.

## Phase 3: Git history

**Step 3.1:** Record: `git blame -L 640,680 v7.3.6 -- fs/btrfs/defrag.c`
attributes the buggy lines to `a6a01ca61f4949` (“btrfs: move the file
defrag code into defrag.c”, 2022-12-05), which only moved them out of
`fs/btrfs/ioctl.c`. The same wrong slot read was introduced by
`d5633b0dee02d` (“btrfs: defrag: bring back the old file extent search
behavior”, 2022-02-23), named `tags/v5.17-rc6~10^2~3`. Both commits are
ancestors of `v7.3.6`.

**Step 3.2:** Record: No Fixes: tag. The introducing commit is
`d5633b0dee02d`, and it is in this tree (`git merge-base --is-ancestor`
exit 0).

**Step 3.3:** Record: Recent `defrag.c` history on `v7.3.6` includes
another missed-target fix, `5aafa33294ae8` (“btrfs: defrag: fix check to
see if next extent can be defragged too”). Nothing in that history
replaces this slot check. The submitted series was two patches; patch
1/2 (“break the loop early in defrag_get_extent()”) only reorders the
“past this inode” tests and was not merged. This commit does not depend
on it. `git log 4ceb4d457f3e..v7.4-rc6 -- fs/btrfs/defrag.c` is empty,
so no follow-up reverted or amended the fix before v7.4-rc6.

**Step 3.4:** Record: Qu Wenruo is a long-standing btrfs developer with
many `defrag.c` commits. Filipe Manana reviewed it. David Sterba, the
btrfs maintainer, committed it.

**Step 3.5:** Record: No prerequisite commit. The patch only changes an
existing index in `defrag_get_extent()`. It applies to the `v7.3.6`
function as written.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c 4ceb4d457f3e` found one revision,
submitted as patch 2/2 on 2026-11-17: https://lore.kernel.org/linux-btrf
s/099289b46c357f0b67d86ff222d828acab46c92e.1794864101.git.wqu@suse.com/.
Cover letter: https://lore.kernel.org/linux-
btrfs/cover.1794864101.git.wqu@suse.com/. The author describes it as
skipping a valid target when the defrag range starts inside the last
extent. Filipe Manana replied “Reviewed-by” / “Looks good, thanks”
(https://lore.kernel.org/linux-btrfs/CAL3q7H4dDTjzuHkccHi0_Kqyxs31A69fPR
4Qx9-DzFoxTEKM1w@mail.gmail.com/). No NAK, no request for a v2, no
stable nomination in the thread.

**Step 4.2:** Record: `b4 dig -w` shows the patch went to `linux-
btrfs@vger.kernel.org`. Filipe Manana reviewed the series. David Sterba
merged it.

**Step 4.3:** Record: No bugzilla, syzbot, or user report is linked to
this patch. Patch 1/2 was a Sashiko performance report and is a
different change. This bug was found by code inspection.

**Step 4.4:** Record: Patch 1/2 is an independent performance fix (keep
walking the next inode when its item type is below `EXTENT_DATA`). It is
not in this tree and is not required for patch 2/2. The committed hunk
does not touch that check, and `v7.3.6` still has the combined `WARN_ON`
test.

**Step 4.5:** Record: A lore stable search for the subject did not find
a discussion of this patch. No recorded rejection.

## Phase 5: Code paths

**Step 5.1:** Record: Only `defrag_get_extent()` is modified.

**Step 5.2:** Record: Call chain in this tree:
- `defrag_get_extent()` is called only from `defrag_lookup_extent()`
- `defrag_lookup_extent()` is called from `defrag_collect_targets()` and
  `defrag_check_next_extent()`
- `defrag_collect_targets()` is called from `defrag_one_cluster()` and
  `defrag_one_range()`
- `defrag_one_cluster()` is called from `btrfs_defrag_file()`
- `btrfs_defrag_file()` is called from the defrag ioctl
  (`fs/btrfs/ioctl.c`) and from autodefrag (`btrfs_run_defrag_inode()`)

The ioctl allows the file’s writer or `CAP_SYS_ADMIN`. Autodefrag runs
from the kernel when the filesystem is mounted with autodefrag. Not an
interrupt handler and not a privilege-escalation path.

**Step 5.3:** Record: The changed block calls `btrfs_item_key_to_cpu()`
and may decrement the slot. The surrounding function searches with
`btrfs_search_slot()` or `btrfs_search_forward()`, then walks items with
`btrfs_next_item()` and builds an extent map with
`btrfs_extent_item_to_extent_map()`.

**Step 5.4:** Record: Reachable from the defrag ioctl and from
autodefrag. A full-file defrag walks 256K clusters
(`btrfs_defrag_file()`). The next cluster starts in the middle of an
extent whenever the last extent crosses a 256K boundary, which is
exactly “`@start` inside the last extent,” not on its key offset. A
missed lookup makes `defrag_collect_targets()` stop, so that tail is
never queued.

**Step 5.5:** Record: The wrong-slot read exists only at this site. No
sibling copy in `fs/btrfs`.

## Phase 6: This tree

**Step 6.1:** Record: `Makefile` is 7.3.6. `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`. `v7.3.6:fs/btrfs/defrag.c` still has
`btrfs_item_key_to_cpu(..., path.slots[0])` in the step-back check.
Upstream `4ceb4d457f3e` is `tags/v7.4-rc6~17^2~2` and is not an ancestor
of `v7.3.6` or of `HEAD`. The bug has been in the tree since v5.17.

**Step 6.2:** Record: The `v7.3.6` text matches the pre-change side of
the diff, including `BTRFS_PATH_AUTO_RELEASE` and the combined `WARN_ON`
check. Expected to apply cleanly.

**Step 6.3:** Record: `git log v7.3.6 -- fs/btrfs/defrag.c` has no other
change that checks `path.slots[0] - 1` here. The bug is still present on
the 7.3.6 base.

## Phase 7: Subsystem

**Step 7.1:** Record: btrfs file defrag, filesystem path. Criticality
IMPORTANT: every btrfs filesystem that uses the defrag ioctl or
autodefrag, not the whole kernel.

**Step 7.2:** Record: `defrag.c` is still actively fixed on this tree
(several defrag fixes on `v7.3.6`). The lookup helper itself has been
stable since the v5.17 rewrite.

## Phase 8: Impact and risk

**Step 8.1:** Record: btrfs users who defrag a file, or who mount with
autodefrag. Not universal across all filesystems.

**Step 8.2:** Record: Trigger is deterministic, not a race. It requires
an offset strictly inside the inode’s last extent while the next inode’s
items share the leaf. Shared leaves are normal. Mid-extent lookups are
normal for a range defrag and for the 256K cluster walk. A writer of the
file can trigger it through the ioctl. Autodefrag triggers it without a
direct syscall.

**Step 8.3:** Record: Defrag returns success but skips that extent, so
the file stays fragmented. File data is not corrupted, and there is no
oops, deadlock, or information leak. Severity MEDIUM: wrong result from
a supported maintenance operation.

**Step 8.4:** Record: Benefit is moderate (defrag actually covers the
last extent). Risk is low (one index, reviewed, loop still checks
coverage). Favorable ratio for a stable fix of this size.

## Phase 9: Synthesis

**Step 9.1:** For: real deterministic bug, present since v5.17 and still
in this 7.3.6 tree, user-visible missed defrag, tiny and obviously the
change the comment already described, reviewed by Filipe Manana and
merged by David Sterba, no follow-up fix, no dependency on the unmerged
companion patch, clean context match.

Against: no crash, corruption, or CVE; the author called it a corner
case; no user report or syzbot report for this specific bug; no Cc:
stable (absence is not a reason to reject).

Unresolved: no in-tree test was added by this commit. I did not find an
fstests change in this repository.

**Step 9.2:**
1. Obviously correct and tested? PASS. The slot math matches
   `btrfs_bin_search()`, and the maintainer-level reviewer accepted it.
   No separate Tested-by.
2. Fixes a real bug that affects users? PASS. Defrag and autodefrag skip
   a real extent.
3. Important? PASS, as an “oh, that’s not good” functional failure of
   defrag. Not a crash or data corruption.
4. Small and contained? PASS. One function, about 10 lines.
5. No new features or APIs? PASS.
6. Applies to this tree? PASS. The buggy lines are in `v7.3.6` and match
   the diff.

**Step 9.3:** Record: Not a device ID, quirk, device-tree, build, or
documentation exception. It qualifies as a normal bug fix.

**Step 9.4:** Backport it to this 7.3 tree. The last extent of a file is
a normal defrag target, the miss is deterministic, and the repair does
not change behavior for lookups that already found the right item.

Verification:
- [Phase 1] Upstream commit `4ceb4d457f3e` message: missed last extent
  when the slot lands on the next inode; Reviewed-by Filipe Manana; no
  Fixes/Reported-by/Cc stable
- [Phase 2] Diff is one hunk in `defrag_get_extent()`: read
  `path.slots[0] - 1` instead of `path.slots[0]` before stepping back
- [Phase 2] `btrfs_bin_search()` (`fs/btrfs/ctree.c`) returns 1 and sets
  `*slot = low`, the first greater key
- [Phase 2] `BTRFS_INODE_ITEM_KEY` is 1, `BTRFS_EXTENT_DATA_KEY` is 108
  (`include/uapi/linux/btrfs_tree.h`)
- [Phase 2] `defrag_collect_targets()` breaks when
  `defrag_lookup_extent()` returns NULL
- [Phase 3] `git blame` on `v7.3.6`: lines from the move commit
  `a6a01ca61f4949`; original logic in `d5633b0dee02d` (v5.17-rc6),
  ancestor of `v7.3.6`
- [Phase 3] `git show d5633b0dee02d`: the same current-slot re-read was
  introduced there
- [Phase 3] `git log 4ceb4d457f3e..v7.4-rc6 -- fs/btrfs/defrag.c`: no
  follow-up
- [Phase 3] `git log --grep='break the loop early in defrag_get_extent'
  -- fs/btrfs/defrag.c`: companion patch not in this tree
- [Phase 4] `b4 dig -c 4ceb4d457f3e`: lore thread above; only v1; Filipe
  Manana Reviewed-by; no NAK
- [Phase 4] `b4 dig -w`: To `linux-btrfs@vger.kernel.org`
- [Phase 4] stable lore search: no discussion of this patch
- [Phase 5] Grep: ioctl and `btrfs_run_defrag_inode()` call
  `btrfs_defrag_file()`; clusters are 256K
- [Phase 6] `Makefile` VERSION/PATCHLEVEL/SUBLEVEL = 7.3.6; `git
  describe HEAD` = `v7.3.6-9106-gd1461b6bd0c5b`
- [Phase 6] `v7.3.6` still checks `path.slots[0]`; `4ceb4d457f3e` is not
  an ancestor of `v7.3.6` (merge-base exit 1)
- [Phase 8] Failure mode verified from callers: skipped defrag target,
  not an oops or checksum failure
- UNVERIFIED: No fstests or other runtime test for this case was found
  in this repository

**YES**

 fs/btrfs/defrag.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
index 228e3456bdb81..aed05771519fa 100644
--- a/fs/btrfs/defrag.c
+++ b/fs/btrfs/defrag.c
@@ -661,9 +661,15 @@ static struct extent_map *defrag_get_extent(struct btrfs_inode *inode,
 	    key.offset == start)
 		goto iterate;
 
-	/* We didn't find a perfect match, needs to go one slot back */
+	/*
+	 * We didn't find a perfect match, go one slot back if the previous item
+	 * is an EXTENT_DATA of our inode, as it may cover @start.
+	 *
+	 * Note the item at the current slot can belong to the next inode, in
+	 * which case we still need to check the previous one.
+	 */
 	if (path.slots[0] > 0) {
-		btrfs_item_key_to_cpu(path.nodes[0], &key, path.slots[0]);
+		btrfs_item_key_to_cpu(path.nodes[0], &key, path.slots[0] - 1);
 		if (key.objectid == ino && key.type == BTRFS_EXTENT_DATA_KEY)
 			path.slots[0]--;
 	}
-- 
2.53.0

