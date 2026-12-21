Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873976;
	b=kVMRvxma9tn1zg4MvgVUqgH3jngdXUtpHKqrUyhiYot0/m++r/FAYq6OKxgObAE3BG8Z
	 U7NrRf7q7BQiconJJ2Gxw9gjrYzBMAkesdDuq6IlP+zbZdwE1jPovh4pmvvaDVS0RCjZA
	 Th5Z0gWes76x97aQEeaFSCuY0P6DWWHEWjEWcr8OscQyPcyvOYNV1Sax1K842Wk6ndTwQ
	 rHbjBQc6j0Ropq0KC54r7KxwRCkUzSxV6W8VynBLdK7PdWPcjSYT/7Hwc4N8bJgWEGQJh
	 if5gxPg3Xq8k9kcgBr9CeQvcGFwUOXjdfWDKuMcuGzNPojmzN2fSf+Q1BQIWM8MQHaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=fmNX9OcfIMsbAO24yxBsMN2WCl8lB4FLHtvhLZKt8UU=;
	b=ZUP0M3PfM2vskUoaGgBvlheUD2C7ORn5JnzdvjoV6xUAxVgFwvHgXcIVm6ThdwXJsNMp
	 KIXxgSPScngy+giV6aN7ndL+9cvf0AEBuxD5njpQ2pPkd2XHc5Vyo0+1RC0mK1zW4hbHG
	 DLC69JmQiffS5hyN4eaTsgLVPm94+mRJ9cc/VunDvDoA+z5moTATkdi2MrJ9YXY4uidUH
	 qFaB/6y92P1IvRlltzaizp1Vz/Sv95NO6lQ5uGmXlMUPJhVEHEy5zvi2oIlwoPIv8Y7jk
	 9sSq4YGhfTYmu61QFDyC44RX1x2aNPzW+B0Dv1gOn591q3Shs5LdmAIpFuYKBzP6gEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdBJgwTB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A08060D31CB;
	Mon, 21 Dec 2026 17:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EdBJgwTB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D5D1F000DA;
	Mon, 21 Dec 2026 17:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873976;
	bh=fmNX9OcfIMsbAO24yxBsMN2WCl8lB4FLHtvhLZKt8UU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EdBJgwTBtqUcAusmgbfA48JUpU3oC+xFdTE65sB8ZT6OKs2oVsHkb2RWKsGrgcSSN
	 /J+kCSdqfx4Cg+tPuln6eaOYIsiewMdwF5lIof5Ab5dN/ubvHlJnPtoO/a0ZPMXCPN
	 FREDS4CRq2FSHm7XnF4CBHqOak5hwJ4xxnLvk6N7R80LanDpdyxxDqbrB0+3F0pm5T
	 2I8RXGGnT75gS3wgRvhPIV4ct9/AzWZuOfO59FlN/VwegT8XBhNit8FKBf4hZ1ajxc
	 LZqCUyVJFO7hzzVKZ0qHkD5lDVpKpYBS6WeRd4H668rPIBqtyGa3LVESq+6FdznhkF
	 2mawab7CRX9Eg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Emil Tsalapatis <emil@etsalapatis.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Add arena allocation race tests
Date: Mon, 21 Dec 2026 11:55:30 -0500
Message-ID: <20261221171316.1184659-415-sashal@kernel.org>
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

From: Emil Tsalapatis <emil@etsalapatis.com>

[ Upstream commit 6c372031078cfa4c1ee1a789d29108af794ec1ab ]

Add selftests for races between arena frees, reallocation and user
faults:

- realloc_during_free, realloc_during_deferred_free: a synchronous
  or deferred free keeps its range allocated until it completes.
- fault_free_realloc: user and BPF views of a page stay coherent
  while it is repeatedly faulted, freed and reallocated.

Pause frees in zap_vma_range(), after the range's kernel mappings are
gone. Unlike flush_tlb_kernel_range(), which is inline on arm64, it is
generic MM code that fentry can attach to. Map the page into user space
first, so that the free has to zap it. Print why a subtest is skipped
when a tracing target is missing. The reader in fault_free_realloc skips
reads that raise SIGBUS, which a fault on a page that is being freed
does.

Signed-off-by: Emil Tsalapatis <emil@etsalapatis.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261019201108.4552-4-emil@etsalapatis.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Analysis: selftests/bpf: Add arena allocation race tests (upstream
6c372031078cf)**

