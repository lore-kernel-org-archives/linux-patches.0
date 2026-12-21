Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875050;
	b=sKZbAKzpRSnuIFnXKUDXsp41vkIoCd1n1+O/wxjQKTG0/V12UlxaxgZKGnzF1kbUaBZu
	 rJbSy/sDRnK9+wPd7h5M+u5VD1V+KBJp+z3zpmjVTtgASJZAz3po8aCyzi/WkY0VHnnNu
	 1Y8R+FV26Dx3yb9lmVXU4mAmX1vvHl+c1zET6zYQ623veWkBslg5pJ4eZ2gmqwQoqvV+M
	 +WzCnHCQhxrMeGUnQov3UjcRjvn4p/PSOoPPND+3FUYO2BGuVXdT2NcU+HVqUhVByjbXT
	 3XO0mk6InX8S1jLa/q8r643Q861W90jXV7Undr2YmNJ3wQPMdUyGzmv1c6kp1kzO/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=moN77sNwRC+bD/mWlX24e1xszy4ZhQDnS7QMvmycSMA=;
	b=WYwZf4w2TLptqOcBtj9f9MjmcacKMsavBx9HKgQBP4SDn7d0kW6H39p1P1zNAqePzuOw
	 XE0ftyuXOyoa6YrIxsPBvaFeFfan8IGh35N7LRG0NrKX0SJVzHoKspHYyUtYdmaQSYKVc
	 yOituXh24FspWN7zjEUoxLrOnKOalZMcJi1L7Ee+qPB4l59+oV9kLWRzBRDF567H0f3Ym
	 ddGyVs6HqGf/h5Ec/I8OAnjDKBYzQJd1/v2fqeV8TgApou+GHOgSkU+tz7vZppC7B2LFC
	 lXjb0enVzvXTV9E3cBDwEDe0dUiOZ7sGkUE26in2IX4x/KngKTmYGliR341heR2DwtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHVDykWM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FD260C9813;
	Mon, 21 Dec 2026 17:44:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHVDykWM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB1671F000DA;
	Mon, 21 Dec 2026 17:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875050;
	bh=moN77sNwRC+bD/mWlX24e1xszy4ZhQDnS7QMvmycSMA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dHVDykWMA7F9407bs2wdDycQaGrxUjkUWPM0tfPfdw3gsS05li6d6rON3oiz/+Jyz
	 Am0Yjz0Gp7jXQhy6iCqqlI9RP1+/qWedFydR6ZI/Q4uSvGG8muidl4aeCyOKq2pNBq
	 WXNS1kXm0SCdnS4fIP5QgaF8CX7XVhdN+My0QLxy2dvHwF3OHoudnYg+lQSVfaMHc9
	 3B9xq5ATPhmkEkHQEVFnnwysa7NnnH2x2uH6/ENSUFjeY1l3lRDnQP1quagQ0HxgCs
	 1oEhQq56AYItXYVkQ9d32yeZOfeQvGs14dcPw8LSfAJ6Womm3v1GgONRpyEYdEKLw3
	 FXoAm3/Ijh3rQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kir Kolyshkin <kolyshkin@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/cgroup: test cgroup.kill with an exited thread group leader
Date: Mon, 21 Dec 2026 12:05:27 -0500
Message-ID: <20261221171316.1184659-1012-sashal@kernel.org>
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

From: Kir Kolyshkin <kolyshkin@gmail.com>

[ Upstream commit 3cf2ab17d1ede9d143b7be115e0dd30545050eaf ]

Add two tests for cgroup.kill and a process whose thread group leader
has exited while another thread is still running:

 - test_cgkill_exited_leader kills the cgroup the process is in;
 - test_cgkill_exited_leader_migrated moves the remaining thread to
   another cgroup, where the process is not listed in cgroup.procs, and
   kills that cgroup.

Both check that the cgroup is no longer populated afterwards.

Signed-off-by: Kir Kolyshkin <kolyshkin@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 3cf2ab17d1ede be backported to 7.3.y? Analysis of the
cgroup.kill exited-leader selftest

**Short answer: yes.** This tree is v7.3.6. The commit adds the
regression tests for a cgroup.kill container-escape bug, and both kernel
fixes for that bug are already in this tree. It is test-only code,
applies cleanly, and compiled here without warnings. I did not run the
two tests.

## Phase 1: Commit message

- **1.1 Subject.** `selftests/cgroup:`, verb "test". It adds two
  cgroup.kill tests for a process whose thread group leader has exited
  while another thread keeps running.
