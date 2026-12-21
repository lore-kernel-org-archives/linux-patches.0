Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874636;
	b=rRs5wr6f9BF5d9XinLwDv+6OOPmhju9Duwg2HvyU0oaZONwmWibzSk/683d/Y6CiWxu5
	 cZKF7HdWe8itWyh+EcNmzWIF/j5Stx7yDQXfkLVpgxVyO4GkKejeYWprSFJYxSv4vYgO5
	 mET8KBodKUUuHpmQ03zHD/ay33kGLRGlvXa4q32nnaw+dizEN+BfVXpMJhMxaRz96PquA
	 CPe/dYdSP+dLAwcDlDe8LmZ7GG/JskcYNm7rF45h4OtRggrEotj26BLNbJLyX5reQrAjv
	 PBn780i/4sChG+kh87C8b0UarWYMUKSuyG4bYRfOT/U0rydIH/wHZvCpBHFAChct50A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ek7AlKpUroxzfsYdSx6ep4h7yAB+DebYjYU7lGn9mHo=;
	b=vU0N3pQMiBsu/Pm0uUtKzxIiOLN5/ZP+/y/Q2Hlluf4exu5Qzx9dd8PVShwnhaJoAsl6
	 Pvrp0Kq1iAOMdLytETPon4WdEjgzpaz8OZS+/11KgYoHTG/s23G81DjYQu0NNHx5UZcVr
	 go0FhOAX9KbzF8DVNOM9zLZv8SnBDIDrp7OdaiGS42JKkc9UP1MRbLmA/n/TFY/LAlj54
	 urzEEHu+hMpVvhZJW5y8G657FJnTiG1r6s1gNMbYrnZNB0SxuzIkOCCphHqUPR5K7cpqD
	 eJHR4hTrOJYHqKaZ8XS5XngrTYQA59oDtvFDZ4sdw9TBATIjYnsgfhz55JrfoApmxaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB5TeVpp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31F060B13B7;
	Mon, 21 Dec 2026 17:37:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AB5TeVpp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 937FD1F000D9;
	Mon, 21 Dec 2026 17:37:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874636;
	bh=ek7AlKpUroxzfsYdSx6ep4h7yAB+DebYjYU7lGn9mHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AB5TeVppmeDOVf3VsAzJnnMUzYtVs0P6XF9Q6q618Xia7QaC+oHWJ3bMR0O33tyNi
	 gje+4yOG6C9E6HEkUhfsN+kScFMePhJN3k9w0TU6NwML8UynAQFwDiKImOZFh3BGva
	 hkxcWqASXnJpnb0mnX+nZsTWjUqRVx5I8VYvvyZbbznZOv7xkV4qU7JeMj52Eukf3w
	 +gM5lx5jO8eVLO4KSpSZEm55cD4w2DwkFu3ycXDxnEqd8zkVjM2UOaTnP6fY/rCj0y
	 4jBrWt7jRDbzMyvUUWTJPuFBzYv+PE6ISIV7zeM0CVCx/9pnc53B6CrkKRE1UrSTiZ
	 eubNls3sJcmaA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Farhad Alemi <farhad.alemi@berkeley.edu>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] affs: split hash-lock subclass and reject self-referencing dir entry
Date: Mon, 21 Dec 2026 12:01:32 -0500
Message-ID: <20261221171316.1184659-777-sashal@kernel.org>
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

From: Farhad Alemi <farhad.alemi@berkeley.edu>

[ Upstream commit 194164a843397a4584c5fa682f9f3e5b2740132c ]

affs_remove_header() acquires i_hash_lock on the parent directory at the
top of the function and again on the child inode inside the ST_USERDIR
arm, both via affs_lock_dir() which uses SINGLE_DEPTH_NESTING. Lockdep
sees two acquisitions of the same lock class in the same task at the
same subclass and warns:

  WARNING: possible recursive locking detected
  syz.2.17/3573 is trying to acquire lock:
  ffff888123db0778 (&ei->i_ext_lock/1){+.+.}-{4:4}, at: affs_lock_dir

