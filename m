Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873888;
	b=X5n4bLSoZLwiQXe6FHYcKm3X6q9wXOfYMqkBM9JjARP5bpHF85gWSbFHXGPonpbiCz+2
	 1uzSIX1/7gRE8a/Gi9CqBNyZp5hn5FkjnFzHSEHNMnjzmK3txfu0t4UTI2RLfJ6WLrHSl
	 GDoFKdvBNPUT5CpByrbOhr1l44leCAxLmeiOTkaFpj8vorgv8hjJK0UZel6NQbWgsH6dZ
	 lEcNBIC0N+ELAb5w6tta+jcbyMyO1xeS/cIuglUEvRV8cfuio3h3UEKinFprU1GmDYken
	 eg/dSO4FsXGK8ixEEnGhuPM0aM6zXwlHy56S1pjLaJ6a6bGB51PkpYs8N9Pj7PR2BpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873888;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MizLeqPOX4MZCFU4q6Am1LssbYlq/k3rp4bEphF4fLM=;
	b=BgFMAxbA0vL2M1tvk3RePLHZ3tK1+gqy9reVZ2BwivDKS36IGi00cjMAZyQeuBOj5sY9
	 X15cysc1b4byxXhr5AZhzXzpjRDfCWfkRxkw9ct1ii7HtFxztQMNCU07TfHk//7hgpkLY
	 oxfPjrqUjp5rVAk1+2S1B3IQuQoHvJpf1h81ELclajsMnIj5LiQJZeEWYGzS7AvC+uCU5
	 fDCjFOWVLcriFrnbu8K9TtItJQilBPucbITg7qQHXwYbzQm2xmTR8lOLSQRLr9v3QZpiO
	 POKjZlWYhj15n+YcRS/s217fPSUgm04ButXmET9IT2veTPKUMLgE9iPKZSJKxN0/8YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahIcMCtv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70524608793C;
	Mon, 21 Dec 2026 17:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahIcMCtv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B55C1F00AE7;
	Mon, 21 Dec 2026 17:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873888;
	bh=MizLeqPOX4MZCFU4q6Am1LssbYlq/k3rp4bEphF4fLM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahIcMCtvmOX6nia7g+/i/otLa/hKXRz7fZyt2P8iDoS+KlsI28zgQe6irRukcw8NQ
	 qh5M95oNgKS13KU3GbKnVRKGiMFDOROsMU+Nv+MJit4sr4umhqEpHx2/4hMdyqVSG+
	 0skhHIGu2h2y38unGBiq/6XY4DB6SWwtn7fWVDYNa2iXysRbvfT1HVjfw06pGCGtG0
	 DSzs9rJaIOsNLZtO2pNM70O40f4QN32GvAXPqfWux0zp13w+TaapemYxtHuZYMnhyV
	 VL0VWqU3FhvfPSMMWYwv69bHXhTXt5bayGQ0/bMgz568G17JTPZ8uUQZkpC8IxX71W
	 N39IsiWzB9iLw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: mac80211: tests: fix stack variable bug
Date: Mon, 21 Dec 2026 11:54:49 -0500
Message-ID: <20261221171316.1184659-374-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit a919316bbb700d44baf9cdbf78666bce24261bc8 ]

The code in mac80211 assumes that BSS entries are
allocated together with the struct ieee80211_bss
internal data, but the test didn't do that, which
with clang 23 resulted in a KASAN splat here. Fix
the code to properly have both structs.

Fix the allocation while at it, should be the ies
struct size, not the cbss.

Link: https://patch.msgid.link/20261013151329.b8135eb40430.I97a6cb689fbc19903c78e2f6dfe37bdc2117b605@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# wifi: mac80211: tests: fix stack variable bug — backport review for
v7.3.6

**Verdict: YES.** This fixes a stack out-of-bounds read in a mac80211
KUnit test. With clang 23 and KASAN, the read produces a KASAN report,
and that fails the test. The fix only touches test code, applies cleanly
to this tree, and cannot change the behaviour of a running kernel. It
does nothing for production wifi users. Its value is that the stable
tree's own test suite passes again.

## Phase 1: Commit message
- **1.1 Record:** subsystem `wifi: mac80211: tests:`; verb "fix"; the
  intent is to fix a stack-variable misuse in the `determine_chan_mode`
  KUnit test.
- **1.2 Record:** the only tags are `Link:
  https://patch.msgid.link/20261013151329...@changeid` and `Signed-off-
  by: Johannes Berg` (the mac80211 maintainer). There is no Reported-by,
  Tested-by, Reviewed-by, Fixes: or Cc: stable.
- **1.3 Record:** mac80211 assumes a `cfg80211_bss` is allocated
  together with its private `struct ieee80211_bss` (`cbss->priv`). The
  test put a bare `cfg80211_bss` on the stack. Built with clang 23,
  KASAN reports the resulting read. A second, harmless issue: the IEs
  buffer was sized with `sizeof(cbss)` where `sizeof(*cbss.ies)` was
  meant.
- **1.4 Record:** the commit says openly that it is a fix, and it fixes
  a real out-of-bounds read. It is not a hidden fix.

