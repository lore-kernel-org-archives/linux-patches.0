Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875228;
	b=vuwXJzMUnqlfsLwJo5Pi0K8Mz7wmiHg/qUAcdk+ei8WHYyzN0q5sw244jmfZfHw3ws9h
	 uCZ0rcSuErNGUb59yKRaKg8xJRSDydP8mtRPKQ3XduFFAte99Qu7ePkZ2uhZyiUr8Swpd
	 /lapCl9+uK6iAhvgAo/VGZlpPIpCAhwVoiUpLqSLaAOtByxrt8a7CIhu2guWwXLTJPdk7
	 eqjx9bJIfuZMOkxdk8BjfqFe6mq3NBHTJhRXZY/B1Fbm9MuEaXC0mW5kAYqWtlJHh3Jtl
	 MMInRp/4sCmC4jeCmacSK7VrshVHnWr0WPb5avV9vTnxeerbdr9zNAoHQcyRTQXb1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=h9TTge1Y+QG3GCeX5p+wUFDYzGwrLivP5Im1Ha6HpJU=;
	b=MEpBLHTEMvyUCL1oKQc/PJHEAXqQLm6cCqCU154Ov/0mCqaup833AMxSUVn9IZMWE4WP
	 05inPOvthK+vd88gmzdZCddrpwc+V+34r1CHPa8I2eQQgKqXDvkWpxG77dIa/srFJN6eJ
	 ho+dRBk3a7ELu4KJe5ZsH5M4mimfifIiQ91+gAGvHDL2idYTjEFLOeWEcig74E8Qo6mpm
	 tvRptIGie5EznRdKHGrtprmd32zQaqpFUQQ7iqa/38LDC3t/Vl9sEYMo8Nqq7qoUDGwvU
	 8w+jjPgbcpr/yOiGYIZt6plDb0jnlrUSG1jfjJtHsAQ8FmnEiTRMEdgTSuj7GXVN7nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdpyUioj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132DB6190763;
	Mon, 21 Dec 2026 17:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OdpyUioj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E5981F000E8;
	Mon, 21 Dec 2026 17:47:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875227;
	bh=h9TTge1Y+QG3GCeX5p+wUFDYzGwrLivP5Im1Ha6HpJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OdpyUiojSmtlQLvnKkKvKjBZ8CVvsWcMiDDXz+yx88/OFfveUKca69IX8V6l1d399
	 ozCTHOjLiNmp9zcKOjho16V6oaAgbQnTsiZruvLZCWkbalYTGr2mZRl4r26ckO/NyG
	 ODym+cQC0uneLcsOC3O2s/q+XnMIrxkQqKjgCyfvYtLgzmhlfMXcQ52G4ZYfOXOU24
	 BgRLj/JCiT04v8VOWF/oQwSV+nsjyocA60tyjbmxXJdVrYws996U7kc+MaHBK41iy+
	 wpkFoDQwyukxHO6NyMkx1P3cugp/k83RwJFSlLo/TA/ByV3jUH2cweJxWSiAgEdaB+
	 Azz1hS8fXQsOA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	miklos@szeredi.hu,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] fuse: zero the partial EOF page in copy_file_range()
Date: Mon, 21 Dec 2026 12:07:04 -0500
Message-ID: <20261221171316.1184659-1109-sashal@kernel.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 9b82a8aed794c8775a38142579686cf383f7f26b ]

In __fuse_copy_file_range() extending a destination file across a hole via
copy_file_range() fails to zero the tail of a partial EOF folio when the
destination offset starts on a page beyond the old i_size.