affs_remove_header+0x72f fs/affs/amigaffs.c:296
  but task is already holding lock:
  ffff888123db0100 (&ei->i_ext_lock/1){+.+.}-{4:4}, at: affs_lock_dir

affs_remove_header+0x261 fs/affs/amigaffs.c:289
  Call Trace:
   affs_lock_dir fs/affs/affs.h:311 [inline]
   affs_remove_header+0x72f/0x1ab0 fs/affs/amigaffs.c:296
   vfs_rmdir+0x20b/0x6a0 fs/namei.c:4446
   do_rmdir+0x2ed/0x3c0 fs/namei.c:4524
   __x64_sys_unlinkat+0xf4/0x140 fs/namei.c:4692

With panic_on_warn this terminates the kernel. The two lock instances in
the report are distinct inodes (db0778 vs db0100), so what lockdep is
reporting is two acquisitions of the same lock class at the same
subclass -- a missing subclass distinction in the annotation. Trigger
requires the ability to mount a crafted image (CAP_SYS_ADMIN or
equivalent) and is reproduced by rmdir() of a subdirectory under a
crafted AFFS image.

The same locking pattern is also vulnerable to a strict self-deadlock
on a crafted image whose on-disk hash table contains an entry with i_ino
equal to its containing directory's own block number: affs_iget() would
return the same in-memory inode for both d_inode(dentry) and
d_inode(dentry->d_parent), and the two affs_lock_dir() calls would take
the same mutex twice. No lockdep distinction would prevent this since
the same lock instance is acquired twice.

Address both by:

  1. Adding affs_lock_subdir() that uses SINGLE_DEPTH_NESTING + 1, so
     lockdep can prove the nested parent->child acquisition is safe.

  2. Rejecting the case where the parsed child inode coincides with the
     parent before taking the second lock, returning -EIO under the
     existing done_unlock path so all previously-acquired locks are
     released cleanly.

Reported-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Closes: https://lore.kernel.org/lkml/CA+0ovCiA7huMwMxvWgC8km2P+gJwd-jax+ACo=EbGrJ6FVp55A@mail.gmail.com/
Signed-off-by: Farhad Alemi <farhad.alemi@berkeley.edu>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `194164a843397` to the checked-out **Linux v7.3.6** tree.
Ordinary AFFS directory removal can produce a false recursive-locking
report that **disables further lockdep checking system-wide**. The patch
corrects the annotation at the affected call site, applies without
adjustment, and passed focused build and behavior checks. The reported
panic and proposed self-deadlock are unnecessary to justify the
backport. [AFFS removal path](/home/sasha/linux-
cve/fs/affs/amigaffs.c:288) · [Lockdep reporting
path](/home/sasha/linux-cve/kernel/locking/lockdep.c:3054)

### Phase 1 — Commit message

- **1.1 Record:** `affs` is the subsystem. The verbs are “split” and
  “reject.” The patch distinguishes parent and child hash-lock
  acquisitions and rejects an identical parent and child inode before
  the second acquisition.
- **1.2 Record:** The complete trailers are `Reported-by: Farhad Alemi
  <farhad.alemi@berkeley.edu>`, `Closes:` pointing to the linked report,
  `Signed-off-by: Farhad Alemi <farhad.alemi@berkeley.edu>`, and
  `Signed-off-by: David Sterba <dsterba@suse.com>`. Alemi is both
  reporter and author. There are no `Fixes`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, `Link`, or stable `Cc` trailers. [Closes
  report](https://lore.kernel.org/lkml/CA+0ovCiA7huMwMxvWgC8km2P+gJwd-
  jax+ACo=EbGrJ6FVp55A@mail.gmail.com/)
