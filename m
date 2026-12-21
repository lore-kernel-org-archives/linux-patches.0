Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873375;
	b=rAH5OzJpe/zY0z+Mzj5XeAe5zidNkAA2w8xW7UKuF8UcI0dsvVzz1rjVLyIiQlesUrDi
	 qpKlDF9VsDlv9fLL+Pn5F1384L5v0kAz60DYWvIU2mqvJwvx2gFYDS6dJNf+Mb9VHVApq
	 /1WhZchw1mRKDqLz8sF+84h1nNwNh+Fj0sr3E1X2HcwcCA7wDUA3h0m2t2A/n+TUeoJXH
	 3KCoj/pqEDw5JOiLDVQPevDhJ68AAUbfDVOJv3+p7eul2eZvaZUshtvsNI3oHkvGp2Lg9
	 XwjNfDMUkj0QjAZUx13u+4xX+vX/qXBvuM1VT9SSEDk09nV+QTYSy2Ce9VItAhCLBWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=2hKkxG3+KfJ+ofrjN/zYbHxKSU5Kohp2+By3/cHizHE=;
	b=TuuToINyRUTMq2hQJ7CRP3F5qZ2K2gS0e6f8++SZSKRL6BWlKW6X7fSHWi9j6jL8afkL
	 co/TnA5fn6YQLM5u+eHS94ust6o45pnIJlNzCagw1UkosUjML7VJ3UNh+IvPEJA5XxLl3
	 sM+7IZmuUFcKuueclhE7ZQJaJGdkix46l7k+3otCdRftnHdEzLE1xjBi9Shu/NCCevzOX
	 v4sWHet/nhoBhlpvJDYz8IDFonoUY77ICqy65b92EatgA9aBa3h6MM3miy1xzpaxEXHP1
	 qhjUVMbJHrxP+5ZmZ7SRegAWvzwkMtckLmvGRDl/kitCTcU1sol9JrWYR1muEFZLUHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWV6KlF1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F43606A6B3;
	Mon, 21 Dec 2026 17:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QWV6KlF1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3E11F000D9;
	Mon, 21 Dec 2026 17:16:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873375;
	bh=2hKkxG3+KfJ+ofrjN/zYbHxKSU5Kohp2+By3/cHizHE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QWV6KlF1akWiJJ20etdfJuh/fAZrpE4R1LLBDqPJgyl12pmvhgM+iUjZx0V9j6nq+
	 7+72rKUxLjawQKvPHWCzVMKBnDo+CEmzJeFkMN9J12WUzqKJNtPiQ08BxPDohR36ly
	 xQX9o44wyv+zUSvp8NujkdF/IchNjPYW0GM3ni5cxZ9PTuF83Ep2IYaIOi+6MgQiP8
	 26gidyt1zkvnMrUpcSKTSKBAUJ7rNAAyuVWoyBOwP9ymLdNRpDsJH4oPs0M8p2m+P3
	 UWu8iOl2GZI9F7VyKukwzUh0BdBrCiiz+IL+2Jgjej5+cf/v8KVAYYL0VKyfXVEg0R
	 tsmfBOuUs/mLQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ren Tamura <ren.tamura.oss@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: cgroup: Enable the cpu controller in test_cpu
Date: Mon, 21 Dec 2026 11:50:12 -0500
Message-ID: <20261221171316.1184659-97-sashal@kernel.org>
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

From: Ren Tamura <ren.tamura.oss@gmail.com>

[ Upstream commit 7b56cc82e5f94ef428c58666c9edd6c7f33e5691 ]

test_cpu uses cg_read_strstr() to check for "cpu" in the root cgroup's
cgroup.subtree_control. The substring also matches "cpuset", so a
hierarchy with only cpuset enabled skips writing "+cpu" during setup.

The tests then run without the required controller enabled and report
failures. When cpu is unavailable in that hierarchy, the suite also
reports failures instead of skipping.

Always write "+cpu" during setup and skip if the write fails. Enabling a
controller that is already enabled is a no-op, so a separate presence
check is unnecessary. This requires write access to
cgroup.subtree_control even when cpu is already enabled.

Assisted-by: LLM
Signed-off-by: Ren Tamura <ren.tamura.oss@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: "selftests: cgroup: Enable the cpu controller in test_cpu"
(upstream 7b56cc82e5f94)

### Phase 1: Commit message
- **1.1** Record: subsystem `selftests: cgroup`, verb "Enable". It fixes
  the setup check in test_cpu, which mistakes "cpuset" for "cpu".
- **1.2** Record: tags are `Assisted-by: LLM`, the author's SoB (Ren
  Tamura) and the maintainer's SoB (Tejun Heo). There is no Reported-by,
  Tested-by, Reviewed-by or Cc: stable. The submission carried `Fixes:
  820a4f88ee46 ("cgroup: Add new test_cpu.c test suite in cgroup
  selftests")`. Tejun says he dropped that tag when applying.
