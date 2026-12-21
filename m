Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874795;
	b=wYx+uvGyu9lq3VzSAcD+TLVRG7NdltfRKPP65T46kHLuHMvFj4dZwcLKUqQC3ilm8VBK
	 iAS4AFxypyWoAxEtk6zGNZ0nHXThkreSNIQioUvUn8NS5H3e9p5EuhZAoIdZt6N3J9VOm
	 EgHz7lrMnVEi8aumqITKeUqrdUcAiRnh8y1soj9XoZqxgbuuD742+kXwoXqUMYg/Xof5D
	 0LIA1TmMJjki+do/y8EV5QZtDPsTuFwaCM7sA3IxJ1TwqyPmOmctiys2mkMemRWgyro5C
	 a+Q9DMKDUjhrTW3kBR3LfuS8EUYUilBFkGt/H2+/jMuZmHg1ljxeoOE/NVELsW+KSmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874795;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=eOSBdG4QAVq1WKOjnYCKLiCBm/lHNA0ltTUs1rUaGBk=;
	b=T+ThqaSPO7xSR6yR5gThiyFe/OJkSVtWGnwXWE5j0VFzHL4R1UTIfoR47TQ1Q8NCOoHO
	 +uO8GDZcA2nfaiVK2JcXxTQjTbkBzcxpkKKnfYERHRFBu4hHPFKWYFRhbOQ9gw1RhJ81N
	 L2O990lvyaCVa/Jb/ZxTyxzVDNMcdyj7vBOBTFBVPibmLUU4P3YCzK8Fd2KNxajF0gRxL
	 +B8dKuYV4YDG1R5TDhCzOPfjDG2HfoVwTSZM7JsQp5z978gIuwR21JuDxecPGNlMHn25R
	 bfYZtO4Tu2wxf06W0X5Cu8vwq08I+E4Fks9mPVs+3YZl1LEBJ8uxVRaYTxgVWv7JZ4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nijuePMQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC14760BAC38;
	Mon, 21 Dec 2026 17:39:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nijuePMQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2610B1F000D9;
	Mon, 21 Dec 2026 17:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874794;
	bh=eOSBdG4QAVq1WKOjnYCKLiCBm/lHNA0ltTUs1rUaGBk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nijuePMQ5zbtpOyrK2n6u/M8bIZfO3m9O1dPhAoqUKpcDB6KSrKv+lO9B1PSIkHtv
	 ZRxx+mXxbegGadoXjCm2vEbjgMKSphMmQsTLoA5Fedt3HuXhMBPO4fP0TFg5SGm34a
	 vvrqQolFiIARO2ooO00V1rietTa5KP7WLZE9Y9teyLSLme+vrSVokg6+c7dkFy11V0
	 UgEbMAsd3w7XY3MFU2Z+ZqwLFAxwtRneAfWTsdu465GkHHkI2vv4aH0+TfLHhFOXEo
	 dIAAbg/bJ20MRiYwfs2b2WC3JLTH49BQBR/hcs333VTbQjYIMmRkJM2qaUpJVBY49V
	 RvGYYIDFTdlmw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>,
	Alexei Starovoitov <ast@kernel.org>,
	Amery Hung <ameryhung@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	andrii@kernel.org,
	daniel@iogearbox.net,
	shuah@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/bpf: Test borrowed iterator result lifetimes
Date: Mon, 21 Dec 2026 12:02:59 -0500
Message-ID: <20261221171316.1184659-864-sashal@kernel.org>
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

From: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>

[ Upstream commit 2d7eaeb05ae265bd64270376e6a2c0d80244771f ]

Exercise borrowed VMA results before and after iterator advancement
and destruction, including NULL next, trusted fields, and a FILE
dynptr that must be discarded before advancing. Keep positive controls
for using the current element and discarding the dynptr first.

Use a test-module iterator returning current to verify the explicit
independent-lifetime exception. Retain controls for RCU-protected
results. Also check the generic trusted-field rule outside iterators:
reading file->f_inode while holding an acquired file reference succeeds,
but using the saved inode pointer after bpf_put_file() is rejected.

The annotated programs check verifier loading and diagnostics; they do
not request runtime execution of the added programs.

