Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873839;
	b=0v6GxSNnU2mlGk/XQ790Sgm/HdMVfV43x/EGn6sIOj4wcdqUGUgFJike4OITfMx6hcuG
	 dMaZtrGdA87sYFA040Q7VRya2j8VHEQq4vXAaRSyyKjMzuOKccyK9oqU3f6xmcyswXkeu
	 KyJCnwmlol5UdzwaUQ/UXvPyieDp2q1TyCCxfSU6DO9xfQhqcDWLT3vQJUZvbBreube9u
	 Xs7IOm3GL3rkgSNsYKZiVnoxbnkka8x9XYGEtk7gTtdqu76M1xCIHhh7n9SeuvLTCjLiz
	 zNugTOrwb4dAWczSDnPk2qltZJNAzbBolvSyqYcq2WAOn6DOuIvdZqk6RCyr36U23MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873839;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jIyr2gpmA7u8azb83jk4ByLmvPTlbnB/Af52420ISKk=;
	b=D+pb84C4dRMJZe1JA0Cl1rI46uuksJgB4rOnUZPxM+xD6ZOlSq6qahPabpdqpCKtGxAk
	 zHiLX/54FJvGG7lHoSR46GxvBBZ+SZRjgiXK1I1jl9arB0Gil+V8D/XSjdGzN8DnE4tsV
	 564PRZFfI38PMkggSV6ASQxign587QD96iAJBZId5mjORlSQFmyWxVTIH2t8LqCHQwDGM
	 I5DTdJx/zcMprdn/bC7U67XSyA2wVnUYWzGVhUlrLfaJ5K48sIFmY0AHKPzPwncj2H/aY
	 DUSR+gDWBdGfE/sPuiFbngdX0zemP1Ga3qsLl+4D/hTTivSFrzP8YPsIo7+YodHiMKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofJ4BF4R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A8A6084F00;
	Mon, 21 Dec 2026 17:23:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ofJ4BF4R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45FC1F000D9;
	Mon, 21 Dec 2026 17:23:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873838;
	bh=jIyr2gpmA7u8azb83jk4ByLmvPTlbnB/Af52420ISKk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ofJ4BF4RrOq7a1+u3RGwo2nbDN32sCYasxkl51sGuWmGpUqa1SmSNw0hZqxDQwem1
	 ZPqhF73ozF5n31Iny953ye0VWKQ8rsRbpXquF3dyZTG/+eVMWOxgfw5D5npqkxTpXF
	 W1ykvUNeiPOIgmF1L3UtEr+Wu+q/6kJqkIMPmoJlYt05xWYUC8bys2dgE/NyrtnjrZ
	 IZQeR9wVmWLXw2f+xcP8rPP3K4/llcp2U+vfC4DBOowUPMirR2zWsGah3QQ7tG2JUa
	 AXC4Oi1mUeEF8svwRe2/dtlQlfa5XhsxOORCBVXlMKm+sXrQEu4dil8By4XJb273PR
	 nzWYfXa83OuCw==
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
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: qgroup: merge error labels in btrfs_quota_enable()
Date: Mon, 21 Dec 2026 11:54:25 -0500
Message-ID: <20261221171316.1184659-350-sashal@kernel.org>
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

[ Upstream commit aad3c3c84f065bbe8644233192ae143a583e4e23 ]

There is no need to have 3 different labels to which we goto on error.
Simplify this and have a single one, named 'out', where we always free
the path and put the root, as btrfs_free_path() and btrfs_put_root()
accept NULL arguments and do nothing in that case.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# btrfs: qgroup: merge error labels in btrfs_quota_enable()
(aad3c3c84f065), checked against v7.3.6

