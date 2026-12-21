Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873536;
	b=1d8j10D+PLCIWXQ3T1G2ib0exvnXnpaswpHOR4+bnpCWTxUDhdaStot3KEu1EHicSwbs
	 VO+DkO0IPi77wIsRaNJKQO/TvcGR3twPYMwINH+K2CollSLZnn2bHLCBds7jiq+GrVHU2
	 MdNw/uNgpcl4bU8e/5YklHxT5tvPrEaVBpR23O2R964rnwSvYD8CIvSoBMizh8kzwJefN
	 erDk1yHlQQXbx2Q9vVuovgFYIefhwz6CZSbLOR8bWuFTAzC9DFbdDCafjksqn/xgVd3Ie
	 gUHliUowUghTQlsRmCNt+6D38ofpYEZEZBSk+LGOwqWqz8q7SQ9ZhLTfcygASDbLUHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=j9aK5bf1p5svZkdMUb6oO7eqDZGmhJas8XrlVpJ7URE=;
	b=DmTWAuIrjp0m9LJM0CiRDXmI5IvUIYtL3nIoWZMFBh9nt+KTVmQl/h6zbUuA4bs5VZxy
	 ozhre9gIFk0l6fqrwEWYKytEHqO45hwdxgFscn14FRDYleZ8d1qGt6yQrP6o6m6P21Kw0
	 Yx6TONV2vPYq5dLCiPDtRyPoz6JG4bswxiY7Eed8rVbff2kKdA0OfpIVNMfcnwwHcV5xv
	 PCE8m63Ne5J0TNjF3QhS07TgahzqNBFOxEglwnZYAhSMJvnoopHH82dDvSqJxfNSwQoHK
	 KLKw5Eq7xYOoN9ZuMdW600dT6Vdh6ZhRbkxJAmUpR+2fzdEc5ySoT62N6uoPSLtTgEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=js4vhjZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83597607541B;
	Mon, 21 Dec 2026 17:18:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=js4vhjZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EB8F1F008B5;
	Mon, 21 Dec 2026 17:18:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873536;
	bh=j9aK5bf1p5svZkdMUb6oO7eqDZGmhJas8XrlVpJ7URE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=js4vhjZ5S+uVl/ko1OHiuESIq0F5SIzOeEz6x1+jKtH/VjWJ5+l//E18Zpgzel+HB
	 GD3l3Atp7G5ONltGSBa1JrHmuCoSMPB4Z2Kd64hRELALnlaBvCmyYpwVU1spziBXdG
	 MHwSvdALK+dpT278z0mzue/oljtc4EGdMcUWkIv+WXjKL8jdr5e7vHIGW//KdK55Nh
	 WILQe4M7LLLPk/ZugBM+C7OM6zg9EYjaoIu/14oCYUWDBHOUCXeHelM95TsiKx4Jh1
	 CRenHARr50dAz90BXr4bEuc5ltF9PNKFpalxkkIkTa8zq4mxOWoxoHr5Gg0RNRQMjO
	 qluuD0Lm4FNZA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jin Li <jinli@lanxincomputing.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: net: forwarding: bridge_vlan_mcast: Allow default startup query interval to vary by HZ
Date: Mon, 21 Dec 2026 11:51:38 -0500
Message-ID: <20261221171316.1184659-183-sashal@kernel.org>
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

From: Jin Li <jinli@lanxincomputing.com>

[ Upstream commit 9e2ba4a17735de011acf3ba3f6af977d29da5ff4 ]

The mcast_startup_query_interval default value is calculated as
125 * HZ / 4. With CONFIG_HZ=250, this results in 3124 instead of
3125 due to integer truncation. The test currently hardcodes 3125,
which fails on kernels built with CONFIG_HZ=250.

Allow a +/- 1 tolerance for the default value check to account for
this rounding, while still catching genuine regressions in the
default value.

Signed-off-by: Jin Li <jinli@lanxincomputing.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20261022103023.834927-1-jinli@lanxincomputing.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6 (YES). It changes only the
selftest, it fixes a test failure on every kernel built with
`CONFIG_HZ=250`, and it applies cleanly.

## Phase 1: Commit message

- **1.1 Subject.** Record: [selftests: net: forwarding:
  bridge_vlan_mcast] [Allow] the default `mcast_startup_query_interval`
  check to vary with HZ, which fixes a false failure in the test.
