Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875041;
	b=Tf3k9bwHhfA2P0jAO4hpUDYlXDpwjZMUQ+tNSgVIYmggh2L8AcuEKonfhRf55KfZ5MkQ
	 a2LFhL5RBhaQw6/UgIPMZf2DEDI2OsWoKuvckCaYbCO5ki0eAG676Zbsa3GvRP6sDaypL
	 jzZXyIb+A5SyfQopreluiF/9af1s4SM8xP7MpkdQzEFoQsFPoboeSHOLVuZNOSPrhmbvE
	 WZRC3brEtc0O1+l8VNw5+vCfYsSK/vA3KZNgXyt5nW6wFRn9qYRgRDHlUDnZolrTR+4sY
	 B8ybwDsrN88dMCJVuQzMIfTW/EOq1tUkoMuJ1WkO++LCJR1aVpimT+HjwQ1xASowZAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875041;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=H3OejecROPdHA0Wwa1vNaU1pjV9KiV0sV2S/k34kBU0=;
	b=amykUNJU0M8kdx6HEahdC1VMG3Nj7Xlv3lDmoPRlPPYnc+J2r5UVUHxGz/ArBJ363EIj
	 ZAVx4g5MvnXxIW35wJah8KcyV898Ppfn7KeVfV4b/Gs05iVd8m62usmmeZrzdtN/xZ+ws
	 YmliLaRM+E+GnxwSh4n6kHZ4m/9f9LYxC3N5UwKrRhEqCFKLSr25wZupr1//gnur6Rl2l
	 2TRO5IjlMOU9HoTIp6rOPSqgFhEZMuxSeFMKlF6c7QWsX8M9BA++QQq5q5rj/wXIou7VR
	 CMOiwTZyJFoOBbQXld+FH8Yz0116q3UxaDsy5l3EpON1SGpgfZZy/MHDPACNAzOdTaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CghR+QXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25CC560883C1;
	Mon, 21 Dec 2026 17:44:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CghR+QXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7D6F1F000DC;
	Mon, 21 Dec 2026 17:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875041;
	bh=H3OejecROPdHA0Wwa1vNaU1pjV9KiV0sV2S/k34kBU0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CghR+QXdkEWdZKhILkP2nesje9zEGv/Zwlm4vmDFNzoJ3M/uHItHKRTwNmkt4GZNK
	 q6eVdSSWh7/N1t1z50GHTvuF/Pz6EvB3vvDp5899DhFhfN1ew0VJyGk608Q/H9TC6I
	 Y9BtRF3f6aRSyUNofjbQR/C5pTFibe39ijRH4KMeul2Bv6aIoIT6FYLI5Usc1SXgLk
	 V04FWCgEdXTB9vrEekIHnppXzPXXsAO0nWbEa8NzyFhwsDCN6lldiMehzlEqboCy7/
	 T3XQJnukKHwks3uQeIIIUeVAarB718d/aUxnXgUZGTNircAMkzWYhJr7Rfc9Q5JrAy
	 PuV3+nqu9KgEw==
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
Subject: [PATCH AUTOSEL 7.3-6.18] btrfs: don't propagate nodatacow mount option on files with inherited compression
Date: Mon, 21 Dec 2026 12:05:22 -0500
Message-ID: <20261221171316.1184659-1007-sashal@kernel.org>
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

[ Upstream commit 356217202a30e58b02c49c1027874a13e011c822 ]

If we set the compression property on a directory and the filesystem was
mounted with the nodatacow option, then when creating a file under that
directory we get both the compression and nodatacow attributes set on the
file. These are incompatible attributes as compression requires COW.

This has a couple unexpected behaviours:

1) If later a user sets another attribute on the file, like immutability
   or append writing mode for example, the chattr command will fail with
   -EINVAL since we in the setattr callback (btrfs_fileattr_set()) we do
   some validation, through a call to check_fsflags(), that rejects having
   both the nodatacow and compression flags set.

   I.e, doing a simple:

     $ chattr +i file
     /usr/bin/chattr: Invalid argument while setting flags on file

2) The file ends up not being compressed, which is unexpected since the
   compression attribute set on a directory/file should have precedence
   over the global nodatacow mount option.

