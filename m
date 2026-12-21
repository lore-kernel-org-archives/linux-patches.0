Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873519;
	b=HAO6ksV165FrRZOqcuH+6PHIRM4dXBnZ/APaSEzUVFDB+bIdsIL6Gb7YvaJCfiS/vUD9
	 /8z/ceJo7e5R5pJPIXUbMT0Xu+9KrnpVriVLQ2/6Ed75wi4cD/2rLjb1OnGkY0VI0cMXw
	 RBNoPwddm/QoJcykvnHWhXB4FQZFN1dPI66bcMpZjVEhcIgc5vY89wcO1bQY+nQqtkflV
	 nuZO476urDnWSS1mJDYulsgVJd9RHon1xIotsyhWg76E8wJ0LJYLqNgYeX48Q1xPT0lnH
	 MqTRey0LVlXcFujXYJx/3fCptoylv8e5P5Ztp3JEgrK5prGsnUOj/X2XptxwIdVW7Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873519;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=75ah1bk++Z/af0t65ExhEDlbpMpBmTStdLRXdonagsM=;
	b=MoXxle17+kgMY2I4xwCX7ZCZhx5i9FNjFY/3DN7QWcNq+5y0UtgvbsnX+bAw6+0wnfVp
	 t3JQ3RVRJE1ZzvvbgYXgN/oZ951sOn398OrOXdgFicNsjm10FdQuAtYfinkvhk9OWQD/A
	 3mp1xiS7H9lnWXKFdsX8Nzgxhz/hIlULQtJ9FLIjpobQfgdzX6Ts58v47P8lV3R5HITuu
	 HzY/Rsf0dU6wbM0/ULOS8k36lzoV7WRTeWaiYTeDOv1a8lAGkCMSWkaIYjbx/zFM+hq6D
	 yNxqJWtdnVCXCGOyPG1Hf5T3vcvhiFHpgn/x7x87XFJtsydNHxt72ixPeMJf3kxZoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksBuHD+B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D1E608BA6D;
	Mon, 21 Dec 2026 17:18:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ksBuHD+B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55D41F000D9;
	Mon, 21 Dec 2026 17:18:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873519;
	bh=75ah1bk++Z/af0t65ExhEDlbpMpBmTStdLRXdonagsM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ksBuHD+BchgGSNk/fZi/pUe2FfySoB2/S6KB+2hFe95CZxwLyEntQycf/Qbi30Oj+
	 SrHoxvhnnVe0/aMNb41+MGZ2K/W8M0tLtx02FkNpTslr+6yH4ySwm6XAjCgPORBjOJ
	 65tKEKHXQIkZZFuN1/xehIoU8/wtm8RqdYKMadYQIU78xrOFdeDGY5lHYiAZNCg1cl
	 wVO6EZlZnfL4o7hpgklguRI7kvNMWdKidG4LRbVQFCTya5zDaMRX9jAJpVdSK/8yQC
	 3i6z/wwxswadPUu6bdiWkZa1zgyyt4Wb7E+ZAYblV6nCHRBz3UHdnbqC/+jPn8i9SA
	 Mwsrr7+awu3cQ==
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
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: fix off-by-one max tree level bound when replaying log trees
Date: Mon, 21 Dec 2026 11:51:29 -0500
Message-ID: <20261221171316.1184659-174-sashal@kernel.org>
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

[ Upstream commit eb11039d8a3cab58c658ff4b8b14aa4b00961e46 ]

In walk_up_log_tree() we are bounding the loop iteration to 7 levels
instead of 8. This is a bug since the maximum number of levels for a
tree is 8 and they go from 0 (leaf level) to 7, so the loop condition
should be:

   i < BTRFS_MAX_LEVEL (which 8)

and not

   i < BTRFS_MAX_LEVEL - 1 (7)

This means that in case if we ever get a log tree with 8 levels, which
theoretically should be impossible specially because they are very
short lived, we would miss replaying large parts of the log tree.

Link: https://sashiko.dev/#/bug/linux-8d5b7229-3920-47fa-ad36-3a7ddd02f0e7
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `eb11039d8a3c` to the checked-out `v7.3.6` tree.** When a
Btrfs log root at level 7 has multiple children, the current walker
reports completion after the first child’s subtree. The caller’s final
check processes the root block itself, but it never visits the remaining
leaves. Recovery can therefore succeed while omitting changes recorded
by `fsync()`. The one-line fix applies cleanly and passed a focused test
across all eight valid root levels. How often a real log reaches level 7
remains unverified.

