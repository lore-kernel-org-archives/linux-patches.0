Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874776;
	b=uLZ8pkOHE1idQSgbgzRxPI7vJ9RtzAzW/wDJ7KoJiBDHbZvn6Nss7k5MTXdnnnGsNiVx
	 AKxn6gNj61W5oDqOkyvn+iT3rCWlpdEHcx6A4B2NEr2WVZ31ynjUfNkukLoZ/ZEe5Ehc7
	 D9vfcHVP6+zRTLWKvzsLeu2xLszqEyuPx3OhSmAabPNCEXz/p8RQEIo9CoMXg0a7op8jP
	 kff+OTzrSklaww7rkOoxyIBfHRkwJtCB8RL59kfNUMLZHeKTytm4m+9lCr7Dal65YWwMD
	 rftpSvzdxMfomc6bhAqeTG4o+66I8APi0dXy19OLpLAbOo7pSQInC0X6Rg9NdEZcRAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hXTtoon7H6m5oi349xZa1L5r4M1AEUV7Z4GBmdVQC9g=;
	b=fxfN9D/R71zVUDgbBcwZ9VSUBqgT5OfM/2l4wF50rWdXY3bgpWuUekdEvNvQ4WV+cv1G
	 FkBeLLnj0qJU44AatU7Fobb8nWD19YC5UNfNvOEzbXajsrUlQaYI+AGLJHbvMAW4+IHUP
	 9GPVJeqnmn0GFw+rxG7tb5il96h186r0p+SdiwXo5btmeDh8xBZNF82BphQNuUnLABPTQ
	 lVk29NwZuTv3zvrldrWTS/9kJeUpFAarvCMDlF5Tp5J7AWbwzhR3GUPwz6mZuNxTw6Igy
	 rV323VwEh+HOX0cQJhZ8orlZe3oFTYP8/dqsI/t+vO4k9SJjZr4xeFNtLdlJOoriGEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8GwCu45;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1541D60B833F;
	Mon, 21 Dec 2026 17:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d8GwCu45
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D70E41F000DD;
	Mon, 21 Dec 2026 17:39:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874775;
	bh=hXTtoon7H6m5oi349xZa1L5r4M1AEUV7Z4GBmdVQC9g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d8GwCu45MVz8EkbQcMSXa5InsrFUoRurCTR8U66yAuL4bBGnWRz/olANkAIbhFxuM
	 O6V4WM4qItHUcQbqSba+noT/2nRh7DZdQHfZfnunoDQKJpCgDtQSsN0oVzKPQFotMe
	 /O+KxEs+SUI8v6VawjzvMfF8MO0+cQ8lx3qWesN1USkVH3GEUcikjumHrIbulZxR9W
	 kQR0fjovnVc/UzwTcf7hDLbeBgnEI+amIZLyVIM+vEPzF0DX1hRZq8jSukg2oVCLRT
	 ikbnRXV8iTllTbcf1oHGdkfj1j2FvlKXJmGe8u2W7AGMh2slgSeTtyg9xCdKyGpfJ5
	 4BTnGHf/MHYOw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/bpf: Wait for the last maps of map_kptr to be freed
Date: Mon, 21 Dec 2026 12:02:50 -0500
Message-ID: <20261221171316.1184659-855-sashal@kernel.org>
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

[ Upstream commit 2ad395a3847113289e443aafd51f2a751bc32ea2 ]

map_kptr_race/htab_leak fails occasionally in a complete run of test_progs:

  test_htab_leak:FAIL:htab refcount unexpected htab refcount:
  actual 6 != expected 2

This is a race between two tests. It is not a leak in the kernel.
 - map_kptr runs immediately before htab_leak. The two tests examine the
   refcount of the same test object.
 - The kernel frees maps asynchronously. Thus the maps drop their
   references some time after close().
 - map_kptr waits for that after each subtest, but not after the last one.

Wait after the last subtest too.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261027190314.1440199-10-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm done with the checks. Here is the full analysis.

