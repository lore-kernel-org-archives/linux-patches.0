Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874504;
	b=VzhDVqS7uxozgOpzmezDZdBaETYOjIEoQx9fp5L/3dH/IV+q66sTO8V7UFxynWHNz8Yg
	 ULEKZqC2xwAplNSXnonwZz86M/RSnSYFCm4dNRaxs2wwA14H2wFjmiEB92MBYfrHf6Aw2
	 YA/3T1cc0YB5QYzsqIiEaBw56b5EmIgIMmL7do4mUfZeY/OvlFgDnfDH69ZfAd6HMlth5
	 UHGyXBS+YMLmdy+5BQV601vfUQeaQaVehVEiG8rTiPkyhWs9sH58DKF6oI4DdFNgcl9On
	 Ihnsu8eeWv0HLddJAOf7L18CaBNRepbfznzKSg1J80pA2ncqj6kft100jUCA01X93Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=s8Vad6u+0NEbD1FayfT9nOvwvdh/2Ld6i141VtHKvbo=;
	b=CNa7hcG4q8LsgfFWB1nUBz3PcmSXQ4ZWz6xsVGNFV8CRpwch+bB9WtuB15zM8TaPW8zU
	 2OJpejCiwSfo/RBeBP0DUpVRtL1JUki1Qli5N8FVHKXvtJHq3KlRpX0INTV8mQczvwBpx
	 i2LKkWS/dnrDy4NvS+PYOszYh5uAksgeajoyzUowcWcmLJLtMKwgoPAZD1WQB5isL+pPJ
	 OXZYpC8+n3xtIT9qXSc2EQGFTalgF9bwBCLSb+YA7Ba8IKkXrZsqMt2pEvaDEaTYPjlV1
	 TonBhOWQeF+FCyOcGwrp6vyRoP5T/NyyUdvhSLrk4gsCt1aJ0Ff4H1vawSGVG4zFnUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxxJQ8qn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC1060A92F7;
	Mon, 21 Dec 2026 17:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hxxJQ8qn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22DDF1F000E8;
	Mon, 21 Dec 2026 17:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874504;
	bh=s8Vad6u+0NEbD1FayfT9nOvwvdh/2Ld6i141VtHKvbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hxxJQ8qnXPP5wTjQZ8izXJoD0w3Uz3s2K2N2SMaO59TxVwV4oqDRVDu9EefZb5NK+
	 rMpkz2fGk+tfWLTAXDyRgz0Y8p/nREn30aJrXhasJhbOehLhphXJMZrcN0rBuauvmB
	 UcZT66FvlhK8sAM6IkyNGFEYg6d5iJIxl44yFW9fuY+b4gdcJYA6tsxS9t72ffSKcT
	 2w/qAc+l1krkXKb0F/tufNvxCgLKFOeLDl0K42OKELkUVM0Mrv+ss6WLogqt0ym8hh
	 H+M6rdmpxWLBkPuIulwKW1eahf/8xKkMtTSiSeczrow/SxiCv2ViFZAhK9VXt7VldY
	 /SMx2J3O1rzig==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Disha Goel <disgoel@linux.ibm.com>,
	Yeswanth Krishna <yeswanth@linux.ibm.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/filesystems: skip listxattr kernfs test if xattrs are present
Date: Mon, 21 Dec 2026 12:00:20 -0500
Message-ID: <20261221171316.1184659-705-sashal@kernel.org>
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

From: Disha Goel <disgoel@linux.ibm.com>

[ Upstream commit f8f42dbbb9c6056a8ce50942ceb242c46cf91815 ]

kernfs_test assumes that flistxattr() on /sys/kernel/warn_count always
returns an empty list. However, systems with SELinux enabled may expose
security.selinux xattr via listxattr() during policy load, which makes
the test fail even though kernfs is behaving correctly.

Skip the xattr content check if any xattrs are present, while still
verifying that flistxattr() succeeds (returns >= 0) on a kernfs file.
The existing user.foo getxattr check remains unchanged.

