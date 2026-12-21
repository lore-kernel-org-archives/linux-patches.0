Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874399;
	b=UK9rP66viZGqHUAQ0CZ0XH7JxxFN3k+17GflCgcE7LmD880pQXxI0Qg126uEb4+x2i/W
	 odEY8vD2w53nVKr/PGg2+IP64PJASWBvwkVueOy2Efe4axRobl2Ev4JxbtyeVUh+r+NcC
	 t0vo4gLo+KkMXj75oYO64smXf48sXZfEFINYXkhEHV+zdAFo8u3CstD3oUTljQCbCTx/S
	 Kx9SoXvkiCX7YALa8QEgUfdCGTBIkHEBGlGxGRVOeKKIJCHId/BwE6H6B4oMRw9+QU5fN
	 V1ouMdqooW7Vb2lo/QylLN/ZTZF1OfoSV0cRdRi0HcF3bnid0aT/7WeznzBjvFEjQ5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=7I7SM3wKohZ0mMuSLDZcpBs3vTy7EZ0ptxpwvPZQDV4=;
	b=0P9bpcPxSOOHKY0H5zaLhCUrRH0fcH//PcJtaGTc3eNXDWiRiHmskB8M98bLAqPH/+uw
	 KBblc79ln/+wpp+OObnLUnAt+6QzfZjLkfiBZYd49kHWijvLa9BSLOsg7Vlivjr8zWDex
	 a/rl09VR+O76uNiZc9WIJBYfteM83OTeYCAovlbRkAsJfD9w5bnc9M9Eb5DgYxEpA5PBg
	 HPGZJ3NS4Ut9Z12glJj95HantI3LnDyQ27X9fUYeWHdEGi9dE6eIjlDko8kKSfZ7An+sC
	 0CNv5o58Lp+gGujZk0wAyHBj1yzw5yi/RessYo7g7CeAthcmZJ+GfD1akx2xpRMKSTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RExawEbL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25F9607B8FE;
	Mon, 21 Dec 2026 17:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RExawEbL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDA291F000DD;
	Mon, 21 Dec 2026 17:33:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874399;
	bh=7I7SM3wKohZ0mMuSLDZcpBs3vTy7EZ0ptxpwvPZQDV4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RExawEbLA+xm7ui7eHHkGzHSp1jxUzuxP85LlR4qBt/L6vADg1Ucg7yVNMRr4Dv2C
	 fC9/nc+SMITXjZ38U18MpYh2Z/ckOZLnjDxN+mJnbsIuXxpya2UIZU/l2WnRHvoGoE
	 e082u3gNeTefSBDckLP+W6Flo2GF6l/4hhSvmgVLUojoKa6/WgSf7B+881fYwUkzoT
	 AKUsGdJsii+cY0pdmt86zusAw7KiDhrI/0ZpRipavdLVx5ZhPtIcm6+6xVW870/U2G
	 2jxz79OFsib3JxlISf7Da7EuD+ljGPpR573QpZTDm8pbZh+yBhYmZq3+xyihYDrsqm
	 gha4Pf7EJvTpQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: NeilBrown <neil@brown.name>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	viro@zeniv.linux.org.uk,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] VFS: fix various typos in documentation for start_creating start_removing etc
Date: Mon, 21 Dec 2026 11:59:15 -0500
Message-ID: <20261221171316.1184659-640-sashal@kernel.org>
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

From: NeilBrown <neil@brown.name>

[ Upstream commit f8550827bf3df4c74040d5245d019908eceba4f7 ]

Various typos fixes.
start_creating_dentry() now documented as *creating*, not *removing* the
entry.
Unwanted spaces in Documentation/filesystems/porting.rst removed.

Signed-off-by: NeilBrown <neil@brown.name>
Link: https://patch.msgid.link/20260904215142.1060510-2-neilb@ownmail.net
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `f8550827bf3d` to the checked-out **v7.3.6** tree. Its
filesystem API documentation says `lookup_one_positive_killable()` can
return a negative dentry, but the implementation drops that dentry and
returns `ERR_PTR(-ENOENT)`. It also describes the arguments to
`start_creating_dentry()` as removal targets. Both errors appear in the
documentation generated from this checkout. The patch applies cleanly,
and I verified that the C source is identical after stripping comments.
[Lookup implementation](/home/sasha/linux-cve/fs/namei.c:3272) ·
[Creation helper](/home/sasha/linux-cve/fs/namei.c:3552) · [Filesystem
API documentation](/home/sasha/linux-cve/Documentation/filesystems/api-
summary.rst:56)