Commit 34b5c4a6e4fb ("fuse: zero the partial EOF page when extending a
file") already fixed several cases of this bug but missed the
copy_file_range() case.

Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `9b82a8aed794` to the checked-out v7.3.6 tree.** Its FUSE
copy path can return stale bytes from a newly created file hole, and a
reporter observed those bytes written back to the server. The nine-line
fix clears the gap before FUSE publishes the larger file size. A three-
way merge preserved every upstream insertion, and the patched source
compiled against this checkout. [Local copy path](/home/sasha/linux-
cve/fs/fuse/file.c:3067) · [Reporter’s console log](https://gist.githubu
sercontent.com/shaos26/b7d8226d784c14ce316263de1779bd94/raw/59a9f0c87769
dae27cff05ace7e808daa10ad2f5/console-output.txt)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `fuse`, action `zero`. The intent is to zero
  the tail of the destination’s old EOF page when `copy_file_range()`
  extends the file across a hole.
- **1.2 Record:** The complete trailer list is `Signed-off-by: Miklos
  Szeredi <mszeredi@redhat.com>`. The reference to `34b5c4a6e4fb`
  appears in the body. There are no reporter, test, review,
  acknowledgment, link, stable, or `Fixes:` trailers.
- **1.3 Record:** The author identifies the missed case precisely. When
  the copy starts on a page beyond the old EOF page, the destination
  grows while the cached tail of the old page retains its contents. The
  message names the earlier partial fix and gives no affected version,
  crash trace, or test result.
- **1.4 Record:** This is an explicit file-data correctness fix. The
  observable symptom is a read returning nonzero bytes from the new
  hole. [Original bug report](https://lists.openwall.net/linux-
  kernel/2026/10/20/54)

### Phase 2 — Diff analysis

- **2.1 Record:** `fs/fuse/file.c` gained nine lines, with zero
  deletions. Both hunks are in `__fuse_copy_file_range()`.
- **2.2 Record:** The first hunk declares `loff_t old_size`. The second
  reads the destination size under its existing inode lock, after
  `file_modified()` succeeds. When `pos_out > old_size`, it calls
  `truncate_pagecache_range(inode_out, old_size, pos_out - 1)` before
  destination writeback and the server request. [Local insertion
  point](/home/sasha/linux-cve/fs/fuse/file.c:2999)
- **2.3 Record:** The bug is a mismatch between two byte ranges. v7.3.6
  invalidates pages covering the **copied data**, starting at
  `ALIGN_DOWN(pos_out, PAGE_SIZE)`. An earlier EOF page falls outside
  that range. The fix separately covers the **hole**, from the first
  byte beyond the old file through the byte immediately before the copy.
  The local MM helper zeroes the covered portion of a partial folio.
  [Copy invalidation](/home/sasha/linux-cve/fs/fuse/file.c:3067) ·
  [Partial-folio zeroing](/home/sasha/linux-cve/mm/truncate.c:217)
- **2.4 Record:** Regression risk is low. The interval excludes both
  existing file bytes and the copy destination. The principal side
  effect is that cache cleanup can occur before a request that later
  fails or returns zero bytes. In that case the cleanup concerns bytes
  beyond the sampled EOF, and `fuse_write_update_attr()` requires a
  positive byte count to grow the inode. [Size-update
  guard](/home/sasha/linux-cve/fs/fuse/file.c:1219)

### Phase 3 — Git history

- **3.1 Record:** Blame and the original diff trace the copy
  implementation to `88bc7d5097a1`, first present in v4.20. It had no
  old-EOF gap cleanup. `9b46418c40fe` later added invalidation limited
  to the copied pages. The omission dates to the original
  implementation. Direct runtime evidence here is from the v7.3
  development tree.
- **3.2 Record:** There is no `Fixes:` target. I inspected the body-
  referenced `34b5c4a6e4fb` and verified it is an ancestor of local
  `HEAD`. It addressed buffered write, setattr, and fallocate. Its diff
  left the copy path untouched.
- **3.3 Record:** Two relevant local fixes are `ac8661910ebe`, which
  guards invalidation after a zero-byte reply, and `0d503ae69249`, which
  corrects reply handling. Neither clears the gap after the old EOF.
  Upstream commit `9ea515bbfb8c` immediately follows the candidate and
  adds its regression test.
- **3.4 Record:** Miklos Szeredi is the listed FUSE core maintainer.
  Author-filtered history also identifies him as the author of the
  companion test and several local FUSE fixes. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:10758)