This avoids false failures on SELinux-enabled systems while preserving
the original purpose of the test.

Tested-by: Yeswanth Krishna <yeswanth@linux.ibm.com>
Signed-off-by: Disha Goel <disgoel@linux.ibm.com>
Link: https://patch.msgid.link/20260803150837.91604-1-disgoel@linux.ibm.com
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The `kernfs_listxattr` selftest in this tree treats any `listxattr()`
result on `/sys/kernel/warn_count` as a failure. On a system with
SELinux loaded, that call correctly returns `security.selinux`, so the
test fails even though kernfs is behaving as designed. The change only
adjusts the test.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [selftests/filesystems] [skip] [do not require an
empty `listxattr()` result on a kernfs file when any xattr is present].

**Step 1.2:** Record: Tested-by: Yeswanth Krishna
<yeswanth@linux.ibm.com>. Signed-off-by: Disha Goel
<disgoel@linux.ibm.com>. Link:
https://patch.msgid.link/20260803150837.91604-1-disgoel@linux.ibm.com.
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>. No
Fixes:, Reported-by:, Cc: stable, or Reviewed-by in the committed text.
The original submission subject was `[PATCH v3 2/2]`.

**Step 1.3:** Record: `kernfs_test` assumes
`flistxattr("/sys/kernel/warn_count")` is always 0. With SELinux loaded,
`security.selinux` shows up in `listxattr()` and the assertion fails
while kernfs is correct. Symptom is a false kselftest failure, not a
kernel oops or data error. The fix still requires `flistxattr()` to
return `>= 0`, skips the empty-list check when the length is positive,
and leaves the `user.foo` / `ENODATA` getxattr test alone.

**Step 1.4:** Record: This is a real test bug, not a disguised kernel
fix. The kernel path is behaving as written.

## Phase 2: Diff analysis

**Step 2.1:** Record: One file,
`tools/testing/selftests/filesystems/kernfs_test.c`, about +14/−2 in
`TEST(kernfs_listxattr)`. `TEST(kernfs_getxattr)` is untouched. Single-
file test change.

**Step 2.2:** Record: Before, `ASSERT_EQ(flistxattr(fd, NULL, 0), 0)`
fails whenever the size query is non-zero. After, a negative return
still fails, a zero return still means “no names,” and a positive return
closes the fd and `SKIP()`s. The empty-list check remains for the no-
xattr case.

**Step 2.3:** Record: [test logic] The size query is wrong for LSM-
synthesized names. `kernfs_iop_listxattr()` calls `simple_xattr_list()`,
which calls `security_inode_listsecurity()`.
`selinux_inode_listsecurity()` adds `XATTR_NAME_SELINUX` once
`selinux_initialized()` is true. With a NULL buffer, `xattr_list_one()`
does not return `-ERANGE`; it subtracts `strlen("security.selinux")+1`
from the remaining size, and `simple_xattr_list()` returns that positive
length (17). The old assertion then fails. Smack’s
`smack_inode_listsecurity()` lists `XATTR_NAME_SMACK` the same way.

**Step 2.4:** Record: The change is obvious and limited to the test. On
the skip path the fd is closed before `SKIP()`. Non-LSM hosts still
require a zero-length list. The skip is broader than “only
`security.selinux`”: any positive length skips the name check, so an
unexpected kernfs xattr would also be skipped. That is the v3 behavior
Ojaswin Mujoo asked for, replacing a v2 allowlist. No kernel API or
locking change, so no runtime regression.

## Phase 3: Git history

**Step 3.1:** Record: `git blame` shows the assertion comes from
`70619d40e8307` (“selftests/kernfs: test xattr retrieval”, Christian
Brauner, 2025-07-02). `git merge-base --is-ancestor 70619d40e8307 HEAD`
is true. It is in v7.3 (2026-10-18) and still present at v7.3.6. A later
commit, `e6fbd1759c9ec`, only centralized kselftest includes and did not
change this assertion.