- **1.3 Record:** The trace shows two **different** mutex addresses
  labeled `i_ext_lock/1` during directory removal. The author attributes
  the warning to both acquisitions using the same subclass and
  separately proposes a same-inode deadlock. The commit gives no
  affected release range. The original report identifies `6.17.8-dirty`
  as the observed kernel and explicitly says the same-inode case was not
  separately reproduced. [Original bug
  report](https://lists.openwall.net/linux-kernel/2026/05/26/1989)
- **1.4 Record:** This is an explicit bug fix. Its important consequence
  is easy to miss from the subject alone. Once lockdep prints this
  diagnostic, it turns off lock debugging, so subsequent acquisitions
  lose coverage. [Lockdep report](/home/sasha/linux-
  cve/kernel/locking/lockdep.c:3054) · [Global debug
  switch](/home/sasha/linux-cve/lib/debug_locks.c:39)

### Phase 2 — Diff

- **2.1 Record:** `fs/affs/affs.h` adds 5 lines for
  `affs_lock_subdir()`. `fs/affs/amigaffs.c` adds 5 and removes 1 in
  `affs_remove_header()`. Total **+10/−1**, confined to AFFS.
- **2.2 Record:** The header hunk adds a helper that takes the existing
  hash mutex with subclass 2. The removal hunk uses it only for a
  distinct `ST_USERDIR` child, with the parent already held at subclass
  1. An identical inode takes the existing `done_unlock` path with
  `-EIO` before the child lock or hash removal. That path releases the
  parent hash lock, the inode link lock, and the buffer reference.
  [Original function and cleanup](/home/sasha/linux-
  cve/fs/affs/amigaffs.c:267) · [Submitted
  patch](https://lkml.iu.edu/hypermail/linux/kernel/2605.3/04180.html)
- **2.3 Record:** The verified bug is a lockdep annotation error.
  `i_hash_lock` aliases `i_ext_lock`, which explains the name in the
  trace. AFFS initializes that mutex at one common site for its inodes.
  Taking two instances at subclass 1 therefore looks recursive to
  lockdep. The equality check separately prevents an actual second
  acquisition if the function receives the same inode twice. [Lock
  alias](/home/sasha/linux-cve/fs/affs/affs.h:45) · [Mutex
  initialization](/home/sasha/linux-cve/fs/affs/super.c:124)
- **2.4 Record:** Regression risk is low. The distinct-inode path keeps
  the same mutex, acquisition order, emptiness check, and unlock.
  Without lock allocation debugging, `mutex_lock_nested()` maps to
  `mutex_lock()`. The only new error return is confined to the
  identical-inode case. [Mutex definitions](/home/sasha/linux-
  cve/include/linux/mutex.h:183)

### Phase 3 — Git history

- **3.1 Record:** Blame traces both acquisition sites to
  `1da177e4c3f41`, the initial Linux 2.6.12-rc2 Git import. Their
  earlier origin is unknown. `6060c07d476e` converted the semaphores to
  mutexes and introduced `SINGLE_DEPTH_NESTING` here. Ancestry checks
  place that annotation in the v5.5 merge window and in local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. Inspection of the blame-
  identified conversion independently established the origin of the
  annotation.
- **3.3 Record:** The recent two-file history includes metadata-buffer
  changes and VFS operation-signature changes. The candidate parent and
  local `HEAD` have byte-identical versions of both affected files. No
  intervening change needs to be carried over.
- **3.4 Record:** Alemi also authored `168eb0ff8d8de`, which handles
  hash-insertion failure in `fs/affs/inode.c`. That is a separate
  change. The listed AFFS maintainer is David Sterba, who signed off
  this patch. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:699)
- **3.5 Record:** The patch references no prerequisite commit. The mutex
  API, subclass constant, cleanup label, and buffer release already
  exist locally. The other Alemi commit is outside local `HEAD`, and the
  candidate applies and builds independently.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the submission by author and subject
  after the patch-ID lookup returned a server error. `b4 dig -a` found
  one v1 dated May 26, 2026. Comparison with the archived diff showed
  the same logic, with the submitted mutex call wrapped over two lines.
  The retrieved thread contained the report and patch. It contained no
  reviewer objection, change request, or stable nomination. [Patch submi
  ssion](https://lkml.iu.edu/hypermail/linux/kernel/2605.3/04180.html)
- **4.2 Record:** `b4 dig -w` listed Alemi, Sterba, Christian Brauner,
  Jan Kara, `linux-fsdevel`, and `linux-kernel`. Sterba’s sign-off is
  recorded in the commit. Recipient status alone establishes no further
  review.
- **4.3 Record:** One named reporter described a syzkaller finding on
  x86-64 QEMU. The attached console report confirms the warning,
  distinct mutexes, and removal call chain. It ends after the stack
  trace without a panic record. The reporter’s claim about
  `panic_on_warn` is therefore unconfirmed for this checkout.
  [Reporter’s account](https://lists.openwall.net/linux-
  kernel/2026/05/26/1989)
- **4.4 Record:** The submission was a standalone `[PATCH]`. Sterba
  later grouped it with two other AFFS fixes and characterized the group
  as low priority with limited expected real-world impact. That
  assessment weighs against urgency. Neither neighboring fix is a
  technical prerequisite. [Maintainer’s pull
  request](https://lists.openwall.net/linux-kernel/2026/10/15/2590)
- **4.5 Record:** Direct stable-list searches returned HTTP 403,
  including on retry. An indexed search surfaced no stable-specific
  technical discussion. The available evidence cannot establish whether
  a separate nomination or objection exists.

### Phase 5 — Code semantics

- **5.1 Record:** The changed functions are `affs_remove_header()` and
  the new inline `affs_lock_subdir()`.
- **5.2 Record:** `affs_rmdir()`, `affs_unlink()`, and overwrite
  handling in `affs_rename()` call `affs_remove_header()`. Only its
  `ST_USERDIR` arm calls the new helper. These are filesystem operations
  in task context. [Unlink](/home/sasha/linux-cve/fs/affs/namei.c:236) ·
  [Directory removal](/home/sasha/linux-cve/fs/affs/namei.c:307) ·
  [Rename overwrite](/home/sasha/linux-cve/fs/affs/namei.c:421)
- **5.3 Record:** The removal function reads the entry header, locks the
  inode link mutex and parent hash mutex, and calls `affs_empty_dir()`
  under the child hash mutex. `affs_empty_dir()` reads the directory
  block and returns `-ENOTEMPTY` for a populated hash table. Hash
  removal follows a successful check. [Emptiness
  check](/home/sasha/linux-cve/fs/affs/amigaffs.c:234)
- **5.4 Record:** Both `rmdir()` and `unlinkat(..., AT_REMOVEDIR)` reach
  `filename_rmdir()`, `vfs_rmdir()`, the AFFS `.rmdir` operation, and
  `affs_remove_header()`. AFFS itself creates ordinary subdirectories as
  `ST_USERDIR`, so the annotation defect requires no malformed metadata.
  For the separate self-reference claim, `affs_lookup()` passes the
  inode to `d_splice_alias()`, whose ancestor check returns `-ELOOP` for
  the described parent alias. I could not establish a userspace path
  that delivers that alias to the new guard. [VFS
  removal](/home/sasha/linux-cve/fs/namei.c:5493) · [AFFS directory
  creation](/home/sasha/linux-cve/fs/affs/namei.c:296) · [AFFS
  lookup](/home/sasha/linux-cve/fs/affs/namei.c:226) · [VFS loop
  check](/home/sasha/linux-cve/fs/dcache.c:3271)
- **5.5 Record:** I checked the other AFFS directory-lock sites. Rename
  and exchange release one directory hash lock before acquiring the
  next. I found no sibling parent–child acquisition requiring the new
  helper. [Rename locking](/home/sasha/linux-cve/fs/affs/namei.c:430)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, at
  `1a0388846138`. The affected acquisitions are at lines 289 and 296,
  both using the subclass-1 helper. [Local removal
  code](/home/sasha/linux-cve/fs/affs/amigaffs.c:289) · [Local
  helper](/home/sasha/linux-cve/fs/affs/affs.h:304)
- **6.2 Record:** `git apply --check --index` passed. Applying the patch
  to an isolated copy of the local files produced both candidate blobs
  byte for byte. **Clean application, no adjustments.**
- **6.3 Record:** Path-limited history and direct source inspection
  found no equivalent annotation or same-inode guard in the checkout.
  The VFS alias check addresses lookup loops and leaves the distinct-
  inode lockdep warning exposed.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT within AFFS.** The operation is ordinary
  directory removal for users of the Amiga Fast File System. Exposure is
  specific to that filesystem. AFFS is optional and depends on block-
  device support. [AFFS configuration](/home/sasha/linux-
  cve/fs/affs/Kconfig:2)
- **7.2 Record:** The maintainer entry says “Odd Fixes.” The last 20
  local AFFS history entries show ongoing maintenance, including block
  validation, readdir bounds checking, and VFS updates. Blame
  independently establishes the age of this locking code. [Maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:699)

### Phase 8 — Impact and risk

- **8.1 Record:** The direct diagnostic affects systems using AFFS with
  lock proving enabled. Once emitted, its effect on lock debugging
  extends beyond AFFS. The checkout’s existing `.config` disables AFFS
  and lock proving. I enabled both in an isolated build to verify the
  affected configuration.
- **8.2 Record:** On a writable AFFS mount, an ordinary permitted
  subdirectory removal can reach the nested locks. No timing race is
  required. Mounting AFFS requires `CAP_SYS_ADMIN` in the initial user
  namespace. A user who already has the necessary directory permissions
  can reach removal on an existing mount. [Mount capability
  check](/home/sasha/linux-cve/fs/super.c:771) · [AFFS mount
  flags](/home/sasha/linux-cve/fs/affs/super.c:649) · [Deletion
  permissions](/home/sasha/linux-cve/fs/namei.c:3684)
- **8.3 Record:** **MEDIUM verified severity.** The false report
  disables further lockdep checking. This report path uses `pr_warn()`
  and `dump_stack()`. The local `panic_on_warn` check is in the kernel
  warning-handler path, and the attached trace shows no panic. A system
  crash and a userspace-reachable same-inode deadlock remain unverified.
  [Lockdep diagnostic](/home/sasha/linux-
  cve/kernel/locking/lockdep.c:3054) · [Warning
  handler](/home/sasha/linux-cve/kernel/panic.c:1082)
- **8.4 Record:** **Moderate benefit, low risk.** The fix preserves
  system-wide diagnostic coverage on affected systems. Its narrow scope,
  exact preimage match, and successful checks favor backporting even
  with limited AFFS exposure.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the recorded
  warning, reachable local path, loss of lockdep coverage, maintainer
  sign-off, exact application, and successful tests. Factors limiting
  urgency are the optional filesystem and configuration, the
  maintainer’s priority assessment, and the lack of a demonstrated crash
  or reachable self-deadlock. A full patched-kernel boot test and
  exhaustive stable-list history remain unverified.
- **9.2 Record:** The six requested criteria are assessed below against
  the local stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Two build configurations and
four isolated behavior checks passed. The debug object passes subclasses
1 and 2 at the intended sites. |
| Fixes a real bug affecting users | PASS | The console trace records
the false recursive-lock report during directory removal. |
| Important issue | PASS | The false report turns off system-wide lock
debugging. |
| Small and contained | PASS | +10/−1 across two AFFS files and one
changed acquisition site. |
| No new feature or public API | PASS | One private inline helper and
one error branch. |
| Applies to this tree | PASS | Exact source preimages and successful
indexed apply check. |

- **9.3 Record:** No exception category applies. This qualifies as a
  correctness fix.
- **9.4 Record:** The verified loss of lockdep coverage and low
  regression risk justify backporting to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the supplied subject to upstream `194164a843397`. Read the
commit and parsed its four trailers with `git interpret-trailers`. |
| 2 | Checked both blob diffs, `--numstat`, `--check`, mutex
definitions, lock initialization, and cleanup labels. Confirmed the line
counts, subclass values, and balanced error path. |
| 3 | Ran line-limited blame, inspected the initial import and mutex
conversion, checked ancestry against v5.4, v5.5-rc1, v5.5, and `HEAD`,
and searched file and author history by path. Confirmed the historical
boundary and standalone applicability. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. The `-m` lookup failed with an
archive error. Direct thread-mbox downloads succeeded. Compared the
posted and committed hunks, inspected the console attachment, read the
maintainer’s pull request, and checked indexed results after direct
stable-list searches were denied. |
| 5 | Semcode was unavailable. Used `git grep` and source reads to trace
all AFFS callers, relevant callees, VFS operations, alias handling, and
neighboring lock sites. |
| 6 | Checked the release tag, Makefile, commit ancestry, both preimage
blobs, file history, and indexed application. Compared the isolated
patched files with the candidate and verified the checkout’s AFFS files
remained clean. |
| 7 | Read `MAINTAINERS`, AFFS Kconfig, and the latest 20 path-limited
subsystem history entries. |
| 8 | Inspected mount capabilities, deletion permissions, lockdep
shutdown, and panic handling. Built the patched AFFS object with lock
debugging off and the AFFS directory with `CONFIG_PROVE_LOCKING=y`.
Disassembly confirmed the equality branch precedes the subclass-2
acquisition. |
| 9 | Ran the actual patched removal and locking functions in an
isolated harness with mocked mutex and block-I/O operations. Empty-
directory success, nonempty-directory rejection, identical-inode `-EIO`,
and regular-file removal all passed, including lock balance, buffer
references, and metadata-mutation checks. These were function-level
tests. No patched kernel was booted. |

**YES**

 fs/affs/affs.h     | 5 +++++
 fs/affs/amigaffs.c | 6 +++++-
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/affs/affs.h b/fs/affs/affs.h
index d1c506c1f3105..952c5b2059b14 100644
--- a/fs/affs/affs.h
+++ b/fs/affs/affs.h
@@ -306,6 +306,11 @@ affs_lock_dir(struct inode *inode)
 	mutex_lock_nested(&AFFS_I(inode)->i_hash_lock, SINGLE_DEPTH_NESTING);
 }
 static inline void
+affs_lock_subdir(struct inode *inode)
+{
+	mutex_lock_nested(&AFFS_I(inode)->i_hash_lock, SINGLE_DEPTH_NESTING + 1);
+}
+static inline void
 affs_unlock_dir(struct inode *inode)
 {
 	mutex_unlock(&AFFS_I(inode)->i_hash_lock);
diff --git a/fs/affs/amigaffs.c b/fs/affs/amigaffs.c
index 6cc0fc9a4cbf9..affa20d2b73d0 100644
--- a/fs/affs/amigaffs.c
+++ b/fs/affs/amigaffs.c
@@ -293,7 +293,11 @@ affs_remove_header(struct dentry *dentry)
 		 * i_hash_lock of the inode must only be
 		 * taken after some checks
 		 */
-		affs_lock_dir(inode);
+		if (inode == dir) {
+			retval = -EIO;
+			goto done_unlock;
+		}
+		affs_lock_subdir(inode);
 		retval = affs_empty_dir(inode);
 		affs_unlock_dir(inode);
 		if (retval)
-- 
2.53.0

