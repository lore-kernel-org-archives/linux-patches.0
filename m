Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873265;
	b=0HDvMX1uWMyUHmjK7L2F7kl41R88ANuaz3AA56YFQs8H7DOyTNgHc2LNcCCaX7Ftqv+1
	 HFaP+N1gQyZ2MssNJaBOGX+EdNbI+/98vOdA+9MsCo/xRBYnTYnszVQvfK/oWmbUHC0kN
	 HQzQPPaWDDpLC1NralI0CpBIUsUoX/rzAsJxphYIw8ulzIbbtGoJO8WCALT4BLXpZxxdq
	 SNCqhI8i8og+PU3NSVxAsh8YmjaenHf9QSKZT9G8NFXEa8NihIgToMlgU95jGziudJP4m
	 O46U9CDm4plXOupkD6CX2l5vBQ3IyOmmQ7WWyaDEo/t4QXCU/fWhGkr9dxsAf3H1B/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OsDe1BwyniaBTtwwTUaOYcSS42t6bxOtfZEj/KESMpQ=;
	b=ZjSW0NPY+/IGIB0zNvp7kuikaOkui374gYa80XyFcnz9XVD8AS7UzpexLno/v38Psswy
	 mdb86HQ/JjuuDa7zgkaoWwPV/H5/F93spSw4tSoPNcfyhkzwe0hKWkEVQLladfr5lJY6r
	 YnnyfYBFrxelYSsNeXN7kPnOfsFm4H7Fj588/soF+4tfL0jSk002R618rYO7P26x9i4Xf
	 ktTM3YYfHkMcQZ+eB3xwVqx0UdHrFgLIaLLIbFuIHAiz4r++c75Khkx2bVsuhPC/LgKKF
	 hu5E/XasyUILwTOpiWqbDdRCTE6l24n75PsXEYRy92aSQS6H9zghG6tJxeUvY8bfHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5s1QSM2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238E6606A337;
	Mon, 21 Dec 2026 17:14:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R5s1QSM2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3E891F000DB;
	Mon, 21 Dec 2026 17:14:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873265;
	bh=OsDe1BwyniaBTtwwTUaOYcSS42t6bxOtfZEj/KESMpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R5s1QSM2vi7ZNINVHJPpV4g3jii9ml/n+BvTRCH2gFYpQ+mFhZ0tr5CS0NNpw+sny
	 Cabb46MbRtJtZkLQclrOPpCNYpHzQmH+04QEjRbOwc1kbtjWzPpNdQbp3+MH+HkrFx
	 d3lRBWOiMHc9BeoX65eArw5wsxW7hg5Btb8jHhumi19KPIcENR6BLewwypmZjAHHMV
	 Yoh4M9sAmuvgkjuilwnR8/rzPh+fOZ9zyljPoAdwVuuZcOV9goj1wPJ72cpCInnmON
	 erPJ1biAwwjEpH++m4/iSHnLdCihpli1NI1LU3s4x/t5ggQGIWY++BzpGpe2m5Rs3i
	 ddErhNTD14Lew==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eva Kurchatova <eva.kurchatova@virtuozzo.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: timers: Measure the CPU timers on the clock they count
Date: Mon, 21 Dec 2026 11:49:11 -0500
Message-ID: <20261221171316.1184659-36-sashal@kernel.org>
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

From: Eva Kurchatova <eva.kurchatova@virtuozzo.com>

[ Upstream commit b03638013add0609d35aaa8291548dea92cb9484 ]