## Phase 2: Diff analysis
- **2.1 Record:** one file, `net/mac80211/tests/chan-mode.c`, +11/-8,
  all inside `test_determine_chan_mode()`. It is a single-function test
  fix.
- **2.2 Record:**
  - **Hunk 1:** the stack `struct cfg80211_bss cbss` becomes an
    anonymous struct `{ cbss; internal; }`, so the memory at
    `cbss->priv` is now real storage.
  - **Hunk 2:** the IEs allocation is sized as `sizeof(*bss.cbss.ies)`,
    and every reference is renamed to `bss.cbss`.
- **2.3 Record:** this is a stack out-of-bounds read.
  `ieee80211_determine_chan_mode()` (`net/mac80211/mlme.c:1183`) does
  `bss = (void *)cbss->priv` and reads `bss->vht_cap_info`
  (`mlme.c:1210`). `priv[]` is a flexible array at the end of
  `cfg80211_bss` (`include/net/cfg80211.h:3284`), so the test read stack
  memory past the variable. Without KASAN, `vht_cap_info` takes garbage
  from the stack.
- **2.4 Record:** the fix is obviously correct. It is the same layout
  cfg80211 uses for real allocations. Regression risk is nil, because
  the code is only built with `CONFIG_MAC80211_KUNIT_TEST`.

## Phase 3: Git history
- **3.1 Record:** the test was added by b46524b57afdd ("wifi: mac80211:
  tests: add tests for ieee80211_determine_chan_mode", Feb 2025, v6.15
  cycle). It is present in this tree, and the bug has been there since
  then.
- **3.2 Record:** there is no Fixes: tag. The logical culprit is
  b46524b57afdd, which is in this tree.
- **3.3 Record:** local history of the file is b46524b57afdd,
  75575e2d252af, 0cfff13c94cb5 and d3ea22270d7c0. Mainline also has
  8a673c89441d7 ("use assign_bit() where applicable"), which this tree
  lacks. It only changes the far-away strict-bit lines, and the fix does
  not need it.
