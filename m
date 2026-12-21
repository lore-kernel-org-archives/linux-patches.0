Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873942;
	b=0Ow10/ClCzTfgAubj0Jho5F9gIpDmtD8GNamonGMj63M2ZvdzLgyTc1+SeSW46hE9iIU
	 xrD/RjVjdjTCdRyqM/SvH4hG5+n5KG7oxT/ePalpZzNS+hPE8etdmZzxaKYLrzaP9AcGa
	 y42Udqo8thrUVs7O3Yl7I+Pj/+gOvad6+O4RtYkPAwnsThPsHtRh+JvAGEjNecAFWooTf
	 fFw2WkZ+U+NhKxZSSDxXNB2tmbJc6sT29enlCDY3WPI30mCvIkLNI8mi/qvd/J8W62Ehw
	 EDuaNDr+LyPy6FecpllPgDvHCpCTfknXwm+pOfzUa4P09iBYqICo/qpdims8QicQ10Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=pUH/mXcpPPqC1VCgWITxLI0U1c4P1ob42e+Y7Yxehwk=;
	b=lhs5SHjzRKM6et/Ft8+CWB23jlpZF4sLTl9uXQxH+zmfw/0Co0vmIuivjzaro2lort6D
	 oHSDBFWo+FK3tW8shxQciqO/KcIIl/1QDKtN40k5XUB77+buN3JEQyjMi98rgZcVYsq9Y
	 fwX6cMul+MP/AoKTsTqxggde1zLZsDC1qq5JVdh8+58xDW8HANQydx8a4dphkNdChT3a/
	 uqxyMGjzVuz8rWLxOBe/VnXa/tbyHDj0OOnalr94I6vsKMj1EqNWjUKuzb41sNs9GC9C4
	 P68C3UvXekYc2T+qp057IXEfrUqiz9Dz7XtntAaJ0f5/wtXbyGr6nzv9JSZlw8GxrCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HhL/2fPh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4C9A60CF2D3;
	Mon, 21 Dec 2026 17:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhL/2fPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901981F000D9;
	Mon, 21 Dec 2026 17:25:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873942;
	bh=pUH/mXcpPPqC1VCgWITxLI0U1c4P1ob42e+Y7Yxehwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HhL/2fPhUS2PmzQMn40Ea9e64+FWaR/1K/er4+ehItUJ5ZU47bD8Il+GRvZR4BFVR
	 qqk7Gj6yfghiBDd4mXty0XmigMnFX5s2AoEf0j1tR4mGyw87OrN4a98kYhRkNUk/Wi
	 35E+2EX0jDaotCcXn8e/8spEZiwjXuLdX8uBZfy38NwZHzvQDWcqXpZsxXD3pMRWU1
	 gIIu0v48DEn23IOWdSh09tybMeXNxv/eYFvi36cFSvBb6iktWIq4nd33rszZJPo3G9
	 hYrtYnQq1VpawLawStiQ/alxJPJuoEE5e6AZJhwf2YimOLxo1k5S07jwowX60xGZZP
	 7PU8BL6yIpEEA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Aditya Sharma <adi.sharma@zohomail.in>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/bpf: Test bpf_send_signal_task() from kernel thread context
Date: Mon, 21 Dec 2026 11:55:15 -0500
Message-ID: <20261221171316.1184659-400-sashal@kernel.org>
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

From: Aditya Sharma <adi.sharma@zohomail.in>

[ Upstream commit 2c79610f72bb880cbb42adacec5a4b1b335040bf ]

The existing send_signal tests, including the _remote variants that
exercise bpf_send_signal_task() with a caller-supplied target, all
gate on

  if ((bpf_get_current_pid_tgid() >> 32) == pid)

so the BPF program only ever runs while current is the test process.
The caller-context dimension is therefore untested, which is how
bpf_send_signal_task() failing from kernel thread context went
unnoticed.