- **3.5 Record:** The fix stands alone. Upstream `d1c723c516dc` changed
  how FUSE invalidates the copied range and revised an adjacent comment.
  The candidate uses an existing helper on the gap *before* the copy.
  The local merge and object build succeeded without that upstream
  change.

### Phase 4 — Mailing lists and external evidence

- **4.1 Record:** `b4 dig` returned archive server errors and could not
  match the exact submission. Manual searches found the maintainer’s
  pull request listing the fix and selftest together. The exact patch’s
  revision history, reviewer comments, and objections remain unverified.
  [Maintainer’s pull request](https://lkml.rescloud.iu.edu/hypermail/lin
  ux/kernel/2611.2/17332.html)
- **4.2 Record:** `b4 dig -w` could not establish recipients for the
  exact patch. The original **bug report** went to Szeredi and copied
  `fuse-devel` and `linux-kernel`. The candidate carries the
  maintainer’s own sign-off. [Bug-report
  headers](https://lists.openwall.net/linux-kernel/2026/10/20/54)
- **4.3 Record:** One reporter, shaos, described three fresh QEMU boots
  with the failure. I separately retrieved the attached console log. It
  records **3,072 of 3,072 tail bytes nonzero**, successful `fsync`, and
  stale writeback received by the server. The reporter’s controls
  returned zeros. The reported kernel commit `fe2ec83746e5` is an
  ancestor of this checkout. [Report](https://lists.openwall.net/linux-
  kernel/2026/10/20/54) · [Console log](https://gist.githubusercontent.c
  om/shaos26/b7d8226d784c14ce316263de1779bd94/raw/59a9f0c87769dae27cff05
  ace7e808daa10ad2f5/console-output.txt)
- **4.4 Record:** Hungyu Lin posted a separate implementation for the
  same report, clearing the gap after a positive server reply. Szeredi’s
  committed implementation clears it before the request. The companion
  selftest explicitly checks that the server handled the copy and that
  the old EOF tail reads back as zero. [Lin’s proposal](https://lkml.iu.
  edu/hypermail/linux/kernel/2611.0/05719.html) · [Maintainer’s pull req
  uest](https://lkml.rescloud.iu.edu/hypermail/linux/kernel/2611.2/17332
  .html)
- **4.5 Record:** Lin copied stable on his proposal, establishing stable
  interest in the underlying defect. Direct stable-archive queries
  failed. I could not verify a reviewer nomination or objection specific
  to Szeredi’s implementation. [Posted proposal and trailers](https://lk
  ml.iu.edu/hypermail/linux/kernel/2611.0/05719.html)

### Phase 5 — Code semantics

- **5.1 Record:** `__fuse_copy_file_range()` is the sole modified
  function.
- **5.2 Record:** Its direct caller is `fuse_copy_file_range()`,
  registered as the regular FUSE file operation. The wrapper can fall
  back to splice on `-EOPNOTSUPP` or `-EXDEV`. [Wrapper and
  registration](/home/sasha/linux-cve/fs/fuse/file.c:3089)
- **5.3 Record:** The relevant callees are `fuse_writeback_range()`,
  `fuse_simple_request()`, the post-copy `truncate_inode_pages_range()`,
  and `fuse_write_update_attr()`. Local destination writeback starts at
  `pos_out` and runs to `LLONG_MAX`, so it also misses an earlier EOF
  page. The added helper reaches that page before the request.
  [Writeback implementation](/home/sasha/linux-cve/fs/fuse/file.c:2848)
  · [MM range helper](/home/sasha/linux-cve/mm/truncate.c:914)
- **5.4 Record:** The userspace path is `copy_file_range()` →
  `vfs_copy_file_range()` → the destination file operation →
  `fuse_copy_file_range()` → `__fuse_copy_file_range()`. An ordinary
  caller with appropriate access to regular files on an existing FUSE
  mount can reach it. VFS checks source readability, destination
  writability, and access to the ranges. [Syscall](/home/sasha/linux-
  cve/fs/read_write.c:1651) · [VFS dispatch](/home/sasha/linux-
  cve/fs/read_write.c:1555) · [File-mode checks](/home/sasha/linux-
  cve/fs/read_write.c:1787)
- **5.5 Record:** Local `fuse_perform_write()` already uses the same
  `[old_size, pos - 1]` interval for a buffered write beyond EOF.
  Extending setattr and fallocate also use `truncate_pagecache_range()`.
  [Buffered write](/home/sasha/linux-cve/fs/fuse/file.c:1374) ·
  [Setattr](/home/sasha/linux-cve/fs/fuse/dir.c:2301) ·
  [Fallocate](/home/sasha/linux-cve/fs/fuse/file.c:2932)

### Phase 6 — Checked-out tree

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The local function contains the affected ordering and
  copied-range invalidation. [Local implementation](/home/sasha/linux-
  cve/fs/fuse/file.c:2957)
- **6.2 Record:** A default-context `git apply --check` failed on the
  neighboring comment. The same diff with two context lines passed. A
  three-way file merge also succeeded, preserved all nine upstream
  additions exactly, and produced a patch that passed the default check
  against this checkout. The patched translation unit compiled to an
  x86-64 object. [Checked v7.3.6 patch](/tmp/fuse-backport-
  review.NHdSdqtf/backport.patch)
- **6.3 Record:** The path-limited EOF and copy history searches found
  the sibling fixes from Phase 3. Reading the current function confirmed
  that none supplies equivalent gap cleanup.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT**, filesystem-specific. The change affects
  regular-file copying in FUSE. The tree supports FUSE through
  `CONFIG_FUSE_FS`. [FUSE Kconfig](/home/sasha/linux-
  cve/fs/fuse/Kconfig:2)
- **7.2 Record:** The last 20 local `fs/fuse/` commits include November
  fixes to copy replies, short reads, and folio handling. The subsystem
  is active, while the affected copy path dates to 2018.

### Phase 8 — Impact and risk

- **8.1 Record:** The demonstrated population is users of cached, non-
  writeback FUSE files. The upstream test uses `FOPEN_KEEP_CACHE` and
  exercises a server-handled copy. [Bug
  report](https://lists.openwall.net/linux-kernel/2026/10/20/54)
- **8.2 Record:** The destination has a partial cached EOF page with
  modified bytes past EOF, and the successful copy begins on a later
  page. Ordinary file access on an existing mount suffices. The report
  demonstrates repeatability under those conditions. Deployment
  frequency is unknown.
- **8.3 Record:** **CRITICAL under the stated data-corruption rubric.**
  A normal read returned incorrect file contents, and the server
  received those contents on writeback. The evidence establishes a file-
  integrity failure within the reporter’s file. [Recorded readback and w
  riteback](https://gist.githubusercontent.com/shaos26/b7d8226d784c14ce3
  16263de1779bd94/raw/59a9f0c87769dae27cff05ace7e808daa10ad2f5/console-
  output.txt)
- **8.4 Record:** **High benefit for affected workloads, low backport
  risk.** The fix prevents confirmed incorrect file data using the same
  interval and helper that this tree already uses for buffered writes.
  The additional cache work is confined to copies starting beyond EOF.

### Phase 9 — Stable decision

**9.1 Record:** The case for inclusion rests on observed incorrect reads
and writeback, the matching local code, an existing helper, a dedicated
upstream selftest, and a verified local backport. The limitations are
the specific trigger, pre-request cache work on unsuccessful copies, and
the absence of an end-to-end run on patched v7.3.6. The original patch
review and deployment prevalence remain unverified.

**9.2 Record:** I applied the requested six criteria against the
checkout’s stable rules. [Local stable-kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Verified MM semantics and
operation ordering. The patched object built, and 64 focused checks
passed for the exact new guard and interval. Upstream has a dedicated
filesystem regression test. |
| Fixes a real user-visible bug | PASS | Reporter observed nonzero hole
contents on three boots. |
| Fixes an important issue | PASS | The console log confirms stale data
reached the server on writeback. |
| Small and contained | PASS | Nine additions in one existing function.
|
| No new features or APIs | PASS | Uses existing inode and page-cache
interfaces. |
| Applies to the local tree | PASS | Three-way merge preserved every
insertion. The context-refreshed patch passed `git apply --check` and
compiled. |

**9.3 Record:** No exception category is needed. This meets the ordinary
filesystem data-corruption criterion.

**9.4 Record:** Include the fix in the checked-out tree. The evidence
supports backporting the nine upstream lines with the local comment
context.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the Git commit object and matched the subject, author,
message, and complete trailer list to the supplied candidate. |
| 2 | Compared the supplied pre- and post-image blobs, inspected `git
show --numstat --patch`, and read the local copy, size-update, and MM
helper bodies. Confirmed both ranges and their ordering. |
| 3 | Ran bounded line blame, inspected the original copy implementation
and later invalidation diff, searched file and author history, and
checked release ancestry with `git merge-base --is-ancestor`. Confirmed
the v4.20 origin, local sibling fix, and companion test. |
| 4 | Ran `b4 dig -c`, retried the lookup, and ran `-a` and `-w`. All
returned archive errors. Searched lore and mirrors by subject, author,
and symptom. Read the original report, alternate proposal, and
maintainer pull request. The web fetch of the raw log failed, but direct
retrieval succeeded and confirmed its readback and writeback results. |
| 5 | Semcode was unavailable. Used scoped Git and source searches to
trace the syscall, VFS checks, FUSE operation, writeback, size
publication, MM zeroing, and sibling extension paths. |
| 6 | Checked `git describe`, `HEAD`, Makefile version, file history,
and worktree state. Tested default and reduced diff context, performed
an isolated three-way merge, compared its insertions with upstream,
checked the refreshed patch, and compiled the patched file with local
v7.3.6 headers. |
| 7 | Read `MAINTAINERS`, FUSE Kconfig, the filesystem build entry, and
the last 20 `fs/fuse/` commits. |
| 8 | Cross-checked the report against the local path and inspected the
companion test’s copy-offload and zero-readback assertions. Ran 64 guard
and interval checks with a stubbed MM helper. All passed. |
| 9 | Read the local stable rules and assessed all six criteria.
**Unverified:** end-to-end execution on patched v7.3.6. The host was
running a different kernel, had no `/dev/fuse`, and the checkout’s saved
configuration disabled FUSE. The object build and range checks are the
local test results. |

**YES**

 fs/fuse/file.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/fuse/file.c b/fs/fuse/file.c
index 0e8858ceafbf8..767adcf4f78f4 100644
--- a/fs/fuse/file.c
+++ b/fs/fuse/file.c
@@ -3004,6 +3004,7 @@ static ssize_t __fuse_copy_file_range(struct file *file_in, loff_t pos_in,
 	struct fuse_write_out outarg;
 	struct fuse_copy_file_range_out outarg_64;
 	u64 bytes_copied;
+	loff_t old_size;
 	ssize_t err;
 	/* mark unstable when write-back is not used, and file_out gets
 	 * extended */
@@ -3028,6 +3029,14 @@ static ssize_t __fuse_copy_file_range(struct file *file_in, loff_t pos_in,
 	if (err)
 		goto out;
 
+	/*
+	 * Copying to an offset past EOF extends the file over a hole.  Drop the
+	 * cache over the newly exposed range before the new size is published.
+	 */
+	old_size = i_size_read(inode_out);
+	if (pos_out > old_size)
+		truncate_pagecache_range(inode_out, old_size, pos_out - 1);
+
 	/*
 	 * Write out dirty pages in the destination file before sending the COPY
 	 * request to userspace.  After the request is completed, truncate off
-- 
2.53.0

