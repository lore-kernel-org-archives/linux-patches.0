Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874792;
	b=SrJNEGG6A1qFCPBqhr4eBPRRY+ql3kamfw410XFGCPt1PTGpjQhRJTiBDwy4ARaM76Vo
	 FcQVkqh8clX7Tjm5guflLsBjE/S03pVG2K74hYcK8K03Drd9eyoGLf8CPU7Avy67DhP6I
	 WKUS9c7bHYl70bNd9i/mFurZyTaAX9Xlp5ZiGHXJBgeaggrE4yR/8EYWFrKmfhyZAkSct
	 +BCg7QsguiUaY4LQMQmLIoQd6JKGW7ghbyxR1/aQAPg8jHSmf4Tl9q7RzLnuwnKSZIA3C
	 dofXYPR1sms8VZVHDRJf/bnLFMz+cEDQ4ZyocP03o6ymvgoNz58fNTBUej9FFmAiZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874792;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+T/JyI6YEcnd33sYIlRbqQX6Kv6pNwmlswHVu6HEUgg=;
	b=rAfrAYasnfP5bjum6yFsotsXZTLya9+sgL7A5kAhEAd0hZwfHZElInkIlX1qH5J3rS9G
	 WKtyhjymMcZcgJi9+/eDFq6wQqHOU1ikKaUthVIn97IxtI2fbQ6CI+wGVgKYwr0ph+KBh
	 87r6O0x6CO2duy2Bqx+7+9s00cly3MScFK1EAoe5y7czjiF2OjLLJXNz3WktENj5IMax1
	 322jIMpczoFQpOqfu9IXkZVXxMo5jZBp/YxmeJxDYnWHuFRA9WUtmXJvN1tM6xM3BQ0nG
	 +6qGfapWtNyLj0iGcsoigO2iQWuRTDlFu4zVPeJoirkV2b52+uqEijP5LgST6TnHYbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4Yd63hR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3213160BAC2B;
	Mon, 21 Dec 2026 17:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4Yd63hR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 467731F000DB;
	Mon, 21 Dec 2026 17:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874792;
	bh=+T/JyI6YEcnd33sYIlRbqQX6Kv6pNwmlswHVu6HEUgg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E4Yd63hR1KPFYLD+JJu5iv0hMQNEzzzwzB+oONxXvVJtPZ8n12odI0Hmnmyayy+RG
	 5ltdRettC/MBDkXzFntuMvXbf6PpaZRC5MMWwGJxoUHYTWXpxqKlWqqiGH1JJkrc7y
	 +Y92l7W9dQrBt9CjLJwAaPi4PvZZ//m8J0fSPQof048/v7SPJO2Svn41ApC5LtlLqV
	 /0O2BrTIHd6soqrbVnsN/o0YaUUumpnAVFYd7eIj2qKplMOziGpIcLQrZcyEHtLwKT
	 UoXbnHLkFE4iOANCaZlbJMW+dVdNQD3NH3TSyua8bq17X1f/i5QpoUu2PxdKcMapNA
	 18a54aRaYXVDg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Davy Felipe <davyfelipe34@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] hfs: return -EPERM for unsupported setattr changes
Date: Mon, 21 Dec 2026 12:02:58 -0500
Message-ID: <20261221171316.1184659-863-sashal@kernel.org>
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

From: Davy Felipe <davyfelipe34@gmail.com>

[ Upstream commit 21668258995bdc99b48f372c2d7d52539c2f2567 ]

hfs_inode_setattr() rejects unsupported UID, GID and mode changes,
but returns the value stored in error when the filesystem is not
mounted with the quiet option.

At this point error is zero, as execution has already passed a
successful setattr_prepare() call. As a result, unsupported attribute
changes are incorrectly reported to userspace as successful even
though the inode remains unchanged.

Return -EPERM for these operations while preserving the existing
behavior for quiet mounts.

