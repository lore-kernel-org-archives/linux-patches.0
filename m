Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875105;
	b=LZFMXel6sfcag2tpIpOV0L9BhJ7HkZ5vS7tKX3hrrR5VfC6F8QTEVuSBF/g2JF0EM+dM
	 6TRolOICdRBbxUQHfwp7mFSs3aCtlozPOJPwRGKMbLUEosOUCg2rHpvTkOrqW/hH/+m0m
	 jPc7edyH/SPOe/j2m1vEoHjZlqsCXSRWw6XYCGtIdC+9gWipHnXCcPto7Vy2o2cM8yUiU
	 0gz2ZYZvBZMRcX/fACtrdhYTcbvMqrY+NU0GrVv/B1cyC4j3mxV5dwE2ANKetjhhwo7HJ
	 cP+ejEjGLHVU10/aLsr6vcF3Cf/SEkljhkMAeD2bFUGLRC5NvXjGxAIg1wSwrYUZEmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7HYCHtsLeFDOYVNINs3elYts82+4FCMhzZ7oaWOea48=;
	b=ibBuuFt6Qy1cE1ZbIxtakvMrfxvcr/t5vLnB8wGtor2abKU3kS15VtuEWqbzOHUAcIld
	 oAJV9dfK9ETpFwRMihJWYLvn0mutt9Kn/vPQCCb/RoEs1USnqhfL2df59TClOgJQLXsDM
	 tqtDD3u89UyY8HrKLXUKnKTzt7sck/KD4Z95mEkYvCj2uCr/EObz+nJtP5UAxn9BY+ykK
	 S1Eq5xhwG58NSut+pb3xjQfDhbRW3/UI6dEPXScf6JvmL1M9LKxt46RBsXWlArSqcFmIf
	 48jf3k2jPLboWzXOZzhByU7Q24y1M8jFjBkXtFRbMttjr3EXu3lU8qZYqV1xLZQH49g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1sWFkfK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEB7960A261D;
	Mon, 21 Dec 2026 17:45:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F1sWFkfK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BDCEA1F000DB;
	Mon, 21 Dec 2026 17:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875105;
	bh=7HYCHtsLeFDOYVNINs3elYts82+4FCMhzZ7oaWOea48=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F1sWFkfKYBMIj6Cf8J9VbDHns5YDGTy32LcR3XSktMbiYaQ4BNUZ4YSeDWjJCiVQA
	 Eu1gxd8MhsXhvTOLmqp2p2gqyHBPqCsh1mDjvKFFR48cmhiAuuIklqr4aGbuNJq7lD
	 fic7YsO8QiU+LteUQHbZiEole8ZCjwCG0wm1O5nHraODTd8EsjKYC1wZj26nCLS3PU
	 HnCJfD1G4ISACbLWeQ/6I0H/jstHuo4y9dsJIbiVOfb0xr/F9Rh2mBWWHSzPi9sJbO
	 E8isf/DpBO3NFO5YOnTjBeNYIkYMfTV1fCnrtzFgxIWiMBJYpcYBwZYfKprAbzvOvm
	 rm12kqvBV3LOw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Shakeel Butt <shakeel.butt@linux.dev>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	tj@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] kernfs: resume readdir on the full entry key
Date: Mon, 21 Dec 2026 12:05:59 -0500
Message-ID: <20261221171316.1184659-1044-sashal@kernel.org>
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

From: Shakeel Butt <shakeel.butt@linux.dev>

[ Upstream commit 45126ed80bb1c5eaf3d83aebc963826798d555b9 ]

readdir resumes at the entry pinned in file->private_data, and falls back
to the hash in ctx->pos when that entry is gone.  Two entries in one
directory can share a hash, so the hash alone does not say where the
listing stopped.

Copy the name under the lock, emit the copy, and keep it as the resume
key.  The pinned entry counts as the same entry only while its name still
matches, and the fallback search starts after (hash, ns, name) rather
than at the first entry with the hash.