**Step 3.2:** Record: No Fixes: tag. The introducing commit is
`70619d40e8307`, and it is in this tree. No later commit in this tree
changes the assertion.

**Step 3.3:** Record: Recent `tools/testing/selftests/filesystems/`
history is unrelated mount and idmap tests. The lore series is two
patches. Patch 1/2 only moves `file_stressor` into its own directory.
This tree has no `filesystems/file_stressor/` directory, and this diff
does not need that move.

**Step 3.4:** Record: Author is Disha Goel (IBM), not the VFS
maintainer. Christian Brauner wrote the original test and applied this
fix. Ojaswin Mujoo reviewed v3.

**Step 3.5:** Record: No kernel prerequisite. `SKIP()` already exists in
`tools/testing/selftests/kselftest_harness.h`. `/sys/kernel/warn_count`
is the read-only `warn_count` attribute in `kernel/panic.c`. The patch
context matches the current file.

## Phase 4: Mailing list

**Step 4.1:** Record: The commit is not in this checkout, so `b4 dig -c
<sha>` cannot be aimed at it. The Link message-id is https://lore.kernel
.org/all/20260803150837.91604-1-disgoel@linux.ibm.com/ (v3, 2026-08-03).
v2 (2026-05-21, `20260521101758.14639-2-disgoel@linux.ibm.com`)
allowlisted `security.selinux`. v3 skips whenever any xattr is present,
as Ojaswin requested. On 2026-09-20 Ojaswin replied “looks good now” and
offered Reviewed-by. No NAK. No Cc: stable in the thread. On 2026-08-31
Brauner had applied the v2 series to `vfs-7.4.misc` (`cc87d0a97bc0`);
Disha pointed out that v3 had superseded patch 2/2. The commit under
review is the v3 diff plus Brauner’s sign-off. The mainline SHA is not
in this tree.

**Step 4.2:** Record: To: shuah@kernel.org. Cc: brauner, cyphar,
amir73il, jack, ojaswin, yeswanth, linux-kselftest, linux-kernel.
Kselftest maintainer and the VFS maintainer were on the mail. The
explicit review reply is from Ojaswin Mujoo.

**Step 4.3:** Record: No bugzilla or syzbot report. The failure is
described by the author and confirmed by Tested-by on an IBM system. The
mechanism matches `selinux_inode_listsecurity()` in this tree.

**Step 4.4:** Record: Patch 1/2 is an unrelated timeout/layout change
for `file_stressor`. This patch stands alone.

**Step 4.5:** Record: No stable-list thread for this subject (lore
stable search returned nothing useful). Absence of a stable nomination
is expected for this review.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: Only userspace `TEST(kernfs_listxattr)` in
`kernfs_test.c`. No kernel function is modified.

**Step 5.2:** Record: The test is run by the kselftest harness
(`TEST_HARNESS_MAIN`), not by a syscall or interrupt path. It opens
`/sys/kernel/warn_count` and calls `flistxattr()`.

**Step 5.3:** Record: Kernel side, unchanged: `vfs_listxattr()` →
`kernfs_iop_listxattr()` → `simple_xattr_list()` →
`security_inode_listsecurity()` → `selinux_inode_listsecurity()` /
`smack_inode_listsecurity()`.

**Step 5.4:** Record: A user hits this only by running `kernfs_test`. It
is not reachable from normal workloads. The false failure happens on
ordinary SELinux policy load, which is the common enterprise
configuration, and also under Smack.

**Step 5.5:** Record: `kernfs_getxattr` still expects `fgetxattr(...,
"user.foo")` to return `ENODATA`. That check is still valid, because the
LSM name is not `user.foo`. No sibling test in this file has the same
empty-list assumption.

## Phase 6: This tree

**Step 6.1:** Record: `git describe HEAD` is `v7.3.6` (VERSION 7,
PATCHLEVEL 3, SUBLEVEL 6). The buggy assertion is at
`tools/testing/selftests/filesystems/kernfs_test.c:20`. The bug has been
in the tree since the test was added in July 2025.

