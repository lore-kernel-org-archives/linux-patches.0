Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874811;
	b=Tw49C4lkjloTtAsjt0Q5jud0pjfv76xafNxJcuCu5UySKaLB5ockz4cUsjjUNg/1m4c1
	 j0Jy/bJ+x1u4mNmxaTqOme5FFzv5EYZjFTXNK7j2RcrABBNKxXv4FiJpLCYvO6xTRTJit
	 M61HiS+l8ZtArJ9qXfyRG+DOlPfYCDxJpCjIcsHHgoag0hA/v5rQQqXZUSSqWCPg+tHk+
	 8PgKlMgmdRB4F54/ybsjQ8BOYkzNVujOnXNTuOaz1kTG2MRREWk7dnlM97edAGGo8FBKm
	 DamaXb3jMNshNFnMQen6doQGqSWwQ1w/1tGyXjrHx3uYIL6gq3jC6ccyB4ZQgwgWHZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gt8t3PMXbKJXS6a4FQAYYoGiPf4bqQgZmOizhTvfnIE=;
	b=X1tFI6TL10wcakesYs+QQZy42SmiR6h6dRc4dtEn9ELVVkOhNVRZCw2aFumh4/m6f7eM
	 6zThJKIE6l/SfdY/agOTe9xBge/UR61HJSpStMCoVHwfwI/2/CXOhyMPePC461+O/c/G7
	 flTxp7FKG6BQje0P8OyP0DU4LtpdTOg1p/tJiplfcEiGS4Z+/Nx+H8fetuA1POpdg3Iwj
	 ZUiysr06pNuoc2fv5GCfazGbQjQN/Rf1OZnf50xQnha7eJqCsUDaNrVhrF5I+YO3aqLL8
	 AkTWjMKw1sOtQtf65wmkoS7MWgLVOecqHcEPEMxsTmPhMPqXIpPwep1OBIbpQEKLuDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URohhZ7V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EC85614D4E1;
	Mon, 21 Dec 2026 17:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=URohhZ7V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0753C1F000DA;
	Mon, 21 Dec 2026 17:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874811;
	bh=gt8t3PMXbKJXS6a4FQAYYoGiPf4bqQgZmOizhTvfnIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=URohhZ7V2ijt2NKZZdqkGy74HzxzbIecGBFEsJmSnxoexKSIiuHakcR6xLF85oOA3
	 lmBjCdZLZwa6HcrbRBSZCL/jnGdCf22mXZoNzq4HWrvHQ0HWmjH0Ka7zCwgIMss7ap
	 zN06Fgz+LLLnVl1Ta32aTghrjPaXA+17iUbDtNJipJ5v/t75Ysqeg8VFHlETK8xBgA
	 HCQxpNC28l7neLoCYQw4bsj5xO3QSJ/DH6f2KMq31vAeC+bTZtQkbvMvOErQe2z7Qk
	 BbdI8M2WJfsz3w8BNSXcGpnzthZlRUT3E6qNcQr6c8Jafw84yhbLPFEynpD3ah0+Tg
	 mWjK235tJ+r8w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Boris Burkov <boris@bur.io>,
	Sashiko <sashiko-bot@kernel.org>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] btrfs: fix block group ref leak when scrub races with unused bg deletion
Date: Mon, 21 Dec 2026 12:03:08 -0500
Message-ID: <20261221171316.1184659-873-sashal@kernel.org>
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

[ Upstream commit 94973b2c0914743da136fe3dd05a06e00af0ec37 ]

btrfs_delete_unused_bgs() takes a block group off fs_info->unused_bgs
with list_del_init() and, when discard is on, later moves it onto the
transaction's deleted_bgs list and takes a reference for that list
membership. Meanwhile, it is possible for scrub to add it back to the
unused block groups list:

         CLEANER                               SCRUB
  btrfs_delete_unused_bgs()
    list_del_init(&bg->bg_list)
                                        scrub_enumerate_chunks()
                                          btrfs_mark_bg_unused(bg)
                                            if (list_empty(&bg->bg_list))
                                              btrfs_get_block_group(bg)
                                              list_add_tail(unused_bgs)
    list_move(&bg->bg_list, deleted_bgs)
    btrfs_get_block_group(bg)

