Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875217;
	b=4X8JaNe4ebq/EhHzHL/4ljLheM71AXv+GQ7HCe2YRBkX8qiPM6h4nxsvJWKJJs/R5YtW
	 BfnmkD1BtilGkNqF8FHh/jCE24G4LOcTbt0fS/8/T1uEJXvAUzqu3okr4VCHvgA8UOmKA
	 /EmZXKGp2KBaQFUMm8pzTWP0I58pkvWYznl4vaNJ9ERBER4vWEL25M2lj1xL/2WAKPjaJ
	 MEUMZ5tRkhzYTRxKqdEGUQCVSEuScrGM/jDs8GnIv8/NWXPxeA1F/QawrfrVxOEkXkuPg
	 dc4lA4BsVQdgMZGKij4wj3rtkNq4RbNTCiLg0PwOv1QNpVFZCDamsdBk6ITDKlo8T2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=EOGyHr6HoRCLVYYhT6Ygk2MnotjN776igBWy3RvM2b0=;
	b=jH+8aeBLqw4QoDNApxQQV4xF3y+3jvPDapSHXiWpRIeCGG3hrEvcHVvUErMM9gSElv+w
	 vqMeSF/eahulyOakxgH8BFn8wDehkABz3yiVTKfgj8i4pBLDci1Iy4aVvg0lGw0q2CRDU
	 ZPCJD63KptiAYyNQr+5o0Tha+g0KFknuxYzIC78U5/qf8cuQVqkzq6q66jalVaDpEk7vl
	 oKRZiguhVcozdiNksuPQ0mutMgnG8AqR6PtM96gxyxMF+n2PmVNCJ0M4PvrzDPqPL1dPf
	 1sMxvAuROclQETPIarZmAwGJ4+r0HiXR2Eh4pk3lP4HYJejIrjGbdBdx02hliPKcvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iJy/yguY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4286074BEE;
	Mon, 21 Dec 2026 17:46:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iJy/yguY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 804431F000E7;
	Mon, 21 Dec 2026 17:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875217;
	bh=EOGyHr6HoRCLVYYhT6Ygk2MnotjN776igBWy3RvM2b0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iJy/yguY+7z1BtX/fBheuFOxKZRON6MF/cPp5zCGmewSofTXq3Z0a576Nzri+g1h4
	 pdnHVlptpMy/JCDK31LHRE8gGqaRgSOAxBSGHcha0zMB6DJVpCnlEB8DD9JQACNxji
	 V2yZYFjbgaLonUHBcSyZ7Za7D0Kyh/uu7JMrb2+LMPjKDVeAt42NAksXAA4aMUHOF1
	 X/FVV+rVGuUS40npTCNW1gaZ6j8X8C1IjNHhBD0avlVofDQA5LKdOuN4nGrSocBhZ2
	 BF6iWGXLUgJhMcxvm6SOl2A4QPJ29JwVIr9kRFiBonqf1CfEyRvfR5Gk7cJYt0e06E
	 rG88kNEdgV8Rg==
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
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: qgroup: fix leak of qgroups in rb tree after failure to enable quotas
Date: Mon, 21 Dec 2026 12:06:58 -0500
Message-ID: <20261221171316.1184659-1103-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 1cf81f2196914c9a0ad192b68e1eb2ba7747a6d4 ]

When enabling quotas we add struct btrfs_qroup items to the rbtree
fs_info->qgroup_tree, however if there's an error during the quota enable
operation after adding those items, we exit without removing the items
from the rbtree and freeing them.

Fix this by calling btrfs_free_qgroup_config() on error, which also
deletes all sysfs entries (it calls btrfs_sysfs_del_qgroups()).

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: btrfs qgroup leak after a failed quota enable
(1cf81f2196914), local tree v7.3.6

My verdict is YES. On its own the bug is minor: when quota enable fails,
the btrfs_qgroup objects it allocated stay in memory until unmount. The
patch is 7 lines, applies cleanly, and is safe on every path I traced.
The stronger reason to take it: a later syzbot use-after-free fix in the
same error block (58e844c3ba387) is missing from v7.3.6 and won't apply
cleanly without this commit.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem `btrfs: qgroup:`; verb "fix";
  claimed intent is to free the qgroups left in `fs_info->qgroup_tree`
  when quota enable fails.