- **1.3** Record: `cg_read_strstr(root, "cgroup.subtree_control",
  "cpu")` also matches "cpuset". When cpuset is enabled and cpu is not,
  setup never writes "+cpu" and the tests fail. When the cpu controller
  is missing (not built, or `cgroup_disable=cpu`), the suite reports
  failures where it should skip.
- **1.4** Record: this is an open fix to test logic, not a hidden fix.
  It changes no kernel code.

### Phase 2: Diff
- **2.1** Record: one file, `tools/testing/selftests/cgroup/test_cpu.c`,
  +2/-3, all in `main()`. A surgical, test-only change.
- **2.2** Record: before, setup wrote "+cpu" only if the substring "cpu"
  was absent. After, it always writes "+cpu" and skips the whole suite
  if the write fails.
- **2.3** Record: a logic bug (substring false positive). I checked the
  kernel side in `cgroup_subtree_control_write()`. A controller that is
  already enabled is removed from `enable` and the write continues.
  `cgroup_vet_subtree_control_enable()` then returns 0 because
  `!enable`. So writing "+cpu" again is a harmless no-op, as the commit
  says.
- **2.4** Record: the fix is obviously correct. The only change in
  behaviour is that the test now needs write access to the root
  `cgroup.subtree_control` even when cpu is already on. The tests create
  cgroups directly under the root anyway, so they already need that
  level of access. There is no kernel runtime risk.

### Phase 3: Git history
- **3.1** Record: blame puts lines 838-840 in 820a4f88ee4636 (David
  Vernet, 2022, merged around v5.19). The bug has existed since
  test_cpu.c was added.
- **3.2** Record: the Fixes: target was in the submission only.
  820a4f88ee46 is in this tree.
