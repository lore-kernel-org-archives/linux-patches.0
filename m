Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873618;
	b=Hae6fMrzOcw3BX5eIDINC8qcXrfVxCjXRDMFoRlb/E1tBTi/E1t2or5Knxf+MZiV/0hk
	 /2zGdAFpyTnkH/VZZYdoFNQkbeIUf3TyePaZWpyZkkTRFfezud50tTRXPmALVc7fSiZaN
	 XtGdDika5vbXUTwE1MvYsV+nSkAafsB8fzsX4PaXHrNa+ybTdVTrjwXAj3pbY2rZemL90
	 nkj3ZW1bz93IW48bwSi72FH6baPXb6762Iezf6WfXs4tuFU3aD0z25DD5riyGl8m4t1UI
	 g1ni+7eUrcqL3vWGNxwlf0rnsw9lJN/UIuVh/XRENASJnIQ3oKmsXUIH6WfSRYB+eyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=F4Jy2cNSh6awsFeWf1vpvlxorfxZ1Y1SYx0qRJOHhiw=;
	b=jWwR29AGj47ZZN1fl9Kb17QPONpzkfCLcXn+QL3ceS2vLSiW4gclCg3NG4eGgTVGTrix
	 w396bOg9Y+h+2GRuNMIiX2EFFup6KY2ykE8c3vDRDFItBkg1UWmxXOzZGR9bCJ2dcLQyy
	 PaOhYQd/JdCmHuhHHK7jvhEPdCMuis4yYIoMCwIxGZUXLF/xNGdVK596gpMgaZbOm3m5x
	 vCegN+sZ2gxYiWw8QnjghdYYGiV7N5KBunNXMdxEXsi9BbB/NQ8mgMDqqC2i+Ndp8046W
	 L4I8/jtW5lVF9BQDyFSYR3LUABBhNTyQ9n31Qvamif7eYyfYHKbNWxquFA39t9MdOjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxbm5dy2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B38D606A64C;
	Mon, 21 Dec 2026 17:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxbm5dy2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FDFB1F000E8;
	Mon, 21 Dec 2026 17:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873618;
	bh=F4Jy2cNSh6awsFeWf1vpvlxorfxZ1Y1SYx0qRJOHhiw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kxbm5dy2paXQdUSYoUPH8JY1HrgCm4ZEdfxJnu2bahey8AT2Pm180jVVmKUBoR4Zb
	 zpSL/bYcAJqOt6NObJiseMKLxZSCtIslrgjHZ0IhP0IKpZ2KV0RDr/d49BiPoVCm4k
	 dBSpYhjrNWwSiyAwahQLTKRhzxoWi62rmcAbBQm5cnnbHZG60+1VbfmWGLeO74iQW9
	 cgPKsnLP/RHV0d/xKQwd6GFHZHhdZKFGpNRq9tTKj+BjBYiV5qHAL+J56i9AxZ4pQ9
	 yIvXoTOBQTepqYXHpYZ6aILDLET0Kx76rLAB6+srO0OwTOGHstarUyxbY9ZfRwscSt
	 ytlcBHNSuACKg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Woojin Ji <random6.xyz@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: Test out-of-range index bits in bpf_get_func_arg()
Date: Mon, 21 Dec 2026 11:52:23 -0500
Message-ID: <20261221171316.1184659-228-sashal@kernel.org>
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

From: Woojin Ji <random6.xyz@gmail.com>

[ Upstream commit 38dbc3047a2fa706f6b4485679eb5eb62ff55b87 ]

The inlined expansion of bpf_get_func_arg() bounds-checks only the low 32
bits of the index, so a helper prototype that keeps the upper bits of the
index is needed to reach it.

Add check_wide_index() and call it from the fexit and tp_btf tests. It
drives the helper with indices that have upper bits set and with indices
whose low 32 bits are out of range, and it checks that the destination is
left untouched when the helper reports -EINVAL. Without the previous patch
the wide index is shifted as 64-bit and the load uses an address far
outside the context.