## Verification

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `btrfs`, action `fix`. The subject
  identifies an off-by-one bound in log-tree replay. A path-limited
  subject search found upstream commit
  `eb11039d8a3cab58c658ff4b8b14aa4b00961e46`.
- **1.2 Record:** `git show` identified five trailers, in order: `Link`
  to the Sashiko report, `Reviewed-by: Qu Wenruo <wqu@suse.com>`,
  `Signed-off-by: Filipe Manana <fdmanana@suse.com>`, `Reviewed-by:
  David Sterba <dsterba@suse.com>`, and `Signed-off-by: David Sterba
  <dsterba@suse.com>`. There were no `Fixes`, `Reported-by`, `Tested-
  by`, `Acked-by`, or `Cc` trailers. [Sashiko
  report](https://sashiko.dev/#/bug/linux-8d5b7229-3920-47fa-
  ad36-3a7ddd02f0e7)
- **1.3 Record:** Manana explains that the loop excludes level 7 even
  though levels 0 through 7 are valid. He expects an eight-level log to
  be exceptionally unlikely because logs are short-lived. The submission
  describes incomplete replay and gives no affected version, observed
  incident, crash trace, or reproducer. [Original
  submission](https://lore-kernel.gnuweeb.org/linux-btrfs/b8a17190faf584
  6c5d843cef9c0887a050eaf98f.1794513725.git.fdmanana%40suse.com/)
- **1.4 Record:** This is an explicit correctness fix. The changed
  condition determines whether recovery visits another subtree.

### Phase 2 — Diff and fix quality

- **2.1 Record:** `git show --numstat` and the zero-context diff
  identify one hunk, one insertion and one deletion in `fs/btrfs/tree-
  log.c`. The sole modified function is `walk_up_log_tree()`. [Changed
  loop](/home/sasha/linux-cve/fs/btrfs/tree-log.c:3067)
- **2.2 Record:** Before the change, ascent from level 6 exits with `1`
  before examining the level-7 root’s next slot. `walk_log_tree()`
  treats `1` as completion. After the change, ascent examines that slot
  and returns `0` when another child remains, so the caller descends
  again. Once the root is exhausted, ascent processes it and clears its
  path entry, which prevents duplicate processing by the caller’s
  fallback. [Ascent and caller](/home/sasha/linux-cve/fs/btrfs/tree-
  log.c:3067)
- **2.3 Record:** This is a traversal off-by-one. `BTRFS_MAX_LEVEL` is
  8, and both `nodes[]` and `slots[]` have eight entries. The corrected
  comparison admits index 7 and stops before indexing at 8. [Level
  definition](/home/sasha/linux-cve/include/uapi/linux/btrfs_tree.h:16)
  · [Path arrays](/home/sasha/linux-cve/fs/btrfs/ctree.h:57)
- **2.4 Record:** The change is surgical. Paths are zero-initialized, so
  shallower trees still stop at an empty entry. I applied the patch to a
  temporary copy of the local source, extracted the corrected function,
  and compiled it with stubbed buffer operations and bounds/undefined-
  behavior instrumentation. All 16 root-level and cleanup-mode
  combinations passed, including sibling advancement and single release
  of exhausted nodes. A separate level-7 callback-error case also
  passed. This was a function-level test. [Path
  allocation](/home/sasha/linux-cve/fs/btrfs/ctree.c:139)

### Phase 3 — Git history

- **3.1 Record:** Ordinary blame identifies `d397712bcc6a7`, a
  checkpatch cleanup. Its diff shows that it only changed spacing on
  this line. Whitespace-insensitive blame and the original source
  identify Chris Mason’s `e02119d5a7b43`, which introduced the tree log
  in 2008. Ancestry checks place it in `v2.6.29-rc1` and `HEAD`, after
  `v2.6.28`. The old comparison is present in the `v2.6.29-rc1` source.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspecting
  `e02119d5a7b43` directly established the origin independently.
- **3.3 Record:** The last 20 local changes to `tree-log.c` include
  `368f20e65afa4` for extent-buffer preallocation and `36f9aafa46f5b`
  for an fsync transaction fallback. Comparing `HEAD` with the
  candidate’s parent showed differences elsewhere in the file and none
  in the walker.