No behaviour change yet.  kernfs_rwsem is held across the loop, so nothing
can move between two entries of one call, and a resume across getdents(2)
calls has no saved name and keys on the hash as before.

Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>
Link: https://patch.msgid.link/20260911182815.1992483-3-shakeel.butt@linux.dev
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `45126ed80bb1` to the checked-out Linux v7.3.6 tree.** This
tree already drops `kernfs_rwsem` before `dir_emit()`, but still passes
a pointer to the node’s current name. A concurrent rename can retire
that name while the directory reader is using it. The node reference
protects the node, not the old name allocation. The candidate fixes that
lifetime error and restores correct iteration among entries that share a
hash. It applies cleanly and the patched object compiles. [Local readdir
path](/home/sasha/linux-cve/fs/kernfs/dir.c:2009) · [Local rename
path](/home/sasha/linux-cve/fs/kernfs/dir.c:1903)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `kernfs`, verb `resume`. The intent is to
resume a directory listing using the entry’s hash, namespace and name. |
| 1.2 Tags | `Signed-off-by: Shakeel Butt <shakeel.butt@linux.dev>`;
`Link: https://patch.msgid.link/20260911182815.1992483-3-
shakeel.butt@linux.dev`; `Signed-off-by: Christian Brauner (Amutable)
<brauner@kernel.org>`. No other trailers appear on the candidate. |
| 1.3 Body | The author explains that the hash alone cannot identify a
position among colliding entries. The saved name lasts for one readdir
invocation. The body gives no affected version, crash trace or reporter.
Its statement that the read lock spans the loop is accurate for the
upstream parent. |
| 1.4 Hidden fix | On v7.3.6 this is a memory-lifetime and iteration
fix. The local tree already contains the lock change that made the copy
necessary. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/kernfs/dir.c`, **37 insertions and 13
deletions**. Three existing static functions change. |
| 2.2 Hunk behavior | **1.** `kernfs_dir_pos()` also checks the pinned
node’s name when a saved name exists. **2.** Its fallback finds the
first entry strictly after the saved full key. With no saved name it
retains the previous hash-based behavior. **3.** `kernfs_dir_next_pos()`
passes the name through and advances past the pinned node only when it
resumed successfully. **4.** `kernfs_fop_readdir()` allocates one buffer
after emitting the dot entries, copies each name under the lock, emits
the copy and reuses it as the within-call cursor. |
| 2.3 Mechanism | The local reader obtains `kernfs_rcu_name(pos)` under
the semaphore, then uses it after unlocking. `kernfs_rename_ns()` can
replace the pointer and schedule the old dynamic name for RCU freeing.
Separately, a same-hash rename can make the iterator step past an
unchanged sibling. The copy addresses both problems. |
| 2.4 Quality and risk | The copy remains valid until the callback
returns and is freed on function exit. Costs are one `PATH_MAX`
allocation per call reaching that point and one copy per entry.
Allocation failure returns `-ENOMEM`. An overlong kernel-created name
triggers `WARN_ON_ONCE` and ends the listing. The patch adds no lock or
public interface. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Local blame assigns the unlock around `dir_emit()` to
`18972293f131`. It is an ancestor of v7.3.6 and absent from v7.3.5.
**v7.3.6 is the first release on this branch with this regression.**
Earlier commit `9aab10a0249e` explicitly documented why emitting the
original name required holding the lock. |
| 3.2 `Fixes:` | The candidate has no `Fixes:` trailer. The regression
was identified independently through blame, the lock-change diff and
release ancestry. |
| 3.3 File history | The upstream sequence is `5ebcb578adee` (repair
fallback/advance), `45126ed80bb1` (copy name and resume on full key),
then `341c65579de5` (unlock around emission). The local history contains
the first operation as `5b106fd1030d` and the third as `18972293f131`. |
| 3.4 Author | Shakeel Butt authored both adjacent readdir changes and
other kernfs fixes in the local history. `MAINTAINERS` lists Greg Kroah-
Hartman and Tejun Heo for kernfs, and Christian Brauner as a VFS
maintainer. |
| 3.5 Dependencies | The fallback and `resumed` machinery required by
the candidate exists locally. The upstream lock-dropping commit is a
direct child of the candidate and explicitly says that it relies on the
preceding name copy. No additional prerequisite is needed here. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
**v2 2/4**. It found v1 and v2. Tejun requested that the name copy and
full-key lookup be split from the lock change, and specifically
requested comparing the pinned node’s name. V2 incorporates both
requests. Brauner noted the added complexity and accepted the series. No
NAK or candidate-specific stable nomination appeared in the retrieved
threads. [Tejun’s review](https://lore.kernel.org/all/10a6491d3de9cd67db
eccda8bee4ae7c@kernel.org/) · [V2 submission](https://patch.msgid.link/2
0260911182815.1992483-3-shakeel.butt@linux.dev) |
| 4.2 Review audience | `b4 dig -w` identified both kernfs maintainers,
Brauner, Sebastian Andrzej Siewior, the Meta kernel team, `linux-
fsdevel`, `driver-core` and `linux-kernel`. Tejun’s review is in the v1
discussion. The candidate itself carries no `Reviewed-by`, `Acked-by` or
`Tested-by` trailer. |
| 4.3 Report | Meta reported a 120-second allocation stall while a
reader held the lock. That explains the decision to unlock around
emission. I found no field report or affected-user count for the stale-
name read in this checkout. [Series cover letter](https://lore.kernel.or
g/all/20260911182815.1992483-1-shakeel.butt@linux.dev/) |
| 4.4 Series and tests | Patch 1 repairs the original resume search,
patch 2 supplies the stable name and full key, patch 3 drops the lock,
and patch 4 adds tests. The author says the within-call stress test had
not caught the ordering bug. [Selftest submission](https://lore.kernel.o
rg/all/20260911182815.1992483-5-shakeel.butt@linux.dev/) |
| 4.5 Stable discussion | Stable-list archive searches found the local
series’ fallback and lock-change postings. I found no separate technical
objection or nomination for the candidate. The recommendation rests on
the checked-out code. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `kernfs_dir_pos()`, `kernfs_dir_next_pos()` and
`kernfs_fop_readdir()`. |
| 5.2 Callers | `kernfs_fop_readdir()` is the `.iterate_shared`
operation for kernfs directories. It calls both cursor helpers.
`kernfs_dir_next_pos()` also calls `kernfs_dir_pos()`. [Operations
table](/home/sasha/linux-cve/fs/kernfs/dir.c:2033) |
| 5.3 Callees | `kernfs_get()` increments the node count.
`kernfs_name_compare()` orders by hash, namespace ID and then name.
`dir_emit()` invokes the directory actor, and `filldir64()` reads the
supplied name to produce the userspace directory record. [Node
reference](/home/sasha/linux-cve/fs/kernfs/dir.c:557) ·
[Comparator](/home/sasha/linux-cve/fs/kernfs/dir.c:346) ·
[Emission](/home/sasha/linux-cve/fs/readdir.c:376) |
| 5.4 Reachability | `getdents()` and `getdents64()` reach the reader
through `iterate_dir()`. An ordinary process with read access can take
this path. On the writer side, `kobject_rename()` reaches
`kernfs_rename_ns()` through `sysfs_rename_dir_ns()`. This kernel-side
rename path can update the name independently of the VFS directory read
lock. [VFS iterator](/home/sasha/linux-cve/fs/readdir.c:87) · [Sysfs
rename](/home/sasha/linux-cve/fs/sysfs/dir.c:105) |
| 5.5 Similar patterns | Local `kernfs_name()` also copies a name into
caller-owned storage while its source is protected, using an RCU read
guard. The nearby kernfs, sysfs and cgroup search found one `dir_emit()`
call site for this iterator. [Protected name copy](/home/sasha/linux-
cve/fs/kernfs/dir.c:190) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138`. The checked-out reader passes the original name to
`dir_emit()` after `up_read()`. It also passes no saved name to the
within-call cursor helper. |
| 6.2 Backport difficulty | **Clean apply.** All four hunks apply at a
12-line offset. In a temporary copy, the resulting release function,
cursor helpers and readdir implementation are byte-identical to upstream
immediately after `341c65579de5`. The patched `dir.o` compiled against
the checkout’s configured x86-64 headers. |
| 6.3 Related fixes | `5b106fd1030d` repairs the fallback tree search,
but still searches with an empty name. Inspection of the current
implementation confirms there is no equivalent name copy or within-call
full-key fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** Kernfs directory iteration serves
sysfs and cgroupfs. Both configurations select `KERNFS` and are enabled
in the checkout’s build configuration. |
| 7.2 Activity | The last 20 local `fs/kernfs` changes include readdir,
notification locking, attribute lifetime and file-handle fixes. The
relevant lock change is recent on this branch. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of kernfs-backed directories whose entries
can change during enumeration, including sysfs and cgroupfs users. |
| 8.2 Trigger | The lifetime problem requires a concurrent rename that
retires the old dynamic name during unlocked emission. The ordering
problem requires an entry change and a relevant hash collision. Read
access suffices for the reader. The frequency and an unprivileged
process’s ability to cause the writer side were not established. |
| 8.3 Severity | **HIGH** for a possible read from freed kernel memory.
Incorrect directory enumeration is a separate consequence supported by
the cursor logic and review. No crash or disclosure was verified on this
checkout. |
| 8.4 Trade-off | **High benefit, low backport risk.** The patch
restores the lifetime guarantee assumed by the local lock change while
retaining unlocked emission. The allocation, copy and exceptional exits
are the concrete costs. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The strongest evidence for backporting is the local
name-lifetime error, the lock-change author’s explicit dependency on a
copy, and the exact match between the patched iterator and the upstream
combined implementation. The costs are the per-call allocation, per-
entry copying and overlong-name behavior. Field incidence and runtime
validation on a booted, patched v7.3.6 kernel remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The copy spans the unlocked
use. The patched kernel object compiled, and eight isolated checks
passed against the patched comparator and cursor helpers. These checks
covered ordering and cursor behavior with stubbed kernel primitives. |
| Fixes a real user-facing bug | **PASS** | A userspace directory read
can consume a name whose lifetime the node reference does not guarantee.
|
| Important issue | **PASS** | Kernel memory lifetime on a userspace-
facing read path. |
| Small and contained | **PASS** | 50 changed lines in one file. The
default three-context diff has 105 source lines including context. The
identical change with two context lines has 93 and also passes `git
apply --check`. |
| No new feature or public API | **PASS** | Only static helpers and
private per-call state change. The directory cookie format is preserved.
|
| Applies to this tree | **PASS** | Clean application, successful object
compilation and byte-for-byte comparison with upstream. |

