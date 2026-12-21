Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874652;
	b=4IQS9wdbzceYejmQuvdwwxdIsitV8xR7TNZxqWGseT028ss3OQTDw6nXDIt/gsFyjIrv
	 JQTzH09R6kccAD3fV0Bo1CKUY8xaoVZN8oyIF1AAFu+x33Rk13Bap07V9sxPSxu90huek
	 hQWUVmdO9LOgNAjzBJ6GDJgBYwDCQAqpIH1Y7JK/ycox7bzvDh19kPtEVoyusEWVhrhrB
	 nVMBkVyxcdkUpGWGiZ8Js1TE8Ubr/4iX2s2U9wMnerhBb4gKp1m4OzYGzPTqkWLkBEG3L
	 tHJQybT1+mga+HnNFZCGz8ULNp79YOgyqYw2nONtPYpmbwaR9MAMWMnYn/Qp8SJPHgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JM+R7nRVD5PzkbKpOLKOqkabB3RrOkvs9B8tcZ/6DZM=;
	b=tCAtJgSogoSsFtlDmOq72Xg3iuBIhfFklAUSrlFMoYzBi2DskLdV7fupfZlQM0MiqDBm
	 50rz0a5Y8lNrxQeqWFySrZnkNF8JxiCqFVfe0nvrk+gRTRk173WQAlaQNvnU8OCCs2iDX
	 SfuT8QssLQtsd9TRpjVq4XIiE/bzALeUbe1uGFtS8xg+CZCbP22wv0DnnKA+4s43TTjzG
	 TC9oLirjHJHrcugNZ7cnIyim1LGaoKxRI5gtnBy1k83BZAc3iofMpQn6++UPk2oEbyWoD
	 1FoiHxJFI6KeFumNu7e9cLGiFDQ5HyPk2XMbAaS32swShx9aTbrp1J1xyfy6GFO31RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4ae4c0S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66D1960B3749;
	Mon, 21 Dec 2026 17:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n4ae4c0S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41EDA1F000D9;
	Mon, 21 Dec 2026 17:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874652;
	bh=JM+R7nRVD5PzkbKpOLKOqkabB3RrOkvs9B8tcZ/6DZM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n4ae4c0S3h9OZfFOEtuXs5/quBJdFzGHKFqL0nEHnchgW6key7q5B8Ry/VoCWuI8/
	 RGgiFHzZDQCzRvPOFYBmsvydPux87k+HdDUNvomD2qQeKmz3RU1XLGQnHbUjilRirH
	 pWWfWNNTSF16mqgGPM6GOXyoDPbe2lv6p9ZNfodcUojlZWyahCN3sunhMfNdM2oL+9
	 8dyV09FC/YY1a1cNn75CNYTqRrqEnwn2cIazwxzyoHvigjuSXYrnkNmACoaGWXZXB5
	 Kdt6t2xs/FKn3IH7X/giHbIhTG4AKHZPhzR8DJJXuIeg4KMtDx0RwGiFBSPUVpLkiL
	 XaXuQFW3gGEJQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jan Kara <jack@suse.cz>,
	Sasha Levin <sashal@kernel.org>,
	jack@suse.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] udf: Fix incorrect error code in udf_current_aext()
Date: Mon, 21 Dec 2026 12:01:41 -0500
Message-ID: <20261221171316.1184659-786-sashal@kernel.org>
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

From: Jan Kara <jack@suse.cz>

[ Upstream commit e5801273f93eb7513850b1c38ea14d69f2de1592 ]

There are two places in udf_current_aext() that return -1 instead of
proper error code. Fix them.

