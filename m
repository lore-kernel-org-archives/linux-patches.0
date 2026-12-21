Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874177;
	b=erf3SRcILnqbw/JK0K/Rr4SgECKq9ywse/YOciGkk/O34KqmyHSw27ccd6P0fKPrsAHB
	 gZ/ZgNUxRMjLoFPjdriU3QOrS5N5cDZmDuTT1/fNQpXNaKx1a63rbODd2/LTiUdHuX5BL
	 lxtHJvkKzGxAo59t/57BrI34DlRjb7eILIYX+pFbQnCE3dwlfoklstI+Pw+Df5cgg4l+y
	 8lpRv9rMON6vGQnnuTolMDmUczbjtPw0erY6HS2cNBfwdr7LnNOrdAvJlQooV1JmYVDxL
	 NfAjvkeLVP40gGAvm6GuBtW/TdyBwoktL4xQOOCSXfnqglfzIKfON6ap/juB5EKJgTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874177;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=yeZK1qUcYm1SC+VeWfo5igGbozyAUX7yXuHmCygKghs=;
	b=uT+YW4NIpxCuVp2eUraQf/UBmnsb8pAmdNldVcSaJnxX0AWWMNRgt5yO/q9uBtH3ajYI
	 REFJ+e0kFBPK1PiJUETNKkHuV1iUdmSGqihtd7ZRL/Zngi3x58fgQWDq+UtlXRzSI3etD
	 cfrKrAR6FUOF0o7yJ1k6xEpeC5dpNq3fewegvNcPn62bPG2oB7TKkU1h0UgxqKc0mRWfX
	 poNmHbv2Ga0BTKI7oeBFnBr1LPc9dr794hCBvjURvzJkTyYCq83vSNSxlLG/Iy9aaG8lO
	 6JxUxVb7eslcIMK4AwE1jvu9URg3/NPxi2d1q6GHzdQxhdD+yfoIzZ3Jgv+situ/0sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULcQghqT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0BC60F095F;
	Mon, 21 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ULcQghqT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30EE51F00AC4;
	Mon, 21 Dec 2026 17:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874177;
	bh=yeZK1qUcYm1SC+VeWfo5igGbozyAUX7yXuHmCygKghs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ULcQghqTDtFf+1bUPa+cYnzlVoNc1lrIsK6L/1gPxQ5PjJqTd9LAmZVDxgDt3j6Y7
	 sx/ZhKKNNYP213GPHP1tI7nUxsO6hvIFEUpc793lt8En6g2SKsmGcUxlPTuOiJBtiW
	 T0lfIDsj13o6c8mzKtEfa4imW/VfPBK/ShYPp2EyYcQS0X4MDpDWPh+BBK9uIGgMTY
	 NL4AZVhYCB53xuUjl3Kh+cS+FrWw3cVB/BeZV1xgbav8LjcMMuqf1RAWCPVN7WhsiG
	 UW6aptmpyCd1ZfFDkSvYv1XMD+5TRAIj7XlgzK9VJ1rKoUUIW3Tyesou0AjKJiv+oj
	 Ae5EE58LIuRrA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Vishal Chourasia <vishalc@linux.ibm.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lizefan.x@bytedance.com,
	hannes@cmpxchg.org,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	cgroups@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/cgroup: add settings file with a longer timeout
Date: Mon, 21 Dec 2026 11:57:16 -0500
Message-ID: <20261221171316.1184659-521-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Vishal Chourasia <vishalc@linux.ibm.com>

[ Upstream commit a6d4aee572e81144d6f0867a9c1af3020869d406 ]

The cgroup selftests lack a settings file, causing the kselftest runner
to apply its default 45s timeout. The test_cpu binary now exceeds this
limit, resulting in timeout failures that prevent the final test cases
from reporting results:

  not ok 2 selftests: cgroup: test_cpu # TIMEOUT 45 seconds

