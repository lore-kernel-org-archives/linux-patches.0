Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874436;
	b=mv3SEsdiU17JyILc/p/hxRIIgIy2mpxYqr134gH3eWA+U6Fg6sNbTA1xYTDJQJB7HryZ
	 jSWnhIGp1GLCDRe73E7t3O7F6IWNZW2M6MwzlT9OLHyy5xlclloufXfD+ep6NJVEBqul3
	 o2KfNkTIg4MZCwQqEB2cMwgHA+g0Z5cTEysJnVt/p6VQ5I7W7dr6ro4gSKXTfVSlW2Jdz
	 Csjes2SMYTMPLxqtio2/3c7A2qpudVPBHgOBwo2FuCj6PK/16nmW9KnWUDzsYtqAxc0lw
	 BGO1lnpxti9d+NLfferbZCxPgaEUgprVNJrn691ulq21ERJ/r5FEBbX/iBdre1xnR7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874436;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JSDT+mUYe62DvS9y/N4rgFdoGyd6iqhoA4PThtdeao4=;
	b=b01haEDiS0xejq/zMpqQxGw78Mouzj0m7c/2G7bfRK6073fNVOsJh80WujTPcrZDvX84
	 pHt7zo9kf6X8AzuN8KSTx0Wdj5fKKTmNRt9R08Ba2vComiQV/0wW04aGAfcMEMlcE6ONo
	 8qLJe8rwBbPEvcGEycus/7/bM0M4TGQqGfbbzWpc8hBnotNmyhStxt8QftwRwdDpnceE7
	 TNNy7bB8DVN7TwF4PXKoZoYfkbvx3faRSeO3Ehoedl/F8VlkO7Qa5eG69fP4lmEBSJr8N
	 vNIrEU1qmQEHQrJJlf0SCwLYaFBwFvURjcWTROHSI4Jos/08/RiPSdtlwJLlXJVRzdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+rLxOJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB8FA60A2BFB;
	Mon, 21 Dec 2026 17:33:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M+rLxOJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E4E91F000DC;
	Mon, 21 Dec 2026 17:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874436;
	bh=JSDT+mUYe62DvS9y/N4rgFdoGyd6iqhoA4PThtdeao4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M+rLxOJNxSBcyNpMiIp1t7bjWQ4AxjPZwvo0MNLXX7We0i5QaPC3PMuGxWlIgCeqY
	 IH/pI+50Kis04ajx8Pn+2RPrB3e+NJH0qGYFvEV5uravroEg6tyQtbF01bEIZkYetq
	 Ig6yYu9am7wX7Fzn/7QCszg2kltjZeLTPMEIxTCVQHIHWLh6lqSIZXppuH+DbJEFnk
	 5EtzVegJjVMKAcU/TjOMq15o8ewvgyQHvjbnFo2J11zlUZD7aQbrwTchPOqZrGGZpq
	 U26GZj93GbID7GFINNUDa/jOQN8gXWIN9QMlti+/CkErsWIqjRydlxdUkZA9g5dnlb
	 3s16KBqnAbMSQ==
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
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: cleanup qgroup swapped blocks at root release
Date: Mon, 21 Dec 2026 11:59:36 -0500
Message-ID: <20261221171316.1184659-661-sashal@kernel.org>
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

[ Upstream commit 27f3c7c53e6d87ccb327dc439a604d14f8a04aef ]

Normally btrfs_qgroup_clean_swapped_blocks() is called when switching
the commit root of a subvolume tree.

However if a transaction is aborted before all dirty subvolumes are
linked to switch_commits, those left-over dirty subvolumes won't get
their qgroup swapped blocks cleaned up.

And since a transaction is already aborted, no new transaction is
allowed to be started, thus no way to cleanup the qgroup swapped blocks
for those subvolume trees.

Fix the problem by calling btrfs_qgroup_clean_swapped_blocks() inside
btrfs_put_root() when the last ref is dropped, so that at unmount time
those left-over qgroup swapped blocks are properly released.

This fix is inspired by the recent Sashiko reports about similar cases
on cowonly roots.

Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `27f3c7c53e6d` to the checked-out **v7.3.6** tree. If a Btrfs
transaction aborts before a dirty subvolume reaches `switch_commits`,
its separately allocated qgroup records can survive unmount. The patch
frees those records when the root loses its last reference. The one-line
change applies cleanly, both relevant objects compiled, and focused
tests passed.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `btrfs`. Action `cleanup`. The stated intent
  is to release qgroup swapped-block records at final root release.