## Phase 1: Commit message

- **1.1 Subject.** The subsystem is `selftests/bpf`. The verb is "Wait
  for", which is a test-reliability fix. It adds a missing wait after
  the last `map_kptr` subtest.
- **1.2 Tags.** There is one SoB (Alexei Starovoitov, BPF maintainer)
  and a `Link:` to patch.msgid.link 20261027190314.1440199-10. There is
  no Reported-by, Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Body.** `map_kptr_race/htab_leak` fails now and then in a full
  `test_progs` run with "htab refcount: actual 6 != expected 2". The
  author says this is a race between two tests, not a kernel leak:
  - `map_kptr` runs just before `map_kptr_race`, and both count
    references on the same test object.
  - Maps are freed asynchronously, so their references drop some time
    after close.
  - `map_kptr` waits for the release after every subtest except the last
    one.
- **1.4 Hidden fix?** No. It is openly a selftest flake fix, with no
  kernel bug behind it.

## Phase 2: Diff

- **2.1** One file, `tools/testing/selftests/bpf/prog_tests/map_kptr.c`,
  +5/-0, in `serial_test_map_kptr()`.
- **2.2** Before: the "success-map" subtest ends with
  `test_map_kptr_success(true)` and returns. The maps it created may
  still hold references to the testmod object while the next serial test
  starts. After: the same three-step wait used between the earlier
  subtests runs at the end too (`kern_sync_rcu_tasks_trace`,
  `kern_sync_rcu`, `wait_for_map_release`).
- **2.3** The bug is in the test, not the kernel: a missing wait lets
  one test's leftover references show up in the next test's count.
- **2.4** The change copies an existing pattern from the same function.
  It touches no kernel code and adds no new helpers. The only possible
  cost is a slightly longer test run.

## Phase 3: Git history

- **3.1** The wait-free tail of the subtest goes back to `efad162f5a840`
  and `2669dde7a8c67`. The test that exposes the race,
  `map_kptr_race.c`, came from `2939d7b3b0e5f` (v7.0-rc2~). Both are
  ancestors of HEAD.
- **3.2** No Fixes: tag. The test that exposes the race
  (`2939d7b3b0e5f`) is in this tree.
- **3.3** `2e7c6cb4d8437` ("Exercise kptr map update lifetime") is also
  in this tree. The local function body matches upstream's pre-image,
  and nothing has touched `map_kptr.c` since v7.3.
- **3.4** The author is the BPF maintainer.
- **3.5** It needs `wait_for_map_release()`,
  `kern_sync_rcu_tasks_trace()` and the `rcu_tasks_trace_gp` skeleton.
  All three are already used in the local function, so there are no
  prerequisites.

## Phase 4: Mailing list

- **4.1** `b4 dig` found "[PATCH v2 bpf 09/19] selftests/bpf: Wait for
  the last maps of map_kptr to be freed" in the series "bpf: Remove
  BPF_F_ARENA_SCALAR, fix scalar evolution and scalar forks". It was
  posted to the `bpf` (fixes) tree.
- **4.2** The cover letter says "Patches 9-10 make two selftests
  reliable: map_kptr and rcu_reentry." I found no reviewer comments, no
  NAK and no stable nomination for this patch.
- **4.3** No external bug report. The failure output is quoted in the
  commit message.
- **4.4** The rest of the series is verifier and arena work that this
  patch does not depend on.
- **4.5** I found no stable discussion in the thread.

## Phase 5: Code semantics

- **5.1–5.3** Only `serial_test_map_kptr()` changes.
  `wait_for_map_release()` (local line 127) loops on `count_ref` until
  the refcount drops.
- **5.4** The shared state is real. Both `map_kptr` and `map_kptr_race`
  (`progs/map_kptr_race.c:182`) read `p->cnt.refs` on the object
  returned by `bpf_kfunc_call_test_acquire()`, which is the same global
  testmod object. `serial_test_map_kptr_race` then asserts
  `read_refs(watcher) == 2`, so leftover map references from `map_kptr`
  make it fail.
