Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873653;
	b=V9hc/SI2kCZpUdTcRlaJTrJXiRs/Qj76v8pYw419IcIFozafOvCcszxGmeBYSQ2AWxwp
	 JjujW5D6cs9JNwzPPMC7jq8npy5z/DjFh1i0umnZxIyzNQfTBqa0dHjy+Kd8VvK2n8+2c
	 ChNd7WZkW6ZaM8B3vmo4dTtSEDEPbRaAirrRwkiBCf/yVBtDY3aLHe+hJId1TTDpsE/kZ
	 +UA1m6somoBFmBTMf35k846VroRRtc4Nb1BL9uhz+oB7iwPetdJ2dsVSCMKa4MKUYGNuK
	 3S73AZU2PBCME2yaVtMG72Wr7PuYYQ8EPzx418qz9hIsQxrqBecZ1M89BfpvWVYhnWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873653;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=KC5P2z3lxUcMkDMkRfzQ52VMOenUZSq/in2ZDMKFxgM=;
	b=JupT2Ju+ge4gHChlocHo3TA4UDTHxrKMAofSmjj3Yzej1kTs07jT8imooBz1VGu8J/6e
	 7VEv9gA52FHOCgJZYFRjdz8PzYBe/5m34ZdMVdRKA2NHxzCSaoRQtR+fWLLzZooDpc4GQ
	 qKcYbCvWwBcWNN5jcj6Dqxa3vJUy/pEU5JSqu9Xf0c3GC9JoFgcQFBHJaFACDDS5u4kOb
	 3iixAaojSUMTZOmOWVtHgZEKCryJV0CKXLvl83Kh/30w0BxoItqQL4ZqpJkaMuhDucNW6
	 XzauWLrELSZ7v4jXS/rTDMw0mH65VF/msOH6xLNQNbGGWCQip+B0nrrSgFwJ7sdc1jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YacW1NMI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D55F609DFBA;
	Mon, 21 Dec 2026 17:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YacW1NMI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484B41F000D9;
	Mon, 21 Dec 2026 17:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873653;
	bh=KC5P2z3lxUcMkDMkRfzQ52VMOenUZSq/in2ZDMKFxgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YacW1NMIL4ARbs90yWXO/owTgfxxAWEgCjEXPtZ1kzMgbvYnr/VCUlMzAbCdvJhPA
	 Fk9EXxsZT9aLu0e4shpD4ApkwYlK0RnoQDbhAql+GUB/x3CWBoGOjJuHH9LOzzdNuU
	 3uprlLtEGMAUzV+5WdAAkvb45ONffVPEjM6w4g6SYNtHeip8Qm6tzGYYM8S3mPgo7o
	 vlTa6UNtmRkUz/idHYVSnA0RncMnIJKT17p+ANYE3SzO3jnSSvUULQ1zElvbi7f17x
	 kTvydyZ1n+BgvOK7WjA5izW/vTEUItq/cFRb4UMHEHvI+424KWmNKpgwM03mxQu6i9
	 BbM/eM+Cq2Fkg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yingchao Deng <dengyingchao@kylinsec.com.cn>,
	Jan Kara <jack@suse.cz>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fs: fix misleading comments in read_write.c
Date: Mon, 21 Dec 2026 11:52:43 -0500
Message-ID: <20261221171316.1184659-248-sashal@kernel.org>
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

From: Yingchao Deng <dengyingchao@kylinsec.com.cn>

[ Upstream commit 6ffe91a84f4434edea8373ce95e3f93cbc3ffa50 ]

generic_write_checks() returns the number of bytes that may be written
(possibly truncated by generic_write_check_limits()), not zero.  The
comment was likely copied from generic_copy_file_checks(), which is the
analogous function for copy_file_range() and does return 0 on success.

Also, no_seek_end_llseek() and no_seek_end_llseek_size() are helpers for
files that do not support SEEK_END (they only handle SEEK_SET and
SEEK_CUR), not for "fixed-sized devices"; that description was copied
from fixed_size_llseek().

Signed-off-by: Yingchao Deng <dengyingchao@kylinsec.com.cn>
Link: https://patch.msgid.link/918177B3298981ED+20260914075337.1739-1-dengyingchao@kylinsec.com.cn
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6ffe91a84f44` to the checked-out v7.3.6 tree under the
documentation-fix exception.** All three comments give misleading
guidance about helpers present in this tree. The patch applies cleanly,
the corrected descriptions match the implementations, and the C source
is identical after comments are stripped. The benefit is accurate
guidance for filesystem and driver developers. No runtime failure was
reported or found.

## Phase 1 — Commit message

- **1.1 Record:** The subsystem is `fs`, the verb is `fix`, and the
  stated purpose is to correct misleading comments in `fs/read_write.c`.
- **1.2 Record:** The complete trailers are `Signed-off-by: Yingchao
  Deng <dengyingchao@kylinsec.com.cn>`, `Link:` to the original
  submission, `Reviewed-by: Jan Kara <jack@suse.cz>`, and `Signed-off-
  by: Christian Brauner (Amutable) <brauner@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailers.
  [Original submission](https://patch.msgid.link/918177B3298981ED+202609
  14075337.1739-1-dengyingchao@kylinsec.com.cn)