Signed-off-by: Woojin Ji <random6.xyz@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Link: https://patch.msgid.link/20261018-get-func-arg-v2-2-048848b3eddf@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6 (YES). It's the regression test
for a fix this tree already has, and it applies cleanly.

**The fix it tests is already here.** The companion patch is
`1c1dda9ba9f3a ("bpf: Zero-extend the index in inlined
bpf_get_func_arg()")`. It was backported as `85f8579916b99` and first
shipped in v7.3.6. `kernel/bpf/fixups.c:2333` already has
`BPF_ALU32_IMM(BPF_LSH, BPF_REG_2, 3)`. That fix closes a real verifier
hole. The inlined helper checked only the low 32 bits of the index, then
shifted all 64 bits to compute the address. An index like `1ULL << 32`
passed the check as index 0, and the load then read from `ctx + (1ULL <<
35)`, far outside the context.

**It applies cleanly.** The local test file is byte-identical to the
file this patch was written against, and `git apply --check` passes.

**It runs as-is here.** The harness already checks the two result
variables the test feeds into. Both traced functions exist in this tree
and are called with arguments 2 and 3, which the test assumes.

**There is precedent in this branch.** 31 commits since v7.3 touch the
BPF selftests, and that includes fix-plus-test pairs. One pair is from
the same author: `69fdbe63e1691` with its test `e693da913d2cd`.

**Risk is effectively zero.** It is 36 added lines in one test program
and touches no kernel code.

---

## Phase 1: Commit message
- **1.1** Subject: `selftests/bpf`, verb "Test". It adds coverage for
  out-of-range index bits in `bpf_get_func_arg()`. It is a test, not a
  code fix.
- **1.2** Tags: Signed-off-by Woojin Ji (author) and Alexei Starovoitov
  (BPF maintainer); Acked-by Jiri Olsa; Link to the v2 patch 2/2
  message. There is no Fixes:, Reported-by: or Cc: stable.
- **1.3** The body says the helper's inlined form checks only the low 32
  bits of the index. Without the previous patch, a wide index is shifted
  as a 64-bit value and the load lands far outside the context. The test
  sends indices with high bits set. It checks that low-32 in-range
  values select arguments 0 and 1, and that out-of-range values return
  -EINVAL without writing to the destination.
- **1.4** This is not a hidden fix. It only verifies `1c1dda9ba9f3a`.

## Phase 2: The diff
- **2.1** One file,
  `tools/testing/selftests/bpf/progs/get_func_args_test.c`, +36/-0. It
  adds a function-pointer alias `bpf_get_func_arg_wide` and a helper
  `check_wide_index()`. Two programs now call it: `test2` (fexit) and
  `tp_test2` (tp_btf).
- **2.2** Before the change, only indices 0, 1 and 2 were tested. After
  it, eight more checks run with bit 32 or bit 59 set: four in range and
  four out of range.
- **2.3** It is regression coverage for an out-of-bounds read reachable
  from the verifier.
- **2.4** It is test-only with no runtime kernel risk. Its only
  weakness: it could fail in a tree that lacks the fix, and this tree
  has the fix.

## Phase 3: Git history
- **3.1** The local file's last change is `c1eee8d1e84fd`. Its blob
  `1bf47f64d0967` matches the parent of `38dbc3047a2fa` in linux-next
  exactly.
- **3.2** The companion's Fixes: target is `f92c1e183604`, first in
  v5.17-rc1, and it is an ancestor of HEAD.
- **3.3** The series has two patches: the fix (1/2) and this test (2/2).
  The fix is already in this tree as `85f8579916b99`, so no other
  prerequisites are needed.
- **3.4** The author has an earlier fix-plus-test pair in this tree
  (`69fdbe63e1691` and `e693da913d2cd`). This series was applied by
  Alexei Starovoitov, the BPF maintainer.
- **3.5** The only dependency is the fix, which is present.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds the series `[PATCH bpf v2 0/2]` dated
  2026-10-18; v2 was applied. It was posted against `bpf`, the fixes
  tree.