Example reproducer:

   $ cat test.sh
   #!/bin/bash

   DEV=/dev/sdi
   MNT=/mnt/sdi

   mkfs.btrfs -f $DEV
   mount -o nodatacow $DEV $MNT

  # Create a directory with the compression attribute, so that all files
  # created under it inherit the compression attribute.
  mkdir $MNT/dir
  chattr +c $MNT/dir

  # Now create a file with some data inside the directory.
  xfs_io -f -c "pwrite 0 128K" $MNT/dir/foo

  # Now try to make the file immutable, it should work.
  chattr +i $MNT/dir/foo

  umount $MNT

  # Check the file has a compressed extent. It should have since
  # despite the fs being mounted with nodatacow, the directory has
  # the compression flag set and so that should take priority and
  # it's what makes sense.
  btrfs inspect-internal dump-tree -t 5 $DEV | grep -A 5 'EXTENT_DATA 0'

Running it:

  $ ./test.sh
  (...)
  chattr: Invalid argument while setting flags on /mnt/sdi/dir/foo
        item 11 key (258 EXTENT_DATA 0) itemoff 15529 itemsize 53
             generation 9 type 1 (regular)
             extent data disk byte 13631488 nr 131072
             extent data offset 0 nr 131072 ram 131072
             extent compression 0 (none)
             extent encryption 0

Fix this by updating btrfs_create_new_inode() to not apply the mount
options nodatacow and nodatasum on a file that has inherited compression
from its parent directory.

A test case will follow soon for fstests.

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `356217202a30e` to the checked-out Linux v7.3.6 tree.** On
this tree, Btrfs can create a regular file whose flags both request
compression and prohibit it. The result is observable in two places:
compressible data is written uncompressed, and an otherwise valid
`chattr +i` fails with `EINVAL`. The patch applies cleanly. A focused
before-and-after test against v7.3.6 confirmed that the new guard fixes
both flag decisions.

## Phase 1 — Commit message forensics

- **1.1 Record:** Subsystem `btrfs`. Action “don't propagate.” The
  stated intent is to give compression inherited from a directory
  precedence over the `nodatacow` mount option when creating a file.
- **1.2 Record:** The complete trailers, in order, are `Reviewed-by: Qu
  Wenruo <wqu@suse.com>`, `Signed-off-by: Filipe Manana
  <fdmanana@suse.com>`, `Reviewed-by: David Sterba <dsterba@suse.com>`,
  and `Signed-off-by: David Sterba <dsterba@suse.com>`. There is no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, `Link`, or `Cc`
  trailer.
- **1.3 Record:** The author mounted Btrfs with `nodatacow`, set `+c` on
  a directory, and wrote 128 KiB to a new child. `chattr +i` returned
  `Invalid argument`, and the extent dump reported compression type `0`.
  The message identifies the order of inode initialization as the cause
  and gives no affected-version range. [Original submission and
  output](https://lore.kernel.org/linux-btrfs/1c729c63075e727042efdeb07d
  f10a70b0ba1a0d.1793647368.git.fdmanana@suse.com/)
- **1.4 Record:** This is an explicit correctness fix. The author
  demonstrates a failed operation and an on-disk result that contradicts
  the file’s compression attribute.

## Phase 2 — Diff analysis

- **2.1 Record:** One file, `fs/btrfs/inode.c`, one hunk, one function,
  `btrfs_create_new_inode()`. The diff adds 14 lines and removes 5. The
  functional change is one guard around the existing mount-option
  assignments.
- **2.2 Record:** On v7.3.6, `btrfs_inherit_iflags()` first copies
  `BTRFS_INODE_COMPRESS` from the parent. The regular-file branch then
  applies `NODATASUM` and `NODATACOW` from the mount. With the patch,
  that branch applies those defaults only when the new inode lacks
  `BTRFS_INODE_COMPRESS`. The mapping-flags update still runs for every
  regular file. [Local inode creation]( /home/sasha/linux-
  cve/fs/btrfs/inode.c:6688)
- **2.3 Record:** The bug is a flag-precedence error. `check_fsflags()`
  rejects `FS_COMPR_FL | FS_NOCOW_FL`, even when the caller only wants
  to change an unrelated attribute. Independently,
  `btrfs_inode_can_compress()` rejects either `BTRFS_INODE_NODATACOW` or
  `BTRFS_INODE_NODATASUM`. This explains why the guard must cover both
  mount defaults. [Attribute validator](/home/sasha/linux-
  cve/fs/btrfs/ioctl.c:221) · [Compression
  eligibility](/home/sasha/linux-cve/fs/btrfs/btrfs_inode.h:474)