- **1.2 Tags.** Record: Reviewed-by Qu Wenruo (btrfs qgroup developer);
  Reviewed-by and Signed-off-by David Sterba (btrfs maintainer); author
  Filipe Manana (btrfs maintainer). No Reported-by, Link, Fixes or Cc:
  stable.
- **1.3 Body.** Record: on an error after `add_qgroup_rb()` has run,
  `btrfs_quota_enable()` exits without removing or freeing the rbtree
  entries. The fix calls `btrfs_free_qgroup_config()`, which also
  removes the sysfs entries. No symptom, stack trace or affected
  versions are given.
- **1.4 Hidden fix?** Record: no, it is an explicit leak fix on an error
  path.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file, `fs/btrfs/qgroup.c`, +7/-2, one hunk
  at the `out:` label of `btrfs_quota_enable()`. Single-file surgical
  fix.
- **2.2 Before and after.** Record:
  - Before: when `ret != 0`, only `btrfs_sysfs_del_qgroups()` ran. That
    removes each qgroup's kobject and the `qgroups` kobject, but every
    `struct btrfs_qgroup` stays in `fs_info->qgroup_tree`.
  - After: `btrfs_free_qgroup_config()` erases and kfree()s each node
    under `qgroup_lock`, removes each sysfs kobject, then calls
    `btrfs_sysfs_del_qgroups()`. Its behaviour is a superset of the old
    call.
- **2.3 Bug type.** Record: memory/resource leak on an error path.
  - The memory is not lost for good: `close_ctree()` (disk-io.c:4567)
    calls `btrfs_free_qgroup_config()` unconditionally, so it is freed
    at unmount.
  - The objects stay reachable, so kmemleak would not report them.
- **2.4 Fix quality.** Record: obviously correct, very low regression
  risk.
  - Whenever `ret != 0` at `out:`, quotas are not enabled:
    `BTRFS_FS_QUOTA_ENABLED` and `fs_info->quota_root` are set only
    after a successful commit, and from then on `ret` is forced to 0.
  - Concurrent enable and disable are excluded by `subvol_sem` held for
    write (lockdep-asserted).
  - `btrfs_quota_disable()` already calls `btrfs_free_qgroup_config()`
    under `qgroup_ioctl_lock`, so the locking context is the same as an
    existing caller.

## Phase 3: Git history

- **3.1 Blame.** Record: in this tree the `out:` label dates from 2012
  (5b7ff5b3c44687), `btrfs_sysfs_del_qgroups()` from 2020
  (49e5fb46211de0), and the current `add_qgroup_rb(prealloc)` form from
  2023 (8d54518b5e52e5). The leaky error handling has existed for many
  releases.
