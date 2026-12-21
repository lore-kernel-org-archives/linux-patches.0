Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873488;
	b=mFEhv4uBDHxhwUkXW+AzzsvJ/tVSvFAp4gyiJHzFWexsBDs8jE5DkMDB/O8Qs1T/Bc8v
	 LrNZSNQ8qqvYPyOxewpBz04dnYw+iZ8XFumY1AD4foJWCX85ASxUUHLLuz3AoRZ3+P7U1
	 K+DwLuWDeobAcm+eDLvVGoxZNgox/lTxPOAeXioQO059LgrXV6ud8ImbcS9bV123BjwzH
	 YoKeI865ZYzwVGE32f9ivg9+8mtj3qQcnVH59O3JeoHyM0WgrAroRCtubfRsxKUE27cja
	 in9+otnBm6mY4blOHzh3OUU6Dza9vpqrJi9espC04qsEADLAe6GL+ZEk7E/RPtr4tYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=07TSkoVPG9f3zNId6U5w+qaRX4kBUfMck1IowogRWiw=;
	b=n0pxEPQytcy7fLm931CE1+Z1MSl9ldJjwO6XNWDSI3MbRm4ni5F0RW2MCKyY4l5zlU3v
	 D6zNsxwEmAdYuDQYkSYn3SYGd1SQ1QvVenP+gEyGJQieXby0TLLWCI4xSzSxCJIN8dsFt
	 TyMgdlwPu5mMEiZC6CqAKwS4MoAEknBD3Tewk1CB1osXlHI1oUX23JaH9O15uQCD0jeOI
	 E0MiIC2PMMjGw1V43wCttubjdqXlkoqHst5Eh2LJLaF4pHhmRl9Z6znb4CpNJic9LWDm/
	 dy3jZvsTyWnNah9sBMvtP3/Uxd+V5uGA49fbYJKAtvABYEoDnP0b8h6Q4/FMxU58Qzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRrpn7pX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37E1A60839CF;
	Mon, 21 Dec 2026 17:18:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MRrpn7pX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94DDF1F000D9;
	Mon, 21 Dec 2026 17:18:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873487;
	bh=07TSkoVPG9f3zNId6U5w+qaRX4kBUfMck1IowogRWiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRrpn7pXMqiwOiVOyKJ9s0s81T6IWCa8cWYHkS74e3Ch7IcIOFKrn/Idj1aG/9KC+
	 rcaEynUOUmNhj7npLnA5CGhYZftpbQv2Q4s844ni8pcype5evAcndFnNSKC72tcoCn
	 ss2zrQOJTU6faTTJrQRUPjfwveXCCq9LzWkSxqB/g1gN+hueamEZfDyEDIxqIchw5U
	 Gt43/ecc4MVZne0DPPi+W7YBnZJQg7kd/iddHhpN1zZQQ4j4GNNzl2LqIlRDL2w7c9
	 NZe+z36WyAmzyHyu47EmjSyJyz9eAIb3ETI1ohHiJk4wBmmIkCG8TIztmxq+zdnHYb
	 pdGCIwXlO9Mnw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Siddharth Mishra <smish149@asu.edu>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	clm@fb.com,
	josef@toxicpanda.com,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] btrfs: tree-checker: reject extent owner ref without simple quota
Date: Mon, 21 Dec 2026 11:51:11 -0500
Message-ID: <20261221171316.1184659-156-sashal@kernel.org>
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

From: Siddharth Mishra <smish149@asu.edu>

[ Upstream commit a1250669825f96ecc7045ab1b10cdc3d8832339d ]

[BUG]
An extent item can contain an owner ref.  The owner ref is correct only
when the super block has the SIMPLE_QUOTA bit.  If the bit is not set,
check_extent_item() gives a WARN_ON() and then accepts the leaf :

	case BTRFS_EXTENT_OWNER_REF_KEY:
		WARN_ON(!btrfs_fs_incompat(fs_info, SIMPLE_QUOTA));
		break;

For all other incorrect inline refs, check_extent_item() returns
-EUCLEAN.  After the tree-checker accepts the leaf, a free of the extent
calls btrfs_get_extent_inline_ref_type().  This function ASSERT()s the
SIMPLE_QUOTA bit.

