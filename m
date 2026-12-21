Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874552;
	b=ReyJp8y14UazAVtn6g+4jkLveub468WNJMYOETPyLRbpqvnXXKHafzR8ZN+U4ypnI2Od
	 Lp2AI7BbCjrInRztIKaarzbNv/8iyUcWMgpHA2Gh8A3rjp8FdIC8J1qdzQ7s57GOxNCST
	 G3bZsMosgms9ZdSB/Q99n33tE1pylYqfzu399LqcyosA/148Jn72SkIEuN1vT1A5ZNo7s
	 cuFI6PGPhegDIU5AbByomyTubCJIPIfNgaDvQASEfyzft5sN4a7kymy1TpqXgoFDU/VKG
	 IA7YpIZVCmGQMFI+pC45J2r674WPrHVB6knT7M0kavNYTxnuDvArfAcQZdrhegWd4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874552;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=EigHRZp1g7OKnSsPrx+i99k67Gm+iKXiNahjB55njgM=;
	b=LMzSsE7aoOfN7zV6OzS8I5DMNEfS9xc2ueUYPtKryahwqE6evDdM1GrREWBiM1hCnZsY
	 MwzX5vxzcLjelsba4d5atiKp66orACwAeakeb+7wfPBRNLJbfef6EpMNS6TViG/1WTD1d
	 zj7R00nX6dxnmxplkVgFg7DgP5YKtHjZz22uTnM6ADnUnQel8wUJeu2RYXtUOZ0m7cyoP
	 +v3J40pI52nWhtE9lkNZu72B3MBgYfB717dd1erQqlYFmCRF3fjk7y2UvIBTKO+K5tlIy
	 CXQ4SAPnNZ8Rcbtd1dy589RXFl/B1q/bobxh0UjnMpFKikd7B1WYLbOq/A1jTn8hszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9SWJr1C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E5660AD6F2;
	Mon, 21 Dec 2026 17:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F9SWJr1C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EC0E1F000DD;
	Mon, 21 Dec 2026 17:35:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874551;
	bh=EigHRZp1g7OKnSsPrx+i99k67Gm+iKXiNahjB55njgM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F9SWJr1CfxvTr29aioNayGBRfwHpga9XUc7vx2TCSC45fJZIZvALm7DuJNMYFZGqB
	 ZYvGaZ6tYe/RlRz8KGVyylSMqZdCEMrNybZ/UQEdJ2+mtYE5dw8nGtHeRJT4t95LLr
	 SAaMevyuehbRg5WtMQrb8UlMMpwoXmsh8CsNLW25IkopBsDRnZjcvfUR3X44iM/9Lz
	 YpQioTd3ANpE1CY6eMXNmYSEWm8De9nq7MvN+Nyj+rLfB0NfEyqm61vct0ERDRMhfH
	 4ZmRrWhdAoaV8OMMtH5YDbwAHLlISaBa/v1XWya54pU2a81bB/bXY2xXzYlhw/1o/b
	 C9lrg6fDP43bQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Stian Halseth <stian@itx.no>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	viro@zeniv.linux.org.uk,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] fs: allow positional I/O on files with unsigned offsets
Date: Mon, 21 Dec 2026 12:00:46 -0500
Message-ID: <20261221171316.1184659-731-sashal@kernel.org>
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

From: Stian Halseth <stian@itx.no>

[ Upstream commit 697f252a941cf1514325c24f418c418a59928b03 ]

pread64(), pwrite64(), preadv() and pwritev() reject a negative position
with -EINVAL before looking up the file, so FOP_UNSIGNED_OFFSET is never
consulted.  lseek() followed by read() on the same descriptor accepts
the position, and rw_verify_area() already handles it, overflow check
included.  Only the positional syscall wrappers reject it up front.

Check the position after the file lookup and let a negative value
through for files with unsigned offsets, as vfs_setpos_cookie() and
rw_verify_area() do.  Behavior for every other file is unchanged.

On sparc64 userspace is mapped above 2^63, so pread() on /proc/PID/mem
always failed with EINVAL.  pldd(1) could not read a target's memory
because of this, and gdb carries a userspace workaround for the same
thing (PR gdb/30525).

Signed-off-by: Stian Halseth <stian@itx.no>
Link: https://patch.msgid.link/20260917151614.376867-3-stian@itx.no
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport analysis: 697f252a941cf "fs: allow positional I/O on files
with unsigned offsets" (local tree: v7.3.6)

## Phase 1: Commit message

**1.1 Subject.** Subsystem is `fs:` (VFS syscall wrappers in
`fs/read_write.c`). The verb is "allow". The commit makes
pread64/pwrite64/preadv/pwritev honor `FOP_UNSIGNED_OFFSET`.
Record: [fs/VFS] [allow] [stop rejecting negative positions up front for
files that declare unsigned offsets]

