Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873395;
	b=cPfmxnmMHnkipiPjcbsX7sqaStqEdxzki8pU+Jiq7oPDsw2PWm/LUbf1/h1apJV21Fq9
	 PlMPYJCuLLCbngzsseZ/H5DgVqsMYlwfQ4edbELikCNLmbGVoShzB3xHPqzAHd6nwFkKP
	 09SnrzR36S40y0Pxs691a1BPZN7cP916M6knIxIuN8/lyh6FsSEqM1zj3sJrisqP6uwKP
	 gsSlVtUVwgncbjSZGH606GWOvUyz36BrglhT3NjhgLJbtTkmCC7+YiLaNgzFBqRSovlVT
	 RaYVcEUs2T3ngPVBJWB1wZtZR9gKZStWOtpb93pb9bVMtYyg2SQIiXjmlU1dCRnG/YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=2pq7QbF+q6pMr8SbofQsTzoX6PH4dM4D68hkbqO62cA=;
	b=NaoEZFg2hFHiOCsO6Lc16HQpdMW1vqBUs/n19DbnS79I9F0yogPnBW1mBAFMXLLvwWbu
	 lhNNeSZCGv7WODUGvtoE62WxXTJnbrjZ3a1JsWvB929LEvH4TC3AwwB899uChixVjUFxo
	 ZT568bBkQqvWAff8E8FE8ztCI8lkds/WibjFgVtvos3M+GZoUctrQjSvk/hcjkdA0CP5i
	 ffaKOAtzwmOEpZWEqM+cZpp733D5uGIRltYcgCvlzCgfFKYDhXz0eBpTaqNOsmNwGiUCM
	 xwj5dkqZXlCl1GNZ/v4pvYssplClS8BGXCpNRQZadtxqpeftQjJMaqtF6CW4BO73X0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ4LEFcn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3FC606A64E;
	Mon, 21 Dec 2026 17:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZQ4LEFcn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85FF81F000D9;
	Mon, 21 Dec 2026 17:16:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873394;
	bh=2pq7QbF+q6pMr8SbofQsTzoX6PH4dM4D68hkbqO62cA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZQ4LEFcnmufOn57fKUO0VD4R0fFyQQU2jkxWE4Yxqj7BOmtAxu3LlzDdo5OL36M83
	 jWnlqX0JPzVi/Mjb3r/x3ClxzepMPfzSoQCve39xP5YvHapjTwobbUo1XlVeki4OWn
	 1SkZQxMaUAeSOvRLOL9vNkYB2Z5BSBz/IJtUki4NJLMeDXYCBZEJSq/2biAVA3YbCR
	 65ey45+lc6bJVeXaqMbJpCB2fmeMSEwTv3id3sFgAIRfioltbh3MUtekbZJo7B8HCe
	 TmPl0Hi4MnVqq++HvQDObynNUTzIsx4Zh/spZzuLeIxTCt/wt532w4s4DuEtjOIMbn
	 FA1Jg1OMM0HMA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	andrii@kernel.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/bpf: Test non-sleepable kfunc context
Date: Mon, 21 Dec 2026 11:50:22 -0500
Message-ID: <20261221171316.1184659-107-sashal@kernel.org>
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

From: Kumar Kartikeya Dwivedi <memxor@gmail.com>

[ Upstream commit 8295510622f35cf5721d412ec7d3c223f929ebea ]

A sleepable kfunc call can be rejected because the program itself is
not sleepable or because a sleepable program is inside an active
critical section.

Exercise the two causes separately. Call a sleepable kfunc directly
from a non-sleepable tracing program, then call it from a sleepable
tracing program inside an RCU read-side critical section. Assert both
the legacy verifier messages and the structured reasons.

Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Link: https://lore.kernel.org/bpf/2e42a1a2bf45f4d2aba7495bdc9f147558055740e2f3c8b9dae255f6c57fc13c@mail.kernel.org/
Link: https://lore.kernel.org/r/20260924170646.2366016-6-memxor@gmail.com
Link: https://lore.kernel.org/bpf/20260926133048.2962553-2-memxor@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "selftests/bpf: Test non-sleepable kfunc context" (upstream
8295510622f3) be backported to 7.3.y?

**Recommendation: yes.** This commit fixes no bug on its own; it is a
test. But it is the test for a verifier change that 7.3.6 already
carries, it applies cleanly, and it touches no kernel code. The only way
it gets into 7.3.y is with an explicit pick. The 7.3 code it exercises
matches mainline, so it should pass here too. I did not build or run the
BPF selftests.

## Phase 1: Commit message
- **1.1 Subject:** `selftests/bpf:`, verb "Test". It adds verifier
  failure tests for calling a sleepable kfunc where sleeping isn't
  allowed.
- **1.2 Tags:** author Kumar Kartikeya Dwivedi (memxor), committed by
  Daniel Borkmann. Three `Link:` tags: a bpf-ci review mail, the v3 6/7
  posting and the v4 1/3 posting. No Fixes:, Reported-by:, Tested-by: or
  Cc: stable.