- **3.3** Record: the diff context depends on 0c893d170ff8e ("set the
  test plan after the setup checks"), which moved `ksft_set_plan()`
  below the setup checks. That commit is in v7.3, so it is in this tree.
  The patch is standalone, not part of a series.
- **3.4** Record: the author also has other small cgroup fixes upstream
  (with_stress.sh arguments, READ_ONCE/WRITE_ONCE pairing, a
  tools/cgroup NUMA sum). Tejun, the cgroup maintainer, applied it.
- **3.5** Record: there are no dependencies beyond 0c893d170ff8e, which
  is already present.

### Phase 4: Mailing list
- **4.1** Record: `b4 dig` found a single version, v1, at https://patch.
  msgid.link/179074810117.139422.8287518907118199923@gmail.com. The
  submission includes a validation report on a mainline KVM guest:
  - With only cpuset enabled, the old binary gives 2 passes and 7
    failures; the new one passes all 9.
  - With cpu disabled at boot, the old binary reports failures; the new
    one skips with exit 4.
- **4.2** Record: the patch went to tj, hannes, mkoutny, shuah, void,
  cgroups@, linux-kselftest@ and LKML. Tejun's only reply: "Applied to
  cgroup/for-7.4 with the Fixes tag dropped and the subject
  capitalized." He gave no reason for dropping Fixes and made no stable
  nomination.
- **4.3** Record: there is no separate bug report; the author found the
  problem.
- **4.4** Record: not part of a series.
- **4.5** Record: a `lei` search of lore/stable for the subject found
  nothing.

### Phase 5: Code semantics
- **5.1** Record: only `main()` changes.
- **5.2/5.3** Record: `cg_read_strstr()` in `cgroup_util.c:145` is a
  plain `strstr()`, which confirms the false match. `cg_write()` returns
  non-zero on a short or failed write.
- **5.4** Record: this code only runs as a userspace selftest; it is not
  a kernel path.
- **5.5** Record: the other `cg_read_strstr(root, ...)` checks look for
  "memory", "pids" and "cpuset", none of which collide.
  `test_core.c:397` checks "cpu" against `cgroup.controllers` and has
  the same weakness, but this commit does not touch it.

### Phase 6: Local tree (v7.3.6)
- **6.1** Record: the buggy check is at
  `tools/testing/selftests/cgroup/test_cpu.c:838-840`.
- **6.2** Record: `git apply --check` against v7.3.6 passes cleanly.
- **6.3** Record: 7b56cc82e5f94 is not an ancestor of HEAD, and no other
  fix for this is present. No follow-up commit referencing it exists in
  origin/master.

### Phase 7: Subsystem
- **7.1** Record: kselftests for cgroup. Peripheral: test code only.
- **7.2** Record: the file is actively maintained, with several recent
  fixes (HZ-based duration, nice test fixes, plan placement).

### Phase 8: Impact and risk
- **8.1** Record: affects people who run the cgroup kselftests on stable
  kernels (CI farms, distro QA).
- **8.2** Record: it triggers when the root cgroup has cpuset enabled
  but not cpu (some init setups, or running test_cpuset alone first), or
  when the cpu controller is unavailable but cpuset is present. The
  default Makefile order runs test_cpu before test_cpuset, so a plain
  fresh run is usually not affected.
- **8.3** Record: the failure is 7 false test failures, or failures that
  should be skips. Severity is LOW to MEDIUM: CI noise and wrong
  results, no kernel impact.
- **8.4** Record: the benefit is modest (correct selftest results on
  stable). The risk is about zero: 5 lines of test code, with the kernel
  no-op behaviour verified.

### Phase 9: Synthesis
**For backporting:**
- It is a real, reproducible test-logic bug.
- It is tiny and obviously correct, and the author validated it.
- The cgroup maintainer applied it.
- It applies cleanly, and its one context prerequisite is already in
  7.3.
- It cannot affect kernel runtime behaviour.
- Stable trees regularly take selftest fixes that remove false failures,
  because CI on stable trees runs these suites.

**Against:**
- It has no kernel impact.
- The trigger setups are fairly narrow.
- Tejun dropped the submitter's Fixes: tag without saying why. That is a
  weak sign that he did not see it as stable material.

Stable rules checklist:
1. Obviously correct and tested: PASS (kernel no-op confirmed in
   `cgroup_subtree_control_write`; author's validation).
2. Fixes a real bug: PASS (false failures, and failures where it should
   skip).
3. Important issue: FAIL in the strict sense. Only test results are
   wrong, but selftest fixes are an accepted class.
4. Small and contained: PASS (+2/-3, one function).
5. No new features: PASS.
6. Applies to the local tree: PASS (clean `git apply --check`).

**9.3** Exceptions: this is a test-only fix, close to the
build/documentation class in risk.

**9.4** Decision: it is a harmless, correct fix that makes the cgroup
cpu selftest give correct pass/skip results on this tree. It has no
regression risk to the kernel, so I lean towards including it.

### Verification
- [Phase 1] `git show 7b56cc82e5f94`: tags are Assisted-by, author SoB
  and Tejun's SoB; nothing else.
- [Phase 1/4] The lore mbox shows the original `Fixes: 820a4f88ee46` and
  Tejun's "Fixes tag dropped" reply.
- [Phase 2] Read `cg_read_strstr()` and `cg_write()` in `cgroup_util.c`:
  a strstr match and a short-write check.
- [Phase 2] Read `kernel/cgroup/cgroup.c` around lines 3591 and 3670:
  re-enabling a controller clears its `enable` bit, and the vet check
  returns 0.
- [Phase 3] `git blame` puts lines 838-840 in 820a4f88ee4636; `git
  describe --contains` places it in the 2022 (v5.19) cycle.
- [Phase 3] `git merge-base --is-ancestor 0c893d170ff8e v7.3`: present,
  so the context prerequisite is in the tree.
- [Phase 3] `git log --author='Ren Tamura' origin/master`: 4 small
  cgroup-area commits.
- [Phase 4] `b4 dig -a`: v1 only. `b4 dig -w`: cgroup maintainers and
  the lists were Cc'd.
- [Phase 4] `lei q` on lore/stable: no prior stable discussion.
- [Phase 5] `git grep cg_read_strstr(root`: no other substring
  collisions on `subtree_control`.
- [Phase 6] `git describe HEAD` gives v7.3.6, `git apply --check` is
  clean, and the commit is absent from HEAD.
- [Phase 6] `git log --grep=7b56cc82e5f9 origin/master`: no follow-up
  fixes.
- [Phase 8] Makefile order puts test_cpu before test_cpuset, so the
  false failures mainly hit non-default orders, controller-disabled
  kernels, or init setups that enable cpuset without cpu.
- UNVERIFIED: how many stable CI setups actually hit the cpuset-only
  configuration, and why Tejun dropped the Fixes: tag.

The fix is tiny, correct, test-only, applies cleanly to 7.3.6, and gives
the cgroup cpu selftest correct pass/skip results with no risk to the
kernel.

**YES**

 tools/testing/selftests/cgroup/test_cpu.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 9680a92ca6901..b8105bb0000d2 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -915,9 +915,8 @@ int main(int argc, char *argv[])
 	if (cg_find_unified_root(root, sizeof(root), NULL))
 		ksft_exit_skip("cgroup v2 isn't mounted\n");
 
-	if (cg_read_strstr(root, "cgroup.subtree_control", "cpu"))
-		if (cg_write(root, "cgroup.subtree_control", "+cpu"))
-			ksft_exit_skip("Failed to set cpu controller\n");
+	if (cg_write(root, "cgroup.subtree_control", "+cpu"))
+		ksft_exit_skip("Failed to set cpu controller\n");
 
 	ksft_set_plan(ARRAY_SIZE(tests));
 	for (i = 0; i < ARRAY_SIZE(tests); i++) {
-- 
2.53.0