- **1.2 Record:** The complete trailers are `Reviewed-by: Filipe Manana
  <fdmanana@suse.com>`, `Signed-off-by: Qu Wenruo <wqu@suse.com>`, and
  `Signed-off-by: David Sterba <dsterba@suse.com>`. The commit has no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or `Cc`
  trailer.
- **1.3 Record:** The author describes an abort that prevents some dirty
  subvolumes from reaching commit-root cleanup. Once the filesystem
  enters its error state, it rejects new transactions, so a later commit
  cannot drain the records. The message gives no affected version, crash
  trace, or measured leak size.
- **1.4 Record:** “Cleanup” fixes a memory leak. The records have their
  own allocations, and freeing the enclosing root loses the pointers
  needed to release them. [Record allocation](/home/sasha/linux-
  cve/fs/btrfs/qgroup.c:4761) · [Local root
  destructor](/home/sasha/linux-cve/fs/btrfs/disk-io.c:1837)

### Phase 2 — Diff and correctness

- **2.1 Record:** One file, `fs/btrfs/disk-io.c`, with **1 insertion and
  0 deletions**. The sole changed function is `btrfs_put_root()`.
- **2.2 Record:** Previously, the last-reference branch released the
  root extent buffers and eventually called `kfree(root)`. The patch
  inserts `btrfs_qgroup_clean_swapped_blocks(root)` between those
  operations. A non-final reference drop never enters that branch.
- **2.3 Record:** The helper takes the root’s swapped-block lock, frees
  every remaining record across the per-level red-black trees, resets
  the trees, and clears `swapped`. An already-clean root exits after the
  flag check. [Cleanup implementation](/home/sasha/linux-
  cve/fs/btrfs/qgroup.c:4704)
- **2.4 Record:** The placement is correct. Root allocation initializes
  the lock and trees, and the helper needs neither released extent
  buffer. The incremental cost for an empty root is one lock, flag
  check, and unlock on final release. [Root
  initialization](/home/sasha/linux-cve/fs/btrfs/disk-io.c:696)

### Phase 3 — Git history

- **3.1 Record:** `370a11b8114b` introduced both the relocation-side
  allocation and commit-root cleanup. It first appeared in **v5.1**, as
  verified against release-tag ancestry. `8c38938c7bb0` later
  consolidated final destruction in `btrfs_put_root()`. Both the
  allocation and the cleanup gap exist in v7.3.6.
- **3.2 Record:** There is no `Fixes:` target. Blame, the introducing
  diff, and ancestry independently establish the origin.
- **3.3 Record:** This was patch 2 of 3. Its neighbors, `7d69a15748fe`
  and `6ad5b356020d`, change `dirty_cowonly_roots` list management. The
  local file history also contains zoned-metadata abort cleanup, which
  handles different objects.
- **3.4 Record:** Qu Wenruo authored the original swapped-block
  infrastructure and multiple subsequent qgroup changes. The local
  `MAINTAINERS` lists David Sterba as Btrfs maintainer. Sterba signed
  this commit, and Filipe Manana reviewed it. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:5675)
- **3.5 Record:** The helper, declaration, initialization, and final-
  reference branch are all present locally. This patch can be applied
  independently of its series neighbors.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the committed diff by patch ID to v2
  patch 2/3. The v1 series had two patches. The v2 cover letter
  identifies final-root cleanup as a newly added fix for a rare leak.
  The matching thread contains Manana’s review without an objection or
  request for changes to this patch. The Btrfs archive search found no
  later revision. [Original patch](https://patch.msgid.link/cad321ec8150
  8ed69b1739cd91ff5c5408b5f1fa.1791869895.git.wqu@suse.com) · [v2 cover
  letter](https://lore.kernel.org/linux-
  btrfs/cover.1791869895.git.wqu@suse.com/)
- **4.2 Record:** `b4 dig -w` listed Qu Wenruo and `linux-
  btrfs@vger.kernel.org`. Manana replied on-list with his `Reviewed-by`.
  [Review reply](https://lore.kernel.org/linux-
  btrfs/CAL3q7H6Lr6-aEawbkw7yesxQZ4h_otkdp9O-tU=NrBuNs-
  yBjQ@mail.gmail.com/)