Other users of list_move() for bg->bg_list (like btrfs_mark_bg_unused
itself) ensure that the list was empty under the bg spin lock to decide
whether it merits a fresh reference for being linked to the list, and
we need to apply that pattern here as well.

Note that this is not abstracted to a helper function because some of
the callers have additional logic deciding whether to link it or not and
I think a twice used, twice unused helper would be more confusing than it
would be helpful.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-821034ac-556f-4d72-af2c-d04468879af8
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Boris Burkov <boris@bur.io>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `94973b2c0914` to the checked-out Linux v7.3.6 tree.** Scrub
can requeue an unused Btrfs block group and take a reference for its
list membership. When the cleaner later moves that same entry to the
transaction’s deleted list, v7.3.6 takes a second reference. Transaction
cleanup releases one, leaving the block-group object allocated. The
patch fixes that imbalance under the existing lock. A three-way merge
produced the exact intended change, the patched source compiled, and a
focused test passed for both possible list states.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `btrfs`, action `fix`. The claimed defect is a
block-group reference leak when scrub overlaps unused block-group
deletion. |
| 1.2 Tags | `Reported-by: Sashiko <sashiko-bot@kernel.org>` · `Link:
https://sashiko.dev/#/bug/linux-821034ac-556f-4d72-af2c-d04468879af8` ·
`Reviewed-by: Qu Wenruo <wqu@suse.com>` · `Signed-off-by: Boris Burkov
<boris@bur.io>` · `Reviewed-by: David Sterba <dsterba@suse.com>` ·
`Signed-off-by: David Sterba <dsterba@suse.com>`. There is one reporter
and no `Fixes`, `Tested-by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies the point where the cleaner has
unlinked the group and scrub can link it again. The claimed consequence
is an extra reference. The message gives the interleaving and explains
the ownership change. It gives no affected version, crash trace, or
runtime test result. |
| 1.4 Hidden fix | This is an explicit resource-leak fix. The comment
change documents why the reference follows a list move. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/btrfs/block-group.c`, **5 insertions and
2 deletions**. One hunk changes `btrfs_delete_unused_bgs()`. |
| 2.2 Before and after | On successful chunk removal with trimming
enabled, the old code moves the entry under `unused_bgs_lock`, unlocks,
and always takes a reference. The patch checks `list_empty()` while
holding that lock, takes a reference only for an unlinked group, then
moves the entry. |
| 2.3 Mechanism | An unlinked group needs a new reference for
`deleted_bgs`. A group requeued by scrub already owns one for
`unused_bgs`, and `list_move()` transfers its sole list entry. Both
transaction completion and abort cleanup release one reference per
entry. The old code therefore leaves one extra reference in the requeued
case. |
| 2.4 Quality | The membership test, conditional increment, and move use
the same lock that protects scrub’s insertion. `btrfs_get_block_group()`
is a refcount increment. The change introduces no lock acquisition,
allocation, error return, or interface. Regression risk is low. |

