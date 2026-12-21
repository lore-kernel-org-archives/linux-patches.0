Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873222;
	b=phVK5EsELaea7cv28zJBmAfV8WW2smsIGEt9X8ss8FzCe3gDZNBRt1uSbW7kIaJtVYov
	 VQGsgXV5PE4UilLZ4mUIMUNkxZ54GnHOeqYgljueXgFg0peAQN0ugtCXNI4BmUxtQy1g5
	 GvwJLIJQOcwPMWZOKOcF+bw5fxAsX0OM6wbjSlM3leufVCinqtNyDPblBmlKDwY7W5lfx
	 fjwdtkmxMbELWmv+nYeExilKx7JeBP2NTGAPyJj6wkH+PZsKUfK4nR6NMp3SKRZKSFMMR
	 gI/bGyBQ3gkqz+6Kbyl1r1KGK4NAp01/TIlpnTRY9x4+TNEWCDJAemhaafJwpXMQMQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=P8LBerhs3AzvaPtXT5A+4js32GNL9freqki25UJc6t0=;
	b=Iem0OoCxZm9Iv9oHaI+ndZPD7rZ1lXvsTkeOZyl1fJ8gktvdr6swbR/DGP1nNapQNpJw
	 mpzlyTkPBYYDnISb/BGOyOpROYlH832lkENd4XpeQZQZ+U3tKiuR7gZHw1PzPEJz83UtM
	 8GE4Pj0cgmbWlV9Q0gYi/iFV0uKDY6sTTP0OOGwWijRIupq5jKKkpLq5D05ncCbAzSezv
	 bjRu9QoDrNq9WwiTF/23Z49UUbnScSUJ/4gCT16nzc0zuWqK6QjYuBSMM1qDS6rV+IpqM
	 RfRZK+M77fRMROp1FSlZ/inp2Mga45/FR9l/ssldXXMEhHGs4JLgPgV+lIW2jZfUA7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="kdR/qdr6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F658606A68A;
	Mon, 21 Dec 2026 17:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdR/qdr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 749491F000DC;
	Mon, 21 Dec 2026 17:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873222;
	bh=P8LBerhs3AzvaPtXT5A+4js32GNL9freqki25UJc6t0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdR/qdr67cNfyrQdV2UIDekzmUnnLJO9LkHZJlKgEYbIUrw4+EccsOvqBBOSfAUOH
	 ezWxjjnZm9QMKCTvUFDKI+YzsNuseh3QYcMMF7b+sfVnme0C4lVu+V5ycTMHNK9Nz6
	 EMSbo6bSuBAEacULVkfLuYY5ntAwdjXglJ/ndYMdpK+bgFibhxhouFiBVZbadqN/hy
	 WILuotTrIoBnE0lVVBdwbYlm4HBMDV6dAY2vGCsf6AzTCRryKRmZKvMqGKqZ2jOyu4
	 EtJUcroV+/Me2vpWpd8X/e/3VOenDo6dtOigFvfIITXZljaUUpcmToeFQiV8WSenuA
	 WhaFfdkjqT+KA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: breakpoints: Skip step_after_suspend_test on systems without a wakeup capable RTC
Date: Mon, 21 Dec 2026 11:48:50 -0500
Message-ID: <20261221171316.1184659-15-sashal@kernel.org>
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

From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>

[ Upstream commit 368e5d4d12a802ee3708800319cd13904721286f ]

This test puts a system into suspend state and uses CLOCK_BOOTTIME_ALARM
to wake the system up. This alarm can only wake up systems that have a
wakeup capable RTC source. On systems without such an RTC (for example,
most RISC-V boards), this test puts the system into suspend and just
hangs, requiring power cycling.

clock_getres(CLOCK_BOOTTIME_ALARM) fails with EINVAL on such systems,
so add a check based on that to skip this test on systems without a
wakeup capable RTC source.

Link: https://lore.kernel.org/r/20261002-breakpoints_rtc-v1-1-a3b6542a0fdf@oss.tenstorrent.com
Signed-off-by: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Signed-off-by: Shuah Khan <skhan@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: selftests: breakpoints: Skip step_after_suspend_test on
systems without a wakeup capable RTC

The local tree is **v7.3.6**. Upstream this is commit `368e5d4d12a80`,
merged for 7.4 (`next-20261021~27^2`), and it is not in this tree.

### Phase 1: Commit message
- **1.1** Subsystem is `selftests: breakpoints:`. The verb is "Skip".
  The intent is to stop the test from hanging machines that have no
  wakeup-capable RTC.
- **1.2** Tags: a Link to the v1 posting, a Signed-off-by from the
  author (Anirudh Srinivasan, Tenstorrent) and one from Shuah Khan, the
  kselftest maintainer, who applied it. There are no Reported-by,
  Tested-by, Reviewed-by, Fixes: or Cc: stable tags.
