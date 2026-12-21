Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874312;
	b=azfPdvgV78+SfE5T8BJ2rCvNNKgvu9GTGkqf9TbciPo/hi2p7e6s8CBYZJ+9jmVcnt13
	 oXt8RCRTM3gvPyKpKoJCmiX1jHmnOn8ggfNmDYgNxSV6Ovvcovy0HF791ZhCVvPg2UVmY
	 g9JAtBjzAovH8p0VIFtVXRPQLg2OyuwnQXw78gWBKxFbuMg/091smHsmGaFWXdR+Y9ndP
	 eLHrsQ3P/woRPIUjg4LpJr4e6HlyCW/kpw4VwhC8yq5xGuhjczRa5c//+43b+Ls/0Ax2Z
	 hDSCr861OCWprG6i8iDAYQYue23GhMMJy1FOMRcVjnKuU36Z0WxQHN6ODC8JIQMr9nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9vBdsja0WjUWUKgm/gh9r2TTC8ygHh2W52EBAFM/thc=;
	b=aHwlbdEqBpEzHLHiy655bp/P9UCME7fio3fCo9Ys/+CkWl9CehbRxGyXhEKogvU1J8ys
	 NSZLA9Muar6Kfg/PBaebT3F4hYMQRWD6l1RIDKXneuRNzKEBc6rdLXtrdX4VhwK+ty+Ds
	 wxGrWQJ/XriUou8i2WBON7ntMeEYtYyhipVr5GbIZUwdjnLVoaDJf8xmDZfZzJHJFuM2o
	 BQBu28u2k4FQ/jDC9diM0fxAwPWINMBAb7dl3Jn/+wulLh3iGp0O1KcO8okSnt43cOBBx
	 2Ne0b6Co74b838nWD3i7WkDOnkC2qrERGfvAlxaBta+6/gqHwaRSaBOndxloQi5VRtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="YHPgjpK/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43286106ECE;
	Mon, 21 Dec 2026 17:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YHPgjpK/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86D2C1F008B3;
	Mon, 21 Dec 2026 17:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874312;
	bh=9vBdsja0WjUWUKgm/gh9r2TTC8ygHh2W52EBAFM/thc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YHPgjpK/yscoyd0weQX3hBhtW+nMzvyZmyX3wCBzMVlwtgrkcFBT0TJWAsP369ybM
	 hbytmdZ+AyrmsXtqzZ0tNt5wkv6O0EuS+ognA/a3+R9uL0Nt5rpl2k5WshPLNEuR2M
	 r4Q42FNmPflpmUzitJnhSH3hj9CLfIsDz2bC7LTfw3gCLRf3WpRKfcJM/d5jFucXWO
	 esqwM58ep7xupWqJtG1Z7An0y9HkR6+g/dtFouRQTnpSEv4Kue/CdnjT7ydiTPU9ZQ
	 nEx3Rjm6Ces+5uiak1/SbpyN7LGf4Z2/hq9olHltZG6TPos+m12eHdLjlojzFkoLgJ
	 MyTW9LOGdsJQg==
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
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: timers: Count what tick is worth in the drift estimate
Date: Mon, 21 Dec 2026 11:58:30 -0500
Message-ID: <20261221171316.1184659-595-sashal@kernel.org>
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

[ Upstream commit a252cb93e1568d9f0754b9b2ac4829d896daa14e ]

raw_skew measures the drift between CLOCK_MONOTONIC and
CLOCK_MONOTONIC_RAW and compares it against the adjustment adjtimex()
reports, but for the latter it reads only tx.freq. The kernel takes
the tick value into the adjustment as well, worth a microsecond of the
tick length per unit, a hundred ppm each, and a time synchronisation
daemon does put the coarse part of its correction there.  Where it
does, the two numbers cannot meet:

  # Estimating clock drift: -51.724(est) 48.277(act)	[FAILED]

On the machine measured, chronyd held freq at 48.278 ppm with tick at
9999, so the correction really applied is -51.722 ppm, which is what
the clocks show. The skip for an externally adjusted clock does not
catch this: the clock is steady, the offset is zero, and neither freq
nor tick moves during the run.

Count what tick is worth alongside freq. On the same machine:

  # Estimating clock drift: -51.724(est) -51.723(act)	[OK]

Signed-off-by: Eva Kurchatova <eva.kurchatova@virtuozzo.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: John Stultz <jstultz@google.com>
Link: https://patch.msgid.link/20260917015237.2462954-1-eva.kurchatova@virtuozzo.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This one is a **YES** for 7.3.6. It only changes a test program, not the
kernel. It stops the default `raw_skew` timers selftest from reporting a
false FAILED when chronyd has adjusted the kernel's `tick` value. The
patch applies cleanly here and carries no runtime risk to the kernel.