Signed-off-by: Jan Kara <jack@suse.cz>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e5801273f93eb` to the checked-out v7.3.6 tree.** Both
affected checks are present. A UDF file shrink can return `EPERM` to an
authorized caller when the kernel encounters corrupt extent metadata.
The two-line fix reports `EUCLEAN`, applies cleanly, and passed a
focused before-and-after test. [Local extent reader](/home/sasha/linux-
cve/fs/udf/inode.c:2292) · [Upstream commit](https://linux.googlesource.
com/linux/kernel/git/torvalds/linux/%2B/e5801273f93eb7513850b1c38ea14d69
f2de1592)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `udf`, action `Fix`. The stated intent is to
correct two error returns in `udf_current_aext()`. |
| 1.2 Tags | The complete trailer list is `Signed-off-by: Jan Kara
<jack@suse.cz>`. Jan Kara is also the author and committer. |
| 1.3 Body | The author identifies two bare `-1` returns. The message
gives no affected version, user report, trace, or test result. The
specific failure conditions come from the diff. |
| 1.4 Hidden fix | The subject explicitly identifies an errno bug. The
caller analysis establishes its user-visible consequence. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `fs/udf/inode.c`, two lines added and two
removed, all in `udf_current_aext()`. |
| 2.2 Code flow | The first replacement handles a descriptor header size
plus on-disk length that cannot fit in `int alen`. The second handles a
representable total larger than the containing buffer. Each branch
changes `return -1` to `return -EFSCORRUPTED`. |
| 2.3 Mechanism | Both checks already stop parsing. The defect is the
failure classification. `EPERM` is errno 1, and `EFSCORRUPTED` aliases
`EUCLEAN`. [Errno definitions](/home/sasha/linux-cve/include/uapi/asm-
generic/errno.h:101) |
| 2.4 Quality | The replacement matches the invalid-partition-reference
error in the same function. The diff changes only the two return
expressions. A compiled test exercised both branches, EOF, and a valid
descriptor. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `264db9d666ad9` introduced the overflow guard and its `-1`
return, first released in v6.12. `3bd5e45c2ce30` introduced the buffer-
size guard and its `-1` return, first released in v6.18. Both are
ancestors of local `HEAD`. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. Blame
identified both originating commits. Their sanitizer reports concern the
earlier bounds defects. The candidate corrects the errno returned by the
guards those commits added. |
| 3.3 File history | `ee703a7068f95` established the
success/EOF/negative-errno contract. `b405c1e58b739` updated
`udf_next_aext()` to handle errors. `120ec50984b86` added a corruption
return for an invalid partition reference. All three behaviors are
present locally. |
| 3.4 Author | `MAINTAINERS` lists Jan Kara as UDF maintainer. His local
subsystem history includes inode writeout and inline-file data-loss
fixes. His immediately preceding upstream commit, `a3b98efdb320e`,
changed free-space preallocation in `balloc.c`. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:27987) |
| 3.5 Prerequisites | The local reader, return contract, and errno
definition are sufficient. The candidate applies independently of the
neighboring allocator changes. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 Original submission | `b4 dig -c e5801273f93eb` returned Lore
server errors, including on retry. `b4 dig -a` also failed. Direct Lore
and fallback web searches did not establish a candidate-specific
submission, revision history, objection, or review outcome. |
| 4.2 Reviewers | `b4 dig -w` encountered the same error. Original
recipients and independent reviewers are unverified. |
| 4.3 Bug report | The candidate has no `Link:` or `Reported-by:`
trailer. I found no report establishing how many users encountered this
errno. |
| 4.4 Series | I verified the neighboring four-patch UDF free-space-
table series. Its cover letter enumerates four different patches. Its
tests and review apply to those patches. The errno correction stands on
its own in the local code. [Mailing-list thread](https://lore.landau.one
/lkml/81233decd91f4a48bf4d74e3d15b547c7711e39f.1793349907.git.matthias.g
oergens%40gmail.com/T/) |
| 4.5 Stable discussion | The direct stable archive query was
inaccessible. Fallback searches did not establish a nomination,
objection, or exclusion rationale specific to this fix. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Changed function | `udf_current_aext()` is the sole modified
function. |
| 5.2 Direct callers | `udf_next_aext()` walks extent chains,
`udf_setup_indirect_aext()` reads the last extent when making room for
an indirect descriptor, and `udf_truncate_extents()` walks extents
during truncation. All three recognize a negative return. |
| 5.3 Callees | The changed checks use `le32_to_cpu()` and
`check_add_overflow()`. They run before `udf_get_fileshortad()` or
`udf_get_filelongad()` interprets the descriptor. |
| 5.4 Userspace reachability | On a file shrink, `ftruncate()` reaches
`notify_change()`, `udf_setattr()`, `udf_setsize()`, and
`udf_truncate_extents()`. A negative extent-reader result propagates
back. On this path, `udf_setsize()` can already have updated the in-
memory file size before the extent walk reports failure. That makes a
permission-denied diagnosis particularly misleading. [Size
update](/home/sasha/linux-cve/fs/udf/inode.c:1325) · [Error
propagation](/home/sasha/linux-cve/fs/udf/truncate.c:277) |
| 5.5 Similar cases | `udf_current_aext()` already returns
`-EFSCORRUPTED` for an invalid partition reference, as does
`udf_next_aext()` for excessive indirection. Some higher-level callers
translate errors. For example, the read-write mount check translates a
damaged free-space table to `-EACCES`. [Mount
handling](/home/sasha/linux-cve/fs/udf/super.c:1236) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138e`. The Makefile agrees. Both bare returns are present at
lines 2319 and 2322. [Local guards](/home/sasha/linux-
cve/fs/udf/inode.c:2317) |
| 6.2 Application | `git apply --check --verbose` succeeded with a
14-line offset. Applying the actual diff to a temporary copy of the
local file also succeeded without edits. |
| 6.3 Equivalent fixes | The path-limited history and current source
show related validation fixes. Both affected branches still return `-1`
at `HEAD`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT**, filesystem-specific. The helper
interprets allocation descriptors for the UDF filesystem. |
| 7.2 Activity | The last 20 local `fs/udf/` commits include recent
free-space validation, preallocation, block-mapping, and inode fixes.
Blame dates the two affected returns independently of that recent
activity. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users of kernels built with `CONFIG_UDF_FS` that
encounter the affected metadata. The workspace’s current `.config`
disables UDF. |
| 8.2 Trigger | UDF must traverse a buffer-backed allocation extent
descriptor whose length fails either check. An ordinary caller with a
writable regular-file descriptor can reach the shrink path on an already
mounted filesystem. Trigger frequency in deployed systems is unverified.
|
| 8.3 Severity | **MEDIUM** for error reporting. A local caller can
receive a permission error for filesystem damage. There is also a
concrete protocol consequence on a UDF export. For an NFSv3 `SETATTR`
size change, NFSD maps `-EPERM` to `NFSERR_PERM` and `-EUCLEAN` to
`NFSERR_IO`. [NFSD mappings](/home/sasha/linux-cve/fs/nfsd/vfs.c:73) ·
[NFSv3 SETATTR](/home/sasha/linux-cve/fs/nfsd/nfs3proc.c:162) |
| 8.4 Trade-off | The benefit is accurate reporting of damaged media to
local and remote callers. Regression risk is very low. Both malformed
cases already fail at the same point, and the only intended observable
change is which error reaches callers that preserve or translate it. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a verified user-visible
errno defect, a distinct NFS status, a matching corruption convention in
the same helper, clean application, and passing branch tests. The
limiting factor is severity. The existing guards already protect the
parser, so the candidate earns no credit for preventing the earlier
sanitizer failures. Field incidence, independent review, and end-to-end
runtime behavior remain unverified.