A chown test on an HFS image reproduces the problem. Without the fix,
chown 1234:1234 returns success while ownership remains 0:0. With the
fix, the same operation fails with EPERM and ownership remains
unchanged.

Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
Reviewed-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Link: https://lore.kernel.org/r/20260916224016.266800-1-davyfelipe34@gmail.com
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `21668258995b` to the checked-out `v7.3.6` tree.** On a
default HFS mount, `chown` can report success even though ownership
stays unchanged. The patch makes the existing rejection return `EPERM`,
preserves the behavior requested by `quiet`, and applies cleanly. [Local
HFS rejection path](/home/sasha/linux-cve/fs/hfs/inode.c:653) ·
[Author’s test report](https://lore.kernel.org/r/20260916224016.266800-
1-davyfelipe34@gmail.com)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `hfs`, action `return`. The stated intent is
  to report unsupported attribute changes as `-EPERM`.
- **1.2 Record:** The trailers, in order, are `Signed-off-by: Davy
  Felipe <davyfelipe34@gmail.com>`, `Reviewed-by: Viacheslav Dubeyko
  <slava@dubeyko.com>`, `Signed-off-by: Viacheslav Dubeyko
  <slava@dubeyko.com>`, the `Link` below, and the same Dubeyko sign-off
  a second time. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, or stable `Cc` trailer. [Commit’s Link trailer](https://lo
  re.kernel.org/r/20260916224016.266800-1-davyfelipe34@gmail.com)