## Phase 1: Commit message

- **1.1 Subject:** the prefix is `selftests: timers:`. The verb "count"
  means account for something that was being left out. The claimed
  intent is to include the `tick` adjustment in the expected drift.
- **1.2 Tags:**
  - SoB from Eva Kurchatova (author) and Thomas Gleixner (tip
    maintainer, who applied it).
  - Acked-by John Stultz, who wrote the original test.
  - `Link:` to patch.msgid.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body:** `raw_skew` compares the measured MONOTONIC-vs-RAW drift
  with the adjustment it reads from `adjtimex()`, but it reads only
  `tx.freq`. When chronyd puts the coarse part of its correction into
  `tick`, the test fails:
  - Before: `-51.724(est) 48.277(act) [FAILED]`
  - After: `-51.724(est) -51.723(act) [OK]`

  The SKIP path for an externally adjusted clock does not catch this
case, because freq and tick stay constant during the run.
- **1.4 Hidden fix?** It is openly a fix, but for a false test failure,
  not a kernel bug.

## Phase 2: The diff

- **2.1:** one file, `tools/testing/selftests/timers/raw_skew.c`,
  +12/−0, all in `main()`.
- **2.2:** after averaging `freq`, the patch adds `(tx1.tick + tx2.tick
  − 2·tick_nom) · (USEC_PER_SEC/tick_nom) · 1000 / 2`, where `tick_nom =
  USEC_PER_SEC / sysconf(_SC_CLK_TCK)`.
- **2.3 Category:** a logic fix in the test's expected-value
  calculation. The kernel counts `tick_usec` in the length of a second:
  `second_length = tick_usec * NSEC_PER_USEC * USER_HZ <<
  NTP_SCALE_SHIFT` (`kernel/time/ntp.c:267` in this tree). With
  USER_HZ=100, one unit of tick is worth 100 ppm. The test ignored that.
- **2.4 Quality:** I checked the arithmetic by hand. tick=9999 gives
  (−2)·100·1000/2 = −100000, i.e. −100.000 ppm in the test's
  thousandths-of-a-ppm units, so 48.277 − 100 = −51.723. That matches
  the commit message. Only a userspace test changes, so there is no
  kernel regression risk. The worst case is a wrong test verdict.

## Phase 3: Git history

- **3.1 Blame:** the freq-only calculation dates to 51f91cbdf5450b (John
  Stultz, 2015). The average was later fixed in e8b03aef194c3 (2023). So
  the gap is old and present in this tree.
- **3.2 Fixes: tag:** there isn't one; the gap has existed since the
  test was written.
- **3.3 Related commits:** this is patch 1/2. Patch 2/2 (b03638013add0)
  only touches `posix_timers.c`, so this patch stands alone. The latest
  change to `raw_skew.c` in this tree is 54200b87489b3.
- **3.4 Author:** an occasional selftests contributor; Thomas Gleixner
  applied the patch.
- **3.5 Dependencies:** `USEC_PER_SEC` comes from
  `tools/testing/selftests/clock-helpers.h` (1000000LL), which this tree
  already includes. No other prerequisites.

## Phase 4: Mailing list

- **4.1:** `b4 dig -a` finds a single version, picked up by tip-bot2
  into timers/core on 2026-09-29.
- **4.2:** I pulled the thread with lei (6 messages). John Stultz acked
  it: "I've not closely reviewed the math, but it looks roughly ok to
  me… Thanks for fixing this!" The CC list covered the timekeeping
  maintainers, Miroslav Lichvar (chrony) and linux-kselftest.
- **4.3–4.5:** there is no bug report beyond the author's own
  measurement. Nobody objected, and nobody discussed stable in the
  thread.

## Phase 5: Code reach

The only function touched is `main()` of a userspace test. `raw_skew` is
in the timers `TEST_GEN_PROGS` list, the non-destructive set that runs
by default under `make run_tests`. CI systems that run kselftests on
stable kernels will run it. No kernel code is reachable from this
change.

## Phase 6: This tree

- **6.1:** the tree is v7.3.6. The context in the file is identical to
  the patch's preimage. The commit is not in the tree; it first appears
  in v7.4-rc1.
- **6.2:** `git apply --check` of the upstream patch succeeds.
- **6.3:** no other fix for this is already present.

## Phase 7: Subsystem