Add a program attached to tp_btf/workqueue_execute_start, where
current is always a kworker. It cannot filter on current, so it is
driven by target_pid and gated on a kworker_test flag that only this
test sets, and the test asserts the child receives the signal.
Setting pid to 0 leaves the pre-existing programs in the skeleton
inert. Workqueues run on their own, so nothing has to be triggered
from userspace.

Without removing the nmi_uaccess_okay() check, this test fails on x86.

Signed-off-by: Aditya Sharma <adi.sharma@zohomail.in>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261001072449.1377267-3-adi.sharma@zohomail.in
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should 2c79610f72bb8 ("selftests/bpf: Test bpf_send_signal_task() from
kernel thread context") go into 7.3.y?

Yes. This is the selftest half of a two-patch series. The kernel fix
from patch 1 is already in this tree, and the test applies cleanly.

## Phase 1: Commit message

- **1.1 Subject:** `selftests/bpf:`, verb "Test". It adds a regression
  test showing that `bpf_send_signal_task()` fails when called from
  kernel thread context.
- **1.2 Tags:** the author's SoB (Aditya Sharma) and Alexei
  Starovoitov's SoB as BPF maintainer. Link points to msgid
  `20261001072449.1377267-3`. There is no Fixes:, Reported-by:, Tested-
  by: or Cc: stable tag.
- **1.3 Body:** every existing send_signal program filters on
  `current`'s pid. So nothing ever called the kfunc from a kworker, and
  the `nmi_uaccess_okay()` bug went unnoticed. The commit says the test
  "fails on x86" without the `nmi_uaccess_okay()` removal.
- **1.4 Hidden fix?** No. It is purely a test, a regression test for a
  specific kernel fix.

## Phase 2: Diff

- **2.1 Scope:** two files, about +134/-0, selftests only, no kernel
  code.
  - `prog_tests/send_signal.c` gains `test_send_signal_kworker()` and a
    new `send_signal_kworker` subtest.
  - `progs/test_send_signal_kern.c` gains a `kworker_test` global and a
    `SEC("tp_btf/workqueue_execute_start")` program.
- **2.2 Behaviour:** the new BPF program runs in kworker context and
  calls `bpf_task_from_pid()` and then `bpf_send_signal_task(target,
  sig, PIDTYPE_TGID, 8)`. It sets `status = 1` on success. A forked
  child waits for SIGUSR1 with `si_value` 8. Setting `pid = 0` keeps the
  older programs in the skeleton inactive.
- **2.3 Category:** test coverage for a logic fix. It does not fix a bug
  itself.
- **2.4 Quality:** small and self-contained.
  - Error paths close every pipe, and the child is killed and reaped.
  - The program only acts once: the `status != 0` gate stops it after
    the first successful send.
  - The parent waits at most 10 seconds.
  - It adds no kernel runtime risk.

## Phase 3: Git history

- **3.1 Blame:** the code under test is `bpf_send_signal_common()`. The
  `nmi_uaccess_okay()` check came from 8b401f9ed244, and testing the
  supplied task instead of `current` came from 6280cf718db0.
- **3.2 Fixes target:** this commit has no Fixes: tag. Its companion,
  upstream 93bd472336ac, has `Fixes: 6280cf718db0`.
- **3.3 File history:** the base commit c13339039891d ("Fix failure
  paths in send_signal test") is already in this tree. On origin/master
  the selftest sits directly on top of it.
- **3.4 Author:** a contributor, not a maintainer. Only these two
  commits, both in this series.
- **3.5 Dependencies:** the test needs the kernel fix to pass on x86.
  That fix is in this tree as 8d418195f5f9d (`git describe --contains`
  gives v7.3.6~270). The helpers the test uses (`read_with_timeout`,
  `sigusr1_siginfo_handler`, `sigusr1_received`) and the tracepoint
  (`workqueue_execute_start`) exist here.

## Phase 4: Mailing list

- **4.1:** `b4 dig -a` finds a single series, "[PATCH bpf-next v2 0/2]
  bpf: Fix bpf_send_signal_task() from kernel thread context". This
  commit is patch 2/2, the applied v2.
- **4.2:** the thread was Cc'd to the bpf maintainers, the trace
  maintainers (Steven Rostedt, Masami Hiramatsu), linux-kselftest and
  Shuah Khan. Andrii Nakryiko wrote on 2026-10-23 that it "looks good to
  me". The patchwork bot then reported it as applied.
- **4.3:** there is no external bug report. The author found the problem
  by code analysis.
- **4.4:** patch 1/2 is the kernel fix, already in this tree. This patch
  is its test.
- **4.5:** the thread has no NAKs and no stable discussion.

## Phase 5: Code reach

- **5.1:** the diff adds `test_send_signal_kworker()` and
  `send_signal_kworker()`.
- **5.2 / 5.3:** both kfuncs the program needs are available to tracing
  programs in this tree. `bpf_task_from_pid` and `bpf_send_signal_task`
  are in `generic_btf_ids` (`kernel/bpf/helpers.c:4892`, `:4896`). That
  set is registered for `BPF_PROG_TYPE_TRACING` (`:5038`).
- **5.4:** this is userspace test code, reachable only by running
  test_progs.
- **5.5:** the existing `_remote` subtests use the same pattern but
  always gate on `current`.

## Phase 6: This tree (v7.3.6)

- **6.1:** the fix is present. `bpf_send_signal_common()`
  (`kernel/trace/bpf_trace.c:850`) no longer has the
  `nmi_uaccess_okay()` check, so the test is expected to pass.
- **6.2:** `git apply --check` on the upstream patch succeeds: it
  applies cleanly.
- **6.3:** the selftest is not in the tree yet (`merge-base --is-
  ancestor` fails).

## Phase 7: Subsystem

- **7.1:** BPF selftests (tools/testing). They are not part of the
  kernel at runtime.
- **7.2:** the area is very active. 31 `selftests/bpf` commits have
  already gone into v7.3..v7.3.6, including companion tests such as
  "Test freeing a struct_ops map under a running prog".

## Phase 8: Impact and risk

- **8.1 Who benefits:** anyone running BPF selftests on 7.3.y.
- **8.2 What it guards:** a regression of the `bpf_send_signal_task()`
  fix in later 7.3.y releases.
- **8.3 Failure mode it addresses:** a test-coverage gap, not a kernel
  failure, so severity is low.
- **8.4 Risk:** essentially none, since no kernel code changes. The only
  risk is a flaky test, which the 10 s timeout and the status gate
  limit. Benefit is low to medium: it is regression coverage for a fix
  that has already shipped.

## Phase 9: Decision

- **9.1 Evidence:**
  - For: companion test of a fix already backported here; applies
    cleanly; zero runtime risk; the maintainer accepted it; the tree
    routinely takes BPF selftests.
  - Against: it does not fix a kernel bug by itself.
- **9.2 Stable rules checklist:**
  1. Correct and tested: PASS (maintainer-applied, reviewed by Andrii).
  2. Real bug: PASS, as the test for one.
  3. Important: PASS in the companion sense only. The underlying fix was
     important enough to be backported.
  4. Small: PASS.
  5. No new feature: PASS (tests only).
  6. Applies: PASS.
- **9.3 Exception category:** selftest accompanying a backported fix.
- **9.4 Verdict:** YES.

## Verification

- [Phase 1] Tags: only SoBs and a Link:. The commit is the `-3` message
  of a series whose `-2` is the kernel fix.
- [Phase 2] Read the full diff: two selftest files, about 134 added
  lines, no kernel code.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git show 8d418195f5f9d`: the backport of upstream
  93bd472336ac, in v7.3.6. The local `bpf_send_signal_common()` has no
  `nmi_uaccess_okay()` check.
- [Phase 3] `git log origin/master`: upstream commit is 2c79610f72bb8,
  directly on top of c13339039891d. c13339039891d is in HEAD;
  2c79610f72bb8 is not.
- [Phase 3] grep: `read_with_timeout`, `sigusr1_siginfo_handler`,
  `sigusr1_received` and `TRACE_EVENT(workqueue_execute_start` all exist
  locally.
- [Phase 4] `b4 dig -a`: one series, v2 0/2. Read the thread mbox:
  Andrii says "looks good to me", patchwork reports it applied, no NAK,
  no stable discussion.
- [Phase 5] grep of `kernel/bpf/helpers.c`: both kfuncs are in
  `generic_btf_ids`, which is registered for TRACING.
- [Phase 6] `git apply --check` on the format-patch: applies cleanly.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests/bpf/`: 31
  commits.
- UNVERIFIED: I did not build or run the BPF selftests on this tree.

**YES**

 .../selftests/bpf/prog_tests/send_signal.c    | 106 ++++++++++++++++++
 .../bpf/progs/test_send_signal_kern.c         |  29 +++++
 2 files changed, 135 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/send_signal.c b/tools/testing/selftests/bpf/prog_tests/send_signal.c
index 7ac4d5a488aa5..ecec2ee8b19a9 100644
--- a/tools/testing/selftests/bpf/prog_tests/send_signal.c
+++ b/tools/testing/selftests/bpf/prog_tests/send_signal.c
@@ -261,6 +261,110 @@ static void test_send_signal_nmi(bool signal_thread, bool remote)
 	test_send_signal_common(&attr, signal_thread, remote);
 }
 
+static void test_send_signal_kworker(void)
+{
+	struct test_send_signal_kern *skel;
+	int pipe_c2p[2], pipe_p2c[2];
+	struct sigaction sa = {};
+	char buf[256];
+	int err = -1;
+	pid_t pid;
+
+	if (!ASSERT_OK(pipe(pipe_c2p), "pipe_c2p"))
+		return;
+
+	if (!ASSERT_OK(pipe(pipe_p2c), "pipe_p2c")) {
+		close(pipe_c2p[0]);
+		close(pipe_c2p[1]);
+		return;
+	}
+
+	pid = fork();
+	if (!ASSERT_GE(pid, 0, "fork")) {
+		close(pipe_c2p[0]);
+		close(pipe_c2p[1]);
+		close(pipe_p2c[0]);
+		close(pipe_p2c[1]);
+		return;
+	}
+
+	if (pid == 0) {
+		/* install signal handler and notify parent */
+		sa.sa_sigaction = sigusr1_siginfo_handler;
+		sa.sa_flags = SA_RESTART | SA_SIGINFO;
+		ASSERT_NEQ(sigaction(SIGUSR1, &sa, NULL), -1, "sigaction");
+
+		close(pipe_c2p[0]); /* close read */
+		close(pipe_p2c[1]); /* close write */
+
+		/* notify parent signal handler is installed */
+		ASSERT_EQ(write(pipe_c2p[1], buf, 1), 1, "pipe_write");
+
+		/* make sure parent enabled bpf program to send_signal */
+		ASSERT_EQ(read(pipe_p2c[0], buf, 1), 1, "pipe_read");
+
+		/*
+		 * The signal is sent from workqueue context, so nothing has
+		 * to be triggered from here.
+		 */
+		while (!sigusr1_received)
+			sleep(1);
+
+		buf[0] = sigusr1_received;
+
+		ASSERT_EQ(sigusr1_received, 8, "sigusr1_received");
+		ASSERT_EQ(write(pipe_c2p[1], buf, 1), 1, "pipe_write");
+
+		close(pipe_c2p[1]);
+		close(pipe_p2c[0]);
+		exit(0);
+	}
+
+	close(pipe_c2p[1]); /* close write */
+	close(pipe_p2c[0]); /* close read */
+
+	skel = test_send_signal_kern__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "skel_open_and_load"))
+		goto skel_open_load_failure;
+
+	/* wait until child signal handler installed */
+	ASSERT_EQ(read(pipe_c2p[0], buf, 1), 1, "pipe_read");
+
+	/* pid == 0 keeps the other programs of this skeleton inactive */
+	skel->bss->kworker_test = 1;
+	skel->bss->pid = 0;
+	skel->bss->sig = SIGUSR1;
+	skel->bss->target_pid = pid;
+
+	err = test_send_signal_kern__attach(skel);
+	if (!ASSERT_OK(err, "skel_attach")) {
+		err = -1;
+		goto destroy_skel;
+	}
+
+	/* notify child that bpf program can send_signal now */
+	ASSERT_EQ(write(pipe_p2c[1], buf, 1), 1, "pipe_write");
+
+	/* wait for result, workqueues run on their own */
+	err = read_with_timeout(pipe_c2p[0], buf, 1, 10 * 1000 * 1000);
+	if (!ASSERT_GT(err, 0, "reading pipe"))
+		goto destroy_skel;
+
+	ASSERT_EQ(buf[0], 8, "incorrect result");
+
+destroy_skel:
+	test_send_signal_kern__destroy(skel);
+skel_open_load_failure:
+	close(pipe_c2p[0]);
+	close(pipe_p2c[1]);
+	/*
+	 * Child is either about to exit cleanly or stuck in case of errors.
+	 * Nudge it to exit.
+	 */
+	kill(pid, SIGKILL);
+	wait(NULL);
+}
+
 void test_send_signal(void)
 {
 	if (test__start_subtest("send_signal_tracepoint"))
@@ -289,4 +393,6 @@ void test_send_signal(void)
 		test_send_signal_perf(true, true);
 	if (test__start_subtest("send_signal_nmi_thread_remote"))
 		test_send_signal_nmi(true, true);
+	if (test__start_subtest("send_signal_kworker"))
+		test_send_signal_kworker();
 }