### Phase 1 — Commit message

| Step | Record |
|---|---|
| 1.1 | **Record:** Subsystem `VFS`. Action `fix`. The subject claims
corrections to documentation for directory creation and removal helpers.
|
| 1.2 | **Record:** The complete trailers are `Signed-off-by: NeilBrown
<neil@brown.name>`, the `Link:` to the original submission, and `Signed-
off-by: Christian Brauner (Amutable) <brauner@kernel.org>`. There are no
reporter, tester, formal reviewer, acknowledgment, `Fixes:`, or stable
trailers. [Original submission](https://patch.msgid.link/20260904215142.
1060510-2-neilb@ownmail.net) |
| 1.3 | **Record:** The body identifies the incorrect removal wording
and unwanted spaces in the porting guide. It gives no affected version,
runtime symptom, reproducer, or crash trace. |
| 1.4 | **Record:** The subject understates one correction. The diff
also fixes the documented success result of
`lookup_one_positive_killable()`. This is an API documentation defect
that can be verified directly against the return path. |

### Phase 2 — Diff analysis

| Step | Record |
|---|---|
| 2.1 | **Record:** `Documentation/filesystems/porting.rst` changes by
+5/−5 and `fs/namei.c` by +17/−17. All 22 replacements are in prose.
Eleven functions have edited kernel-doc comments. |
| 2.2 | **Record:** The porting guide repairs four `mandatory` labels
and one spelling error. `end_dirop()` gains proper parameter markup and
corrected grammar. `lookup_one_unlocked()` and
`lookup_one_positive_killable()` gain a spelling correction, and the
latter’s return description changes to a positive dentry on success.
`start_creating()` gains an access-or-create summary. `start_removing()`
and the four `_killable` and `_noperm` variants fix “lookup in
performed.” `start_creating_dentry()` corrects its summary, both
parameters and locking prose. `start_removing_dentry()` corrects its
locking prose. |
| 2.3 | **Record:** The substantive defects concern return values and
operation direction. The positive lookup converts a negative result to
`-ENOENT`. The dentry-based creation helper validates the child, rejects
a positive child with `-EEXIST`, and returns a reference to a valid
negative child. |
| 2.4 | **Record:** Runtime regression risk is negligible. One wording
limitation remains. The new “access or create” summary is accurate for
`start_creating()`, which accepts an existing name. For
`start_creating_dentry()`, the detailed negative-child requirement is
more precise than the new summary. |

### Phase 3 — Git history

| Step | Record |
|---|---|
| 3.1 | **Record:** Line blame and release-tag ancestry date the lookup-
interface and porting-guide typos to v6.16 (`5741909697a3`,
`fa6fe07d1536`, `06c567403ae5`). The killable lookup’s parameter typo
arrived with the helper in v6.18 (`17eb98d6b517`). The directory-
operation comments arrived in v6.19 (`4037d966f034`, `7ab96df840e6`,
`bd6ede8a06e8`, `ff7c4ea11a05`, `c9ba789dad15`, `f046fbb4d81d`,
`7bb1eb45e43c`). The incorrect lookup return sentence and final
malformed porting label arrived in v7.1 (`c025a5331412`,
`4d94ce88c77e`). All are ancestors of this checkout. |
| 3.2 | **Record:** There is no `Fixes:` target. Inspecting the
originating diffs independently confirmed that `17eb98d6b517` introduced
the negative-to-`-ENOENT` behavior and `c025a5331412` later introduced
the contradictory return sentence. |
| 3.3 | **Record:** Recent local history includes other namei kernel-doc
edits and porting-guide spelling fixes. They address different passages.
The candidate was the first patch in a larger upstream series. |
| 3.4 | **Record:** NeilBrown is a regular contributor to this code. The
scoped author history includes `536227b814bd`, adding
`vfs_lookup_open()` for NFSD, as well as the original positive-lookup
helper. The local VFS maintainer entry lists Alexander Viro and
Christian Brauner. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:10061) |
| 3.5 | **Record:** The candidate references no prerequisite commit and
introduces no symbol. All documented helpers exist locally. Applying the
patch alone confirmed its independence from the rest of the series. |