- **3.4 Record:** A path-limited author history shows Manana regularly
  fixes Btrfs code, including the lost error return in
  `btrfs_alloc_logged_file_extent()` (`2efc6bf370d9e`). His nearby
  upstream commits also cover separate Btrfs issues. The local
  `MAINTAINERS` entry names reviewer David Sterba as Btrfs maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:5675)
- **3.5 Record:** A path-limited history search found `60ac80242be1c`,
  an earlier parameter rename. The candidate uses only the existing
  constant, path entries, and loop body. The parent comparison and clean
  application confirm it can stand alone.

### Phase 4 — Mailing list and bug report

- **4.1 Record:** `b4 dig -c eb11039d8a3c` matched the original patch by
  patch ID. `-a` found a single v1 dated November 12, 2026. I read the
  two-message thread saved with `-m`. Qu Wenruo supplied his review
  without requesting changes or nominating it for stable. [Patch
  thread](https://lore.kernel.org/linux-btrfs/b8a17190faf5846c5d843cef9c
  0887a050eaf98f.1794513725.git.fdmanana@suse.com/T/)
- **4.2 Record:** `b4 dig -w` listed `fdmanana@kernel.org` and `linux-
  btrfs@vger.kernel.org`. Qu’s review appears in his reply. Sterba’s
  review and sign-off appear in the upstream commit. [Qu’s
  reply](https://lore.kernel.org/linux-
  btrfs/94f4e7fc-0aa6-4cf1-876a-e41c0c1a2523@suse.com/)
- **4.3 Record:** The Sashiko report rates the conditional data-loss
  consequence **Critical**, identifies skipped siblings, and records
  `has_reproducer: false`. I found no verified affected-user count or
  field incident. The report details were available through the site’s
  API. [Sashiko report
  data](https://sashiko.dev/api/bug?slug=linux-8d5b7229-3920-47fa-
  ad36-3a7ddd02f0e7)
- **4.4 Record:** The revision search, thread, and Btrfs archive subject
  search identify one standalone patch and its review. No companion
  patch was found.
- **4.5 Record:** Direct archive page requests failed. The public-inbox
  mailbox search returned “No results found” on the stable list for the
  exact subject and for `walk_up_log_tree` during November 2026. A
  control query returned stable-list mail. I found no stable-specific
  nomination or objection in those searches.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Semcode was unavailable. The diff and local source
  identify `walk_up_log_tree()` as the only modified function.
- **5.2 Record:** `git grep` found one direct caller, `walk_log_tree()`.
  That walker has three call sites: two in `btrfs_recover_log_trees()`
  and one in `free_log_tree()`. The latter also serves transaction-time
  log cleanup. [Recovery](/home/sasha/linux-cve/fs/btrfs/tree-
  log.c:7755) · [Cleanup](/home/sasha/linux-cve/fs/btrfs/tree-
  log.c:3604)
- **5.3 Record:** Ascent reads the item count, advances a slot or calls
  `wc->process_func`, optionally calls `clean_log_buffer()`, then drops
  the buffer reference. Crucially, `replay_one_buffer()` immediately
  returns for internal nodes. Calling it on the root cannot recover
  items in skipped leaves. [Replay callback](/home/sasha/linux-
  cve/fs/btrfs/tree-log.c:2741)
- **5.4 Record:** The mount path runs `open_ctree()` →
  `btrfs_replay_log()` → `btrfs_recover_log_trees()` → `walk_log_tree()`
  → `walk_up_log_tree()`. A pending log and enabled replay gate the
  mount path. On the write side, `btrfs_sync_file()` can log and sync
  changes before a full transaction commit. This connects the traversal
  omission to the durability users expect from `fsync()`. [Mount
  gate](/home/sasha/linux-cve/fs/btrfs/disk-io.c:3758) · [File
  sync](/home/sasha/linux-cve/fs/btrfs/file.c:1688) · [Tree-log
  semantics](/home/sasha/linux-cve/fs/btrfs/tree-log.c:227)