- **1.3** The bug: the test arms a `CLOCK_BOOTTIME_ALARM` timerfd and
  then writes `mem` to `/sys/power/state`. If no RTC can wake the
  system, nothing ever resumes it. The machine stays suspended and needs
  a power cycle. The author names most RISC-V boards as affected.
- **1.4** This is an openly described fix for a test-induced hang, not a
  hidden fix.

Record: a selftest hang fix that is clearly labelled.

### Phase 2: Diff
- **2.1** One file, +11/-0. It adds `#include <time.h>`, a `struct
  timespec res`, and a `clock_getres()` check in `suspend()`. Surgical.
- **2.2** Before: `suspend()` always armed the alarm and suspended.
  After: if `clock_getres(CLOCK_BOOTTIME_ALARM)` fails, the test exits
  with `ksft_exit_skip`. This happens before any timer is created and
  before `ksft_set_plan()`, so the skip/plan ordering problem fixed
  earlier by `f000a39c27cc5` does not come back.
- **2.3** Category: logic fix, a missing precondition check. I verified
  the mechanism in this tree:
  - `alarm_clock_getres()` returns `-EINVAL` when
    `!alarmtimer_get_rtcdev()` (`kernel/time/alarmtimer.c:600-603`).
  - `timerfd_create()` checks only the clockid and `CAP_WAKE_ALARM`,
    never the RTC (`fs/timerfd.c:433-444`). So the old code's
    `timerfd_create` succeeded even with no RTC.
  - `alarmtimer_suspend()` returns 0 without programming anything when
    there is no rtcdev (`alarmtimer.c:232-235`). Suspend therefore
    proceeds with no wake source, which is the hang.
- **2.4** Obviously correct. When an RTC is present, `getres` returns 0
  and behaviour is unchanged. It touches only test code, so kernel
  regression risk is zero.

### Phase 3: Git history
- **3.1** `suspend()` dates from `bfd092b8c2728` (2016, v4.6 era). The
  success check comes from `07b7c2b4eca3f` (2025). The hang has existed
  as long as the test has.
- **3.2** No Fixes: tag. The underlying assumption goes back to the
  original 2016 test.
- **3.3** The file's index in the patch is `ca2aaab9e4caa`, the same
  blob as
  `HEAD:tools/testing/selftests/breakpoints/step_after_suspend_test.c`.
  The patch is standalone, not part of a series.
- **3.4** The author is an occasional contributor (a RISC-V platform
  vendor). The maintainer applied it.
- **3.5** No dependencies.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds only v1 (2026-10-02). The thread has one
  other message, the author's "Gentle ping" (2026-10-16). There is no
  other review, no NAK and no stable discussion.
- **4.2** It went to Shuah Khan, linux-kselftest and LKML. The
  maintainer applied it.
- **4.3** No external bug report. The symptom is described by the
  author, a platform vendor.
- **4.4** Single patch.
- **4.5** A `lei` search finds no stable-list discussion. There is
  precedent: two earlier fixes to this same test went to stable.
  `c66be905cda24` shipped in 6.1.113, 6.6.55, 6.10.14 and 6.11.3.
  `07b7c2b4eca3f` shipped in 6.12.42, 6.15.10 and 6.16.1.

### Phase 5: Code semantics
- **5.1-5.3** Only `suspend()` changes. It is called from `main()` only
  when `-n` is not given.
- **5.4** `step_after_suspend_test` is in `TEST_GEN_PROGS` for every
  architecture (breakpoints Makefile line 6). So a full kselftest run on
  a RISC-V board, or any other platform without a wakeup RTC, hits it.
- **5.5** No other kselftest has the same pattern that needs fixing
  here.

### Phase 6: Local tree
- **6.1** The buggy code is present in v7.3.6.
- **6.2** `git apply --check` of the upstream patch succeeds, and the
  pre-image blob is identical. Clean apply.
- **6.3** This tree has no other fix for the same hang.

### Phase 7: Subsystem
- **7.1** kselftest, test code only. It is peripheral to the kernel, but
  it matters to stable validation: CI labs run kselftests against stable
  RCs.
- **7.2** The file changes rarely, about once a year.

### Phase 8: Impact and risk
- **8.1** Affected: anyone running kselftests as root on hardware
  without a wakeup-capable RTC, which includes many RISC-V and some
  embedded boards.
- **8.2** Triggered deterministically on every run on such hardware. It
  needs root.
- **8.3** The test machine hangs in suspend until someone power-cycles
  it. For CI labs that means a lost board and a stalled test run.
  Severity is MEDIUM-HIGH for test infrastructure and none for
  production kernels.