- **1.3 Body:** a sleepable kfunc can be rejected for two reasons.
  Either the program is not sleepable, or a sleepable program is inside
  a critical section. The commit tests each reason on its own and checks
  both the old verifier message and the new structured diagnostic text.
- **1.4 Hidden fix?** No. It is purely a test.

## Phase 2: Diff
- **2.1 Scope:** one file,
  `tools/testing/selftests/bpf/progs/preempt_lock.c`, +26/-0. It adds
  two `extern` kfunc declarations and two programs,
  `non_sleepable_kfunc` and `sleepable_kfunc_in_rcu`.
- **2.2 What changes:** both programs are expected to fail loading.
  - `non_sleepable_kfunc` (plain fentry) must log "program must be
    sleepable to call sleepable kfunc bpf_copy_from_user_str" and
    "cannot be used in non-sleepable program".
  - `sleepable_kfunc_in_rcu` (fentry.s) must log "is sleepable within
    rcu_read_lock region" and "cannot be used in RCU read lock region".
- **2.3 Category:** test coverage. No bug mechanism.
- **2.4 Quality and risk:** both programs are marked "?" (not auto-
  loaded). Nothing outside the selftest changes, so there is no kernel
  runtime risk.

## Phase 3: Git history
- **3.1 Blame:** the code being tested comes from upstream dac3b7a30d7e
  "bpf: Report non-sleepable kfunc programs accurately". That is v3
  patch 5/7 of the same series, and this test was 6/7.