- **4.3 Record:** The Sashiko reference concerns related cow-only roots.
  The submission supplies no direct user report, sanitizer finding, or
  affected-user count for this subvolume leak. [Series
  explanation](https://lore.kernel.org/linux-
  btrfs/cover.1791869895.git.wqu@suse.com/)
- **4.4 Record:** Patch 1 makes quota-root unlinking safe for the list
  walk introduced by patch 3. Patch 2 releases records owned by a
  subvolume root and uses neither change. [Series cover
  letter](https://lore.kernel.org/linux-
  btrfs/cover.1791869895.git.wqu@suse.com/)
- **4.5 Record:** The stable archive returned no match for the candidate
  subject or abbreviated SHA. A broader subject search found the
  separate after-COW flag fix. I found no stable-specific nomination or
  objection for this change.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `btrfs_put_root()` is the only modified function.
  `btrfs_qgroup_clean_swapped_blocks()` is an existing callee.
- **5.2 Record:** The local source has 121 direct calls to
  `btrfs_put_root()` in 66 functions across 21 Btrfs files, including
  tests. The relevant unmount callers are `btrfs_free_fs_roots()` and
  `btrfs_drop_and_free_fs_root()`. The last-reference check limits which
  calls execute the added cleanup. [Complete caller and line-number
  inventory](/tmp/btrfs-qgroup-review.DWBKCMgy/callers.txt)
- **5.3 Record:** The destructor checks the reference count, releases
  root-owned resources, and frees the root. The added helper uses the
  embedded lock, tree traversal, and `kfree()`; it performs no I/O and
  starts no transaction. [Destructor](/home/sasha/linux-
  cve/fs/btrfs/disk-io.c:1837) · [Helper](/home/sasha/linux-
  cve/fs/btrfs/qgroup.c:4704)
- **5.4 Record:** A balance can reach relocation-tree merging, then
  `replace_path()`, which records the swap. During commit,
  `commit_fs_roots()` can return on a relocation-root update error
  before adding the current root to `switch_commits`. On unmount,
  `btrfs_put_super()` calls `close_ctree()`, which releases filesystem
  roots. This establishes both the allocation path and the path that
  loses pending records. [Relocation](/home/sasha/linux-
  cve/fs/btrfs/relocation.c:1241) · [Commit ordering](/home/sasha/linux-
  cve/fs/btrfs/transaction.c:1538) · [Unmount
  cleanup](/home/sasha/linux-cve/fs/btrfs/disk-io.c:4589)