The last `btrfs_put_block_group()` frees the block-group object and its
free-space control structure only when the count reaches zero. That
makes the unmatched reference a concrete memory leak. [Reference
release](/home/sasha/linux-cve/fs/btrfs/block-group.c:187) · [Commit
cleanup](/home/sasha/linux-cve/fs/btrfs/extent-tree.c:3062) · [Abort
cleanup](/home/sasha/linux-cve/fs/btrfs/transaction.c:153)

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame points to `e3e0520b32bc`, the 2019 move
into `block-group.c`. Following the code into `extent-tree.c` showed
that `e33e17ee1098` added the unconditional get and `758f2dfcf8a2` later
introduced scrub’s requeue-with-reference path. `348a0013d54a` then
protected the list move while retaining the unconditional get. Both
sides of the leak were present by **v4.4**. |
| 3.2 `Fixes` target | No `Fixes` trailer to follow. Independent
ancestry checks place all three historical changes in local `HEAD`. The
log for `348a0013d54a` also records an fstest reproducing the
scrub/cleaner overlap. That is historical evidence for the overlap, not
a runtime test of this candidate. |
| 3.3 File history | Nearby upstream commits `3bb5ed05c1ea` and
`5612507486cd` changed failed-pass handling and low-system-space
transaction handling. They explain surrounding differences in v7.3.6.
Neither supplies part of the reference fix. |
| 3.4 Author | Boris Burkov is a recurring Btrfs contributor and
authored both nearby cleaner changes. Local `MAINTAINERS` lists David
Sterba, who reviewed and signed this fix, as Btrfs maintainer. |
| 3.5 Prerequisites | The list node, lock, reference helper, scrub
requeue, and transaction cleanup all exist locally. No prerequisite
commit is needed. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Original discussion | `b4 dig` matched the submission by patch ID.
`b4 dig -a` found one standalone v1. The downloaded thread contains
Boris’s submission and Qu Wenruo’s review. It contains no objection,
revision request, or stable nomination. [Original
thread](https://lore.kernel.org/linux-btrfs/52f2ee4b5d0879b99ea8c863ee40
403bb06c5345.1794441990.git.boris@bur.io/) |
| 4.2 Review routing | `b4 dig -w` identified Boris, `linux-
btrfs@vger.kernel.org`, and `kernel-team@fb.com`. Qu replied with
`Reviewed-by`. David’s review is recorded in the commit. [Qu’s
review](https://lore.kernel.org/linux-
btrfs/bb7bfec5-eb4a-4f8b-9dc6-d5eabdec9bc7@suse.com/) |
| 4.3 Report | Sashiko reports a permanent block-group reference leak,
rates it **Medium**, lists no duplicates, and marks the report as having
no reproducer. The number of affected users is unknown. [Sashiko report]
(https://sashiko.dev/#/bug/linux-821034ac-556f-4d72-af2c-d04468879af8) |
| 4.4 Series | The revision lookup, original subject, thread, and Btrfs
archive search identify a single patch. No companion patch was found. |
| 4.5 Stable discussion | Searches of the stable archive mirror by
subject, author/subject, and report ID returned no matching discussion.
Direct lore web requests were inaccessible, so this finding is limited
to the mirror and the downloaded thread. [Stable archive search](https:/
/yhbt.net/lore/stable/?q=s%3A%22scrub+races+with+unused+bg+deletion%22)
|

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | Only `btrfs_delete_unused_bgs()` changes. |
| 5.2 Callers | Six direct local callers were found:
`cleaner_kthread()`, `btrfs_reclaim_block_groups()`, `flush_space()`,
`btrfs_relocate_block_group()`, `btrfs_remount_ro()`, and
`close_ctree()`. The cleaner thread is the caller relevant to the
reported race. |
| 5.3 Callees and lifetime | The cleaner dequeues the group, releases
`unused_bgs_lock`, removes the chunk, and on the trimming path links the
group to `deleted_bgs`. Its `next` path drops the cleaner’s reference.
`btrfs_finish_extent_commit()` or, on abort, `btrfs_put_transaction()`
drops the separate list reference. |
| 5.4 Reachability | `BTRFS_IOC_SCRUB` → `btrfs_ioctl_scrub()` →
`btrfs_scrub_dev()` → `scrub_enumerate_chunks()` →
`btrfs_mark_bg_unused()`. The ioctl checks `CAP_SYS_ADMIN`. Scrub checks
that the group is still eligible and, with async discard off, can
requeue it under `unused_bgs_lock`. The cleaner releases that lock
between dequeue and final transfer. [Ioctl permission
check](/home/sasha/linux-cve/fs/btrfs/ioctl.c:3096) · [Scrub
requeue](/home/sasha/linux-cve/fs/btrfs/scrub.c:2874) · [Cleaner
dequeue](/home/sasha/linux-cve/fs/btrfs/block-group.c:1605) |
| 5.5 Similar patterns | `btrfs_mark_bg_unused()` and the fully-remapped
list handling already acquire a reference for a fresh insertion and move
an existing entry without another get. The patch follows that local
convention. [Unused-list handling](/home/sasha/linux-cve/fs/btrfs/block-
group.c:1866) · [Fully-remapped list handling](/home/sasha/linux-
cve/fs/btrfs/block-group.c:5001) |

### Phase 6 — Applicability to the checked-out tree

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The local cleaner still performs the unconditional get
immediately after the move and unlock. [Affected local
code](/home/sasha/linux-cve/fs/btrfs/block-group.c:1833) |
| 6.2 Backport difficulty | Plain `git apply --check` fails because
upstream context after `end_trans` starts with a comment and v7.3.6
immediately calls `btrfs_end_transaction()`. `git apply -C2 --check`
succeeds. A three-way file merge also succeeded, and its added and
removed lines matched the upstream change exactly. **Context adjustment
only.** |
| 6.3 Related fixes | The older list-locking fix is present. A separate
reclaim-list fix, `48f091fd50b2`, addresses concurrent list insertion
elsewhere. Neither balances the unconditional get at the local deletion
site. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, filesystem-specific. This is Btrfs
block-group lifetime management, built when `CONFIG_BTRFS_FS` is
enabled. [Btrfs Kconfig](/home/sasha/linux-cve/fs/btrfs/Kconfig:3) |
| 7.2 Activity | The latest 20 local Btrfs commits include fixes to
ordered extents, qgroups, zoned block groups, and RAID56. The subsystem
is active. The blame and older diffs independently establish the age of
this defect. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of Btrfs filesystems where deletion enters
the trimming branch. In this tree the branch condition is synchronous
discard **or** a zoned filesystem. [Trimming
condition](/home/sasha/linux-cve/fs/btrfs/block-group.c:1810) |
| 8.2 Trigger | Scrub must requeue the same eligible group between the
cleaner’s dequeue and its transfer to `deleted_bgs`. The direct scrub
requeue takes the non-async-discard branch. This is timing-dependent.
Direct scrub initiation requires `CAP_SYS_ADMIN`. Trigger frequency and
independent unprivileged triggering were not verified. |
| 8.3 Failure mode | **MEDIUM.** Each affected deletion retains a kernel
block-group allocation. Repeated occurrences can accumulate. The
evidence establishes the leak. It does not establish a crash, OOM, or
data loss. |
| 8.4 Trade-off | **Favorable.** The benefit is reclaiming memory that
otherwise remains allocated. The change is confined to one ownership
decision, uses existing serialization, and preserves the required
reference in the ordinary unlinked case. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the local reference
imbalance, historical evidence that scrub can requeue the group, a
maintainer-reviewed correction, and successful local applicability and
ownership checks. The limitations are the narrow timing window, unknown
field incidence, and lack of a live filesystem regression test. None
changes the reference count established from the code.

**9.2 Record:** Assessment against the requested stable criteria and the
checkout’s [stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Both ownership cases passed
a focused test using the merged transfer code. The patched translation
unit compiled. Test coverage was limited to those checks. |
| Fixes a real bug affecting users | **PASS** | The confirmed overlap
leaves an unmatched reference in local code. |
| Important issue | **PASS** | Permanent kernel memory leak on a
reachable filesystem maintenance path, assessed **MEDIUM**. |
| Small and contained | **PASS** | One function, one hunk, +5/−2 lines
including comments. |
| No new feature or API | **PASS** | Only internal reference accounting
changes. |
| Applies to the local tree | **PASS** | Verified three-way merge with
identical changed lines. |

**9.3 Record:** No exception category applies. This qualifies as a
resource-leak fix.

**9.4 Record:** Backport the reference-accounting change on its own to
v7.3.6. The neighboring transaction and space-management changes are
unnecessary.

### Verification

- **Phase 1.** Read the checkout Makefile, resolved `HEAD`, and checked
  `git describe`. The matching project directory had no memory index. A
  path-limited upstream history search and `git show` confirmed the
  candidate SHA, author, subject, body, and all trailers.
- **Phase 2.** Compared the supplied Git blobs and inspected the commit
  patch and numstat. Read both list-ownership branches, `list_move()`,
  `btrfs_get_block_group()`, the final put, and the normal and abort
  transaction drains.
- **Phase 3.** Ran line-limited blame on the cleaner and scrub, followed
  the file move, inspected the historical diffs and surrounding commits,
  and checked ancestry against release tags and `HEAD`. Read the
  historical fstest account, the path-limited file and author histories,
  and the Btrfs `MAINTAINERS` entry.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read both messages. Retrieved the linked Sashiko report through
  its public API. Direct lore web access failed for the archive queries,
  so I cross-checked the thread and searched the Btrfs and stable
  archive mirrors.
- **Phase 5.** Semcode was unavailable. Used scoped `git grep`, `rg`,
  and source inspection to enumerate callers, trace the scrub ioctl,
  verify the capability and requeue checks, and compare sibling list
  operations.
- **Phase 6.** Checked local file history, ancestry, and source for an
  equivalent fix. Ran plain and reduced-context apply checks. Repeated
  the three-way merge with regular input files and compared every
  changed line with upstream. The checkout’s Btrfs source matched `HEAD`
  after verification.
- **Phase 7.** Checked Btrfs Kconfig, Kbuild, maintainer coverage, and
  the latest 20 path-limited subsystem commits.
- **Phase 8.** Checked the trimming predicate, scrub eligibility, both
  release paths, and the zero-ref destructor. Compiled the merged
  `block-group.c` as an isolated x86-64 kernel object and verified the
  target symbol. The checkout’s existing `.config` has Btrfs disabled,
  so this was a translation-unit build.
- **Phase 9.** Ran a single-threaded ownership test with the exact
  merged conditional and move, the checkout’s tools list implementation,
  and a modeled reference counter. Starting unlinked and starting
  already linked both left one list reference plus the cleaner’s
  reference, then zero after both releases. Read the local stable rules
  and verified upstream ancestry.
- **Unverified.** No live scrub/cleaner test was run on the patched
  kernel. Production frequency, affected-user count, and an
  independently unprivileged trigger remain unknown.

**YES**

 fs/btrfs/block-group.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/block-group.c b/fs/btrfs/block-group.c
index d9e19fd6e70b2..ddbdbfaca1824 100644
--- a/fs/btrfs/block-group.c
+++ b/fs/btrfs/block-group.c
@@ -1838,12 +1838,15 @@ void btrfs_delete_unused_bgs(struct btrfs_fs_info *fs_info)
 			/*
 			 * A concurrent scrub might have added us to the list
 			 * fs_info->unused_bgs, so use a list_move operation
-			 * to add the block group to the deleted_bgs list.
+			 * to add the block group to the deleted_bgs list. In
+			 * that case the list reference moves along with it,
+			 * so only take a new one if we were not on any list.
 			 */
+			if (list_empty(&block_group->bg_list))
+				btrfs_get_block_group(block_group);
 			list_move(&block_group->bg_list,
 				  &trans->transaction->deleted_bgs);
 			spin_unlock(&fs_info->unused_bgs_lock);
-			btrfs_get_block_group(block_group);
 		}
 end_trans:
 		btrfs_end_transaction(trans);
-- 
2.53.0