- **2.4 Record:** The guard runs during creation, before the inode flags
  are written to the inode item. It adds no allocation, lock, error
  path, or disk-format change. Its material compatibility effect is that
  a new file under an explicitly compressed directory can use
  checksummed COW and compression even on a `nodatasum` or `nodatacow`
  mount. Existing files receive no repair from this patch.

## Phase 3 — Git history

- **3.1 Record:** Blame attributes the present mount-default lines to
  `305eaac009113` (2022). Its diff shows that it **moved** existing
  logic. The underlying conflict dates to `75e7cb7fe0c39`, which
  introduced per-file compression controls. The v2.6.39 source already
  inherits the compression bit and then applies mount `NODATACOW`. The
  later commit `f37c563bab429`, present in local `HEAD`, added the
  explicit ioctl rejection of compression plus NOCOW. These are distinct
  origins for the two symptoms.
- **3.2 Record:** There is no `Fixes` target to follow. I verified the
  historical commits directly through their diffs, release-tag source,
  and ancestry.
- **3.3 Record:** Local file history includes changes to inode mapping
  flags and compressed inline extents. The most relevant adjacent fix is
  `658741fce4212`, which handles unrelated attribute updates on
  `nodatasum` files. It changes `btrfs_fileattr_set()`. It does not
  correct the flags assigned at creation.
- **3.4 Record:** Filipe Manana is a regular Btrfs contributor. His
  path-limited local history includes error-handling fixes such as
  `2efc6bf370d9e` and `41c8899d59898`. Local `MAINTAINERS` lists David
  Sterba, who reviewed and signed this patch, as the Btrfs maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:5675)
- **3.5 Record:** The candidate references no prerequisite and
  introduces no helper or flag. All operands and surrounding calls exist
  in v7.3.6. The standalone submission and successful application check
  confirm that no companion kernel patch is needed.

## Phase 4 — Mailing list and external research

- **4.1 Record:** `b4 dig` matched the original submission by patch ID.
  Its revision search found one unnumbered v1, dated November 2, 2026.
  The retrieved thread contains the submission and Qu Wenruo’s review.
  His reply gives `Reviewed-by` without requesting changes, raising an
  objection, or nominating the patch for stable. [Kernel patch
  thread](https://lore.kernel.org/linux-btrfs/1c729c63075e727042efdeb07d
  f10a70b0ba1a0d.1793647368.git.fdmanana@suse.com/T/)
- **4.2 Record:** `b4 dig -w` and the saved mail headers identify
  `fdmanana@kernel.org` as sender and `linux-btrfs@vger.kernel.org` as
  recipient. Qu reviewed on-list. David Sterba’s review is recorded in
  the commit trailers.
- **4.3 Record:** The author’s submission is the primary bug report and
  includes the reproducer and observed output. I found no independent
  reporter count for this exact failure.
- **4.4 Record:** The promised fstests case was submitted separately as
  `tests/btrfs/364`. It writes 128 KiB, changes an unrelated attribute
  with `chattr +A`, and checks that FIEMAP reports an encoded extent.
  David Disseldorp and Zorro Lang reviewed the test. It is independent
  of the kernel patch. [fstests submission and reviews](https://lore.ker
  nel.org/fstests/19d06a11c66590ec2a053781c79bf00e39361a70.1793648537.gi
  t.fdmanana@suse.com/T/)
- **4.5 Record:** The stable archive yielded a related discussion in
  which Qu confirmed that an explicit compression property takes
  precedence over a mount default and explained the separate concern for
  files that already contain data. I could not verify a candidate-
  specific stable nomination or objection. [Related precedence discussio
  n](https://lore.kernel.org/stable/841e395e-f85d-4359-b680-
  1eee502ec2f0@suse.com/)

## Phase 5 — Code semantics and reachability

- **5.1 Record:** `btrfs_create_new_inode()` is the only modified
  function.
- **5.2 Record:** Its five direct callers are `btrfs_create_common()`,
  `btrfs_rename()` for whiteouts, `btrfs_symlink()`, `btrfs_tmpfile()`,
  and `create_subvol()`. The changed branch is restricted to regular
  files. Ordinary named-file and temporary-file creation both reach it.
  [Named creation](/home/sasha/linux-cve/fs/btrfs/inode.c:6949) ·
  [Temporary-file creation](/home/sasha/linux-cve/fs/btrfs/inode.c:9374)