I'm recommending YES for this 7.3.6 tree. This commit is a test only,
with no kernel code, so it can't regress the running kernel. It is patch
3/3 of the v6 series "bpf: Fix arena memory incoherence"; the other two
patches are the kernel fixes, and both are already in this tree.
`kernel/bpf/arena.c` here is byte-identical to mainline at the test's
commit, and every helper the test needs is present, so it should build
here. If it runs as it does upstream, it gives 7.3.y a regression test
for those fixes. 7.3.y has already taken many companion `selftests/bpf`
commits since v7.3.

**Phase 1: Commit message**
- **1.1 Record:** Subsystem `selftests/bpf`. Verb "Add". It adds tests
  for races between arena frees, reallocation and user faults.
- **1.2 Record:** Tags: SoB from Emil Tsalapatis (author) and Alexei
  Starovoitov (BPF maintainer, who applied it). Link:
  patch.msgid.link/20261019201108.4552-4-emil@etsalapatis.com. No
  Reported-by, Tested-by, Fixes or Cc: stable.
- **1.3 Record:** There are three subtests:
  - `realloc_during_free`: a synchronous free keeps its range allocated
    until it completes.
  - `realloc_during_deferred_free`: the same check for a deferred free.
  - `fault_free_realloc`: the user and BPF views of a page stay the same
    while it is faulted, freed and reallocated in a loop.

  The free is paused with an fentry on `zap_vma_range()`. A read that
raises SIGBUS during a free is expected and skipped.
- **1.4 Record:** This is not a hidden bug fix. It is the test for the
  two kernel fixes in the same series.

**Phase 2: Diff**
- **2.1 Record:** Two new files: `prog_tests/arena_race.c` (+320) and
  `progs/arena_race.c` (+166). That is 486 lines added, all under
  `tools/testing/selftests/bpf/`. Nothing existing is modified.
- **2.2 Record:** Before the change there was no coverage of these
  races. After it, `serial_test_arena_race` runs the three subtests. It
  skips when the machine has fewer than 2 CPUs, when `zap_vma_range`
  can't be traced with fentry, or when the compiler doesn't support
  arena_cast.
- **2.3 Record:** No kernel bug mechanism; this is test coverage for the
  arena free/alloc ABA race and the fault-path revalidation fix.
- **2.4 Record:** No kernel runtime risk. The only possible problems are
  a selftest build failure or a flaky test, and both are addressed under
  Phase 6.

**Phase 3: Git history**
- **3.1 Record:** The tested kernel code came from the series' two
  fixes, 05bee0638bacf and 7244a2e58d216. In this tree they are
  backports a9406fd559128 and 6557d00d3ec22. The sleepable allocation
  path is also here (1f3ffd66e109d, fe72d6a3efe03).
- **3.2 Record:** The commit has no Fixes: tag. The companion fix
  05bee0638bacf carries `Fixes: 317460317a02 ("bpf: Introduce
  bpf_arena.")`.
- **3.3 Record:** In mainline the order is 05bee0638bacf, then
  7244a2e58d216, then this commit. Nothing in mainline (through
  v7.4-rc5) touches `arena_race.c` after it, so there are no fixups for
  flakiness.
- **3.4 Record:** Emil Tsalapatis is an active arena/sched_ext
  contributor and wrote both fixes. Alexei, the BPF maintainer, applied
  it.
- **3.5 Record:** It needs the two kernel fixes; without them the
  realloc-during-free asserts would fail. Both are present in this tree.

**Phase 4: Mailing list**
- **4.1 Record:** `b4 dig -a` shows the series went through v1
  (2026-09-02) to v6 (2026-10-19). The committed version is from v6,
  "[PATCH bpf-next v6 0/3] bpf: Fix arena memory incoherence", which is
  the latest revision.
- **4.2 to 4.5 Record:** I didn't read the review replies or search the
  stable list, so whether anyone nominated or objected to the test for
  stable is unverified.

**Phase 5: Code semantics**
- **5.1 to 5.4 Record:** The test reaches `bpf_arena_free_pages` /
  `arena_free_pages` (sleepable and deferred paths),
  `arena_free_worker`, `zap_pages`, which calls `zap_vma_range`
  (arena.c:904), and the arena fault handler. All of these are in this
  tree. Its fentry targets `zap_vma_range` (mm/memory.c:2375) and
  `arena_free_worker` (arena.c:1069) both exist here.
