Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874064;
	b=fDou5otJEJxXfwYF6701ZfYDBLYLdu2fdOVTSyJmK1+m2i4aA5XMDavGzmG/xhD2qF2L
	 29MO2mq8H/tHH8TNgQxXtH1MJdOuQNTjWU62eRSkZXPffl6zdnNL16gaK91sd54t96jT2
	 +L1U+tiBJokViMLHDpUN08kSkgX+pyk7QYDwEJehcg43FkFFG9uZjQ4n35RiQaP9uH+G7
	 o1EN1nYTqOd1br1r0JqPsbWPldPyEsR2FySgANO437rcUVfZl320rMXBjrl0zvZE4ojw5
	 01eGPM9MUXVwemPQgpvsgOgybfeKckjc/J65za+tipEJWRtEbYw2EPZIIjD7sKT9sXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874064;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=a3spmSHbZ/J1I2iEGLiYRX6dFi2CbnGj+aImBixECFk=;
	b=CPEOpGvd9YearED7IkF0Xd7dlp/8ogKQpkLmjDCKlEARSshPDNJ333jmMu7FdXMNRzDe
	 ZoR0icDhKzKCsacNO8NK+72wHlT8hp5FrzxAyBC14/tEDZIBWHf67AE1Rg+wOpwaz9Kn1
	 AWzZeJ9Vk4PrzmQTeAz3pZ/D3sgOnNs289yZCjTKpkTTi/HBNO0gpb0Qhr1I9j46uylZb
	 9W1Wo3ft7tRwcKnOekgaJCl7XNCEPot9PN6rLacRKtrZRnSck3OpldUWXtUlYC2n0KPZX
	 eJ/qyhsAMnNdWXgN4mZzEXUSmnmsOKzVWeQBebcAoIi2y+l9HmaWB9jGdaLXH4rcqZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCbiFuub;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9197D606C8A2;
	Mon, 21 Dec 2026 17:27:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iCbiFuub
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 161921F008B4;
	Mon, 21 Dec 2026 17:27:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874064;
	bh=a3spmSHbZ/J1I2iEGLiYRX6dFi2CbnGj+aImBixECFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iCbiFuub1yurdIHEUXSf8ax3QSS8sLHALkzbdNQnHUjIdgjsMvVzInH0noFhPuUav
	 k8jFzJyg3/uD9TtQZpap8ROTLsMHYNpqe5UpgPhaSNrG5aEevRmhLjMWJs+nbR6TDq
	 aGauN71/2hjLoyAbSauCTCKrS5lpFiMtjeqpXrombp0FsPR3rnKFU8wYYPmE35o/Bd
	 06eSxsebhkfL9J+gyJpghhcY3FlMjdE7TKHV7hPGLRZvfMCZjXq9/tfjpRN7/Vg2d8
	 wIhEzUaPjG0BfLliHTbGTVchyWCIO019zOOy8p8sO+CZwJtTzdbU93vUHqppjiGcid
	 cBrsAm7D/VhJw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Leon Hwang <leon.hwang@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: Test tracing_multi link with BTF ids of the same address
Date: Mon, 21 Dec 2026 11:56:15 -0500
Message-ID: <20261221171316.1184659-460-sashal@kernel.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 5f8cf2e471769374ddcfcbe2eb8c977d652de156 ]

The stub of a syscall without arguments is an alias of its __do_sys_
function. Find such pair where both have BTF ids. Which ones do depends
on the compiler, so don't hard code the names. Check that each id can be
attached and that the attach of both in one link fails with -EINVAL.

With CONFIG_DEBUG_INFO_BTF_INLINE vmlinux BTF has 26 names with more
than one BTF_KIND_FUNC:

  [117318] FUNC 'hash' type_id=76715 linkage=static
  [117319] FUNC 'hash' type_id=76722 linkage=static
  [117320] FUNC 'hash' type_id=76789 linkage=static

while there is one 'hash' in kallsyms. tracing_multi_bench_attach skips
the names that are not unique in kallsyms only and passes all three ids
to the kernel. Take the first id of the name.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Leon Hwang <leon.hwang@linux.dev>
Acked-by: Jiri Olsa <jolsa@kernel.org>
Link: https://lore.kernel.org/bpf/20261011164836.2233874-3-alexei.starovoitov@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'd backport this selftest to v7.3.6. It is the second half of a two-
patch series, and the first half, the kernel fix, is already in this
tree as 6573d2f1de8a7. The test has no effect on the running kernel, and
`git apply --check` shows it applies cleanly here. With it, 7.3.y gets a
regression test for a kernel panic fix it already carries.