- **3.4 Record:** the author is Johannes Berg, the mac80211 maintainer.
- **3.5 Record:** there are no dependencies, and the patch is
  standalone.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig` found a single v1 posting, "[PATCH wireless-
  next] wifi: mac80211: tests: fix stack variable bug", on 2026-10-13.
  The thread has no replies and no NAKs. It was routed to wireless-next,
  not wireless.
- **4.2 Record:** the maintainer posted it and applied it himself.
- **4.3 Record:** there is no external bug report. The KASAN splat is
  described only in the commit message.
- **4.4 Record:** it is not part of a series.
- **4.5 Record:** no stable discussion was searched for separately. The
  thread has no stable nomination.

## Phase 5: Code semantics
- **5.1 Record:** the only modified function is
  `test_determine_chan_mode()`.
- **5.2 Record:** it is called only by the KUnit framework, via
  `KUNIT_CASE_PARAM`.
- **5.3 Record:** it calls `ieee80211_determine_chan_mode()`, which is
  exported under `EXPORT_SYMBOL_IF_MAC80211_KUNIT` (`mlme.c:1451`).
- **5.4 Record:** userspace cannot reach this code. It runs only when
  the mac80211 KUnit suite runs. `MAC80211_KUNIT_TEST` defaults to
  `KUNIT_ALL_TESTS`, so kunit CI configurations build it.
- **5.5 Record:** the production callers pass real BSS entries allocated
  by cfg80211 with `priv` storage, so the bug exists only in the test.

## Phase 6: Local tree
- **6.1 Record:** the tree is v7.3.6. The test file and the buggy stack
  `cbss` are present (`chan-mode.c:156`).
- **6.2 Record:** `git apply --check` of the upstream commit
  (a919316bbb700) passes cleanly.
- **6.3 Record:** no equivalent fix is present.

## Phase 7: Subsystem
- **7.1 Record:** the file is mac80211's KUnit tests. Criticality is
  PERIPHERAL, since this is test code.
- **7.2 Record:** mac80211 is actively developed.

## Phase 8: Impact and risk
- **8.1 Record:** only people who run the mac80211 KUnit tests are
  affected, mostly CI and distribution test pipelines.
- **8.2 Record:** the trigger is running the suite on a KASAN build
  compiled with clang 23, which has been released. Without KASAN, the
  test still reads uninitialized stack memory.
- **8.3 Record:** the KASAN report fails the running KUnit test
  (`fail_non_kasan_kunit_test()`, `mm/kasan/report.c:186`), giving a
  false test failure on stable. Severity is LOW to MEDIUM, and test-
  only.
- **8.4 Record:** the benefit is a stable tree whose KUnit suite passes
  and has no undefined behaviour in its tests. Risk is essentially zero.
  The ratio is favourable.

## Phase 9: Synthesis
- **For:**
  - It fixes a real out-of-bounds read.
  - A KASAN report with a released compiler fails a test that ships in
    7.3.y.
  - The maintainer wrote it.
  - It is small, applies cleanly, and has no runtime risk.
- **Against:**
  - Production kernels are unaffected.
  - The maintainer sent it to wireless-next without a stable tag.
- **Unresolved:** I couldn't check whether non-clang-23 builds hit the
  same splat.

**Stable rules (9.2):**

| # | Criterion | Result | Evidence |
|---|-----------|--------|----------|
| 1 | Obviously correct | PASS | Same layout cfg80211 uses for real BSS
entries |
| 2 | Fixes a real bug | PASS | Stack out-of-bounds read; KASAN reports
it and the KUnit test fails |
| 3 | Important issue | PASS (low bar) | Test correctness only, no
runtime crash |
| 4 | Small and contained | PASS | +11/-8 lines, one test file |
| 5 | No new features | PASS | None added |
| 6 | Applies to this tree | PASS | `git apply --check` is clean |

**Exception category (9.3):** this is close to a build/test fix for a
newer compiler.

## Verification
- [Phase 1] Read the commit message of a919316bbb700: only Link: and SoB
  tags.
- [Phase 2] `mlme.c:1183` and `mlme.c:1210`: confirmed the `cbss->priv`
  cast and the `bss->vht_cap_info` read. `cfg80211.h:3284`: confirmed
  `priv[]` is a flexible array, so the stack variable has no storage
  behind it.
- [Phase 3] `git log -- chan-mode.c`: the test came from b46524b57afdd
  (Feb 2025) and is in this tree. 8a673c89441d7 (`assign_bit`) is not in
  this tree (`merge-base --is-ancestor` returned 1), and the fix does
  not need it.
- [Phase 4] `b4 dig -c`, `-a` and `-m`: one v1 posting to wireless-next,
  a one-message thread, no replies, no stable nomination.
- [Phase 5] Kconfig: `MAC80211_KUNIT_TEST` defaults to
  `KUNIT_ALL_TESTS`. `mm/kasan/report.c:186`: a KASAN report fails the
  current KUnit test.
- [Phase 6] `git describe` reports v7.3.6. `git apply --check` (default
  and `-C1`) is clean.
- UNVERIFIED: whether the splat also shows up with gcc or older clang
  (the commit names clang 23 only).

This is a zero-risk fix confined to test code, for a real stack out-of-
bounds read in a test that ships in this tree. It applies cleanly and
keeps the mac80211 KUnit suite passing on KASAN builds with current
compilers.

**YES**

 net/mac80211/tests/chan-mode.c | 19 +++++++++++--------
 1 file changed, 11 insertions(+), 8 deletions(-)

diff --git a/net/mac80211/tests/chan-mode.c b/net/mac80211/tests/chan-mode.c
index ab7d38ef6a3a1..55bf4b528b639 100644
--- a/net/mac80211/tests/chan-mode.c
+++ b/net/mac80211/tests/chan-mode.c
@@ -153,8 +153,11 @@ static void test_determine_chan_mode(struct kunit *test)
 		.mode = params->conn_mode,
 		.bw_limit = params->conn_bw_limit,
 	};
-	struct cfg80211_bss cbss = {
-		.channel = &t_sdata->band_5ghz.channels[0],
+	struct {
+		struct cfg80211_bss cbss;
+		struct ieee80211_bss internal;
+	} bss = {
+		.cbss.channel = &t_sdata->band_5ghz.channels[0],
 	};
 	unsigned long userspace_selectors[BITS_TO_LONGS(128)] = {};
 	u8 bss_ies[] = {
@@ -231,18 +234,18 @@ static void test_determine_chan_mode(struct kunit *test)
 	if (params->userspace_selector)
 		set_bit(params->userspace_selector, userspace_selectors);
 
-	rcu_assign_pointer(cbss.ies,
+	rcu_assign_pointer(bss.cbss.ies,
 			   kunit_kzalloc(test,
-					 sizeof(cbss) + sizeof(bss_ies),
+					 sizeof(*bss.cbss.ies) + sizeof(bss_ies),
 					 GFP_KERNEL));
-	KUNIT_ASSERT_NOT_NULL(test, rcu_access_pointer(cbss.ies));
-	((struct cfg80211_bss_ies *)rcu_access_pointer(cbss.ies))->len = sizeof(bss_ies);
+	KUNIT_ASSERT_NOT_NULL(test, rcu_access_pointer(bss.cbss.ies));
+	((struct cfg80211_bss_ies *)rcu_access_pointer(bss.cbss.ies))->len = sizeof(bss_ies);
 
-	memcpy((void *)rcu_access_pointer(cbss.ies)->data, bss_ies,
+	memcpy((void *)rcu_access_pointer(bss.cbss.ies)->data, bss_ies,
 	       sizeof(bss_ies));
 
 	rcu_read_lock();
-	elems = ieee80211_determine_chan_mode(t_sdata->sdata, &conn, &cbss,
+	elems = ieee80211_determine_chan_mode(t_sdata->sdata, &conn, &bss.cbss,
 					      NULL, 0, &chanreq, &ap_chandef,
 					      userspace_selectors);
 	rcu_read_unlock();
-- 
2.53.0