- **3.2 Fixes: tag.** Record: none present, so nothing to follow.
- **3.3 Related changes.** Record: this is patch 3/6 of Filipe's "btrfs:
  some qgroup fixes and cleanups" v2.
  - Two related qgroup fixes are already in 7.3.y: fbf5826ca9ccd
    (swapped blocks check, 1/6 of this series) and eda6dba2125b1 (`ret >
    0` on qgroup delete).
  - aad3c3c84f065 ("merge error labels", 4/6) is built on top of this
    patch.
  - 58e844c3ba387 ("fix use-after-free on quota enable allocation
    failure") is built on top of that.
  - 7d69a15748fe ("always remove quota_root from dirty_cowonly_roots")
    follows later.
- **3.4 Author.** Record: Filipe Manana is a btrfs maintainer.
- **3.5 Dependencies.** Record: none; this commit applies standalone.

## Phase 4: Mailing list

- **4.1 Original submission.** Record: `b4 dig` matched [PATCH v2 3/6]
  at https://patch.msgid.link/2435981dcde450de7ffedc604e39168c19c2c4ab.1
  791046651.git.fdmanana@suse.com. v1 was posted 2026-10-02 and v2 on
  2026-10-03. The v2 cover letter says only a comment in 1/6 changed, so
  this patch is the same in both versions.
- **4.2 Reviewers.** Record: Qu Wenruo gave a plain Reviewed-by on v2
  3/6; David Sterba added his own Reviewed-by when applying. No
  objections and no stable nomination.
- **4.3 Bug report.** Record: none exists; the leak was found by code
  inspection.
- **4.4 Series.** Record: the six patches are independent fixes and
  cleanups; this one stands alone.
- **4.5 Stable list.** Record: UNVERIFIED. A `lei` search for both
  subjects returned nothing (empty output, possibly a tooling or network
  failure). Neither SHA is in `~/stable-queue/queue-7.3`.

## Phase 5: Code semantics

- **5.1 Functions.** Record: `btrfs_quota_enable()` (modified);
  `btrfs_free_qgroup_config()` (newly called).
- **5.2 Callers.** Record: `btrfs_quota_enable()` is reached from the
  quota-ctl ioctl via `btrfs_ioctl_quota_ctl` (needs CAP_SYS_ADMIN).
  `btrfs_free_qgroup_config()` is already used by `close_ctree()`, the
  `open_ctree()` failure path and `btrfs_quota_disable()`.
- **5.3 Callees.** Record: the new call takes the `qgroup_lock`
  spinlock, does `rb_erase`/`__del_qgroup_rb`, removes sysfs entries and
  calls `kfree`. All of these are safe under the `qgroup_ioctl_lock`
  mutex, which is how the disable path already uses it.
- **5.4 Reachability.** Record: the error paths that run after
  `add_qgroup_rb()` are:
  - item insert, search or sysfs failures, all of which abort the
    transaction;
  - the ENOMEM on the root prealloc, which does not abort in this tree;
  - a commit failure.
- **5.5 Similar code.** Record: `btrfs_read_qgroup_config()` has the
  same "sysfs-only" cleanup on error, but there `open_ctree`
  `fail_qgroup` frees the tree.
- **5.6 Effect of the leftover entries (side check).** Record: harmless
  in practice. If enable is retried, `add_qgroup_rb()` reuses them, and
  `qgroup_release()` has zeroed their kobjects so sysfs re-adds them
  correctly.

## Phase 6: Local tree

- **6.1 Code present?** Record: yes. `git describe` = v7.3.6, and
  `btrfs_quota_enable()` has exactly the pre-patch `out:` block.
- **6.2 Apply.** Record: `git apply --check` succeeds; one hunk, offset
  -2.
- **6.3 Related fixes here?** Record: neither this fix nor 58e844c3ba387
  is present (no `list_del_init(&quota_root->dirty_list)` in the enable
  path). The syzbot use-after-free it fixes exists in v7.3.6:
  `btrfs_put_root(quota_root)` runs at `out_free_root` with no unlink
  from `dirty_cowonly_roots`.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: btrfs qgroups, IMPORTANT tier (a specific
  filesystem).
- **7.2 Activity.** Record: actively maintained; many qgroup fixes
  landed in the v7.4 cycle.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: btrfs users who enable quotas.
- **8.2 Trigger.** Record: a quota enable has to fail after qgroups were
  added (ENOMEM, an I/O error, or an abort). Only a privileged user can
  start it, and it is rare.
- **8.3 Severity.** Record: LOW. Memory is held until unmount, and in
  most of these paths the filesystem has already gone read-only after
  the abort.
- **8.4 Benefit vs risk.** Record:
  - Benefit is low by itself, higher as the base for the syzbot use-
    after-free fix 58e844c3ba387, which needs this commit plus
    aad3c3c84f065 to apply cleanly.
  - Risk is very low: 7 lines, and it calls an existing teardown helper
    in the same lock context as an existing caller.

## Phase 9: Synthesis

**9.1 Evidence**
- For:
  - a real, if minor, leak on an error path;
  - fixed by a maintainer and reviewed by two btrfs developers;
  - trivially correct, applies cleanly, and the buggy code is present in
    this tree;
  - a context prerequisite for the follow-up syzbot use-after-free fix.
- Against:
  - the leak is bounded and freed at unmount;
  - there is no reported user impact.
- Unresolved: whether 58e844c3ba387 will be picked for 7.3.y (it has no
  Fixes: or Cc: stable tag).

**9.2 Stable rules**

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | PASS (reviewed, in mainline since
v7.4-rc1) |
| 2. Fixes a real bug | PASS (objects stranded in the rbtree on error) |
| 3. Important issue | FAIL on its own (low severity); value comes from
the use-after-free fix built on it |
| 4. Small and contained | PASS (+7/-2) |
| 5. No new features | PASS |
| 6. Applies to the local tree | PASS |

**9.3 Exception category.** None applies.

**9.4 Decision.** Taking it costs almost nothing, fixes a real error-
path leak, and keeps the error block in line with mainline. That lets
the syzbot use-after-free fix 58e844c3ba387, which does affect v7.3.6,
apply cleanly; it also needs aad3c3c84f065.

## Verification
- [Phase 1] Read the commit message and tags with `git show
  1cf81f2196914`: no Reported-by, Fixes or Cc: stable; reviewed by Qu
  Wenruo and David Sterba.
- [Phase 2] Read `btrfs_quota_enable()` in the local tree
  (qgroup.c:997-1305), `add_qgroup_rb()`, `btrfs_free_qgroup_config()`
  (qgroup.c:667) and the sysfs helpers (sysfs.c:2533-2633). Confirmed:
  - the old `out:` cleanup only removed sysfs entries;
  - `qgroup_release()` memsets the kobject.
- [Phase 2] `close_ctree()` frees the qgroup config unconditionally
  (disk-io.c:4567), so the leak is bounded at unmount.
- [Phase 2] `btrfs_quota_disable()` calls `btrfs_free_qgroup_config()`
  under `qgroup_ioctl_lock` (qgroup.c:1391-1411), the same context as
  the new call.
- [Phase 3] `git blame` on the `out:` block: labels from 2012,
  `btrfs_sysfs_del_qgroups()` call from 2020.
- [Phase 3] Commits after this one upstream: aad3c3c84f065 merges the
  labels on top of this change; 58e844c3ba387 (syzbot use-after-free)
  needs both in its context.
- [Phase 3] `git describe --contains`: this commit and 58e844c3ba387 are
  both in v7.4-rc1.
- [Phase 3] `git log v7.3..HEAD -- fs/btrfs/qgroup.c`: only
  fbf5826ca9ccd and eda6dba2125b1 are backported; neither this commit
  nor 58e844c3ba387.
- [Phase 4] `b4 dig -c`: found v2 3/6 and saved the thread. Qu Wenruo's
  Reviewed-by is there with no objections; the cover letter says only
  patch 1/6 changed in v2.
- [Phase 4] Searched `~/stable-queue/queue-7.3`: none of the three SHAs
  is queued.
- [Phase 6] `git apply --check` on v7.3.6: applies with offset -2.
- [Phase 6] v7.3.6 lacks the `dirty_list` unlink in the enable error
  path, so the use-after-free fixed by 58e844c3ba387 is present here.
- UNVERIFIED: `lei` lore searches for stable-list discussion returned no
  output.
- UNVERIFIED: whether 58e844c3ba387 will be selected for 7.3.y.

**YES**

 fs/btrfs/qgroup.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 1fedd2a6a4610..67140e5a8bbdc 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -1291,8 +1291,13 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 	if (ret)
 		btrfs_put_root(quota_root);
 out:
-	if (ret)
-		btrfs_sysfs_del_qgroups(fs_info);
+	if (ret) {
+		/*
+		 * Free all qgroups previously added with add_qgroup_rb() and
+		 * sysfs entries.
+		 */
+		btrfs_free_qgroup_config(fs_info);
+	}
 	mutex_unlock(&fs_info->qgroup_ioctl_lock);
 	if (ret && trans)
 		btrfs_end_transaction(trans);
-- 
2.53.0

