Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875067;
	b=hzYVhrGKDkK4XuZUlfLXKmAufgkUoA6DY/HgXpY94sG/myzLZrHKrqq9YrXZtC4V+jco
	 D8kir1dF3LnT0uetd6qiLwJLmYx+r//0nQhgU3pHSHKeKd+wASHL9WpAvhxNBABc/WdNk
	 5c2P6hNFtebNX8NGoejGngOm4utI8gJINTh/VXcg+R6oDzkpyiSPti2tOlKMuaakBjy7V
	 ihuvGTQfWnUKeA/s4j1hctelCY2xketFYSQIrUaEgttb/9zQTrK2OtS61PhFJq9MhF215
	 qoW65I/Q+d0yFHtMj02Mgmvask+HJEsduMLqwKHOEnh+W6iD1Ma7e6ZnRL2AYK/Eg3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875067;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=HYetICNZgJW+q7gSmYpYa95TqGTIddzOFkfALteilpk=;
	b=hnDnNvlfKGeeC3DsSX37P9/zqAvrT+JHHNi5RTeMtg0eaLPKeA/ahLrav5mjVYYkJbBF
	 z9Q3kp7mLmOi/AJdSQ10LD1L6YqxHocponK4f7cmyrN29Iaoqx/OK/f2Ox2S10eVfIroa
	 GIFHnS2THc4zI2ZlWWkxg7LKYZjTADeyfhdAhdx1ndJph1x4gI69rGwoXGuR+Z/QlqYbL
	 LcaGjT2yg+l8ks6FgQfhlwHUVjT7VRuYQfm4fQy2O1qmWSuLdUbkXA4ytaFjHOwika4Ko
	 qkLec5UZgpg17wIQYX/jusA/1ix1aBFzTy6T4uMMzFVOI6QYRdl2Fbh39eFLMfRe4MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMI1UYhL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096686073D05;
	Mon, 21 Dec 2026 17:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMI1UYhL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84E01F000DA;
	Mon, 21 Dec 2026 17:44:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875066;
	bh=HYetICNZgJW+q7gSmYpYa95TqGTIddzOFkfALteilpk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZMI1UYhLY5ru/B5Lo/exEmbq9UV2KfDsWTJWs32isbBBKTz0n7GkIxLiwBcPYTbHE
	 DQAgKs0RuqvoaGXW0R+67efgJsG62NqUQFbmYIbhyongapMBWMg9YmdeIyHmxmiyEN
	 1nU696E2MJMj76VRABLcoKm0bbAdyM39urRvruI4Y4tyw1a1evSyB8a2MEydx6Jxu0
	 bXfCC7Wvhg/Lq+181JpYpb14fQHG1DX2CvEb139FQUsWBDzqZehXmE+NhAlGu3WVhJ
	 3VQpt+qTyqmObzR04TmBlffkV6xf9GZJqyEvjBRPIMrpG8BHN2OSUoP4w4N6FhdIM7
	 FtcdtrVkZbMcg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	Sasha Levin <sashal@kernel.org>,
	jstultz@google.com,
	tglx@linutronix.de,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] time/kunit: Add time64_to_tm() case beyond 32-bit day count
Date: Mon, 21 Dec 2026 12:05:37 -0500
Message-ID: <20261221171316.1184659-1022-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 3945c4a3ea151f777b4b098ebeecd2f85c20244f ]

The existing date range test covers +/-80,000 years around the epoch,
far below the day count at which a 32-bit long wraps (2^31 days,
roughly 5.88 million years).

Add a case at exactly 2^31 days after the epoch. Without the preceding
fix a 32-bit kernel returns tm_year=-5879541 and wrong month, day,
day-of-year and weekday; with it the result matches 64-bit kernels.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Assisted-by: LLM
Reviewed-by: Thomas Weißschuh <thomas.weissschuh@linutronix.de>
Link: https://patch.msgid.link/20260925165702.51677-3-kmehltretter@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a test-only commit, but I recommend taking it. It is the KUnit
regression test (patch 2/2) for the fix "time: Prevent time64_to_tm()
day truncation on 32-bit", and that fix already shipped in this tree as
0163c9141b412 in v7.3.6. The test adds no kernel code that runs in
normal builds and applies cleanly.