**9.3 Record:** No exception category is needed. This qualifies as a
correctness and memory-safety fix.

**9.4 Record:** Include the candidate in v7.3.6. The existing local lock
change makes the saved name necessary during normal directory iteration.

### Verification

- **Phase 1:** Checked the repository root, `git describe HEAD`,
  Makefile version and commit identity. Read the candidate’s full Git
  message and trailers and matched both diff blob IDs to the supplied
  patch.
- **Phase 2:** Used `git show --numstat`, raw blob IDs and the unified
  diff to verify the file count, line counts, four hunks, allocation,
  cleanup and error paths.
- **Phase 3:** Ran bounded blame on the local and upstream-parent
  iterators, path-limited file and author histories, direct parent
  checks, and `merge-base --is-ancestor` against `HEAD` and the
  preceding release. Read `9aab10a0249e`, `5b106fd1030d`, `18972293f131`
  and the relevant `MAINTAINERS` entries.
- **Phase 4:** Ran `b4 dig -c`, `-a`, `-w` and `-m`, retrieved the v1
  mailbox and read both review threads. Direct web fetches failed and
  direct HTTP returned 403. The `b4` archive interface supplied the
  messages and stable-list search results. The candidate-specific stable
  search and targeted stale-name report search returned no match.
- **Phase 5:** Semcode was unavailable. Searched and read the local
  syscall handlers, VFS iterator, kernfs operations table, cursor
  helpers, comparator, reference counting, name accessors and sysfs
  rename path.
