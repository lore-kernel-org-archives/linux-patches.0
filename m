Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874304;
	b=wfid/w45IDNV7ZR1DecuPyvxk1PMjaSWGH5LSwbvceGYDBE1/eA1v917EOjWZ0G6CDjV
	 R9pQ+vjEmBCI/totne7bFVLk+0PceI+Yr6M3kFEWF0KAsyEV5oxw6IaIM5T8EiE2UPlDn
	 rG2BiEvoRpwR90J8GRS8xBPqb3eG9nRhvRS5DeQiLdnrTvMzBSordYtPMH8pNztzRy7hJ
	 xPHvWDq4K0FiW/pMDKoT+RXzYwmP7IQY0No6t39+dwdUD7WQHi0vk5dLAc/1kQkkl5PF+
	 ZJKJtnYztV+VemFEpmJhHe5wCsutm4P3YxWOY2xEFa4Z+KeitMVyDcBk0OQlsZWcRvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=SYqxNcjmOJh10MAoGuXbXJd73d033yufV0vGR/vcjuE=;
	b=oVSI4d4/hPxMYjlQWphyTilpfj+mzi6aJqhojNuppwlIKCS57knFvzXVFzAbXJqYEQUH
	 IvZHwyG3klX0scofouHD7VUHBUqnuAcz3+RkIUoRaVg+zKmLnClAcVzZywPiBoDO7nwzr
	 u3Q3P8d1jjF/wRg95vSmSKIppBPi70veIfj/0wLDxQyfvvoT6kZf7WY6zOV10VzkTKMpf
	 NXW2ISMpo44+Nx/66GLIMGJAPinfZI2baIFQf5nTx098Uv9h9rLw4ToReTTdFQlH1SXgO
	 w9lUMD6sO+qCFPCVOahpDu0b38vOYgX3DuNEGnO22yPNjlftYWTl0Uf3LltjVFKGAsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfIxcfv4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5DF261051F4;
	Mon, 21 Dec 2026 17:31:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UfIxcfv4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BF331F000DA;
	Mon, 21 Dec 2026 17:31:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874303;
	bh=SYqxNcjmOJh10MAoGuXbXJd73d033yufV0vGR/vcjuE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UfIxcfv4ZFG5WrQDL0FOKZlu86BDIec2WHY2zNOxQdak46KMotFhW/dxlUgqyrS0+
	 nEXqppSSOS9a757+gmlefh+rLsSpeaayNwAG+a1aseGL337JzFani4g/LGOFpi5sR3
	 ogXtLSgh/fxBSCwKoOyPkXEOkrK5Dft7tAlARrPek27tD3eM7iBeSJLKC9mLJQL4sk
	 PYkTa/OXqAFUsHILIkpwyaJx64qlgHI0Hp+Hxh10W9JgCrxqLurpWd9Ol8G1MdYqcT
	 +tsjfUWcMgBBEL3DEN85U8C/hUrTVKeW5WraKKEKa9K2YW4u+FliuMPb1274quhuF0
	 3n7qdkj6f02uw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Wolfram Sang <wsa+renesas@sang-engineering.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	a.zummo@towertech.it,
	shuah@kernel.org,
	linux-rtc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftest: rtc: rtctest: make missing UIEs really skip
Date: Mon, 21 Dec 2026 11:58:25 -0500
Message-ID: <20261221171316.1184659-590-sashal@kernel.org>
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

From: Wolfram Sang <wsa+renesas@sang-engineering.com>

[ Upstream commit 7980352c78f5aac7160941569826a260c6232589 ]

Use the proper framework call to mark a test as skipped. Currently, the
test is considered good, only the printout mentions the skip.

Signed-off-by: Wolfram Sang <wsa+renesas@sang-engineering.com>
Link: https://patch.msgid.link/20260916213108.9234-7-wsa+renesas@sang-engineering.com
Signed-off-by: Alexandre Belloni <alexandre.belloni@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

My recommendation is YES for v7.3.6. This is a selftest-only fix: when
the RTC has no update interrupts, `uie_read` and `uie_select` now report
SKIP instead of a false PASS. It applies cleanly to this tree on its
own, and nothing in it runs in the kernel.

## Phase 1: Commit message

**Step 1.1 (subject)**
Record: [selftest: rtc: rtctest] [make … really skip, i.e. correct wrong
behaviour] [tests that never run are counted as passed; they should be
counted as skipped]

**Step 1.2 (tags)**
Record:
- Signed-off-by: Wolfram Sang (author) and Alexandre Belloni (RTC
  maintainer, who applied it).
- Link: patch.msgid.link/20260916213108.9234-7.
- No Fixes:, Reported-by:, Tested-by:, Reviewed-by: or Cc: stable tags
  (no stable tag is expected for a candidate).

**Step 1.3 (body)**
Record: when the `RTC_UIE_ON` ioctl fails with EINVAL, the test prints
"skip" and returns, so kselftest records a PASS. The fix calls the
harness `SKIP()` macro so the result is reported as a skip. No crash, no
version information. The author's cover letter says patches 1 and 2
"have been tested on HW".