- **1.3 Record:** The author identifies an incorrect zero-on-success
  description for `generic_write_checks()` and an incorrect fixed-size-
  device description for two seek helpers. The message gives no affected
  version, crash, reproducer, or user-visible symptom. Its suggested
  origin for the write comment is contradicted by history: the wording
  predates `generic_copy_file_checks()`.
- **1.4 Record:** This is an explicit documentation fix. Every changed
  line is inside a comment.

## Phase 2 — Diff analysis

- **2.1 Record:** One file, `fs/read_write.c`, with four lines added and
  four removed across three comments. No function body, declaration, or
  caller changes.
- **2.2 Record:** The three changes describe the following local
  behavior.

  | Helper | Previous description | Verified behavior documented by the
  patch |
  |---|---|---|
  | `no_seek_end_llseek()` | For fixed-sized devices | Accepts
  `SEEK_SET` and `SEEK_CUR`, uses `OFFSET_MAX` as the maximum offset,
  and returns `-EINVAL` for `SEEK_END`. |
  | `no_seek_end_llseek_size()` | For fixed-sized devices | Accepts the
  same two seek modes and uses the caller-supplied maximum offset. It
  also rejects `SEEK_END`. |
  | `generic_write_checks()` | Returns zero when a write is allowed |
  Propagates a negative error or returns the allowed byte count after
  truncating the iterator. A zero-length request can still return zero.
  |

- **2.3 Record:** The defect is inaccurate documentation of return
  values and supported operations. In particular, a positive result from
  `generic_write_checks()` is the normal signal to proceed with a
  nonempty write. [Generic write caller](/home/sasha/linux-
  cve/mm/filemap.c:4515)
- **2.4 Record:** The changes are surgical and independently checkable.
  On a patched copy of the local file, both seek descriptions rendered
  with `kernel-doc -Werror`, and GCC produced byte-identical comment-
  stripped source before and after.

## Phase 3 — Git history

- **3.1 Record:** Blame traces both seek descriptions to `b25472f9b961`,
  which introduced the helpers in v4.5. The write mismatch began with
  `3309dd04cbcd`, first in v4.1, which changed the successful return
  from zero to the iterator count and retained the old comment. Blame on
  the current lines points to `f6f7a25a6508`, a later helper extraction
  that preserved the mismatch. Both originating commits are ancestors of
  local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. Inspection of
  `3309dd04cbcd` directly establishes the write mismatch. `96e6e8f4a68d`
  introduced `generic_copy_file_checks()` in 2019, years after the write
  comment was stale.
- **3.3 Record:** Recent local file history includes `0cb46288f23b`,
  which changes zero-length handling in `generic_copy_file_checks()`.
  Comparing the candidate’s parent with local `HEAD` shows that this
  separate copy check accounts for the entire difference in the file.
- **3.4 Record:** The path-limited author search found this patch alone
  in `fs/` history through the candidate and no matching commit through
  local `HEAD`. The VFS maintainer entry lists Christian Brauner as a
  maintainer and Jan Kara as a reviewer.
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:10061)
- **3.5 Record:** The candidate names no prerequisite. The target helper
  bodies and all three old descriptions are present locally, and the
  patch applies independently.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID. It
  found one revision, v1. The three-message thread contains the
  submission, Kara’s review, and Brauner’s VFS maintainer reply. Neither
  reply raises an objection, requests a change, or nominates the patch
  for stable. [Original thread](https://lore.kernel.org/linux-fsdevel/91
  8177B3298981ED+20260914075337.1739-1-dengyingchao@kylinsec.com.cn/)
- **4.2 Record:** `b4 dig -w` identified Yingchao Deng, Alexander Viro,
  Christian Brauner, Jan Kara, `linux-fsdevel`, `linux-kernel`, and
  `qinyungao@kylinsec.com.cn` as original participants or recipients.
  Kara explicitly supplied the review trailer. [Review
  reply](https://lore.kernel.org/linux-fsdevel/nqzii2t5rbrj4bfpng63vdo3n
  pajak5wprv2xrscqlibicsszt@l3ycwknmopxd/)
- **4.3 Record:** The commit link leads to the patch submission. A
  separate lore search using the helper names and “misleading” found the
  same three messages. There is no incident report or affected-user
  count in that evidence.