### Phase 4 — Mailing-list investigation

| Step | Record |
|---|---|
| 4.1 | **Record:** `b4 dig` matched v4 patch 1/7 by patch ID. The
archive contains v1 through v4. On v1, Christian Brauner pointed out
`filesysmtem` and a missed `qstr olding` typo. V2 incorporated both. V2,
v3 and v4 have identical patch IDs. V4 was the latest matching
submission found. [Brauner’s
review](https://lore.kernel.org/all/20260722-bonzen-wohlmeinend-
mitinhaber-dd3fc5948605@brauner/) · [V4 submission](https://patch.msgid.
link/20260904215142.1060510-2-neilb@ownmail.net) |
| 4.2 | **Record:** `b4 dig -w` identified Viro, Brauner, Jan Kara, Jeff
Layton, Amir Goldstein, Miklos Szeredi, NeilBrown, `linux-fsdevel`, and
`linux-kernel`. Brauner’s reply establishes actual review of this patch.
The recipient list alone establishes who received it. |
| 4.3 | **Record:** The commit’s link leads to the patch submission. The
retrieved discussion documents the wording defects. It supplies no
separate bug report, affected-user count, or runtime incident. |
| 4.4 | **Record:** The other six v4 patches concern dcache and
directory-locking work, including `d_splice_alias()`,
`d_alloc_trylock()`, `d_duplicate()`, `LOOKUP_SHARED`, and lock
tracking. None is needed to correct the existing text. [Series cover
letter](https://lore.kernel.org/linux-
fsdevel/20260904215142.1060510-1-neilb@ownmail.net/) |
| 4.5 | **Record:** The targeted stable-list searches returned no
matching discussion. I found no stable nomination or objection specific
to this patch in the retrieved mail. Archive-wide absence remains
unverified. |

### Phase 5 — Code semantics

| Step | Record |
|---|---|
| 5.1 | **Record:** The eleven documented functions are `end_dirop()`,
`lookup_one_unlocked()`, `lookup_one_positive_killable()`, and the
`start_creating` / `start_removing` pairs in their base, `_killable`,
`_noperm`, and `_dentry` forms. |
| 5.2 | **Record:** Direct caller tracing found `end_dirop()` in VFS
cleanup paths and the inline end helpers. `lookup_one_unlocked()` has
callers in exportfs, NFSD, overlayfs, ksmbd, and the VFS positive-lookup
wrapper. `ovl_check_whiteouts()` calls `lookup_one_positive_killable()`.
The base create/remove helpers serve cachefiles, NFSD, and overlayfs.
Btrfs subvolume operations call the killable pair. The noperm pair
serves POSIX message queues and ksmbd, with XFS calling the creation
form and NFSD the removal form. eCryptfs calls both dentry forms.
AppArmor, cachefiles, overlayfs, and ksmbd also call the removal form. |
| 5.3 | **Record:** The lookup helpers validate the name and consult the
dcache before a slow lookup. The positive-only helper adds a negative-
dentry check and `dput()`. The named directory-operation helpers use
`start_dirop()` or `__start_dirop()` for parent locking and lookup. The
dentry variants lock and validate the supplied child. `end_dirop()`
unlocks and drops the reference on success. |
| 5.4 | **Record:** A verified userspace path is `mkdirat()` →
`filename_mkdirat()` → `vfs_mkdir()` → eCryptfs `->mkdir` →
`ecryptfs_start_creating_dentry()` → `start_creating_dentry()`. The
eCryptfs caller then uses the returned child for a lower-filesystem
`vfs_mkdir()`. This confirms the creation contract. The documentation
defect itself has no syscall trigger. [VFS dispatch](/home/sasha/linux-
cve/fs/namei.c:5415) · [eCryptfs caller](/home/sasha/linux-
cve/fs/ecryptfs/inode.c:506) |
| 5.5 | **Record:** The sibling `lookup_one_positive_unlocked()` also
drops a negative dentry, returns `-ENOENT`, and already documents a
positive success result. The ordinary `lookup_one_unlocked()`
legitimately documents a possible negative result. [Sibling
implementations](/home/sasha/linux-cve/fs/namei.c:3311) |

### Phase 6 — Applicability to this checkout

