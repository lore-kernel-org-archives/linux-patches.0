Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875165;
	b=2z5FXj+Vy3sv5U8qOJqJ3Ikx2Smox6Nr27ZMB9OY3b7wycwSLWMcavJP6ZkxIbkMk97S
	 nPAfFy8CTEzjm44xgz2c54Wax5qPuM9NBVQvvXzuUnDvcqvPPbIcfFGd5E+QZOWdePbI0
	 ptPj4APRWZLI+U8OZ0MlHWEZIjV75NA0JWLrmwR1pE3VD/eCIBdGnguB3qSmia83L53x8
	 YZRzXb7+YENJwaqAY75KBKBUYdb9j57EXGMkjYrCnl5xYfwIYH5BYPrq1KtMdE0QnPkMc
	 Hu6THJQKROLraHKfwUW/6dxRDmL55g/r/26hXjFhWBRKRt+KcN2FbftBOnhcowICZlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=BMXLrZcH9g2DSIKgSZu9ivAABx1CqEc1Ppz2dd7RrO0=;
	b=35UcTR6byXUsJUQo7/7+HoxEk2Ez2IedqxXhfazzA+JQ6XO01IeMa9sHcMvHY775AL8Y
	 wzRSihlDMuNskJv8FBrvqVIn6X5MjvXokUga26bWfJDGvQtBE5PGaCUdhBb4kOIVwXWvC
	 a7EYpIicBUBmcGTIbZjZ4S3o6qZUAEiyliYyiBBhLPmnCMuwAQXNNyioS8D8Z/bPlBUwn
	 Oi4z7vIcLy5d0AKV2zbajsrci0ussIc19lil7NDF2iJ/4D7sFROziWL4MPEVzAjEMEkQs
	 k9OOlGdgJARrWdxNkv5NhVdie4/oxkQldnzCPLgQUEq0tRjf4ceREgbtWfuUiBdq/SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgBk5iEb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9160661860BC;
	Mon, 21 Dec 2026 17:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NgBk5iEb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A633B1F000DA;
	Mon, 21 Dec 2026 17:46:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875165;
	bh=BMXLrZcH9g2DSIKgSZu9ivAABx1CqEc1Ppz2dd7RrO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NgBk5iEbqc6z8guMCX0JBqCm4N2tSmWVFjgdTQ29OOtX5LCH8D9H5lVxONeWvvdhq
	 uooxEotL8frooV80rnPvmA4c4Ormsc11ENSXmGIeXeD60cMJEhqti7BP9GGfIQepCf
	 mqsSlb/KJlLjlbInAva2wL5GrN/1itBKhYYrSztwkA7D+GK6KgjgKviret+CDduXoW
	 XQD4gxZ6dydT7zsI9KCAxe2LVGydizQNt8AE/bIJEiqrPlcCD6LI5Qfo0QLDc8wEzZ
	 8iySqeFX/s8zL3uHvT22BuHQ2nbk5Me/gAbKMYRod85/fls+zJbjG/c0wjkR3u8h/P
	 mPRXAiMYUfyZA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Marco Elver <elver@google.com>,
	Sasha Levin <sashal@kernel.org>,
	kasan-dev@googlegroups.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] kcsan: test: Do not count report printing time against test duration
Date: Mon, 21 Dec 2026 12:06:32 -0500
Message-ID: <20261221171316.1184659-1077-sashal@kernel.org>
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

From: Marco Elver <elver@google.com>

[ Upstream commit bd3cc16d1d7d584911f856adc458f242b1c7e85f ]