- **4.4 Record:** Brauner’s reply identifies the patch as `1/1`. The
  revision and author searches found no companion patch. [Maintainer
  reply](https://lore.kernel.org/linux-fsdevel/20260917-lotsen-summt-
  hypnose-e6ffbabe7547@brauner/)
- **4.5 Record:** Stable-archive searches by exact subject and by the
  two helper names returned “No results found.” No stable-specific
  rationale was found in those searches.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** The documented symbols are `generic_write_checks()`,
  `no_seek_end_llseek()`, and `no_seek_end_llseek_size()`. All three are
  exported. [Seek implementations](/home/sasha/linux-
  cve/fs/read_write.c:283) · [Write implementation](/home/sasha/linux-
  cve/fs/read_write.c:1769)
- **5.2 Record:** Direct write-check callers occur in generic filemap
  and shmem writes and in Btrfs, Ceph, exFAT, ext2, ext4, F2FS, FUSE,
  GFS2, netfs, NFS, NTFS, NTFS3, OCFS2, SMB, UDF, and XFS. The unsized
  seek helper is used by x86 CPUID and MSR, USB core, wlcore, vmur, and
  sisusbvga. The sized helper is called by SPARC `mdesc_llseek()`,
  NetWinder `flash_llseek()`, and UHCI `uhci_debug_lseek()`.
- **5.3 Record:** Both seek helpers dispatch their accepted modes to
  `generic_file_llseek_size()`. The write helper calls
  `generic_write_checks_count()`, propagates errors, calls
  `iov_iter_truncate()`, and returns `iov_iter_count()`. The limit
  checks can reduce the count to fit a file-size limit. [Write limit
  checks](/home/sasha/linux-cve/fs/read_write.c:1712)
- **5.4 Record:** A userspace `write()` on a writable tmpfs file reaches
  `ksys_write()` → `vfs_write()` → `new_sync_write()` →
  `shmem_file_write_iter()` → `generic_write_checks()`. The tmpfs caller
  proceeds only on a positive result. A userspace `lseek()` reaches
  `ksys_lseek()` → `vfs_llseek()` → the file’s `.llseek` operation, with
  x86 CPUID providing a direct example. These paths establish the
  documented behavior. [Write dispatch](/home/sasha/linux-
  cve/fs/read_write.c:667) · [tmpfs caller](/home/sasha/linux-
  cve/mm/shmem.c:3469) · [Seek dispatch](/home/sasha/linux-
  cve/fs/read_write.c:387) · [CPUID callback](/home/sasha/linux-
  cve/arch/x86/kernel/cpuid.c:121)
- **5.5 Record:** Both nearby comparisons support the correction.
  `fixed_size_llseek()` accepts `SEEK_END` and supplies `size` as the
  end position. `generic_copy_file_checks()` writes the allowed copy
  length through an output parameter and returns zero on success.
  [Fixed-size seek helper](/home/sasha/linux-cve/fs/read_write.c:264) ·
  [Copy helper](/home/sasha/linux-cve/fs/read_write.c:1482)

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. All three misleading descriptions
  are present at local lines 277, 296, and 1766. [Local
  source](/home/sasha/linux-cve/fs/read_write.c:277)
- **6.2 Record:** `git apply --check --index --verbose` passed. The
  third hunk applied at a two-line offset caused by the separate copy-
  check change. No edit or prerequisite is needed.
- **6.3 Record:** Direct source inspection and path-limited history
  found no equivalent correction in this checkout. The candidate is not
  an ancestor of `HEAD`.

## Phase 7 — Subsystem context

- **7.1 Record:** **CORE** — the file belongs to VFS and filesystem
  infrastructure. The comments document exported helpers with filesystem
  and driver callers. [VFS ownership](/home/sasha/linux-
  cve/MAINTAINERS:10061)
- **7.2 Record:** The local `fs/` history is active. Its latest 20
  entries include November 23 changes to splice, name lookup, xattrs,
  and several filesystems. The blame and origin checks establish the age
  of these particular comments independently.

## Phase 8 — Impact and risk

- **8.1 Record:** The direct beneficiaries are developers maintaining
  filesystem writes and driver seek operations against v7.3.6.
- **8.2 Record:** The documentation issue arises when someone consults
  the comments to interpret a write result or choose a seek helper.
  Ordinary userspace operations reach the functions. Reading an
  inaccurate comment has no syscall trigger, timing condition, or
  privilege requirement.
- **8.3 Record:** **LOW** severity. The verified failure is incorrect
  developer guidance. The patch, thread, and inspected callers establish
  no crash, corruption, security issue, or failed I/O attributable to
  these comments.