## Phase 1: Commit message forensics
- **1.1 Subject:** `selftests/bpf:`, verb "Test". It adds a regression
  test showing that a tracing_multi link rejects two BTF ids that
  resolve to the same address.
- **1.2 Tags:** SoB Alexei Starovoitov (author, BPF maintainer); Acked-
  by Leon Hwang and Jiri Olsa; Link to lore `20261011164836.2233874-3`;
  committer SoB Kumar Kartikeya Dwivedi. No Reported-by, Tested-by,
  Fixes: or Cc: stable.
- **1.3 Body:** A syscall stub with no arguments is an alias of its
  `__do_sys_` function. The test finds such a pair, checks that each id
  attaches on its own, and checks that attaching both in one link fails
  with -EINVAL. It also changes the bench test to keep only the first
  BTF id of a name, because `CONFIG_DEBUG_INFO_BTF_INLINE` produces
  several BTF_KIND_FUNC entries per name.
- **1.4 Hidden fix?** Partly. The new subtest is coverage. The bench-
  test hunk stops it from passing several same-address ids, which the
  kernel fix now rejects. That only matters when BTF has duplicate FUNC
  names, i.e. with `CONFIG_DEBUG_INFO_BTF_INLINE`.

## Phase 2: Diff analysis
- **2.1 Scope:** One file,
  `tools/testing/selftests/bpf/prog_tests/tracing_multi.c`, about
  +99/-0. It adds `get_same_addr_ids()` and `test_attach_same_addr()`,
  changes `serial_test_tracing_multi_bench_attach()`, and registers the
  subtest in `test_tracing_multi_test()`. Selftest only.
- **2.2 Hunks:**
  - New helper: walk vmlinux BTF for `__x64_sys_X` funcs that have a
    matching `__do_sys_X` BTF func at the same kallsyms address.
  - New subtest: attach each id singly (expect success), then both in
    one link (expect -EINVAL). It skips if no pair exists, which is
    always the case on non-x86.
  - Bench test: `tdelete()` the name from the tree after its first use.
- **2.3 Category:** Test coverage for a kernel panic fix, plus a test-
  correctness tweak.
- **2.4 Quality:** Small and self-contained. The only review comment was
  a bpf-ci bot nit about skipping without printing a reason. It cannot
  affect the running kernel.

## Phase 3: Git history
- **3.1:** The tracing_multi tests came in with the June 2026 series
  (1fd8328549979 and others), which is in v7.3. The most recent change
  to the file in this tree is 539d3edf8e53f.