Test execution times:
|Test                  | Duration             |
|----------------------|--------------------  |
|cpu.weight (×4)       | ~10s each            |
|test_cpucg_stats      |  2s CPU time         |
|test_cpucg_nice       |  2s CPU time         |
|test_cpucg_max        |  1000/HZ seconds     |
|test_cpucg_max_nested |  1000/HZ seconds     |

Total runtime: ~46s at HZ=1000, ~64s at HZ=100

When executed independently, all nine test cases complete
successfully (46.2s on a ppc64le HZ=1000 guest).

Introduce a settings file that increases the timeout to 120 seconds,
providing sufficient margin above the HZ=100 worst-case scenario.

Signed-off-by: Vishal Chourasia <vishalc@linux.ibm.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The commit should be backported to this v7.3.6 tree: **YES**. It only
adds a one-line kselftest `settings` file, nothing in the kernel itself
changes, and the bug it fixes is present here: `test_cpu` cannot finish
within the runner's default 45-second limit.

## Phase 1: Commit message
- **1.1** Subsystem is `selftests/cgroup`. The verb is "add", but the
  change fixes `test_cpu` being reported as TIMEOUT. Record:
  [selftests/cgroup] [add] [raise the runner timeout so test_cpu can
  finish]
- **1.2** Tags: Signed-off-by from the author (Vishal Chourasia, IBM)
  and from Tejun Heo, the cgroup maintainer. There is no Fixes:,
  Reported-by:, Tested-by: or Link:.
- **1.3** The runner's default timeout is 45s, and `test_cpu` needs
  about 46s at HZ=1000 and about 64s at HZ=100. The last test cases are
  cut off and reported as `not ok 2 selftests: cgroup: test_cpu #
  TIMEOUT 45 seconds`. Run on its own, the test passes in 46.2s on
  ppc64le.
- **1.4** Record: this is a fix for a test-infrastructure bug (false
  failures), even though it is worded as an addition.

## Phase 2: Diff
- **2.1** One new file, `tools/testing/selftests/cgroup/settings`, with
  one line: `timeout=120`. No functions change.
- **2.2** Before: the runner kills `test_cpu` at 45s. After: it allows
  120s.
- **2.3** Record: [test timeout setting] The test's minimum runtime is
  above the default limit.
- **2.4** Record: obviously correct, and kernel runtime risk is zero.