Signed-off-by: Xu Yunxiang <xyx2021@mail.ustc.edu.cn>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Amery Hung <ameryhung@gmail.com>
Link: https://patch.msgid.link/20261024100647.2579244-3-xyx2021@mail.ustc.edu.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm recommending YES. This is a selftest-only commit, but the kernel fix
it tests is already in this 7.3.6 tree and its diff is identical to
upstream. The test applies cleanly and only touches test code.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem is `selftests/bpf:`, verb is "Test". It
  adds verifier tests for how long a pointer returned by an open-coded
  iterator stays valid.
- **1.2 Tags.** SoB Xu Yunxiang (author) and Alexei Starovoitov (BPF
  maintainer, applied it). Reviewed-by Amery Hung, who also suggested
  the companion fix. Link to patch 2/2 of v8. There is no Fixes:,
  Reported-by: or Cc: stable tag.
- **1.3 Body.** The tests cover saved VMA iterator results, their
  trusted fields (`vm_file`, `f_mode`) and FILE dynptrs used after
  `next()` or `destroy()`. The verifier must reject these. The commit
  also adds positive controls, a test-module iterator flagged
  `KF_ITER_RET_INDEPENDENT`, and the non-iterator `file->f_inode` after
  `bpf_put_file()` case. The tests only check that programs load or are
  rejected; they don't run anything.
