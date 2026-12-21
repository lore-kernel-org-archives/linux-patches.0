Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875072;
	b=HxGwf/KYoRCrUd8aQAGz9SmcoYXxHp9qH8RFiXPXTeUj8gAgXO/tctT//NyNpEqRA26B
	 VpQJtFV3BFR5/Eo65deo3Nyaz9K3hAEfF/qhEuoYKAHQnKLphN+X6sBzu0SDWwsitFsgb
	 Mc/BCrtLlBpyk8UwUoP3wkk+QuM/IxMocdZZJsZqHOfo+7r5eMzUwgsPZzjBdwwaPLzFq
	 hV1NWBieG8QdT3JKsKErli6qNV9QX6gQP7d+H/XU3M6mL9jjz8Gegelk5Gtb58iM9O21E
	 xZWZZR8YGTaYO0v6+fU9ABHAtLQU86NcU5YwOKp3o6Eeff8Upi69it/lKeWOydP1jEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=4oB4MNciYv2+U2oAwDUdgRFSvYRubrw4qQlYrF52uw4=;
	b=EudhfiFDZ3JptNjS3bx5S6bcA9fEX6TofyhizCUg0l0hW3vQkYyyHsx5j0AUw0jMhI0G
	 HQqMdTvFx/H9WuG+DBd/dyp+9ZF2IeaxWdSzI9Q/b6hP4Xg2hAnZfatFyMcXFur6HDUp0
	 oYikeWayrycyt1mtpVGRWax//FPWJ1InRpSg3C6UM4dGnKW4HFNbvFqIjb7Bc1L9+Fka1
	 9cVXsab8BEg360PjS7IpKodiU/WFboYyyb0iCgxSnHqpaLjrsfH7J+iBjl2ZUeYgtyfW+
	 3UBOlFfz39WQyFOVouiuex/emdVz3I5smTXbWte81ZiXe8NDgpfsCeif0Mvu/QLSIow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyrscCD4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 515B16073522;
	Mon, 21 Dec 2026 17:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MyrscCD4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 164F61F00AE8;
	Mon, 21 Dec 2026 17:44:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875072;
	bh=4oB4MNciYv2+U2oAwDUdgRFSvYRubrw4qQlYrF52uw4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MyrscCD4hFanklJ7LyR5WS/YRRs/Sy4KN1x16EgxFaFH097qYlw0/aFuaLl//iu/5
	 QehlP8RM44LESr+jL+WobF6hEA1IXpzxW+4YfJn7kpj55qxbx2Z054pTp3coWTlYDj
	 kGNmg1fN4B7KAbF3ga+vs/kk8iKfB0IP+MEuV8Dgz12IUWpYe1a+ZGZKJjnCUUqn+7
	 +VK7JA43jclLnTzXcT5jtooLM/BXtcn3ROlTrzoGe1jh4k4kLslV1Kv6tkzBiyzj3F
	 Gb3w5F6AvRxgkj6xc2ZXfZoZzEsM1YQX72OBNrvppJ97eu/Gfg75tzP7eHCuwC7EcU
	 CXwmR7aTxR7+w==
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
Subject: [PATCH AUTOSEL 7.3] btrfs: do not insert the data reloc tree into fs_roots_radix
Date: Mon, 21 Dec 2026 12:05:40 -0500
Message-ID: <20261221171316.1184659-1025-sashal@kernel.org>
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

[ Upstream commit fb6eeb6a4bba0e027cf772859a3455ef5bacceb8 ]

The reasons not to do so are:

- There is already a global pointer fs_info->data_reloc_root
  And data reloc tree itself has TRACK_DIRTY flag set, thus its treated
  as a COW-only root, not a SHAREABLE root, unlike regular subvolume
  trees.

- 32-bit conflicts
  Radix tree keys are unsigned longs, and therefore on 32-bit platforms
  they are 32 bits wide

  This means a subvolume with id 0xfffffff7, will conflict with the
  truncated data reloc tree id (0xfffffffffffffff7 -> 0xfffffff7).

  This will prevent btrfs from reading or creating such subvolume.
  Thankfully this should be very rare, as the subvolume id is reusable,
  and it's very hard to keep so many subvolumes before hitting other
  limits (e.g. anon_dev limits).

So change the code to not insert data reloc tree into fs_roots_radix:

- Load the tree with a dedicated helper
  The new helper, read_data_reloc_root() will call
  btrfs_read_tree_root(), with refs check, then call
  btrfs_init_fs_root().

  It skips the fs_roots_radix tree insert completely.

