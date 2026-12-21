Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873918;
	b=IMqk2e/5nMYOXmqzSt0XdsH3i/9xUq9p7FJx4DBNLl+JG7cD/IMfLpT0ufyS8VEv2mZd
	 KRLj04hTwbHkPY8E72mCwADTmjJOsbvXn8oRAhClZ6Ed03LFOeWMTMbhriFr2xpJjv/o4
	 l5CbYVK5gZIKcL6BucQnhWQdI8ST26FLsjEZvBoRIapKWbhbzealYOwUB3kN0tcFmXXrQ
	 svWspX4mENtt7zm2kBYLW9GsF9xJJegRhO7p7/0JVzG3DzwsF+zX/AUuF8a7p9AnXl9N/
	 CcYQUxdrHZWEt5fTEXxJpSwd9DEjVlZEjBjnbaxfvBh3hTJDAJu1Zdi92to5REi939w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qklFzOeiDpE3t594pMYnmMJFqQzmDKTWE/kXyq9jJrY=;
	b=nWy1YEskabGrL+1MKSrwEmZNige38YIKISMUZkJ9RGfc/FHfGQ4Idjd9yFFXk+2mn+y2
	 sGB8BgQk1HfsNeyEWgtaIISronx8n6nfVnjvn+K9K0ob94V2H7mSjFp1UCPbO6L+/jZ7F
	 DrB6ErB17C8KdTilcY8fp1dGQT1AzMfCsb+mFVxYKCX53H/A3U1LIPA09CcGSpLSIwUmk
	 +oxcDQ4OfDK1fpnbDyluI14tURI5J4BJzSS+nG4e/AxW8EJRqVQBqxdzu/pN+0cw0vYxs
	 lb61kg24h9k13bFDoAQwI7DgXXk2ZUBtLyGPKvOf4u4AmWuPLj0mbXfrVvQiClNwcVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIA7zd1F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DCC2608903C;
	Mon, 21 Dec 2026 17:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dIA7zd1F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D171A1F000E7;
	Mon, 21 Dec 2026 17:25:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873917;
	bh=qklFzOeiDpE3t594pMYnmMJFqQzmDKTWE/kXyq9jJrY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dIA7zd1FOm0vMibzOq6xypZQZruE15Lt5FxoTmh7l+6vmPIqatyNDHzAePm7gzl22
	 KeKJuCAhYD7U7zdu5aux6dw2vTo+t2Q4Jfbrgyl2ZCf3Gkt9H+Yojyex/iY0FqM9/c
	 9N5GS2LJ4AJmXMILNzoabejvZDOqKxVVtphBGlESn4Mgrxx9QgsC65RzpWjLYtLTbg
	 5pF20/CbcrKDOhsnJ/uHxhggPFQKb7v5FspwZ/SZY1oeX5Ae74ljZGzdg+VnzzUT/V
	 +fEGuIWos+tn68PXJTDPjsaHXev1+Ce8F/DNUDD1GO5yZvCCQJPdDiitYyL4HD+GTb
	 gUK391l34g/9w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ido Schimmel <idosch@nvidia.com>,
	Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: netdevsim: Add FIB notification tests for nexthop objects
Date: Mon, 21 Dec 2026 11:55:03 -0500
Message-ID: <20261221171316.1184659-388-sashal@kernel.org>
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

From: Ido Schimmel <idosch@nvidia.com>

[ Upstream commit b5dc3fde8b92286a0cb06bf08e2ec0141cf867bb ]

Add IPv4 and IPv6 test cases that program a route that uses a nexthop
object and check that two notifications are emitted for it, with the
second one carrying the RTM_F_TRAP flag.

The new route_nexthop_check() helper follows the same pattern as the
existing route_{addition,deletion,replacement}_check() helpers.

Without "ipv6: Hold RCU when emitting route hardware flags
notification", the IPv6 test case passes, but triggers suspicious RCU
usage splats. The IPv4 test case is added for completeness.

Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: David Ahern <dsahern@kernel.org>
Link: https://patch.msgid.link/20261019140337.2886875-3-idosch@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished checking: the companion IPv6 fix is in this tree, the
selftest applies cleanly, and the netdevsim code path it exercises is
present. My verdict is YES: this is the regression test for a fix this
tree already carries.

## Phase 1: Commit message

- **1.1 Subject.** Record: `selftests: netdevsim:`, verb "Add". Adds
  IPv4/IPv6 tests for FIB hardware-flag notifications on routes that use
  nexthop objects.
- **1.2 Tags.** Record: SoB Ido Schimmel (author); Reviewed-by Eric
  Dumazet and David Ahern; Link to the patch.msgid of patch 3 in the
  thread (2/2 of the series); SoB Jakub Kicinski (net maintainer). It
  has no Fixes:, Reported-by: or Cc: stable tag, which is expected for
  this review.
