Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874787;
	b=HNpbZR1lDHALrqqhx0mEM+VisUEYvFlbzsC2c2vJM06JuNb3+fjXg9n7iJMLC0mxcZoz
	 sNgHZUMvmopeFv8MUQPJ+5UQBgaNLO+DX2erfgykor86hqxBDvOqFooBfxD/QnI6zxsbY
	 EpDsoNoXB7waemgubvuPJXJG1y7MNpvsLGAkzpYTMN9KEvxdSs+ifFrmpwhSNBjZzl0vY
	 boLjnWdR3sesw7e/TNnWsUPgmH93rUlIQYVjtXFVNknQ+E3Nh0FeI+jBu6wFEH1RxX5hI
	 DL4A+cTvbBW8jf0WtyEdVIgwf+WcbjHgTNTvwcwn1yHgyYRxvUylAXX38w/Ig9qMrKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UyC3Bnb3b/9E/wonSWtaevdfhOklkS/7XgaP5pt4ZFE=;
	b=LdXqGymfu9CxvwDYwHvBmHNQS7o74RPyAFmVBnvG7141SztL9XlL7++utLWjOicw3Jnw
	 GnVFyaSF5Ka2/lqM6d/dsnqweYULtp6MIW9IBGs8ohB58VT3C61YZ3HPqBigPLzWw4AMJ
	 8jSUBQoAUmsp2zZxvzyAXoqjzdAZkVdsXeFctMan1C+G2XvM8Gq94DYE42+WR6rO/Y19P
	 2AdUXnP0Zv35H+f/R1XfX5bJwNxyYmDSSBYarza66aK4kP0e42QmOY+3ivZGITKhvPpd1
	 KP8yPkLHQZq4qTHFg7AYEIzGskHwec0QztxcqNjHvd4gHUjNy3VzPIq2k7QKrfmcvHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXdDp3X9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD2E6149E0D;
	Mon, 21 Dec 2026 17:39:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EXdDp3X9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BF0E1F000DA;
	Mon, 21 Dec 2026 17:39:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874787;
	bh=UyC3Bnb3b/9E/wonSWtaevdfhOklkS/7XgaP5pt4ZFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EXdDp3X9iEvAwU1lFCe53/oda2KNaAhoKTRFO/qsNJi9LlAKIk8pPLavZf0keakWD
	 Fno8ir/dYuXyGjaDGXn/iXZdFOjnfm3Xs4lQwkNed5bBvZt+BBgVEPCLVaU2kbActp
	 EJgImoSpt365LquhmbixtR181burKpM/3sUL6dw+Sa8L4TxMxiXUVhUMPmVne0zXPk
	 2B/83RYhapjXywppHec/UNXiwmdv/9TbqGC3l44L0ShXZbt8TJa0HhiXCJMPvrEB5l
	 ch7oGVRZo4yWWDV29X4Bnczan4vm7lQAFEZwJpOhh+g1V8VvkAq5Wb9CJVsQcAdfn0
	 BsYJAX9R9NukQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yonghong Song <yonghong.song@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: Test trampoline stack args in a program that can tail call
Date: Mon, 21 Dec 2026 12:02:56 -0500
Message-ID: <20261221171316.1184659-861-sashal@kernel.org>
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

From: Yonghong Song <yonghong.song@linux.dev>

[ Upstream commit 6b26307ce697732224a5bfb26d77e25734b9d5d3 ]

Test the previous patch with a target program made of two call chains:

	run() -> call_stack() -> callee_stack(a, b, c, d, e, f, g, h)
	run() -> subprog_tail() -> bpf_tail_call()

callee_stack() takes eight u64 arguments, so g and h are passed on the
stack. Because run() can reach a tail call, a trampoline on any function
of the program keeps the tail call counter pointer. callee_stack()
itself does not lead to the tail call, which is why the verifier still
lets it take stack arguments.

Attach fentry and fexit programs to callee_stack(). The fentry program
checks that it sees g and h, and the test checks the value that
callee_stack() returns when the fexit trampoline calls it.