**Step 1.4 (hidden fix?)**
Record: not hidden. This is an open fix for wrong test-result reporting:
a false PASS.

## Phase 2: Diff analysis

**Step 2.1 (inventory)**
Record: one file, `tools/testing/selftests/rtc/rtctest.c`, +2/−4 lines.
It changes the `uie_read` and `uie_select` test bodies. Single-file
surgical change in test code only.

**Step 2.2 (before → after)**
Record: in both hunks, before the change the code ran `TH_LOG("skip …");
return;`. The harness `exit_code` stays at PASS, so the test is reported
as `ok`. After the change it runs `SKIP(return, "update IRQs are not
supported.")`. That sets `_metadata->exit_code = KSFT_SKIP`
(`kselftest_harness.h:140`) and returns, so the test is reported as `ok
… # SKIP`.

**Step 2.3 (mechanism)**
Record: logic/correctness fix, category (g). The test framework reports
the wrong result.

**Step 2.4 (quality)**
Record: obviously correct, and it is the same `SKIP()` pattern this file
already uses for missing devices and alarms. The only behaviour change
is PASS→SKIP on RTCs without update interrupts. There is no kernel
runtime risk.

## Phase 3: Git history

**Step 3.1 (blame)**
Record: the `TH_LOG`+`return` lines came from d8da8665e8e34 ("selftests:
rtc: rework rtctest", 2018, v4.18). They have been present for years and
exist in this tree.

**Step 3.2 (Fixes: tag)**
Record: there is no Fixes: tag. Following blame instead, the cause is
d8da8665e8e34, which is in this tree.

**Step 3.3 (file history)**
Record: this is patch 2/3 of the series "improve handling of skipped
tests":
- 1/3 ec55c6e9c5cfb reworded the SKIP messages. It is cosmetic and
  **not** in this tree.
- 3/3 bd55831c0bfc0 applies the same fix to the alarm tests. It was an
  RFC and is independent of this patch.
- 82e7babfb39fc, a separate flaky-test fix, is also upstream.

**Step 3.4 (author)**
Record: Wolfram Sang is an established kernel maintainer (I2C, Renesas).
He found these problems while checking RTC drivers. The RTC maintainer
applied the series.

**Step 3.5 (dependencies)**
Record: none. The diff context includes 1/3's message text, but those
lines are outside git's 3-line context window. `git apply --check`
succeeds on v7.3.6 without 1/3 (offset −7 lines).

## Phase 4: Mailing list

**Step 4.1 (thread)**
Record: `b4 dig` found the series at 20260916213108.9234-*. It is v1
only, with no later revisions. Sashiko AI review of 2/3: "found no
issues". On 2026-10-08 the author asked whether 1 and 2 were ready to
go. Alexandre Belloni said he would take them (discussed at LPC) and
applied all three on 2026-10-19. There were no NAKs and no objections to
2/3. Only patch 3/3 was marked RFC as possibly needing discussion.

**Step 4.2 (reviewers)**
Record: the RTC maintainer handled and applied the series. There are no
human Reviewed-by tags.

**Step 4.3 (bug report)**
Record: there is no external report. The author found it himself on real
hardware.

**Step 4.4 (series)**
Record: the three patches are independent. 2/3 stands alone.

**Step 4.5 (stable discussion)**
Record: none found in the thread.

## Phase 5: Code semantics

**Step 5.1 (functions)**
Record: the test functions `uie_read` and `uie_select` in rtctest.

**Step 5.2 (callers)**
Record: the kselftest harness calls them (`TEST_GEN_PROGS = rtctest`).
CI systems run them through `make kselftest`.

**Step 5.3 (callees)**
Record: the `RTC_UIE_ON` ioctl. In this tree, `rtc_update_irq_enable()`
returns −EINVAL when the RTC lacks `RTC_FEATURE_UPDATE_INTERRUPT` or
`RTC_FEATURE_ALARM` (`drivers/rtc/interface.c:638-644`). That is exactly
the path the test treats as "unsupported".

**Step 5.4 (reachability)**
Record: the bad result appears on any system whose RTC lacks update or
alarm interrupts. This is a common hardware setup.

**Step 5.5 (similar patterns)**
Record: the alarm tests had the same false-PASS pattern. Patch 3/3 fixed
it separately.

## Phase 6: This tree

**Step 6.1 (code present?)**
Record: the tree is v7.3.6. The exact `TH_LOG("skip update IRQs not
supported."); return;` code is at lines 163–168 and 192–197.

**Step 6.2 (backport difficulty)**
Record: clean apply, verified with `git apply --check`.

**Step 6.3 (already fixed?)**
Record: no. The file's history here has no equivalent change.

## Phase 7: Subsystem

**Step 7.1**
Record: RTC kselftests. PERIPHERAL. This is test infrastructure, not
kernel code.

**Step 7.2**
Record: low activity. A handful of rtctest commits per year.

## Phase 8: Impact and risk

**Step 8.1 (who is affected)**
Record: anyone running kselftests (LKFT, KernelCI, distribution QA) on
stable kernels with an RTC that has no UIE support.

**Step 8.2 (trigger)**
Record: every run of rtctest on such hardware. Deterministic.

**Step 8.3 (severity)**
Record: tests that did no work are reported as passing, which hides
missing coverage from stable CI. LOW–MEDIUM. No runtime kernel impact.

**Step 8.4 (risk vs benefit)**
Record: benefit low but real: correct test results on stable kernels.
Risk essentially zero: 2 lines in userspace test code, using a pattern
already in the same file. Favourable ratio.

## Phase 9: Synthesis

**Step 9.1 (evidence)**
- For: real misreporting bug, 2018-era code present here, tested on
  hardware by the author, applied by the maintainer, trivially correct,
  applies cleanly, no kernel risk. Selftest fixes that correct pass/skip
  results are regularly taken into stable so that stable CI results are
  accurate.
- Against: no crash, corruption or security impact. It only affects
  test-result accuracy.
- Unresolved: none that change the verdict.

**Step 9.2 (stable rules)**

| # | Criterion | Result |
|---|---|---|
| 1 | Obviously correct and tested | PASS (hardware-tested per the cover
letter; trivial) |
| 2 | Fixes a real bug | PASS (false PASS on hardware without UIE) |
| 3 | Important issue | FAIL in the strict sense (test-reporting only),
within the usual selftest-fix allowance |
| 4 | Small and contained | PASS (+2/−4, one file) |
| 5 | No new features or APIs | PASS |
| 6 | Applies to this tree | PASS (verified) |

**Step 9.3 (exception category)**
Record: none formally. It is closest to the low-risk test/build-
correctness fixes that stable accepts.

**Step 9.4 (decision)**
Record: zero regression risk and a real correctness fix to the tree's
own selftest results. Backport.

## Summary
- **What it fixes:** on RTCs without update-interrupt support,
  `uie_read` and `uie_select` printed "skip" but were recorded as PASS.
  Stable CI users therefore saw coverage that never ran.
- **Stable rules:** obviously correct, small, no new feature, applies
  cleanly. Severity is low, but the risk is nil because only selftest
  userspace code changes.
- **Dependencies:** none. The cosmetic 1/3 is not needed. 3/3 is an
  independent sibling covering the alarm tests and is worth considering
  on its own.

## Verification
- [Phase 1] Read the commit message: only SoB and Link tags. The cover
  letter says patch 2 was tested on hardware.
- [Phase 2] Diff: two hunks replace `TH_LOG`+`return` with `SKIP(return,
  …)`. Confirmed in `kselftest_harness.h:133-143` that `SKIP` sets
  `exit_code = KSFT_SKIP`.
- [Phase 3] `git blame`: lines 163–168 come from d8da8665e8e34 (2018).
- [Phase 3] `git log` upstream: series is ec55c6e9c5cfb (1/3),
  7980352c78f5a (2/3), bd55831c0bfc0 (3/3). `git merge-base --is-
  ancestor ec55c6e9c5cfb HEAD` returned 1, so 1/3 is absent from this
  tree.
- [Phase 4] `b4 dig -a`: v1 only. Saved the thread with `b4 dig -m` and
  read it:
  - Sashiko found no issues.
  - Belloni said "I'll take the patches", then "Applied, thanks!" on
    2026-10-19.
  - No NAKs.
- [Phase 5] `drivers/rtc/interface.c:638-644`: `rtc_update_irq_enable`
  returns −EINVAL without the UIE or ALARM feature, so the skip path is
  real.
- [Phase 6] `git describe HEAD` = v7.3.6. The local file has the unfixed
  code. `git apply --check` succeeds (offset −7).
- UNVERIFIED: how many stable CI labs currently run rtctest on RTCs
  without UIE. This doesn't drive the verdict.

**YES**

 tools/testing/selftests/rtc/rtctest.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/rtc/rtctest.c b/tools/testing/selftests/rtc/rtctest.c
index 8047d9879039c..edc97bbd6a1a7 100644
--- a/tools/testing/selftests/rtc/rtctest.c
+++ b/tools/testing/selftests/rtc/rtctest.c
@@ -163,8 +163,7 @@ TEST_F_TIMEOUT(rtc, uie_read, NUM_UIE + 2) {
 	rc = ioctl(self->fd, RTC_UIE_ON, 0);
 	if (rc == -1) {
 		ASSERT_EQ(EINVAL, errno);
-		TH_LOG("skip update IRQs not supported.");
-		return;
+		SKIP(return, "update IRQs are not supported.");
 	}
 
 	for (i = 0; i < NUM_UIE; i++) {
@@ -192,8 +191,7 @@ TEST_F(rtc, uie_select) {
 	rc = ioctl(self->fd, RTC_UIE_ON, 0);
 	if (rc == -1) {
 		ASSERT_EQ(EINVAL, errno);
-		TH_LOG("skip update IRQs not supported.");
-		return;
+		SKIP(return, "update IRQs are not supported.");
 	}
 
 	for (i = 0; i < NUM_UIE; i++) {
-- 
2.53.0