- **8.4 Record:** The benefit is modest and concrete: the comments now
  explain how to interpret a positive write result and which seek modes
  the helpers support. Regression risk is negligible given the clean
  application, successful documentation rendering, and identical
  comment-stripped source.

## Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the demonstrable contract
  mismatch, independent VFS review, and clean standalone application.
  The limitation is the absence of a demonstrated runtime failure.
  Whether anyone wrote incorrect code because of the comments is
  unverified and carries no weight here.
- **9.2 Record:** The six requested criteria evaluate as follows.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Checked all three descriptions
  against their bodies and callers, rendered the seek documentation, and
  compared comment-stripped source. |
  | Fixes a real bug affecting users | PASS for documentation users |
  The write comment gives the wrong success convention to helper
  callers. The seek summaries omit the defining restriction. |
  | Fixes an important operational issue | FAIL | Documentation severity
  is low. No runtime failure was established. |
  | Small and contained | PASS | One file, three comments, `+4/−4`. |
  | No new feature or API | PASS | The complete patch changes only
  comment text. |
  | Applies to the local tree | PASS | Checked against the v7.3.6 index
  and applied to a temporary copy. |

- **9.3 Record:** The documentation-fix exception in the supplied review
  criteria applies. The local stable rules exclude trivial edits without
  user benefit. Correcting the meaning of a helper’s return value
  provides a specific benefit beyond spelling or style. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)
- **9.4 Record:** The documentation exception, verified accuracy, and
  clean application support inclusion in this checkout.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `HEAD`, Makefile, and `git describe`.
The matching project directory had no memory subdirectory or index.
Path-limited subject searches located the candidate on `origin/master`,
and `git show` confirmed the message and all four trailers. |
| 2 | Read the complete patch, numstat, three local helper bodies, and
adjacent limit and copy checks. `git show --check` passed. The candidate
has three comment edits and no executable changes. |
| 3 | Ran line-limited blame, path-limited history and author searches,
inspected the originating and intervening diffs, and checked ancestry
against `HEAD` and adjacent release tags. These distinguish the v4.1
return-contract change from the later movement of the comment and date
the seek descriptions to v4.5. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes and
read all three messages. Direct web opens failed and direct HTTP GETs
returned 403. The `b4` retrieval and public-inbox mail searches
succeeded. Separate subject, author, helper-name, and stable-list
queries produced the results recorded above. |
| 5 | Semcode was unavailable. Used `rg`, `git grep -p`, file-operation
tables, and source reads to identify callers, callees, syscall dispatch,
and sibling helper behavior. |
| 6 | Compared the candidate parent’s file with `HEAD`, checked
ancestry, searched local history for an equivalent fix, and dry-ran the
patch against the index. Applied it to a temporary copy and verified the
tracked file remained clean. |
| 7 | Read the VFS `MAINTAINERS` entry and the latest 20 path-limited
`fs/` history entries. |
| 8 | Ran `kernel-doc -Werror` on both patched seek comments. Compared
GCC comment-stripped output for the local file before and after
application: all 34,785 bytes matched. No runtime test was performed. |
| 9 | Read the checked-out stable rules and weighed the supplied
documentation exception against the verified scope and impact.
Downstream misuse and the number of affected developers remain
unverified. |

**YES**

 fs/read_write.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index 97a11b67f6252..de8b8fafd61a5 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -274,7 +274,7 @@ loff_t fixed_size_llseek(struct file *file, loff_t offset, int whence, loff_t si
 EXPORT_SYMBOL(fixed_size_llseek);
 
 /**
- * no_seek_end_llseek - llseek implementation for fixed-sized devices
+ * no_seek_end_llseek - llseek implementation for files without SEEK_END
  * @file:	file structure to seek on
  * @offset:	file offset to seek to
  * @whence:	type of seek
@@ -293,7 +293,7 @@ loff_t no_seek_end_llseek(struct file *file, loff_t offset, int whence)
 EXPORT_SYMBOL(no_seek_end_llseek);
 
 /**
- * no_seek_end_llseek_size - llseek implementation for fixed-sized devices
+ * no_seek_end_llseek_size - llseek implementation for files without SEEK_END
  * @file:	file structure to seek on
  * @offset:	file offset to seek to
  * @whence:	type of seek
@@ -1765,8 +1765,8 @@ EXPORT_SYMBOL(generic_write_checks_count);
  * Performs necessary checks before doing a write
  *
  * Can adjust writing position or amount of bytes to write.
- * Returns appropriate error code that caller should return or
- * zero in case that write should be allowed.
+ * Returns the number of bytes that may be written on success (which
+ * may be less than requested if truncated), or a negative error code.
  */
 ssize_t generic_write_checks(struct kiocb *iocb, struct iov_iter *from)
 {
-- 
2.53.0