- **3.2 Fixes: tag:** none. The relevant link is the companion fix
  dac3b7a30d7e, which is **already in this tree** as e86347ee1ec5a. It
  came in as `Stable-dep-of: 9bdd5e7f5d83` ("bpf: Forbid sleeping in
  hash map for_each callbacks").
- **3.3 File history:** the test file in 7.3.6 already has the
  neighbouring tests (`preempt_sleepable_kfunc`, faultable stack helper
  contexts). The commit applies standalone.
- **3.4 Author:** Kumar is the author of the verifier-diagnostics series
  and a long-time BPF verifier contributor.
- **3.5 Dependencies:** the only dependency is the companion fix, which
  is present. `bpf_copy_from_user_str` (KF_SLEEPABLE | KF_PERFMON) and
  `bpf_rcu_read_lock` both exist in `kernel/bpf/helpers.c`.

## Phase 4: Mailing list
- **4.1 Revisions (`b4 dig -a`):** it started as v3 6/7 on 2026-09-24
  and was respun as v4 1/3 on 2026-09-26. v4 is the version that was
  applied.
- **4.2 Thread:** five messages, including the v4 0/3 cover letter, 2/3
  and 3/3 ("Correct Program Structure diagnostic context" plus its test,
  not needed here) and the patchwork-bot "applied" reply.
- **4.3 Bug report:** none, since this is a test.
- **4.4 Series:** this test only depends on dac3b7a30d7e, which is
  present.
- **4.5 Stable discussion:** none in the thread. No objections or NAKs.

## Phase 5: Code semantics
- **5.1 Code exercised:** `check_kfunc_call()` (the sleepable check),
  `non_sleepable_context_description()` and `bpf_diag_ctx_forbidden()`.
- **5.2 Kfunc check:** the sleepable check block in `check_kfunc_call()`
  is **byte-identical** between 7.3.6 and upstream 8295510622f3.
- **5.3 Diagnostics:** `kernel/bpf/diagnostics.c` differs from upstream
  only by an unrelated new `bpf_diag_arg_type_plain()` and a
  `diag_record_mod()` condition. `bpf_diag_ctx_forbidden()`,
  `diag_context_name()` and the line-wrapping code are the same. So the
  structured text comes out the same as upstream, including "non-
  sleepable program" and "RCU read lock region".
- **5.4 Context description:** 7.3.6 has one extra fallback string,
  "callback running under rcu_read_lock". Neither test reaches it: the
  RCU test has `active_rcu_locks` set, and the non-sleepable test fails
  `in_sleepable()`, which returns "non-sleepable prog".
- **5.5 Runner:** `prog_tests/preempt_lock.c` runs everything in the
  file through `RUN_TESTS(preempt_lock)`, so the new programs are picked
  up automatically.

## Phase 6: Local tree
- **6.1 Tree:** v7.3.6. The upstream commit first appears in v7.4-rc1
  and is not an ancestor of HEAD. The code under test (e86347ee1ec5a) is
  present.
- **6.2 Apply:** `git apply --check` of the upstream patch succeeds
  cleanly.
- **6.3 Already here?** No other test checks these strings. Neither new
  test function exists in the tree yet.

## Phase 7: Subsystem
- **7.1** BPF selftests: only built and run by people who run BPF
  selftests (peripheral).
- **7.2** BPF is very active. 7.3.y has many recent verifier backports,
  so regression coverage is useful.

## Phase 8: Impact and risk
- **8.1 Who benefits:** stable testers and CI running BPF selftests.
- **8.2 Trigger:** only by running the selftests.
- **8.3 Failure modes:** no runtime effect on the kernel. The worst case
  is a test failure, and that is unlikely since the exercised code
  matches upstream.
- **8.4 Risk vs benefit:**

| | Level | Why |
|---|---|---|
| Benefit | low to medium | Regression coverage for a verifier change
already shipped in 7.3.6, which the tree currently doesn't test. |
| Risk | essentially zero | Selftest-only change. |

## Phase 9: Synthesis
- **9.1 For:** the companion verifier change is already in 7.3.6, from
  the same series. The test applies cleanly, touches no kernel code, and
  the exercised verifier and diagnostics code matches upstream, so it
  should pass.
- **9.1 Against:** it fixes no bug, and the verifier change it covers is
  about diagnostic accuracy rather than a crash or security issue.
- **9.1 Not verified:** I did not build or run the BPF selftests (clang,
  BTF and a booted 7.3.6 VM would be needed). Expected behaviour comes
  from reading the code only.
- **9.2 Stable rules checklist:**
  1. Obviously correct: PASS (merged upstream; strings checked against
     this tree).
  2. Fixes a real bug: FAIL on its own. It is a test for a fix already
     backported here.
  3. Important issue: FAIL (test only).
  4. Small and contained: PASS (+26 lines, one test file).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS (clean).
- **9.3 Exception category:** a selftest that goes with a fix already in
  this tree, which stable usually accepts.
- **9.4 Decision:** take it. It locks in behaviour that 7.3.y already
  ships, at no runtime risk.

## Verification
- [Phase 1] Read the commit message and tags: author SoB, Daniel
  Borkmann SoB, three Link: tags; no Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Diff: one selftest file, +26, two "?" failure programs, two
  kfunc externs.
- [Phase 3] `git log -- preempt_lock.c` on origin/master found upstream
  8295510622f3. `merge-base --is-ancestor` shows it is in v7.4-rc1 and
  not in HEAD; dac3b7a30d7e is in v7.4-rc1 and not in v7.3.
- [Phase 3] `git show e86347ee1ec5a` confirms the backport of
  dac3b7a30d7e is in 7.3.6, marked Stable-dep-of 9bdd5e7f5d83.
- [Phase 4] `b4 dig -a` shows v3 6/7, then v4 1/3 (applied). `b4 dig -m`
  gave a five-message thread with no stable mentions and no objections.
- [Phase 5] grep of `verifier.c` found both legacy messages in this tree
  (lines 14119 and 14123).
- [Phase 5] `diag_context_name()` returns "RCU read lock region" and
  "non-sleepable program".
- [Phase 5] The `check_kfunc_call()` sleepable block is identical to
  upstream. The diagnostics.c differences are unrelated.
  `non_sleepable_context_description()` has one extra fallback that
  these tests don't reach.
- [Phase 5] `helpers.c` has `bpf_copy_from_user_str` with KF_SLEEPABLE |
  KF_PERFMON, and `bpf_rcu_read_lock` is present.
- [Phase 6] `git describe` gives v7.3.6. `git apply --check` of the
  upstream patch is clean.
- NOT RUN: building and running `test_progs -t preempt_lock` on 7.3.6.
  The expected pass is inferred from the code comparison only.

**YES**

 .../selftests/bpf/progs/preempt_lock.c        | 26 +++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/preempt_lock.c b/tools/testing/selftests/bpf/progs/preempt_lock.c
index 81c459435680d..955391da326ab 100644
--- a/tools/testing/selftests/bpf/progs/preempt_lock.c
+++ b/tools/testing/selftests/bpf/progs/preempt_lock.c
@@ -6,6 +6,8 @@
 #include "bpf_experimental.h"
 
 extern int bpf_copy_from_user_str(void *dst, u32 dst__sz, const void *unsafe_ptr__ign, u64 flags) __weak __ksym;
+extern void bpf_rcu_read_lock(void) __ksym;
+extern void bpf_rcu_read_unlock(void) __ksym;
 
 SEC("?tc")
 __failure __msg("BPF_EXIT instruction in main prog cannot be used inside bpf_preempt_disable-ed region")
@@ -179,6 +181,30 @@ int preempt_sleepable_kfunc(void *ctx)
 	return 0;
 }
 
+SEC("?fentry/" SYS_PREFIX "sys_getpgid")
+__failure __msg("program must be sleepable to call sleepable kfunc bpf_copy_from_user_str")
+__msg("cannot be used in non-sleepable program")
+int non_sleepable_kfunc(void *ctx)
+{
+	u32 data;
+
+	bpf_copy_from_user_str(&data, sizeof(data), NULL, 0);
+	return 0;
+}
+
+SEC("?fentry.s/" SYS_PREFIX "sys_getpgid")
+__failure __msg("kernel func bpf_copy_from_user_str is sleepable within rcu_read_lock region")
+__msg("cannot be used in RCU read lock region")
+int sleepable_kfunc_in_rcu(void *ctx)
+{
+	u32 data;
+
+	bpf_rcu_read_lock();
+	bpf_copy_from_user_str(&data, sizeof(data), NULL, 0);
+	bpf_rcu_read_unlock();
+	return 0;
+}
+
 int __noinline preempt_global_subprog(void)
 {
 	preempt_balance_subprog();
-- 
2.53.0

