Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875303;
	b=BfpjdinqS/tB6L5kD/qQckPwi8LCUnr2n1bmD1Y97XuaBIVmmUm2BvrUppF1gj/z4eGI
	 Av56Y6RrVmp1ZBwhGV/spJvJV4ShwzjIDrvh5uZz0IdZ77C2t2VbSEaTV3bySrGKVYMJF
	 xV2HbzcIUBpII+UoNRrE1egHAGkxsgLoiaVSadv1BhYvrnkC60FU15BuKdFEaHzeLlHFT
	 D94OQ0LkFxp+Ws/1bUW5zM4UWE0fazd4r6mPps/qI6y4KAG5mPd+tpETRpse/i5Jh5b8t
	 gvVdr5VZuesDagVcpGeP0Hsdhen6KQaHVi/nB8X5JloNyzv4OmWs6MBqy2SPYTw94hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875303;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=DHLCyer3NMbnUImfv2jLg+Ab4NwoDHTsaPdhl543wek=;
	b=BALg0PehzSnr4+e0lwx5SaDsQNarPCWZRwZ0f1EVtf0Txm2As1HQ5ytWyHGBQBotR8va
	 24pY6Q+9r17Zpxcsme2IrRvC7uPCej+QQ12MhfH9QxRaz6y9VTnjkpbXRLFdzeofhQZVP
	 F7Tg8qXsD6bR+akgDQNFp8YWW1Owi5hMGpJPOyoT+xHmeubAcbFGEx3XmYQ0gBroihPi+
	 feftCinuB/RBHZX5PrWlBTv17cfhO6JKAgwA8zG7ngi9lsBCJvZFn4hlYwnDC7FpGYG2w
	 ZTKCajhSHTu62PW5nWWrCeXeysBW1U6BkPaHHdGvPPyRTkg8LrD+Z9FPOagVCZGzpqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDLl43z6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C396074F92;
	Mon, 21 Dec 2026 17:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oDLl43z6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D64D51F000DA;
	Mon, 21 Dec 2026 17:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875302;
	bh=DHLCyer3NMbnUImfv2jLg+Ab4NwoDHTsaPdhl543wek=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDLl43z6rmbKMpcDf/ZnfBfzX9i9MHJEIEZ/roWPS4lGflB1Hgz9RqMiK/Xc1Qjjz
	 Z6hflhFjeK9o095+bOoHiva1cYFWz2FA4HfYSM06a8q0jjXzKwATBkKVbG5yLA5CJN
	 EBk3KKfeEImej12KHFntm0FMdojQHKKiaiddJadI88xphCe6bPI+tBaMJVF7H0Z5BA
	 6xCq0ydI2E4uA8FkUZNaSm4YndSP44MpLGW7fHqCw2eRfricGd/cX28LleSW2xq6pO
	 4/7kZnk89xVmo7psQtL528AUlcvzBqTouCL3LvrCTjTPhB3+0xIDOSR26oImgcXgGB
	 3TB+R8Pz2Qgjw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Luis Henriques <luis@igalia.com>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/fuse: check that fusectlfs is mounted
Date: Mon, 21 Dec 2026 12:07:40 -0500
Message-ID: <20261221171316.1184659-1145-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Luis Henriques <luis@igalia.com>

[ Upstream commit f8c36bf9a9e5c6910be12905359a4403091978ea ]

The control filesystem for FUSE needs to be mounted for the fusectl_test to
be successfully run.  Skip the test is that is not the case.

Signed-off-by: Luis Henriques <luis@igalia.com>
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Backport review: "selftests/fuse: check that fusectlfs is mounted"
(upstream f8c36bf9a9e5c), local tree v7.3.6

**Verdict: YES.** The test is in this tree and fails for a reason
unrelated to the kernel. The fix changes only test code, is 8 lines, and
applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Prefix `selftests/fuse:`. Verb "check". It makes the
  fusectl test skip when the FUSE control filesystem is not mounted.
- **1.2 Tags.**
  - Author: Luis Henriques (Igalia).
  - Reviewed-by: Amir Goldstein.
  - Signed-off-by: Miklos Szeredi, the FUSE maintainer.
  - No Fixes:, Reported-by:, Link: or Cc: stable tags.
- **1.3 Body.** The test needs fusectl mounted to run, so it should skip
  when fusectl is missing. The current failure mode is a test FAIL, not
  a kernel failure.
- **1.4 Hidden fix?** Yes, a test-correctness fix. The test already
  tries to skip in this case, but its check never catches it (see 2.3).

## Phase 2: The diff