- **8.4** Benefit is moderate. Stable-kernel CI on these boards stops
  hanging. Risk is close to zero: 11 lines, userspace test only, and
  unchanged behaviour where an RTC exists.

### Phase 9: Synthesis
**For:**
- It fixes a deterministic test-induced hang that needs a power cycle.
- The kernel mechanism is verified in this tree.
- It is tiny, test-only, and applies cleanly.
- The maintainer applied it.
- Earlier fixes to this exact test went to stable.

**Against:**
- No kernel runtime bug is fixed.
- No external reports or reviews beyond the maintainer applying it.

**Unresolved:** none that affect the decision.

**Stable rules:**
1. Obviously correct: PASS. The kernel `-EINVAL` path is verified.
2. Real bug: PASS. The test hangs the system.
3. Important: PASS for test infrastructure; it is a hang.
4. Small: PASS, +11 lines in one file.
5. No new features: PASS.
6. Applies to this tree: PASS, verified.

**Exception category:** a selftest fix. These are routinely taken, and
this file has precedent.

### Verification
- [Phase 1] Read the full commit (`368e5d4d12a80`). Tags are Link plus
  two Signed-off-by (author, Shuah Khan). No Reported-by or Tested-by.
- [Phase 2] `alarmtimer.c:600-603`: `alarm_clock_getres` returns
  `-EINVAL` without rtcdev. `timerfd.c:433-444`: no RTC check in
  `timerfd_create`. `alarmtimer.c:232-235`: suspend returns 0 and
  programs nothing without rtcdev. That is the hang mechanism.
- [Phase 3] `git blame`: `suspend()` comes from `bfd092b8c2728` (2016),
  with check lines from `07b7c2b4eca3f`/`c66be905cda24`. `git log` on
  the file shows no dependent changes.
- [Phase 3] `git merge-base --is-ancestor 368e5d4d12a80 HEAD`: not in
  this tree. `git describe --contains` gives `next-20261021~27^2`.
- [Phase 4] `b4 dig -a`: only v1 exists. `b4 dig -m`: the thread has 2
  messages (patch plus the author's ping). No review, NAK or stable
  discussion.
- [Phase 4] `lei q` on lore: no other discussion since 2026-10-01.
- [Phase 4] stable-queue releases: `c66be905cda24` and `07b7c2b4eca3f`
  (same test) shipped in 6.1/6.6/6.10/6.11 and 6.12/6.15/6.16 stable.
- [Phase 5] Breakpoints Makefile: `step_after_suspend_test` is built for
  every ARCH.
- [Phase 6] `git describe HEAD` gives v7.3.6. The `HEAD` blob
  `ca2aaab9e4caa` matches the patch's pre-image, and `git apply --check`
  succeeds.
- UNVERIFIED: how many specific RISC-V boards lack a wakeup RTC (taken
  from the author's statement; it does not drive the decision).

This small, verified-correct, test-only fix stops a selftest from
hanging machines without a wakeup-capable RTC. It applies cleanly to
v7.3.6 and matches earlier stable backports of fixes to this same test.

**YES**

 .../selftests/breakpoints/step_after_suspend_test.c   | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/breakpoints/step_after_suspend_test.c b/tools/testing/selftests/breakpoints/step_after_suspend_test.c
index ca2aaab9e4caa..727790259429a 100644
--- a/tools/testing/selftests/breakpoints/step_after_suspend_test.c
+++ b/tools/testing/selftests/breakpoints/step_after_suspend_test.c
@@ -18,6 +18,7 @@
 #include <sys/timerfd.h>
 #include <sys/types.h>
 #include <sys/wait.h>
+#include <time.h>
 
 #include "kselftest.h"
 
@@ -158,11 +159,21 @@ void suspend(void)
 	int err;
 	int count_before;
 	int count_after;
+	struct timespec res;
 	struct itimerspec spec = {};
 
 	if (getuid() != 0)
 		ksft_exit_skip("Please run the test as root - Exiting.\n");
 
+	/*
+	 * CLOCK_BOOTTIME_ALARM cannot wake up systems that don't have a
+	 * wakeup capable RTC from suspend. Check if we have a wakeup-capable
+	 * RTC to prevent this test from causing the system to hang after
+	 * it suspends.
+	 */
+	if (clock_getres(CLOCK_BOOTTIME_ALARM, &res) != 0)
+		ksft_exit_skip("No wakeup-capable RTC for CLOCK_BOOTTIME_ALARM\n");
+
 	timerfd = timerfd_create(CLOCK_BOOTTIME_ALARM, 0);
 	if (timerfd < 0)
 		ksft_exit_fail_msg("timerfd_create() failed\n");
-- 
2.53.0