**9.2 Record:** I applied the six requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Both malformed cases returned
the expected corruption errno in the patched helper. EOF and success
controls passed. |
| Real user-affecting bug | PASS | The incorrect errno propagates
through a regular-file size change. |
| Important issue | PASS | Moderate-severity correctness issue. The
error misidentifies damaged metadata as an authorization failure,
including in an NFS response. |
| Small and contained | PASS | Two return expressions in one function. |
| No new feature or API | PASS | Uses the existing UDF error contract
and errno. |
| Applies to this tree | PASS | The upstream hunk applied to v7.3.6
without adjustment. |

**9.3 Record:** No exception category applies. This is a filesystem
correctness fix.

**9.4 Record:** The verified difference in what local and remote callers
learn about a failed operation justifies the two-line backport to
v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in `origin/master`, inspected `git show`, and
cross-checked the upstream record. The SHA, author, message, and sole
trailer match. [Mainline record](https://linux.googlesource.com/linux/ke
rnel/git/torvalds/linux/%2B/e5801273f93eb7513850b1c38ea14d69f2de1592) |
| 2 | Compared the supplied blob IDs, upstream patch, and `--numstat`.
Confirmed one file and two substitutions. Compiled the local helper and
descriptor parsers against checkout headers with logging disabled. In
order—overflow, oversized descriptor, EOF, valid descriptor—the local
results were `-1, -1, 0, 1` and the patched results were `-117, -117, 0,
1`. The first harness compile omitted the kernel’s anonymous-struct
compiler option. Rebuilding with the configured option passed. |
| 3 | Ran line-limited blame, inspected the originating commits, checked
release-tag and `HEAD` ancestry with `merge-base --is-ancestor`, and
reviewed path-limited file, author, and function histories. These
established the introduction releases, existing contract, and maintainer
role. |
| 4 | Ran the exact, revision, and recipient `b4 dig` lookups. Tried
direct Lore queries and fallback searches, then read the adjacent series
thread. Candidate-specific recipients, revisions, reviews, field
reports, and stable discussion remain unverified. |
| 5 | Semcode was unavailable. Used `git grep` and source inspection to
enumerate direct callers and trace return values through UDF, VFS, and
NFSD. Checked the size update, the errno aliases, and the mount path’s
error translation. |
| 6 | Checked `git describe HEAD`, the Makefile, the local source, and
path-limited history. Ran the apply check and applied the patch to a
temporary copy. The tracked UDF source remained clean. |
| 7 | Read the UDF maintainer entry and Kconfig, and reviewed the last
20 local UDF commits. |
| 8 | Checked the writable-file and security checks in `do_ftruncate()`,
UDF’s export operations, and NFSD’s `SETATTR` and errno mappings.
Syscall and NFS consequences are source-verified. The runtime test
covered the helper only. |
| 9 | Compared the evidence with the local stable rules. No mounted-
filesystem test or NFS request was run, and the decision does not rely
on an inferred crash, security impact, or field report. |

**YES**

 fs/udf/inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/udf/inode.c b/fs/udf/inode.c
index f852e99946131..33abca9d2dbf8 100644
--- a/fs/udf/inode.c
+++ b/fs/udf/inode.c
@@ -2315,10 +2315,10 @@ int udf_current_aext(struct inode *inode, struct extent_position *epos,
 		ptr = epos->bh->b_data + epos->offset;
 		if (check_add_overflow(sizeof(struct allocExtDesc),
 				le32_to_cpu(header->lengthAllocDescs), &alen))
-			return -1;
+			return -EFSCORRUPTED;
 
 		if (alen > epos->bh->b_size)
-			return -1;
+			return -EFSCORRUPTED;
 	}
 
 	switch (iinfo->i_alloc_type) {
-- 
2.53.0

