Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875119;
	b=KyDHt14OIQcZz/XCTrL9VrPjtjz+pjSxuIxNgilEb55xN4T/YyfPfzs236qSHpw6AGpg
	 lYsM1B6CVA7dcQWXWoiRpF+AL+r8vs0EJjX4WDlN3r8FGrKaqtTiXK5u3UGjt3xk+cm4k
	 YM58t6H8ZlTuNquxOy1fAj21eprqCLegeXLI1qFpGuUztjmHkt+DG10/CT2He0qyC9oXD
	 j3eSJJZ2nffAOfxHBjgH/lCVdpPCFoOBAwKJSeBdYweshpzC1L/Xs377J/SgXTE+asc1O
	 Crb1h4QwbvT9CxykLk36cHVb3VrMtJ4PP6smX5onSpMp8Eu+bmEoIv2bf2577fTtaRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0m75UVi2ZFZBcLJiVw4Cv7e583j+D8nNe9gpgm2n4YE=;
	b=Nx90ylOvVL9je2Lh3S3y6W8BnxVOjsQU38wfPcFzuCXVvco0Nkt/as8ND++igawbsuT/
	 FmaicKZT3cNNzlyHmgDFyL83h1V8CZr6i5r1M1reyHZL9P9H5ipWq0jPh9d9XrYj3otYu
	 6WgOIc9UP8jD+gNCnoYcwZ8QOqEwCEBbaD89K3ovtEuUF6zBnfga9fnnpdWRksWoHW6V4
	 YgCQrStY/9vN88WeEBEXzTKoGRjyvhGrzVahvWArA8dY31mgPnhhsD6ESU8mz8jMbCsu1
	 PFXblBlY8S+iN+8osWPKiMOhWoWw1u6UqZwCYNwuoSz4EPKgNHNbNsOyWXvB4vU2izw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G676cA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746D760CCABC;
	Mon, 21 Dec 2026 17:45:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g2G676cA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FEC91F000DE;
	Mon, 21 Dec 2026 17:45:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875119;
	bh=0m75UVi2ZFZBcLJiVw4Cv7e583j+D8nNe9gpgm2n4YE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g2G676cA87z45l9Y8YJVzf4HJbApwUxj3ourFHi323d/opOY08lv5YqtQzgy7c5mo
	 NWR2YxcQKVvHHiRpik0E9v0FYLHPOthe8vzpUsiWBrbNgluEwMlOwg785nPr7mqtwI
	 /gr54AcvuooTJbzYs9mZ6WeUZepQ2rQ6i0OvUKUgPjfUsWE33aqG+wXh3v3htjKxyU
	 eOATyeHIfFnLS+Nhu6OL2yQUxWxqZvTBPAfOngbbgejb7ukmlGaGYtG7dFoS8RiUHm
	 MMtn1VrROk4GTQDe2mFVEOrXhX5MRlcYKNwzkcfNlNruxSAMb/bP0F8KCBRF7dy7Ft
	 1ySebZRawU9VQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Boris Burkov <boris@bur.io>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] btrfs: keep unused block groups queued when a pass fails
Date: Mon, 21 Dec 2026 12:06:07 -0500
Message-ID: <20261221171316.1184659-1052-sashal@kernel.org>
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

From: Boris Burkov <boris@bur.io>

[ Upstream commit 3bb5ed05c1ead17a12456d77591c773e1032c16a ]

Once any block_group sets ret!=0 in the main loop of
btrfs_delete_unused_bgs(), the check
  if (ret || btrfs_mixed_space_info(space_info)) {
          btrfs_put_block_group(block_group);
          continue;
  }
skips the rest of the unused bgs while unlinking them from
fs_info->unused_bgs. There is no "level triggered" re-queueing of empty
block groups onto fs_info->unused_bgs so it is possible to leak quite a
bit of space this way and unless we happen to get a balance or
re-use/re-empty one of these bgs, they are leaked for good, which can
lead to a spurious enospc later.