**1.2 Tags.**
- Author SoB: Stian Halseth.
- Link: patch.msgid.link/20260917151614.376867-3-stian@itx.no.
- SoB from Christian Brauner (VFS maintainer).
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable.

Record: the commit was applied by the VFS maintainer. There is no
external reporter, but the cover letter reports testing on real
hardware.

**1.3 Body.**
- The bug: pread64/pwrite64/preadv/pwritev return -EINVAL for a negative
  position before looking up the file, so `FOP_UNSIGNED_OFFSET` is never
  checked.
- lseek() followed by read() on the same descriptor already works, and
  rw_verify_area() already handles the negative case, including its
  overflow check.
- The symptom: sparc64 maps userspace above 2^63, so pread() on
  /proc/PID/mem always fails with EINVAL. This breaks pldd(1), and gdb
  carries a userspace workaround (PR gdb/30525).

Record: functional failure of positional I/O on /proc/PID/mem on
sparc64. The fix aligns the wrappers with the existing lseek and
rw_verify_area semantics.

**1.4 Hidden fix?** No. It is openly a fix for an inconsistency between
the positional wrappers and the rest of the VFS's unsigned-offset
handling.

## Phase 2: Diff analysis

**2.1 Inventory.** One file, `fs/read_write.c`, +18/-18. Functions
touched: `ksys_pread64`, `ksys_pwrite64`, `do_preadv`, `do_pwritev`.
This is a surgical single-file change.

**2.2 Code flow, before and after.**
- **pread64/pwrite64:** the `pos < 0 → -EINVAL` check moves after
  `CLASS(fd, f)`. It now becomes `pos < 0 && !unsigned_offsets(file) →
  -EINVAL`.
- **preadv/pwritev:** the same move, inside the `!fd_empty(f)` block.
  ESPIPE and the FMODE_PREAD/FMODE_PWRITE logic are unchanged.
- **Files without `FOP_UNSIGNED_OFFSET`:** same result as before for a
  valid fd.
- **Errno order:** for an *invalid* fd combined with a negative
  position, the result is now EBADF instead of EINVAL. This is a minor,
  standard-conforming ordering change.

**2.3 Mechanism.** This is a logic/correctness fix (category g). The
wrappers did not honor a flag that `vfs_setpos_cookie()`,
`default_llseek()` and `rw_verify_area()` already honor. I verified
those three in this tree at lines 60, 376 and 465-472.

**2.4 Quality.** The fix is obviously correct, and the overflow
protection remains in `rw_verify_area()`. Regression risk is limited to
`FOP_UNSIGNED_OFFSET` files given a position with the top bit set.

## Phase 3: Git history

- **3.1 Blame.** The `if (pos < 0) return -EINVAL;` in `ksys_pread64`
  dates from ^1da177e4c3f41 (2.6.12, 2005). Unsigned offsets came later
  with 4a3956c790290, "vfs: introduce FMODE_UNSIGNED_OFFSET for allowing
  negative f_pos" (2010). So the bug has existed since about 2.6.36 and
  is present in this tree.
- **3.2 Fixes: tag.** None, so there is no tag to follow.
- **3.3 Related commits.** Patch 1/2 of the same series is
  829f27a9805bd, "fs: fix llseek() result for files with unsigned
  offsets". It is a separate one-line change in
  `SYSCALL_DEFINE5(llseek)` and is not in this tree. It is not a
  prerequisite: the hunks do not overlap and the logic is independent.
- **3.4 Author.** Stian Halseth is an occasional contributor. The patch
  was applied by the VFS maintainer, Christian Brauner.
- **3.5 Dependencies.** `unsigned_offsets()` and `FOP_UNSIGNED_OFFSET`
  both exist in 7.3.6, and `git apply --check` passes on this tree.

## Phase 4: Mailing list

- **4.1** `b4 dig` found the thread at lore
  20260917151614.376867-1-stian@itx.no. It is a v1 2-patch series; the
  applied version is v1 with no respins.
  - Florian Weimer (glibc) asked about lseek return values in the top
    4095 bytes being ambiguous with errors. That concerns patch 1 only;
    the author agreed it is an inherent lseek limitation.
  - The author pinged on 2026-10-18, noting the series had run in
    production for a month on an UltraSPARC T4-1 (7.2.y) and a SPARC
    T7-1.
  - Brauner applied it to **vfs.fixes** on 2026-10-21.
- **4.2 Reviewers.** fsdevel and the VFS maintainer were involved. There
  is no explicit Reviewed-by.
- **4.3 Bug report.** The cover letter cites glibc bugzilla 34641 and
  gdb PR 30525. I did not fetch either.
- **4.4 Series.** The two patches are independent fixes. The cover
  letter calls them "two generic VFS bugs".