On a kernel with CONFIG_BTRFS_ASSERT=y, a free of such an extent gives :

  WARNING: fs/btrfs/tree-checker.c:1782 at __btrfs_check_leaf
  assertion failed: btrfs_fs_incompat(fs_info, SIMPLE_QUOTA),
  in fs/btrfs/extent-tree.c:354
  kernel BUG at fs/btrfs/extent-tree.c:354!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:btrfs_get_extent_inline_ref_type.cold
  (fs/btrfs/extent-tree.c:354)
  Call Trace:
   lookup_inline_extent_backref (fs/btrfs/extent-tree.c:919)
   lookup_extent_backref (fs/btrfs/extent-tree.c:1100)
   __btrfs_free_extent.isra.0 (fs/btrfs/extent-tree.c:3319)
   __btrfs_run_delayed_refs (fs/btrfs/extent-tree.c:2134)
   btrfs_run_delayed_refs (fs/btrfs/extent-tree.c:2246)
   btrfs_commit_transaction (fs/btrfs/transaction.c:2278)
   ksys_sync (fs/sync.c:104)

Without CONFIG_BTRFS_ASSERT, the kernel gives only the WARN_ON().  Then
btrfs continues to use the owner ref.

[CAUSE]
I made a crafted image : an owner ref, no SIMPLE_QUOTA bit, and no quota
tree.  I removed the file of the extent.  At the next commit, btrfs
frees the extent and gives the BUG above.

For an owner ref without the SIMPLE_QUOTA bit, the tree-checker gives a
WARN_ON() and keeps the leaf.  For all other inline ref types, it
rejects the leaf.  Two sources can put owner refs without the
SIMPLE_QUOTA bit on a disk : a damaged or crafted image, and a kernel
without commit f2363e6fcc79 ("btrfs: fix transaction atomicity bug when
enabling simple quotas").

[FIX]
Reject the leaf with -EUCLEAN, as for all other incorrect inline refs.
Then btrfs finds the problem when it reads the leaf, and the ASSERT() is
not reached.

Link: https://syzkaller.appspot.com/bug?extid=d7d1fc7e21835ca19219
Link: https://syzkaller.appspot.com/bug?extid=4983e68a6d77180bfe33
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Siddharth Mishra <smish149@asu.edu>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a1250669825f` to the checked-out Linux v7.3.6 tree.** Its
Btrfs checker accepts an extent owner reference that the same kernel
later treats as grounds for `BUG()`. The patch rejects the inconsistent
metadata at validation time. It applies cleanly as a standalone change,
and the author reported testing both the failure case and a healthy
simple-quota filesystem. [Local checker](/home/sasha/linux-
cve/fs/btrfs/tree-checker.c:1725) · [Local assertion](/home/sasha/linux-
cve/fs/btrfs/extent-tree.c:353) · [Author’s test
results](https://lore.kernel.org/linux-
btrfs/20261103034932.1790235-3-smish149@asu.edu/)

### Phase 1 · Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `btrfs: tree-checker`. Action `reject`. The
checker should reject an extent owner reference when the superblock
lacks `SIMPLE_QUOTA`. |
| 1.2 Tags | `Link:` [syzbot checker
warning](https://syzkaller.appspot.com/bug?extid=d7d1fc7e21835ca19219)
and [syzbot extent-free
BUG](https://syzkaller.appspot.com/bug?extid=4983e68a6d77180bfe33).
`Reviewed-by:` Qu Wenruo `<wqu@suse.com>` and David Sterba
`<dsterba@suse.com>`. `Signed-off-by:` Siddharth Mishra
`<smish149@asu.edu>` and David Sterba `<dsterba@suse.com>`. These are
all six trailers. The syzbot reports are linked, and the test results
are in the submission thread. |
| 1.3 Body | The author observed a checker warning followed by an
invalid-opcode oops during extent freeing on an assertion-enabled
kernel. With assertions disabled, processing continues past the
inconsistent reference. The body identifies damaged metadata and an
older quota-enable transaction bug as possible origins. It specifies the
configuration and gives a stack trace, but gives no affected release
range. |
| 1.4 Hidden fix | This is an explicit validation fix. The decisive
change is that the checker returns an error where it previously warned
and continued. |

### Phase 2 · Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/btrfs/tree-checker.c`. One hunk in
`check_extent_item()`, **5 insertions and 1 deletion**. |
| 2.2 Control flow | Previously, the owner-ref case issued `WARN_ON()`
when the bit was clear, then broke out of the switch. The leaf could
pass the remaining checks. The new branch calls `extent_err()` and
immediately returns `-EUCLEAN`. An owner ref with the bit set follows
the existing `break`. |
| 2.3 Mechanism | This is an on-disk metadata validation bug. The
checker and the extent-ref consumer disagree about whether the same
feature-bit combination is admissible. The patch makes the checker
enforce the consumer’s existing invariant. |
| 2.4 Quality | The patch uses the same feature predicate as the
assertion and the same error convention as adjacent invalid-ref checks.
The compatibility consequence is specific and observable: a filesystem
that previously mounted despite this inconsistency can now fail to mount
when the bad leaf is read. That happened in the author’s test. [Test
report](https://lore.kernel.org/linux-
btrfs/20261103034932.1790235-3-smish149@asu.edu/) |

### Phase 3 · Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both the checker’s warning and the consumer’s assertion
blame to `d9a620f77e33`, “btrfs: new inline ref storing owning subvol of
data extents.” Ancestry checks place its first mainline release at
**v6.7**. It is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | The committed candidate has no `Fixes:`
trailer. The v1 submission named `d9a620f77e33`, independently confirmed
by blame. The body also references `f2363e6fcc79`, which moved setting
the feature bit into the quota-enable transaction. That commit is in
local `HEAD`. Its change affects the writer in `qgroup.c`. It does not
validate previously written extents. |
| 3.3 Related history | The local file’s recent changes include extref
name and parent validation, inode-ref key validation, and diagnostic
fixes. The submitted series had two patches. Its companion checks a
qgroup status item, a separate on-disk item. |
| 3.4 Author | The path-limited author search found this candidate as
Siddharth Mishra’s only matching Btrfs commit on the inspected
`origin/master`. Mishra described himself as new to Btrfs. Local
`MAINTAINERS` identifies reviewer David Sterba as the Btrfs maintainer.
[Author’s reply](https://lore.kernel.org/linux-
btrfs/20261103064141.2224566-1-smish149@asu.edu/) ·
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:5675) |
| 3.5 Dependencies | The owner-ref key, feature accessor, diagnostic
helper, and error path all exist locally. The candidate calls nothing
introduced by patch 1. Independent applicability was confirmed by the
dry run in Phase 6. |

