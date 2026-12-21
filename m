Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874693;
	b=GOlLEff3u3RkN/aUwkZRmHRKla+7rIJpqFkuZAtqts5lOtC2KTtRVPxI/PNBYPrcIQzu
	 KwX6USLXrcKyKbNUfrgv6H1c38prVWCT4crp++cJj46CzLnru7KdrLCgIsjjO1VD9kEjE
	 P6xXVdDSwA9Bt6uYb+XppBrkWbfztiIitmcwCcslV+fDYDm4YBNlVLs7pEMc3JI3L+9Mu
	 ULhsM92FEldmjvUzgOwoSGYfeGT44e4FxK6Tljdekm4lClMGWoKPs/xCFXXfItYnUvamF
	 CsJNHiNXoJLU62zHF6Q8n1mhsQOWXC/lVxX5lbDCxbvFD5YxoQ8d1UbGqS0m38b8NJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=ltlN+1bB2JCU6OJ/Rc/6QpRghQzhFSIx3MwQD+ihwps=;
	b=a+J7DOBCGU60TGXQsJdwyW/Dt735R4IsxgjJfX99wT5M8PvN8u5CzTT+LYmBPfyP3Fc7
	 ULZgu/+hc732UL2wd58cCGUeimE47AjYQDWi09hDi1owRQwiWzP0TvLevKJWnRIMEdiVw
	 psSazx8YzYlv1RGaEwKyIN5l9P1VrYGh/H9n9xY1Z87XEDs90BxFu/qlLLBX2DuKq7BuN
	 nmDiypaj0ewr+27ed598HNgn7ACKlsYg10rPAvqtIgCoSrw10QfHSdKcJ+NFD4IBXRbQL
	 83BrlAOZt2PrkWAWWkpMb1VLmtMbpesuLrEDl0Z0gVu80iEsYFHuHUX9tpcS0VepNlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnwfPVzr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1818606B984;
	Mon, 21 Dec 2026 17:38:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnwfPVzr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B85A1F008B3;
	Mon, 21 Dec 2026 17:38:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874693;
	bh=ltlN+1bB2JCU6OJ/Rc/6QpRghQzhFSIx3MwQD+ihwps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnwfPVzrjoykVuNl3WklAZ6S5+PouikuiidRAr1lw8kaIikvXq6PA799LPAH5ESPH
	 esQ1GXOvT5jgcDBnbH3CkNEJutl4ETL4JKucodFK8A1RwxgWyvAuYSIaBqPAbW6WpG
	 tIv4t3sSr+2b+2vSKkpPrMpi7VQIf5Fb2Ud5QEFFqhavo/8P/Gq4c/YG6AO5QMDvpr
	 T5XAVMkNfkEfUXIcneIYyfkJ4OWWK98xIlMmrnCDhVZ2RxVpJ6aFWQGPBkznC0u8SK
	 CEvDUzD73VthbvyofweCWyVMY84L+7AK2+lc66XQ2ISJalhJlOooBVEdyAylhF/Icq
	 oWC1lNDMq1cyw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	=?UTF-8?q?Michal=20Koutn=C3=BD?= <mkoutny@suse.com>,
	"T.J. Mercier" <tjmercier@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Tejun Heo <tj@kernel.org>,
	hannes@cmpxchg.org,
	mhocko@kernel.org,
	roman.gushchin@linux.dev,
	shakeelb@google.com,
	lizefan.x@bytedance.com,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: memcg: Don't close an uninitialized fd
Date: Mon, 21 Dec 2026 12:02:04 -0500
Message-ID: <20261221171316.1184659-809-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

[ Upstream commit 61c77b323c8da2ba6a35a4e50019e5f31f8729b8 ]

test_memcg_inotify_delete_file() and test_memcg_inotify_delete_dir()
jump to cleanup before the inotify fd is created when cg_name() or
cg_create() fails, and cleanup then closes whatever fd holds:

  test_memcontrol.c:1685:6: warning: variable 'fd' is used uninitialized whenever 'if' condition is true [-Wsometimes-uninitialized]

Initialize fd to -1.