- **5.3 Record:** The relevant sequence is `btrfs_inherit_iflags()`,
  mount-default assignment, `btrfs_update_inode_mapping_flags()`, inode
  insertion, and `fill_inode_item()`. The last function writes the
  resulting flags to the B-tree. Subsequent compression-property
  validation also consults `btrfs_inode_can_compress()`. [Inode-item
  flags](/home/sasha/linux-cve/fs/btrfs/inode.c:4293) · [Property
  validation](/home/sasha/linux-cve/fs/btrfs/props.c:295)
- **5.4 Record:** An `O_CREAT` open on a new name reaches the
  directory’s `.create` operation, then `btrfs_create()`,
  `btrfs_create_common()`, and the changed function. Separately,
  `FS_IOC_SETFLAGS` reaches `vfs_fileattr_set()`,
  `btrfs_fileattr_set()`, and `check_fsflags()`. An ordinary user with
  directory creation permission can create the affected inode. Changing
  immutability itself requires `CAP_LINUX_IMMUTABLE`. [VFS
  creation](/home/sasha/linux-cve/fs/namei.c:4573) · [File-attribute
  permissions](/home/sasha/linux-cve/fs/file_attr.c:184)
- **5.5 Record:** Both inline and regular delayed-allocation write paths
  check compression eligibility. The regular path also checks
  `should_nocow()` before attempting compression. These checks
  independently corroborate the author’s uncompressed extent. [Btrfs
  writeback](/home/sasha/linux-cve/fs/btrfs/inode.c:2418)