- **5.5** The earlier subtests in the same function already use this
  exact wait, as does `test_map_update_kptr()`.

## Phase 6: Local tree (v7.3.6)

- **6.1** Both tests exist here and the race is present.
- **6.2** `git apply --check` of the upstream patch succeeds cleanly.
- **6.3** No equivalent fix is in the tree.

## Phase 7: Subsystem

BPF selftests. This is peripheral to kernel runtime, but CI systems that
test stable kernels run these tests.

## Phase 8: Impact and risk

- **Affected:** anyone running BPF `test_progs` on 7.3.y, such as stable
  CI and distribution QA.
- **Trigger:** a timing-dependent race during a normal full run.
- **Failure mode:** an intermittent false FAIL in
  `map_kptr_race/htab_leak`. That is LOW severity for users, but such
  failures cost stable-testing triage time.
- **Risk:** essentially zero. It is five lines in a selftest, with no
  effect on kernel code.

## Phase 9: Synthesis

**For:**
- It fixes a real intermittent failure of a selftest that exists in this
  tree.
- It is tiny, copies an existing pattern and applies cleanly.
- It comes from the BPF maintainer and was sent to the `bpf` fixes tree.
- It has no prerequisites.

**Against:**
- There is no kernel bug.
- There is no explicit stable request.

**Stable rules checklist:**
1. Obviously correct and tested: PASS.
2. Fixes a real bug: PASS (a test false-failure).
3. Important issue: FAIL in the strict sense. Its value is reliable
   stable testing.
4. Small and contained: PASS (+5 lines).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS.

Stable trees routinely take selftest fixes that remove false failures,
because a flaky BPF selftest creates noise in every stable test cycle.
The fix carries no risk to kernel behavior.

## Verification
- [Phase 1] Read the upstream commit `2ad395a384711` in origin/master
  (v7.4-rc5). `git describe --contains` gives v7.4-rc1~42^2~2^2~10.
- [Phase 2] Diff: +5 lines in `serial_test_map_kptr()` only, copying the
  existing wait sequence.
- [Phase 3] `git merge-base --is-ancestor`: `2939d7b3b0e5f` (adds
  `map_kptr_race.c`) and `2e7c6cb4d8437` are both in HEAD. `git log
  v7.3..HEAD -- map_kptr.c` is empty.
- [Phase 4] `b4 dig -c`: v2 bpf 09/19 found. The 25-message mbox has no
  stable mention, no NAK, and the cover letter describes the patch as a
  selftest-reliability fix.
- [Phase 5] `progs/map_kptr_race.c:182` `count_ref` uses
  `bpf_kfunc_call_test_acquire`, the same object `map_kptr`'s
  `wait_for_map_release()` watches. `prog_tests/map_kptr_race.c:76`
  asserts refs == 2.
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  upstream patch passes.
- UNVERIFIED: I did not reproduce the flake on 7.3.y. That relies on the
  author's report and on the shared-object analysis above.

**YES**

 tools/testing/selftests/bpf/prog_tests/map_kptr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/tools/testing/selftests/bpf/prog_tests/map_kptr.c b/tools/testing/selftests/bpf/prog_tests/map_kptr.c
index 17e707dddda8d..f103f8cd458b7 100644
--- a/tools/testing/selftests/bpf/prog_tests/map_kptr.c
+++ b/tools/testing/selftests/bpf/prog_tests/map_kptr.c
@@ -225,6 +225,11 @@ void serial_test_map_kptr(void)
 
 		/* Observe refcount dropping to 1 on map release. */
 		test_map_kptr_success(true);
+
+		/* The next test counts the same references */
+		ASSERT_OK(kern_sync_rcu_tasks_trace(skel), "sync rcu_tasks_trace");
+		ASSERT_OK(kern_sync_rcu(), "sync rcu");
+		wait_for_map_release();
 	}
 
 	rcu_tasks_trace_gp__destroy(skel);
-- 
2.53.0