Without the previous patch, the function takes the counter pointer for
its first stack argument:

  test_stack_arg_tailcall:FAIL:stack ret unexpected stack ret: actual -359789677662885869 != expected 204
  test_stack_arg_tailcall:FAIL:stack fexit ret unexpected stack fexit ret: actual -359789677662885869 != expected 204

Signed-off-by: Yonghong Song <yonghong.song@linux.dev>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261016183049.1133231-1-yonghong.song@linux.dev
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: selftests/bpf: Test trampoline stack args in a program that
can tail call (upstream 6b26307ce6977)

**Recommendation: YES for v7.3.6.** This is a test-only commit. It is
the companion regression test for the x86 fix that 7.3.6 already
carries, and it applies cleanly.

### Phase 1: Commit message
- **1.1 Subject.** Record: `selftests/bpf`, verb "Test", adds a
  regression test for the previous patch in its series.
- **1.2 Tags.** Record: Signed-off-by Yonghong Song (author) and Alexei
  Starovoitov (BPF maintainer), plus a Link: to patch.msgid. There is no
  Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body.** Record: the test builds a program where `run()` reaches
  a tail call through `subprog_tail()`, and also calls `callee_stack()`
  with 8 u64 args, so g and h go on the stack. fentry and fexit are
  attached to `callee_stack()`. Without the fix, the fexit trampoline
  places the tail-call-counter pointer where g belongs. The result is a
  corrupted return value (`actual -359789677662885869 != expected 204`).
- **1.4 Hidden fix?** Record: no. It is purely a test, and the bug fix
  itself is patch 1/9.

### Phase 2: Diff
- **2.1 Inventory.** Record: `prog_tests/tracing_struct.c` gains 59
  lines (two includes, `test_stack_arg_tailcall()` and a subtest hook).
  Two new BPF programs are added: `tracing_stack_arg_tailcall_tgt.c`
  (+59) and `tracing_stack_arg_tailcall_tracer.c` (+23). Nothing outside
  `tools/testing/selftests/bpf` changes.
- **2.2 Flow.** Record: there is a new `stack_arg_tailcall` subtest. It
  skips on architectures other than x86_64 and aarch64, and when clang
  lacks `__BPF_FEATURE_STACK_ARGUMENT`. It checks that fentry sees g=7
  and h=8, and that `callee_stack` returns 204 both directly and via
  fexit.
- **2.3 Bug category.** Record: not applicable. The test covers a
  trampoline/calling-convention bug: x86 `push rax` placed between the
  stack args and the return address.
- **2.4 Quality.** Record: self-contained, with skip paths for
  unsupported toolchains and architectures. It adds no kernel runtime
  code, so it has no runtime regression risk.

### Phase 3: Git history
- **3.1 Blame / introduction.** Record: the bug comes from 324c3ca6eed6
  ("bpf,x86: Implement JIT support for stack arguments"), which first
  appeared around next-20260519 and is an ancestor of HEAD. This tree
  has the buggy feature.
- **3.2 Fixes target.** Record: the fix 9f9c30435ca92 is in 7.3.6 as
  189c4356a409d. Its +/- lines are identical to upstream.
- **3.3 File history.** Record: `tracing_struct.c` in this tree already
  has 13cc6b788b1a3 (`test_int128_args`, `tracing_struct_int128`
  skeleton), which is the context this patch's hunks need. Later
  upstream tests in the same file (b68782116bfdc, 9c6fc12a8e4e2,
  8395b40318816) are separate patches.
- **3.4 Author.** Record: Yonghong Song is a long-time BPF core
  contributor and wrote both the fix and the test.
- **3.5 Dependencies.** Record: `bpf_tail_call_static` and `barrier_var`
  are present in `tools/lib/bpf/bpf_helpers.h`.
  `__BPF_FEATURE_STACK_ARGUMENT` is already used by several 7.3
  selftests (`stack_arg.c` and others). The only kernel prerequisite is
  the fix, which is already present.

### Phase 4: Mailing list
- **4.1 Thread.** Record: `b4 dig` matched [PATCH bpf-next v4 2/9]. The
  thread has 12 messages, and the only replies are the patchwork-bot
  "applied" notice on 0/9 and one reply on 8/9. There were no review
  objections on 2/9.