- **2.1 Scope.** One file,
  `tools/testing/selftests/filesystems/fuse/fusectl_test.c`, +8/-1, all
  in `TEST_F(fusectl, abort)`. It changes only test code.
- **2.2 Before and after.**
  - Before: the test builds `/sys/fs/fuse/connections/<dev>/abort` and
    runs `ASSERT_EQ(0, access(...))`. If fusectl is not mounted, the
    assert fails and the test reports FAIL.
  - After: it first checks for `FUSECTL_MOUNTPOINT/<dev>`. If that is
    missing it calls SKIP, then builds the abort path with `snprintf` as
    before. It also replaces the hard-coded path with the existing
    `FUSECTL_MOUNTPOINT` macro.
- **2.3 Why the existing check misses this.** FIXTURE_SETUP already has
  `if (access(FUSECTL_MOUNTPOINT, F_OK)) SKIP(...)` (lines 68-69). That
  check is useless for this case:
  - `fs/fuse/inode.c:2122` always creates `/sys/fs/fuse/connections`
    with `sysfs_create_mount_point()` once fuse is loaded, so the
    directory exists whether or not fusectl is mounted.
  - `fuse_ctl_add_conn()` (`fs/fuse/control.c:251`) only creates the
    per-connection directory when `fuse_control_sb` is set, i.e. when
    fusectl is mounted.
  - Result: with fuse loaded and fusectl unmounted, setup passes and the
    test hard-fails.
- **2.4 Quality and risk.** The fix is obviously correct. There is no
  kernel runtime risk. One small side effect: if fusectl is mounted but
  the connection directory is missing (which would be a kernel bug), the
  test now SKIPs instead of failing. Minor.

## Phase 3: Git history