**Answer: YES, but only as a prerequisite.** On its own this commit
changes nothing at runtime. It is needed because the syzbot use-after-
fix 58e844c3ba387 ("btrfs: fix use-after-free on quota enable allocation
failure") depends on it, both to apply and to be correct. It should go
in together with 1cf81f2196914 (before it) and 58e844c3ba387 (after it).
None of the three are in this tree or in pending-7.3.

## Phase 1: Commit message

- **1.1 Subject.** Record: [btrfs: qgroup] [merge] [collapse three error
  labels into one `out:` label]. Read alone, it is a cleanup.
- **1.2 Tags.** Record: Reviewed-by Qu Wenruo and David Sterba; author
  Filipe Manana (btrfs maintainer); committed by David Sterba. There is
  no Fixes:, Reported-by:, Cc: stable or Link: tag.
- **1.3 Body.** Record: three labels become one. This works because
  `btrfs_free_path()` and `btrfs_put_root()` accept NULL. No bug is
  claimed.
- **1.4 Hidden fix?** Record: no. I compared every goto target before
  and after the change and they behave the same (see 2.2).

## Phase 2: Diff analysis

- **2.1 Inventory.** Record: one file, fs/btrfs/qgroup.c, +17/−19, all
  within `btrfs_quota_enable()`. A single-function cleanup.
- **2.2 Flow, before → after:**
  - `quota_root` now starts as NULL, and is set back to NULL when
    `btrfs_create_tree()` fails. Previously both of those paths jumped
    past the `btrfs_put_root()` call, so they never touched the pointer.
    Now they reach a put on NULL, which does nothing.
  - Path-allocation failure used to go to `out_free_root`, which freed a
    NULL path and put the root. The new `out` does the same.
  - All `out_free_path` gotos become `out`, which still frees the path
    and, if `ret` is set, puts the root.
  - The only change in order is that `btrfs_put_root()` now runs after
    the qgroup cleanup instead of before. That cleanup is
    `btrfs_sysfs_del_qgroups()` in 7.3.6, or
    `btrfs_free_qgroup_config()` once 1cf81f2196914 is applied. Neither
    touches `quota_root`.

  Record: no behaviour change.
- **2.3 Bug mechanism.** Record: none. This is a refactor.
- **2.4 Quality.** Record: obviously correct. I checked that
  `btrfs_put_root()` returns early on NULL (disk-io.c:1839) and that
  `btrfs_free_path()` does too (ctree.c:149). Regression risk is close
  to zero.

## Phase 3: Git history

- **3.1 Blame.** Record: the label layout dates from 5b7ff5b3c44687
  (2012), and the `btrfs_put_root()` call from 2020. All of it is
  present in v7.3.6.
- **3.2 Fixes: tag.** Record: none to follow.
- **3.3 File history and series.** Record: this is patch 4/6 of Filipe's
  "btrfs: some qgroup fixes and cleanups" series. Patch 3/6,
  1cf81f2196914 ("fix leak of qgroups in rb tree after failure to enable
  quotas"), comes directly before it in mainline. Later, 58e844c3ba387
  (the syzbot use-after-free fix, also merged a second time as
  cfeb5d28c0b87 with an identical diff) adds this inside the merged
  `out:` block:
  ```c
  if (quota_root) {
  spin_lock(&fs_info->trans_lock);
  list_del_init(&quota_root->dirty_list);
  spin_unlock(&fs_info->trans_lock);
  }
  ```
- **3.4 Author.** Record: Filipe Manana is a btrfs maintainer.
- **3.5 Dependencies.** Record: on 7.3.6 the candidate does not apply by
  itself, because its `out:` context needs 1cf81f2196914. In the other
  direction, 58e844c3ba387 needs the candidate:
  - It fails to apply without it, whether alone or on top of
    1cf81f2196914 only.
  - It also needs it to be correct. The new `if (quota_root)` check
    under `out:` relies on this commit initialising `quota_root` to NULL
    and resetting it to NULL when root creation fails. Without that, the
    early `goto out` paths would run the check on an uninitialised
    pointer or an error pointer.

## Phase 4: Mailing list

- **4.1** Record: b4 dig points to the v2 posting, [PATCH v2 4/6]: https
  ://patch.msgid.link/95064bc57094b5100f67740f23bdd10796ff484a.179104665
  1.git.fdmanana@suse.com. The v1 to v2 change was only a comment in
  patch 1/6, so the applied version is the final one. Qu gave his
  Reviewed-by on 4/6, and there were no objections.
- **4.2** Record: the reviewers were Qu Wenruo and David Sterba, both
  btrfs maintainers.
- **4.3** Record: the candidate has no bug report. The commit that
  depends on it was reported by syzbot (extid 947286c775f432b073a8) as a
  KASAN slab-use-after-free in `add_root_to_dirty_list()`, after
  `btrfs_quota_enable()` failed. It was posted as [PATCH v4 3/3] (patch.
  msgid.link/a92a563e065086e5f5c97668881663aecb64f59d.1791497576.git.wqu
  @suse.com) with Reviewed-by from Filipe, Boris and Qu.
- **4.4** Record: the series context is as in 3.3.
- **4.5** Record: a lei search of lore for `btrfs_quota_enable` found no
  stable-list discussion of this chain.

## Phase 5: Code semantics

- **5.1** Record: `btrfs_quota_enable()` is the only function changed.
- **5.2** Record: it is called from the `BTRFS_IOC_QUOTA_CTL` ioctl
  (`btrfs_ioctl_quota_ctl`), which requires CAP_SYS_ADMIN.
- **5.3** Record: it calls `btrfs_create_tree()`, which sets
  `BTRFS_ROOT_TRACK_DIRTY` on the new root (disk-io.c), so
  `add_root_to_dirty_list()` (ctree.c:217) can put the temporary quota
  root on `fs_info->dirty_cowonly_roots`. In 7.3.6 the error path then
  frees the root with `btrfs_put_root()` without unlinking it, leaving a
  dangling list entry. That is the bug 58e844c3ba387 fixes.
- **5.4** Record: the use-after-free is reachable by an administrator on
  a filesystem where quota enabling fails, for example on a failing
  device as in the syzbot reproducer.
- **5.5** Record: 7d69a15748fe3 applies the same unlink-before-put
  pattern to `btrfs_quota_disable()`. It is a separate change and not
  needed here.

## Phase 6: This tree (v7.3.6)

- **6.1** Record: all the code this touches is present, and the 7.3.6
  code still has the dangling `dirty_list` bug.
- **6.2** Applying the patches to a scratch copy of the tree, without
  touching the working tree, gave:

  | Applied to v7.3.6 | Result |
  |---|---|
  | Candidate alone | Fails |
  | 1cf81f2196914, then candidate, then 58e844c3ba387 | All three apply
  cleanly |
  | 1cf81f2196914, then 58e844c3ba387 (no candidate) | 58e844c3ba387
  fails |

  In the result, `quota_root` starts as NULL and the unlink happens
  before `btrfs_put_root()` under `out:`. Record: clean apply as a
  three-patch chain.
- **6.3** Record: presence.sh reports 1cf81f2196914, aad3c3c84f065,
  58e844c3ba387 and cfeb5d28c0b87 all absent from 7.3 / pending-7.3.

## Phase 7: Subsystem

- **7.1** Record: btrfs, IMPORTANT criticality.
- **7.2** Record: qgroup error handling is being actively hardened in
  7.4.

## Phase 8: Impact and risk

- **8.1** Record: affects btrfs users who enable quotas.
- **8.2** Record (for the dependent fix): needs a failure during quota
  enable after the quota root has been COWed onto the dirty list.
  Requires CAP_SYS_ADMIN, and syzbot reproduced it.
- **8.3** Record: the candidate's own failure mode is none. The
  dependent fix's is a KASAN use-after-free, rated HIGH.
- **8.4** Record: the candidate's own benefit is nothing. Its risk is
  close to zero because behaviour is identical. Its value is that it
  lets a syzbot use-after-free fix apply as-is instead of needing a
  hand-adapted backport.

## Phase 9: Synthesis

- **For:** it is a real prerequisite, textual and semantic, for the
  syzbot use-after-free fix 58e844c3ba387. It has no behaviour change,
  is small, reviewed by maintainers, and applies cleanly as part of the
  chain.
- **Against:** by itself it fixes no bug. It needs 1cf81f2196914 for
  context, though that is a leak fix and a candidate in its own right.
- **Unresolved:** I did not compile the three-patch chain. The diff is a
  mechanical label merge and the pieces it relies on are all present in
  7.3.6.

**Stable rules:**
1. Obviously correct: PASS.
2. Fixes a real bug: FAIL standalone, PASS as a dependency.
3. Important issue: PASS via the use-after-free fix it enables.
4. Small: PASS (36 lines).
5. No new features: PASS.
6. Applies: PASS with 1cf81f2196914 applied first.

**Exception category:** none. This would be carried as a `Stable-dep-
of:` 58e844c3ba387.

## Verification

- [Phase 1] Tags read with `git show`: no Fixes or Reported-by on the
  candidate. The dependent commit has syzbot Reported-by and Closes
  tags.
- [Phase 2] Walked every goto target before and after the change.
  `btrfs_put_root` and `btrfs_free_path` both handle NULL (disk-
  io.c:1839, ctree.c:149).
- [Phase 3] `git log v7.3..origin/master -- fs/btrfs/qgroup.c` shows the
  order 1cf81f2196914 → aad3c3c84f065 → 58e844c3ba387. `git blame` puts
  the labels in 2012 and the put in 2020.
- [Phase 3] `git show 58e844c3ba387`: its `if (quota_root)` and
  `list_del_init` hunk sits inside the merged `out:` block.
- [Phase 4] b4 dig, then `b4 mbox` of both threads: Qu's Reviewed-by on
  4/6, no NAKs. Boris and Qu reviewed the v4 use-after-free series.
- [Phase 4] lei search of lore for `btrfs_quota_enable`: no stable-list
  discussion of this chain.
- [Phase 5] `btrfs_create_tree()` sets `BTRFS_ROOT_TRACK_DIRTY`.
  `add_root_to_dirty_list()` moves the root onto `dirty_cowonly_roots`.
  The 7.3.6 error path puts the root without unlinking it.
- [Phase 6] `git describe` gives v7.3.6. Apply checks against a
  throwaway index: candidate alone FAIL; prereq + candidate + use-after-
  free fix all OK; prereq + use-after-free fix without candidate FAIL.
- [Phase 6] presence.sh: all four commits are absent from pending-7.3.
- UNVERIFIED: no build of the three-patch chain was run.

**YES**

 fs/btrfs/qgroup.c | 36 +++++++++++++++++-------------------
 1 file changed, 17 insertions(+), 19 deletions(-)

diff --git a/fs/btrfs/qgroup.c b/fs/btrfs/qgroup.c
index 67140e5a8bbdc..924ee3d0b528d 100644
--- a/fs/btrfs/qgroup.c
+++ b/fs/btrfs/qgroup.c
@@ -997,7 +997,7 @@ static int btrfs_clean_quota_tree(struct btrfs_trans_handle *trans,
 int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 		       struct btrfs_ioctl_quota_ctl_args *quota_ctl_args)
 {
-	struct btrfs_root *quota_root;
+	struct btrfs_root *quota_root = NULL;
 	struct btrfs_root *tree_root = fs_info->tree_root;
 	struct btrfs_path *path = NULL;
 	struct btrfs_qgroup_status_item *ptr;
@@ -1074,6 +1074,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 	quota_root = btrfs_create_tree(trans, BTRFS_QUOTA_TREE_OBJECTID);
 	if (IS_ERR(quota_root)) {
 		ret =  PTR_ERR(quota_root);
+		quota_root = NULL;
 		btrfs_abort_transaction(trans, ret);
 		goto out;
 	}
@@ -1082,7 +1083,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 	if (unlikely(!path)) {
 		ret = -ENOMEM;
 		btrfs_abort_transaction(trans, ret);
-		goto out_free_root;
+		goto out;
 	}
 
 	key.objectid = 0;
@@ -1093,7 +1094,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 				      sizeof(*ptr));
 	if (unlikely(ret)) {
 		btrfs_abort_transaction(trans, ret);
-		goto out_free_path;
+		goto out;
 	}
 
 	leaf = path->nodes[0];
@@ -1129,7 +1130,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 		goto out_add_root;
 	if (unlikely(ret < 0)) {
 		btrfs_abort_transaction(trans, ret);
-		goto out_free_path;
+		goto out;
 	}
 
 	while (1) {
@@ -1148,14 +1149,14 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 			if (unlikely(!prealloc)) {
 				ret = -ENOMEM;
 				btrfs_abort_transaction(trans, ret);
-				goto out_free_path;
+				goto out;
 			}
 
 			ret = add_qgroup_item(trans, quota_root,
 					      found_key.offset);
 			if (unlikely(ret)) {
 				btrfs_abort_transaction(trans, ret);
-				goto out_free_path;
+				goto out;
 			}
 
 			qgroup = add_qgroup_rb(fs_info, prealloc, found_key.offset);
@@ -1163,13 +1164,13 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 			ret = btrfs_sysfs_add_one_qgroup(fs_info, qgroup);
 			if (unlikely(ret < 0)) {
 				btrfs_abort_transaction(trans, ret);
-				goto out_free_path;
+				goto out;
 			}
 			ret = btrfs_search_slot_for_read(tree_root, &found_key,
 							 path, 1, 0);
 			if (unlikely(ret < 0)) {
 				btrfs_abort_transaction(trans, ret);
-				goto out_free_path;
+				goto out;
 			}
 			if (ret > 0) {
 				/*
@@ -1186,7 +1187,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 		ret = btrfs_next_item(tree_root, path);
 		if (unlikely(ret < 0)) {
 			btrfs_abort_transaction(trans, ret);
-			goto out_free_path;
+			goto out;
 		}
 		if (ret)
 			break;
@@ -1197,21 +1198,21 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 	ret = add_qgroup_item(trans, quota_root, BTRFS_FS_TREE_OBJECTID);
 	if (unlikely(ret)) {
 		btrfs_abort_transaction(trans, ret);
-		goto out_free_path;
+		goto out;
 	}
 
 	ASSERT(prealloc == NULL);
 	prealloc = kzalloc_obj(*prealloc, GFP_NOFS);
 	if (!prealloc) {
 		ret = -ENOMEM;
-		goto out_free_path;
+		goto out;
 	}
 	qgroup = add_qgroup_rb(fs_info, prealloc, BTRFS_FS_TREE_OBJECTID);
 	prealloc = NULL;
 	ret = btrfs_sysfs_add_one_qgroup(fs_info, qgroup);
 	if (unlikely(ret < 0)) {
 		btrfs_abort_transaction(trans, ret);
-		goto out_free_path;
+		goto out;
 	}
 
 	/*
@@ -1243,7 +1244,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 			clear_bit(BTRFS_FS_SQUOTA_ENABLING, &fs_info->flags);
 			fs_info->qgroup_enable_gen = 0;
 		}
-		goto out_free_path;
+		goto out;
 	}
 
 	/*
@@ -1260,7 +1261,7 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 
 	/* Skip rescan for simple qgroups. */
 	if (btrfs_qgroup_mode(fs_info) == BTRFS_QGROUP_MODE_SIMPLE)
-		goto out_free_path;
+		goto out;
 
 	ret = qgroup_rescan_init(fs_info, 0, 1);
 	if (!ret) {
@@ -1285,18 +1286,15 @@ int btrfs_quota_enable(struct btrfs_fs_info *fs_info,
 		ret = 0;
 	}
 
-out_free_path:
-	btrfs_free_path(path);
-out_free_root:
-	if (ret)
-		btrfs_put_root(quota_root);
 out:
+	btrfs_free_path(path);
 	if (ret) {
 		/*
 		 * Free all qgroups previously added with add_qgroup_rb() and
 		 * sysfs entries.
 		 */
 		btrfs_free_qgroup_config(fs_info);
+		btrfs_put_root(quota_root);
 	}
 	mutex_unlock(&fs_info->qgroup_ioctl_lock);
 	if (ret && trans)
-- 
2.53.0

