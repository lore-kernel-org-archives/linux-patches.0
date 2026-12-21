Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874689;
	b=D1gfqxZJOkXruwytHcKPQXv5DJtMHm1UCXNxQDr/fhvbTZx3JW/LqvSVTFSr13FTLZRl
	 Yma37RloKl4Adnb4D0sd5tE1HXwrbkTUnNDtUS/d6/2oSRvZ97LjCvK2yf2Yz1WltR9MA
	 2XvbayajqgBHqevlpa41QdvClSl8CvCgbw+BPXTQGmKfC0x3S5m50y2RZUkiguKi/2TNZ
	 HYDqLhZBUhbieGozu4oj2IOERxIFETTSsBTVfPnYdtAuQu+bQ3iRk0AM/K1u6K10YXpL6
	 RyfGz1OqwTVYL+ynLkdqNj+ygJ8MSt2lWezp9oQzfiV4pcaRD4bWM4ejAdsG7yANbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=i3II9hkhg/AbkjzjMTWyCk3GE33jSpsRT17m0lTexDU=;
	b=lNsnUtFZVcuLFuRI2/tunEOAWyXCcV/t2tBbdBAEurQSWvxOXFH+wfb0yi/YrgF+uHWh
	 Nyc7zgK+hC0N42UU4MCJS0q/9Iw+dLNfsXanjfd2AjNE8cyEZ7JRxIryrHTteHBCf7hIz
	 +jjssVowI4v9T48zavoN9w45kQcHtCKoycYb4mWzs1iHSMLKRdU+Ae0TrlNvf9iu9op6K
	 To5GlN22wPKMHaYYCXqs01ygiFcKMazsEdz/YLHsYfq3FqfcZRYQk3V+307k8ime/0hWC
	 dFJumt9ejgPtqn48MmsMp4CPyimHe6vfaMB3c/8jniRqy3l/dVUwHPV4oTihnf3ab/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goLI0yP9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE86606B877;
	Mon, 21 Dec 2026 17:38:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=goLI0yP9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 091B91F008B4;
	Mon, 21 Dec 2026 17:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874689;
	bh=i3II9hkhg/AbkjzjMTWyCk3GE33jSpsRT17m0lTexDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=goLI0yP90SuFMTXIv/tb+8sLT1+COy8Z9hA9gqhjRZHZ8rTSXxxLmwSds75Kan1t7
	 Dogu2RwgI3SCo/CzXzJXRyc72GtF++38jygnRbibP2jHwezxtOStEjzMTyP5TwQWCM
	 YMrTZrfjpZWfugq6feb3DSw4v4npRe/a2Sc9bs3yLq/EYUA5yDQZMddckKhkxn4p36
	 NQ0MZ59Rn+i+0+MK0W1JoYl3sYvSlz02k3TxrrPo/JsV8jaMBotZGCC844mw0d8TFh
	 vwKxOA4ppNh0xOxq3xFYrK8ycvLkAUtjAiSS7QQtuCUuxW/ugdXccr0BZDtlL3AEvi
	 StY/YQ3uuqyBQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jaewon Jung <jaewon8868@gmail.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	rostedt@goodmis.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/ftrace: Add nice dependency
Date: Mon, 21 Dec 2026 12:02:02 -0500
Message-ID: <20261221171316.1184659-807-sashal@kernel.org>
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

From: Jaewon Jung <jaewon8868@gmail.com>

[ Upstream commit cec2b4f55cf66e77019308442b4fbb555f551c30 ]

The tests use nice but do not list it as a requirement.
Add nice to the requirements so the tests are unresolved, not failed,
when it is not available.

Link: https://lore.kernel.org/r/20261015022416.43534-1-jaewon8868@gmail.com`
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for backporting this to the 7.3.6 tree. It is a two-line
change to the ftrace selftests, does not touch the kernel itself, and
applies cleanly.

## Phase 1: Commit message

- **1.1 Subject:** Subsystem `selftests/ftrace`, verb "Add". It adds
  `nice:program` to the `requires:` lines of two inter-event histogram
  trigger tests.
