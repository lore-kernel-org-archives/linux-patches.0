Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874109;
	b=R2xHeWcEEGE0UiupvGQpPSKLzn6IVjIV+VV+y8opXH/MjzRc3dy3ltCAR6FvMI5/0TgJ
	 DGxktlBmMy5kB4Uatj4RTRsLURggxySv/+T25IEeZ43OEYSkQNO7LjIMSqzouGF89aXxS
	 hQO/Piy8WtUi3XJNXui8VWgLkGXLtsjjWgcArydqSlciiVVT4Mkw9J+v1lVQj8RAKzbL5
	 3zzGo/Xrxn4I6W91s2VfJYxAqN5Az2uEN5gClxcEerbWXHJNtNBBRAba4ZvSxqpeoc/2W
	 KqjGYagHRrEzsZlUb5VgSX9EwFeRhR9FPjBJ6v1x6WLogzjngSUeZIRxbrY0Qo11Ldg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GYVO4o3WrxZSsdV0xvse2KwpuYyNNCSPBXquTR9ETSA=;
	b=ClPbWgLIvn2NtzBl860YNfjoJSPFCXQMuXYCrc1B9YzV9ExUtD5oGbHTfgzqeM7T1IfD
	 VQe/t7uVxfHSOE/KJmjPy/vcK/yiLEXgwsWFROLQ3MAHSNSnfibkmjNm06USsOmBSKGzL
	 qlFFcE0YzQeNo4oTJWU6Hm0G2YQSTNnMJ5MZn1jQLbSgUj/CgSvLVj1dkUrZg46iL9upx
	 RizELR29jLQn4a4Lt30N1LZdUAfdSuBsftfjZW7hQTs2dLpvEcFhFR2XDt7nXerZgQ729
	 6GshJ45AZ2CAQ6p0wg9ycvYzA+w2vUOzYeGubISxIzAxOZsVKrfon4ZHA0e++AkT5Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjAdnMrU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34BB8606A691;
	Mon, 21 Dec 2026 17:28:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FjAdnMrU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147B81F000DB;
	Mon, 21 Dec 2026 17:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874109;
	bh=GYVO4o3WrxZSsdV0xvse2KwpuYyNNCSPBXquTR9ETSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FjAdnMrUz0Ifq0rGyjEBoDJd1q53ce6ddHS8wihEiiGwiE9Z9frftEAX68mj0Szpp
	 iPh62Q99z+68Pc6hKFbSMvciAHUFAvMF56Jmpl1fTRgu7Wnpx+QljonfAZ3KojLgCJ
	 GK1J6otb0iv8zeNHbgoCLAVowYvTMOPhm6NikXZu+aTioTNzqCcVBs292/+bIN7/yp
	 LqYGNMgvjFszGXBpepag47MI3RV/4WfL9IS/H0XuWQGf49kic6/RkuQ7L/8idIeOvX
	 zo2voQ1CQ7NLj1oqi83Ezd6omXPwP6854T2Cq80yf8SNi13QwKSAo6pJ4eCdddMdb+
	 g8EiLcbxkz3IQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ankit Thakur <codeankit.thakur@gmail.com>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>,
	ericvh@gmail.com,
	lucho@ionkov.net,
	v9fs-developer@lists.sourceforge.net,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] 9p: fix typos and wrong parameter docs in vfs_inode.c
Date: Mon, 21 Dec 2026 11:56:40 -0500
Message-ID: <20261221171316.1184659-485-sashal@kernel.org>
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

From: Ankit Thakur <codeankit.thakur@gmail.com>

[ Upstream commit 6b18056882abf93ae3a78f67901695998efd8cee ]

Fix spelling mistakes in comments (functon -> function, Hadlink ->
Hardlink).

Also fix the kernel-doc of v9fs_vfs_mkdir(), which described @dir and
@dentry as being unlinked instead of being the parent directory and the
directory being created.