This is the timers selftests: peripheral test code, but used to validate
core timekeeping on stable kernels.

## Phase 8: Impact and risk

- **8.1–8.2 Who hits it:** anyone running the timers selftests while
  chronyd (or similar) disciplines the clock through `tick`. Chrony on
  Linux uses `tick` once the correction passes roughly 50 ppm, as in the
  example. I did not check chrony's source for the exact threshold.
- **8.3 Severity:** a false FAILED from a default selftest. That is low
  severity for the kernel, but it is noise in stable validation.
- **8.4 Risk vs benefit:** the benefit is small but real, and the risk
  to the kernel is effectively zero.

## Phase 9: Synthesis

**For:**
- It fixes a real, reproducible false failure in a default kselftest.
- The change is small and obviously correct; the math checks out against
  `ntp.c`.
- The test's original author acked it.
- It applies cleanly and needs nothing else.
- It cannot affect the running kernel.

**Against:**
- It does not fix a kernel bug.
- It only shows up on systems where a time daemon has moved `tick`.

**Stable rules:**
1. Obviously correct and tested: PASS (the commit shows before and after
   results; the arithmetic is verified).
2. Fixes a real bug: PASS (a false test failure).
3. Important issue: FAIL as written. Selftest fixes are routinely
   accepted anyway because they keep stable test results clean.
4. Small and contained: PASS (+12 lines, one file).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS (checked with `git apply --check`).

No exception category applies directly. The closest is a test or build-
style fix with no runtime impact.

## Verification
- [Phase 1] Read the upstream commit message with `git show
  a252cb93e1568`. Tags: two SoBs, Acked-by John Stultz, Link.
- [Phase 2] Read the diff: +12 lines in `main()` of `raw_skew.c`.
  Checked the formula against `kernel/time/ntp.c:267` in this tree.
- [Phase 3] `git blame`: the freq-only average comes from 51f91cbdf5450b
  (2015) and e8b03aef194c3 (2023).
- [Phase 3] Confirmed `USEC_PER_SEC` is defined in
  `tools/testing/selftests/clock-helpers.h`, which the test includes.
- [Phase 3] Patch 2/2 (b03638013add0) only touches `posix_timers.c`, so
  it is not needed here.
- [Phase 4] `b4 dig -a`: single version, applied through tip
  timers/core.
- [Phase 4] Read the thread fetched with lei: John Stultz acked it, no
  objections.
- [Phase 5] Timers Makefile: `raw_skew` is in `TEST_GEN_PROGS` (the
  default run).
- [Phase 6] `git describe HEAD` gives v7.3.6. The preimage matches. The
  commit is not an ancestor of HEAD (exit code 1) and first appears in
  pm-7.4-rc1. `git apply --check` succeeds.
- UNVERIFIED: chrony's exact threshold for moving `tick`, and how often
  stable CI hits this failure.

**YES**

 tools/testing/selftests/timers/raw_skew.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/tools/testing/selftests/timers/raw_skew.c b/tools/testing/selftests/timers/raw_skew.c
index 0c87a8fb0d7f9..dfca3e2d50d2e 100644
--- a/tools/testing/selftests/timers/raw_skew.c
+++ b/tools/testing/selftests/timers/raw_skew.c
@@ -91,6 +91,7 @@ int main(int argc, char **argv)
 {
 	struct timespec mon, raw, start, end;
 	long long delta1, delta2, interval, eppm, ppm;
+	long tick_nom;
 	struct timex tx1, tx2;
 
 	setbuf(stdout, NULL);
@@ -129,6 +130,17 @@ int main(int argc, char **argv)
 	/* Avg the two actual freq samples adjtimex gave us */
 	ppm = (long long)(tx1.freq + tx2.freq) * 1000 / 2;
 	ppm = shift_right(ppm, 16);
+
+	/*
+	 * The tick value holds the coarse part of the adjustment, a
+	 * microsecond of the tick length per unit, and time sync daemons
+	 * do put part of their correction there. What it is worth has to
+	 * be counted in as well, or a clock disciplined through it looks
+	 * off by a hundred ppm a unit against what the two clocks show.
+	 */
+	tick_nom = USEC_PER_SEC / sysconf(_SC_CLK_TCK);
+	ppm += (long long)(tx1.tick + tx2.tick - 2 * tick_nom) *
+	       (USEC_PER_SEC / tick_nom) * 1000 / 2;
 	printf(" %lld.%i(act)", ppm/1000, abs((int)(ppm%1000)));
 
 	if (llabs(eppm - ppm) > 1000) {
-- 
2.53.0