| Step | Record |
|---|---|
| 6.1 | **Record:** `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. Every changed passage is present with its old wording,
including both substantive errors. |
| 6.2 | **Record:** `git apply --check --verbose` passed. The porting-
guide hunks matched directly. Every `fs/namei.c` hunk matched with a
six-line offset. I also applied the upstream diff to temporary copies of
both files from `HEAD`. No adjustment was necessary. |
| 6.3 | **Record:** The local history contains earlier documentation
work, notably `c025a5331412` and `38b4ee06d15a`. Inspection of the
current text confirms that neither supplied an equivalent correction. |

### Phase 7 — Subsystem and maintainers

| Step | Record |
|---|---|
| 7.1 | **Record:** **CORE** subsystem, VFS pathname lookup and
directory operations. The affected audience is narrower: readers of the
exported filesystem API documentation and porting guide. |
| 7.2 | **Record:** The local `fs/` and `fs/namei.c` histories show
active maintenance. Recent namei work includes `49b4791b48c1` on stale
RCU-walk inodes and `e02bbfd940f5` on `atomic_open()` documentation.
Neither intersects the corrected contracts. |

### Phase 8 — Impact and risk

| Step | Record |
|---|---|
| 8.1 | **Record:** Filesystem developers and maintainers who consult
this tree’s API reference or porting guide receive the benefit. The
filesystem API summary explicitly imports exported kernel-doc from
`fs/namei.c`. |
| 8.2 | **Record:** Reading or generating the documentation exposes the
contradictions. No special configuration, privilege, timing condition,
or filesystem operation is required to encounter the text. Reader
frequency is unverified. |
| 8.3 | **Record:** **LOW** severity. The demonstrated failure is
incorrect API guidance. I found no evidence of a crash, security issue,
data loss, or caller malfunction caused by it. |
| 8.4 | **Record:** The benefit is modest and concrete: the published
return and parameter descriptions agree with the implementation. Runtime
risk is negligible. Focused rendering tests passed, and comment-stripped
C compared byte-for-byte identical. |

### Phase 9 — Stable-rule assessment

**9.1 Record:** Evidence for backporting includes two verifiable API
documentation errors, an affected local tree, maintainer feedback
incorporated into the patch, successful rendering checks, and a clean
standalone application. The limiting factors are low severity, the broad
`_dentry` summary, and the size of the diff when printed with standard
context. Independent runtime testing and downstream incidents remain
unverified.

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The substantive corrections
match the helper bodies. Kernel-doc extraction passed with warnings
treated as errors, and Docutils verified the four repaired labels. |
| Fixes a real defect affecting users | PASS | The filesystem API
reference generated from v7.3.6 advertises a return value the
implementation rejects. The creation helper documents the opposite
operation for its arguments. |
| Fixes a serious operational issue | FAIL | The verified impact is
documentation accuracy, with low severity. |
| Small and contained | PASS | Twenty-two text lines replaced across two
files. The local rules specify 100 lines including context. The default
three-line-context diff has 142 hunk lines. The identical edit with one
line of context has 79 and also passes `git apply --check`. |
| No new feature or API | PASS | Function declarations, implementations,
and exported interfaces are unchanged. |
| Applies to the local tree | PASS | Both the dry run and application to
temporary copies of the v7.3.6 files succeeded. |

**9.3 Record:** The requested **documentation-fix exception** applies.
The local stable rules exclude trivial spelling or whitespace changes
*without user benefit*. Correcting the published success result of an
exported helper gives this patch a benefit independent of its spelling
fixes. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:30)

**9.4 Record:** Backport this standalone documentation correction to
v7.3.6. Its technical justification is the accuracy of the API reference
shipped for this tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact non-merge commit by a path-limited subject
search on `origin/master`. Read the full message, author, and trailers
with `git show` and `git log`. |
| 2 | Inspected every hunk and the per-file `--numstat`. Read the local
lookup, creation, removal, and cleanup bodies. `git diff --check`
passed. |
| 3 | Ran line-limited `git blame` on both files, inspected the
originating commits, and checked ancestry against `HEAD` and the release
boundaries. Ran path-limited recent-history, author, and helper-name
searches. Matched the maintainer roles against local `MAINTAINERS`. |
| 4 | Ran `b4 dig` by commit, then `-a`, `-w`, and `-m`. Read the
13-message v4 thread and Brauner’s v1 reply. Retrieved all four
submissions with `lei` and compared patch IDs. The direct web fetch
failed, raw HTTP returned 403, and some `b4` requests returned 503. The
retrieved mail establishes the review findings above. Targeted stable-
list queries returned no hits. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and direct source
inspection to map callers and callees, trace the eCryptfs `mkdirat()`
path, inspect overlayfs’s positive-lookup caller, and compare sibling
helpers. |
| 6 | Checked `git describe HEAD`, the Makefile version, the affected
passages, and recent history for both files. Ran a verbose apply check
and applied the diff in a temporary directory. A final diff check
confirmed the two checkout files remained untouched. |
| 7 | Read the VFS maintainer entry and filesystem API-summary
directive. Examined the latest 20 `fs/` commits and recent `fs/namei.c`
history. |
| 8 | Generated kernel-doc for all eleven helpers before and after with
`-Werror`. Both runs passed, and the corrected contract appeared in the
output. Docutils recognized zero of the four old labels as bold
`mandatory` and all four after patching. GCC’s comment-stripped C output
was identical, 114,123 bytes on each side. |
| 9 | Read the checkout’s stable rules, counted diff hunk lines with
context, and checked applicability at each context width. A full kernel
build and full Sphinx build were not run. The decision rests on the
verified contracts, targeted documentation tests, and local
applicability. |

**YES**

 Documentation/filesystems/porting.rst | 10 ++++----
 fs/namei.c                            | 34 +++++++++++++--------------
 2 files changed, 22 insertions(+), 22 deletions(-)

diff --git a/Documentation/filesystems/porting.rst b/Documentation/filesystems/porting.rst
index de96b6745600b..cdb9a437cab23 100644
--- a/Documentation/filesystems/porting.rst
+++ b/Documentation/filesystems/porting.rst
@@ -1203,16 +1203,16 @@ will fail-safe.
 
 ---
 
-** mandatory**
+**mandatory**
 
 lookup_one(), lookup_one_unlocked(), lookup_one_positive_unlocked() now
 take a qstr instead of a name and len.  These, not the "one_len"
 versions, should be used whenever accessing a filesystem from outside
-that filesysmtem, through a mount point - which will have a mnt_idmap.
+that filesystem, through a mount point - which will have a mnt_idmap.
 
 ---
 
-** mandatory**
+**mandatory**
 
 Functions try_lookup_one_len(), lookup_one_len(),
 lookup_one_len_unlocked() and lookup_positive_unlocked() have been
@@ -1229,7 +1229,7 @@ already been performed such as after vfs_path_parent_lookup()
 
 ---
 
-** mandatory**
+**mandatory**
 
 d_hash_and_lookup() is no longer exported or available outside the VFS.
 Use try_lookup_noperm() instead.  This adds name validation and takes
@@ -1370,7 +1370,7 @@ similar.
 
 ---
 
-** mandatory**
+**mandatory**
 
 lock_rename(), lock_rename_child(), unlock_rename() are no
 longer available.  Use start_renaming() or similar.
diff --git a/fs/namei.c b/fs/namei.c
index 2f877ed843dbd..9a0cb8775448f 100644
--- a/fs/namei.c
+++ b/fs/namei.c
@@ -2952,8 +2952,8 @@ struct dentry *start_dirop(struct dentry *parent, struct qstr *name,
  * end_dirop - signal completion of a dirop
  * @de: the dentry which was returned by start_dirop or similar.
  *
- * If the de is an error, nothing happens. Otherwise any lock taken to
- * protect the dentry is dropped and the dentry itself is release (dput()).
+ * If the @de is an error, nothing happens. Otherwise any lock taken to
+ * protect the dentry is dropped and the dentry itself is released (dput()).
  */
 void end_dirop(struct dentry *de)
 {
@@ -3216,7 +3216,7 @@ EXPORT_SYMBOL(lookup_one);
 /**
  * lookup_one_unlocked - lookup single pathname component
  * @idmap:	idmap of the mount the lookup is performed from
- * @name:	qstr olding pathname component to lookup
+ * @name:	qstr holding pathname component to lookup
  * @base:	base directory to lookup from
  *
  * This can be used for in-kernel filesystem clients such as file servers.
@@ -3249,7 +3249,7 @@ EXPORT_SYMBOL(lookup_one_unlocked);
 /**
  * lookup_one_positive_killable - lookup single pathname component
  * @idmap:	idmap of the mount the lookup is performed from
- * @name:	qstr olding pathname component to lookup
+ * @name:	qstr holding pathname component to lookup
  * @base:	base directory to lookup from
  *
  * This helper will yield ERR_PTR(-ENOENT) on negatives. The helper returns
@@ -3265,7 +3265,7 @@ EXPORT_SYMBOL(lookup_one_unlocked);
  * the i_rwsem itself if necessary.  If a fatal signal is pending or
  * delivered, it will return %-EINTR if the lock is needed.
  *
- * Returns: A dentry, possibly negative, or
+ * Returns: A positive dentry, or
  *	   - same errors as lookup_one_unlocked() or
  *	   - ERR_PTR(-EINTR) if a fatal signal is pending.
  */
@@ -3387,7 +3387,7 @@ struct dentry *lookup_noperm_positive_unlocked(struct qstr *name,
 EXPORT_SYMBOL(lookup_noperm_positive_unlocked);
 
 /**
- * start_creating - prepare to create a given name with permission checking
+ * start_creating - prepare to access or create a given name with permission checking
  * @idmap:  idmap of the mount
  * @parent: directory in which to prepare to create the name
  * @name:   the name to be created
@@ -3419,8 +3419,8 @@ EXPORT_SYMBOL(start_creating);
  * @parent: directory in which to find the name
  * @name:   the name to be removed
  *
- * Locks are taken and a lookup in performed prior to removing
- * an object from a directory.  Permission checking (MAY_EXEC) is performed
+ * Locks are taken and a lookup is performed prior to removing an object
+ * from a directory.  Permission checking (MAY_EXEC) is performed
  * against @idmap.
  *
  * If the name doesn't exist, an error is returned.
@@ -3446,7 +3446,7 @@ EXPORT_SYMBOL(start_removing);
  * @parent: directory in which to prepare to create the name
  * @name:   the name to be created
  *
- * Locks are taken and a lookup in performed prior to creating
+ * Locks are taken and a lookup is performed prior to creating
  * an object in a directory.  Permission checking (MAY_EXEC) is performed
  * against @idmap.
  *
@@ -3475,7 +3475,7 @@ EXPORT_SYMBOL(start_creating_killable);
  * @parent: directory in which to find the name
  * @name:   the name to be removed
  *
- * Locks are taken and a lookup in performed prior to removing
+ * Locks are taken and a lookup is performed prior to removing
  * an object from a directory.  Permission checking (MAY_EXEC) is performed
  * against @idmap.
  *
@@ -3505,7 +3505,7 @@ EXPORT_SYMBOL(start_removing_killable);
  * @parent: directory in which to prepare to create the name
  * @name:   the name to be created
  *
- * Locks are taken and a lookup in performed prior to creating
+ * Locks are taken and a lookup is performed prior to creating
  * an object in a directory.
  *
  * If the name already exists, a positive dentry is returned.
@@ -3528,7 +3528,7 @@ EXPORT_SYMBOL(start_creating_noperm);
  * @parent: directory in which to find the name
  * @name:   the name to be removed
  *
- * Locks are taken and a lookup in performed prior to removing
+ * Locks are taken and a lookup is performed prior to removing
  * an object from a directory.
  *
  * If the name doesn't exist, an error is returned.
@@ -3549,11 +3549,11 @@ struct dentry *start_removing_noperm(struct dentry *parent,
 EXPORT_SYMBOL(start_removing_noperm);
 
 /**
- * start_creating_dentry - prepare to create a given dentry
- * @parent: directory from which dentry should be removed
- * @child:  the dentry to be removed
+ * start_creating_dentry - prepare to access or create a given dentry
+ * @parent: directory of dentry
+ * @child:  the dentry to be prepared
  *
- * A lock is taken to protect the dentry again other dirops and
+ * A lock is taken to protect the dentry against other dirops and
  * the validity of the dentry is checked: correct parent and still hashed.
  *
  * If the dentry is valid and negative a reference is taken and
@@ -3586,7 +3586,7 @@ EXPORT_SYMBOL(start_creating_dentry);
  * @parent: directory from which dentry should be removed
  * @child:  the dentry to be removed
  *
- * A lock is taken to protect the dentry again other dirops and
+ * A lock is taken to protect the dentry against other dirops and
  * the validity of the dentry is checked: correct parent and still hashed.
  *
  * If the dentry is valid and positive, a reference is taken and
-- 
2.53.0