- **4.2** Recipients included the BPF maintainers and reviewers (ast,
  daniel, andrii, eddyz87, jolsa, yonghong, martin.lau, song), plus
  linux-kselftest and LKML.
- **4.3** There is no bug report. The thread has one reply from the bpf-
  ci AI bot on patch 1/2. It questions only a changelog statement about
  the raw_tp bound. It confirms the code is correct and that the shifted
  value fits in 32 bits.
- **4.4** There are no NAKs. The patchwork bot confirmed that both
  patches were applied.
- **4.5** I found no stable-specific discussion.

## Phase 5: Code analysis
- **5.1** Functions touched: `check_wide_index()` (new), `test2`,
  `tp_test2`.
- **5.2** The results are checked by
  `prog_tests/get_func_args_test.c:40` (test2) and `:44` (test6).
- **5.3** Traced functions: `bpf_fentry_test2(int a, u64 b)`, called
  with 2 and 3 in `net/bpf/test_run.c:705`, and
  `trace_bpf_testmod_fentry_test2_tp` in `bpf_testmod.c:537`. Both exist
  locally and match the test's assumptions.
- **5.4** Both program types are TRACING programs, so both hit the
  inlined expansion in `bpf_do_misc_fixups()`. The fexit path reads the
  argument count from `ctx-8`; the raw_tp path uses the BTF argument
  count minus one.
- **5.5** Not applicable; this is a test.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6. The fixed code is present at
  `kernel/bpf/fixups.c:2317-2336`.
- **6.2** It applies cleanly (`git apply --check` passes).
- **6.3** The fix is already applied as `85f8579916b99`. This test is
  the missing coverage for it.

## Phase 7: Subsystem
- **7.1** BPF selftests. Coverage for the BPF verifier, which is
  important for security.
- **7.2** It is active in stable: 31 commits since v7.3 touch the BPF
  selftests.

## Phase 8: Impact and risk
- **8.1** It affects only people running the BPF selftests, such as
  stable CI and distribution testing.
- **8.2** Not applicable; no runtime trigger.
- **8.3** The benefit is regression detection for an out-of-bounds
  kernel read, which is serious if the fix ever regresses in this
  branch.
- **8.4** Benefit is moderate and risk is effectively zero.

## Phase 9: Synthesis
- **9.1** For: the fix it tests is in this tree, it applies cleanly, the
  maintainer applied it and Jiri Olsa acked it, the branch already takes
  this kind of pair, and it has no runtime impact. Against: it fixes
  nothing on its own. Open question: I did not build or run the test
  locally.
- **9.2** Stable rules:
  1. Correct and tested: PASS (reviewed and acked).
  2. Real bug: PASS (it covers a real fix that this tree has).
  3. Important: PASS (it guards a fix for an out-of-bounds read).
  4. Small: PASS (+36 lines, one file).
  5. No new features: PASS (test only).
  6. Applies: PASS (verified).
- **9.3** It falls under "selftest accompanying a backported fix".
- **9.4** YES.

## Verification
- [Phase 1] Read the full commit `38dbc3047a2fa` in `linux-next/master`.
  Its parent is `1c1dda9ba9f3a`, the fix.
- [Phase 2] Reviewed the diff: one file, +36 lines, two call sites
  added.
- [Phase 3] `git merge-base --is-ancestor f92c1e183604 HEAD`: present,
  first in v5.17-rc1.
- [Phase 3] Found the local backport of the fix, `85f8579916b99`, with
  `[ Upstream commit 1c1dda9ba9f3a... ]`. `git describe --contains`
  gives `v7.3.6~517`.
- [Phase 3] `git rev-parse` showed the local test file and the upstream
  parent have the same blob, `1bf47f64d0967`.
- [Phase 3] Same author's earlier pair `69fdbe63e1691` + `e693da913d2cd`
  is present in this tree.