- **5.5 Record:** Copy-on-write can consume an individual record.
  Successful commit drains outstanding records through
  `switch_commit_roots()`. In the local tree, that is the only caller of
  the bulk cleanup helper. [COW removal](/home/sasha/linux-
  cve/fs/btrfs/qgroup.c:4885) · [Commit cleanup](/home/sasha/linux-
  cve/fs/btrfs/transaction.c:198)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138e`. The Makefile agrees. The destructor in this checkout
  reaches `kfree(root)` without draining the records. [Local
  destructor](/home/sasha/linux-cve/fs/btrfs/disk-io.c:1850)
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  patch without adjustment. I applied it to a temporary copy of the
  local source and compiled `disk-io.o` and `qgroup.o`. The checkout’s
  saved `.config` disables Btrfs, so these were targeted object builds.
- **6.3 Record:** Local commit `fbf5826ca9cc` corrects the `swapped`
  flag after COW removes an individual record. It leaves the final-
  release gap intact. [Local flag update](/home/sasha/linux-
  cve/fs/btrfs/qgroup.c:4887)

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, filesystem-specific. The affected code
  belongs to Btrfs quota accounting and subvolume teardown.
- **7.2 Record:** The latest 20 local Btrfs history entries include
  qgroup, inode, extent-map, defrag, and RAID changes. The subsystem is
  active, while blame dates this ownership gap to the original swapped-
  block implementation.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected builds enable Btrfs, and affected filesystems
  use **full qgroup accounting**. The allocator exits before allocating
  in disabled or simple quota mode. [Quota-mode
  selection](/home/sasha/linux-cve/fs/btrfs/qgroup.c:33) · [Allocation
  gate](/home/sasha/linux-cve/fs/btrfs/qgroup.c:4775)
- **8.2 Record:** A relocation record must remain pending when a
  transaction aborts before cleanup. The author describes this
  combination as rare. The verified balance ioctl requires
  `CAP_SYS_ADMIN`; I did not establish an unprivileged trigger. [Balance
  permission check](/home/sasha/linux-cve/fs/btrfs/ioctl.c:3444)
- **8.3 Record:** **MEDIUM severity.** Each pending record is a kernel
  allocation that remains unreclaimed after its root is freed. The
  evidence establishes a memory leak. Its field frequency, aggregate
  size, and any resulting OOM, crash, or data loss are unverified.
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  recovers every outstanding record at the point its owner disappears.
  The ordinary empty-root case is cheap, and the previously drained case
  passed a focused test.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the verified
  allocation and missing release, the initialized and reusable cleanup
  helper, independent review, clean application, and focused tests. The
  limiting factors are the rare abort path and the absence of an end-to-
  end kernel test or field measurements.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Ownership and ordering verified.
Patched objects compiled. An isolated lifetime test passed. |
| Fixes a real bug affecting users | PASS | Outstanding kernel
allocations become unreachable at root destruction. |
| Important issue | PASS | A filesystem error can leave kernel memory
allocated beyond unmount. |
| Small and contained | PASS | One added call in one function. |
| No new feature or API | PASS | Reuses an existing internal cleanup
helper. |
| Applies to this tree | PASS | The upstream diff applies to v7.3.6
without adjustment. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-leak fix.
- **9.4 Record:** Backport the single commit to this checkout. Its
  series neighbors are unnecessary for this fix.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the non-merge commit by exact subject in path-limited
history. Read its full message and ran `git interpret-trailers --parse`.
The subject, body, and three trailers match the candidate. |
| 2 | Checked the full-index diff, blob IDs, and `--numstat`. Read the
local allocation, initialization, destructor, and cleanup bodies.
Confirmed one added call and separately allocated records. |
| 3 | Blamed the destructor, transaction cleanup, and relocation call.
Inspected `370a11b8114b` and `8c38938c7bb0`. Ancestry checks placed the
original infrastructure after v5.0 and in v5.1-rc1, v5.1, and local
`HEAD`. Checked file history, author history, sibling diffs, maintainer
records, and function-name history. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read the
eight-message v2 thread and the v1 submission. Direct lore HTML requests
failed, but `b4` retrieved the mail and lore’s mailbox search returned
results for the revision and stable-list checks. |
| 5 | Used `git grep` and source inspection to enumerate callers and
trace allocation, commit, abort, COW, and unmount. Verified that
transaction start rejects a filesystem in error and that local abort
cleanup does not drain these records. |
| 6 | Verified the tag, SHA, Makefile version, saved configuration,
clean patch application, and the diff of `fbf5826ca9cc`. Built the two
objects from temporary sources and checked that `disk-io.o` references
the helper defined by `qgroup.o`. |
| 7 | Read Btrfs `MAINTAINERS`, Kconfig, and the latest 20 subsystem
history entries to establish scope and activity. |
| 8 | Checked the full-accounting and capability gates. Ran the patched
destructor and cleanup bodies in an AddressSanitizer-enabled userspace
harness with kernel-service stubs. Null root, empty root, non-final put,
final put with 24 records across eight levels, and previously drained
root all passed. |
| 9 | Compared the results with the checkout’s stable rules.
**Unverified:** live-kernel abort/unmount behavior, field incidence, and
total leaked memory per incident. The decision rests on the local
ownership path and the tested cleanup behavior. |

**YES**

 fs/btrfs/disk-io.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index 951b07cb7d047..a7210ba6de26a 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1861,6 +1861,7 @@ void btrfs_put_root(struct btrfs_root *root)
 		if (root->anon_dev)
 			free_anon_bdev(root->anon_dev);
 		free_root_extent_buffers(root);
+		btrfs_qgroup_clean_swapped_blocks(root);
 #ifdef CONFIG_BTRFS_DEBUG
 		spin_lock(&root->fs_info->fs_roots_radix_lock);
 		list_del_init(&root->leak_list);
-- 
2.53.0