Since commit d3539347022a ("serial: 8250: Switch to nbcon console, take
2"), several KCSAN tests fail with CONFIG_KCSAN_VERBOSE=y when using the
8250 console.

With CONFIG_KCSAN_VERBOSE=y, the report prints the racing tasks' IRQ
trace events via print_irqtrace_events(), which marks its output as a
printk emergency section. Within an emergency section, printk() flushes
all pending messages to nbcon consoles synchronously. With a slow
console, the reporting thread can therefore stall for over a second
while holding report_lock, i.e. before the remaining lines of the report
are stored.

The test, however, stops checking for reports after a fixed deadline,
which is easily exceeded by a single slow report:

| [    5.360278] BUG: KCSAN: data-race in test_kernel_read / test_kernel_write
| [    5.360303] write to 0xffffffffab95a478 of 8 bytes by task 237 on cpu 7:
| ...
| [    5.360411] irq event stamp: 23
| [    6.059836]     # test_basic: EXPECTATION FAILED at kernel/kcsan/kcsan_test.c:735
| ...
| [    6.616416] read to 0xffffffffab95a478 of 8 bytes by task 238 on cpu 9:

Waiting for in-progress reports to complete is insufficient: a slow
report that does not match the expected report still uses up the time
to observe the expected report.

Fix it by pausing the test's time budget while a test-related report is
being printed, bounded by an upper limit to avoid stalling the test
forever. Once a report completes, always check it at least once.

Assisted-by: Antigravity
Signed-off-by: Marco Elver <elver@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## kcsan: test: Do not count report printing time against test duration
— verdict for v7.3.6: YES

**Phase 1: Commit message**
- Record: The subsystem is `kcsan: test:`. The verb is "Do not count",
  which is a fix for false test failures.
- Record: Tags are Signed-off-by Marco Elver (the KCSAN maintainer) and
  Assisted-by: Antigravity. There is no Fixes:, Reported-by or Link:
  tag, although the message names the commit that exposed the problem,
  d3539347022a ("serial: 8250: Switch to nbcon console, take 2").
- Record: The failure is specific. With `CONFIG_KCSAN_VERBOSE=y` and an
  8250 console, `print_irqtrace_events()` opens a printk emergency
  section, and nbcon consoles then flush synchronously. A single report
  can take more than a second to print, which exceeds the test's fixed
  deadline, and the test fails with "EXPECTATION FAILED". The commit
  message includes a log excerpt showing this.
- Record: This is a fix for a test that fails when the kernel is fine.
  It does not fix a bug in KCSAN itself.

**Phase 2: Diff**
- Record: One file, `kernel/kcsan/kcsan_test.c`, about +33/-1 lines.
- Record: It adds three static variables and a new `pause_for_report()`
  helper, resets the state in `begin_test_checks()`, and extends the
  condition in `end_test_checks()`.
- Record: Before the patch, the check loop stopped at a fixed
  `end_time`. After it, the time budget is frozen while
  `observed.nlines` is 1 or 2, meaning a test report has started but not
  finished. The pause is capped at `end_time + 10s`, and the test always
  checks once more after a report completes.
- Record: I checked `probe_console()`. nlines=1 is set when the "BUG:
  KCSAN:" header arrives, and nlines goes up to 3 as the "bytes by"
  lines arrive. So "1 or 2 means in progress" matches the code.
- Record: Only KUnit test code changes. Runtime KCSAN and the rest of
  the kernel are untouched, so regression risk is minimal. The 10s cap
  means the test can only take a bounded amount of extra time.

**Phase 3: History**
- Record: d3539347022a is in this tree (`git merge-base --is-ancestor`
  succeeded) and first landed for v7.3-rc1 (`v7.3-rc1~49^2~43`). So
  v7.3.y has the trigger.
- Record: The context lines in `begin_test_checks()` and
  `end_test_checks()` match this tree exactly (file lines 45–90), so it
  should apply cleanly.
- Record: Recent commits to the file are unrelated alloc-API
  conversions. There are no prerequisites. The author is the subsystem
  maintainer.

**Phase 4: Mailing list**
- Record: I did not run b4 dig or look at lore, so the review history is
  unverified. The verdict does not depend on it.

**Phase 5: Semantics**
- Record: `end_test_checks()` is called from every KCSAN test loop
  (lines 734, 766, 793, …), so every test case gets the fix. Users don't
  reach it in normal use; it only runs when the kcsan_test KUnit module
  runs.

**Phase 6: This tree**
- Record: The tree is v7.3.6. It contains both the old fixed-deadline
  code and the nbcon change that exposes the problem. The patch should
  apply cleanly, and nothing equivalent is already present.

**Phase 7: Subsystem**
- Record: This is the KCSAN test suite, which is peripheral (debug/test
  infrastructure). CI systems that test stable kernels run it.

**Phase 8: Impact and risk**
- Record: The failure only shows up with `CONFIG_KCSAN_VERBOSE=y` and a
  slow 8250 console, which is a common setup for QEMU-based CI. The
  failure mode is spurious KUnit failures, so severity for users is LOW,
  but it produces false alarms in stable CI.
- Record: Risk is close to zero because only test code changes. The
  benefit is that stable regressions in KCSAN can still be detected
  reliably.

**Phase 9: Synthesis**
- For: The commit that exposed the problem is in 7.3, so the test is
  broken on this tree. The fix is test-only and small, comes from the
  maintainer, and should apply cleanly.
- Against: It does not fix kernel runtime behaviour.
- Stable rules: correct — PASS; real bug (false test failure) — PASS;
  important — borderline (test reliability); small — PASS; no new
  feature — PASS; applies — PASS.
- Record: This falls under the accepted category of test fixes for tests
  broken in the stable series.

Verification:
- [Phase 3] `git describe HEAD` gives v7.3.6. d3539347022a is an
  ancestor of HEAD and first appeared in v7.3-rc1.
- [Phase 3] `git log -- kernel/kcsan/kcsan_test.c` shows no
  prerequisites or related fixes.
- [Phase 2/6] Read lines 45–135 of the file: the context matches the
  patch, and the `nlines` meaning matches the new helper's logic.
- UNVERIFIED: the lore review thread and any stable nomination (b4 dig
  was not run).

**YES**

 kernel/kcsan/kcsan_test.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/kernel/kcsan/kcsan_test.c b/kernel/kcsan/kcsan_test.c
index ae758150ccb90..760686e130ad4 100644
--- a/kernel/kcsan/kcsan_test.c
+++ b/kernel/kcsan/kcsan_test.c
@@ -48,6 +48,9 @@ static void (*access_kernels[2])(void);
 
 static struct task_struct **threads; /* Lists of threads. */
 static unsigned long end_time;       /* End time of test. */
+static unsigned long end_time_max;   /* Upper bound for end time of test. */
+static unsigned long report_budget;  /* Time left when report printing began. */
+static bool report_paused;           /* Paused while a report is printing. */
 
 /* Report as observed from console. */
 static struct {
@@ -69,17 +72,46 @@ begin_test_checks(void (*func1)(void), void (*func2)(void))
 	 * least one race is reported.
 	 */
 	end_time = jiffies + msecs_to_jiffies(CONFIG_KCSAN_REPORT_ONCE_IN_MS + 500);
+	end_time_max = end_time + msecs_to_jiffies(10000);
+	report_paused = false;
 
 	/* Signal start; release potential initialization of shared data. */
 	smp_store_release(&access_kernels[0], func1);
 	smp_store_release(&access_kernels[1], func2);
 }
 
+/*
+ * Printing a report may take a while, e.g. if a printk emergency section (such
+ * as with CONFIG_KCSAN_VERBOSE) flushes a console backlog synchronously. Do not
+ * count the time a test-related report is being printed against the test's
+ * time budget, so that a slow report is neither missed, nor prevents observing
+ * other reports. Returns true if checking must continue.
+ */
+static __no_kcsan bool pause_for_report(void)
+{
+	const int nlines = READ_ONCE(observed.nlines);
+	const bool in_progress = nlines == 1 || nlines == 2;
+
+	if (in_progress && !report_paused) {
+		report_paused = true;
+		report_budget = time_before(jiffies, end_time) ? end_time - jiffies : 0;
+	} else if (!in_progress && report_paused) {
+		report_paused = false;
+		end_time = jiffies + report_budget;
+		if (time_after(end_time, end_time_max))
+			end_time = end_time_max;
+		/* Check the now complete report at least once. */
+		return true;
+	}
+
+	return report_paused && time_before(jiffies, end_time_max);
+}
+
 /* End test checking loop. */
 static __no_kcsan inline bool
 end_test_checks(bool stop)
 {
-	if (!stop && time_before(jiffies, end_time)) {
+	if (!stop && (pause_for_report() || time_before(jiffies, end_time))) {
 		/* Continue checking */
 		might_sleep();
 		return false;
-- 
2.53.0