- **3.2:** No Fixes: tag. The companion patch, 87bfa22937000 ("bpf:
  Reject BTF ids with the same address in tracing_multi link"), has
  Fixes: aef4dfa790b2. It is already in this tree as 6573d2f1de8a7, and
  `merge-base --is-ancestor` confirms it.
- **3.3:** This is patch 2/2. Patch 1/2 (the kernel fix) is present, so
  nothing else is needed.
- **3.4:** The author is the BPF maintainer.
- **3.5:** The helpers it uses exist here: `load_kallsyms()` and
  `ksym_get_addr()` in `trace_helpers.h`, the `tracing_multi_fail`
  skeleton, and `<search.h>`. `git apply --check` passes (rc=0).

## Phase 4: Mailing list
- **4.1:** `b4 dig -a` found a single revision: `[PATCH bpf-next 0/2]`
  (v1), applied to bpf-next by the patchwork bot.
- **4.2:** Acks from Leon Hwang and Jiri Olsa (the tracing_multi
  author). The bpf list and maintainers were on Cc.
- **4.3:** No external bug report. The cover letter and patch 1 include
  a WARN at detach followed by an int3 oops and a kernel panic.
- **4.4:** The whole series is the kernel fix plus this test.
- **4.5:** No stable discussion in the thread.

## Phase 5: Semantic analysis
- The test exercises `register_fentry_multi()`, which in this tree has
  the `ftrace_lookup_ip(data->reg, ip)` check at
  `kernel/bpf/trampoline.c:1646`. So on 7.3.y the expected -EINVAL holds
  and the test should pass on x86. I did not run it.
- The kernel path it guards is reachable from `bpf()` link_create by a
  privileged BPF user. Without the fix it ends in a panic.

## Phase 6: Local tree
- **6.1:** The tree is v7.3.6. The test file, the tracing_multi feature
  and the kernel fix all exist here.
- **6.2:** Applies cleanly.
- **6.3:** The kernel half is present. The test half is not, and the
  file has no `attach_same_addr` or `tdelete`.
- `CONFIG_DEBUG_INFO_BTF_INLINE` does not exist in this tree (no match
  in `lib/` or `scripts/`), so the bench-test hunk does nothing here. It
  is harmless and keeps the file in sync with mainline.

## Phase 7: Subsystem
- BPF selftests, testing the BPF trampoline and ftrace-direct code. The
  subsystem is very active.

## Phase 8: Impact and risk
- **Who is affected:** Anyone running the BPF selftests on 7.3.y,
  including CI and distro kernel validation.
- **Benefit:** A regression test for a kernel panic fix already shipped
  in 7.3.y, and the 2-patch series stays together.
- **Risk:** None to the running kernel, since only `tools/testing`
  changes. The worst case is a test skip on some compilers.

## Phase 9: Synthesis
- **For:** The companion kernel fix is already in 7.3.y. It applies
  cleanly with all dependencies present. It is maintainer-authored,
  acked by two reviewers, and touches only selftests.
- **Against:** It does not fix a kernel bug by itself. The bench hunk
  does nothing on 7.3, which lacks `CONFIG_DEBUG_INFO_BTF_INLINE`.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS. It verifies the fix for a real panic.
  3. Importance: PASS, through the fix it tests.
  4. Small: PASS.
  5. No new features: PASS (test only).
  6. Applies: PASS.
- **Exception category:** A selftest that accompanies a backported fix.

## Verification
- [Phase 1] Read the commit message and tags: two Acked-by, Link to the
  lore 2/2 posting, no Fixes:.
- [Phase 3] `git describe HEAD` gives v7.3.6. `git log` on the test file
  shows the tracing_multi tests present, newest 539d3edf8e53f.
- [Phase 3] Upstream commit is 5f8cf2e471769 on origin/master. The
  companion is 87bfa22937000, whose message has the Fixes: tag and the
  panic trace.
- [Phase 3] `git merge-base --is-ancestor 6573d2f1de8a7 HEAD` succeeded;
  it is the backport of 87bfa22937000.
- [Phase 3] `git show 5f8cf2e471769 | git apply --check` returned rc=0
  (clean apply).
- [Phase 3] `trace_helpers.h` declares `load_kallsyms` and
  `ksym_get_addr`, and `tracing_multi.c` already includes `search.h` and
  the `tracing_multi_fail` skeleton.
- [Phase 4] `b4 dig -a` found one revision (v1, bpf-next 0/2). The mbox
  shows acks from Leon Hwang and Jiri Olsa, a bpf-ci bot nit about the
  silent skip, and the series applied to bpf-next. No stable discussion.
- [Phase 5] `grep` found `ftrace_lookup_ip(data->reg, ip)` at
  `kernel/bpf/trampoline.c:1646`, so the kernel returns the -EINVAL the
  test expects.
- [Phase 6] `git grep BTF_INLINE` finds nothing in this tree but finds
  it in origin/master's `lib/Kconfig.debug`, so the bench hunk is a no-
  op here.
- UNVERIFIED: I did not run the selftest on a 7.3.6 kernel. I did not
  check whether some 7.3 toolchain produces duplicate BTF FUNC names
  without `CONFIG_DEBUG_INFO_BTF_INLINE`.

**YES**

 .../selftests/bpf/prog_tests/tracing_multi.c  | 99 +++++++++++++++++++
 1 file changed, 99 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/tracing_multi.c b/tools/testing/selftests/bpf/prog_tests/tracing_multi.c
index 0aa9532a05cfe..cc727011f3a2a 100644
--- a/tools/testing/selftests/bpf/prog_tests/tracing_multi.c
+++ b/tools/testing/selftests/bpf/prog_tests/tracing_multi.c
@@ -662,6 +662,97 @@ static void test_attach_api_fails(void)
 	free(ids2);
 }
 