## Phase 3: Git history
- **3.1** `test_cpu.c` in this tree runs four `cpu.weight` tests at 10s
  wall clock each (line 546), `test_cpucg_stats` and `test_cpucg_nice`
  at 2s each (lines 189 and 243), and two `cpu.max` tests at `1000/HZ`
  seconds of wall clock each (lines 686 and 753). That HZ scaling came
  from a2703c2980c07 ("selftests/cgroup: Adjust cpu test duration based
  on HZ"), which is in v7.3 and not in v7.2. Record: the minimum runtime
  in this tree is at least 46s.
- **3.2** No Fixes: tag. a2703c2980c07 is the commit that makes low-HZ
  runs longer, and it is in this tree.
- **3.3** Upstream the commit is a6d4aee572e81, first in
  `next-20260929`. It is standalone. The later 7b56cc82e5f94 ("Enable
  the cpu controller in test_cpu") is unrelated. Record: standalone, no
  prerequisites.
- **3.4** The author is a contributor; it was applied by maintainer
  Tejun Heo.
- **3.5** No dependencies. `lib.mk:170` already installs a `settings`
  file if one exists, and `runner.sh` already parses it (lines 90-104).

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds only v1, https://patch.msgid.link/2026092820
  0034.1769120-1-vishalc@linux.ibm.com. The thread has two messages: the
  patch and Tejun's "Applied to cgroup/for-7.4." There were no
  objections and no stable nomination.
- **4.2** cgroups@, linux-kselftest@, Johannes Weiner and Michal Koutný
  were Cc'd.
- **4.3** There is no separate bug report; the symptom is described in
  the commit itself.
- **4.4** Single patch, not part of a series.
- **4.5** My lore search for stable discussion used a bad query and
  returned unrelated mail. UNVERIFIED.

## Phase 5: Code semantics
- **5.1-5.4** No kernel functions are involved. The change is read only
  by `runner.sh` when kselftests run through `run_kselftest.sh` or `make
  run_tests`. It only matters to people and CI systems running the
  cgroup selftests.
- **5.5** 23 other selftest directories in this tree already ship a
  `settings` file, so this is an established mechanism.

## Phase 6: This tree
- **6.1** v7.3.6 has no `tools/testing/selftests/cgroup/settings`, and
  its `test_cpu.c` has the same timings as mainline, so the false
  TIMEOUT happens here on every HZ setting.
- **6.2** It adds a new file, so it applies cleanly.
- **6.3** No earlier or alternative fix is present.

## Phase 7: Subsystem
- **7.1** Record: [cgroup selftests] [PERIPHERAL: test code only]
- **7.2** The directory is actively maintained.

## Phase 8: Impact and risk
- **8.1** Affected: anyone running the cgroup kselftests on stable
  kernels, which includes the CI systems that test stable release
  candidates.
- **8.2** It triggers on every run through the standard runner.
- **8.3** Record: [false test failure that hides the results of the last
  test cases] [LOW-MEDIUM]
- **8.4** Record: [benefit: correct test results for stable testing]
  [risk: none to the kernel] [ratio: favorable]

## Phase 9: Synthesis
- **For:** The bug is present in this tree, the fix is one line, it
  applies cleanly, the maintainer applied it, and stable trees routinely
  take selftest timeout `settings` fixes.
- **Against:** It is not a kernel runtime bug.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS (test false-fails).
  3. Important: PASS in the selftest-fix sense (low severity).
  4. Small: PASS (1 line).
  5. No new feature: PASS.
  6. Applies: PASS.
- **Exception category:** selftest or test-infrastructure fix, which
  stable regularly accepts.
- **Decision:** The bug exists here and the risk is zero, so YES.

## Verification
- [Phase 1] Read the upstream commit with `git show a6d4aee572e81`; it
  carries only two SoBs (author and Tejun Heo).
- [Phase 2] The diff against HEAD is one new file with one line added.
- [Phase 3] `git describe HEAD` and the Makefile show v7.3.6; the
  `settings` file is absent.
- [Phase 3] `merge-base --is-ancestor`: a2703c2980c07 is in v7.3 and not
  in v7.2. a6d4aee572e81 is not in HEAD.
- [Phase 3] Read the durations in `test_cpu.c`: 10s weight tests, 2s
  stats and nice tests, and `1000/HZ` for the `cpu.max` tests.
- [Phase 3] `runner.sh` line 24 sets `kselftest_default_timeout=45`;
  lines 90-104 parse `settings`; `lib.mk:170` installs it.
- [Phase 4] `b4 dig -a` found only v1. The saved thread contains Tejun's
  "Applied to cgroup/for-7.4." and nothing else.
- [Phase 6] Confirmed the file is missing in this tree and the test
  timings match mainline.
- UNVERIFIED: whether stable lists have discussed this patch (the lore
  query failed).
- UNVERIFIED: the measured runtimes (46.2s, about 64s); I did not run
  the test.

**YES**

 tools/testing/selftests/cgroup/settings | 1 +
 1 file changed, 1 insertion(+)
 create mode 100644 tools/testing/selftests/cgroup/settings

diff --git a/tools/testing/selftests/cgroup/settings b/tools/testing/selftests/cgroup/settings
new file mode 100644
index 0000000000000..6091b45d226ba
--- /dev/null
+++ b/tools/testing/selftests/cgroup/settings
@@ -0,0 +1 @@
+timeout=120
-- 
2.53.0

