Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875019;
	b=Pr2jnjRBvygKncafn0j2vP2Xz6DvPC/BBba09H4ppQXZ80vul7BD+q/OvK23joI9Jfd0
	 uLdf3xuTIKiB4nwSAmmm3m+yIPZE08mF2Z9NO/KSVF9F6jFnZwFCBeqBewSmW79bhe6BS
	 ELYj5r75Si820TsRMIkH8OrwVvJSi+vssRVLbgtDi17FvrpBRnkXHf1MZ+f2H4plmLnKl
	 YiRlHn/cfDlj9Vf83Kpb2Y2aNslye7INRoTdqPruPHZaix6U2+640K0NxiXYVkAxU7sgW
	 4fJjpuo7gPtv1mTptCm5fxVV8MB/1010JKvGJ3t+SvuIluzLYEUsY8UZeZfC2ZN1r1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=eJ1Y2byClWdTe3eX+3DxVv2ujLmpYPoLc9Og0hmigzI=;
	b=PC0pklx9exJXTXJTFyl+YUhGLklR8GS30FUpcVpYlTDsNNg6F+KPDThKF1GHmjBfcK8/
	 FfTi02ZgoA4GFok6VPhRvnOj4GPn6XlPYajHm+dEAxOSkidSeAcBJ+HpVBLcX2O3QmgNC
	 BQxdkg7w3Y5re1KhkxlTJiENTUyDKqFKhwSkAsZUsfAUqmmU3mLfIy8Fs+C7Hl0xQEJhA
	 6pcW8S7cUDX1SKp5xkJiPLXsdiBgfSsORiWzKTO23MkaUm1j7BZDCKcRnEDyMBHqpEoU7
	 R91mfzRyA0yhv21ELc5AR7T86r2+EHZ722j1Yq/iD3mB4W5UcgE6HHU6jJ/2gfWsxoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVA+wY+G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF5C060C7BAC;
	Mon, 21 Dec 2026 17:43:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gVA+wY+G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD37E1F000DC;
	Mon, 21 Dec 2026 17:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875018;
	bh=eJ1Y2byClWdTe3eX+3DxVv2ujLmpYPoLc9Og0hmigzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gVA+wY+GPTBOBDZnH3YZDOGRsfip3JQO1muNl0XszAz5Se+gXpBk+xzEMQ71IZ5Sv
	 G+b4N/0obzKe49NUEHvubTvqZV1kg4k55hf17khskC8es6ONqH6FcXR2GHgvj9W8Jk
	 9FrGOtLXlbj/iAsfOzeuTtJQIdRGEXjzXskNzcJxCNQSlwJvFZmtS+EdugvoVMBfF7
	 8RVt+Sy6qq0SfdmAazD6UYNFCZm8ieqvXizEQLxOTYpT3D6iudYo6BX4hNmTot3qCI
	 yjpOESQfsSynJ6K9VPZzI+udi5N2Z8ZTTuUTVWS7mOqsk2VigTUcjohkEvfjBTt/x/
	 GtEsAz0ncNkYw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Wake Liu <wakel@google.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	a.zummo@towertech.it,
	shuah@kernel.org,
	linux-rtc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: rtc: fix flaky date_read_loop test
Date: Mon, 21 Dec 2026 12:05:10 -0500
Message-ID: <20261221171316.1184659-995-sashal@kernel.org>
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

From: Wake Liu <wakel@google.com>

[ Upstream commit 82e7babfb39fc5a4f58f2fe725876363810f35bb ]

The test case rtc.date_read_loop in rtctest.c fails intermittently because
it checks that the RTC time does not advance by more than 1 second per loop
iteration. However, the loop sleeps for 11ms via nanosleep(), and if the
test thread is descheduled by the OS scheduler (e.g., under heavy system
load in a VM), more than 1 second can elapse between consecutive RTC reads.
This causes the next RTC time read to be 2 or more seconds ahead of the
previous read, triggering a test assertion failure.