- **4.5 Stable discussion.** None found in the thread. There were no
  NAKs.

## Phase 5: Semantic analysis

- **5.1 Functions:** the four syscall helpers listed above.
- **5.2 Callers:** the pread64/pwrite64/preadv/pwritev/preadv2/pwritev2
  syscalls, plus their compat variants. All are reachable from
  userspace.
- **5.3–5.4 Which files are affected.** These fops set
  `FOP_UNSIGNED_OFFSET`:
  - proc `mem` (`mem_rw` uses `unsigned long addr = *ppos`);
  - `/dev/mem` (`read_mem` checks `valid_phys_addr_range`);
  - sparc ADI (`adi_llseek` already accepts any offset);
  - the DRM/accel fops.

  For proc, /dev/mem and ADI, a negative f_pos was already reachable
through lseek()+read(). So the drivers see no new state.

  The DRM fops use `noop_llseek`, so a negative position was not
reachable before. However, `drm_read` never reads its `offset` argument
(I verified this). The only change there is that `pread(drmfd, …, -1)`
now reads events instead of returning EINVAL, which is harmless.
- **5.5 Similar patterns.** The sibling 1/2 fix covers `sys_llseek`. No
  other instances found.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6. The buggy wrappers are present at
  `fs/read_write.c:753-790` and `:1121-1160`.
- **6.2** The patch applies cleanly (`git apply --check` OK). The
  intervening file history touches nothing in these hunks.
- **6.3** No earlier fix for this is present.

## Phase 7: Subsystem

- **7.1** VFS core (syscall wrappers), but the behavior only changes for
  a small set of special files. Practical impact is sparc64-centric.
- **7.2** The file sees a moderate level of activity in mainline.

## Phase 8: Impact and risk

- **8.1 Who is affected.** sparc64 users of /proc/PID/mem through
  pread/pwrite (pldd, debuggers, tracing tools). On other architectures,
  userspace addresses never set the top bit.
- **8.2 Trigger.** Every pread on /proc/PID/mem on sparc64 fails. It is
  deterministic and unprivileged (ptrace-access rules still apply).
- **8.3 Severity.** Functional breakage: a standard interface never
  works on one architecture. There is no crash, corruption or security
  impact, so MEDIUM.
- **8.4 Risk/benefit.**
  - Benefit: medium for sparc64, none elsewhere.
  - Risk: very low. The patch is 36 lines and moves a check. No new
    driver state becomes reachable, because lseek+read already reached
    it and drm_read ignores the offset. Overflow protection stays in
    `rw_verify_area()`.
  - The only change visible on other files is errno precedence (EBADF
    before EINVAL) for an invalid fd combined with a negative position.

## Phase 9: Synthesis

**For backporting:**
- It is a real, deterministic breakage of pread/pwrite/preadv/pwritev on
  /proc/PID/mem on sparc64, and it breaks pldd(1).
- It is small and contained.
- The maintainer routed it through vfs.fixes.
- It was tested on two SPARC systems and ran a month in production.
- It applies cleanly and has no dependencies.
- It brings the wrappers in line with semantics the VFS already
  implements elsewhere.

**Against:**
- The bug is long-standing, not a regression.
- The practical impact is limited to one niche architecture.
- Userspace workarounds exist (gdb).
- There is no Cc: stable.
- There is a tiny errno-ordering change.

**Stable rules:**
1. Obviously correct and tested: PASS (hardware-tested, simple check
   reordering).
2. Fixes a real bug: PASS (pldd/pread on sparc64).
3. Important issue: borderline PASS. It is an "oh, that's not good"
   functional failure, not a crash.
4. Small and contained: PASS (+18/-18, one file).
5. No new features or APIs: PASS. It makes existing semantics
   consistent.
6. Applies to the local tree: PASS.

**Exception category:** none.

**Decision:** low risk and a real, deterministic functional fix that
went through the maintainer's fixes branch. Patch 1/2 (829f27a9805bd) is
a natural companion but is not required.

## Verification

- [Phase 1] Read the full commit message of 697f252a941cf with `git
  show`. The only tags are the SoBs and the Link.
- [Phase 2] Read the diff. Confirmed `unsigned_offsets()` exists at
  `fs/read_write.c:39`, and that `vfs_setpos_cookie` (:60),
  `default_llseek` (:376) and `rw_verify_area` (:465-472) already honor
  it.
- [Phase 3] git blame: the `pos < 0` check dates from ^1da177e4c3f41.
  `git log -S` shows FMODE_UNSIGNED_OFFSET introduced by 4a3956c790290
  (2010).
- [Phase 3] `git merge-base --is-ancestor 829f27a9805bd HEAD` returned
  1, so the companion is not in the tree. Its diff touches only
  `sys_llseek`, so it is not a dependency.
- [Phase 3] `git describe --contains 697f252a941cf` gives
  v7.4-rc1~26^2~40^2.