- **1.4 Hidden fix?** No. This is test coverage for the fix in patch
  1/2, upstream d09c2aa3109f5 ("bpf: Track borrowed iterator results by
  default").

Record: test-only commit, paired with a verifier lifetime fix that
carries `Fixes: 4ac454682158`.

## Phase 2: Diff

- **2.1 Inventory.** About 420 lines added and nothing removed, across
  six files:
  - `progs/iters_testmod.c`: 15 new BPF programs.
  - `verifier_vfs_accept.c` and `verifier_vfs_reject.c`: one program
    each.
  - `bpf_testmod.c/.h` and `bpf_testmod_kfunc.h`: a 3-kfunc test
    iterator `bpf_iter_testmod_current_*`.
- **2.2 Flow.** Only test programs and the test kernel module change. No
  production kernel code is touched.
- **2.3 Category.** Regression tests for a fix to a BPF verifier memory-
  safety bug: a pointer borrowed from an iterator could be used after
  `next()` or `destroy()` released the VMA.
- **2.4 Quality and risk.** There is no runtime risk to the kernel. The
  only risk is a test failing, and that would happen only if the
  verifier fix were missing or behaved differently.

## Phase 3: Git history

- **3.1 Blame.** Not relevant for an additive test. The bug being tested
  comes from 4ac454682158 (the task_vma iterator).
- **3.2 Fixes: target.** The companion fix is the relevant commit. It is
  in this tree as 7162658a12e0c (`[ Upstream commit d09c2aa3109f5 ]`),
  confirmed with `git merge-base --is-ancestor`. Its +/- lines are
  identical to upstream d09c2aa3109f5.
- **3.3 Series.** The upstream series is d09c2aa3109f5 (1/2), then
  2d7eaeb05ae26 (this commit, 2/2), then merge 00d2cdf1637e3 ("Merge
  branch 'bpf-track-borrowed-iterator-result-lifetimes'").
- **3.4 Author.** Author of the companion fix; the series was applied by
  Alexei.
- **3.5 Dependencies.** All present here:
  - `KF_ITER_RET_INDEPENDENT` (include/linux/btf.h:84) and its
    validation in btf.c.
  - `bpf_dynptr_from_file` and `bpf_dynptr_file_discard`
    (helpers.c:4737/4747).
  - `bpf_kfunc_trusted_task_test` and `bpf_kfunc_trusted_vma_test` in
    the test module.
  - The expected verifier messages: "invalid mem access '%s'", "Leaking
    reference id=", "Possibly NULL pointer passed to trusted".

## Phase 4: Mailing list

- `b4 dig -a` shows v6 (2026-09-27), then v7 (2026-10-22), then v8 0/2
  (2026-10-24). The committed version is v8, the latest.
- I didn't read the full thread or search the stable list for this patch
  (UNVERIFIED). The Reviewed-by and maintainer SoB are in the commit
  itself.

## Phase 5: Semantic analysis

- New kfuncs `bpf_iter_testmod_current_{new,next,destroy}` exist only in
  `bpf_testmod.ko`. They are registered in
  `bpf_testmod_common_kfunc_ids`, so test-module users are the only
  callers.
- The test programs exercise `process_iter_next_call` and the release
  and invalidation paths changed by the companion fix (verifier.c around
  line 7837).
- These tests do not reach any user-triggerable production path.

## Phase 6: Local tree (v7.3.6)

- **6.1** The fix under test is present (7162658a12e0c), so the tests
  are meaningful here.
- **6.2** `git apply --check` on the upstream patch succeeds with only
  line offsets: -11 in iters_testmod.c, -48 and -175 in bpf_testmod.c,
  -6 in bpf_testmod_kfunc.h.
- **6.3** No later upstream follow-ups reference d09c2aa3109f or
  2d7eaeb05ae2 under kernel/bpf or the bpf selftests.

## Phase 7: Subsystem

BPF selftests. The BPF verifier is security-critical and the selftests
are actively developed.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Only people running the BPF selftests (CI,
  distributions, stable testers).
- **8.2 Trigger.** None; this is test code.
- **8.3 Benefit.** It gives regression coverage on this tree for a
  verifier memory-safety fix that was just backported, and it checks
  that the backport behaves like upstream.
- **8.4 Risk/benefit.** Risk is close to zero (no production code).
  Benefit is moderate: it validates a security-relevant backport. The
  ratio favours backporting.

## Phase 9: Synthesis

**For:**
- It is the paired test for a fix already in this tree.
- It applies cleanly.
- It touches no production code.
- Every dependency is present.

**Against:**
- It is a selftest, not a fix on its own. Stable routinely takes
  selftests that come with backported fixes, though.

**Stable rules check:**
1. Correct and tested: PASS (v8, reviewed, upstream).
2. Real bug: PASS indirectly. It covers the verifier UAF-class bug fixed
   in 7162658a12e0c.
3. Important issue: PASS indirectly (verifier memory safety).
4. Small and contained: PASS (test-only).
5. No new user-facing features: PASS (the new kfuncs exist only in the
   test module).
6. Applies to this tree: PASS (`apply --check` clean).

No exception category applies directly; this is a companion test for an
applied fix.

## Verification

- [Phase 1] Parsed tags: SoB from author and Alexei Starovoitov,
  Reviewed-by Amery Hung, Link to v8 patch 2/2.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] Companion fix found as 7162658a12e0c `[ Upstream commit
  d09c2aa3109f5 ]` with `Fixes: 4ac454682158`. `git merge-base --is-
  ancestor` confirms it is in HEAD, and its +/- lines are identical to
  upstream.
- [Phase 3] Upstream order is d09c2aa3109f5, then 2d7eaeb05ae26 (this
  commit), then merge 00d2cdf1637e3.
- [Phase 3] The prerequisite symbols listed under 3.5 exist in this
  tree.
- [Phase 4] `b4 dig -a` found v6, v7 and v8; v8 is the applied version.
- [Phase 6] `git apply --check -v` on the upstream patch succeeds with
  offsets only.
- [Phase 6] The expected verifier messages exist in
  kernel/bpf/verifier.c.
- [Phase 6] No upstream follow-ups reference either commit under
  kernel/bpf or the bpf selftests.
- UNVERIFIED: I didn't build `bpf_testmod` or run `test_progs` against
  this tree, and I didn't read the review thread or the stable list.

This test-only companion to a BPF verifier fix already in v7.3.6 applies
cleanly and gives regression coverage at essentially no risk.

**YES**

 .../selftests/bpf/progs/iters_testmod.c       | 370 ++++++++++++++++++
 .../selftests/bpf/progs/verifier_vfs_accept.c |  17 +
 .../selftests/bpf/progs/verifier_vfs_reject.c |  19 +
 .../selftests/bpf/test_kmods/bpf_testmod.c    |  25 ++
 .../selftests/bpf/test_kmods/bpf_testmod.h    |   4 +
 .../bpf/test_kmods/bpf_testmod_kfunc.h        |   5 +
 6 files changed, 440 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/iters_testmod.c b/tools/testing/selftests/bpf/progs/iters_testmod.c
index 76012dbbdb413..0d2757132204f 100644
--- a/tools/testing/selftests/bpf/progs/iters_testmod.c
+++ b/tools/testing/selftests/bpf/progs/iters_testmod.c
@@ -8,6 +8,44 @@
 
 char _license[] SEC("license") = "GPL";
 
+struct bpf_iter_testmod_current {
+	u64 __opaque;
+};
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_independent_lifetime_after_next(const void *ctx)
+{
+	struct bpf_iter_testmod_current it;
+	struct task_struct *task;
+
+	bpf_iter_testmod_current_new(&it);
+	task = bpf_iter_testmod_current_next(&it);
+	if (!task)
+		goto out;
+
+	bpf_iter_testmod_current_next(&it);
+	bpf_kfunc_trusted_task_test(task);
+out:
+	bpf_iter_testmod_current_destroy(&it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_independent_lifetime_after_destroy(const void *ctx)
+{
+	struct bpf_iter_testmod_current it;
+	struct task_struct *task;
+
+	bpf_iter_testmod_current_new(&it);
+	task = bpf_iter_testmod_current_next(&it);
+	bpf_iter_testmod_current_destroy(&it);
+	if (task)
+		bpf_kfunc_trusted_task_test(task);
+	return 0;
+}
+
 SEC("raw_tp/sys_enter")
 __success
 int iter_next_trusted(const void *ctx)
@@ -28,6 +66,298 @@ int iter_next_trusted(const void *ctx)
 	return 0;
 }
 
+SEC("raw_tp/sys_enter")
+__failure __msg("invalid mem access 'scalar'")
+int iter_next_trusted_after_destroy(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	bpf_iter_task_vma_destroy(&vma_it);
+	return vma_ptr->vm_start;
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__failure __msg("invalid mem access 'scalar'")
+int iter_next_trusted_after_next(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr, *next_vma_ptr;
+	u64 vm_start;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	next_vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!next_vma_ptr)
+		goto out;
+
+	vm_start = vma_ptr->vm_start;
+	bpf_iter_task_vma_destroy(&vma_it);
+	return vm_start;
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__failure __msg("invalid mem access 'scalar'")
+int iter_next_trusted_after_next_null(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr, *next_vma_ptr;
+	u64 vm_start;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	next_vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (next_vma_ptr)
+		goto out;
+
+	vm_start = vma_ptr->vm_start;
+	bpf_iter_task_vma_destroy(&vma_it);
+	return vm_start;
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__failure __msg("invalid mem access 'scalar'")
+int iter_next_trusted_field_after_destroy(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+	struct file *file_ptr;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	file_ptr = vma_ptr->vm_file;
+	bpf_iter_task_vma_destroy(&vma_it);
+	if (file_ptr)
+		return file_ptr->f_mode;
+	return 0;
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__failure __msg("invalid mem access 'scalar'")
+int iter_next_trusted_field_after_next(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr, *next_vma_ptr;
+	struct file *file_ptr;
+	u32 mode;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	file_ptr = vma_ptr->vm_file;
+	if (!file_ptr)
+		goto out;
+
+	next_vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!next_vma_ptr)
+		goto out;
+
+	mode = file_ptr->f_mode;
+	bpf_iter_task_vma_destroy(&vma_it);
+	return mode;
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__failure __msg("Leaking reference id=")
+int iter_next_file_dynptr_after_next(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+	struct bpf_dynptr dynptr;
+	struct file *file_ptr;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	file_ptr = vma_ptr->vm_file;
+	if (!file_ptr)
+		goto out;
+
+	bpf_dynptr_from_file(file_ptr, 0, &dynptr);
+	bpf_iter_task_vma_next(&vma_it);
+	bpf_dynptr_file_discard(&dynptr);
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__failure __msg("Leaking reference id=")
+int iter_next_file_dynptr_after_destroy(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+	struct bpf_dynptr dynptr;
+	struct file *file_ptr;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	file_ptr = vma_ptr->vm_file;
+	if (!file_ptr)
+		goto out;
+
+	bpf_dynptr_from_file(file_ptr, 0, &dynptr);
+	bpf_iter_task_vma_destroy(&vma_it);
+	bpf_dynptr_file_discard(&dynptr);
+	return 0;
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_next_file_dynptr_discard_before_advance(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+	struct bpf_dynptr dynptr;
+	struct file *file_ptr;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	file_ptr = vma_ptr->vm_file;
+	if (!file_ptr)
+		goto out;
+
+	bpf_dynptr_from_file(file_ptr, 0, &dynptr);
+	bpf_dynptr_file_discard(&dynptr);
+	bpf_iter_task_vma_next(&vma_it);
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_next_trusted_current_after_next(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (!vma_ptr)
+		goto out;
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (vma_ptr)
+		bpf_kfunc_trusted_vma_test(vma_ptr);
+out:
+	bpf_iter_task_vma_destroy(&vma_it);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_next_trusted_rcu_field_after_destroy(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+	struct mm_struct *mm_ptr;
+	struct file *file_ptr = NULL;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (vma_ptr) {
+		mm_ptr = vma_ptr->vm_mm;
+		/* exe_file has RCU protection independent of the iterator. */
+		if (mm_ptr)
+			file_ptr = mm_ptr->exe_file;
+	}
+
+	bpf_iter_task_vma_destroy(&vma_it);
+	if (file_ptr)
+		return file_ptr->f_mode;
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_next_trusted_rcu_field_after_next(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task_vma vma_it;
+	struct vm_area_struct *vma_ptr;
+	struct mm_struct *mm_ptr;
+	struct file *file_ptr = NULL;
+	u32 mode = 0;
+
+	bpf_iter_task_vma_new(&vma_it, cur_task, 0);
+
+	vma_ptr = bpf_iter_task_vma_next(&vma_it);
+	if (vma_ptr) {
+		mm_ptr = vma_ptr->vm_mm;
+		if (mm_ptr)
+			file_ptr = mm_ptr->exe_file;
+	}
+
+	bpf_iter_task_vma_next(&vma_it);
+	if (file_ptr)
+		mode = file_ptr->f_mode;
+	bpf_iter_task_vma_destroy(&vma_it);
+	return mode;
+}
+
 SEC("raw_tp/sys_enter")
 __failure __msg("Possibly NULL pointer passed to trusted R1")
 int iter_next_trusted_or_null(const void *ctx)
@@ -66,6 +396,46 @@ int iter_next_rcu(const void *ctx)
 	return 0;
 }
 
+SEC("raw_tp/sys_enter")
+__success
+int iter_next_rcu_after_destroy(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task task_it;
+	struct task_struct *task_ptr;
+
+	bpf_iter_task_new(&task_it, cur_task, 0);
+
+	task_ptr = bpf_iter_task_next(&task_it);
+	bpf_iter_task_destroy(&task_it);
+	if (!task_ptr)
+		return 0;
+
+	bpf_kfunc_rcu_task_test(task_ptr);
+	return 0;
+}
+
+SEC("raw_tp/sys_enter")
+__success
+int iter_next_rcu_after_next(const void *ctx)
+{
+	struct task_struct *cur_task = bpf_get_current_task_btf();
+	struct bpf_iter_task task_it;
+	struct task_struct *task_ptr;
+
+	bpf_iter_task_new(&task_it, cur_task, 0);
+
+	task_ptr = bpf_iter_task_next(&task_it);
+	if (!task_ptr)
+		goto out;
+
+	bpf_iter_task_next(&task_it);
+	bpf_kfunc_rcu_task_test(task_ptr);
+out:
+	bpf_iter_task_destroy(&task_it);
+	return 0;
+}
+
 SEC("raw_tp/sys_enter")
 __failure __msg("Possibly NULL pointer passed to trusted R1")
 int iter_next_rcu_or_null(const void *ctx)
diff --git a/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c b/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
index 55398c04290a8..25f37a3dd7cfb 100644
--- a/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
+++ b/tools/testing/selftests/bpf/progs/verifier_vfs_accept.c
@@ -11,6 +11,23 @@
 
 static char buf[64];
 
+SEC("lsm.s/file_open")
+__success
+int BPF_PROG(inode_field_before_file_put)
+{
+	struct file *file;
+	ino_t ino;
+
+	file = bpf_get_task_exe_file(bpf_get_current_task_btf());
+	if (!file)
+		return 0;
+
+	ino = file->f_inode->i_ino;
+	bpf_put_file(file);
+	__sink(ino);
+	return 0;
+}
+
 SEC("lsm.s/file_open")
 __success
 int BPF_PROG(get_task_exe_file_and_put_kfunc_from_current_sleepable)
diff --git a/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c b/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
index 8f0c45421f893..96be61b09a043 100644
--- a/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
+++ b/tools/testing/selftests/bpf/progs/verifier_vfs_reject.c
@@ -12,6 +12,25 @@
 
 static char buf[PATH_MAX];
 
+SEC("lsm.s/file_open")
+__failure __msg("invalid mem access 'scalar'")
+int BPF_PROG(inode_field_after_file_put)
+{
+	struct inode *inode;
+	struct file *file;
+	ino_t ino;
+
+	file = bpf_get_task_exe_file(bpf_get_current_task_btf());
+	if (!file)
+		return 0;
+
+	inode = file->f_inode;
+	bpf_put_file(file);
+	ino = inode->i_ino;
+	__sink(ino);
+	return 0;
+}
+
 SEC("lsm.s/file_open")
 __failure __msg("Possibly NULL pointer passed to trusted R1")
 int BPF_PROG(get_task_exe_file_kfunc_null)
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
index d507ba37731b8..8f06af601b55a 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.c
@@ -233,6 +233,27 @@ __bpf_kfunc void bpf_iter_testmod_seq_destroy(struct bpf_iter_testmod_seq *it)
 	it->cnt = 0;
 }
 
+__bpf_kfunc int bpf_iter_testmod_current_new(struct bpf_iter_testmod_current *it)
+{
+	it->remaining = 2;
+	return 0;
+}
+
+__bpf_kfunc struct task_struct *
+bpf_iter_testmod_current_next(struct bpf_iter_testmod_current *it)
+{
+	if (!it->remaining)
+		return NULL;
+	it->remaining--;
+	/* current remains alive independently of the iterator. */
+	return current;
+}
+
+__bpf_kfunc void bpf_iter_testmod_current_destroy(struct bpf_iter_testmod_current *it)
+{
+	it->remaining = 0;
+}
+
 __bpf_kfunc void bpf_kfunc_common_test(void)
 {
 }
@@ -841,6 +862,10 @@ BTF_ID_FLAGS(func, bpf_iter_testmod_seq_new, KF_ITER_NEW)
 BTF_ID_FLAGS(func, bpf_iter_testmod_seq_next, KF_ITER_NEXT | KF_RET_NULL)
 BTF_ID_FLAGS(func, bpf_iter_testmod_seq_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, bpf_iter_testmod_seq_value)
+BTF_ID_FLAGS(func, bpf_iter_testmod_current_new, KF_ITER_NEW)
+BTF_ID_FLAGS(func, bpf_iter_testmod_current_next,
+	     KF_ITER_NEXT | KF_RET_NULL | KF_ITER_RET_INDEPENDENT)
+BTF_ID_FLAGS(func, bpf_iter_testmod_current_destroy, KF_ITER_DESTROY)
 BTF_ID_FLAGS(func, bpf_kfunc_common_test)
 BTF_ID_FLAGS(func, bpf_kfunc_arena_arg_test)
 BTF_ID_FLAGS(func, bpf_kfunc_arena_cap_test)
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
index 210b919290cc2..7a452e7cc6644 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod.h
@@ -31,6 +31,10 @@ struct bpf_iter_testmod_seq {
 	int cnt;
 };
 
+struct bpf_iter_testmod_current {
+	u64 remaining;
+};
+
 struct bpf_testmod_ops {
 	int (*test_1)(void);
 	void (*test_2)(int a, int b);
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
index 7d81070eefe7f..e1ebd7ae3e5ec 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_kfunc.h
@@ -27,6 +27,11 @@ struct prog_test_ref_kfunc {
 #endif
 
 struct bpf_iter_testmod_seq;
+struct bpf_iter_testmod_current;
+
+int bpf_iter_testmod_current_new(struct bpf_iter_testmod_current *it) __ksym;
+struct task_struct *bpf_iter_testmod_current_next(struct bpf_iter_testmod_current *it) __ksym;
+void bpf_iter_testmod_current_destroy(struct bpf_iter_testmod_current *it) __ksym;
 
 struct prog_test_pass1 {
 	int x0;
-- 
2.53.0

