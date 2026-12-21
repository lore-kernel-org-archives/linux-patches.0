Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875407;
	b=fkqkyUmmz0i4UV9Z8OjsuNTlm0ovMcASt/DO9KTBH/g3/lyjFGXeDahjmGPgniXjIO0f
	 wPlEPwXzx7iB/WAxolV66clcHDOZAj5+Ih5os2ABDxeTw+tcI8uziyyEYooGEwECkJfbt
	 vIiUQPmLzEblRbAlOzLRAtL8SKywkMyjBU1/OYWbDN4lcK8wCObzbTzurFCw55RPWA7fp
	 eFvS8ZMFup3o4JJH8BnHAzzaUjUJr/IF27S/KafQ2/ySrRwpiVvFQL/Y49jB/Y0Tm3cgn
	 Ob7Wbk+yUPWs/jxLCtQQLALjLgi5XZ7Xn3OaVODijqgJyLoLR5mKFjawv2/8RRJQ+EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875407;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=nRsWKg8egdvKiSbaQ9lev5kLkpioSg8/9iU2a6rPAho=;
	b=M6R2nuTwYhAWnctOW4rFZjv9aHqvFbqs6AYa78P8gQZNx8nb3q1HB9Js31e3JJ8Rutdu
	 gC3Q1Mf+AWJfPH1339RKdw6lAX3CiCQFx8S0XE5F1KfmI2Gd6oGmwGWEH2hsAWB4PhsAc
	 pT2oCGEjfA7pbxVifpCHi2UjPAlOn6OEel4YLN2QtknOVsl5siT/Y1lq4j5GwQaIo8SUG
	 4GLpSPh/sMK/XdGMobxJ8Styt8dzFqfnX4BRZoO9mf4/OLdGlKyzG46yZjIETmLRuTab/
	 NHEMIQgX4k2goZNpkMN0WTOXyl4/UOigzISs5j+U8IffLUCMS84Y+RNUixBAt+ji6eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjctI1r7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27AB5606BA6F;
	Mon, 21 Dec 2026 17:50:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IjctI1r7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC3721F000D9;
	Mon, 21 Dec 2026 17:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875407;
	bh=nRsWKg8egdvKiSbaQ9lev5kLkpioSg8/9iU2a6rPAho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IjctI1r7eVmj74NrVLH0DMNSVjDG6B3gMOfbV+KLeIBGDg4W2raXk+PPs6qD6v4Rr
	 njMoQ380q0bQSCSARCSYBtwgjFGBMtwhwknZO76QZA17Tv6Pmw93VlLTF6lXB24yNr
	 fv6/ypps9zN9e+Ga0hump9iDlfmCggT7rbtNIwvJNRfVLEtEx/EeMDVkH42m+nBA2D
	 XfQSchYxHFLp3cCMEPzOrn5K/s9UPsmQmcDlq1eqIo1TeLLoaenmUazIktQvc/NlS/
	 IdTqZxzDOB2Z8bKt9ahyrKDKdejw/MRd+NA9k6C4sqmAIDlvirMl5hziPgP/QOSG0R
	 LSjTwSkTY14EA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hung-Jui Lin <alex.lin.programmer@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jstultz@google.com,
	tglx@linutronix.de,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: timers: Add a test for disarmed SIGEV_NONE timers
Date: Mon, 21 Dec 2026 12:08:38 -0500
Message-ID: <20261221171316.1184659-1203-sashal@kernel.org>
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

From: Hung-Jui Lin <alex.lin.programmer@gmail.com>

[ Upstream commit 45aeb7b3039355cfaf01ee1f7e104a55a8d61d0b ]

timer_gettime() must report a zero it_value for a disarmed timer. For
SIGEV_NONE timers, common_timer_get() reported the remaining time of the
previous arming instead.