- **1.3 Body.** Record: the test adds a route with `nhid` and checks for
  two notifications, the second carrying RTM_F_TRAP. The author says
  that without "ipv6: Hold RCU when emitting route hardware flags
  notification" the IPv6 case still passes but triggers suspicious RCU
  usage splats. The IPv4 case is there for completeness.
- **1.4 Hidden fix?** Record: no. It is a test only and changes no
  kernel code. Its value is regression coverage for its companion fix
  (patch 1/2).

## Phase 2: Diff

- **2.1 Scope.** Record: one file,
  `tools/testing/selftests/drivers/net/netdevsim/fib_notifications.sh`,
  +66/-0. It adds `route_nexthop_check()`, `ipv4_route_nexthop_test()`
  and `ipv6_route_nexthop_test()`, and puts both tests in ALL_TESTS.
- **2.2 Flow.** Record: the tests create a nexthop on dummy1, start `ip
  monitor route`, add a route with `nhid`, kill the monitor, count
  notifications with the existing `route_notify_check`, then clean up.
- **2.3 Bug category.** Record: none. It is test coverage for the fix in
  7c9cb1edaf8fd.
- **2.4 Quality and risk.** Record: it follows the existing
  `route_{addition,deletion,replacement}_check` pattern. It cannot cause
  a kernel runtime regression.

## Phase 3: Git history

- **3.1 Blame.** Record: the file comes from 19d36d2971e67 ("Add
  fib_notifications test"), extended by 9ee53e37532f0 and 46f6569cf0754
  (`kill_process`), all in this tree.
- **3.2 Fixes tag.** Record: N/A for this commit. The companion
  7c9cb1edaf8fd has `Fixes: 907eea486888` and Reported-by Sashiko.
- **3.3 Related commits.** Record: the upstream parent b5dc3fde8b922~1
  is 7c9cb1edaf8fd (patch 1/2). Its stable backport, 2c7d4e38337de, is
  in this tree: `merge-base --is-ancestor` passed, so it shipped in
  v7.3.6 or earlier.
- **3.4 Author.** Record: Ido Schimmel wrote the netdevsim FIB offload
  and notification code and this selftest.
- **3.5 Dependencies.** Record: it uses `route_notify_check`,
  `kill_process` (from `net/lib.sh`, sourced through
  `forwarding/lib.sh:132`), `$IP` and dummy1, all present here. It
  stands alone.

## Phase 4: Mailing list

- **4.1 Thread.** Record: `b4 dig` found "[PATCH net 0/2] ipv6: Fix
  suspicious RCU usage in route hardware flags notification", a v1 only,
  sent to `net` (the fixes tree). Eric Dumazet and David Ahern reviewed
  both patches, and patchwork-bot shows it applied.
- **4.2 Reviewers.** Record: the net maintainers and the IPv6 and
  nexthop experts reviewed it.
- **4.3 Bug report.** Record: no bug report applies to this patch
  itself. The fix's report came from Sashiko.
- **4.4 Series.** Record: 2/2. Patch 1/2, the kernel fix, is already in
  this tree.
- **4.5 Stable discussion.** Record: grepping the thread for stable, NAK
  or backport found nothing. No objections were raised.

## Phase 5: Code semantics

- **5.1–5.4 Paths exercised.** Record: `nsim_fib6_rt_add` calls
  `fib6_info_hw_flags_set` (`drivers/net/netdevsim/fib.c:671`) from the
  `nsim_fib_event_work` workqueue. That is the exact path the fix's
  splat came from, and it is present in this tree.
- **5.5 Similar patterns.** Record: the IPv4 equivalent
  (`fib_alias_hw_flags_set`) already holds RCU. The IPv4 test only adds
  coverage.

## Phase 6: This tree

- **6.1 Tree.** Record: `v7.3.6`. The test file exists, is listed in the
  netdevsim Makefile, and the fix it covers is present.
- **6.2 Apply.** Record: `git show b5dc3fde8b922 | git apply --check`
  returned rc=0, so it applies cleanly.
- **6.3 Existing coverage.** Record: the tree has no nexthop
  notification test today.

## Phase 7: Subsystem

- **7.1–7.2.** Record: networking selftests (netdevsim). Only test
  infrastructure is affected, so criticality is PERIPHERAL. The area is
  actively maintained.

## Phase 8: Impact and risk

- **8.1–8.3.** Record: only kselftest and CI users are affected. It adds
  regression coverage for an RCU fix already shipped in this tree, so
  with lockdep/RCU debugging enabled, a regression of that fix would
  show up.
- **8.4.** Record: the benefit is modest (test coverage that matches a
  backported fix). The kernel risk is zero. That trade-off favours
  taking it.

## Phase 9: Synthesis

- **For:**
  - It is the companion test (2/2) of a fix already in 7.3.6.
  - It applies cleanly and needs no other commits.
  - It went through net (the fixes tree) and was reviewed by Eric
    Dumazet and David Ahern.
  - It cannot affect kernel runtime.
- **Against:** it fixes no bug itself, and the IPv6 case passes even
  without the fix; the regression only shows as splats in dmesg.
- **Stable checklist:**
  1. Obviously correct: PASS.
  2. Real bug: FAIL on its own, but it is the test for a real fix
     already backported.
  3. Important issue: N/A (test only).
  4. Small and contained: PASS (+66 lines).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **Exception category:** selftests that accompany a fix already in the
  stable tree, which stable routinely takes.
- **Decision:** keeping the tree's selftests in step with the fix it
  carries is worthwhile and carries no risk.

## Verification
- [Phase 1] Read the commit message and tags; confirmed it is patch 2/2
  of a net series.
- [Phase 3] `git describe HEAD` gave v7.3.6. `git log` on the test file
  found 19d36d2971e67, 9ee53e37532f0 and 46f6569cf0754.
- [Phase 3] Found upstream commit b5dc3fde8b922; its parent is
  7c9cb1edaf8fd. The backport 2c7d4e38337de is an ancestor of HEAD, and
  its message carries `Fixes: 907eea486888` and Reported-by Sashiko.
- [Phase 4] `b4 dig -a`: only v1 exists. `b4 dig -m` produced the
  thread, which has review replies from Eric Dumazet and David Ahern and
  the patchwork-bot "applied" mail. No stable, NAK or backport remarks.
- [Phase 5] `fib6_info_hw_flags_set` is called at
  `drivers/net/netdevsim/fib.c:671` in this tree.
- [Phase 6] `git apply --check` returned rc=0. `kill_process` is defined
  at `tools/testing/selftests/net/lib.sh:555` and reachable via
  `forwarding/lib.sh:132`. `fib_notifications.sh` is in the netdevsim
  Makefile.
- Not run: I did not execute the test in a VM on this tree.

**YES**

 .../net/netdevsim/fib_notifications.sh        | 66 +++++++++++++++++++
 1 file changed, 66 insertions(+)

diff --git a/tools/testing/selftests/drivers/net/netdevsim/fib_notifications.sh b/tools/testing/selftests/drivers/net/netdevsim/fib_notifications.sh
index 9896580c3d858..c49d6deb621a0 100755
--- a/tools/testing/selftests/drivers/net/netdevsim/fib_notifications.sh
+++ b/tools/testing/selftests/drivers/net/netdevsim/fib_notifications.sh
@@ -8,10 +8,12 @@ ALL_TESTS="
 	ipv4_route_deletion_test
 	ipv4_route_replacement_test
 	ipv4_route_offload_failed_test
+	ipv4_route_nexthop_test
 	ipv6_route_addition_test
 	ipv6_route_deletion_test
 	ipv6_route_replacement_test
 	ipv6_route_offload_failed_test
+	ipv6_route_nexthop_test
 "
 
 NETDEVSIM_PATH=/sys/bus/netdevsim/
@@ -269,6 +271,50 @@ ipv4_route_offload_failed_test()
 	log_test "IPv4 route offload failed"
 }
 