While I have observed such leaked blocked groups that are empty but not
on the unused_bgs list on production systems, I have not observed that
it is definitely due to this issue. I also reproduced this behavior by
injecting an ENOSPC error from btrfs_start_trans_remove_block_group
which can also fail with ENOMEM, so this feels like a legitimate
injection point.

To fix it, instead of checking ret in the loop, just break out of the
loop when ret != 0. Also, link the bg to the retry list at the
individual failure sites so that the failing bg is not leaked.

Assisted-by: LLM (reproducer/error injection)
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Boris Burkov <boris@bur.io>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this commit (mainline 3bb5ed05c1ead, merged for
v7.4-rc1) to the checked-out tree, v7.3.6.

## Phase 1: Commit message forensics
- **1.1** Subsystem is `btrfs` (block-group). The verb is "keep …
  queued". The claim: unused block groups should not drop off the
  deletion queue when one pass fails.
- **1.2** Tags:
  - Reviewed-by: Qu Wenruo (btrfs reviewer).
  - Signed-off-by: Boris Burkov (author) and David Sterba (btrfs
    maintainer).
  - Assisted-by: LLM, used only for the reproducer and error injection.
  - No Fixes:, Reported-by:, Link: or Cc: stable.
- **1.3** The bug: once `ret != 0` inside `btrfs_delete_unused_bgs()`,
  every later block group is taken off `fs_info->unused_bgs` by
  `list_del_init()`, its reference is dropped, and it is skipped.
  Nothing puts an empty block group back on the list, so that space
  stays lost until remount or until the group is used and emptied again.
  The result can be a spurious ENOSPC.
  - The author has seen empty block groups that are not on the list on
    production machines, but has not proven this mechanism caused them.
  - The author reproduced the leak by injecting ENOSPC into
    `btrfs_start_trans_remove_block_group()`.
- **1.4** This is not hidden. It is a stated fix for a resource (disk
  space) leak.

## Phase 2: Diff analysis
- **2.1** One file, `fs/btrfs/block-group.c`, +6/−1, one function
  (`btrfs_delete_unused_bgs`). A surgical change.
- **2.2** Hunk by hunk:
  - (a) The check `if (ret || mixed)` becomes `if (mixed)`, so an error
    no longer silently drains the rest of the list.
  - (b) When `inc_block_group_ro()` fails, the group is linked to
    `retry_list`. Before, it was simply dropped.
  - (c) When `btrfs_start_trans_remove_block_group()` fails, the group
    is linked to `retry_list`.
  - (d) When `clean_pinned_extents()` fails, the group is linked to
    `retry_list`.
  - (e) At `next:`, after the lock is retaken, `if (ret) break;`. The
    groups not yet processed stay on `unused_bgs`, and `retry_list` is
    spliced back as before.
- **2.3** Category: resource leak. Error handling consumed list entries
  without requeueing them.
- **2.4** The fix quality is good:
  - `btrfs_link_bg_list()` already exists in this tree (`fs/btrfs/block-
    group.c:1564`). It checks `list_empty` under `unused_bgs_lock` and
    takes a reference only when it links the group, so it is safe
    against concurrent `btrfs_mark_bg_unused()`.
  - The `break` happens with `unused_bgs_lock` held, which is the state
    the post-loop `list_splice_tail()` and unlock expect.
  - Requeued groups cannot cause a busy loop. `cleaner_kthread()` only
    loops again based on `btrfs_clean_one_deleted_snapshot()`, not on
    `unused_bgs` being non-empty.
  - Groups left on `unused_bgs` are freed at unmount by the drain loop
    in `btrfs_free_block_groups()` (around line 4724).

## Phase 3: Git history
- **3.1** Blame: the `ret ||` check comes from e3e0520b32bc3d (2019,
  code moved from extent-tree.c), so the bug is long-standing. The
  EAGAIN `retry_list` precedent is 62be7afcc13b27 (2025).