**Step 6.2:** Record: Clean apply. The pre-image matches this file,
including the harness and `wrappers.h` includes. `SKIP()` is already
defined.

**Step 6.3:** Record: `git log --oneline --
tools/testing/selftests/filesystems/kernfs_test.c` shows only the
original test and the include centralization. Nothing in this tree
already skips or allowlists the LSM xattr.

## Phase 7: Subsystem

**Step 7.1:** Record: [kselftest / VFS test] [PERIPHERAL]. It does not
run in the kernel. It matters to anyone using kselftests to validate
this tree, including SELinux distro CI.

**Step 7.2:** Record: `tools/testing/selftests/filesystems/` is active.
This 7.3.y series already carries selftest expectation fixes (for
example `b808e1141a5b2`, a false failure in an overlay selftest, also
reported by Disha Goel).

## Phase 8: Impact and risk

**Step 8.1:** Record: Test-suite only. Production kernels do not execute
this file. Affected users are people and CI jobs that run `kernfs_test`
with an LSM that lists a security xattr. SELinux after policy load is
the reported case.

**Step 8.2:** Record: Trigger is deterministic, not a race: run the test
on a host where `selinux_initialized()` is true. Unprivileged users
cannot crash the kernel through this. They can only see a failed
selftest.

**Step 8.3:** Record: Failure mode is a false kselftest failure.
Severity for a running system is LOW. Severity for validating this
stable tree on SELinux is real: the test cannot pass on the
configuration enterprise kernels actually use.

**Step 8.4:** Record: Benefit is confined to kselftest results; it
removes a false failure and keeps the success and `user.foo` checks.
Risk is very low: one test function, no kernel code, and the no-xattr
path is unchanged. Benefit outweighs risk for a tree that already ships
this test.

## Phase 9: Synthesis

**Step 9.1:** For: the false failure is explained by code in this tree;
the test and the bug are present in v7.3.6; the fix is small, tested,
and reviewed; it applies cleanly; patch 1/2 is not required; runtime
risk is none. Against: it does not fix a crash, leak, corruption, or
security bug in the kernel, and on LSM systems it no longer checks the
xattr names, only that `listxattr()` succeeds. Unresolved: the mainline
commit SHA is not in this checkout. The v3 diff and Brauner sign-off
were verified against lore and the provided commit text.

**Step 9.2:**
1. Obviously correct and tested? PASS. Tested-by plus a positive review;
   the size-query path was checked against `simple_xattr_list()` and
   `xattr_list_one()`.
2. Fixes a real bug that affects users? PASS for kselftest users on
   SELinux/Smack. The kernel behavior is not the bug.
3. Important issue? PASS as a false failure of a test this tree ships.
   It is not a crash, deadlock, or corruption bug.
4. Small and contained? PASS. One function, well under 100 lines.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. The pre-image matches v7.3.6.

**Step 9.3:** Record: Not a device ID, quirk, DT update, build fix, or
documentation fix. It is a selftest false-failure fix for code that
already exists here.

**Step 9.4:** Backport it. v7.3.6 contains the test that fails on a
normal SELinux boot, the cause is the LSM `listsecurity` hook, and the
repair does not touch the kernel. Leaving the assertion in place makes
`kernfs_listxattr` fail on the systems most likely to run this stable
tree’s selftests.

Verification:
- [Phase 1] Parsed the provided tags: Tested-by Yeswanth Krishna, SOB
  Disha Goel, Link message-id
  `20260803150837.91604-1-disgoel@linux.ibm.com`, SOB Christian Brauner.
  No Fixes:, Reported-by:, or Cc: stable.
- [Phase 2] Diff is only `TEST(kernfs_listxattr)` in `kernfs_test.c`:
  `ASSERT_EQ(..., 0)` becomes `ASSERT_GE(len, 0)` plus `SKIP()` when
  `len > 0`.