### Phase 4 · Mailing lists and bug reports

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID to **v2,
patch 2/2**. It found v1 and v2. Qu Wenruo regarded the change as
hardening, questioned the `Fixes:` attribution, and requested changes to
the explanation. V2 moved the reproduction account into the cause
section and removed the `Fixes:` trailer. Qu reviewed the code and
objected to retaining the stable nomination. [V1
review](https://lore.kernel.org/linux-
btrfs/9b8d9f77-981e-4bcc-9d30-5c53a2c1d1b2@suse.com/) · [V2
review](https://lore.kernel.org/linux-
btrfs/b2c34370-3a6d-4864-8093-654288885616@gmx.com/) |
| 4.2 Recipients | `b4 dig -w` listed Mishra, Sterba, Wenruo, Boris
Burkov, Chris Mason, `linux-btrfs`, `linux-kernel`, and `stable`. The
committed review trailers identify Wenruo and Sterba as reviewers.
[Original submission](https://lore.kernel.org/linux-
btrfs/20261103061021.2213691-3-smish149@asu.edu/) |
| 4.3 Reports | The first syzbot dashboard lists **nine warning
observations**. Sterba identified the exact owner-ref branch in his 2024
reply. The second lists **one kernel BUG** with the failed
`SIMPLE_QUOTA` assertion and an extent-free stack during metadata
reclaim. Neither dashboard lists a syz or C reproducer. The author
subsequently reported reproducing the issue independently. The counts
measure observations, not distinct affected users. [Warning
report](https://syzkaller.appspot.com/bug?extid=d7d1fc7e21835ca19219) ·
[Sterba’s diagnosis](https://lore.kernel.org/linux-
btrfs/20240826151039.GO25962@twin.jikos.cz/) · [BUG
report](https://syzkaller.appspot.com/bug?extid=4983e68a6d77180bfe33) |
| 4.4 Series and testing | Patch 1 validates qgroup status. Patch 2
validates extent owner refs. For patch 2, the author reported that the
bad filesystem failed to mount with `-EIO` without reaching the warning
or BUG. A healthy simple-quota filesystem supported writes, extent
freeing, and remount. The `fstests` qgroup results were **34 passed, 3
not run**. [Series cover letter](https://lore.kernel.org/linux-
btrfs/20261103061021.2213691-1-smish149@asu.edu/) · [Detailed test
results](https://lore.kernel.org/linux-
btrfs/20261103034932.1790235-3-smish149@asu.edu/) |
| 4.5 Stable discussion | Stable-list searches returned the two
submission threads. The author requested stable consideration because
older writers could leave inconsistent metadata. Wenruo asked to drop
the nomination. His objection to classifying this as a fix weighs
against backporting. The observed assertion failure and matching local
code are the technical grounds for recommending it. [Reviewer’s
reply](https://lore.kernel.org/linux-
btrfs/b2c34370-3a6d-4864-8093-654288885616@gmx.com/) · [Author’s
response](https://lore.kernel.org/linux-
btrfs/20261103064141.2224566-1-smish149@asu.edu/) |

### Phase 5 · Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `check_extent_item()` is the only function
modified. |
| 5.2 Callers | Its direct caller is `check_leaf_item()`, for
`BTRFS_EXTENT_ITEM_KEY` and `BTRFS_METADATA_ITEM_KEY`.
`__btrfs_check_leaf()` invokes that dispatcher. The leaf checker runs
during metadata reads and before writing a dirty tree block.
[Dispatcher](/home/sasha/linux-cve/fs/btrfs/tree-checker.c:2397) · [Read
path](/home/sasha/linux-cve/fs/btrfs/disk-io.c:459) · [Write
path](/home/sasha/linux-cve/fs/btrfs/disk-io.c:305) |
| 5.3 Callees and errors | `btrfs_fs_incompat()` reads the
incompatibility flags from the in-memory superblock copy. `extent_err()`
reports the block, slot, and extent. The dispatcher converts the
rejection to `BTRFS_TREE_BLOCK_INVALID_ITEM`, and `btrfs_check_leaf()`
returns `-EUCLEAN`. The local metadata-read caller translates that
failure to **`-EIO`**, matching the author’s mount result. [Feature
accessor](/home/sasha/linux-cve/fs/btrfs/fs.h:1132) ·
[Diagnostic](/home/sasha/linux-cve/fs/btrfs/tree-checker.c:1434) · [Leaf
result](/home/sasha/linux-cve/fs/btrfs/tree-checker.c:2583) |
| 5.4 Reachability | On a writable Btrfs mount with pending work,
`sync()` can reach `btrfs_sync_fs()` and transaction commit. Delayed-ref
processing can free an extent, look up its inline backreference, and
reach `btrfs_get_extent_inline_ref_type()`. The syzbot BUG independently
documents the delayed-ref path from a reclaim worker. [Sync
dispatch](/home/sasha/linux-cve/fs/sync.c:80) · [Btrfs
sync](/home/sasha/linux-cve/fs/btrfs/super.c:1003) · [Inline
lookup](/home/sasha/linux-cve/fs/btrfs/extent-tree.c:919) · [Reclaim
trace](https://syzkaller.appspot.com/bug?extid=4983e68a6d77180bfe33) |
| 5.5 Similar patterns | The same checker already rejects a skinny
metadata item without `SKINNY_METADATA`. The RAID stripe checker
likewise rejects a stripe item without `RAID_STRIPE_TREE`. Both return
`-EUCLEAN`. [Skinny metadata check](/home/sasha/linux-cve/fs/btrfs/tree-
checker.c:1495) · [RAID stripe check](/home/sasha/linux-
cve/fs/btrfs/tree-checker.c:2021) |

### Phase 6 · Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **`v7.3.6`**, at
`1a0388846138`. The warning is at `tree-checker.c:1726` and the
assertion is at `extent-tree.c:354`. [Warning](/home/sasha/linux-
cve/fs/btrfs/tree-checker.c:1726) · [Assertion](/home/sasha/linux-
cve/fs/btrfs/extent-tree.c:354) |
| 6.2 Application | `git apply --check` succeeded against the working
tree and index. The hunk matched with a **−43-line offset**. The wider-
context diff also passed. No backport edits are needed. |
| 6.3 Existing fixes | The local owner-ref branch still warns and
continues. Path-limited history found the original introduction of that
warning. The existing quota-enable atomicity fix addresses one source of
inconsistent metadata, leaving this read-side failure reachable. |

### Phase 7 · Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT — Btrfs filesystem metadata
validation.** The change concerns Btrfs extent-tree integrity and is
scoped to that filesystem. |
| 7.2 Activity | The last 20 local `fs/btrfs` commits include fixes to
extent maps, qgroups, error propagation, and subvolume deletion. Btrfs
is actively maintained. Blame establishes that this particular check
predates those changes. |

### Phase 8 · Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Btrfs users whose filesystem contains an owner ref
with the feature bit clear. `CONFIG_BTRFS_ASSERT` determines whether the
later assertion executes `BUG()`. [Kconfig](/home/sasha/linux-
cve/fs/btrfs/Kconfig:74) · [Assertion implementation](/home/sasha/linux-
cve/fs/btrfs/messages.h:142) |
| 8.2 Trigger | The checker must encounter inconsistent extent metadata.
The later failure requires a consumer to process that reference.
Ordinary filesystem activity can reach the consumer on an already
affected mount. The local `sync()` entry has no capability check. The
evidence does not establish that an unprivileged user can create the
prerequisite disk state on a healthy filesystem. |
| 8.3 Severity | **CRITICAL for the demonstrated assertion-enabled
case:** a kernel BUG and invalid-opcode oops. With assertions disabled,
the observed defect is the warning and acceptance of invalid metadata.
Production incidence and subsequent data loss are unverified. |
| 8.4 Trade-off | **High benefit for an affected filesystem, low
regression risk.** The change prevents a demonstrated oops using one
existing feature test. The operational cost is earlier rejection of a
damaged filesystem, potentially at mount. The author’s healthy-
filesystem and qgroup tests support the narrow scope. |

### Phase 9 · Synthesis

**9.1 Record:** The strongest evidence for backporting is the agreement
between the reported oops, local blame, the live checker and assertion,
and the author’s before-and-after test. The reviewer’s hardening
assessment, the configuration-dependent crash, and the possibility of
refusing a previously mountable damaged filesystem weigh against it.
Production prevalence and runtime behavior on this exact build remain
unverified.

**9.2 Record:** The six requested stable criteria give the following
results. [Local stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The predicate matches the
consumer invariant. The author tested damaged and healthy filesystems
and ran the qgroup tests. |
| Fixes a real bug | PASS | Both syzbot and the author observed the
failure. The local checker contains the responsible branch. |
| Important issue | PASS | A configuration-supported kernel BUG and oops
during filesystem work. |
| Small and contained | PASS | One hunk, one function, +5/−1. |
| No new feature or API | PASS | The patch uses the existing on-disk
feature bit and corruption-reporting path. |
| Applies to the local tree | PASS | Working-tree and index checks
passed independently of the companion patch. |

**9.3 Record:** No exception category is needed. The demonstrated oops
meets the ordinary bug-fix criterion.

**9.4 Record:** Recommend backporting the standalone owner-ref
validation change to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile, `git describe HEAD`, and
commit identity. The matching project had no memory directory. A file-
limited subject search located `a1250669825f` on `origin/master`. Read
the complete commit message, trace, and trailers. |
| 2 | Inspected `git show --numstat --patch`, the full local function,
and adjacent error paths. Confirmed one +5/−1 hunk. `git diff --check`
passed. |
| 3 | Blamed both relevant sites and inspected `d9a620f77e33` and
`f2363e6fcc79`. Checked ancestry against release tags and `HEAD`.
Searched file history, owner-ref changes, author history, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read both revision threads,
original bug-report threads, and both dashboards. Direct lore HTML
requests failed, so I verified the messages through b4. A first v1
mailbox save used a missing output directory, and a first archive query
lacked b4 initialization. Both retries succeeded. The stable-list query
returned 12 messages across the two submission threads. |
| 5 | No semcode MCP was available. Used `git grep`, `rg`, and direct
source reads to verify the dispatcher, read and write callers, error
translation, feature accessor, assertion, sync and delayed-ref paths,
and sibling checks. |
| 6 | Compared the target file in `HEAD`, the index, and working tree.
Checked candidate ancestry, searched for an equivalent local fix, and
dry-ran the patch with standard and wider context. Both matched at the
same offset. |
| 7 | Read the Btrfs `MAINTAINERS` entry and the last 20 path-limited
subsystem commits. |
| 8 | Compared Btrfs Kconfig and assertion definitions with the author’s
results and both syzbot reports. **Unverified:** production user count,
unprivileged creation of the inconsistent metadata, and runtime results
on this exact checkout. I did not build or boot a patched kernel
locally. |
| 9 | Checked the local stable rules, upstream ancestry, standalone
applicability, test evidence, and reviewer objection. The recommendation
rests on the demonstrated oops and the matching local code. |

**YES**

 fs/btrfs/tree-checker.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/tree-checker.c b/fs/btrfs/tree-checker.c
index 4b1e47173c637..67813a4264221 100644
--- a/fs/btrfs/tree-checker.c
+++ b/fs/btrfs/tree-checker.c
@@ -1723,7 +1723,11 @@ static int check_extent_item(struct extent_buffer *leaf,
 			inline_refs += btrfs_shared_data_ref_count(leaf, sref);
 			break;
 		case BTRFS_EXTENT_OWNER_REF_KEY:
-			WARN_ON(!btrfs_fs_incompat(fs_info, SIMPLE_QUOTA));
+			if (unlikely(!btrfs_fs_incompat(fs_info, SIMPLE_QUOTA))) {
+				extent_err(leaf, slot,
+					   "extent owner ref without simple quota");
+				return -EUCLEAN;
+			}
 			break;
 		default:
 			extent_err(leaf, slot, "unknown inline ref type: %u",
-- 
2.53.0