- **1.2 Tags:** Link to lore
  (20261015022416.43534-1-jaewon8868@gmail.com). Signed-off-by the
  author, Jaewon Jung. Acked-by Masami Hiramatsu, the tracing/probes
  maintainer. Signed-off-by Shuah Khan, the kselftest maintainer. There
  are no Reported-by, Tested-by, Fixes: or Cc: stable tags.
- **1.3 Body:** Both tests run `nice -n 1 ping ...` but don't declare
  `nice` as a requirement. On a system without `nice` they report FAIL
  when they should report UNRESOLVED.
- **1.4 Hidden fix?** It is an open fix to a test: wrong test result,
  nothing in the kernel.

## Phase 2: Diff

- **2.1** Two files, +2/-2 lines, only the `# requires:` header line of
  each `.tc` file.
- **2.2** Before the change, a missing `nice` makes the test fail at
  line 17 or 19. After it, `check_requires()`
  (`test.d/functions:145-151`) runs `which nice` and calls
  `exit_unresolved` when it is missing.
- **2.3** Logic fix in test metadata: an undeclared external dependency.
  It uses the `:program` mechanism that `ping` already uses on the same
  line.
- **2.4** Obviously correct. When `nice` is present nothing changes;
  when it is absent the result goes from FAIL to UNRESOLVED.

## Phase 3: Git history

- **3.1** The `nice -n 1 ping` lines come from 6f6eaa1ebac69 and
  146459fe671e9 (Tom Zanussi, v5.1 cycle), so the bug has been present
  for a long time.
- **3.2** There is no Fixes: tag. The closest prerequisite is
  4aa4d4def2993, which added `:program` support to `requires` and the
  `ping:program` entries. It landed in v6.2 and is in this tree.
- **3.3** The recent history of both files (e35896f236f29,
  a58cc70af2d5e, 4aa4d4def2993) contains no conflicting change. This is
  a standalone single patch, not part of a series.
- **3.4** The author has one other selftests commit upstream
  (36990c8fda77d, also ftrace). They are not a maintainer, but the
  tracing maintainer acked the patch.
- **3.5** The only dependency is `:program` support, which is present.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` finds only v1
  (patch.msgid.link/20261015022416.43534-1-jaewon8868@gmail.com), and
  the applied version is that v1. b4 couldn't fetch the thread (404), so
  I pulled it with `lei q --no-save`, which returned 3 messages. Masami
  wrote "Looks good to me", gave his Acked-by and asked Shuah to take
  it. Shuah replied "Applied to kselftest next for Linux 7.4-rc1".
- **4.2** Both relevant maintainers (Masami for tracing, Shuah for
  kselftest) handled the patch.
- **4.3** There is no bug report; the motivation comes from the commit
  message.
- **4.4** The thread contains no related series.
- **4.5** Nobody mentioned stable or raised objections. As a precedent,
  "selftests/ftrace: Add required dependency for kprobe tests" went into
  stable 6.6.54, 6.10.13 and 6.11.2. "Fix dynamic_events dependency
  check" went into 6.0.7.

## Phase 5: Code semantics

- **5.1–5.3** No kernel functions are touched. The `requires` line is
  read by `check_requires()` in `test.d/functions`, which is called from
  the ftracetest harness.
- **5.4** It affects only people running `ftracetest` on a rootfs that
  lacks `nice`, such as a minimal busybox or toybox image without that
  applet.
- **5.5** In this tree, these two tests are the only users of `nice`
  under `tools/testing/selftests/ftrace/`, so the change is complete.

## Phase 6: This tree (v7.3.6)

- **6.1** Both test files exist here and use `nice` (lines 17 and 19)
  without declaring it. Only `ping:program` is listed.
- **6.2** `git apply --check` of cec2b4f55cf66 passes cleanly.
- **6.3** No equivalent fix is already present.

## Phase 7: Subsystem

- **7.1** Kernel selftests (ftrace). For the running kernel this is
  peripheral; it matters to people running CI on stable kernels.
- **7.2** The ftrace selftests are actively maintained. Several fixes
  landed in the 7.4 merge window.

## Phase 8: Impact and risk

- **8.1** Affects only selftest users with minimal userspace.
- **8.2** Triggers whenever `nice` is absent from PATH.
- **8.3** The failure mode is a false FAIL in kselftest results (LOW
  severity, but noise for stable CI and test farms).
- **8.4** Risk is close to zero: two lines of test metadata, no kernel
  code. The benefit is small but real: correct test results on stable
  kernels.

## Phase 9: Synthesis

**For backporting:**
- It fixes a wrong test result.
- The change is trivial and the maintainer acked it.
- It applies cleanly, and the prerequisite `:program` support is in the
  tree.
- Stable has taken the same kind of ftrace selftest dependency fix
  before.
- There is no runtime risk.

**Against:**
- The impact is limited to selftest output in uncommon environments
  without `nice`.

**Unresolved:** Nothing material.

**Stable rules checklist:**
1. Obviously correct: PASS.
2. Fixes a real bug: PASS (a false test failure).
3. Important issue: FAIL strictly speaking, though stable routinely
   accepts selftest fixes.
4. Small and contained: PASS (2 lines).
5. No new features: PASS.
6. Applies to this tree: PASS.

**Exception category:** Close to the build/test fix category. It is a
test-infrastructure correctness fix with no runtime risk.

**Decision:** The fix is trivial, correct, and in line with ftrace
selftest dependency fixes that went to stable before. It keeps stable CI
from reporting false failures.

## Verification

- [Phase 1] `git show cec2b4f55cf66` (origin/master): confirmed the
  tags; the commit first appears in next-20261016.
- [Phase 2] Diff: two `# requires:` lines get `nice:program` appended.
  `check_requires()` at
  `tools/testing/selftests/ftrace/test.d/functions:145-151` handles
  `:program` with `which` and `exit_unresolved`.