- **1.2 Tags.** `Signed-off-by: Kir Kolyshkin` (author) and `Signed-off-
  by: Tejun Heo` (cgroup maintainer). There are no Fixes:, Reported-by:,
  Tested-by: or Link: tags. In the thread, Tejun added `Cc: stable #
  v5.14+` to patch 1 (the kernel fix) only, not to this patch.
- **1.3 Body.** It describes two tests:
  - `test_cgkill_exited_leader` kills the process's own cgroup.
  - `test_cgkill_exited_leader_migrated` moves the surviving thread to a
    cgroup where `cgroup.procs` is empty, then kills that cgroup.

  Both tests check that the cgroup ends up with `populated 0`.
- **1.4 Hidden fix?** No. This is test code only. It is patch 2/2 of a
  series whose patch 1 is a security-relevant kernel fix.

## Phase 2: Diff

- **2.1 Scope.** One file, `tools/testing/selftests/cgroup/test_kill.c`,
  +158/−0. It adds three includes, the helpers `sleep_forever()`,
  `exit_leader_fn()` and `wait_for_zombie_leader()`, the two tests, and
  two entries in the `tests[]` table.
- **2.2 Flow.**
  - `exit_leader_fn()` uses `clone(CLONE_THREAD…)` to start a thread,
    then calls `SYS_exit`, which ends only the leader.
  - The test waits until `/proc/<pid>/stat` shows `) Z `, writes
    `cgroup.kill`, and waits for `populated 0`.
  - The migrated variant moves the process with `cg_enter(dst, pid)`.
    That moves only the live thread, because the exiting leader is
    skipped. It then checks that `dst` has an empty `cgroup.procs`
    before killing it.
- **2.3 Bug category.** None in the kernel. This is regression coverage
  for "cgroup.kill does not kill a process with an exited leader" (the
  container-escape bug).
- **2.4 Quality.** The code is self-contained and the cleanup paths are
  correct (SIGKILL and wait on the pid, destroy the cgroups). It cannot
  affect kernel runtime.

## Phase 3: Git history