- **Phase 6:** Ran `git apply --check`, applied the candidate to a
  temporary copy, compared the iterator text with upstream, compiled
  `dir.o` with Kbuild and confirmed its symbols. The tracked checkout
  remained clean.
- **Phase 7:** Checked the last 20 path-limited subsystem commits,
  Kconfig selections, `.config` and the sysfs and cgroup kernfs setup
  paths.
- **Phase 8:** Verified where the reader unlocks, where emission
  consumes the name and where rename retires it. Compiled and ran eight
  deterministic cursor assertions covering hash-only fallback, full-key
  bounds, namespace filtering, pinned-node advance and end-of-directory.
  All passed.
- **Phase 9:** Checked the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8), measured both
  diff presentations and verified both apply. No full-kernel boot,
  runtime race reproduction or field-impact measurement was performed.

**YES**

 fs/kernfs/dir.c | 50 ++++++++++++++++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 13 deletions(-)

diff --git a/fs/kernfs/dir.c b/fs/kernfs/dir.c
index f97bcfce2212c..335aee83ff8c2 100644
--- a/fs/kernfs/dir.c
+++ b/fs/kernfs/dir.c
@@ -1917,18 +1917,24 @@ static int kernfs_dir_fop_release(struct inode *inode, struct file *filp)
 
 /*
  * Find where a listing left off.  @resumed says whether @pos is still that
- * entry; if not, the first entry at or after @hash is returned instead.
+ * entry; if not, the search falls back to @hash, keyed by @name if given.
  */
 static struct kernfs_node *kernfs_dir_pos(const struct ns_common *ns,
 	struct kernfs_node *parent, loff_t hash, struct kernfs_node *pos,
-	bool *resumed)
+	const char *name, bool *resumed)
 {
 	if (resumed)
 		*resumed = false;
 	if (pos) {
+		/*
+		 * A rename keeps the hash if the new name hashes the same, so
+		 * check @name too.  Otherwise the caller would step over the
+		 * entry now sitting where @pos used to be.
+		 */
 		int valid = kernfs_active(pos) &&
 			rcu_access_pointer(pos->__parent) == parent &&
-			hash == pos->hash;
+			hash == pos->hash &&
+			(!name || !strcmp(name, kernfs_rcu_name(pos)));
 		kernfs_put(pos);
 		if (!valid)
 			pos = NULL;
@@ -1940,13 +1946,13 @@ static struct kernfs_node *kernfs_dir_pos(const struct ns_common *ns,
 
 		/*
 		 * Keep a node only on the way left, so the search ends on the
-		 * first entry at or after @hash.  The empty name sorts before
-		 * every entry sharing the hash, so it lands on the first.
+		 * first entry after the key.  An empty @name sorts before all
+		 * entries sharing the hash, so it lands on the first of them.
 		 */
 		while (node) {
 			struct kernfs_node *kn = rb_to_kn(node);
 
-			if (kernfs_name_compare(hash, "", ns, kn) < 0) {
+			if (kernfs_name_compare(hash, name ?: "", ns, kn) < 0) {
 				pos = kn;
 				node = node->rb_left;
 			} else {
@@ -1967,12 +1973,13 @@ static struct kernfs_node *kernfs_dir_pos(const struct ns_common *ns,
 }
 
 static struct kernfs_node *kernfs_dir_next_pos(const struct ns_common *ns,
-	struct kernfs_node *parent, loff_t hash, struct kernfs_node *pos)
+	struct kernfs_node *parent, loff_t hash, struct kernfs_node *pos,
+	const char *name)
 {
 	bool resumed;
 
-	pos = kernfs_dir_pos(ns, parent, hash, pos, &resumed);
-	/* Step over @pos only if it survived; two entries can share a hash. */
+	pos = kernfs_dir_pos(ns, parent, hash, pos, name, &resumed);
+	/* Step over @pos only if it survived; @name finds the spot if not. */
 	if (pos && resumed) {
 		do {
 			struct rb_node *node = rb_next(&pos->rb);
@@ -1991,25 +1998,42 @@ static int kernfs_fop_readdir(struct file *file, struct dir_context *ctx)
 	struct dentry *dentry = file->f_path.dentry;
 	struct kernfs_node *parent = kernfs_dentry_node(dentry);
 	struct kernfs_node *pos = file->private_data;
+	char *name __free(kfree) = NULL;
 	struct kernfs_root *root;
 	const struct ns_common *ns = NULL;
 
 	if (!dir_emit_dots(file, ctx))
 		return 0;
 
+	/*
+	 * One buffer for the call, holding the name of the entry the listing
+	 * is on.  PATH_MAX: kernfs bounds no single name.
+	 */
+	name = kmalloc(PATH_MAX, GFP_KERNEL);
+	if (!name)
+		return -ENOMEM;
+
 	root = kernfs_root(parent);
 	down_read(&root->kernfs_rwsem);
 
 	if (kernfs_ns_enabled(parent))
 		ns = kernfs_info(dentry->d_sb)->ns;
 
-	for (pos = kernfs_dir_pos(ns, parent, ctx->pos, pos, NULL);
+	for (pos = kernfs_dir_pos(ns, parent, ctx->pos, pos, NULL, NULL);
 	     pos;
-	     pos = kernfs_dir_next_pos(ns, parent, ctx->pos, pos)) {
-		const char *name = kernfs_rcu_name(pos);
+	     pos = kernfs_dir_next_pos(ns, parent, ctx->pos, pos, name)) {
 		unsigned int type = fs_umode_to_dtype(pos->mode);
-		int len = strlen(name);
 		ino_t ino = kernfs_ino(pos);
+		int len;
+
+		/*
+		 * The copy is also the resume key, so a truncated name would
+		 * resume here again.  getname() caps a path, so only an
+		 * in-kernel caller can get here; end the listing instead.
+		 */
+		len = strscpy(name, kernfs_rcu_name(pos), PATH_MAX);
+		if (WARN_ON_ONCE(len < 0))
+			break;
 
 		ctx->pos = pos->hash;
 		file->private_data = pos;
-- 
2.53.0