- **1.3 Record:** The author tested `chown 1234:1234` on an HFS image.
  Ownership stayed `0:0` in both runs. The command reported success
  before the fix and `EPERM` afterward. The message identifies the zero
  left by successful `setattr_prepare()` as the cause. It names no
  affected kernel version. [Original
  submission](https://lists.openwall.net/linux-kernel/2026/09/16/3110)
- **1.4 Record:** This is an explicit correctness fix. The commit
  describes an observable discrepancy between the syscall result and the
  inode ownership.

### Phase 2 — Diff

- **2.1 Record:** One file, `fs/hfs/inode.c`, one hunk, one insertion
  and one deletion in `hfs_inode_setattr()`.
- **2.2 Record:** Before the change, a failed `setattr_prepare()`
  returned immediately. Reaching the HFS-specific rejection therefore
  guaranteed `error == 0`, so both arms of `hsb->s_quiet ? 0 : error`
  returned success. The new non-quiet arm returns `-EPERM`. The branch
  exits before `setattr_copy()` and `mark_inode_dirty()`.
  [Handler](/home/sasha/linux-cve/fs/hfs/inode.c:646)
- **2.3 Record:** This is a return-value bug. The guard rejects a
  requested UID or GID different from the mount setting, a change to
  directory mode, or mode bits outside `HFS_VALID_MODE_BITS`. The guard
  already made the decision correctly. [Rejection
  conditions](/home/sasha/linux-cve/fs/hfs/inode.c:657)
- **2.4 Record:** The patch changes one return operand. The
  compatibility risk is confined to callers that relied on a rejected
  operation reporting success on a non-quiet mount. HFS explicitly
  describes `s_quiet` as controlling silent failure for owner or mode
  changes. [HFS mount state](/home/sasha/linux-cve/fs/hfs/hfs_fs.h:120)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the faulty return to `1da177e4c3f4`, the
  Linux 2.6.12-rc2 Git import. That snapshot already has the same bug
  after a successful `inode_change_ok()`. This establishes its presence
  by 2.6.12-rc2. Its precise pre-Git origin is unverified.
- **3.2 Record:** There is no `Fixes` trailer to follow. The import
  identified by blame is an ancestor of local `HEAD`.
- **3.3 Record:** Local file history includes `d1312979f155`, which
  updated comments and reformatted the preparation call while retaining
  the faulty return. More recent changes include inode-number validation
  and a volume-capacity error fix. The submission is a standalone patch.
- **3.4 Record:** Davy Felipe also authored `f278d04be3ac`, an HFS
  extent-write error fix. The local `MAINTAINERS` entry lists reviewer
  Viacheslav Dubeyko as an HFS maintainer. [HFS
  maintainers](/home/sasha/linux-cve/MAINTAINERS:11562)
- **3.5 Record:** No prerequisite was identified. The patch introduces
  no helper, field, or flag. The complete local file matches the
  candidate’s parent blob.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the submission by patch ID. Its
  revision search found one standalone v1 dated September 16, 2026. The
  saved thread contains the patch and Dubeyko’s review the next day. He
  supplied `Reviewed-by`; the reply contains no objection, requested
  revision, or stable nomination. [Submission](https://lore.kernel.org/r
  /20260916224016.266800-1-davyfelipe34@gmail.com) · [Maintainer
  reply](https://lists.openwall.net/linux-kernel/2026/09/17/2405)
- **4.2 Record:** The original recipients included all three locally
  listed HFS maintainers, Viacheslav Dubeyko, John Paul Adrian Glaubitz,
  and Yangtao Li, plus `linux-fsdevel`, `linux-kernel`, and the author.
  Dubeyko supplied the review. [Original
  headers](https://lists.openwall.net/linux-kernel/2026/09/16/3110)
- **4.3 Record:** The author’s image test is the verified report. The
  targeted archive search returned the submission and reply. An
  independent reporter, affected-user count, and broader incidence are
  unverified.
- **4.4 Record:** The revision search and original subject identify a
  single patch. No companion patch was identified.
- **4.5 Record:** Targeted stable-list mirror searches found no matching
  discussion. Direct access to the public stable archive returned HTTP
  403, so archive-wide absence is unverified. This did not affect the
  decision.

### Phase 5 — Code semantics

- **5.1 Record:** `hfs_inode_setattr()` is the only modified function.
- **5.2 Record:** Both HFS file and directory inode-operation tables
  register it as `.setattr`. The VFS calls it through
  `inode->i_op->setattr` and propagates its result. [File
  operations](/home/sasha/linux-cve/fs/hfs/inode.c:749) · [Directory
  operations](/home/sasha/linux-cve/fs/hfs/dir.c:329) · [VFS
  dispatch](/home/sasha/linux-cve/fs/attr.c:555)
- **5.3 Record:** `setattr_prepare()` checks generic permissions first.
  The HFS guard then checks what the filesystem can represent. Mode
  mapping, size handling, `setattr_copy()`, and inode dirtying all
  follow the early return. [Generic checks](/home/sasha/linux-
  cve/fs/attr.c:161) · [HFS update path](/home/sasha/linux-
  cve/fs/hfs/inode.c:669)
- **5.4 Record:** The verified userspace path is `chown` →
  `do_fchownat()` → `chown_common()` → `notify_change()` →
  `hfs_inode_setattr()`. `chmod` similarly reaches it through
  `do_fchmodat()` and `chmod_common()`. These paths operate in syscall
  context. [Ownership path](/home/sasha/linux-cve/fs/open.c:825) · [Mode
  path](/home/sasha/linux-cve/fs/open.c:667)
- **5.5 Record:** FAT provides a close comparison. Its corresponding
  UID, GID, and mode guard sets `-EPERM`, then suppresses the error when
  `quiet` is set. [FAT attribute handling](/home/sasha/linux-
  cve/fs/fat/file.c:558)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, at
  `1a0388846138`. The faulty return is present at line 666. [Local
  source](/home/sasha/linux-cve/fs/hfs/inode.c:666)
- **6.2 Record:** The local file and candidate-parent file have the
  identical blob ID `2aef3c36a150a2654bdf56a0fe6a93cc8e5ed9c8`. `git
  apply --check --index` passed for the exact candidate diff. No
  adjustment is needed.
- **6.3 Record:** The candidate is outside local `HEAD` ancestry. A
  path-limited subject search found no equivalent change, and direct
  inspection confirmed the erroneous behavior is present.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, filesystem-specific.** The affected code
  belongs to classic Macintosh HFS. Its build is controlled by
  `CONFIG_HFS_FS`. [Kconfig](/home/sasha/linux-cve/fs/hfs/Kconfig:2)
- **7.2 Record:** HFS is actively maintained. The latest 20 local
  subsystem commits include B-tree teardown, MDB locking, write-error
  handling, and inode validation. The disputed return itself dates back
  at least to the Git import.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is users of writable HFS
  mounts with `quiet` off. This is the default for a new mount. [Mount
  defaults](/home/sasha/linux-cve/fs/hfs/super.c:435)
- **8.2 Record:** The trigger is deterministic when generic permission
  checks pass and the HFS guard rejects the request. An unprivileged
  directory owner can reach the mode case. Changing a valid owner UID to
  a different UID ordinarily requires `CAP_CHOWN`. Field frequency is
  unverified. [Ownership checks](/home/sasha/linux-cve/fs/attr.c:94) ·
  [Mode checks](/home/sasha/linux-cve/fs/attr.c:201) · [Owner
  test](/home/sasha/linux-cve/fs/inode.c:2759)
- **8.3 Record:** **MEDIUM severity.** A caller relying on `chown`’s
  status has no indication that the requested ownership change failed.
  The author demonstrated that consequence directly. The evidence
  establishes a metadata-reporting failure, with no demonstrated crash,
  corruption, or privilege escalation. [Image
  test](https://lists.openwall.net/linux-kernel/2026/09/16/3110)
- **8.4 Record:** **Moderate benefit, very low backport risk.** A
  standard operation regains a trustworthy failure result on default
  mounts. The one-line change also preserves the explicit `quiet`
  behavior.

### Phase 9 — Synthesis

- **9.1 Record:** The observed before-and-after result, local control
  flow, maintainer review, and exact preimage match support backporting.
  The counterweight is compatibility with callers relying on false
  success. The author’s mounted-image test was not independently
  repeated here. I separately tested the extracted decision branch,
  including quiet mounts and mode changes.
- **9.2 Record:** Applying the requested checklist and the local stable
  rules gives the following results. [Stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The old value is provably zero.
The author tested an HFS image, and the branch checks passed. |
| Real user-visible bug | PASS | `chown` reported success while
ownership stayed `0:0`. |
| Important issue | PASS | Silent failure of an ownership operation
meets the local rules’ user-visible correctness criterion. Severity is
medium. |
| Small and contained | PASS | One return operand in one HFS function,
+1/−1. |
| No new feature or API | PASS | The existing syscall reports the
filesystem’s existing rejection. |
| Applies to this tree | PASS | Identical parent blob and successful
indexed apply check. |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary filesystem correctness fix.
- **9.4 Record:** Backport the exact commit to the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the exact non-merge subject in local Git objects and read
the full message of `21668258995b`. Verified the author, trailers,
duplicated sign-off, and reported test. |
| 2 | Inspected `git show --numstat --patch`, the full local handler,
and the `s_quiet` field comment. Confirmed the single changed operand
and its position before metadata updates. |
| 3 | Ran line-limited `git blame`, inspected the original import and
`d1312979f155`, checked import ancestry, and searched path-limited file,
function, and author history. Cross-checked maintainership in
`MAINTAINERS`. |
| 4 | Ran `b4 dig` normally and with `-a`, `-w`, and `-m`. Read both
archived messages and checked the public mailing-list copies. Direct
lore web access failed. An initial programmatic search needed
configuration initialization, and a broad stable query returned
unrelated results. Narrow mirror queries returned 404 for no match. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source reads
to trace the two HFS registrations, syscall entry points, VFS dispatch
and return, generic permission checks, HFS callees, and FAT comparison.
|
| 6 | Checked the tag, Makefile version, `HEAD`, candidate ancestry,
both blob IDs, file history, and indexed patch applicability. The
working file had no diff against `HEAD` after verification. |
| 7 | Read HFS Kconfig, Makefiles, and `MAINTAINERS`. Inspected the
latest 20 local commits under `fs/hfs/`. |
| 8 | Checked mount defaults and option parsing. Compiled the actual
decision prefix from both revisions with a stubbed `setattr_prepare()`
result. All 18 cases per revision matched expectations across UID, GID,
file and directory modes, quiet settings, and an earlier error. This was
an isolated branch test. |
| 9 | Compared the findings with the checked-out stable rules. Pre-Git
origin, deployment prevalence, independent mounted-image reproduction,
and exhaustive stable-list coverage remain unverified. None is required
to establish the local defect or clean applicability. |

**YES**

 fs/hfs/inode.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/hfs/inode.c b/fs/hfs/inode.c
index 2aef3c36a150a..cce3a7bb95e9a 100644
--- a/fs/hfs/inode.c
+++ b/fs/hfs/inode.c
@@ -663,7 +663,7 @@ int hfs_inode_setattr(struct mnt_idmap *idmap, struct dentry *dentry,
 	     ((S_ISDIR(inode->i_mode) &&
 	       (attr->ia_mode != inode->i_mode)) ||
 	      (attr->ia_mode & ~HFS_VALID_MODE_BITS)))) {
-		return hsb->s_quiet ? 0 : error;
+		return hsb->s_quiet ? 0 : -EPERM;
 	}
 
 	/* map file permissions to the closest allowable permissions in HFS */
-- 
2.53.0