- **4.2 Reviewers.** Record: bpf@vger, ast, andrii, daniel and eddyz87
  were on the To/Cc list. Alexei applied the series.
- **4.3 Bug report.** Record: none. The failure output in the commit
  message comes from the author's own run.
- **4.4 Series.** Record: 9 patches. Only 1/9 (the fix) is in 7.3.6.
  Patches 3–9 deal with __int128 and by-value struct placement and are
  independent of this test. Patch 8/9 (refuse trampolines on unreliable
  static functions) is absent here; that only means 7.3 attaches the
  trampoline unconditionally, which this test needs anyway.
- **4.5 Stable discussion.** Record: none found in the thread.

### Phase 5: Code semantics
- **5.1–5.4 Functions and reach.** Record: this is test code only. The
  kernel path it exercises is the x86 `arch_prepare_bpf_trampoline`
  fexit path, for a target in a tail-call-reachable program whose callee
  takes stack args. That path is reachable by a privileged BPF user.
- **5.5 Similar patterns.** Record: none in 7.3. No existing 7.3
  selftest covers fentry/fexit on a BPF function with stack args; grep
  of `progs/*stack_arg*` for fentry/fexit found nothing. This test fills
  that gap.

### Phase 6: This tree
- **6.1 Buggy code and fix present?** Record: the tree is v7.3.6. Stack-
  arg JIT support exists for x86 and arm64 (`bpf_out_stack_arg_cnt`,
  `bpf_jit_supports_stack_args`), and the fix is present.
- **6.2 Backport difficulty.** Record: `git apply --check` succeeds on
  all three files, so it is a clean apply.
- **6.3 Related fixes.** Record: 189c4356a409d is present. There are no
  later upstream changes to the two new progs files.

### Phase 7: Subsystem
- **7.1 Subsystem.** Record: BPF selftests, testing the x86 BPF JIT
  (IMPORTANT tier).
- **7.2 Activity.** Record: the BPF stack-argument support is new and
  still changing quickly, so regression coverage in stable is useful.

### Phase 8: Impact and risk
- **8.1 Who is affected.** Record: only people who run BPF selftests.
- **8.2 Trigger.** Record: not applicable (test only).
- **8.3 Severity of the bug being guarded.** Record: silent argument
  corruption in BPF programs traced with fexit (HIGH correctness
  impact). The fix for it is already in 7.3.6.
- **8.4 Benefit vs risk.** Record: benefit is regression coverage for a
  fix backported to this exact tree. Risk is zero for kernel runtime,
  and the test skips itself where the toolchain lacks support.

### Phase 9: Synthesis
**For:**
- It is the dedicated companion test for a fix already in 7.3.6.
- It applies cleanly, uses only helpers this tree has, and adds no
  kernel code.

**Against:**
- It fixes no bug by itself.

**Unresolved:**
- I did not build or run the test.
- I did not confirm it passes on arm64 7.3 at runtime. arm64 passes args
  6–8 in x5–x7, so I expect it to pass.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (unchanged upstream since
merge) |
| 2. Fixes a real bug | FAIL alone; covers one that is fixed in this
tree |
| 3. Important issue | Not applicable; the covered bug is argument
corruption |
| 4. Small and contained | PASS (~140 lines, selftests only) |
| 5. No new features or APIs | PASS |
| 6. Applies to this tree | PASS (clean apply) |

**9.3 Exception category:** none formally. It is a selftest paired with
a backported fix, which stable routinely accepts.

### Verification
- [Phase 1] Read the commit message and tags from `git show
  6b26307ce6977` on origin/master (v7.4-rc5).