Commit b00385b8d081 ("selftests/posix_timers: Use CLOCK_THREAD_CPUTIME_ID
for ITIMER_PROF measurements") gave ITIMER_PROF the clock it counts, as
measuring a CPU timer against the wall says nothing on a machine where
the task does not have a CPU to itself. The other CPU timers are still
measured against CLOCK_REALTIME and fail the same way. With four busy
loops on the two CPUs of a test machine:

  not ok 2 ITIMER_VIRTUAL
  not ok 5 timer_create() per CLOCK_THREAD_CPUTIME_ID
  not ok 6 timer_create() per CLOCK_PROCESS_CPUTIME_ID

ITIMER_VIRTUAL counts the time the task spends in userspace, so take
CLOCK_THREAD_CPUTIME_ID for it as well; the loop it runs stays in
userspace, so what that clock adds for system time is far inside the
half a second the check allows. check_timer_create() arms its timer on
the clock it is given, so measure on that one.

The test then passes whole on that machine, 19 of 19, busy or idle.

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20260917015237.2462954-2-eva.kurchatova@virtuozzo.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# selftests: timers: Measure the CPU timers on the clock they count —
backport review for v7.3.6

**Verdict: YES.** This is a 4-line fix that only touches a selftest. The
test code it fixes is in this tree byte-for-byte, the commit it builds
on is already here, and the patch applies cleanly. It stops three false
test failures on busy machines and cannot affect the running kernel.

## Phase 1: Commit message forensics
- **1.1** Record: [selftests/timers] ["Measure ... on the clock they
  count", a fix to the measurement] [CPU-time timers were checked
  against the wall clock, so the test fails when the task has to share
  its CPU]
- **1.2** Record: tags are SoB Eva Kurchatova (author), SoB Thomas
  Gleixner (tip timers maintainer, who committed it), Acked-by John
  Stultz (timekeeping maintainer), and Link to
  patch.msgid.link/20260917015237.2462954-2. There is no Fixes:,
  Reported-by: or Cc: stable. The message names b00385b8d081 as the
  earlier fix of the same kind.
- **1.3** Record: [ITIMER_VIRTUAL, timer_create(CLOCK_THREAD_CPUTIME_ID)
  and timer_create(CLOCK_PROCESS_CPUTIME_ID) are timed with
  CLOCK_REALTIME] [with 4 busy loops on 2 CPUs, tests 2, 5 and 6 report
  "not ok"] [no kernel version given] [root cause: a CPU-time timer
  fires after DELAY seconds of *CPU* time, but the test expects DELAY
  seconds of wall time]
- **1.4** Record: this is an open test-correctness fix, nothing hidden.

## Phase 2: Diff analysis
- **2.1** Record: one file,
  `tools/testing/selftests/timers/posix_timers.c`, +3/-2. It changes
  `check_itimer()` and `check_timer_create()`. Surgical, single file.
- **2.2** Record:
  - Hunk 1: ITIMER_VIRTUAL used to measure with CLOCK_REALTIME. It now
    uses CLOCK_THREAD_CPUTIME_ID, the same clock b00385b8d081 already
    gave ITIMER_PROF.
  - Hunk 2: `check_timer_create(which)` used to measure with
    CLOCK_REALTIME. It now measures with `which`, the clock the timer
    was armed on.
- **2.3** Record: [test logic fix] [the reference clock did not match
  the clock the timer counts, so CPU contention showed up as timer
  error]
  - `timer_create` is only called with CLOCK_THREAD_CPUTIME_ID and
    CLOCK_PROCESS_CPUTIME_ID (lines 696 and 707). Each case now measures
    on exactly the clock its timer runs on.
  - ITIMER_VIRTUAL runs `user_loop()` (`while (!done);`), so the system
    time that CLOCK_THREAD_CPUTIME_ID adds is tiny compared with the 0.5
    s tolerance.
  - The ITIMER tests run before any helper thread is created, so thread
    CPU time equals process CPU time there.
- **2.4** Record: obviously correct and minimal. The only risk is to the
  test itself; kernel code is not touched.

## Phase 3: Git history
- **3.1** Record: the CLOCK_REALTIME lines here came from b00385b8d081,
  which first appeared in v7.2-rc1 via timers-core-2026-06-13. Before
  that the test used gettimeofday(), so the wall-clock measurement goes
  back to the original test. All of it is in this tree.
- **3.2** Record: no Fixes: tag. The message references b00385b8d081,
  which `git merge-base --is-ancestor` confirms is in HEAD.
- **3.3** Record: the history in this tree is 54200b87489b3
  (clock_name/clock-helpers, in v7.3) on top of f44ce7fdbdd00 and
  b00385b8d081c. The upstream blob index `a92d4b957747e` matches
  `HEAD:posix_timers.c` exactly. In linux-next the commit is
  b03638013add0.
- **3.4** Record: the author is not a regular in this subsystem. The
  patch was acked by maintainer John Stultz and applied by Thomas
  Gleixner.
- **3.5** Record: this is patch 2/2. Patch 1/2 (a252cb93e1568) only
  touches `raw_skew.c` and is independent. No other prerequisites; it
  applies standalone.

## Phase 4: Mailing list
- **4.1** Record:
  - `b4 dig -a` found only the tip-bot notifications. `lei` found the
    original thread: one revision, `[PATCH 2/2]`, posted 2026-09-17.
  - John Stultz replied "Looks reasonable to me. Acked-by". There were
    no objections and nobody suggested Cc: stable.
- **4.2** Record: the Cc list included Anna-Maria Behnsen, Frederic
  Weisbecker, tglx, Stephen Boyd, Shuah Khan, linux-kselftest and lkml,
  so the right maintainers saw it.
- **4.3** Record: there is no separate bug report. The commit message
  contains the reproduction itself. The test even prints its own
  warning: "False negative may happen on CPU execution based timers if
  other threads run on the CPU".
- **4.4** Record: the series is 2 patches and both are independent.
- **4.5** Record: the lore search for this subject timed out on noisy
  full-text hits. A search for the earlier ITIMER_PROF fix found no
  stable-list request. No stable discussion was found either way.

## Phase 5: Semantic analysis
- **5.1** Record: `check_itimer()`, `check_timer_create()`.
- **5.2** Record: both are called only from the test's `main()` (lines
  693–707). The fix has no effect outside the test.
- **5.3** Record: they call `clock_gettime`, `setitimer`,
  `timer_settime`, and the `user_loop`, `kernel_loop` and `idle_loop`
  helpers.
- **5.4** Record: the bug is only reached when someone runs the
  selftest. It shows up on CI or overcommitted VMs where the test does
  not have a CPU to itself.