Add check_sigev_none_disarm(). It arms a SIGEV_NONE oneshot timer, checks
that a remaining time is reported, disarms the timer and checks that
it_value is zero. Run it for CLOCK_MONOTONIC and CLOCK_PROCESS_CPUTIME_ID,
as CPU timers use a separate implementation.

Without the preceding fix, the CLOCK_MONOTONIC case fails.

Signed-off-by: Hung-Jui Lin <alex.lin.programmer@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Link: https://patch.msgid.link/20261023151411.28685-2-alex.lin.programmer@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "selftests: timers: Add a test for disarmed SIGEV_NONE timers"
go into 7.3.y?

Yes. This is a test-only patch. It is the regression test for a kernel
fix that 7.3.y already carries. It applies cleanly here, builds without
warnings, and all 21 tests pass on a 7.3.4 host kernel that has the fix.

## Phase 1: Commit message
- **1.1** Subsystem is `selftests: timers`; the verb is "Add". The
  intent is a regression test for `timer_gettime()` returning a non-zero
  `it_value` on a disarmed SIGEV_NONE timer.
- **1.2** Tags are the author's SoB (Hung-Jui Lin), Thomas Gleixner's
  SoB as the timers maintainer, and a Link to
  `20261023151411.28685-2-...`. There is no Reported-by, Tested-by,
  Reviewed-by or Cc: stable.
- **1.3** The message says `timer_gettime()` must report zero for a
  disarmed timer, but `common_timer_get()` reported the remaining time
  of the previous arming. The test arms and then disarms a oneshot
  SIGEV_NONE timer and checks for zero. It runs on CLOCK_MONOTONIC and
  on CLOCK_PROCESS_CPUTIME_ID (the separate CPU-timer code). "Without
  the preceding fix, the CLOCK_MONOTONIC case fails."
- **1.4** This is not a hidden fix. It is the test half of a two-patch
  series whose patch 1 is the kernel fix.

## Phase 2: Diff
- **2.1** One file, `tools/testing/selftests/timers/posix_timers.c`,
  with 42 lines added and 1 removed. It adds
  `check_sigev_none_disarm()`, calls it twice from `main()`, and changes
  `ksft_set_plan(19)` to `ksft_set_plan(21)`.
- **2.2** The new test calls `timer_create(SIGEV_NONE)`, arms the timer
  for 100s, records whether a remaining time is reported, disarms it
  with an all-zero itimerspec, and checks that `it_value` is 0. The plan
  count matches the two new results.
- **2.3** It fixes no kernel bug. It covers the bug fixed by "posix-
  timers: Report zero remaining time for disarmed SIGEV_NONE timers".
- **2.4** Kernel runtime risk is zero because only a userspace test
  changes. The new calls sit inside the existing `run_sig_ign_tests`
  (kernel ≥ 6.13) branch.

## Phase 3: Git history
- **3.1** In this tree the test file is identical to the upstream
  parent: blob `a92d4b957747e` matches the patch's `index
  a92d4b957747e..` line.
- **3.2** There is no Fixes: tag. The companion fix's Fixes: target is
  becf8b5d00f4 ("[PATCH] hrtimer: convert posix timers completely"),
  which is very old code. That fix was tagged Cc: stable and is in this
  tree as fbfee2e29499d. It was first released in v7.3.4 (`git describe
  --contains` gives v7.3.4~151).
- **3.3** Upstream, b03638013add0 ("Measure the CPU timers on the clock
  they count") also touches this file but is not in this tree. Both
  commits start from the same parent blob, so neither depends on the
  other. The upstream file history is 54200b87489b3 (in tree), then
  b03638013add0, then 45aeb7b303935 (this commit).
- **3.4** The author also wrote the kernel fix. Thomas Gleixner
  committed both through tip `timers/urgent`.
- **3.5** The only dependency is the kernel fix, which is already in
  this tree, so the patch stands alone.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` finds a single v1 series: [PATCH 1/2] is the
  kernel fix and [PATCH 2/2] is this test, both posted 2026-10-23. tip-
  bot2 picked both into `timers/urgent` on 2026-10-25. There was no v2.