- [Phase 2] Read the diff: three files under
  `tools/testing/selftests/bpf`, no kernel changes.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git merge-base --is-ancestor 324c3ca6eed6 HEAD` succeeded,
  so the buggy commit is in the tree.
- [Phase 3] Found the fix backport 189c4356a409d ("[ Upstream commit
  9f9c30435ca9… ]"); its +/- lines diff identical to upstream.
- [Phase 3] grep confirmed `bpf_tail_call_static`, `barrier_var`,
  `__BPF_FEATURE_STACK_ARGUMENT` users and `tracing_struct_int128` exist
  in the tree.
- [Phase 4] `b4 dig -c 6b26307ce6977` found v4 2/9 at
  patch.msgid.link/20261016183049.1133231-1-yonghong.song@linux.dev.
- [Phase 4] Read the thread mbox: only the patchwork-bot "applied" reply
  (on 0/9) and one reply on 8/9; no stable discussion.
- [Phase 4] Listed the series commits upstream; only patch 1/9 is in
  7.3.6.
- [Phase 5] `git grep` found no existing fentry/fexit test on BPF
  functions with stack args in 7.3.
- [Phase 6] `git format-patch 6b26307ce6977` then `git apply --check`
  gave a clean apply.
- [Phase 6] `git log 6b26307ce6977..origin/master` on the new progs
  files showed no follow-up changes.
- [Phase 6] Checked afdbb4cdd3d27 (arm64 placement, not in 7.3): it
  covers 16-byte aligned args only and does not affect this u64 test.
- UNVERIFIED: the test was not built or run on x86_64 or arm64 v7.3.6.

The test is self-contained, applies cleanly, and covers a fix that 7.3.6
already ships.

**YES**

 .../selftests/bpf/prog_tests/tracing_struct.c | 59 +++++++++++++++++++
 .../progs/tracing_stack_arg_tailcall_tgt.c    | 59 +++++++++++++++++++
 .../progs/tracing_stack_arg_tailcall_tracer.c | 23 ++++++++
 3 files changed, 141 insertions(+)
 create mode 100644 tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tgt.c
 create mode 100644 tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tracer.c

diff --git a/tools/testing/selftests/bpf/prog_tests/tracing_struct.c b/tools/testing/selftests/bpf/prog_tests/tracing_struct.c
index 15b95d0235b52..8086586d3e196 100644
--- a/tools/testing/selftests/bpf/prog_tests/tracing_struct.c
+++ b/tools/testing/selftests/bpf/prog_tests/tracing_struct.c
@@ -5,6 +5,8 @@
 #include "tracing_struct.skel.h"
 #include "tracing_struct_many_args.skel.h"
 #include "tracing_struct_int128.skel.h"
+#include "tracing_stack_arg_tailcall_tgt.skel.h"
+#include "tracing_stack_arg_tailcall_tracer.skel.h"
 
 static void test_struct_args(void)
 {
@@ -146,6 +148,61 @@ static void test_int128_args(void)
 #endif
 }
 
+/*
+ * A trampoline on a function of a tail_call_reachable program keeps the tail
+ * call counter pointer on its stack, and has to hand the function its stack
+ * arguments past it.
+ */
+static void test_stack_arg_tailcall(void)
+{
+#if defined(__x86_64__) || defined(__aarch64__)
+	struct tracing_stack_arg_tailcall_tracer *tracer = NULL;
+	struct tracing_stack_arg_tailcall_tgt *tgt;
+	LIBBPF_OPTS(bpf_test_run_opts, topts);
+	int err, fd;
+
+	tgt = tracing_stack_arg_tailcall_tgt__open_and_load();
+	if (!ASSERT_OK_PTR(tgt, "tgt__open_and_load"))
+		return;
+	if (!tgt->rodata->has_stack_arg) {
+		test__skip();
+		goto out;
+	}
+	fd = bpf_program__fd(tgt->progs.run);
+
+	tracer = tracing_stack_arg_tailcall_tracer__open();
+	if (!ASSERT_OK_PTR(tracer, "tracer__open"))
+		goto out;
+
+	err = bpf_program__set_attach_target(tracer->progs.stack_entry, fd, "callee_stack");
+	err = err ?: bpf_program__set_attach_target(tracer->progs.stack_exit, fd, "callee_stack");
+	if (!ASSERT_OK(err, "set_attach_target"))
+		goto out;
+
+	err = tracing_stack_arg_tailcall_tracer__load(tracer);
+	if (!ASSERT_OK(err, "tracer__load"))
+		goto out;
+	err = tracing_stack_arg_tailcall_tracer__attach(tracer);
+	if (!ASSERT_OK(err, "tracer__attach"))
+		goto out;
+
+	err = bpf_prog_test_run_opts(fd, &topts);
+	if (!ASSERT_OK(err, "test_run") || !ASSERT_EQ(topts.retval, 0, "retval"))
+		goto out;
+
+	ASSERT_EQ(tracer->bss->stack_g, 7, "stack:g");
+	ASSERT_EQ(tracer->bss->stack_h, 8, "stack:h");
+	ASSERT_EQ(tgt->bss->ret_stack, 204, "stack ret");
+	ASSERT_EQ(tracer->bss->stack_ret, 204, "stack fexit ret");
+
+out:
+	tracing_stack_arg_tailcall_tracer__destroy(tracer);
+	tracing_stack_arg_tailcall_tgt__destroy(tgt);
+#else
+	test__skip();
+#endif
+}
+
 static void test_union_args(void)
 {
 	struct tracing_struct *skel;
@@ -181,6 +238,8 @@ void test_tracing_struct(void)
 		test_struct_many_args();
 	if (test__start_subtest("int128_args"))
 		test_int128_args();
+	if (test__start_subtest("stack_arg_tailcall"))
+		test_stack_arg_tailcall();
 	if (test__start_subtest("union_args"))
 		test_union_args();
 }
diff --git a/tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tgt.c b/tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tgt.c
new file mode 100644
index 0000000000000..5fde710c4e370
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tgt.c
@@ -0,0 +1,59 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+
+struct {
+	__uint(type, BPF_MAP_TYPE_PROG_ARRAY);
+	__uint(max_entries, 1);
+	__uint(key_size, sizeof(__u32));
+	__uint(value_size, sizeof(__u32));
+} jmp_table SEC(".maps");
+
+__u64 base;
+__u64 ret_stack;
+
+#if defined(__clang__) && defined(__BPF_FEATURE_STACK_ARGUMENT)
+
+const volatile bool has_stack_arg = true;
+
+/* g and h are on the stack, for the x86-64 kernel convention too. */
+static __noinline __u64 callee_stack(__u64 a, __u64 b, __u64 c, __u64 d,
+				     __u64 e, __u64 f, __u64 g, __u64 h)
+{
+	return a + b * 2 + c * 3 + d * 4 + e * 5 + f * 6 + g * 7 + h * 8;
+}
+
+/* No stack args of its own, so it can share a program with a tail call. */
+static __noinline __u64 call_stack(__u64 x)
+{
+	return callee_stack(x + 1, x + 2, x + 3, x + 4, x + 5, x + 6, x + 7,
+			    x + 8);
+}
+
+#else
+
+const volatile bool has_stack_arg = false;
+
+#endif
+
+/* Makes the program tail_call_reachable, though callee_stack() is not. */
+static __noinline int subprog_tail(void *ctx)
+{
+	int ret = 0;
+
+	bpf_tail_call_static(ctx, &jmp_table, 0);
+	barrier_var(ret);
+	return ret;
+}
+
+SEC("syscall")
+int run(void *ctx)
+{
+#if defined(__clang__) && defined(__BPF_FEATURE_STACK_ARGUMENT)
+	ret_stack = call_stack(base);
+#endif
+	return subprog_tail(ctx);
+}
+
+char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tracer.c b/tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tracer.c
new file mode 100644
index 0000000000000..1800e7b7afe2d
--- /dev/null
+++ b/tools/testing/selftests/bpf/progs/tracing_stack_arg_tailcall_tracer.c
@@ -0,0 +1,23 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026 Meta Platforms, Inc. and affiliates. */
+#include <vmlinux.h>
+#include <bpf/bpf_helpers.h>
+
+long stack_g, stack_h, stack_ret;
+
+SEC("fentry/callee_stack")
+int stack_entry(unsigned long long *ctx)
+{
+	stack_g = ctx[6];
+	stack_h = ctx[7];
+	return 0;
+}
+
+SEC("fexit/callee_stack")
+int stack_exit(unsigned long long *ctx)
+{
+	stack_ret = ctx[8];
+	return 0;
+}
+
+char _license[] SEC("license") = "GPL";
-- 
2.53.0