- **1.2 Tags.** Record: Signed-off-by Jin Li (the author); Reviewed-by
  Ido Schimmel (bridge/forwarding selftest reviewer); Link to
  patch.msgid.link 20261022103023.834927-1-jinli@lanxincomputing.com;
  Signed-off-by Jakub Kicinski (netdev maintainer). There are no Fixes:,
  Reported-by:, Tested-by: or Cc: stable tags.
- **1.3 Body.** Record: the kernel's default is `125 * HZ / 4` jiffies,
  and it is reported in USER_HZ clock ticks. With HZ=250 the value comes
  out as 3124, but the test hardcodes 3125, so it fails on every HZ=250
  kernel. The fix accepts 3124 to 3126.
- **1.4 Hidden fix?** Record: it isn't hidden. It openly fixes a false
  failure in the test. The kernel is correct; the test's expected value
  is wrong.

## Phase 2: Diff analysis

- **2.1 Scope.** Record: one file,
  `tools/testing/selftests/net/forwarding/bridge_vlan_mcast.sh`, +2/-1,
  in `vlmc_startup_query_test()`. Test-only, surgical.
- **2.2 Flow.** Record: the jq filter `== 3125` becomes `>= 3124 and <=
  3126`. Nothing else changes. The later steps still set the interval to
  100 and then restore 3125 explicitly (line 411).
- **2.3 Mechanism.** Record: the expected test value ignored integer
  truncation. I worked it through with the tree's
  `jiffies_to_clock_t()`. With HZ=250, `TICK_NSEC %
  (NSEC_PER_SEC/USER_HZ)` is not 0, so it uses `div_u64(7812 * 4000000,
  10000000)`, which gives 3124. With HZ=100, 300 or 1000 the result is
  3125.
- **2.4 Quality.** Record: obviously correct, and the window is still
  tight enough to catch real regressions. It has no effect on the kernel
  at runtime.

## Phase 3: Git history

- **3.1 Blame.** Record: lines 383–388 come from bdf1b2c05e09b2 (Nikolay
  Aleksandrov, 2021-11, first released in v5.17). The `125 * HZ / 4`
  default dates from eb1d16414339 (original bridge multicast code). So
  the test has failed on HZ=250 since v5.17.
- **3.2 Fixes: tag.** Record: none. The effective origin is
  bdf1b2c05e09b2, and it is in this tree.
- **3.3 File history.** Record: recent changes to the file
  (ae743a8ca8dbd, 529dbe762de03, efaa71faf2123, and others) don't touch
  these lines. The patch is standalone, not part of a series.
- **3.4 Author.** Record: Jin Li is an occasional contributor. The patch
  was reviewed by Ido Schimmel, who effectively maintains these tests.
- **3.5 Dependencies.** Record: none. The patch only edits a jq
  expression.

## Phase 4: Mailing list

- **4.1 Discussion.** Record: `b4 dig -a` found v1 (2026-10-09) and v2
  (2026-10-22, net-next); the applied version is v2. On v1, Ido asked
  for the `[PATCH net-next]` prefix "given that this never worked" and
  for tab-folded indentation, and v2 made those changes. On v2, Ido gave
  his Reviewed-by. The patchwork bot confirmed it was applied.
- **4.2 Reviewers.** Record: the netdev maintainers, Shuah Khan, netdev
  and linux-kselftest were all on Cc.
- **4.3 Bug report.** Record: no separate report exists; the author hit
  the failure directly.
- **4.4 Related patches.** Record: none; this is a single patch.
- **4.5 Stable discussion.** Record: none found. Ido routed it to net-
  next because the test never passed on HZ=250, which is netdev's net vs
  net-next policy. Nobody raised a stable objection.

## Phase 5: Code semantics

- **5.1–5.4 Reachability.** Record: the default is set at
  `net/bridge/br_multicast.c:4196` (`125 * HZ / 4`) and reported through
  `jiffies_to_clock_t()` in `br_vlan_options.c:441`. The patch only
  affects how the test reads that value; no kernel code path changes.
- **5.5 Similar patterns.** Record: only line 386 checks a hardcoded HZ-
  dependent default in this file.

## Phase 6: Local tree

- **6.1 Code present?** Record: the tree is v7.3.6 and contains the
  hardcoded `== 3125` at line 386. 9e2ba4a17735d is not an ancestor of
  HEAD.