- **5.5 Record:** Searching sibling walkers found that
  `walk_up_reloc_tree()` already uses `i < BTRFS_MAX_LEVEL &&
  path->nodes[i]` to ascend and inspect sibling slots. [Relocation
  walker](/home/sasha/linux-cve/fs/btrfs/relocation.c:1341)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138e`. The Makefile agrees. The checked-out source contains
  the faulty bound at line 3067 and matches `HEAD`.
  [Makefile](/home/sasha/linux-cve/Makefile:2) · [Local
  comparison](/home/sasha/linux-cve/fs/btrfs/tree-log.c:3067)
- **6.2 Record:** `git apply --check --verbose` passed for the upstream
  diff. Applying it to the temporary local source produced the same
  walker as upstream. No backport adjustment is needed.
- **6.3 Record:** The candidate is not an ancestor of `HEAD`. The local
  file history, current walker, and caller’s root-only fallback confirm
  that this checkout has no equivalent correction.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, filesystem-specific. Btrfs uses this
  code for crash recovery and log cleanup. The build gate is
  `CONFIG_BTRFS_FS`. [Build rule](/home/sasha/linux-cve/fs/Makefile:120)
- **7.2 Record:** The latest 20 `fs/btrfs` commits in `HEAD` include
  recent fixes to ordered extents, qgroups, and defragmentation. The
  subsystem is active, while blame establishes that this particular
  bound dates to the original log implementation.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is Btrfs users whose log
  reaches maximum height. The workspace’s current `.config` disables
  Btrfs. The source-tree fix applies to kernels built from this checkout
  with Btrfs enabled.
- **8.2 Record:** For replay to omit siblings, a level-7 log root must
  have more than one child. Both the superblock log-level check and the
  tree-node checker admit level 7. Ordinary file sync can populate a
  log, but I did not verify a workload that produces this height.
  Mounting Btrfs requires `CAP_SYS_ADMIN` through the checked mount
  path. An unprivileged trigger remains unverified. [Superblock
  check](/home/sasha/linux-cve/fs/btrfs/disk-io.c:2444) · [Node
  check](/home/sasha/linux-cve/fs/btrfs/tree-checker.c:2608) · [Mount
  capability check](/home/sasha/linux-cve/fs/super.c:771)
- **8.3 Record:** **CRITICAL if triggered.** The traversal can return
  success without replaying logged inode, directory, or extent updates
  under later children. That is a silent loss of recoverable state. The
  control flow establishes this consequence for the stated tree shape.
  Production incidence remains unknown. [Replay
  stages](/home/sasha/linux-cve/fs/btrfs/tree-log.c:7904)
- **8.4 Record:** The benefit is preserving acknowledged updates during
  recovery in this boundary case. Regression risk is very low: one
  comparison changes, the added index is valid, and the focused test
  exercised sibling advancement, exhaustion, cleanup, and error
  propagation. The conditional severity outweighs the narrow scope of
  exposure.

### Phase 9 — Stable rules and decision

- **9.1 Record:** The evidence for backporting is the verified traversal
  error, its direct effect on recovery, independent review, focused
  test, and clean fit to `v7.3.6`. The counterweight is the author’s
  assessment that a maximum-height log is exceptionally unlikely.
  **Unverified:** production frequency and end-to-end crash recovery on
  a real eight-level log. The verdict relies on the demonstrated control
  flow and supported depth.
- **9.2 Record:** The six requested checks against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8) are:

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Valid array bound, two
  reviewers, focused compiled test |
  | Fixes a real user-affecting bug | PASS | Early completion skips
  logged updates for a valid root shape |
  | Important issue | PASS | Silent loss of recoverable `fsync()` state
  |
  | Small and contained | PASS | One changed line in one private
  function |
  | No new feature or API | PASS | Only the loop bound changes |
  | Applies to the local tree | PASS | Upstream patch passes `git apply
  --check` on `v7.3.6` |

- **9.3 Record:** No exception category applies. This qualifies as a
  filesystem correctness fix.
- **9.4 Record:** Backport the upstream change unchanged to this
  checkout.

**YES**

 fs/btrfs/tree-log.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-log.c b/fs/btrfs/tree-log.c
index a95df51986b86..a84eb6b7cc722 100644
--- a/fs/btrfs/tree-log.c
+++ b/fs/btrfs/tree-log.c
@@ -3064,7 +3064,7 @@ static noinline int walk_up_log_tree(struct btrfs_path *path, int *level,
 	int slot;
 	int ret;
 
-	for (i = *level; i < BTRFS_MAX_LEVEL - 1 && path->nodes[i]; i++) {
+	for (i = *level; i < BTRFS_MAX_LEVEL && path->nodes[i]; i++) {
 		slot = path->slots[i];
 		if (slot + 1 < btrfs_header_nritems(path->nodes[i])) {
 			path->slots[i]++;
-- 
2.53.0