- Grab data_reloc_tree as a global root

Reviewed-by: Filipe Manana <fdmanana@suse.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Linux v7.3.6 should receive commit `fb6eeb6a4bba`.** On a 32-bit
kernel, this checkout can return the Btrfs data relocation root when a
caller asks for the valid subvolume ID `0xfffffff7`. The patch gives the
relocation root its own lookup path and leaves that radix-tree slot
available for the subvolume. All five hunks apply cleanly. I compiled
the patched Btrfs object for i386 and tested the new helper’s success
and error paths. Full filesystem runtime testing remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `btrfs` is the subsystem. “Do not insert” removes the
data relocation root from the subvolume cache. |
| 1.2 Tags | In order, `Reviewed-by: Filipe Manana <fdmanana@suse.com>`,
`Signed-off-by: Qu Wenruo <wqu@suse.com>`, `Reviewed-by: David Sterba
<dsterba@suse.com>`, `Signed-off-by: David Sterba <dsterba@suse.com>`.
These are the complete trailers. |
| 1.3 Body | The author identifies a 32-bit key collision that
interferes with reading or creating one particular subvolume. The
message describes the case as very rare and supplies the conflicting
IDs. It gives no affected release, incident report, stack trace, or
runtime test result. |
| 1.4 Hidden fix | The subject sounds like cache housekeeping, but the
body identifies an explicit correctness bug. The local cache-hit path
confirms it can return a different root from the one requested. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/btrfs/disk-io.c`, with 44 insertions and
9 deletions across five hunks. Four existing functions change and one
static helper is added. |
| 2.2 Hunk behavior | **1.** `btrfs_get_global_root()` gains a
referenced lookup through `fs_info->data_reloc_root`. **2.**
`btrfs_get_root_ref()` removes the relocation ID’s exception to the
subvolume-only fallback. **3.** New `read_data_reloc_root()` reads the
root item, rejects zero refs, initializes the root, and releases it on
failure. It bypasses the generic orphan-item probe and radix insertion.
**4.** `btrfs_read_roots()` uses the helper in the non-`REMAP_TREE`
mount path and retains `TRACK_DIRTY` and `IGNOREBADROOTS` handling.
**5.** `open_ctree()` drops the obsolete radix removal on mount failure.
|
| 2.3 Mechanism | Both insertion and lookup cast a 64-bit object ID to
`unsigned long`. On i386, `-9ULL` and `0xfffffff7` produce the same key.
A cache hit checks the root’s reference count when requested, but never
compares its full ID with the requested ID. [Local lookup and
insertion](file:///home/sasha/linux-cve/fs/btrfs/disk-io.c) |
| 2.4 Quality | The fix removes the conflicting cache entry at its
source. The global pointer already owns a reference,
`btrfs_free_fs_info()` releases it, and relocation recovery explicitly
performs orphan-inode cleanup through that pointer. Those checks matter
because removing the root from the radix also removes it from radix
walks. [Root release](/home/sasha/linux-cve/fs/btrfs/disk-io.c:1260) ·
[Relocation recovery](/home/sasha/linux-cve/fs/btrfs/relocation.c:5791)
|

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame identifies `fc7cbcd4890e` at the current
radix lookup and `8620da16fb6b` at the current mount branch. The
mechanism predates both. `1a40e23b95da` introduced the `-9ULL` root and
passed it to the narrowing cache path, first released in v2.6.29.
`aeb935a45581` introduced the dedicated pointer and mount-time load in
v5.8. Both commits are ancestors of this checkout. |
| 3.2 Fixes tag | None to follow. The introduction dates above come from
the historical diffs and release-tag ancestry. |
| 3.3 File history | `9e3aa8054453` added the mount-failure removal
specifically to release the extra radix reference. That explains why
removing the insertion and removal together is correct. The submitted
fix was patch 1 of 2. |
| 3.4 Author | Qu Wenruo authored the global-pointer change and has
numerous other Btrfs commits in local history. The checkout names
reviewer David Sterba as Btrfs maintainer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:5675) |
| 3.5 Dependencies | The pointer, read and initialization helpers,
reference helpers, and teardown are present locally. Patch 2,
`5588a3dd3c65`, handles ordinary subvolume IDs above `ULONG_MAX`. The
specific subvolume ID fixed here **fits** in 32 bits. Patch 1 works
independently. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the November 2
submission by author and subject after its patch-ID search returned a
server error. `-a` found v1. Filipe Manana requested clearer wording
about `unsigned long` in the message and code comment, then gave his
review. The committed wording incorporates that feedback. The recovered
thread contains no NAK or stable nomination. [Original
patch](https://lore.kernel.org/linux-btrfs/737ab44fb9a8821281422f2bcdd64
93c79b8853f.1793611601.git.wqu@suse.com/) · [Review
reply](https://lore.kernel.org/linux-btrfs/CAL3q7H41bE7_b6jXQn5vj26eQavd
qTkT5yqqF6XRX057MAnV=g@mail.gmail.com/) |
| 4.2 Recipients and reviewers | `b4 dig -w` and the original headers
identify Qu as sender and `linux-btrfs@vger.kernel.org` as recipient.
Filipe replied on-list. David’s review and sign-off are recorded in the
commit. |
| 4.3 Bug report | The cover letter traces discovery to examination of
`btrfs_ioctl_subvol_sync()`. Neither the commit nor the recovered thread
identifies an affected user or gives an independent runtime result.
[Series cover letter](https://lore.kernel.org/linux-
btrfs/cover.1793611601.git.wqu@suse.com/) |
| 4.4 Series | The cover letter separates the internal-root collision
from the ordinary-subvolume width limit. The second patch builds on the
first. [Patch 2](https://lore.kernel.org/linux-btrfs/33be0954dbdf0c1abe5
80d422ad6bbfa6025b191.1793611601.git.wqu@suse.com/) |
| 4.5 Stable discussion | Exact-subject and `fs_roots_radix` searches of
the stable archive returned “No results found.” I found no stable-
specific technical objection or nomination in the material retrieved. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `btrfs_get_global_root()`, `btrfs_get_root_ref()`,
`read_data_reloc_root()`, `btrfs_read_roots()`, and `open_ctree()`. |
| 5.2 Callers | `btrfs_fill_super()` calls `open_ctree()`, which reaches
`btrfs_read_roots()` through `init_tree_roots()`. The patched mount path
calls the new loader. `btrfs_get_fs_root()` and
`btrfs_get_new_fs_root()` call `btrfs_get_root_ref()`. Both that
function and the commit-root backref lookup call
`btrfs_get_global_root()`. [Mount entry](/home/sasha/linux-
cve/fs/btrfs/super.c:974) · [Backref lookup](/home/sasha/linux-
cve/fs/btrfs/backref.c:611) |
| 5.3 Callees | The loader uses `btrfs_read_tree_root()`,
`btrfs_root_refs()`, `btrfs_init_fs_root()`, and `btrfs_put_root()`.
Global lookup uses `btrfs_grab_root()`, which is NULL-safe and
increments a live reference. [Reference helper](/home/sasha/linux-
cve/fs/btrfs/disk-io.h:100) |
| 5.4 Reachability | Ordinary directory lookup reaches
`fixup_tree_root_location()`, which requests the subvolume by ID.
Subvolume creation calls `btrfs_get_new_fs_root()` after inserting the
on-disk root item. Both paths use the affected cache. [Directory
lookup](/home/sasha/linux-cve/fs/btrfs/inode.c:5847) · [Subvolume
creation](/home/sasha/linux-cve/fs/btrfs/ioctl.c:709) |
| 5.5 Similar patterns | Quota and UUID roots already use dedicated
global lookups. The subvolume-sync ioctl independently documents the
radix width limit and rejects IDs above `U32_MAX`. Its guard admits
`0xfffffff7`, so it does not resolve this collision. [Ioctl width
check](/home/sasha/linux-cve/fs/btrfs/ioctl.c:5135) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and defect | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The Makefile agrees. The local mount path loads the
relocation root with `btrfs_get_fs_root()`, which inserts it into
`fs_roots_radix`. [Mount code](/home/sasha/linux-cve/fs/btrfs/disk-
io.c:2267) · [Cache insertion](/home/sasha/linux-cve/fs/btrfs/disk-
io.c:1365) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
five hunks with line offsets only. I applied the diff to an isolated
copy of the exact checkout and built `fs/btrfs/disk-io.o` with
`CONFIG_X86_32=y` and `CONFIG_BTRFS_FS=y`. The result was an ELF i386
object. |
| 6.3 Existing fixes | Source inspection and path-limited history found
no equivalent separation of the relocation root. The older mount-failure
fix releases the cache reference during teardown, after the collision
can already occur. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is Btrfs filesystem code that
selects which root a subvolume operation uses. Its impact is filesystem-
specific. |
| 7.2 Activity | The latest 20 local `fs/btrfs/` commits include fixes
to extent maps, defrag, logging, qgroups, and subvolume operations. The
subsystem is active, while the narrowing cache behavior has a separately
verified, much older origin. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Btrfs users on 32-bit kernels with a filesystem using
the data relocation tree. The relevant mount branch runs when
`REMAP_TREE` is disabled. |
| 8.2 Trigger | A lookup for the colliding ID while the relocation root
is cached is sufficient. There is no timing requirement. A user with
ordinary directory access can reach the lookup on an existing subvolume.
Creation uses a kernel-allocated ID and checks parent-directory
permissions. The author describes the ID as rare. Its prevalence in
deployed filesystems is unverified. |
| 8.3 Failure severity | **High functional impact for the affected
subvolume.** Btrfs can select the wrong in-memory tree before reading
the requested root from disk, preventing correct access to a valid
subvolume. The evidence establishes wrong-root selection. A crash, on-
disk corruption, or security impact was not verified. |
| 8.4 Trade-off | The benefit is narrow but concrete. Regression risk is
low: the diff changes one file, preserves root initialization and
ownership, and builds on the affected architecture. The remaining
uncertainty is runtime behavior across mount, relocation, and unmount. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** deterministic wrong-root selection in local
code, user-reachable paths, existing global ownership, two reviews,
clean application, i386 compilation, and focused helper tests.
**Against:** a rare ID and a change to mount-time root ownership.
**Unresolved:** field incidence and full filesystem runtime validation.
|
| 9.2 Stable rules | The six findings are recorded below. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9) |
| 9.3 Exception | None needed. The patch qualifies as a filesystem
correctness fix. |
| 9.4 Decision basis | Correct access to a valid subvolume warrants the
contained change in this checkout. The separate upper-bound patch is
unnecessary for this verdict. |

| Criterion | Result and evidence |
|---|---|
| 1. Obviously correct and tested | **PASS.** Ownership and error
handling agree with the local code. The i386 object built, and focused
32-bit and 64-bit helper tests passed with mocked disk and reference
operations. |
| 2. Real user-visible bug | **PASS.** Directory lookup and subvolume
creation can receive the relocation root for a valid subvolume ID. |
| 3. Important issue | **PASS.** Losing correct access to a valid
subvolume is a material filesystem failure even at low incidence. |
| 4. Small and contained | **PASS.** One file, 44 additions and 9
deletions. The standard three-line-context diff is 93 lines including
headers. |
| 5. No new feature or API | **PASS.** The added helper is static. The
patch changes internal root loading and lookup. |
| 6. Applies to this tree | **PASS.** The applied diff matched the
upstream patch ID and compiled for i386. |

### Verification

- **Phase 1.** Located the non-merge commit on `origin/master` with a
  subject- and path-limited search. Read its full message and trailers.
- **Phase 2.** Checked `git show --numstat`, all five hunks, the radix
  API signatures, the object-ID definition, and the local lookup,
  initialization, reference, teardown, and relocation-recovery bodies.
- **Phase 3.** Ran line-limited blame, file and author histories,
  historical source reads, and `merge-base --is-ancestor` checks against
  `HEAD` and release boundaries. The early relocation path was verified
  in `extent-tree.c`, where it lived before `relocation.c` existed.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes.
  Direct HTML access failed and some `b4` requests returned server
  errors. The saved mailbox contained the cover, both patches, and both
  review replies. Compared the submitted and committed executable
  additions. Queried the stable archive through its mailbox search
  endpoint as well.
- **Phase 5.** Traced mount, ordinary directory lookup, creation, and
  backref callers in the local source. Inspected other radix consumers,
  the ioctl guard, and explicit relocation orphan cleanup.
- **Phase 6.** Checked the tag, commit, Makefile, worktree diff, clean
  application, and matching patch IDs. Built in an isolated checkout.
  The first sparse build lacked a SELinux build header; including the
  omitted source directory resolved it. The user’s checkout remained
  unmodified.
- **Phase 7.** Checked `MAINTAINERS`, author history, and the latest 20
  subsystem commits.
- **Phase 8.** Checked the i386 key narrowing, valid subvolume range,
  mount feature gate, and directory permission path. Exercised the
  patched loader and global lookup for successful load, read failure,
  zero refs, initialization failure, and reference acquisition. The
  32-bit test ran under `qemu-i386` as a freestanding binary because
  32-bit libc development headers were unavailable. The 64-bit test ran
  natively.
- **Phase 9.** Compared the evidence with the checked-out stable rules
  and counted the contextual diff. **Unverified:** no full kernel boot,
  filesystem mount or relocation test, affected-user count, or observed
  corruption. None of those claims drives the verdict.

**YES**

 fs/btrfs/disk-io.c | 53 ++++++++++++++++++++++++++++++++++++++--------
 1 file changed, 44 insertions(+), 9 deletions(-)

diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index a7210ba6de26a..628faa95fabf5 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -1171,6 +1171,8 @@ static struct btrfs_root *btrfs_get_global_root(struct btrfs_fs_info *fs_info,
 		return btrfs_grab_root(fs_info->stripe_root);
 	case BTRFS_REMAP_TREE_OBJECTID:
 		return btrfs_grab_root(fs_info->remap_root);
+	case BTRFS_DATA_RELOC_TREE_OBJECTID:
+		return btrfs_grab_root(fs_info->data_reloc_root);
 	default:
 		return NULL;
 	}
@@ -1308,8 +1310,15 @@ static struct btrfs_root *btrfs_get_root_ref(struct btrfs_fs_info *fs_info,
 	 *
 	 * This is namely for free-space-tree and quota tree, which can change
 	 * at runtime and should only be grabbed from fs_info.
+	 *
+	 * The data reloc tree is also such a tree.  It is loaded at mount time
+	 * by read_data_reloc_root() and never inserted into the radix tree, as
+	 * radix tree keys are of type `unsigned long`, which is 32 bits wide
+	 * on 32-bit platforms.
+	 * Casting the objectid to `unsigned long` can therefore result in a
+	 * conflict with a subvolume.
 	 */
-	if (!btrfs_is_fstree(objectid) && objectid != BTRFS_DATA_RELOC_TREE_OBJECTID)
+	if (!btrfs_is_fstree(objectid))
 		return ERR_PTR(-ENOENT);
 again:
 	root = btrfs_lookup_fs_root(fs_info, objectid);
@@ -1424,6 +1433,39 @@ struct btrfs_root *btrfs_get_new_fs_root(struct btrfs_fs_info *fs_info,
 	return btrfs_get_root_ref(fs_info, objectid, anon_dev, true);
 }
 
+/* Read and initialize the data reloc tree. */
+static struct btrfs_root *read_data_reloc_root(struct btrfs_fs_info *fs_info)
+{
+	struct btrfs_key key = {
+		.objectid = BTRFS_DATA_RELOC_TREE_OBJECTID,
+		.type = BTRFS_ROOT_ITEM_KEY,
+		.offset = (u64)-1,
+	};
+	struct btrfs_root *root;
+	int ret;
+
+	root = btrfs_read_tree_root(fs_info->tree_root, &key);
+	if (IS_ERR(root))
+		return root;
+
+	if (btrfs_root_refs(&root->root_item) == 0) {
+		ret = -ENOENT;
+		goto fail;
+	}
+
+	/*
+	 * This tree can share blocks with some other fs tree during
+	 * relocation and we need a proper setup by btrfs_init_fs_root().
+	 */
+	ret = btrfs_init_fs_root(root, 0);
+	if (ret)
+		goto fail;
+	return root;
+fail:
+	btrfs_put_root(root);
+	return ERR_PTR(ret);
+}
+
 /*
  * Return a root for the given objectid.
  *
@@ -2274,12 +2316,7 @@ static int btrfs_read_roots(struct btrfs_fs_info *fs_info)
 				   PTR_ERR(root));
 		}
 	} else {
-		/*
-		 * This tree can share blocks with some other fs tree during
-		 * relocation and we need a proper setup by btrfs_get_fs_root().
-		 */
-		root = btrfs_get_fs_root(tree_root->fs_info,
-					 BTRFS_DATA_RELOC_TREE_OBJECTID, true);
+		root = read_data_reloc_root(fs_info);
 		if (IS_ERR(root)) {
 			if (!btrfs_test_opt(fs_info, IGNOREBADROOTS)) {
 				location.objectid = BTRFS_DATA_RELOC_TREE_OBJECTID;
@@ -3841,8 +3878,6 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 	btrfs_put_block_group_cache(fs_info);
 
 fail_tree_roots:
-	if (fs_info->data_reloc_root)
-		btrfs_drop_and_free_fs_root(fs_info, fs_info->data_reloc_root);
 	free_root_pointers(fs_info, true);
 	invalidate_and_check_btree_folios(fs_info);
 
-- 
2.53.0