- **6.2 Apply.** Record: `git apply --check` of the upstream patch
  succeeds, so it applies cleanly.
- **6.3 Related fixes.** Record: none are already in the tree.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: net selftests (bridge VLAN multicast).
  PERIPHERAL as far as runtime is concerned, but these tests are part of
  stable validation.
- **7.2 Activity.** Record: the file is actively maintained.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: anyone running net forwarding
  selftests on a kernel built with `CONFIG_HZ=250`. That is the Kconfig
  default HZ, so it covers many distro builds and the CI systems that
  test stable.
- **8.2 Trigger.** Record: deterministic. The test fails on every run on
  an HZ=250 kernel.
- **8.3 Severity.** Record: LOW to MEDIUM. It is a false test failure
  with no kernel misbehavior, but it adds noise to stable test results
  and can hide real regressions.
- **8.4 Risk and benefit.** Record: the risk is essentially zero (a
  2-line change to a test). The benefit is that a persistent false
  failure disappears from stable validation. The trade-off clearly
  favors backporting.

## Phase 9: Synthesis

- **For:** it fixes a deterministic false failure on a very common
  configuration, it's tiny and obviously correct, the right reviewer
  approved it, it applies cleanly, and it can't cause a runtime
  regression. Stable trees regularly take selftest fixes like this.
- **Against:** no runtime bug is fixed, and the maintainer called it
  net-next material because the test "never worked" (a netdev policy
  call, not a stable NAK).
- **Stable rules checklist:**
  1. Obviously correct and tested: PASS.
  2. Real bug: PASS. The selftest is wrong on HZ=250.
  3. Important: PASS, under the test-fix category. It isn't a runtime
     fix, but it keeps stable validation reliable.
  4. Small: PASS (+2/-1).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** test-only fix, the same zero-risk kind as a
  build or documentation fix.

## Verification

- [Phase 1] Parsed the tags in `git show 9e2ba4a17735d`: Reviewed-by Ido
  Schimmel, SoB Kuba, Link present, no Reported-by or Fixes.
- [Phase 2] Checked `jiffies_to_clock_t()` in `kernel/time/time.c`: with
  HZ=250 it takes the `div_u64` branch, and 7812 jiffies give 3124.
- [Phase 2] `net/bridge/br_multicast.c:4196` contains `125 * HZ / 4`;
  `br_vlan_options.c:441` reports the value with `jiffies_to_clock_t`.
- [Phase 3] `git blame` puts lines 383–388 in bdf1b2c05e09b2 (2021-11,
  first in a v5.17 merge).
- [Phase 3] `git log -S` traces the `125 * HZ / 4` default to
  eb1d16414339.
- [Phase 4] `b4 dig -a` found v1 (10-09) and v2 (10-22); v2 was applied.
- [Phase 4] Read the thread mbox: Ido's v1 review asked for net-next
  ("never worked") and indentation fixes, and he gave Reviewed-by on v2.
  No NAKs.
- [Phase 6] `git describe` is v7.3.6. 9e2ba4a17735d is not an ancestor
  of HEAD, and `git apply --check` succeeds.
- UNVERIFIED: I didn't check whether a specific CI system (LKFT,
  KernelCI) actually reports this failure on stable.

This is a tiny, zero-risk selftest fix for a failure that happens every
time on `CONFIG_HZ=250` kernels, and it applies cleanly to this tree.

**YES**

 tools/testing/selftests/net/forwarding/bridge_vlan_mcast.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/forwarding/bridge_vlan_mcast.sh b/tools/testing/selftests/net/forwarding/bridge_vlan_mcast.sh
index c4cd2078a8db7..c07c2af5df943 100755
--- a/tools/testing/selftests/net/forwarding/bridge_vlan_mcast.sh
+++ b/tools/testing/selftests/net/forwarding/bridge_vlan_mcast.sh
@@ -383,7 +383,8 @@ vlmc_startup_query_test()
 
 	echo -n $goutput |
 		jq -e ".[].vlans[] | select(.vlan == 10 and \
-					    .mcast_startup_query_interval == 3125) " &>/dev/null
+					    .mcast_startup_query_interval >= 3124 and \
+					    .mcast_startup_query_interval <= 3126) " &>/dev/null
 	check_err $? "Wrong default mcast_startup_query_interval global vlan option value"
 	log_test "Vlan mcast_startup_query_interval global option default value"
 
-- 
2.53.0