- **4.2** Patch 1/2 was Cc'd to stable@vger.kernel.org. Patch 2/2 was
  not tagged for stable.
- **4.3** There is no bug report link; the bug was found by the author.
- **4.4** The test exists only to verify patch 1/2.
- **4.5** The thread has no NAKs or objections; the only replies are the
  tip-bot notices.

## Phase 5: Code
- **5.1–5.4** The only function added is `check_sigev_none_disarm()`,
  called from the test's `main()`. Nothing in the kernel changes, so
  there is no kernel call chain to trace. The test exercises the
  `timer_settime`/`timer_gettime` syscalls →
  `common_timer_set()`/`common_timer_get()`, plus the posix-cpu-timers
  path.
- **5.5** The test is modelled on the existing `check_sigev_none()` in
  the same file.

## Phase 6: This tree (v7.3.6)
- **6.1** The kernel fix is present: `sig_none || timr->it_status !=
  POSIX_TIMER_ARMED` appears in the local `kernel/time/posix-timers.c`.
  The test file exists with the same `check_sigev_none()` context.
- **6.2** `git apply --check` succeeds cleanly.
- **6.3** The test is not in this tree. The only other change to timers
  selftests since v7.3 is 02ea3f7341502 (clocksource-switch), which is
  unrelated.

## Phase 7: Subsystem
- **7.1** Selftests for the core POSIX timers code, which is a
  peripheral area as far as runtime risk goes.
- **7.2** The posix_timers selftest is actively maintained and gets
  regular updates.

## Phase 8: Impact and risk
- **8.1** This affects people who run kselftests against 7.3.y kernels:
  CI systems, distros and KernelCI.
- **8.2–8.3** There is no kernel failure mode. The benefit is that 7.3.y
  gets a regression test for a fix it already ships, and the test file
  stays in sync with upstream.
- **8.4** The benefit is modest and the risk is essentially zero. The
  test is guarded by the existing ≥ 6.13 kernel version check, and the
  plan count is updated consistently.

## Phase 9: Synthesis
- **For:**
  - It is the companion test of a Cc: stable fix that is already in
    7.3.y.
  - It applies cleanly against an identical blob.
  - It compiles without warnings.
  - It passes 21/21 on a kernel that has the fix.
  - It touches userspace test code only.
  - It was committed by the subsystem maintainer.
- **Against:** It is not a kernel bug fix in itself.
- **Stable rules check:**
  1. Correct and tested: PASS (built and run here).
  2. Real bug: PASS, as the regression test for a real POSIX-compliance
     bug that is fixed in this tree.
  3. Importance: MEDIUM for the underlying bug; the test itself has no
     runtime impact.
  4. Small: PASS (42 lines, one file).
  5. No new features or APIs: PASS.
  6. Applies here: PASS.
- **Exception category:** Not formally listed. Selftests that accompany
  a backported fix are routinely taken into stable.

## Verification
- [Phase 1] `git show 45aeb7b303935`: tags as listed; no Cc: stable on
  the test.
- [Phase 3] `git describe HEAD` gives v7.3.6, and the Makefile says
  7.3.6.
- [Phase 3] `git rev-parse
  HEAD:tools/testing/selftests/timers/posix_timers.c` gives
  `a92d4b957747e…`, the same as the patch's preimage.
- [Phase 3] `git show fbfee2e29499d`: the companion fix is in this tree
  (upstream 141a27750ec3, Cc: stable, Fixes: becf8b5d00f4). `git merge-
  base --is-ancestor` puts it in v7.3.4, v7.3.5 and v7.3.6.
- [Phase 3] `git merge-base --is-ancestor b03638013add0 HEAD`: not in
  the tree. Its diff shows the same preimage blob, so this commit does
  not depend on it.
- [Phase 4] `b4 dig -a`: two-patch v1 series, both patches picked into
  tip `timers/urgent`.