- **3.1 Blame.** `test_kill.c` came from 85e3b86ed0b7e ("tests/cgroup:
  test cgroup.kill", v5.14). The previous test in the file,
  3f4b7d1a49c5c (the clone3 test), is already in v7.3.
- **3.2 Fixes: tag.** None. The kernel commits under test are:
  - da13e0e72a732, "cgroup: fix cgroup.kill for exited thread group
    leader". Its backport, **d148bc1f49ac7, is in v7.3.6**.
  - 5f4a3f743acc9, "cgroup: don't kill migrated processes through their
    exiting threads". Its backport, **91139c72c3e07, is in v7.3.6**.
- **3.3 Related commits.** This commit is the newest change to
  `test_kill.c` on `an/linus-next`, `all-next` and `fixes-next`, so
  there are no follow-up fixes to the test. In this tree,
  `HEAD..an/linus-next` for `test_kill.c` is exactly this +158 lines.
- **3.4 Author.** Kir Kolyshkin is a runc/crun maintainer and also wrote
  patch 1. Tejun Heo applied both patches.
- **3.5 Dependencies.** The test uses `cg_run_nowait`,
  `proc_read_strstr`, `cg_read_strcmp_wait`, `cg_enter` (all in
  `lib/include/cgroup_util.h`) and `wait_for_pid` (in `pidfd/pidfd.h`).
  All of them exist in this tree. `git apply --check` passes, and the
  patched file compiled cleanly with the selftest CFLAGS (`-Wall
  -pthread -D_GNU_SOURCE=`).

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` finds `20261018-cgroup-kill-exited-
  leader-v1-2-c71ad94c20cc@gmail.com`, which is v1 2/2 and the only
  revision. The cover letter says the tests "fail without the fix" and
  that they were run 30 times on v7.3-rc7.
- **4.2 Reviewers.** The patch went to Tejun, Johannes, Michal Koutný,
  Shakeel, Roman, Christian Brauner, Shuah, Eric Biederman, Oleg, and
  the cgroups, LKML and kselftest lists. Oleg acked patch 1.
- **4.3 Bug report.** The issue was found in crun. Per patch 1, a
  process inside a container can survive the container being killed.
- **4.4 Series.** 2/2. Patch 1 and the follow-up from Oct 23 are both
  already in this tree. Tejun replied "Applied 1-2 to
  cgroup/for-7.4-fixes", so the test went in through the fixes branch.
- **4.5 Stable discussion.** Explicit `Cc: stable` exists only on patch
  1. There were no objections to the test.

## Phase 5: Code semantics

- **5.1–5.3.** The new test functions are called only from the test
  program's `main()` loop. In the kernel they exercise
  `__cgroup_kill()`.
- **5.4.** In this tree, `__cgroup_kill()` iterates with
  `CSS_TASK_ITER_THREADED` and uses `send_sig()`, which is the final
  mainline state. The live thread gets SIGKILL, which takes down the
  whole group. `task_can_queue_signal()` exists in `kernel/signal.c` and
  drops a signal sent to the exiting leader. Both scenarios should
  therefore pass here.
- **5.5.** Its sibling regression test, `test_cgkill_clone_into_killed`,
  is already in this tree.

## Phase 6: Local tree

- **6.1.** The kernel bug was present from v5.14 and is fixed in v7.3.6.
  The test file exists in this tree.
- **6.2.** The patch applies cleanly.
- **6.3.** Both kernel fixes are present. The tests are not.

## Phase 7: Subsystem

- **7.1.** cgroup selftests, which are a test peripheral, covering a
  kernel interface that container runtimes depend on.
- **7.2.** cgroup is actively developed.

## Phase 8: Impact and risk

- **8.1–8.3.** There is no runtime impact on users. The benefit is that
  kselftest users and CI systems running 7.3.y can detect any regression
  of a security-relevant fix that was already backported.
- **8.4.** Risk is essentially zero (userspace test only). The benefit
  is moderate: regression coverage for a container-escape fix shipped in
  this stable series.

## Phase 9: Synthesis

**For:**
- It accompanies two security-relevant fixes that are already in v7.3.6.
- It applies cleanly and compiled without warnings.
- It is userspace-only, so it carries no kernel risk.
- The maintainer applied it through the fixes branch.
- An earlier regression test in the same file is already present.

**Against:**
- It is not itself a bug fix.
- It does not carry an explicit `Cc: stable` (only patch 1 does).

**Stable rules:**

| Criterion | Result |
|---|---|
| 1. Correct | PASS |
| 2. Real bug | PASS, as coverage for a real bug |
| 3. Important | PASS by association (container escape) |
| 4. Small | PASS (+158, test only) |
| 5. No new features | PASS (new tests, no kernel API) |
| 6. Applies | PASS |

**Exception category:** selftest for a fix already backported to this
tree, which stable routinely accepts.

## Verification

- [Phase 1] `git describe HEAD` gives v7.3.6. The Makefile says 7.3.6.
- [Phase 3] `git log an/linus-next -- test_kill.c` shows the upstream
  commit is 3cf2ab17d1ede, and it is the newest change to the file.
- [Phase 3] `merge-base --is-ancestor`: da13e0e72a732 and 5f4a3f743acc9
  are NOT ancestors, but their backports d148bc1f49ac7 and 91139c72c3e07
  are in HEAD (confirmed by the `[ Upstream commit ]` lines from `git
  show`).
- [Phase 3] 3f4b7d1a49c5c and 0c893d170ff8e are already in the tree.
- [Phase 3] `grep` confirmed the helpers are present in `cgroup_util.h`
  and `pidfd.h`.
- [Phase 3] `git apply --check` passes. gcc compiled the file with
  `-Wall -pthread -D_GNU_SOURCE=` with no warnings or errors.
- [Phase 4] `b4 dig -a`: v1 2/2, the only revision.
- [Phase 4] Thread mbox: Tejun wrote "Applied 1-2 to
  cgroup/for-7.4-fixes", with Cc: stable added to patch 1 only. The
  cover letter says the tests fail without the fix.
- [Phase 5] `__cgroup_kill()` in this tree uses `CSS_TASK_ITER_THREADED`
  plus `send_sig()`, matching mainline. `task_can_queue_signal()` exists
  in `kernel/signal.c`.
- **UNVERIFIED:** I did not run the tests on a v7.3.6 kernel. The pass
  expectation is inferred from the matching kernel code.

**YES**

 tools/testing/selftests/cgroup/test_kill.c | 158 +++++++++++++++++++++
 1 file changed, 158 insertions(+)

diff --git a/tools/testing/selftests/cgroup/test_kill.c b/tools/testing/selftests/cgroup/test_kill.c
index bac1ddd8cb948..756bc7193d4b3 100644
--- a/tools/testing/selftests/cgroup/test_kill.c
+++ b/tools/testing/selftests/cgroup/test_kill.c
@@ -2,10 +2,13 @@
 
 #include <errno.h>
 #include <linux/limits.h>
+#include <sched.h>
+#include <signal.h>
 #include <stdbool.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
+#include <sys/syscall.h>
 #include <sys/types.h>
 #include <sys/wait.h>
 #include <unistd.h>
@@ -315,6 +318,159 @@ static int test_cgkill_clone_into_killed(const char *root)
 	return ret;
 }
 
+static int sleep_forever(void *arg)
+{
+	for (;;)
+		pause();
+	return 0;
+}
+
+/*
+ * Start a thread and exit the main thread only, leaving behind a zombie
+ * thread group leader with a live thread.
+ */
+static int exit_leader_fn(const char *cgroup, void *arg)
+{
+	const size_t stack_size = 64 * 1024;
+	char *stack = malloc(stack_size);
+
+	if (!stack)
+		return EXIT_FAILURE;
+
+	if (clone(sleep_forever, stack + stack_size,
+		  CLONE_VM | CLONE_FS | CLONE_FILES | CLONE_SIGHAND |
+		  CLONE_THREAD | CLONE_SYSVSEM, NULL) < 0)
+		return EXIT_FAILURE;
+
+	syscall(SYS_exit, 0);
+	return EXIT_FAILURE;
+}
+
+static int wait_for_zombie_leader(pid_t pid)
+{
+	int i;
+
+	for (i = 0; i < 100; i++) {
+		if (!proc_read_strstr(pid, false, "stat", ") Z "))
+			return 0;
+		usleep(10000);
+	}
+
+	return -1;
+}
+
+/*
+ * Test that cgroup.kill kills a process whose thread group leader has
+ * already exited while its other threads are still running.
+ */
+static int test_cgkill_exited_leader(const char *root)
+{
+	int ret = KSFT_FAIL;
+	char *cgroup = NULL;
+	pid_t pid = -ESRCH;
+
+	cgroup = cg_name(root, "cg_test_exited_leader");
+	if (!cgroup)
+		goto cleanup;
+
+	if (cg_create(cgroup))
+		goto cleanup;
+
+	pid = cg_run_nowait(cgroup, exit_leader_fn, NULL);
+	if (pid < 0)
+		goto cleanup;
+
+	if (wait_for_zombie_leader(pid))
+		goto cleanup;
+
+	if (cg_read_strcmp(cgroup, "cgroup.events", "populated 1\n"))
+		goto cleanup;
+
+	if (cg_write(cgroup, "cgroup.kill", "1"))
+		goto cleanup;
+
+	if (cg_read_strcmp_wait(cgroup, "cgroup.events", "populated 0\n"))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	if (cgroup)
+		cg_destroy(cgroup);
+	free(cgroup);
+	return ret;
+}
+
+/*
+ * Test that cgroup.kill kills the threads of a process that were migrated
+ * to the cgroup after their thread group leader had exited, and so are
+ * not listed in its cgroup.procs.
+ */
+static int test_cgkill_exited_leader_migrated(const char *root)
+{
+	char *parent = NULL, *src = NULL, *dst = NULL;
+	int ret = KSFT_FAIL;
+	pid_t pid = -ESRCH;
+
+	parent = cg_name(root, "cg_test_exited_leader_migrated");
+	if (!parent)
+		goto cleanup;
+
+	src = cg_name(parent, "src");
+	if (!src)
+		goto cleanup;
+
+	dst = cg_name(parent, "dst");
+	if (!dst)
+		goto cleanup;
+
+	if (cg_create(parent) || cg_create(src) || cg_create(dst))
+		goto cleanup;
+
+	pid = cg_run_nowait(src, exit_leader_fn, NULL);
+	if (pid < 0)
+		goto cleanup;
+
+	if (wait_for_zombie_leader(pid))
+		goto cleanup;
+
+	/* The exiting leader stays behind, only the live thread is moved. */
+	if (cg_enter(dst, pid))
+		goto cleanup;
+
+	if (cg_read_strcmp(dst, "cgroup.events", "populated 1\n") ||
+	    cg_read_strcmp(dst, "cgroup.procs", ""))
+		goto cleanup;
+
+	if (cg_write(dst, "cgroup.kill", "1"))
+		goto cleanup;
+
+	if (cg_read_strcmp_wait(dst, "cgroup.events", "populated 0\n"))
+		goto cleanup;
+
+	ret = KSFT_PASS;
+
+cleanup:
+	if (pid > 0) {
+		kill(pid, SIGKILL);
+		wait_for_pid(pid);
+	}
+	if (dst)
+		cg_destroy(dst);
+	if (src)
+		cg_destroy(src);
+	if (parent)
+		cg_destroy(parent);
+	free(dst);
+	free(src);
+	free(parent);
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cgkill_test {
 	int (*fn)(const char *root);
@@ -324,6 +480,8 @@ struct cgkill_test {
 	T(test_cgkill_tree),
 	T(test_cgkill_forkbomb),
 	T(test_cgkill_clone_into_killed),
+	T(test_cgkill_exited_leader),
+	T(test_cgkill_exited_leader_migrated),
 };
 #undef T
 
-- 
2.53.0