Signed-off-by: Ankit Thakur <codeankit.thakur@gmail.com>
Message-ID: <20261024092154.1844-2-codeankit.thakur@gmail.com>
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `6b18056882ab` to the checked-out **Linux v7.3.6** tree under
the documentation exception in your criteria. Its `v9fs_vfs_mkdir()`
kernel-doc tells readers that both arguments are being unlinked. The
local VFS passes the parent directory inode and the dentry of the
directory being created. I applied the patch to a temporary copy of the
local file, verified the corrected kernel-doc output, and confirmed that
the comment-stripped C was identical.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `9p`, action `fix`. The stated intent is to
correct two misspellings and two parameter descriptions in
`fs/9p/vfs_inode.c`. |
| 1.2 Tags | `Signed-off-by: Ankit Thakur <codeankit.thakur@gmail.com>`
· `Message-ID: <20261024092154.1844-2-codeankit.thakur@gmail.com>` ·
`Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>`. These are
the complete trailers. |
| 1.3 Body | The author identifies the error precisely. The `mkdir`
documentation describes an unlink operation. The other corrections are
`functon` → `function` and `Hadlink` → `Hardlink`. The message reports
no runtime symptom, reproducer, or affected version. |
| 1.4 Hidden fix | Inspection of all three hunks found only comment
edits. The incorrect description of the operation is the substantive
defect. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `fs/9p/vfs_inode.c`, with four lines added
and four removed across three hunks. All four replacements are inside
comments. |
| 2.2 Before and after | `v9fs_dec_count()` corrects the spelling of
“function.” `v9fs_vfs_mkdir()` identifies `dir` as the parent inode and
`dentry` as the directory being created. `v9fs_stat2inode()` corrects
the spelling of “Hardlink” above the existing `HARDLINKCOUNT` parser. |
| 2.3 Mechanism | The defect affects source and generated documentation.
Running kernel-doc on v7.3.6 reproduced both incorrect parameter
descriptions. |
| 2.4 Quality | The new descriptions agree with the caller and
implementation. Kernel-doc emitted the corrected text after application,
and GCC produced byte-identical comment-stripped output for the file.
Runtime regression risk is negligible. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Both misleading descriptions date to
`2bad8471511c` (v2.6.14). Blame attributes the present `@dir` line to
`ee443996a35c` (v2.6.26), which renamed the documented parameter and
retained the wording. `5717144a01d7` introduced `Hadlink` in v2.6.34,
and `9652c73246b9` retained it when reflowing the comment in v5.12.
`ac89b2ef9b55` introduced `functon` in v4.17. |
| 3.2 Fixes target | There is no `Fixes:` trailer. Inspection of the
original diffs and release-tag ancestry established the origins above. |
| 3.3 File history | Recent local changes include `314b58c01a90` for
`mkdir` error handling and `8d247ae04b11` for zero link counts. Both
address executable code. Neither corrects these descriptions. |
| 3.4 Author | Ankit Thakur submitted four related 9p cleanup patches.
The local `MAINTAINERS` entry lists Dominique Martinet, who signed this
commit, as a 9p maintainer. |
| 3.5 Prerequisites | The candidate is patch 2 of 4. Its three hunks
apply independently to v7.3.6. None requires a sibling patch or a new
interface. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` recovered the October 24 v1
submission by patch ID. Sashiko reported no issues with patch 2.
Martinet confirmed taking all four patches. The recovered thread
contains no objection, requested revision, or stable nomination. `b4`
identified v1 only. [Original submission](https://patch.msgid.link/20261
024092154.1844-2-codeankit.thakur@gmail.com/) · [Maintainer
reply](https://lore.kernel.org/r/auLiN_HvzFiEOUDh@codewreck.org) |
| 4.2 Recipients | `b4 dig -w` identified Eric Van Hensbergen, Latchesar
Ionkov, Dominique Martinet, Christian Schoenebeck,
`v9fs@lists.linux.dev`, and `linux-kernel@vger.kernel.org`, along with
the author. The first three are listed maintainers and Schoenebeck is
the listed reviewer. The commit carries no individual `Reviewed-by:` or
`Tested-by:` trailer. |
| 4.3 Bug report | There is no `Reported-by:` or bug-report `Link:`. The
submission documents the wording error directly. The number of affected
readers is unknown. |
| 4.4 Series | Patch 1 corrects an include-guard comment, patch 3
removes a duplicated assignment in `v9fs_fill_super()`, and patch 4
corrects file-header spelling. The maintainer’s pull request also lists
all four separately. [Maintainer pull
request](https://lists.openwall.net/linux-kernel/2026/11/03/2184) |
| 4.5 Stable discussion | Stable-archive mailbox searches found no match
for the exact subject or for the function combined with the erroneous
wording. A control query for the local release returned messages.
Discussion under unrelated wording remains unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The comments concern `v9fs_dec_count()`,
`v9fs_vfs_mkdir()`, and `v9fs_stat2inode()`. No declaration or
executable statement changes. |
| 5.2 Callers | `v9fs_remove()` and `v9fs_vfs_rename()` call
`v9fs_dec_count()`. The base 9p and 9P2000.u directory operation tables
register `v9fs_vfs_mkdir()`. `v9fs_qid_iget()`, `v9fs_vfs_getattr()`,
and `v9fs_refresh_inode()` call `v9fs_stat2inode()`. |
| 5.3 Callees | `v9fs_dec_count()` conditionally calls `drop_nlink()`.
`v9fs_vfs_mkdir()` passes `dir` and `dentry` to `v9fs_create()`, which
obtains the parent fid and uses the child dentry’s name for
`p9_client_fcreate()`. `v9fs_stat2inode()` parses `HARDLINKCOUNT` and
calls `set_nlink()` on a successful match. |
| 5.4 Reachability | `mkdir()` and `mkdirat()` reach
`filename_mkdirat()`, which passes `path.dentry->d_inode` and the new
dentry to `vfs_mkdir()`. The VFS forwards them to `dir->i_op->mkdir()`.
This directly verifies the corrected parameter roles. [VFS call
site](/home/sasha/linux-cve/fs/namei.c:5448) · [9p mkdir
implementation](/home/sasha/linux-cve/fs/9p/vfs_inode.c:690) |
| 5.5 Similar pattern | The separate `v9fs_vfs_mkdir_dotl()` comment
also describes both arguments as being unlinked. The candidate fixes the
base and `.u` handler only. The `.L` documentation error remains in this
tree. [Sibling handler](/home/sasha/linux-
cve/fs/9p/vfs_inode_dotl.c:339) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. All four original lines are present in the checked-out
file at lines 484, 684–685, and 1141. |
| 6.2 Application | `git apply --check --verbose` succeeded. Hunks 2 and
3 applied with eight-line offsets. Applying the unmodified patch to a
temporary copy of the `HEAD` file also succeeded. |
| 6.3 Equivalent fix | The current source and its generated kernel-doc
still contain the errors. A path-limited local history search found no
equivalent correction. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, filesystem-specific. `CONFIG_9P_FS`
builds the affected inode implementation. The documentation is relevant
to readers of the 9p filesystem code. |
| 7.2 Activity | The latest 20 local `fs/9p` history entries include
changes to link counts, caching, inode size, and mount options. The
subsystem is maintained, and blame independently establishes the age of
these particular comments. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers of the 9p source or extracted kernel-doc
encounter the incorrect description. |
| 8.2 Trigger | Reading or extracting the documentation exposes the
error deterministically. Ordinary users can reach the documented handler
through directory creation where permissions allow. There is no runtime
failure to trigger. |
| 8.3 Severity | **LOW**. The documentation reverses the meaning of an
operation. The local before-and-after test found identical parser
diagnostics and identical comment-stripped C. |
| 8.4 Trade-off | The benefit is modest and concrete. A stable-tree
reader gets accurate descriptions of both arguments. The patch applies
cleanly, adds no dependency, and carries negligible regression risk. |

### Phase 9 — Synthesis and stable rules

**9.1 Record:** The evidence for backporting is the demonstrably
incorrect `mkdir` documentation, the accurate replacement, and the
successful local application and rendering tests. The evidence against
is the low severity and absence of operational impact. The local rules
exclude spelling cleanups without user benefit. The reason to take this
patch under your documentation exception is the correction to the
meaning of both arguments. The sibling `.L` comment limits coverage.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:15)

**9.2 Record:**

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Traced both arguments through
VFS and 9p, then tested the rendered descriptions. |
| Fixes a real bug affecting users | PASS | Readers of the extracted
kernel-doc receive incorrect descriptions for both arguments. |
| Fixes an important operational issue | FAIL | Severity is low. The
patch corrects documentation and has no demonstrated runtime impact. |
| Small and contained | PASS | Four comment lines replaced in one file.
|
| No new features or APIs | PASS | Comment-stripped C is identical. |
| Applies to the local tree | PASS | Dry-run and actual application to a
temporary v7.3.6 source copy both succeeded. |

**9.3 Record:** The documentation and comment-fix exception applies. The
local rendering test distinguishes an actual documentation correction
from the two incidental spelling edits.

**9.4 Record:** The candidate meets that exception on v7.3.6 and can be
taken as written.

### Verification

- **Phase 1.** Identified the local tree with `git describe HEAD`, `git
  rev-parse`, and the Makefile. Located the candidate by a path-limited
  upstream subject search and read its full message and trailers. The
  project-specific memory directory had no `memory/` index.
- **Phase 2.** Inspected `git show --numstat -p` and `git show --check`.
  Confirmed three comment-only hunks, four replacements, and no
  whitespace errors.
- **Phase 3.** Used line-limited blame, a file-limited `-S` search,
  original commit diffs, and `git merge-base --is-ancestor` against
  adjacent release tags and `HEAD`. Checked file, function, and author
  histories and the sibling commit messages.
- **Phase 4.** Initial `b4 dig` requests and a retry returned HTTP 503.
  Subsequent `-a`, `-w`, and `-m` lookups recovered the revision,
  recipients, and nine-message series thread. Read the saved messages
  and cross-checked the series against the maintainer pull request.
  Direct archive-page fetches failed. Stable mailbox queries returned no
  match, and the control query succeeded. Archive-wide absence of
  discussion or later revisions is unverified.
- **Phase 5.** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source inspection to check callers, callees, operation tables,
  syscall dispatch, and the sibling `.L` comment.
- **Phase 6.** Checked the four original lines against `HEAD`, searched
  local file history for an equivalent correction, ran `git apply
  --check`, and applied the patch to an isolated copy. The working file
  had no diff.
- **Phase 7.** Read the local `MAINTAINERS`, 9p Kconfig and Makefile,
  and the latest 20 `fs/9p` history entries.
- **Phase 8.** Ran the checkout’s `scripts/kernel-doc` before and after
  application. Both runs emitted no diagnostics. Checked the corrected
  output and compared GCC’s comment-stripped output byte for byte. No
  kernel build or runtime test was performed.
- **Phase 9.** Compared the verified effect with the checked-out stable
  rules and the documentation exception specified for this review.

**YES**

 fs/9p/vfs_inode.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/9p/vfs_inode.c b/fs/9p/vfs_inode.c
index 347739b81513f..25037cd3b21c0 100644
--- a/fs/9p/vfs_inode.c
+++ b/fs/9p/vfs_inode.c
@@ -481,7 +481,7 @@ static int v9fs_at_to_dotl_flags(int flags)
 }
 
 /**
- * v9fs_dec_count - helper functon to drop i_nlink.
+ * v9fs_dec_count - helper function to drop i_nlink.
  *
  * If a directory had nlink <= 2 (including . and ..), then we should not drop
  * the link count, which indicates the underlying exported fs doesn't maintain
@@ -681,8 +681,8 @@ v9fs_vfs_create(struct mnt_idmap *idmap, struct inode *dir,
 /**
  * v9fs_vfs_mkdir - VFS mkdir hook to create a directory
  * @idmap: idmap of the mount
- * @dir:  inode that is being unlinked
- * @dentry: dentry that is being unlinked
+ * @dir: inode of the parent directory
+ * @dentry: dentry representing the directory being created
  * @mode: mode for new directory
  *
  */
@@ -1148,7 +1148,7 @@ v9fs_stat2inode(struct p9_wstat *stat, struct inode *inode,
 		if (v9fs_proto_dotu(v9ses)) {
 			unsigned int i_nlink;
 			/*
-			 * Hadlink support got added later to the .u extension.
+			 * Hardlink support got added later to the .u extension.
 			 * So there can be a server out there that doesn't
 			 * support this even with .u extension. That would
 			 * just leave us with stat->extension being an empty
-- 
2.53.0