- [Phase 4] `lei q` on the thread: four messages (two patches, two tip-
  bot notices). Only the fix patch had stable on Cc, and there were no
  review replies or objections.
- [Phase 6] `git apply --check` of the format-patch against HEAD: clean.
- [Phase 6] `grep` of local `kernel/time/posix-timers.c` confirms the
  fix's `sig_none ||` condition is present.
- [Phase 8] I compiled the patched test from a scratch copy with `gcc
  -O3 -Wall` and got no warnings. I ran it on the host kernel,
  7.3.4+deb14, which by version would carry the fix since it shipped in
  v7.3.4. The output was `1..21`, both `check_sigev_none_disarm` cases
  passed, and the total was pass:21 fail:0.
- UNVERIFIED: I did not run it on a kernel without the fix to see the
  CLOCK_MONOTONIC case fail, as the commit message says it does.

**YES**

 tools/testing/selftests/timers/posix_timers.c | 43 ++++++++++++++++++-
 1 file changed, 42 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/timers/posix_timers.c b/tools/testing/selftests/timers/posix_timers.c
index 52b7289e1450c..464609b8ccdd7 100644
--- a/tools/testing/selftests/timers/posix_timers.c
+++ b/tools/testing/selftests/timers/posix_timers.c
@@ -496,6 +496,45 @@ static void check_sigev_none(int which)
 			 "check_sigev_none %s\n", name);
 }
 
+static void check_sigev_none_disarm(int which)
+{
+	const char *name = clock_name(which);
+	struct itimerspec its;
+	struct sigevent sev;
+	timer_t timerid;
+	bool armed;
+
+	memset(&sev, 0, sizeof(sev));
+	sev.sigev_notify = SIGEV_NONE;
+
+	if (timer_create(which, &sev, &timerid))
+		fatal_error(name, "timer_create()");
+
+	/* Start a oneshot timer which does not expire during the test */
+	memset(&its, 0, sizeof(its));
+	its.it_value.tv_sec = 100;
+	if (timer_settime(timerid, 0, &its, NULL))
+		fatal_error(name, "timer_settime()");
+
+	if (timer_gettime(timerid, &its))
+		fatal_error(name, "timer_gettime()");
+	armed = its.it_value.tv_sec || its.it_value.tv_nsec;
+
+	/* Disarm it. The remaining time must be reported as 0 */
+	memset(&its, 0, sizeof(its));
+	if (timer_settime(timerid, 0, &its, NULL))
+		fatal_error(name, "timer_settime()");
+
+	if (timer_gettime(timerid, &its))
+		fatal_error(name, "timer_gettime()");
+
+	if (timer_delete(timerid))
+		fatal_error(name, "timer_delete()");
+
+	ksft_test_result(armed && !its.it_value.tv_sec && !its.it_value.tv_nsec,
+			 "%s %s\n", __func__, name);
+}
+
 static void check_gettime(int which)
 {
 	const char *name = clock_name(which);
@@ -681,7 +720,7 @@ int main(int argc, char **argv)
 
 	ksft_print_header();
 	if (run_sig_ign_tests) {
-		ksft_set_plan(19);
+		ksft_set_plan(21);
 	} else {
 		ksft_set_plan(10);
 	}
@@ -715,6 +754,8 @@ int main(int argc, char **argv)
 		check_delete();
 		check_sigev_none(CLOCK_MONOTONIC);
 		check_sigev_none(CLOCK_PROCESS_CPUTIME_ID);
+		check_sigev_none_disarm(CLOCK_MONOTONIC);
+		check_sigev_none_disarm(CLOCK_PROCESS_CPUTIME_ID);
 		check_gettime(CLOCK_MONOTONIC);
 		check_gettime(CLOCK_PROCESS_CPUTIME_ID);
 		check_gettime(CLOCK_THREAD_CPUTIME_ID);
-- 
2.53.0