+route_nexthop_check()
+{
+	local ip=$1; shift
+	local route=$1; shift
+	local nhid=$1; shift
+	local expected_num_notifications=$1; shift
+	local outfile
+
+	ip netns exec testns1 sysctl -qw net.$ip.fib_notify_on_flag_change=1
+
+	outfile=$(mktemp)
+
+	$IP monitor route &> $outfile &
+	sleep 1
+	$IP route add $route nhid $nhid
+	sleep 1
+	kill_process %%
+
+	route_notify_check $outfile $expected_num_notifications
+	rm -f $outfile
+
+	$IP route del $route nhid $nhid
+}
+
+ipv4_route_nexthop_test()
+{
+	RET=0
+
+	local ip="ipv4"
+	local route=192.0.2.0/24
+	local nhid=1
+
+	$IP -4 nexthop add id $nhid dev dummy1
+
+	# Make sure two notifications will be emitted for a programmed route
+	# that uses a nexthop object.
+	local expected_num_notifications=2
+	route_nexthop_check $ip $route $nhid $expected_num_notifications
+
+	$IP nexthop del id $nhid
+
+	log_test "IPv4 route with nexthop object"
+}
+
 ipv6_route_addition_test()
 {
 	RET=0
@@ -385,6 +431,26 @@ ipv6_route_offload_failed_test()
 	log_test "IPv6 route offload failed"
 }
 
+ipv6_route_nexthop_test()
+{
+	RET=0
+
+	local ip="ipv6"
+	local route=2001:db8:1::/64
+	local nhid=1
+
+	$IP -6 nexthop add id $nhid dev dummy1
+
+	# Make sure two notifications will be emitted for a programmed route
+	# that uses a nexthop object.
+	local expected_num_notifications=2
+	route_nexthop_check $ip $route $nhid $expected_num_notifications
+
+	$IP nexthop del id $nhid
+
+	log_test "IPv6 route with nexthop object"
+}
+
 setup_prepare()
 {
 	modprobe netdevsim &> /dev/null
-- 
2.53.0