- **5.5 Record:** Not applicable; this is a test.

**Phase 6: This tree**
- **6.1 Record:** The tree is v7.3.6. The tested code is present, and
  `git diff 6c372031078cf HEAD -- kernel/bpf/arena.c` is empty, so it
  matches the upstream code this test was written against.
- **6.2 Record:** Both files are new, so the patch applies cleanly.
  Build dependencies are all present:
  - `libarena/include/bpf_arena_common.h` provides `arena_base`,
    `bpf_arena_alloc_pages`, `bpf_arena_free_pages` and `NUMA_NO_NODE`,
    and the Makefile adds that include path.
  - `bpf_util.h` provides `sys_gettid`.
  - `testing_helpers.h` provides `get_time_ns`.
  - `bpf_experimental.h` provides `can_loop`.
  - libbpf's `bpf_helpers.h` provides `__ulong`.
- **6.3 Record:** No `arena_race` test exists in the tree yet.

**Phase 7: Subsystem**
- **7.1 Record:** `tools/testing/selftests/bpf` tests BPF arena, which
  is important for arena users such as sched_ext. Test code only.
- **7.2 Record:** Very active; 7.3.y has taken many companion
  `selftests/bpf` commits since v7.3.

**Phase 8: Impact and risk**
- **8.1 Record:** It affects only people running the BPF selftests.
- **8.2 Record:** Not applicable; nothing triggers at kernel runtime.
- **8.3 Record:** No failure mode for kernel users.
- **8.4 Record:**
  - **Benefit:** moderate. It gives regression coverage for two subtle
    arena race fixes this tree already carries.
  - **Risk:** very low. Test-only, applies cleanly, and the kernel code
    under test is identical to upstream.

**Phase 9: Synthesis**
- **9.1 For:** Both fixes it tests are already in 7.3.6, and arena.c is
  identical to mainline at this commit. The patch is clean and all
  dependencies are present. Mainline has no later fixups to the test.
  7.3.y routinely takes companion BPF selftests.
- **9.1 Against:** It fixes no bug by itself, and at 486 lines it is
  large, though all of it is new test code.
- **9.1 Unresolved:** I didn't build or run the test on this tree, and I
  didn't read the lore review replies.
- **9.2 Stable rules checklist:**
  1. Correct and tested: PASS (it is upstream and went through 6
     revisions)
  2. Fixes a real bug: FAIL on its own; it is the companion test to real
     bug fixes that are already backported
  3. Important issue: not applicable, since it validates fixes for an
     arena memory incoherence race
  4. Small and contained: PASS (test files only)
  5. No new features or APIs: PASS
  6. Applies to this tree: PASS (new files, all dependencies present)
- **9.3 Record:** No exception category applies. It falls under the
  established practice of taking selftests that go with backported
  fixes.
- **9.4 Decision:** YES.

**Verification:**
- [Phase 1] Parsed tags: author SoB, Alexei SoB, Link; no Fixes,
  Reported-by or Cc: stable.
- [Phase 2] `git diff --stat`: two new files, +320/+166, no existing
  files modified.
- [Phase 3] `git log origin/master -- kernel/bpf/arena.c`: this commit
  sits right after 7244a2e58d216 and 05bee0638bacf.
- [Phase 3] `git merge-base --is-ancestor`: the upstream SHAs are not
  ancestors of HEAD, but the backports a9406fd559128 and 6557d00d3ec22
  are in v7.3..HEAD. Their `[ Upstream commit ]` lines match.
- [Phase 3] `git log 6c372031078cf~1..origin/master -- arena_race.c`: no
  follow-up commits.
- [Phase 4] `b4 dig -a`: series v1 to v6; the committed version is from
  the latest, v6 0/3.
- [Phase 5] grep: `zap_vma_range` exists at mm/memory.c:2375,
  `zap_pages` calls it at arena.c:904, and `arena_free_worker` exists at
  arena.c:1069.
- [Phase 6] `git describe`: v7.3.6. `git diff 6c372031078cf HEAD --
  kernel/bpf/arena.c`: empty.
- [Phase 6] grep confirmed every helper and macro the test uses exists
  in this tree's selftest headers and libbpf.