## Phase 1: Commit message
- **1.1 Subject:** `time/kunit:`, verb "Add". It adds a `time64_to_tm()`
  test case at 2^31 days after the epoch.
- **1.2 Tags:**
  - Author SoB is Karl Mehltretter; Thomas Gleixner signed off (tip
    maintainer).
  - Reviewed-by: Thomas Weißschuh. Also carries `Assisted-by: LLM` and a
    Link to patch 3 of the v2 series.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body:** The existing range test only covers ±80,000 years, far
  short of 2^31 days (about 5.88 million years), where a 32-bit `long`
  wraps. Without the fix, a 32-bit kernel returns tm_year=-5879541 and
  wrong month, day, yday and wday.
- **1.4 Hidden fix?** No. It changes no production code. Its value is as
  the regression test for a fix this tree already has.

## Phase 2: Diff
- **2.1 Scope:** `kernel/time/time_test.c` only, +16 lines. It adds
  `time64_to_tm_test_wide_day_count()` and one `KUNIT_CASE` entry.
- **2.2 Flow:** It calls `time64_to_tm((1LL<<31)*86400, 0, …)` and
  expects year=5879680, mon=6, mday=12, yday=193, wday=6.
- **2.3 Category:** Test coverage only, no bug mechanism of its own.
- **2.4 Quality:**
  - I recomputed the expected values independently in Python using
    400-year cycles of 146097 days. All five match.
  - Since 146097 % 7 == 0, the weekday carries over correctly between
    cycles.
  - The timestamp, 1.855e14, fits easily in s64.
  - Regression risk is nil: the code is only built with
    `CONFIG_TIME_KUNIT_TEST` (depends on KUNIT).

## Phase 3: Git history
- **3.1 Blame:** The test table dates from 276010551664f (2021), with
  `KUNIT_CASE_SLOW` added in a547c4ce10bde (2023). Both are in this
  tree.
- **3.2 The fix it tests:**
  - Mainline 2927f7ca7844 has `Fixes: e6c2682a1da3 ("time: Add
    time64_to_tm()")`.
  - It is present here as 0163c9141b412 (v7.3.6).
  - It widens `days` from `long` to `s64` and computes wday with
    `div_s64_rem`.
- **3.3 Series:** Two patches (v2 0/2). Patch 1 is the fix, already
  here; this is patch 2. Nothing else is needed.
- **3.4 Author:** An occasional contributor. The series went through
  Thomas Gleixner's tip `timers/core` branch.
- **3.5 Dependencies:** None beyond patch 1, which is already in the
  tree. `git apply --check` of mainline 3945c4a3ea151 succeeds.

## Phase 4: Mailing list
- **4.1 / 4.4 Series:**
  - `b4 dig -a` found the v2 series (25 Sep 2026) plus tip-bot2 notices
    for timers/core.
  - The cover letter reports testing of the KUnit suite on i386 and arm
    (clang 22, gcc 13.3). With only patch 2 applied, the new case fails
    with tm_year=-5879541.
- **4.2 Reviewers:** Reviewed by Thomas Weißschuh and applied by Thomas
  Gleixner.
- **4.3 Bug report:** None; this is a test.
- **4.5 Stable discussion:** No mention of `stable@` anywhere in the v2
  thread.

## Phase 5: Semantics
- The only function added is a KUnit case; nothing calls it except the
  KUnit runner.
- The function under test, `time64_to_tm()`, is reachable from `%ptTs`
  formatting of external timestamps. The fix's changelog gives NILFS on-
  disk `ss_create` as an example.

## Phase 6: This tree
- **6.1** The tree is v7.3.6. The fixed `timeconv.c` and the test file
  both exist, and the test exercises exactly the backported fix.
- **6.2** Applies cleanly.
- **6.3** Mainline 3945c4a3ea151 is not in this tree yet.
- **Precedent:** 7.3.y has already taken test companions to backported
  fixes, e.g. 8a62ae988a1c7 "selftests/bpf: Test freeing a struct_ops
  map under a running prog" (test-only diffstat).

## Phase 7: Subsystem
- Core time code, but a test module only, so effectively peripheral.
- Low churn: 8 commits to the two files since 2021.