To make the test more resilient against OS scheduling delays, measure the
real elapsed time between iterations using a monotonic clock
(clock_gettime(CLOCK_MONOTONIC)), and compute the actual number of seconds
elapsed (delta_s) between consecutive RTC reads. Then dynamically adjust
the assertion to:
ASSERT_GE(prev_rtc_read + delta_s + 1, rtc_read);

Signed-off-by: Wake Liu <wakel@google.com>
Link: https://patch.msgid.link/20260929152212.2092062-1-wakel@google.com
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should this be backported to 7.3.y? `selftests: rtc: fix flaky
date_read_loop test` (upstream 82e7babfb39fc)

**Recommendation: yes.** The patch only changes a selftest, so it can't
cause a kernel regression. It stops false failures that Android VTS sees
in up to 15–18% of runs, the RTC maintainer acked it, and it applies
cleanly to this tree.

The local tree is **v7.3.6**. Upstream commit 82e7babfb39fc is in
`origin/master` and next-20261020 but not in this tree.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `selftests: rtc:`, verb "fix". It fixes a
  test that fails intermittently on a false 1-second bound.
- **1.2 Tags.**
  - Author SoB: Wake Liu (Google).
  - Maintainer SoB: Alexandre Belloni (RTC maintainer), with `Link:` to
    `20260929152212.2092062-1-wakel@google.com`.
  - There are no Fixes:, Reported-by: or Cc: stable tags.
  - The posted RESEND carried `Acked-by: Alexandre Belloni`. The applied
    commit doesn't show it, because Alexandre applied it himself and
    only his SoB was added.
- **1.3 Body.** `date_read_loop` asserts that the RTC moves forward by
  at most 1 s per iteration. If the thread is descheduled for more than
  1 s (for example a loaded VM), the RTC legitimately moves 2 s or more
  and the assertion fails. The fix measures the real elapsed time with
  CLOCK_MONOTONIC and allows `delta_s + 1`.
  - Record: the symptom is a spurious kselftest failure. No kernel bug
    is involved.
- **1.4 Hidden fix?** No. It is an explicit test-correctness fix.

## Phase 2: Diff

- **2.1 Inventory.** One file, `tools/testing/selftests/rtc/rtctest.c`,
  +9/−2, all inside `TEST_F_TIMEOUT(rtc, date_read_loop, …)`. Surgical.
- **2.2 Flow change.** A monotonic timestamp is taken after each
  `RTC_RD_TIME`. `delta_s` is the difference in whole seconds between
  consecutive timestamps. The upper-bound assertion goes from `prev + 1`
  to `prev + delta_s + 1`.
- **2.3 Bug class.** A logic error in the test: the assertion assumes
  the loop never stalls for more than 1 s.
- **2.4 Fix quality.**
  - CLOCK_MONOTONIC never goes backwards, so `delta_s >= 0`. The new
    bound is therefore always at least as loose as the old one. It
    cannot create a failure the old test didn't have.
  - Sashiko raised two points during review:
    - **Suspend:** CLOCK_MONOTONIC does not count time spent suspended.
    - **Preemption window:** the thread can be preempted between the
      ioctl and `clock_gettime`.
  - Neither makes things worse than before. A suspend or preemption that
    leaves a more-than-1 s gap failed the old test too. These cases are
    only partly fixed.
  - Record: obviously correct and only loosens the check. No kernel-side
    risk.

## Phase 3: Git history

- **3.1 Blame.** Every line in the loop comes from 2aaa36e95ea58
  ("selftests/rtc: continuously read RTC in a loop for 30s"). That
  commit landed in the 2022-05 kselftest pull (v5.19 cycle) and is in
  this tree.
- **3.2 Fixes: target.** There is no Fixes: tag. The buggy assertion
  comes from 2aaa36e95ea58, which is present here.
- **3.3 File history.** The later local changes (0cd73ab4df45e,
  2a027d6bb6600, 1ad999870a86d, e6fbd1759c9ec) don't touch this test.
  Upstream after this commit there are three rtctest changes
  (ec55c6e9c5cfb, 7980352c78f5a, bd55831c0bfc0), all about skip
  handling. They aren't follow-ups to this fix, and it doesn't need
  them. Standalone.