- [Phase 4] `b4 dig -a` found series v2 0/2 dated 2026-10-18. The saved
  thread has one bpf-ci bot reply, which questions only the changelog
  and confirms the code. The patchwork bot reports both patches applied.
- [Phase 5] Grep confirmed the harness assertions (lines 40 and 44),
  `bpf_fentry_test2(2, 3)` in `test_run.c`, and the testmod tracepoint.
- [Phase 6] `git describe HEAD` gives v7.3.6. `fixups.c:2333` already
  has the 32-bit shift. `git format-patch | git apply --check` passed.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests/bpf` lists 31
  commits, including fix-plus-test pairs.
- UNVERIFIED: I did not build or run the selftest on this tree. The pass
  expectation rests on the identical test file and the fix being
  present.

**YES**

 .../selftests/bpf/progs/get_func_args_test.c  | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/get_func_args_test.c b/tools/testing/selftests/bpf/progs/get_func_args_test.c
index 1bf47f64d0967..9b0beb58d88d5 100644
--- a/tools/testing/selftests/bpf/progs/get_func_args_test.c
+++ b/tools/testing/selftests/bpf/progs/get_func_args_test.c
@@ -6,6 +6,40 @@
 
 char _license[] SEC("license") = "GPL";
 
+/* Keep the upper index bits: the inlined expansion must truncate them. */
+static long (*bpf_get_func_arg_wide)(void *ctx, __u64 n, __u64 *value) =
+	(void *)BPF_FUNC_get_func_arg;
+
+/* Both traced functions are called with arguments 2 and 3. */
+static __always_inline int check_wide_index(void *ctx)
+{
+	__u64 a = 0, z = 0xdeadbeefdeadbeefULL;
+	__s64 err;
+	int ok = 1;
+
+	/* The index is truncated to u32, so these select arguments 0 and 1. */
+	err = bpf_get_func_arg_wide(ctx, 1ULL << 32, &a);
+	ok &= err == 0 && ((int)a == 2);
+	err = bpf_get_func_arg_wide(ctx, (1ULL << 32) | 1, &a);
+	ok &= err == 0 && a == 3;
+	err = bpf_get_func_arg_wide(ctx, 1ULL << 59, &a);
+	ok &= err == 0 && ((int)a == 2);
+	err = bpf_get_func_arg_wide(ctx, (1ULL << 59) | 1, &a);
+	ok &= err == 0 && a == 3;
+
+	/* Out of range: -EINVAL and no store into the destination. */
+	err = bpf_get_func_arg_wide(ctx, (1ULL << 32) | 2, &z);
+	ok &= err == -EINVAL && z == 0xdeadbeefdeadbeefULL;
+	err = bpf_get_func_arg_wide(ctx, (1ULL << 32) | 0xffffffffULL, &z);
+	ok &= err == -EINVAL && z == 0xdeadbeefdeadbeefULL;
+	err = bpf_get_func_arg_wide(ctx, (1ULL << 59) | 2, &z);
+	ok &= err == -EINVAL && z == 0xdeadbeefdeadbeefULL;
+	err = bpf_get_func_arg_wide(ctx, (1ULL << 59) | 0xffffffffULL, &z);
+	ok &= err == -EINVAL && z == 0xdeadbeefdeadbeefULL;
+
+	return ok;
+}
+
 __u64 test1_result = 0;
 SEC("fentry/bpf_fentry_test1")
 int BPF_PROG(test1)
@@ -63,6 +97,7 @@ int BPF_PROG(test2)
 	/* return value */
 	err = bpf_get_func_ret(ctx, &ret);
 	test2_result &= err == 0 && ret == 5;
+	test2_result &= check_wide_index(ctx);
 	return 0;
 }
 
@@ -162,6 +197,7 @@ int BPF_PROG(tp_test2)
 	/* not valid argument */
 	err = bpf_get_func_arg(ctx, 2, &z);
 	test6_result &= err == -EINVAL;
+	test6_result &= check_wide_index(ctx);
 
 	return 0;
 }
-- 
2.53.0