## Phase 6 — Applicability to the local tree

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138e`. The Makefile agrees. The conflicting assignments are
  present at local lines 6693–6697. [Affected code](/home/sasha/linux-
  cve/fs/btrfs/inode.c:6693)
- **6.2 Record:** `git apply --check --index --verbose` accepted the
  upstream diff. The single hunk applied with a one-line offset and
  required no edits. I also applied it to a temporary copy of the local
  source for testing.
- **6.3 Record:** The local `658741fce4212` fix skips rewriting an
  unchanged compression property **after** `check_fsflags()` succeeds. A
  `nodatacow` child with both exported flags fails at that earlier
  check. A `nodatasum`-only child can pass the flag validator but still
  fails compression eligibility. The candidate addresses both at
  creation. [Validation order](/home/sasha/linux-
  cve/fs/btrfs/ioctl.c:302) · [Existing property fix](/home/sasha/linux-
  cve/fs/btrfs/ioctl.c:378)

## Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — Btrfs inode creation, file attributes,
  and data compression. The impact is filesystem-specific.
- **7.2 Record:** The latest 20 local `fs/btrfs/` commits show active
  maintenance across writeback, checksums, error handling, and
  subvolumes. Blame and historical source establish that this particular
  flag conflict is longstanding.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected users create regular files under compression-
  marked directories on Btrfs mounts using `nodatacow` or `nodatasum`.
  The `EINVAL` demonstrated here is specific to the incompatible
  compression-plus-NOCOW flag pair.
- **8.2 Record:** Once the mount and directory are configured, normal
  file creation triggers the bug deterministically. No race or resource
  pressure is required. Deployment prevalence is unverified.
- **8.3 Record:** **MEDIUM severity.** An authorized user cannot set
  immutability through the demonstrated operation, and compressible data
  occupies an uncompressed extent. The evidence establishes a filesystem
  correctness failure without establishing a crash, corruption, or
  privilege escalation.
- **8.4 Record:** **Moderate benefit, low risk.** The patch restores the
  explicitly requested behavior at the point where the conflict
  originates. The following focused test used the local inheritance,
  flag-export, flag-validation, and compression-eligibility code. Across
  24 combinations of parent flags, mount options, and inode types, only
  the two intended cases changed.

| New regular file inheriting compression | `+i` flag validation, before
→ after | Compression eligibility, before → after |
|---|---:|---|
| `nodatacow` mount | `-EINVAL` → `0` | Ineligible → eligible |
| `nodatasum` mount | `0` → `0` | Ineligible → eligible |

## Phase 9 — Synthesis and stable rules

- **9.1 Record:** Evidence for backporting includes the author’s
  observed failure, two independently traceable consequences in v7.3.6,
  maintainer review, a published regression test, a passing local flag
  test, and clean application. The main trade-off is the deliberate
  change to data handling for newly created children of compression-
  marked directories. The patch does not repair existing inodes. A
  mounted, patched-v7.3.6 fstests result remains unverified.
- **9.2 Record:** The six criteria below use the checked-out tree’s
  stable rules, which include concrete user-visible correctness
  failures. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Assessment |
|---|---|
| Obviously correct and tested | **PASS** — both consumers enforce the
invariant, and the extracted-code test passed 24 cases. End-to-end local
execution remains unverified. |
| Fixes a real user bug | **PASS** — the author recorded both `EINVAL`
and an uncompressed extent. |
| Important issue | **PASS** — silently losing requested compression and
refusing an authorized immutability change are material user-visible
failures. |
| Small and contained | **PASS** — one guard, one function, one file,
+14/−5. |
| No new feature or API | **PASS** — the patch reconciles existing inode
attributes and mount defaults. |
| Applies to the local tree | **PASS** — the exact upstream diff passed
the index and working-tree application check. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary filesystem bug fix.
- **9.4 Record:** Backport the upstream change as written to this
  checkout.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact non-merge commit by path-limited subject search.
Read its complete message, trailers, reproducer, and extent dump. |
| 2 | Compared the supplied blob IDs and upstream `git show` diff.
Confirmed one hunk, +14/−5, and a clean `git show --check`. Read both
flag consumers. |
| 3 | Ran line-range blame, inspected original and moved code with `git
show`, checked release-tag source and `merge-base --is-ancestor`, and
searched file, function, and author history with path limits. Confirmed
the distinction between the original conflict, later ioctl validation,
and the adjacent `nodatasum` fix. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the original thread,
the fstests submission and replies, and the related stable discussion.
Direct web archive requests had access errors. The mailing-list tools
recovered the cited messages. Candidate-specific stable discussion and a
merged fstests revision were not verified. |
| 5 | Used `git grep`, `rg`, and source reads to trace all five direct
callers, VFS create and ioctl dispatch, capability checks, inode-item
persistence, property validation, and writeback. No semcode tool was
available. |
| 6 | Verified `HEAD` and Makefile version, inspected the live
assignments, checked candidate and related-commit ancestry, and dry-
applied against the index and working tree. The reviewed source file
matched `HEAD` after testing. |
| 7 | Read the Btrfs `MAINTAINERS` and Kconfig entries and the latest 20
path-limited subsystem commits. |
| 8 | Compiled and ran a userspace harness using code extracted before
and after applying the patch to a temporary v7.3.6 source copy. The
first harness build missed a tab-separated UAPI definition. After
correcting the extraction, all 24 cases passed. This tested flag logic.
The local `.config` disables Btrfs, and I did not run a mounted-
filesystem test on a patched v7.3.6 kernel. |
| 9 | Compared the observed impact, diff scope, test results, and clean
application with the local stable rules. The decision rests on technical
behavior in v7.3.6. |

**YES**

 fs/btrfs/inode.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index 705e6b0635c96..4a8fc72fc80de 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -6683,11 +6683,20 @@ int btrfs_create_new_inode(struct btrfs_trans_handle *trans,
 
 	btrfs_set_inode_mapping_order(BTRFS_I(inode));
 	if (S_ISREG(inode->i_mode)) {
-		if (btrfs_test_opt(fs_info, NODATASUM))
-			BTRFS_I(inode)->flags |= BTRFS_INODE_NODATASUM;
-		if (btrfs_test_opt(fs_info, NODATACOW))
-			BTRFS_I(inode)->flags |= BTRFS_INODE_NODATACOW |
-				BTRFS_INODE_NODATASUM;
+		/*
+		 * If we inherited compression from the parent directory, it
+		 * takes precedence to nodatacow/nodatasum and we don't set
+		 * compression along with nodatacow/nodatasun, otherwise if a
+		 * user attempts to change some other attribute (say chattr +i),
+		 * it will fail at -EINVAL.
+		 */
+		if (!(BTRFS_I(inode)->flags & BTRFS_INODE_COMPRESS)) {
+			if (btrfs_test_opt(fs_info, NODATASUM))
+				BTRFS_I(inode)->flags |= BTRFS_INODE_NODATASUM;
+			if (btrfs_test_opt(fs_info, NODATACOW))
+				BTRFS_I(inode)->flags |= BTRFS_INODE_NODATACOW |
+					BTRFS_INODE_NODATASUM;
+		}
 		btrfs_update_inode_mapping_flags(BTRFS_I(inode));
 	}
 
-- 
2.53.0