- **3.4 Author.** Wake Liu is a regular kselftest contributor (futex
  harness migration, timers, mm and net selftest fixes), apparently
  doing Android VTS hygiene.
- **3.5 Dependencies.** None. `<time.h>` is already included, and
  `clock_gettime` is in libc.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` found v1 on 2026-04-30
  (`20260430120313.4078185-1-wakel@google.com`). It was pinged on 06-15,
  08-13 and 08-28, and resent on 09-29. The code never changed between
  postings.
  - Alexandre Belloni acked it on 2026-06-15 and applied it on
    2026-10-19 (`b4-ty`).
  - There were no NAKs. The only critique was Sashiko's two "Medium"
    notes. Nobody acted on them, and as shown in 2.4 they aren't
    regressions.
- **4.2 Reviewers.** The RTC maintainer (Alexandre) and the kselftest
  maintainer (Shuah) were addressed. The maintainer acked and applied
  it.
- **4.3 Bug report.** The RESEND cover note says: "We are still seeing
  this test fail intermittently in Android VTS (about 15-18% of runs on
  some devices)."
- **4.4 Series.** Single patch.
- **4.5 Stable list.** A lei search of lore/stable for `date_read_loop`
  returned 0 matches. No prior stable discussion.

## Phase 5: Code semantics

- **5.1 Functions changed.** Only the `date_read_loop` test body.
- **5.2 Callers.** Only the kselftest harness runs it. No kernel code is
  involved.
- **5.3 Callees.** `ioctl(RTC_RD_TIME)`, `clock_gettime`,
  `nanosleep_with_retries`.
- **5.4 Reachability.** It runs whenever someone runs `rtctest`: CI,
  Android VTS, LKFT and KernelCI-style kselftest runs against stable
  kernels.
- **5.5 Similar patterns.** There is no other CLOCK_MONOTONIC or
  `clock_gettime` use in `selftests/rtc`. No sibling instances.

## Phase 6: This tree

- **6.1 Code present?** Yes. Lines 114–153 of `rtctest.c` match the
  patch's pre-image exactly.
- **6.2 Apply.** `git apply --check` of the upstream patch succeeds
  cleanly.
- **6.3 Related fixes.** None present.

## Phase 7: Subsystem

- **7.1** kselftest for RTC. Peripheral, and test-only.
- **7.2** Low churn. The file is mature.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Anyone running rtc kselftests on 7.3.y,
  including Android VTS and LKFT-type CI.
- **8.2 Trigger.** A scheduling stall of more than 1 s during a 30 s
  loop. That is common on loaded VMs and devices (15–18% of runs on some
  devices).
- **8.3 Severity.** Low for the kernel itself, since no runtime
  behaviour changes. Medium for testing, because false failures hide
  real regressions and waste triage time.
- **8.4 Risk/benefit.** Kernel risk is zero (userspace test only). Test
  risk is negligible: the bound only loosens, by at most `delta_s`. The
  benefit is real CI noise reduction.

## Phase 9: Synthesis

**For:**
- Fixes a false failure that is documented and widespread.
- Acked and applied by the maintainer.
- 11 lines, applies cleanly, and the code exists here unchanged since
  2022.
- No kernel risk.
- Stable trees routinely take selftest fixes like this, since kselftests
  are run against stable.

**Against:**
- It doesn't fix a kernel bug.
- It only partly fixes the flakiness (the suspend and preemption-window
  cases remain), but it is never worse than the current code.

**Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS: the assertion can only
loosen; it runs in Android VTS |
| 2 | Fixes a real bug | PASS: a real test bug causing false failures |
| 3 | Important issue | FAIL in the strict sense (no crash or
corruption); test-infrastructure category |
| 4 | Small and contained | PASS: +9/−2 in one test function |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS: clean apply verified |

**Exception category:** effectively a test fix, comparable to a build or
doc fix, with zero runtime risk.

## Verification

- [Phase 1] Read the commit message and tags. Found the author SoB, the
  maintainer SoB and `Link:`. No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Diff: +9/−2 in one test function. I checked that `delta_s >=
  0` makes the new assertion no stricter than the old one.
- [Phase 3] `git blame`: the loop lines come from 2aaa36e95ea58. `git
  describe --contains` places it in the 2022-05 kselftest pull, and it
  is in this tree.
- [Phase 3] `git log 82e7babfb39fc..origin/master --
  tools/testing/selftests/rtc/`: three later skip-handling commits, none
  of them a follow-up.
- [Phase 3] `git merge-base --is-ancestor 82e7babfb39fc HEAD`: not in
  the tree. It is in `origin/master` (next-20261020).
- [Phase 4] `b4 dig -c 82e7babfb39fc` and a lei fetch of all 8 thread
  messages: v1 on 04-30, pings, the Alexandre ack on 06-15, the RESEND
  on 09-29, Sashiko's two notes, and "Applied" on 10-19. The Android VTS
  failure rate (15–18%) comes from the author's RESEND note.
- [Phase 4] lei search of lore/stable for `date_read_loop`: 0 matches.
- [Phase 5] `git grep` for `clock_gettime`/`CLOCK_MONOTONIC` in
  `selftests/rtc`: none in this tree.
- [Phase 6] `git describe HEAD` gives v7.3.6. The local code matches the
  pre-image, `git apply --check` succeeds, and `<time.h>` is already
  included.
- UNVERIFIED: I did not build or run the modified test on this tree.

**YES**

 tools/testing/selftests/rtc/rtctest.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/rtc/rtctest.c b/tools/testing/selftests/rtc/rtctest.c
index edc97bbd6a1a7..3588dacf41ffd 100644
--- a/tools/testing/selftests/rtc/rtctest.c
+++ b/tools/testing/selftests/rtc/rtctest.c
@@ -116,6 +116,7 @@ TEST_F_TIMEOUT(rtc, date_read_loop, READ_LOOP_DURATION_SEC + 2) {
 	long iter_count = 0;
 	struct rtc_time rtc_tm;
 	time_t start_rtc_read, prev_rtc_read;
+	struct timespec prev_mono, cur_mono;
 
 	if (self->fd == -1 && errno == ENOENT)
 		SKIP(return, "Skipping test since %s does not exist", rtc_file);
@@ -126,25 +127,31 @@ TEST_F_TIMEOUT(rtc, date_read_loop, READ_LOOP_DURATION_SEC + 2) {
 
 	rc = ioctl(self->fd, RTC_RD_TIME, &rtc_tm);
 	ASSERT_NE(-1, rc);
+	clock_gettime(CLOCK_MONOTONIC, &prev_mono);
 	start_rtc_read = rtc_time_to_timestamp(&rtc_tm);
 	prev_rtc_read = start_rtc_read;
 
 	do  {
 		time_t rtc_read;
+		time_t delta_s = 0;
 
 		rc = ioctl(self->fd, RTC_RD_TIME, &rtc_tm);
 		ASSERT_NE(-1, rc);
+		clock_gettime(CLOCK_MONOTONIC, &cur_mono);
 
 		rtc_read = rtc_time_to_timestamp(&rtc_tm);
+		delta_s = cur_mono.tv_sec - prev_mono.tv_sec;
+
 		/* Time should not go backwards */
 		ASSERT_LE(prev_rtc_read, rtc_read);
-		/* Time should not increase more then 1s at a time */
-		ASSERT_GE(prev_rtc_read + 1, rtc_read);
+		/* Time should not increase more then elapsed time + 1s */
+		ASSERT_GE(prev_rtc_read + delta_s + 1, rtc_read);
 
 		/* Sleep 11ms to avoid killing / overheating the RTC */
 		nanosleep_with_retries(READ_LOOP_SLEEP_MS * 1000000);
 
 		prev_rtc_read = rtc_read;
+		prev_mono = cur_mono;
 		iter_count++;
 	} while (prev_rtc_read <= start_rtc_read + READ_LOOP_DURATION_SEC);
 
-- 
2.53.0