- [Phase 3] Searched mainline for follow-up fixes referencing
  697f252a941c: none. 7a5783cfac71b is an unrelated SEEK_DATA/SEEK_HOLE
  fix.
- [Phase 4] `b4 dig -a`: v1 only. From the saved mbox: Florian Weimer's
  question concerned lseek only, the author reported a month of
  production on a T4-1 and a T7-1, and Brauner applied it to vfs.fixes.
  No NAKs, no stable discussion.
- [Phase 5] Grepped `FOP_UNSIGNED_OFFSET` users: proc mem, /dev/mem,
  adi.c, and the DRM/accel fops.
- [Phase 5] Read `mem_rw`, `read_mem`, `adi_read` and `adi_llseek`. A
  negative position is already reachable through lseek in all of them.
- [Phase 5] Confirmed the DRM fops use `noop_llseek` and that `drm_read`
  never uses `offset`.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  format-patch succeeded.
- [Phase 6] `git log -- fs/read_write.c` shows no conflicting changes in
  these functions.
- [Memory] No prior decisions on this series in the review indexes.
- UNVERIFIED: the contents of gdb PR 30525 and glibc bugzilla 34641 (not
  fetched).
- UNVERIFIED: whether any LTP case tests an invalid fd combined with a
  negative offset (it would see EBADF instead of EINVAL). The same
  change is in mainline regardless.

**YES**

 fs/read_write.c | 36 ++++++++++++++++++------------------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/fs/read_write.c b/fs/read_write.c
index ce33c59aed0f6..240ba799c86be 100644
--- a/fs/read_write.c
+++ b/fs/read_write.c
@@ -755,13 +755,13 @@ SYSCALL_DEFINE3(write, unsigned int, fd, const char __user *, buf,
 ssize_t ksys_pread64(unsigned int fd, char __user *buf, size_t count,
 		     loff_t pos)
 {
-	if (pos < 0)
-		return -EINVAL;
-
 	CLASS(fd, f)(fd);
 	if (fd_empty(f))
 		return -EBADF;
 
+	if (pos < 0 && !unsigned_offsets(fd_file(f)))
+		return -EINVAL;
+
 	if (fd_file(f)->f_mode & FMODE_PREAD)
 		return vfs_read(fd_file(f), buf, count, &pos);
 
@@ -785,13 +785,13 @@ COMPAT_SYSCALL_DEFINE5(pread64, unsigned int, fd, char __user *, buf,
 ssize_t ksys_pwrite64(unsigned int fd, const char __user *buf,
 		      size_t count, loff_t pos)
 {
-	if (pos < 0)
-		return -EINVAL;
-
 	CLASS(fd, f)(fd);
 	if (fd_empty(f))
 		return -EBADF;
 
+	if (pos < 0 && !unsigned_offsets(fd_file(f)))
+		return -EINVAL;
+
 	if (fd_file(f)->f_mode & FMODE_PWRITE)
 		return vfs_write(fd_file(f), buf, count, &pos);
 
@@ -1125,14 +1125,14 @@ static ssize_t do_preadv(unsigned long fd, const struct iovec __user *vec,
 {
 	ssize_t ret = -EBADF;
 
-	if (pos < 0)
-		return -EINVAL;
-
 	CLASS(fd, f)(fd);
 	if (!fd_empty(f)) {
-		ret = -ESPIPE;
-		if (fd_file(f)->f_mode & FMODE_PREAD)
-			ret = vfs_readv(fd_file(f), vec, vlen, &pos, flags);
+		ret = -EINVAL;
+		if (pos >= 0 || unsigned_offsets(fd_file(f))) {
+			ret = -ESPIPE;
+			if (fd_file(f)->f_mode & FMODE_PREAD)
+				ret = vfs_readv(fd_file(f), vec, vlen, &pos, flags);
+		}
 	}
 
 	if (ret > 0)
@@ -1146,14 +1146,14 @@ static ssize_t do_pwritev(unsigned long fd, const struct iovec __user *vec,
 {
 	ssize_t ret = -EBADF;
 
-	if (pos < 0)
-		return -EINVAL;
-
 	CLASS(fd, f)(fd);
 	if (!fd_empty(f)) {
-		ret = -ESPIPE;
-		if (fd_file(f)->f_mode & FMODE_PWRITE)
-			ret = vfs_writev(fd_file(f), vec, vlen, &pos, flags);
+		ret = -EINVAL;
+		if (pos >= 0 || unsigned_offsets(fd_file(f))) {
+			ret = -ESPIPE;
+			if (fd_file(f)->f_mode & FMODE_PWRITE)
+				ret = vfs_writev(fd_file(f), vec, vlen, &pos, flags);
+		}
 	}
 
 	if (ret > 0)
-- 
2.53.0

