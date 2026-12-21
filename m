Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875260;
	b=mFGqyWuatFrKpKowei0ExLW/EvoIyYsjNzoDIjmRHVne/p2MtAwjtLYQPah1rBFYSAWk
	 qgR9k3i+KFMr9ddZULaJcZ0j1jnvvUSs/vGqCkAHZitWEXqx6/xI+1z4Slw4cXZEqF/+7
	 kt0chltXkKN+5U1tE4mU1hPqeTElhCrvw1VVcDyipuy0gZvFi3Xs85GWgIz2NEV//ClsY
	 bhoPyy7hLTw72sxGNVMb1mS9Vc8RjZhta3FvJsIya+WcJ3yfhC35P9ddxdMTqXpue86KC
	 GKZjIRRDBHjn/n4p7+xJ3jd+2wQLwlTxsu5acmjChcfuYLOlsqGKUj0f4c2aKN6Ir1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=uYLMBpiNiF3yDZuNxJYdqB9c8NngZpzjl8Na6/5YidU=;
	b=Cddv9i4KV080ph0pM3KKtDd++v9Y7ABzk9o/hiSHMUYiyqO2IgVqlR13qmYxyno90RsI
	 fEfXySFQjcE6FkMwQ2npKfWniM04f1VW5el1/uDADQt4YIuzu4HTCalyzUtL5Nx7awH+p
	 VpmLcfh81pL6AiwbXAESquZCrIJDz+uEwbXCg9MijT3xUTLddBPzoRCgI1OaKUQwKnB6R
	 PNj6GmoC4te3FivmWxOnRjpdfJnYy0hBH1zw/d5+yXm9VerNGd6jZMxkzLDFAuXrJuyBw
	 0yvMfd+Q12eHAdy4l0QhAst/ZEBIigGWJq5FQR/gxNxeG+VSSeZP8wLbypLbGzpUaLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE+HVm07;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4146F6195CC9;
	Mon, 21 Dec 2026 17:47:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iE+HVm07
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 036791F000E4;
	Mon, 21 Dec 2026 17:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875260;
	bh=uYLMBpiNiF3yDZuNxJYdqB9c8NngZpzjl8Na6/5YidU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iE+HVm07fOeRXF3KcWtVxnbH+QgOtHtpG+6syX819nIfJ4oQbO7UoHmM/XUmPvf+O
	 Ao0o5WmBx+KLVmZJzeYkA0jqYPZVLPX3qWS5e/6xY2v4GoWCbLkSTQHrTgaxHqy0J9
	 3lmo9JFYw+EoTeb97Dy31Iqvgm1ANwAHoCjfWvNCfN/N1Oqf1s5IYRQb2WKnscu//i
	 NuXteB+sHE7pPROfCpPM6Re+5wFo4Q00Vr9AypeI0IjU4Wcs9c3Wx1Frd18PZEj1k5
	 5ZTahq5Vo2vdC5YCvzYhsQ5AWc+SBvoh/kVSQ2Op7ctQW2Iq9VRC87Aid5H6q2AdIH
	 V83j6x7G3q4wA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: Test stack arguments across may_goto
Date: Mon, 21 Dec 2026 12:07:19 -0500
Message-ID: <20261221171316.1184659-1124-sashal@kernel.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit b433cdb1cc4f599d840ab33d97f8498625bef629 ]

Each test passes arguments 6-8 on the stack. Thus it uses all the registers
in which the JITs of x86-64, arm64 and riscv64 pass stack arguments.

  may_goto                                     then
  -------------------------------------------  ---------------------------
  70000 iterations in the callee               the callee reads the args
  the time is up in the callee                 the callee reads the args
  70000 iterations in the caller, after the    the caller calls the callee
  writes of the args