- [Phase 2] `fs/kernfs/inode.c` `kernfs_iop_listxattr()` calls
  `simple_xattr_list()`. `fs/xattr.c` `simple_xattr_list()` calls
  `security_inode_listsecurity()`. `security/selinux/hooks.c`
  `selinux_inode_listsecurity()` lists `XATTR_NAME_SELINUX` when
  `selinux_initialized()` is true. `xattr_list_one()` with a NULL buffer
  subtracts the name length and returns 0, so the size query becomes
  positive. `smack_inode_listsecurity()` lists `XATTR_NAME_SMACK`
  unconditionally.
- [Phase 3] `git blame` and `git show 70619d40e8307`: assertion added
  2025-07-02. `git merge-base --is-ancestor 70619d40e8307 HEAD`
  succeeded. `git describe --contains` names `vfs-6.17-rc1.bpf^0`. No
  Fixes: target to show.
- [Phase 3] `git log --oneline -20 --
  tools/testing/selftests/filesystems/kernfs_test.c`: only
  `e6fbd1759c9ec` and `70619d40e8307`. `file_stressor/` is absent.
- [Phase 4] Fetched lore raw for
  `20260803150837.91604-1-disgoel@linux.ibm.com` (v3 skip) and the v2
  allowlist `20260521101758.14639-2-disgoel@linux.ibm.com`. Ojaswin’s
  2026-09-20 reply offers Reviewed-by. Brauner’s 2026-08-31 mail applied
  v2 to `vfs-7.4.misc`; Disha noted v3 should replace it. No stable
  nomination and no NAK.
- [Phase 4] `b4 dig` was run on `70619d40e8307` only; it did not match
  that parent commit. The candidate itself is not in this git tree, so
  it was traced by message-id.
- [Phase 5] Callers are the kselftest harness only.
  `/sys/kernel/warn_count` is `__ATTR_RO(warn_count)` in
  `kernel/panic.c`.
- [Phase 6] `git describe HEAD` is `v7.3.6`. Current `kernfs_test.c`
  still has `ASSERT_EQ(flistxattr(fd, NULL, 0), 0)`. `SKIP()` is defined
  in `kselftest_harness.h` and sets `KSFT_SKIP`.
- [Phase 7] `git log v7.3..HEAD` includes selftest fixes such as
  `b808e1141a5b2` (false overlay mountinfo expectations).
- [Phase 8] Failure mode verified as a wrong test assertion, not a
  kernel fault.
- UNVERIFIED: the final mainline SHA. This checkout stops at v7.3.6 and
  does not contain the applied v3 commit.

**YES**

 .../testing/selftests/filesystems/kernfs_test.c  | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/filesystems/kernfs_test.c b/tools/testing/selftests/filesystems/kernfs_test.c
index 84c2b910a60db..ca13646c93281 100644
--- a/tools/testing/selftests/filesystems/kernfs_test.c
+++ b/tools/testing/selftests/filesystems/kernfs_test.c
@@ -12,12 +12,24 @@
 
 TEST(kernfs_listxattr)
 {
+	ssize_t len;
 	int fd;
 
-	/* Read-only file that can never have any extended attributes set. */
+	/* Read-only file that can never have any extended attributes set.
+	 * However, on systems with SELinux enabled, security.selinux xattr
+	 * may be present. Skip the content check if any xattrs are found.
+	 */
 	fd = open("/sys/kernel/warn_count", O_RDONLY | O_CLOEXEC);
 	ASSERT_GE(fd, 0);
-	ASSERT_EQ(flistxattr(fd, NULL, 0), 0);
+
+	len = flistxattr(fd, NULL, 0);
+	ASSERT_GE(len, 0);
+
+	if (len > 0) {
+		close(fd);
+		SKIP(return, "xattrs present on /sys/kernel/warn_count, skipping xattr content check");
+	}
+
 	EXPECT_EQ(close(fd), 0);
 }
 
-- 
2.53.0

