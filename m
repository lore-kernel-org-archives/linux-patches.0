Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873434;
	b=WzmF9jzQDFVmDHIuxxBFO3DEanOmNT+1NAk68QQiQPVCV5sJzMf/GcEO/XxXnefXNTgl
	 lWyg8qukpurewC9bPYb3xmqlvVF6eQVjRdKMB2ggbzuKDF32urvjP7sOl2/GvMMgDHPyP
	 5/B+Abt3T3XaKiv7i6Sne4V+soGViXgKiQfQxhx+ZR1pLjCpnFn9RyttbgMsGSyIPgjsD
	 66Q0eZQqpX6SkmcSzIDKkseMRZYKF6XpVqUyCG/vRKsuqAIqfXLOcvsQ7kh/NCeDYdm+m
	 wTG+4LNfQ0VNtuvULXd3VvowPhQG7ZuKZNtI9IoA+kJmtsNhyRI+1IRgnxjZH4zHx3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DLl3Zwct7DGG2+0T9Of8h149j7ow/pmbo1EQGcp8wLA=;
	b=M+2g/oLoi9gZZ7PzyFWpyigQ0FbJwmBBDq1PyygO/aqUJ04YSNF01ZhVDAruYrYJ5n2B
	 KGPXhvEWTI7oU2erMbiNsegffj4nmPs9q7rs7aracrgAQsmu4e+4nLsfPBLWL6PIFdLr0
	 qmK1BFksM5NqN7TQqSWyiI+An0SNzpAUcPHuKQrTM+Omy6uOFw9bGq0ARV4DqhbeuuDDw
	 X5J2AQf0x5oCTI1lBmOUTXI3SjsRS3qTR01Paalx9lwXEPlJkNxMhTNv/PMPmcHScvShI
	 r2I604mzHePavmfWNQMU4qPX4M02qS9X/ynCQUOwnH5jDzYqm76FstVYSQAEtMtcQrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Pe8rsV/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D48C8607EB2B;
	Mon, 21 Dec 2026 17:17:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pe8rsV/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2DB21F000DE;
	Mon, 21 Dec 2026 17:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873434;
	bh=DLl3Zwct7DGG2+0T9Of8h149j7ow/pmbo1EQGcp8wLA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pe8rsV/r1yBfcpQFRR7MtX2LaO5+XhuPIaWqosZV8zIUxqHlnNYtfiA7q0YLP7PCi
	 AXudzjzjvtgSRgBLPNNGXXaoKTvaIkC/oq+pXbauZwhBbWJH1sSAx0yg9YznE/VMap
	 TtxUnD1aVXzr7Uij2w128cwA9HcM19rdhMOqtGQvcEjsNbC0YzBUJZ9FO827tc46YU
	 RUgwmBXT4z1JtuxREu/1WAYmZMTNk53xYG56IIbRifopG5hN8MauiBLZ8vldMUZn3R
	 u4mbytK+qeNJZog8bPbcnyR7URRx+Pn8vBAqbuiwr+pRcUxdE6o7HeHBrnIu7yBjky
	 n0utcg7GDVBbQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>,
	Boris Burkov <boris@bur.io>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: prevent use-after-free in btrfs_transaction::switch_commits
Date: Mon, 21 Dec 2026 11:50:41 -0500
Message-ID: <20261221171316.1184659-126-sashal@kernel.org>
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

[ Upstream commit 940983a3000361ddff834a1c55bdb0e9e47ed88b ]

If a transaction is aborted during committing,
btrfs_transaction::switch_commits can be non-empty, but the
btrfs_transaction structure can be freed at the last
btrfs_put_transaction() inside cleanup_transaction().

The btrfs_root::dirty_list entry still linked into switch_commits will
point to already released memory, causing use-after-free.

Address this problem by manually deleting all entries inside
btrfs_transaction::switch_commits.

And since we're here, also release the dirty_log_pages and qgroup
swapped blocks for that root, which are only released during a
successful switch_commit_roots() call.