Assisted-by: LLM
Signed-off-by: Sasha Levin <sashal@kernel.org>
Acked-by: Michal Koutný <mkoutny@suse.com>
Reviewed-by: T.J. Mercier <tjmercier@google.com>
Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 61c77b323c8da ("selftests: memcg: Don't close an uninitialized
fd") go into v7.3.6?

Yes. It is a 2-line, selftest-only fix. It removes a clang warning and a
real bug in the test's cleanup path. The buggy tests are in this tree
and the patch applies cleanly. The benefit is small and the risk is
close to zero.

## Phase 1: Commit message

- **1.1 Subject.** Record: [selftests: memcg] [Don't (= avoid)] [stop
  the inotify tests from closing an uninitialized fd]
- **1.2 Tags.** Record: Assisted-by: LLM; author SoB Sasha Levin; Acked-
  by Michal Koutný; Reviewed-by T.J. Mercier, who wrote the tests;
  Acked-by Shakeel Butt (memcg maintainer); SoB Tejun Heo (cgroup
  maintainer). There is no Reported-by, Link or Cc: stable. The
  submitted version had `Fixes: 2de27980e1d46` and Tejun dropped it when
  applying (see 4.1).
- **1.3 Body.** Record: In both functions, a failure in `cg_name()` or
  `cg_create()` jumps to `cleanup:`. That label runs `if (fd >= 0)
  close(fd)` with `fd` never set. Clang reports `-Wsometimes-
  uninitialized`.
- **1.4 Hidden fix?** Record: No, it says plainly what it fixes: an
  uninitialized variable plus a compiler warning.

## Phase 2: The diff

- **2.1** Record: One file,
  `tools/testing/selftests/cgroup/test_memcontrol.c`, 2 lines changed.
  It touches `test_memcg_inotify_delete_file()` and
  `test_memcg_inotify_delete_dir()`. Scope is a surgical change to a
  single file.
- **2.2** Record:
  - Before: `int fd, wd;` with `fd` left uninitialized. An early `goto
    cleanup` makes `close()` act on stack garbage. If the garbage is ≥
    0, the test closes an fd it never opened, which could even be
    stdout.
  - After: `fd = -1`, so the `fd >= 0` guard skips the `close()`.
- **2.3** Record: An initialization bug: an uninitialized local used in
  an error path, which is undefined behavior.
- **2.4** Record: The fix is obviously correct. It matches what other
  functions in the same file already do (`fd = -1` at lines 775 and
  930). It cannot cause a regression.

## Phase 3: Git history

- **3.1** Record: `git blame` puts both declarations in 2de27980e1d46
  ("selftests: memcg: Add tests for IN_DELETE_SELF and IN_IGNORED").
  That commit first shipped in v7.1-rc1 and is an ancestor of v7.3.
- **3.2** Record: The dropped Fixes: target is 2de27980e1d46, and it is
  in this tree. No other fix for these two functions landed between it
  and HEAD.
- **3.3** Record: Recent history of the file has no prerequisite.
  0515089418d06 is an older, separate fix (`fd = -1` in
  `test_memcg_reclaim()`, 2024) and is already in this tree. The patch
  stands alone.
- **3.4** Record: The author is the stable maintainer. It was reviewed
  by the author of the tests and acked by the memcg maintainer.
- **3.5** Record: No dependencies. `git apply --check` against v7.3.6
  succeeds.

## Phase 4: Mailing list

- **4.1** Record: `b4 dig` found the submission at
  https://patch.msgid.link/20261011223358.2327625-9-sashal@kernel.org, a
  single version. Tejun replied: "Applied to cgroup/for-7.4 with the
  subject capitalized and the Fixes tag dropped." He gave no reason.
  That is a mild signal he did not see it as urgent, but it is not a NAK
  and says nothing about stable.
- **4.2** Record: Recipients included the cgroup and memcg maintainers,
  Shuah Khan, Greg, T.J. Mercier, Amir Goldstein, cgroups@, linux-mm@
  and linux-kselftest@. Three people gave Ack/Review tags.
- **4.3** Record: No separate bug report; it was found from the clang
  warning.
- **4.4** Record: The message id (`-9-`) suggests a batch, but the patch
  was sent and applied standalone. It needs nothing else from that
  batch.
- **4.5** Record: No stable discussion of this patch was found in the
  thread.

## Phase 5: Semantics

- **5.1–5.3** Record: Only the two test functions change. `cg_name()` is
  a `malloc`, and `cg_create()` is a `mkdir(cgroup, 0755)`.
- **5.4** Record: `main()` runs every test in the same process, with no
  fork. `mkdir` fails with EEXIST when an earlier test leaves
  `memcg_test_0` behind, or with EACCES when the run lacks permission.
  Either way, closing a garbage fd can disturb later tests in the same
  run.
- **5.5** Record: The sibling tests in this file already use `fd = -1`.
  This change makes the two inotify tests match.

## Phase 6: This tree

- **6.1** Record: The tree is v7.3.6, and both functions still have `int
  fd, wd;` (lines 1681 and 1726). The bug exists here because it came in
  with v7.1-rc1.
- **6.2** Record: Applies cleanly.
- **6.3** Record: Upstream 61c77b323c8da (first in v7.4-rc1) is not in
  this tree, and no other fix for these two tests is.

## Phase 7: Subsystem

- **7.1** Record: kselftests for cgroup/memcg. PERIPHERAL: test code
  only, no kernel code.
- **7.2** Record: The selftests are actively maintained, with many
  changes in v7.3..v7.4.

## Phase 8: Impact and risk

- **8.1** Record: Affects people who build the cgroup selftests,
  especially with `LLVM=1` (the warning), and who run `test_memcontrol`
  (the bug).
- **8.2** Record: Triggered when `malloc` or `mkdir` fails inside those
  tests, for example a leftover cgroup or missing permission. It is
  uncommon.
- **8.3** Record: Undefined behavior in a test (closing a random fd)
  plus a compiler warning. Not a build failure, since the Makefile uses
  `-Wall` without `-Werror`. Severity: LOW.
- **8.4** Record: Benefit is low (a clean clang build and correct test
  cleanup). Risk is essentially zero (2 initializers in userspace test
  code). The trade-off is favorable.

## Phase 9: Synthesis

**For backporting:**
- Real undefined behavior in code that exists in this tree.
- It falls in the build-warning exception.
- Two lines, reviewed and acked by the memcg maintainers and the author
  of the tests.
- Clean apply, no dependencies, and no kernel code touched.

**Against:**
- Low severity.
- The maintainer dropped the Fixes: tag and queued it for 7.4 instead of
  the 7.3 fixes branch.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (it is trivially verifiable,
   matches the file's existing pattern, and has upstream review).
2. Fixes a real bug: PASS (an uninitialized fd passed to `close()`,
   flagged by the compiler).
3. Important issue: FAIL in the crash/corruption sense. It is covered by
   the build-warning exception instead.
4. Small and contained: PASS (2 lines).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS.

**Exception category:** a fix for a compiler warning, in selftests.

**Decision:** This is a harmless, correct fix for code that is in
v7.3.y, with no regression risk and no dependencies. The dropped Fixes:
tag is a weak signal against, not a rejection. The tests this fixes ship
in this tree.

## Verification
- [Phase 1] Read the full commit message of 61c77b323c8da on
  origin/master. The tags are as listed above, with no Fixes, Reported-
  by or Cc: stable.
- [Phase 2] Read both functions in v7.3.6 (lines 1677–1765). The
  `cleanup:` label runs `if (fd >= 0) close(fd)` and `fd` is
  uninitialized on the `cg_name()`/`cg_create()` failure paths.
- [Phase 3] `git blame` confirmed lines 1677–1690 come from
  2de27980e1d46. `git describe --contains` places it in v7.1-rc1, and
  `merge-base --is-ancestor` confirmed it is in v7.3.
- [Phase 3] Confirmed 0515089418d06 is a different function
  (`test_memcg_reclaim`) and is already in this tree.
- [Phase 3] `merge-base --is-ancestor` showed 61c77b323c8da is not in
  HEAD and is in v7.4-rc1.
- [Phase 4] `b4 dig -c` found the submission. The saved thread shows
  acks from Michal Koutný and Shakeel Butt and a review from T.J.
  Mercier. Tejun's reply says he applied it to cgroup/for-7.4 "with the
  subject capitalized and the Fixes tag dropped". No stable mention or
  objection appears in the thread.
- [Phase 5] `cg_create()` is `mkdir(cgroup, 0755)` and `cg_name()` is a
  `malloc`. `main()` runs every test in-process with no fork.
- [Phase 5] `git grep` showed other functions in the same file already
  use `fd = -1`.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream patch succeeded.
- [Phase 8] The cgroup selftests Makefile uses `CFLAGS += -Wall
  -pthread` with no `-Werror`, so this is a warning, not a build break.
- UNVERIFIED: why Tejun dropped the Fixes: tag (he gave no reason). Also
  unverified: whether the stack garbage is ≥ 0 in practice on a given
  compiler, so the actual runtime effect is not demonstrated.

**YES**

 tools/testing/selftests/cgroup/test_memcontrol.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_memcontrol.c b/tools/testing/selftests/cgroup/test_memcontrol.c
index 0ed82347044ed..047d487f6dd57 100644
--- a/tools/testing/selftests/cgroup/test_memcontrol.c
+++ b/tools/testing/selftests/cgroup/test_memcontrol.c
@@ -1678,7 +1678,7 @@ static int test_memcg_inotify_delete_file(const char *root)
 {
 	int ret = KSFT_FAIL;
 	char *memcg = NULL;
-	int fd, wd;
+	int fd = -1, wd;
 
 	memcg = cg_name(root, "memcg_test_0");
 
@@ -1723,7 +1723,7 @@ static int test_memcg_inotify_delete_dir(const char *root)
 {
 	int ret = KSFT_FAIL;
 	char *memcg = NULL;
-	int fd, wd;
+	int fd = -1, wd;
 
 	memcg = cg_name(root, "memcg_test_0");
 
-- 
2.53.0