- **3.2** No Fixes: tag. The faulty logic predates this tree.
- **3.3** File history up to the commit shows no prerequisite. It is a
  single standalone patch (b4 finds only v1, not part of a series).
  After it, mainline has 94973b2c09147 ("fix block group ref leak when
  scrub races…"). That touches the same function but is independent: it
  neither fixes nor depends on this commit.
- **3.4** The author is a regular btrfs contributor at Meta. The patch
  was merged by maintainer David Sterba.
- **3.5** No dependencies. `git apply --check` on v7.3.6 succeeds, with
  all 5 hunks at a 2-line offset.

## Phase 4: Mailing list
- **4.1** b4 dig finds a single v1, https://patch.msgid.link/455009bf67d
  45ccb8df8c2a0aec270a16db80510.1789597031.git.boris@bur.io.
  - Qu asked which error path sets `ret`. His own analysis: the
    `inc_block_group_ro` path resets it, the zone path does not apply to
    Meta, `btrfs_remove_chunk` aborts the transaction anyway, so the
    likely source is `btrfs_start_trans_remove_block_group()` returning
    ENOSPC, which "especially" happens right after marking a group read-
    only.
  - Boris agreed it is likely ENOSPC or ENOMEM from that call.
  - Qu said "the handling looks correct" and gave Reviewed-by. There was
    no NAK and no stable discussion.
- **4.2** Sent to linux-btrfs and kernel-team@fb.com, and reviewed by Qu
  Wenruo.
- **4.3** No external bug report. The production observation is
  described in the thread.
- **4.4** Standalone single patch.
- **4.5** The lei searches of lore returned no results, so stable-list
  history is unverified.

## Phase 5: Semantic analysis
- **5.1** Modified function: `btrfs_delete_unused_bgs()`.
- **5.2** It is called from `cleaner_kthread()` (`disk-io.c:1520`),
  which runs on every btrfs filesystem, and also from line 2133 in
  block-group.c.
- **5.3** Callees involved: `inc_block_group_ro`, `btrfs_zone_finish`,
  `btrfs_start_trans_remove_block_group`, `clean_pinned_extents`,
  `btrfs_remove_chunk`.
- **5.4** The trigger is reached through ordinary filesystem activity:
  deleting data empties block groups, which are queued
  (`btrfs_mark_bg_unused`) and handled by the cleaner. Under space
  pressure, the reservation in `btrfs_start_trans_remove_block_group`
  can fail with ENOSPC.
- **5.5** Groups only return to `unused_bgs` when mounting (line 2605,
  `used == 0`), when their usage drops to zero again (line 3973), or
  through scrub, discard or relocation. A dropped group that is fully
  empty therefore stays leaked.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6, and the buggy code is present exactly as
  in the diff context. The commit is not in this tree (`merge-base --is-
  ancestor` says NOT_IN_TREE).
- **6.2** Clean apply (offset 2).
- **6.3** No related fix is present. Since v7.3, block-group.c has only
  b70c83b83cb65, which is unrelated.

## Phase 7: Subsystem
- **7.1** btrfs, an important filesystem with many users.
- **7.2** The subsystem is very active, but this bug is old.

## Phase 8: Impact and risk
- **8.1** Affects all btrfs users.
- **8.2** Triggered by an ENOSPC or ENOMEM from the transaction start in
  a deletion pass. This is most likely on a nearly full filesystem,
  which is exactly when losing empty block groups hurts most. An
  unprivileged user can bring it about indirectly by filling the
  filesystem.
- **8.3** The failure mode is persistent loss of allocatable space and
  spurious ENOSPC until remount, with no crash. Severity is MEDIUM-HIGH
  for a filesystem.
- **8.4** Benefit is medium. Risk is very low: 6 lines using an existing
  helper, with no locking changes. The worst new behaviour is retrying a
  group that failed `inc_block_group_ro` (ENOSPC, or ETXTBSY for an
  active swapfile) on later cleaner passes, which costs little.

## Phase 9: Synthesis
- **For:**
  - A real, long-standing leak, reproduced by error injection, that can
    cause spurious ENOSPC.
  - Production evidence of the symptom.
  - Tiny and obviously correct; reviewed by Qu and merged by Sterba.
  - Applies cleanly here.
- **Against:**
  - The production cause is not definitively attributed.
  - No crash or corruption.
- **Stable rules:**
  1. Correct and reviewed: PASS.
  2. Real bug: PASS.
  3. Important (space leak / ENOSPC on a filesystem): PASS, moderate.
  4. Small (+6/−1): PASS.
  5. No new feature or API: PASS.
  6. Applies to this tree: PASS (clean).
- **Exception category:** none applies.

**Verification**
- [Phase 1] Read the full upstream message with `git show
  3bb5ed05c1ead`. Tags: Reviewed-by Qu Wenruo, SoBs from Burkov and
  Sterba, no Fixes:/Reported-by:.
- [Phase 2] Read `btrfs_delete_unused_bgs()` in v7.3.6. Confirmed `if
  (ret || btrfs_mixed_space_info())` drops groups after `list_del_init`.
- [Phase 2] Read `btrfs_link_bg_list()` (line 1564). It checks
  `list_empty` and takes a reference under `unused_bgs_lock`.
- [Phase 2] `cleaner_kthread()`: `again` comes only from
  `btrfs_clean_one_deleted_snapshot`, so requeued groups cannot cause a
  busy loop.
- [Phase 2] Found the `unused_bgs` drain loop in
  `btrfs_free_block_groups()` around line 4724, so groups left queued
  are released at unmount.
- [Phase 3] git blame: the `ret ||` line is from e3e0520b32bc3d (2019);
  the EAGAIN `retry_list` is from 62be7afcc13b27.
- [Phase 3] `git describe --contains`: the commit is in the v7.4-rc1
  merge window.
- [Phase 3] Checked mainline after the commit. 94973b2c09147 is an
  independent fix in the same function, not a follow-up to this one. No
  commit references 3bb5ed05c1ea.
- [Phase 4] `b4 dig -a`: v1 only. Saved and read the thread mbox; Qu's
  analysis and Reviewed-by are there, with no NAK.
- [Phase 5] grep: re-queue sites are mount (line 2605), usage reaching
  zero (line 3973), scrub, discard and relocation.
- [Phase 5] `inc_block_group_ro` returns −ENOSPC or −ETXTBSY.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check`
  succeeds with all 5 hunks at offset 2. The commit is not an ancestor
  of HEAD.
- UNVERIFIED: the lore/stable search via lei returned nothing, so I
  could not check whether stable has discussed this patch.
- UNVERIFIED: I did not compile it. The change only adds calls to a
  static helper already used in the same function.
- UNVERIFIED: that this mechanism caused the production leak; the author
  says so himself.

**YES**

 fs/btrfs/block-group.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index 483a309255758..38c69754c1d5a 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1614,7 +1614,7 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 
 		space_info = block_group->space_info;
 
-		if (ret || btrfs_mixed_space_info(space_info)) {
+		if (btrfs_mixed_space_info(space_info)) {
 			btrfs_put_block_group(block_group);
 			continue;
 		}
@@ -1729,6 +1729,7 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		ret = inc_block_group_ro(block_group, false);
 		up_write(&space_info->groups_sem);
 		if (ret < 0) {
+			btrfs_link_bg_list(block_group, &retry_list);
 			ret = 0;
 			goto next;
 		}
@@ -1751,6 +1752,7 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 						     block_group->start);
 		if (IS_ERR(trans)) {
 			btrfs_dec_block_group_ro(block_group);
+			btrfs_link_bg_list(block_group, &retry_list);
 			ret = PTR_ERR(trans);
 			goto next;
 		}
@@ -1761,6 +1763,7 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 		 */
 		if (!clean_pinned_extents(trans, block_group)) {
 			btrfs_dec_block_group_ro(block_group);
+			btrfs_link_bg_list(block_group, &retry_list);
 			goto end_trans;
 		}
 
@@ -1847,6 +1850,8 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 next:
 		btrfs_put_block_group(block_group);
 		spin_lock(&fs_info->unused_bgs_lock);
+		if (ret)
+			break;
 	}
 	list_splice_tail(&retry_list, &fs_info->unused_bgs);
 	spin_unlock(&fs_info->unused_bgs_lock);
-- 
2.53.0