- **5.5** Record: ITIMER_PROF already got this exact fix in
  b00385b8d081. This commit finishes the same treatment for the
  remaining CPU-time timers.

## Phase 6: This tree (v7.3.6)
- **6.1** Record: confirmed with `git describe` → v7.3.6. The flawed
  measurement code is present.
- **6.2** Record: identical blob and `git apply --check` succeeds, so it
  applies cleanly.
- **6.3** Record: b03638013add0 is not in HEAD, and no other fix for
  these three tests is present.

## Phase 7: Subsystem
- **7.1** Record: [kselftest timers] [PERIPHERAL for runtime, but this
  test runs in stable CI (LKFT, KernelCI)]
- **7.2** Record: the test is actively maintained, with 4 changes in the
  last 2 cycles. This tree already carries 86 selftest commits since
  v7.3, so stable takes selftest fixes routinely.

## Phase 8: Impact and risk
- **8.1** Record: affects anyone running timers selftests on stable: CI
  systems and distribution QA.
- **8.2** Record: triggers whenever the test shares a CPU, which is
  common on loaded CI hosts and small VMs.
- **8.3** Record: false "not ok" results that hide real regressions and
  waste triage time. Severity LOW-MEDIUM for test infrastructure, no
  runtime impact.
- **8.4** Record: [benefit: moderate, a reliable test result] [risk:
  essentially zero, 4 test-only lines] [the balance clearly favours
  backporting]

## Phase 9: Synthesis
**9.1 Evidence**
- *For:* fixes a reproducible false failure in 3 subtests; tiny;
  maintainer-acked; finishes a fix already in this tree; applies
  cleanly; zero runtime risk.
- *Against:* only affects test results, not the kernel.
- *Unresolved:* whether stable reviewers explicitly asked for
  b00385b8d081 is unknown.

**9.2 Stable rules checklist**
1. Obviously correct and tested: PASS. The author ran 19/19 busy and
   idle, and John Stultz acked it.
2. Fixes a real bug: PASS. The selftest reports false failures.
3. Important issue: FAIL for kernel severity, but selftest fixes are an
   accepted stable category.
4. Small and contained: PASS, 3 lines in, 2 out.
5. No new features or APIs: PASS.
6. Applies to this tree: PASS, the blob is identical.

**9.3 Exception category:** test-only fix. Stable routinely takes
kselftest fixes and has no rule against them.

**9.4 Decision:** this makes the stable tree's own timers test reliable
on contended CI machines, at no cost to the kernel.

## Verification
- [Phase 1] Read the commit body and tags with `git show b03638013add0`.
- [Phase 2] Read `posix_timers.c:48-170` and `685-712` in HEAD.
  Confirmed that `user_loop` is pure userspace, that
  `check_timer_create` is only called with the two CPU-time clocks, and
  that the ITIMER tests run before any threads are created.
- [Phase 3] `git describe HEAD` gave v7.3.6. b00385b8d081 is in HEAD
  (since timers-core-2026-06-13, v7.2). b03638013add0 is not in HEAD.
  The HEAD blob is `a92d4b957747e`, matching the patch index. `git apply
  --check` was clean. Patch 1/2, a252cb93e1568, only touches
  `raw_skew.c`.
- [Phase 4] `b4 dig -a` found the tip-bot thread. `lei` got the
  6-message original thread, which contains John Stultz's ack and no
  objections. The lore stable search for the candidate's subject timed
  out with noisy results, so whether stable already discussed this
  commit is UNVERIFIED. Searching b00385b8d081 found no stable request.
- [Phase 6] `git log v7.3..HEAD -- tools/testing/selftests/` shows 86
  selftest backports already in this tree.
- UNVERIFIED: I did not run the test myself. The 19/19 result is the
  author's claim.

**YES**

 tools/testing/selftests/timers/posix_timers.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/timers/posix_timers.c b/tools/testing/selftests/timers/posix_timers.c
index a92d4b957747e..52b7289e1450c 100644
--- a/tools/testing/selftests/timers/posix_timers.c
+++ b/tools/testing/selftests/timers/posix_timers.c
@@ -113,9 +113,10 @@ static void check_itimer(int which, const char *name)
 
 	done = 0;
 
-	if (which == ITIMER_VIRTUAL)
+	if (which == ITIMER_VIRTUAL) {
+		clock_id = CLOCK_THREAD_CPUTIME_ID;
 		signal(SIGVTALRM, sig_handler);
-	else if (which == ITIMER_PROF) {
+	} else if (which == ITIMER_PROF) {
 		clock_id = CLOCK_THREAD_CPUTIME_ID;
 		signal(SIGPROF, sig_handler);
 	}
@@ -148,7 +149,7 @@ static void check_timer_create(int which)
 	struct itimerspec val = {
 		.it_value.tv_sec = DELAY,
 	};
-	int clock_id = CLOCK_REALTIME;
+	int clock_id = which;
 	timer_t id;
 
 	done = 0;
-- 
2.53.0