- UNVERIFIED: whether the test builds and passes on 7.3.6 (it was not
  run); the lore review discussion and any stable-list mention.

**YES**

 .../selftests/bpf/prog_tests/arena_race.c     | 320 ++++++++++++++++++
 .../testing/selftests/bpf/progs/arena_race.c  | 166 +++++++++
 2 files changed, 486 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/prog_tests/arena_race.c
 create mode 100644 tools/testing/selftests/bpf/progs/arena_race.c

diff --git a/tools/testing/selftests/bpf/prog_tests/arena_race.c b/tools/testing/selftests/bpf/prog_tests/arena_race.c
new file mode 100644
index 0000000000000..f9d0e9c3a006f
--- /dev/null
+++ b/tools/testing/selftests/bpf/prog_tests/arena_race.c
@@ -0,0 +1,320 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#define _GNU_SOURCE
+#include <sched.h>
+#include <setjmp.h>
+#include <signal.h>
+#include <sys/syscall.h>
+#include <test_progs.h>
+
+#include "arena_race.skel.h"
+
+struct free_thread_ctx {
+	struct arena_race *skel;
+	int err;
+	__u32 retval;
+};
+
+struct fault_thread_ctx {
+	__u64 *addr;
+	int stop;
+};
+
+static int run_prog(struct bpf_program *prog, const char *name)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	int err;
+
+	err = bpf_prog_test_run_opts(bpf_program__fd(prog), &opts);
+	return ASSERT_OK(err, name) && ASSERT_OK(opts.retval, name) ? 0 : -1;
+}
+
+/* Trigger the sleepable free page path. */
+static void *run_free_thread(void *arg)
+{
+	LIBBPF_OPTS(bpf_test_run_opts, opts);
+	struct free_thread_ctx *ctx = arg;
+
+	ctx->skel->bss->target_tid = sys_gettid();
+	ctx->err = bpf_prog_test_run_opts(
+		bpf_program__fd(ctx->skel->progs.free_page), &opts);
+	ctx->retval = opts.retval;
+	return NULL;
+}
+
+static __thread sigjmp_buf reader_env;
+static __thread bool reader_armed;
+
+/* Only the reader expects SIGBUS; anywhere else it keeps its default action. */
+static void reader_sigbus(int sig)
+{
+	if (!reader_armed) {
+		signal(sig, SIG_DFL);
+		raise(sig);
+		return;
+	}
+	siglongjmp(reader_env, 1);
+}
+
+/* Continuously fault in the address. */
+static void *fault_reader_thread(void *arg)
+{
+	struct fault_thread_ctx *ctx = arg;
+	__u64 *addr;
+
+	/* Touching a page while BPF frees it raises SIGBUS; skip that read. */
+	sigsetjmp(reader_env, 1);
+	reader_armed = true;
+	while (!READ_ONCE(ctx->stop)) {
+		addr = __atomic_load_n(&ctx->addr, __ATOMIC_ACQUIRE);
+		(void)READ_ONCE(*addr);
+	}
+	reader_armed = false;
+	return NULL;
+}
+
+static int wait_for(int *p)
+{
+	__u64 deadline = get_time_ns() + 5ULL * 1000 * 1000 * 1000;
+
+	while (!READ_ONCE(*p)) {
+		if (get_time_ns() > deadline)
+			return -ETIMEDOUT;
+	}
+	return 0;
+}
+
+/* Skip the subtest, saying why, if @func cannot be traced with fentry. */
+static bool require_fentry_target(const char *test, const char *func)
+{
+	if (libbpf_find_vmlinux_btf_id(func, BPF_TRACE_FENTRY) > 0)
+		return true;
+	printf("%s:SKIP: %s is not an fentry target\n", test, func);
+	test__skip();
+	return false;
+}
+
+static struct arena_race *setup_arena(__u64 **addr, bool trace_zap)
+{
+	struct arena_race *skel;
+	size_t arena_sz;
+	char *base;
+	int err;
+
+	skel = arena_race__open();
+	if (!ASSERT_OK_PTR(skel, "open"))
+		return NULL;
+	err = bpf_program__set_autoload(skel->progs.trace_zap, trace_zap);
+	if (!ASSERT_OK(err, "trace_zap_autoload"))
+		goto err_out;
+
+	err = arena_race__load(skel);
+	if (!ASSERT_OK(err, "load"))
+		goto err_out;
+	err = arena_race__attach(skel);
+	if (!ASSERT_OK(err, "attach"))
+		goto err_out;
+
+	if (run_prog(skel->progs.alloc_old, "alloc_old"))
+		goto err_out;
+	if (skel->bss->skip) {
+		printf("%s:SKIP: compiler doesn't support arena_cast\n", __func__);
+		test__skip();
+		goto err_out;
+	}
+
+	base = bpf_map__initial_value(skel->maps.arena, &arena_sz);
+	if (!ASSERT_OK_PTR(base, "arena_base"))
+		goto err_out;
+	*addr = (__u64 *)(base + getpagesize());
+	if (!ASSERT_EQ((unsigned long)skel->bss->ptr, (unsigned long)*addr,
+		       "arena_ptr"))
+		goto err_out;
+	return skel;
+
+err_out:
+	arena_race__destroy(skel);
+	return NULL;
+}
+
+static void test_realloc_during_free(bool deferred)
+{
+	struct free_thread_ctx ctx = {};
+	struct arena_race *skel;
+	pthread_t thread;
+	__u64 *addr;
+	bool thread_created = false, zap_seen = false, completed = false;
+	int err;
+
+	if (!require_fentry_target(__func__, "zap_vma_range"))
+		return;
+
+	skel = setup_arena(&addr, true);
+	if (!skel)
+		return;
+
+	/* Map the page into user space, so that the free has to zap it. */
+	if (!ASSERT_EQ(READ_ONCE(*addr), skel->rodata->old_marker, "old_marker"))
+		goto out;
+
+	/* Pause the free after its TLB flush, before it releases the range. */
+	skel->bss->pause_on_zap = 1;
+
+	if (deferred) {
+		/*
+		 * Test the nonsleepable free path that gets
+		 * deferred to a worker in the kernel. We do
+		 * so by triggering the arena operation from
+		 * a nonsleepable tracepoint context.
+		 */
+		skel->bss->trigger_pid_tgid =
+			((__u64)getpid() << 32) | (__u32)sys_gettid();
+		skel->bss->trigger_syscall = SYS_getpgid;
+		skel->bss->deferred_free = 1;
+		if (!ASSERT_GE(syscall(SYS_getpgid, 0), 0, "deferred_free"))
+			goto release;
+	} else {
+		/*
+		 * Test the sleepable arena free path through a
+		 * syscall test prog.
+		 */
+		ctx.skel = skel;
+		err = pthread_create(&thread, NULL, run_free_thread, &ctx);
+		if (!ASSERT_OK(err, "pthread_create")) {
+			skel->bss->release = 1;
+			goto out;
+		}
+		thread_created = true;
+	}
+
+	/* Wait until the free reaches the user zap. */
+	err = wait_for(&skel->bss->zap_entered);
+	if (!ASSERT_OK(err, "zap_entered"))
+		goto release;
+
+	zap_seen = true;
+
+	/* The range must stay allocated until the free completes. */
+	run_prog(skel->progs.try_realloc, "realloc_during_free");
+	ASSERT_NULL(skel->bss->realloc_ptr, "realloc_during_free");
+
+release:
+	skel->bss->release = 1;
+	if (thread_created) {
+		ASSERT_OK(pthread_join(thread, NULL), "pthread_join");
+		thread_created = false;
+		completed = ASSERT_OK(ctx.err, "free_run") &&
+			    ASSERT_OK(ctx.retval, "free_retval");
+	} else if (skel->bss->target_tid) {
+		err = wait_for(&skel->bss->worker_exited);
+		completed = ASSERT_OK(err, "worker_exited");
+	}
+	ASSERT_FALSE(skel->bss->timed_out, "zap_timed_out");
+
+	if (zap_seen && completed &&
+	    !run_prog(skel->progs.try_realloc, "realloc_after_free")) {
+		ASSERT_EQ((unsigned long)skel->bss->realloc_ptr,
+			  (unsigned long)addr, "realloc_after_free");
+		ASSERT_EQ(*addr, skel->rodata->new_marker, "new_marker");
+	}
+out:
+	arena_race__destroy(skel);
+}
+
+/*
+ * Force a race between a faulting thread in userspace and a
+ * free operation on the arena.
+ */
+static void test_fault_free_realloc(void)
+{
+	struct sigaction sigbus = { .sa_handler = reader_sigbus }, old_sigbus;
+	struct fault_thread_ctx fault = {};
+	struct arena_race *skel;
+	pthread_t fault_thread;
+	bool fault_created = false;
+	__u64 *addr;
+	__u64 expected, value;
+	int err, i;
+
+	skel = setup_arena(&addr, false);
+	if (!skel)
+		return;
+
+	skel->bss->realloc_after_free = 1;
+
+	if (!ASSERT_OK(sigaction(SIGBUS, &sigbus, &old_sigbus), "sigaction_sigbus"))
+		goto out_destroy;
+	fault.addr = addr;
+	err = pthread_create(&fault_thread, NULL, fault_reader_thread, &fault);
+	if (!ASSERT_OK(err, "pthread_create_fault"))
+		goto out;
+	fault_created = true;
+
+	for (i = 0; i < 1000; i++) {
+		LIBBPF_OPTS(bpf_test_run_opts, opts);
+
+		/* Keep deferred frees from earlier iterations on separate slots. */
+		if (i) {
+			skel->bss->page_idx = i;
+			if (run_prog(skel->progs.alloc_old, "alloc_next"))
+				goto out;
+			addr = (__u64 *)(unsigned long)skel->bss->ptr;
+			__atomic_store_n(&fault.addr, addr, __ATOMIC_RELEASE);
+		}
+
+		err = bpf_prog_test_run_opts(bpf_program__fd(skel->progs.free_page),
+					     &opts);
+		if (err) {
+			ASSERT_OK(err, "free_realloc");
+			break;
+		}
+		if (opts.retval) {
+			ASSERT_OK(opts.retval, "free_realloc");
+			break;
+		}
+		/* The reader may populate the slot first, or free may defer. */
+		if (!skel->bss->realloc_ptr)
+			continue;
+		value = *addr;
+		expected = skel->bss->current_marker;
+		if (value != expected) {
+			ASSERT_EQ(value, expected, "marker_after_realloc");
+			break;
+		}
+	}
+
+	WRITE_ONCE(fault.stop, 1);
+	if (fault_created) {
+		ASSERT_OK(pthread_join(fault_thread, NULL), "pthread_join_fault");
+		fault_created = false;
+	}
+out:
+	WRITE_ONCE(fault.stop, 1);
+	if (fault_created)
+		pthread_join(fault_thread, NULL);
+	sigaction(SIGBUS, &old_sigbus, NULL);
+out_destroy:
+	arena_race__destroy(skel);
+}
+
+void serial_test_arena_race(void)
+{
+	cpu_set_t cpuset;
+	int err;
+
+	err = sched_getaffinity(0, sizeof(cpuset), &cpuset);
+	if (!ASSERT_OK(err, "sched_getaffinity"))
+		return;
+	if (CPU_COUNT(&cpuset) < 2) {
+		printf("%s:SKIP: at least two runnable CPUs are required\n", __func__);
+		test__skip();
+		return;
+	}
+
+	if (test__start_subtest("realloc_during_free"))
+		test_realloc_during_free(false);
+	if (test__start_subtest("realloc_during_deferred_free"))
+		test_realloc_during_free(true);
+	if (test__start_subtest("fault_free_realloc"))
+		test_fault_free_realloc();
+}
diff --git a/tools/testing/selftests/bpf/progs/arena_race.c b/tools/testing/selftests/bpf/progs/arena_race.c
new file mode 100644
index 0000000000000..54dbd662ca70b
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/arena_race.c
@@ -0,0 +1,166 @@
+// SPDX-License-Identifier: GPL-2.0
+
+#define BPF_NO_KFUNC_PROTOTYPES
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+#include <bpf/bpf_tracing.h>
+#include "bpf_experimental.h"
+#include <bpf_arena_common.h>
+
+const volatile __u64 old_marker = 0x1111222233334444ULL;
+const volatile __u64 new_marker = 0x5555666677778888ULL;
+
+struct {
+	__uint(type, BPF_MAP_TYPE_ARENA);
+	__uint(map_flags, BPF_F_MMAPABLE);
+	__uint(max_entries, 1024);
+#ifdef __TARGET_ARCH_arm64
+	__ulong(map_extra, 0x1ull << 32);
+#else
+	__ulong(map_extra, 0x1ull << 44);
+#endif
+} arena SEC(".maps");
+
+bool skip;
+int page_idx;
+
+void __arena *ptr;
+void __arena *realloc_ptr;
+bool realloc_after_free;
+__u64 current_marker;
+__u64 marker_seq;
+
+int target_tid;
+int pause_on_zap;
+int zap_entered;
+int release;
+int timed_out;
+
+__u64 trigger_pid_tgid;
+long trigger_syscall;
+int deferred_free;
+int worker_armed;
+int worker_exited;
+
+static __always_inline void wait_for_release(void)
+{
+	while (!*(volatile int *)&release && can_loop)
+		;
+	if (!*(volatile int *)&release)
+		timed_out = 1;
+}
+
+SEC("syscall")
+int alloc_old(void *ctx)
+{
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+	__u64 __arena *p;
+	char __arena *base = arena_base(&arena);
+
+	realloc_ptr = NULL;
+	ptr = bpf_arena_alloc_pages(&arena, base + (page_idx + 1) * __PAGE_SIZE, 1,
+				    NUMA_NO_NODE, 0);
+	if (!ptr)
+		return 1;
+	p = (__u64 __arena *)ptr;
+	*p = old_marker;
+	current_marker = old_marker;
+#else
+	skip = true;
+#endif
+	return 0;
+}
+
+SEC("syscall")
+int free_page(void *ctx)
+{
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+	__u64 __arena *p;
+	__u64 marker;
+
+	if (!ptr)
+		return 1;
+	bpf_arena_free_pages(&arena, ptr, 1);
+	if (!realloc_after_free)
+		return 0;
+
+	marker = new_marker + ++marker_seq;
+	realloc_ptr = bpf_arena_alloc_pages(&arena, ptr, 1, NUMA_NO_NODE, 0);
+	if (!realloc_ptr)
+		return 0;
+	ptr = realloc_ptr;
+	p = (__u64 __arena *)ptr;
+	*p = marker;
+	current_marker = marker;
+#endif
+	return 0;
+}
+
+SEC("syscall")
+int try_realloc(void *ctx)
+{
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+	__u64 __arena *p;
+
+	realloc_ptr = bpf_arena_alloc_pages(&arena, ptr, 1, NUMA_NO_NODE, 0);
+	if (realloc_ptr) {
+		ptr = realloc_ptr;
+		p = (__u64 __arena *)realloc_ptr;
+		*p = new_marker;
+		current_marker = new_marker;
+	}
+#endif
+	return 0;
+}
+
+SEC("tp_btf/sys_enter")
+int BPF_PROG(deferred_free_prog, struct pt_regs *regs, long id)
+{
+#if defined(__BPF_FEATURE_ADDR_SPACE_CAST) || defined(BPF_ARENA_FORCE_ASM)
+	if (!deferred_free || bpf_get_current_pid_tgid() != trigger_pid_tgid ||
+	    id != trigger_syscall)
+		return 0;
+
+	deferred_free = 0;
+	/* The worker can run on another CPU before the kfunc returns. */
+	worker_armed = 1;
+	bpf_arena_free_pages(&arena, ptr, 1);
+#endif
+	return 0;
+}
+
+SEC("fentry/arena_free_worker")
+int BPF_PROG(trace_free_worker, struct work_struct *work)
+{
+	if (worker_armed && !target_tid)
+		target_tid = (__u32)bpf_get_current_pid_tgid();
+	return 0;
+}
+
+SEC("fexit/arena_free_worker")
+int BPF_PROG(trace_free_worker_ret, struct work_struct *work)
+{
+	if ((__u32)bpf_get_current_pid_tgid() == target_tid)
+		worker_exited = 1;
+	return 0;
+}
+
+/*
+ * Pause a free while it zaps user mappings: after it cleared the kernel PTEs
+ * and flushed the TLB, but before it releases the range. zap_vma_range() is
+ * generic MM code, so it is an fentry target even where
+ * flush_tlb_kernel_range() is inline (arm64).
+ */
+SEC("?fentry/zap_vma_range")
+int BPF_PROG(trace_zap, struct vm_area_struct *vma, unsigned long address,
+	     unsigned long size)
+{
+	if ((__u32)bpf_get_current_pid_tgid() != target_tid)
+		return 0;
+	zap_entered = 1;
+	if (pause_on_zap)
+		wait_for_release();
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.53.0