+/*
+ * Find two BTF ids that resolve to the same address. The stub of a syscall
+ * without arguments is an alias of its __do_sys_ function.
+ */
+static bool get_same_addr_ids(__u32 *ids)
+{
+	const char *prefix = "__x64_sys_";
+	__u32 nr, type_id;
+	bool found = false;
+	struct btf *btf;
+	char alias[128];
+
+	btf = btf__load_vmlinux_btf();
+	if (!ASSERT_OK_PTR(btf, "btf__load_vmlinux_btf"))
+		return false;
+
+	nr = btf__type_cnt(btf);
+	for (type_id = 1; type_id < nr && !found; type_id++) {
+		const struct btf_type *type = btf__type_by_id(btf, type_id);
+		const char *str;
+		long addr;
+		__s32 id;
+
+		if (!btf_is_func(type))
+			continue;
+
+		str = btf__name_by_offset(btf, type->name_off);
+		if (!str || strncmp(str, prefix, strlen(prefix)))
+			continue;
+
+		snprintf(alias, sizeof(alias), "__do_sys_%s", str + strlen(prefix));
+		id = btf__find_by_name_kind(btf, alias, BTF_KIND_FUNC);
+		if (id <= 0)
+			continue;
+
+		addr = ksym_get_addr(str);
+		if (!addr || addr != ksym_get_addr(alias))
+			continue;
+
+		ids[0] = type_id;
+		ids[1] = id;
+		found = true;
+	}
+
+	btf__free(btf);
+	return found;
+}
+
+static void test_attach_same_addr(void)
+{
+	LIBBPF_OPTS(bpf_tracing_multi_opts, opts);
+	struct tracing_multi_fail *skel;
+	struct bpf_link *link;
+	__u32 ids[2];
+	int i;
+
+	if (!ASSERT_OK(load_kallsyms(), "load_kallsyms"))
+		return;
+
+	if (!get_same_addr_ids(ids)) {
+		test__skip();
+		return;
+	}
+
+	skel = tracing_multi_fail__open_and_load();
+	if (!ASSERT_OK_PTR(skel, "tracing_multi_fail__open_and_load"))
+		return;
+
+	/* Each id attaches fine on its own.. */
+	for (i = 0; i < 2; i++) {
+		opts.ids = &ids[i];
+		opts.cnt = 1;
+
+		link = bpf_program__attach_tracing_multi(skel->progs.test_fentry, NULL, &opts);
+		if (!ASSERT_OK_PTR(link, "attach_single"))
+			goto cleanup;
+		bpf_link__destroy(link);
+	}
+
+	/* ..but there's only one call site, so not both of them. */
+	opts.ids = ids;
+	opts.cnt = 2;
+
+	link = bpf_program__attach_tracing_multi(skel->progs.test_fentry, NULL, &opts);
+	if (!ASSERT_EQ(libbpf_get_error(link), -EINVAL, "attach_same_addr"))
+		bpf_link__destroy(link);
+
+cleanup:
+	tracing_multi_fail__destroy(skel);
+}
+
 void serial_test_tracing_multi_bench_attach(void)
 {
 	LIBBPF_OPTS(bpf_tracing_multi_opts, opts);
@@ -748,6 +839,12 @@ void serial_test_tracing_multi_bench_attach(void)
 		if (!btf_type_is_traceable_func(btf, type))
 			continue;
 
+		/*
+		 * BTF can have more functions of the same name and they all
+		 * resolve to the same address, take just the first one.
+		 */
+		tdelete(&str, &root, compare);
+
 		err = libbpf_ensure_mem((void **) &ids, &cap, sizeof(*ids), cnt + 1);
 		if (err)
 			goto cleanup;
@@ -1023,6 +1120,8 @@ void test_tracing_multi_test(void)
 		test_session();
 	if (test__start_subtest("attach_api_fails"))
 		test_attach_api_fails();
+	if (test__start_subtest("attach_same_addr"))
+		test_attach_same_addr();
 	RUN_TESTS(tracing_multi_verifier);
 	if (test__start_subtest("fentry_after_multi"))
 		test_fentry_after_multi();
-- 
2.53.0