70000 iterations have one look at the clock. Without the fix on x86-64 the
second test fails, and the first test fails with the hpet clocksource. The
third test passes there. The result depends on the registers that the C
code uses.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261027190314.1440199-20-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for 7.3.6. The commit is only a selftest, but the bug it
checks is real and its fix is already in this tree, and the test applies
cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `selftests/bpf`, verb "Test". It adds
  regression tests for passing stack arguments across `may_goto`.
- **1.2 Tags.** Signed-off-by Alexei Starovoitov (BPF maintainer) and a
  Link to patch 19/19 of "[PATCH v2 bpf 00/19]". It has no Fixes:,
  Reported-by: or Cc: stable tags.
- **1.3 Body.** Three tests pass arguments 6–8 on the stack, which
  covers every register the x86-64, arm64 and riscv64 JITs use for stack
  arguments.
  - Without the fix on x86-64, test 2 fails, and test 1 fails when the
    clocksource is hpet. Test 3 passes either way.
  - The fix it checks is patch 18/19, 4d0f560f4926 ("bpf: Keep stack
    arguments in arch_bpf_timed_may_goto()").
  - That fix's message describes a program that writes through a kernel
    address taken from a corrupted stack argument and crashes the
    kernel. Reaching it needs hand-written asm and CAP_BPF.
- **1.4 Hidden fix?** No. This changes only test code, no kernel code.

## Phase 2: Diff

- **2.1 Scope.** One file,
  `tools/testing/selftests/bpf/progs/verifier_stack_arg.c`, with 119
  lines added and none removed. It adds three naked 8-argument subprogs
  and three `SEC("tc")` tests, each expecting `__retval(876)`.
- **2.2 Flow.** These are new tests placed inside the existing `#if
  x86||arm64 && __BPF_FEATURE_STACK_ARGUMENT` block. The `#else` dummy
  test is unchanged.
- **2.3 Category.** Test coverage for a register-clobber bug: the stack-
  argument registers r9 / x5–x7 / a5–a7 were overwritten when
  `arch_bpf_timed_may_goto()` called into C code.
- **2.4 Quality.** The tests are self-contained and touch nothing at
  runtime, so kernel risk is zero.

## Phase 3: Git history

- **3.1 Origin of the tested code.** The test file comes from
  00c3ac4292a6b and is in this tree. The x86 and arm64 stack-argument
  JITs (324c3ca6eed6, 235b2fe772f5) are in HEAD. The riscv JIT
  (ba754185f902) is not, and this tree's test gate is x86/arm64 only.
- **3.2 The fix being tested.** Upstream 4d0f560f4926 is already in
  7.3.y as 009c5c6acd08f (v7.3.6~148). I checked that x86 saves and
  restores r9 and arm64 saves and restores x5–x7 in this tree.
- **3.3 Related changes.** Patch 19/19 of a bpf.git fixes series; its
  only real dependency is 18/19, which is present. Two upstream commits
  are missing here, 8928f5ffdb65f (`__skip` placeholder) and
  8342d47ad791d, but they only shift context.
- **3.4 Author.** The BPF maintainer.
- **3.5 Dependencies.**
  - Stack arguments 6–8 are within this tree's limit:
    `MAX_BPF_FUNC_ARGS` is 12 and up to 7 stack arguments are allowed.
  - The verifier here does not reject `may_goto` in subprogs that take
    stack arguments.
  - 90aedf8854c05 is absent, but the tests write every argument before
    the call, so they don't need it.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` found [PATCH v2 bpf 19/19] at https://patch.m
  sgid.link/20261027190314.1440199-20-alexei.starovoitov@gmail.com.
  Patchwork-bot says the series was applied to bpf/bpf.git.
- **4.2 Review.** The 25-message thread has no NAKs on 19/19.
- **4.3 Bug report.** None. The author found it himself.
- **4.4 Discussion on the fix.** A bpf-ci bot reply to 18/19 raised a
  similar LD_ABS issue. Alexei called that a separate, low-priority bug,
  so it doesn't affect this test.
- **4.5 Stable discussion.** None found.

## Phase 5: Code semantics

- **5.1 / 5.2 / 5.3 / 5.4** Only the test_loader runs these programs.
  The kernel path they exercise is the JIT's timed `may_goto` →
  `arch_bpf_timed_may_goto()` → `bpf_check_timed_may_goto()`.
- **5.5** No similar tests exist; nothing else in this file uses 8
  arguments or `may_goto`.

## Phase 6: This tree (v7.3.6)

- **6.1** The file, both JITs and the fix are all present.
- **6.2** `git apply --check` succeeds with an offset of -1 line.
- **6.3** No equivalent test exists yet.

## Phase 7: Subsystem

- **7.1** BPF selftests, part of the kernel's own test coverage. They
  matter to anyone running kselftests on stable.
- **7.2** The area is very active upstream.

## Phase 8: Impact and risk

- **8.1** Only selftest users are affected.
- **8.2** Not applicable.
- **8.3** The test guards against a kernel crash or arbitrary write
  (CAP_BPF, hand-written asm), whose fix is already shipped in 7.3.6.
- **8.4** Benefit: a regression test for a fix in this tree on x86 and
  arm64. Risk: none to the kernel; at worst a test failure if this
  tree's verifier rejects something, which I couldn't run to confirm.

## Phase 9: Synthesis

**For:**
- The fix it validates is already in 7.3.6.
- It applies cleanly and only adds tests.
- It comes from a bpf (fixes) series and covers a memory-safety bug.

**Against:**
- It is not a kernel fix in itself, so it doesn't meet stable rule 2 on
  its own terms.

**Stable rules:**

| Rule | Result | Evidence |
|---|---|---|
| 1. Obviously correct | PASS | Simple asm tests |
| 2. Fixes a real bug | FAIL | Test only; it covers a real bug whose fix
is present |
| 3. Important issue | Not applicable | — |
| 4. Small and contained | PASS | 119 lines, one file |
| 5. No new features or APIs | PASS | — |
| 6. Applies to this tree | PASS | Offset -1 |

Selftests that come with an already-backported fix are routinely taken
into stable.

## Verification

- [Phase 1] Read the upstream commit b433cdb1cc4f5 and its companion fix
  4d0f560f4926 on linus-next.
- [Phase 3] `merge-base --is-ancestor`: 324c3ca6eed6 and 235b2fe772f5
  are in HEAD; ba754185f902, 7687f1cbbaf8f and 90aedf8854c05 are absent.
  The fix is in as 009c5c6acd08f (`[ Upstream commit 4d0f560f4926… ]`,
  v7.3.6~148).
- [Phase 3] Confirmed `pushq/popq %r9` in
  arch/x86/net/bpf_timed_may_goto.S and the x5–x7 save/restore in the
  arm64 .S file.
- [Phase 4] `b4 dig` and `lei q --threads` fetched 25 messages,
  including the patchwork-bot "applied to bpf/bpf.git" notice and the
  bot+bpf-ci exchange about LD_ABS.
- [Phase 5] Checked the verifier: `MAX_BPF_FUNC_ARGS` is 12 with 5
  register arguments, and the only x86 stack-argument restriction is
  turning off the private stack.
- [Phase 6] `git describe` gives v7.3.6, and `git apply --check`
  succeeds (hunk at 432, offset -1).
- UNVERIFIED: I did not run the tests on 7.3.6. That needs a clang with
  `__BPF_FEATURE_STACK_ARGUMENT`.

**YES**

 .../selftests/bpf/progs/verifier_stack_arg.c  | 119 ++++++++++++++++++
 1 file changed, 119 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
index 14152dae2a8f0..b89eb1de93c91 100644
--- a/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
+++ b/tools/testing/selftests/bpf/progs/verifier_stack_arg.c
@@ -432,6 +432,125 @@ __naked void stack_arg_sequential_calls(void)
 	);
 }
 