## Phase 8: Impact and risk
- **8.1 Who is affected:** Only people who run the time KUnit suite (CI,
  distributions, 32-bit validation).
- **8.2 Trigger:** None at runtime.
- **8.3 Severity:** No failure mode of its own. It catches a 32-bit
  wrong-date regression in a fix that stable already carries.
- **8.4 Benefit and risk:** Benefit is moderate (regression coverage for
  a shipped stable fix on 32-bit). Risk is essentially zero (+16 lines,
  test-only, gated by Kconfig, values verified).

## Phase 9: Synthesis
- **For:**
  - It is the companion test of a fix already in 7.3.6.
  - Zero runtime risk, clean apply, expected values verified
    independently.
  - Reviewed and applied through tip.
  - 7.3.y already takes this kind of test companion.
- **Against:** It is not itself a bug fix (stable rules 2 and 3 strictly
  fail).
- **Stable rules checklist:**
  1. Correct and tested: PASS (values recomputed; author tested on i386
     and arm).
  2. Fixes a real bug: FAIL on its own. It is the regression test for a
     real bug fix this tree has.
  3. Important issue: FAIL on its own.
  4. Small and contained: PASS (+16 lines, one test file).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **Exception category:** None formally. It is the standard "test
  accompanying a backported fix" case.

On balance, it keeps the 32-bit fix checked in stable, cannot affect
production kernels, and matches what this tree already accepts.

## Verification
- [Phase 1] Read the commit message and tags. Confirmed patch 2/2, with
  no Fixes: or Cc: stable.
- [Phase 2] Recomputed the expected `struct tm` for 2^31 days in Python:
  5879680 6 12 193 6, matching the patch.
- [Phase 3] `git show 0163c9141b412`: the companion fix (upstream
  2927f7ca7844) is in v7.3.6.
- [Phase 3] `git blame` on time_test.c: the surrounding code dates from
  2021 and 2023 and is present here.
- [Phase 3] `git show 3945c4a3ea151 | git apply --check`: clean apply.
- [Phase 4] `b4 dig -a`: v2 series of 2, plus tip-bot2 notices for
  timers/core.
- [Phase 4] `lei q` on lore: read the v2 cover letter and patch 2. They
  describe i386 and arm KUnit testing, and there are no `stable@`
  mentions.
- [Phase 6] `git describe`: v7.3.6. `git merge-base --is-ancestor
  3945c4a3ea151 HEAD`: not in this tree.
- [Phase 6] `git log v7.3..HEAD`: found the test-only companion
  precedent 8a62ae988a1c7.
- [Phase 8] `kernel/time/Kconfig`: `TIME_KUNIT_TEST` depends on KUNIT,
  so there is no runtime impact otherwise.
- UNVERIFIED: I did not run the KUnit suite in a 32-bit build of this
  tree.

**YES**

 kernel/time/time_test.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/kernel/time/time_test.c b/kernel/time/time_test.c
index 1b99180da2881..8b718767b3baf 100644
--- a/kernel/time/time_test.c
+++ b/kernel/time/time_test.c
@@ -87,8 +87,24 @@ static void time64_to_tm_test_date_range(struct kunit *test)
 	}
 }
 
+static void time64_to_tm_test_wide_day_count(struct kunit *test)
+{
+	/* 2^31 days: the first count that does not fit in a 32-bit long. */
+	time64_t timestamp = (1LL << 31) * 86400;
+	struct tm result;
+
+	time64_to_tm(timestamp, 0, &result);
+
+	KUNIT_EXPECT_EQ(test, result.tm_year, 5879680);
+	KUNIT_EXPECT_EQ(test, result.tm_mon, 6);
+	KUNIT_EXPECT_EQ(test, result.tm_mday, 12);
+	KUNIT_EXPECT_EQ(test, result.tm_yday, 193);
+	KUNIT_EXPECT_EQ(test, result.tm_wday, 6);
+}
+
 static struct kunit_case time_test_cases[] = {
 	KUNIT_CASE_SLOW(time64_to_tm_test_date_range),
+	KUNIT_CASE(time64_to_tm_test_wide_day_count),
 	{}
 };
 
-- 
2.53.0