- **3.1 Blame.** Both the setup check and the hard-coded path come from
  1a7b13781b0d4 ("selftests: filesystems: Add functional test for the
  abort file in fusectl", Chen Linxuan). That commit is in this tree.
- **3.2 Fixes: tag.** None to follow. Logically this fixes
  1a7b13781b0d4, which is present here.
- **3.3 File history and series.**
  - Local history of the directory: 1a7b13781b0d4, e6fbd1759c9ec,
    9acb102522b92, 60dbcce1567f6.
  - Upstream, this is patch 3/8 of "fuse: caches documentation and
    testing" (v5).
  - Patch 2/8, 1ee5d3698ee66 (fuse3 conversion), only touches `Makefile`
    and `fuse_mnt.c`, not this file.
  - Upstream `fusectl_test.c` at f8c36bf9a9e5c~1 is identical to the
    local file (the diff was empty).
- **3.4 Author.** Luis Henriques contributes regularly to fs/fuse (for
  example 5a6baf2046105, b4909ae8d4e95). The maintainer applied the
  patch.
- **3.5 Dependencies.** None. `git apply --check` succeeds on v7.3.6.

## Phase 4: Mailing list

- **4.1 Submission.** `b4 dig` matched [RFC PATCH v5 3/8] at
  https://patch.msgid.link/20261001164916.15311-4-luis@igalia.com. The
  series went through v1 to v5, and v5 is what was applied. Miklos
  replied "Applied, thanks." The thread has 10 messages and no
  objections.
- **4.2 Recipients.** Miklos Szeredi, Amir Goldstein, Chen Linxuan (the
  test's author), Shuah Khan, linux-kselftest, fuse-devel.
- **4.3 Bug report.** None. The cover letter says the changes since v4
  came mostly from Amir's review.
- **4.4 Series.** The other 7 patches are documentation and new tests
  (features). This patch stands alone.
- **4.5 Stable discussion.** No mention of stable anywhere in the
  thread.

## Phase 5: Code reach

- **5.1-5.4** Only `TEST_F(fusectl, abort)` changes. kselftest runs it
  through `TARGETS += filesystems/fuse`
  (`tools/testing/selftests/Makefile:48`) and `TEST_GEN_PROGS :=
  fusectl_test`. No kernel code path is involved.
- **5.5** The same mistake (checking the always-present sysfs mount
  point) appears only in this test.

## Phase 6: Local tree

- **6.1** The buggy test code exists here: v7.3.6 has fusectl_test.c
  from 1a7b13781b0d4.
- **6.2** The patch applies cleanly.
- **6.3** f8c36bf9a9e5c is not in the tree. Upstream has no later
  commits touching this file and no commits referencing it.

## Phase 7: Subsystem

- **7.1** FUSE kselftests. Peripheral: test-only.
- **7.2** The FUSE selftests are actively developed.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Anyone running kselftests on 7.3.y, for
  example stable CI, with fuse available but fusectl not mounted. That
  is typical of minimal rootfs or CI images.
- **8.2 Trigger.** Deterministic in that environment.
- **8.3 Severity.** LOW. It is a false test FAIL, which is noise for
  stable regression testing.
- **8.4 Risk versus benefit.** Small benefit (cleaner stable selftest
  results), essentially zero risk (test-only, 8 lines).

## Phase 9: Synthesis

**For backporting:**
- Fixes a real, deterministic false failure in a test this tree ships.
- The setup check meant to catch this case cannot work.
- Small, test-only, reviewed by Amir and applied by the FUSE maintainer.
- Applies cleanly with no dependencies.

**Against:**
- It does not fix kernel behavior.
- It arrived as part of a feature series.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS |
| 2. Fixes a real bug | PASS (a test bug) |
| 3. Important issue | FAIL in the strict sense (low severity), but test
fixes are routinely taken |
| 4. Small and contained | PASS (+8/-1) |
| 5. No new features | PASS |
| 6. Applies to this tree | PASS |

**Exception category:** close to a build/test-infrastructure fix.
Selftest fixes that turn a false FAIL into a SKIP are regularly taken
into stable so stable test runs stay accurate.

## Verification

- [Phase 1] Read the upstream commit f8c36bf9a9e5c: tags are Reviewed-by
  Amir Goldstein plus Signed-off-by Luis Henriques and Miklos Szeredi;
  no Fixes/Reported-by/Link.
- [Phase 2] Read the local `fusectl_test.c`: the setup check at lines
  68-69 only tests `/sys/fs/fuse/connections`.
- [Phase 2] `fs/fuse/inode.c:2122`: `sysfs_create_mount_point(fuse_kobj,
  "connections")`, so the directory always exists once fuse is loaded.
- [Phase 2] `fs/fuse/control.c:251`: per-connection directories are
  created only when `fuse_control_sb` is set (fusectl mounted).
- [Phase 3] `git blame`: lines 68-69 and 109 come from 1a7b13781b0d4.
- [Phase 3] `git describe --contains 1a7b13781b0d4` returned `fuse-
  update-6.18`. I did not pin the exact first release beyond that tag,
  but the commit is in this tree.
- [Phase 3] `git show 1ee5d3698ee66 --stat`: the preceding series patch
  does not touch `fusectl_test.c`.
- [Phase 3] `git diff HEAD f8c36bf9a9e5c~1 -- fusectl_test.c`: empty, so
  the file is identical to upstream's parent.
- [Phase 3] `git apply --check`: succeeds on v7.3.6.
- [Phase 3] `git merge-base --is-ancestor f8c36bf9a9e5c HEAD`: not in
  the tree.
- [Phase 4] `b4 dig -c` / `-a` / `-m`: found RFC v5 3/8, series v1 to
  v5; the 10-message thread has only "Applied, thanks." from Miklos, and
  grep found no "stable" in it.
- [Phase 5] `tools/testing/selftests/Makefile:48` includes
  `filesystems/fuse`; the fuse Makefile builds `fusectl_test`.
- [Phase 6] `git log f8c36bf9a9e5c..origin/master -- fusectl_test.c` is
  empty, and a grep for commits referencing the sha found nothing: no
  follow-ups or reverts.
- UNVERIFIED: I did not run the test on a system without fusectl
  mounted. The FAIL-instead-of-SKIP behavior is inferred from the code
  paths above.

**YES**

 tools/testing/selftests/filesystems/fuse/fusectl_test.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/filesystems/fuse/fusectl_test.c b/tools/testing/selftests/filesystems/fuse/fusectl_test.c
index 0d1d012c35eda..b828173c01bd2 100644
--- a/tools/testing/selftests/filesystems/fuse/fusectl_test.c
+++ b/tools/testing/selftests/filesystems/fuse/fusectl_test.c
@@ -106,8 +106,15 @@ TEST_F(fusectl, abort)
 	char path_buf[PATH_MAX];
 	int abort_fd, test_fd, ret;
 
-	sprintf(path_buf, "/sys/fs/fuse/connections/%d/abort", self->connection);
+	snprintf(path_buf, PATH_MAX, "%s/%d", FUSECTL_MOUNTPOINT,
+		 self->connection);
+	if (access(path_buf, F_OK) != 0)
+		SKIP(return,
+		     "fusectl doesn't seem to be mounted: %s",
+		     strerror(errno));
 
+	snprintf(path_buf, PATH_MAX, "%s/%d/abort", FUSECTL_MOUNTPOINT,
+		 self->connection);
 	ASSERT_EQ(0, access(path_buf, F_OK));
 
 	abort_fd = open(path_buf, O_WRONLY);
-- 
2.53.0