diff --git a/tools/testing/selftests/bpf/progs/test_send_signal_kern.c b/tools/testing/selftests/bpf/progs/test_send_signal_kern.c
index 176a355e30624..f9c4496d9fe11 100644
--- a/tools/testing/selftests/bpf/progs/test_send_signal_kern.c
+++ b/tools/testing/selftests/bpf/progs/test_send_signal_kern.c
@@ -9,6 +9,7 @@ void bpf_task_release(struct task_struct *p) __ksym;
 int bpf_send_signal_task(struct task_struct *task, int sig, enum pid_type type, u64 value) __ksym;
 
 __u32 sig = 0, pid = 0, status = 0, signal_thread = 0, target_pid = 0;
+__u32 kworker_test = 0;
 
 static __always_inline int bpf_send_signal_test(void *ctx)
 {
@@ -60,6 +61,34 @@ int send_signal_tp_sched(void *ctx)
 	return bpf_send_signal_test(ctx);
 }
 
+/*
+ * Send a signal to a task other than current, from a context where current
+ * is a kernel thread. No filtering on current is possible here, so this is
+ * driven by target_pid, and gated on kworker_test so that it stays inactive
+ * in the other tests.
+ */
+SEC("tp_btf/workqueue_execute_start")
+int send_signal_kworker(void *ctx)
+{
+	struct task_struct *target_task;
+	int ret;
+
+	if (status != 0 || !kworker_test || target_pid == 0)
+		return 0;
+
+	target_task = bpf_task_from_pid(target_pid);
+	if (!target_task)
+		return 0;
+
+	ret = bpf_send_signal_task(target_task, sig, PIDTYPE_TGID, 8);
+	bpf_task_release(target_task);
+
+	if (ret == 0)
+		status = 1;
+
+	return 0;
+}
+
 SEC("perf_event")
 int send_signal_perf(void *ctx)
 {
-- 
2.53.0