+/*
+ * A JIT passes the first stack arguments in registers. may_goto is not a call: they must be
+ * the same after it, also when it looks at the clock. That is once in 65535 iterations.
+ */
+__naked __noinline __used
+static long loops_then_reads_8args(long a, long b, long c, long d, long e, long f, long g, long h)
+{
+	asm volatile (
+		"r1 = 0;"
+	"1:"
+		"may_goto 2f;"
+		"r1 += 1;"
+		"if r1 < 70000 goto 1b;"
+	"2:"
+		"r0 = *(u64 *)(r11 + 8);"
+		"r1 = *(u64 *)(r11 + 16);"
+		"r0 += r1;"
+		"r1 = *(u64 *)(r11 + 24);"
+		"r0 += r1;"
+		"exit;"
+	);
+}
+
+SEC("tc")
+__description("stack_arg: may_goto looks at the clock, then the callee reads its args")
+__success __retval(876)
+__naked void stack_arg_may_goto_in_callee(void)
+{
+	asm volatile (
+		"r1 = 1;"
+		"r2 = 2;"
+		"r3 = 3;"
+		"r4 = 4;"
+		"r5 = 5;"
+		"*(u64 *)(r11 - 24) = 800;"
+		"*(u64 *)(r11 - 16) = 70;"
+		"*(u64 *)(r11 - 8) = 6;"
+		"call loops_then_reads_8args;"
+		"exit;"
+		::: __clobber_all
+	);
+}
+
+__naked __noinline __used
+static long spins_then_reads_8args(long a, long b, long c, long d, long e, long f, long g, long h)
+{
+	asm volatile (
+	"1:"
+		"may_goto 2f;"
+		"goto 1b;"
+	"2:"
+		"r0 = *(u64 *)(r11 + 8);"
+		"r1 = *(u64 *)(r11 + 16);"
+		"r0 += r1;"
+		"r1 = *(u64 *)(r11 + 24);"
+		"r0 += r1;"
+		"exit;"
+	);
+}
+
+SEC("tc")
+__description("stack_arg: the time of may_goto is up, then the callee reads its args")
+__success __retval(876)
+__naked void stack_arg_may_goto_timeout_in_callee(void)
+{
+	asm volatile (
+		"r1 = 1;"
+		"r2 = 2;"
+		"r3 = 3;"
+		"r4 = 4;"
+		"r5 = 5;"
+		"*(u64 *)(r11 - 24) = 800;"
+		"*(u64 *)(r11 - 16) = 70;"
+		"*(u64 *)(r11 - 8) = 6;"
+		"call spins_then_reads_8args;"
+		"exit;"
+		::: __clobber_all
+	);
+}
+
+__naked __noinline __used
+static long reads_8args(long a, long b, long c, long d, long e, long f, long g, long h)
+{
+	asm volatile (
+		"r0 = *(u64 *)(r11 + 8);"
+		"r1 = *(u64 *)(r11 + 16);"
+		"r0 += r1;"
+		"r1 = *(u64 *)(r11 + 24);"
+		"r0 += r1;"
+		"exit;"
+	);
+}
+
+SEC("tc")
+__description("stack_arg: may_goto looks at the clock between the stores of the args and the call")
+__success __retval(876)
+__naked void stack_arg_may_goto_in_caller(void)
+{
+	asm volatile (
+		"*(u64 *)(r11 - 24) = 800;"
+		"*(u64 *)(r11 - 16) = 70;"
+		"*(u64 *)(r11 - 8) = 6;"
+		"r6 = 0;"
+	"1:"
+		"may_goto 2f;"
+		"r6 += 1;"
+		"if r6 < 70000 goto 1b;"
+	"2:"
+		"r1 = 1;"
+		"r2 = 2;"
+		"r3 = 3;"
+		"r4 = 4;"
+		"r5 = 5;"
+		"call reads_8args;"
+		"exit;"
+		::: __clobber_all
+	);
+}
+
 #else
 
 SEC("socket")
-- 
2.53.0