Reviewed-by: Boris Burkov <boris@bur.io>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport **940983a300036** ("btrfs: prevent use-after-free in
btrfs_transaction::switch_commits") to 7.3.y. It isn't a strong fix by
itself on 7.3.6, so the main reason is that the next patch in the same
series needs it. That patch, 58e844c3ba387, fixes a use-after-free
reported by syzbot and isn't in 7.3.6 yet. It should go in together with
this one.

## Phase 1: Commit message

- **1.1 Subject.** Record: [btrfs] [prevent] [stop roots staying linked
  into `cur_trans->switch_commits` after an aborted commit frees the
  transaction]
- **1.2 Tags.** Record: Reviewed-by Boris Burkov; Signed-off-by Qu
  Wenruo (author, a regular btrfs developer) and David Sterba (btrfs
  maintainer). There is no Fixes:, Reported-by:, Link: or Cc: stable.
- **1.3 Body.** Record: [When a transaction aborts partway through a
  commit, the roots already moved to `switch_commits` stay linked to
  that list] [The last `btrfs_put_transaction()` in
  `cleanup_transaction()` then frees the list head, so the end entries'
  `prev`/`next` point at freed memory] [No versions named] [The patch
  also releases `dirty_log_pages` and qgroup swapped blocks for those
  roots, which are otherwise only released by a successful
  `switch_commit_roots()`]
- **1.4 Hidden fix?** Record: [It is an explicit fix for a dangling
  pointer, plus a small leak fix on the abort path]

## Phase 2: Diff analysis

- **2.1 Scope.** Record: [`fs/btrfs/disk-io.c`, +10/-0, only
  `btrfs_cleanup_one_transaction()`] [Single-file, surgical]
- **2.2 Flow.** Record: [Before: the abort cleanup leaves
  `switch_commits` populated and the transaction struct is then kfree'd]
  [After: each root is removed with `list_del_init()`, and its
  `dirty_log_pages` and swapped blocks are released, the same per-root
  work `switch_commit_roots()` does except for swapping the commit root]
- **2.3 Mechanism.** Record: [Use-after-free / dangling list pointer,
  plus a memory leak on the abort path] [Fixed by explicit unlinking
  during transaction cleanup]
- **2.4 Quality.** Record: [Obviously correct; it mirrors
  `transaction.c:198-204`] [All three callers (`cleanup_transaction`,
  `btrfs_cleanup_transaction` at disk-io.c:5029,
  `warn_about_uncommitted_trans`) call it without holding a spinlock, so
  the `cond_resched_lock` inside `btrfs_extent_io_tree_release` is safe]
  [Only runs on error or abort cleanup; very low regression risk]

## Phase 3: Git history

- **3.1 Blame.** Record: [The `switch_commits` mechanism is old:
  `commit_cowonly_roots` lines date from 2014-2015 (Josef Bacik), and
  `btrfs_cleanup_one_transaction` from 2012 onward] [The dangling-
  pointer issue is long-standing and present in 7.3.6]
- **3.2 Fixes: tag.** Record: [None; not applicable]
- **3.3 Related commits.** Record: [Patch 2/3 of the v4 series "btrfs:
  fix a UAF where btrfs_root::dirty_list is freed but still referred"]
  [Patch 1/3 (locking consistency) was dropped after Boris's review]
  [Patch 3/3 = 58e844c3ba387 "btrfs: fix use-after-free on quota enable
  allocation failure" (syzbot), whose original message says it relies on
  this patch] [Later hardening 27f3c7c53e6d8 and 6ad5b356020db is
  optional, not a prerequisite]
- **3.4 Author.** Record: [Qu Wenruo is a core btrfs developer; applied
  by the maintainer]
- **3.5 Dependencies.** Record: [Uses only
  `btrfs_extent_io_tree_release()` and
  `btrfs_qgroup_clean_swapped_blocks()`, both present in 7.3.6
  (`qgroup.h` is already included)] [Standalone]

## Phase 4: Mailing list

- **4.1 Discussion.** Record: [b4 dig: v4 2/3 at
  `39a88e84c0b5...@suse.com`, with revisions v2, v3, v4 and a resend as
  v5 1/2] [The applied text matches v4/v5] [v4 changelog: "Also cleanup
  qgroup swapped blocks and dirty_log_pages"]
- **4.2 Reviewers.** Record: [Boris Burkov gave Reviewed-by ("Fixes look
  good overall")] [Filipe Manana's v5 comment was about leaks still left
  in `dirty_cowonly_roots`. Qu called that an existing problem, handled
  by the separate follow-up series; nobody objected to this patch]
- **4.3 Bug report.** Record: [The syzbot report (extid
  947286c775f432b073a8) belongs to patch 3: KASAN slab-use-after-free in
  `add_root_to_dirty_list()` after a failed `btrfs_quota_enable()`,
  reached from the quota ioctl and mount/remount]
- **4.4 Series.** Record: [The cover letter calls this patch "an
  existing bug exposed by Sashiko, which also affects the last UAF fix"]
  [Without it, patch 3's `list_del_init(&quota_root->dirty_list)` after
  a failed commit would write into the freed `switch_commits` head]
- **4.5 Stable.** Record: [Not mentioned on the stable list; not in
  `stable-queue/queue-7.3`]

## Phase 5: Semantic analysis

- **5.1 Function.** Record: [`btrfs_cleanup_one_transaction()`]
- **5.2 Callers.** Record: [`cleanup_transaction()` (any failed commit),
  `btrfs_cleanup_transaction()` (unmount after an error),
  `warn_about_uncommitted_trans()` (end of `close_ctree`)]
- **5.3 Callees.** Record: [List manipulation, an extent_io_tree
  release, a qgroup rbtree release]
- **5.4 Reachability.** Record: [Roots enter `switch_commits` in
  `commit_fs_roots`, `commit_cowonly_roots` and
  `btrfs_commit_transaction` (transaction.c:1408, 1551, 2536-2542)] [Any
  commit failure between those points and `switch_commit_roots()` leaves
  dangling links] [In 7.3.6 alone, I found nothing that touches those
  `dirty_list` links after the abort, because new transactions are
  refused (EROFS). So the dereference becomes real once patch 3 adds its
  `list_del_init`] [The swapped-blocks leak on abort is real but small]
- **5.5 Similar patterns.** Record: [The same per-root cleanup already
  exists in `switch_commit_roots()`]

## Phase 6: Local tree (v7.3.6)

- **6.1 Code present?** Record: [Yes, identical code at disk-io.c:4969]
- **6.2 Apply.** Record: [`git apply --check`: clean, hunk offset 14
  lines]
- **6.3 Already fixed?** Record: [No; neither 940983a300036 nor
  58e844c3ba387 is in v7.3.6]

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: [fs/btrfs; IMPORTANT, a widely used
  filesystem]
- **7.2 Activity.** Record: [Very active; many btrfs abort-path fixes in
  7.4]

## Phase 8: Impact and risk

- **8.1 Affected users.** Record: [btrfs users whose transaction commit
  aborts; the quota-enable path in particular]
- **8.2 Trigger.** Record: [A transaction abort during commit (I/O
  error, ENOMEM, corruption)] [syzbot reaches the related path through
  the quota ioctl, which needs CAP_SYS_ADMIN]
- **8.3 Severity.** Record: [On its own: latent dangling pointers plus a
  small leak, MEDIUM] [Together with patch 3: prevents a KASAN UAF
  write, HIGH]
- **8.4 Risk/benefit.** Record: [Benefit: medium alone, high as the
  companion of the syzbot fix] [Risk: very low; 10 lines on the abort
  cleanup path only]

## Phase 9: Synthesis

**For backporting:**
- The patch removes real dangling pointers into a freed transaction and
  fixes a small leak on abort.
- It is tiny, obviously correct and reviewed.
- It applies cleanly to 7.3.6.
- 58e844c3ba387, a syzbot UAF fix that applies to 7.3.6, depends on it.

**Against:**
- On 7.3.6 alone I found no code that reads the dangling links after an
  abort, so the UAF it names is mostly latent here.

**Unresolved:**
- I did not build or run anything.
- I did not look for exotic post-abort paths beyond the grep of every
  `dirty_list` user.

**Stable rules (9.2):**
1. Obviously correct and tested: **PASS**
2. Fixes a real bug: **PASS** (leak; dangling pointers that patch 3
   would dereference)
3. Important issue: **PASS**, as part of the UAF fix pair
4. Small and contained: **PASS** (+10 lines)
5. No new features or APIs: **PASS**
6. Applies to the local tree: **PASS**

**Exception category (9.3):** none applies.

## Verification
- [Phase 1] Tags: Reviewed-by Boris Burkov; no Reported-by:, Fixes: or
  Cc: stable.
- [Phase 2] Read the diff and `switch_commit_roots()`
  (transaction.c:185-221); the added loop matches its per-root cleanup.
- [Phase 3] Upstream commit 940983a300036, first in v7.4-rc1. Series
  partner 58e844c3ba387 is upstream, not in v7.3.6, and carries no
  Fixes: or stable tag.
- [Phase 3] `git log 940983a300036..origin/master --grep=940983a30003`:
  no follow-up fixes.
- [Phase 4] b4 dig `-a` and `-m`: v2→v4 history, Boris's review, Qu
  dropping patch 1/3, and the cover letter's dependency statement.
- [Phase 4] lei: the v5 thread has Filipe's comment, which Qu answered
  with the separate cleanup series (27f3c7c53e6d8, 6ad5b356020db).
- [Phase 5] Grepped every `dirty_list` user in fs/btrfs; checked the
  locking context of all three callers.
- [Phase 6] `git describe` = v7.3.6; `git apply --check` is clean; both
  helpers are declared in headers that disk-io.c includes.
- [Phase 6] Not in `~/stable-queue` queue-7.3.
- UNVERIFIED: no runtime test, and no confirmation that the syzbot
  reproducer triggers on 7.3.6. Its code path in `btrfs_quota_enable()`
  matches the pre-fix code by inspection.

**YES**

 fs/btrfs/disk-io.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index bbea7253fa2b0..951b07cb7d047 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4989,6 +4989,16 @@ void btrfs_cleanup_one_transaction(struct btrfs_transaction *cur_trans)
 		list_del_init(&dev->post_commit_list);
 	}
 
+	while (!list_empty(&cur_trans->switch_commits)) {
+		struct btrfs_root *root;
+
+		root = list_first_entry(&cur_trans->switch_commits,
+					struct btrfs_root, dirty_list);
+		list_del_init(&root->dirty_list);
+		btrfs_extent_io_tree_release(&root->dirty_log_pages);
+		btrfs_qgroup_clean_swapped_blocks(root);
+	}
+
 	btrfs_destroy_delayed_refs(cur_trans);
 
 	cur_trans->state = TRANS_STATE_COMMIT_START;
-- 
2.53.0