- [Phase 3] `git blame`: the `nice` lines come from 6f6eaa1ebac69 and
  146459fe671e9 (v5.1 cycle). 4aa4d4def2993 (`:program` support) is in
  this tree via v6.2.
- [Phase 3] `git log` on both files: no conflicting or intermediate
  changes.
- [Phase 4] `b4 dig -a`: only v1 exists. `lei q` thread: Masami acked
  it, Shuah applied it for 7.4-rc1, and there were no objections or
  stable mentions.
- [Phase 4] `~/stable-queue/releases`: found the precedent "selftests-
  ftrace-add-required-dependency-for-kprobe-" in 6.6.54, 6.10.13 and
  6.11.2.
- [Phase 5] `grep nice` across the ftrace selftests: only these two
  tests use it.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` of the
  upstream patch passes.
- Not verified: how many real stable CI setups lack `nice`. This doesn't
  drive the decision.

**YES**

 .../test.d/trigger/inter-event/trigger-onchange-action-hist.tc  | 2 +-
 .../test.d/trigger/inter-event/trigger-snapshot-action-hist.tc  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-onchange-action-hist.tc b/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-onchange-action-hist.tc
index 55ab0270e5f7e..04e6db2a734d9 100644
--- a/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-onchange-action-hist.tc
+++ b/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-onchange-action-hist.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: event trigger - test inter-event histogram trigger onchange action
-# requires: set_event "onchange(var)":README ping:program
+# requires: set_event "onchange(var)":README ping:program nice:program
 # flags: instance
 
 fail() { #msg
diff --git a/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-snapshot-action-hist.tc b/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-snapshot-action-hist.tc
index 9eb37c2fa4174..64bb0dca7e3b3 100644
--- a/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-snapshot-action-hist.tc
+++ b/tools/testing/selftests/ftrace/test.d/trigger/inter-event/trigger-snapshot-action-hist.tc
@@ -1,7 +1,7 @@
 #!/bin/sh
 # SPDX-License-Identifier: GPL-2.0
 # description: event trigger - test inter-event histogram trigger snapshot action
-# requires: set_event snapshot events/sched/sched_process_fork/hist "onchange(var)":README "snapshot()":README ping:program
+# requires: set_event snapshot events/sched/sched_process_fork/hist "onchange(var)":README "snapshot()":README ping:program nice:program
 # flags: instance
 
 fail() { #msg
-- 
2.53.0

