Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874091;
	b=i7VtFEC8xADfVGZnLlDk1yJQxf7TufNEAP5RhhcQ55js0+nP6r/kd3Hyxto8MOJ9q69s
	 ngaSqpq9jcBr2RmbjmHyhul3D3pfT4S/kfMxq4llr0EmiARi6pjy+/nrm2jbyOHfMYWVN
	 cR54efOStwgSIuDP/oxmsHxg5sKF6h7ilI1U8EHCE3X/2xYyOMeFfsz0PwjAcSDg9lUNm
	 uSPd+8ACV668G1c2Hp6Jhz4E56ZJabCGtOoik6Dnn/Y4V5UDAvF9YVSiLW7WxGsqPvJSJ
	 exAeZ+rDU2yg8tXTRwuHY9F55l6Y9gAf8AmtkXvzgixAFMLG1+35TPkLf62FcE6cUiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=j2+IWJvwMTBibr6yostd8HOawhL5s2q75koPu+L/uQ8=;
	b=pbusDo0PK0A3+xtedXP4S9R5b/vZKcKmJ7FHtPS431DUJWMOy+01vSFIbbytiNX4YVlU
	 LN/vsQlu+BmExJMzgOAZ+CaS+oAW2tjC6qvqYfc+7mvJEiwCkvkqJw1n7kIN8IXJsgkcw
	 aKeJWXsz1SkeHQqZx7992AhakXFCdaWLkCBg4S7G26Y1kbFLWuzpqFeOSSbGx9udNRb2t
	 LR/bz1P1m+WR3nkuclP8VKyqXrm61W3Gx2jo9FFAGkNndM0DReqa5CkUSKf29mONscZxg
	 OPcu5VtQT8/CggYA+weHoQv+/jCr7dzYem3RfKRnFgeLDhRqgR1Z+ndsoM3b8YQO+vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIr2iONr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E971606C89E;
	Mon, 21 Dec 2026 17:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIr2iONr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2ABF1F000DD;
	Mon, 21 Dec 2026 17:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874091;
	bh=j2+IWJvwMTBibr6yostd8HOawhL5s2q75koPu+L/uQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oIr2iONrup0JKrCsVx7nVL2xmm0b0ve7vAXf80pzzDplu7OVqrfJFC8ZBGmG9QxnL
	 8NOvNl6ODVuEKQoDx5C2v1ZmyNtdN3zNZ057FJ0IcD01MMh1s/GcsH/vEx3+7UaRaU
	 G2kNmRLFGY0MgISJu35ySmtQ02t8e8736kJ1wnqEWNGap6Cf5zxHj92bmAvou+fAnc
	 r2vGP5onwrmA35AM8ZeRzHL9l7N/dsdXCpjAsp9ZRvfGGEXgW5KeNo7MJuBPzqKoBe
	 mGA49fPzWSn6GjnNyF5FOAvx8Z4oUzchppu0vmsgl96SG7ZnH7k4+lL+1quEE5PmJV
	 KadIeizRGm6gg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hangbin Liu <liuhangbin@kylinos.cn>,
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
Subject: [PATCH AUTOSEL 7.3] selftests: fib_tests: use per-test return value in subtests
Date: Mon, 21 Dec 2026 11:56:30 -0500
Message-ID: <20261221171316.1184659-475-sashal@kernel.org>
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

From: Hangbin Liu <liuhangbin@kylinos.cn>

[ Upstream commit 4841fb8f557d090b37900f9179d3ff668f678b16 ]

fib_tests mixes use of $ret for both per-test return value and global exit
code. If an earlier subtest fails and a later function sets ret=0, the
script will exit with status 0 even though [FAIL] lines were printed.

Use RET as the per-test return value, as already defined in lib.sh. The
exit code ret will only be set in log_test().

Signed-off-by: Hangbin Liu <liuhangbin@kylinos.cn>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260930-self_fib_tests-v2-1-3053e649d341@kylinos.cn
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# fib_tests return-value fix (mainline 4841fb8f557d) for v7.3.6:
backport analysis

**Recommendation: backport, but it's borderline.** The change only
touches a selftest script, so it carries no risk to the kernel itself,
and it applies cleanly to v7.3.6. It fixes a real false-pass:
`fib_tests.sh` can exit 0 even after printing `[FAIL]`. That matters for
stable CI, which reads that exit code. Two points weigh against it. The
reviewer, Ido Schimmel, moved it from net to net-next and had the Fixes:
tag dropped. And it leaves one masking case in place.

## Phase 1: Commit message

- **1.1 Record:** prefix `selftests: fib_tests:`, verb "use". The commit
  stops the script's global exit code from being cleared by later
  subtests.
- **1.2 Record:** tags are SoB Hangbin Liu, Reviewed-by Ido Schimmel
  (NVIDIA, author of much of this test), Link to the v2 msgid, and SoB
  Jakub Kicinski. There is no Fixes:, Reported-by: or Cc: stable in the
  applied version. v1 had `Fixes: 607bd2e502f5`, `Reported-by: Sashiko`
  and a `Closes:`; all three were dropped at Ido's request.
- **1.3 Record:** the script uses `$ret` both as the per-test value and
  as the global exit code. If an early subtest fails and a later
  function sets `ret=0`, the script exits 0 after printing `[FAIL]`
  lines.
- **1.4 Record:** this is a real fix to how the test reports results. It
  is not a kernel bug fix.

## Phase 2: Diff

- **2.1 Record:** one file, `tools/testing/selftests/net/fib_tests.sh`,
  +19/−21. Functions touched: `fib_carrier_unicast_test`,
  `fib6_notify_test`, `fib_notify_test`, `check_rt_num`, `fib6_gc_test`
  (5 `log_test` calls), `fib6_ra_to_static` (2 `log_test` calls) and
  `fib6_temp_addr_renewal`. It is a surgical, test-only change.
- **2.2 Record:**
  - `fib_carrier_unicast_test`: the unconditional `ret=0` is removed. It
    used to wipe out any failure from earlier subtests.
  - The other helpers now set `RET` instead of `ret` and pass `"$RET"`
    to `log_test`.
  - Only `log_test()` writes `ret`, by setting it to 1 on failure.
- **2.3 Record:** this is a logic fix, a variable-scoping mix-up that
  hides failures in the exit status.
- **2.4 Record:** the change is obviously correct. I applied it to a
  copy of the v7.3.6 file and `bash -n` passed. Afterwards only `ret=0`
  (line 7) and `ret=1` (inside `log_test`) remain, and every `log_test
  "$RET"` comes after an assignment to `RET`.
  - **It does not fix everything.** Sashiko found that `check_rt_num`
    still resets `RET=0` when a check passes, so within one subtest a
    later passing check can hide an earlier failed one. Ido called that
    a separate, older issue and asked for a follow-up. There is none in
    mainline yet.

## Phase 3: Git history

- **3.1 Record:** the `ret` resets come from 82e45b6fd292 (Ido, 2018),
  44bd0394fe10 (2023), 3407df8dc2de (2024) and 2b9cceb061d6 (2026). All
  of them are in v7.3.6.
- **3.2 Record:** no Fixes: tag in the applied version. v1 named
  607bd2e502f5, the original fib_tests commit.
- **3.3 Record:** mainline order is ffa16b43078a ("move log_test to lib
  file") → **4841fb8f557d** → d1b6b27005b4 ("Add carrier gateway test",
  a new test that isn't needed). ffa16b43078a is **not** in this tree.
  It only swaps the body of `log_test()` for a call into lib.sh and
  doesn't touch any line this candidate changes.
- **3.4 Record:** Hangbin Liu has written many net selftest patches,
  including the prerequisite cleanup.
- **3.5 Record:** no functional dependency. The candidate uses `RET`,
  which v7.3.6's `lib.sh:29` already defines (`RET=0`), and v7.3.6's
  local `log_test` already sets `ret=1` on failure. It applies on its
  own, with a 24-line offset.

## Phase 4: Mailing list

- **4.1 Record:** b4 dig found v1 `[PATCH net]` (2026-09-29) and v2
  `[PATCH net-next v2]` (2026-09-30). v2 is what was applied. On v1, Ido
  wrote: *"Please target the patch at net-next and drop the Fixes tag.
  The patch doesn't fix a regression, nothing is failing (or passing
  when it shouldn't) because of it and it cannot be backported cleanly
  to old kernels anyway."*
- **4.2 Record:** recipients were Ido, David Ahern, the netdev
  maintainers, Shuah Khan, netdev and linux-kselftest. Ido reviewed both
  versions.
- **4.3 Record:** the bug was reported by Sashiko, an AI review bot;
  v1's Closes: link pointed at its report.
- **4.4 Record:** a single patch, not part of a series. The follow-up
  for `check_rt_num` was requested but hasn't appeared.
- **4.5 Record:** no stable discussion. A comparable fix, 1c7e736601bf
  ("selftests: netfilter: fix return value in zone subtest", where
  kselftest reported success despite a FAIL), is already in 7.3.y.

## Phase 5: Semantics

- **5.1–5.4 Record:** the script runs the default `TESTS` order in this
  tree: unregister, down, carrier, …, ipv6_notify, ipv4_notify, …,
  fib6_gc_test, …. Two concrete masking paths:
  - Any failure in "unregister" or "down" is wiped out by
    `fib_carrier_unicast_test`'s `ret=0`.
  - Any failure before `fib6_gc_test` is wiped out by the first passing
    `check_rt_num`.

  CI systems that run the kselftest net target read the exit code.
- **5.5 Record:** the same intra-subtest pattern is still in
  `check_rt_num`, as noted in 2.4.

## Phase 6: This tree (v7.3.6)

- **6.1 Record:** all the code being changed is present.
- **6.2 Record:** applies cleanly; `git apply --check` succeeds on all
  13 hunks.
- **6.3 Record:** no earlier fix for this in the tree.

## Phase 7: Subsystem

- **7.1 Record:** net selftests (IPv4/IPv6 FIB). This is not kernel
  code.
- **7.2 Record:** actively developed; 12+ recent commits.

## Phase 8: Impact and risk

- **8.1 Record:** affects anyone running net selftests against 7.3.y,
  which mainly means stable CI.
- **8.2 Record:** triggers whenever a subtest fails before a later
  subtest passes.
- **8.3 Record:** a real failure gets reported as overall success.
  Severity is MEDIUM for test infrastructure; there is no runtime impact
  on the kernel.
- **8.4 Record:** low-to-medium benefit (stable regressions in FIB can't
  hide behind a 0 exit) against essentially zero risk (a shell script,
  19/21 lines, clean apply).

## Phase 9: Synthesis

**For:**
- A real false-pass in the kselftest exit status, which stable
  validation relies on.
- Zero runtime risk, clean apply, self-consistent on v7.3.6.
- The same kind of fix is already in 7.3.y (1c7e736601bf).

**Against:**
- The reviewer had the Fixes: tag dropped and routed it to net-next as
  "not a regression".
- No kernel bug is fixed.
- One masking case remains (`check_rt_num` within a single subtest).

Ido's "cannot be backported cleanly" concern was about older kernels; it
doesn't apply to 7.3.

**Stable rules:**

| Rule | Result |
|---|---|
| 1. Obviously correct and tested | PASS (reviewed; syntax-checked on
the v7.3.6 file) |
| 2. Fixes a real bug | PASS (exit status is wrong; test-only) |
| 3. Important issue | FAIL in the strict sense, since it isn't a crash
or corruption. Selftest reporting fixes are routinely accepted. |
| 4. Small and contained | PASS (+19/−21, one script) |
| 5. No new features | PASS |
| 6. Applies to this tree | PASS |

**Exception category:** none formally. It falls under the usual practice
of taking selftest correctness fixes.

## Verification

- [Phase 1] Read the full commit message of 4841fb8f557d from
  `origin/master`. No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] `git format-patch -1 4841fb8f557d` applied to a copy of the
  HEAD file: 13/13 hunks, offset 24, `bash -n` OK. The remaining `ret=`
  lines are only line 7 and inside `log_test`; there are 11 `"$RET"`
  uses.
- [Phase 3] `git merge-base --is-ancestor ffa16b43078a HEAD` says
  absent. Its fib_tests.sh diff only replaces the `log_test()` body, so
  there's no overlap. `git blame` dates the reset lines to 2018–2026,
  all in this tree.
- [Phase 3] `grep RET lib.sh` shows `RET=0` at lib.sh:29, and this
  tree's fib_tests.sh sources lib.sh at line 6.
- [Phase 4] `b4 dig -c 4841fb8f557d -a` shows v1 for net and v2 for net-
  next. I fetched both threads with `lei`: Ido's "target net-next, drop
  Fixes" request, Sashiko's `check_rt_num` finding, and Ido's "pre-
  existing, separate patch" reply.
- [Phase 4] `git log 4841fb8f557d..origin/master` on fib_tests.sh and
  lib.sh shows only d1b6b27005b4 (new test). No `check_rt_num` follow-up
  yet.
- [Phase 5] Read the `TESTS=` order and `fib_carrier_test()`, which
  calls `fib_carrier_unicast_test` third, confirming the masking paths.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git log v7.3..HEAD --
  tools/testing/selftests/net/` shows 1c7e736601bf, the similar
  netfilter fix.
- UNVERIFIED: whether any 7.3.y CI run actually hit a masked failure.
- Not cleaned up: `/tmp/fibtests-chk` holds a patched copy of
  `fib_tests.sh` I made for the syntax check. A safety check blocked
  removing it because it's the current working directory, so you'll need
  to delete it yourself. The other scratch files are removed.

**YES**

 tools/testing/selftests/net/fib_tests.sh | 40 +++++++++++-------------
 1 file changed, 19 insertions(+), 21 deletions(-)

diff --git a/tools/testing/selftests/net/fib_tests.sh b/tools/testing/selftests/net/fib_tests.sh
index b338bfb196a27..47184d201d330 100755
--- a/tools/testing/selftests/net/fib_tests.sh
+++ b/tools/testing/selftests/net/fib_tests.sh
@@ -369,8 +369,6 @@ fib_carrier_local_test()
 
 fib_carrier_unicast_test()
 {
-	ret=0
-
 	echo
 	echo "Single path route carrier test"
 
@@ -685,12 +683,12 @@ fib6_notify_test()
 
 	err=`cat errors.txt |grep "Message too long"`
 	if [ -z "$err" ];then
-		ret=0
+		RET=0
 	else
-		ret=1
+		RET=1
 	fi
 
-	log_test $ret 0 "ipv6 route add notify"
+	log_test "$RET" 0 "ipv6 route add notify"
 
 	kill_process %%
 
@@ -732,12 +730,12 @@ fib_notify_test()
 
 	err=`cat errors.txt |grep "Message too long"`
 	if [ -z "$err" ];then
-		ret=0
+		RET=0
 	else
-		ret=1
+		RET=1
 	fi
 
-	log_test $ret 0 "ipv4 route add notify"
+	log_test "$RET" 0 "ipv4 route add notify"
 
 	kill_process %%
 
@@ -763,9 +761,9 @@ check_rt_num()
 
     if [ $num -ne $expected ]; then
 	echo "FAIL: Expected $expected routes, got $num"
-	ret=1
+	RET=1
     else
-	ret=0
+	RET=0
     fi
 }
 
@@ -812,7 +810,7 @@ fib6_gc_test()
 	sleep $GC_WAIT_TIME
 	$NS_EXEC sysctl -wq net.ipv6.route.flush=1
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
-	log_test $ret 0 "ipv6 route garbage collection"
+	log_test "$RET" 0 "ipv6 route garbage collection"
 
 	reset_dummy_10
 
@@ -830,7 +828,7 @@ fib6_gc_test()
 	# Wait for GC
 	sleep $GC_WAIT_TIME
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
-	log_test $ret 0 "ipv6 route garbage collection (with permanent routes)"
+	log_test "$RET" 0 "ipv6 route garbage collection (with permanent routes)"
 
 	reset_dummy_10
 
@@ -848,7 +846,7 @@ fib6_gc_test()
 	# Wait for GC
 	sleep $GC_WAIT_TIME
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
-	log_test $ret 0 "ipv6 route garbage collection (replace with expires)"
+	log_test "$RET" 0 "ipv6 route garbage collection (replace with expires)"
 
 	reset_dummy_10
 
@@ -868,7 +866,7 @@ fib6_gc_test()
 	# Wait for GC
 	sleep $GC_WAIT_TIME
 	check_rt_num 5 $($IP -6 route list |grep -v expires|grep 2001:20::|wc -l)
-	log_test $ret 0 "ipv6 route garbage collection (replace with permanent)"
+	log_test "$RET" 0 "ipv6 route garbage collection (replace with permanent)"
 
 	# Delete dummy_10 and remove all routes
 	$IP link del dev dummy_10
@@ -923,7 +921,7 @@ fib6_gc_test()
 	# rt6_nh_dump_exceptions() just skips expired exceptions.
 	$NS_EXEC sysctl -wq net.ipv6.route.flush=1
 	check_rt_num 0 $($IP -6 route list cache | grep 2001:10:: | wc -l)
-	log_test $ret 0 "ipv6 route garbage collection (promote to permanent routes)"
+	log_test "$RET" 0 "ipv6 route garbage collection (promote to permanent routes)"
 
 	$IP neigh del fe80:dead::3 lladdr 00:11:22:33:44:55 dev veth1 router
 	$IP link del veth1
@@ -960,7 +958,7 @@ fib6_gc_test()
 	# Wait for GC
 	sleep $GC_WAIT_TIME
 	check_rt_num 0 $($IP -6 route list |grep expires|wc -l)
-	log_test $ret 0 "ipv6 route garbage collection (RA message)"
+	log_test "$RET" 0 "ipv6 route garbage collection (RA message)"
 
 	set +e
 
@@ -1589,7 +1587,7 @@ fib6_ra_to_static()
 	# Expire is back, on-link route is now owned by RA again
 	check_rt_num 2 $($IP -6 route list |grep expires|wc -l)
 
-	log_test $ret 0 "ipv6 promote RA route to static"
+	log_test "$RET" 0 "ipv6 promote RA route to static"
 
 	# Prepare for RA route with gateway
 	$NS_EXEC sysctl -wq net.ipv6.conf.veth1.accept_ra_rt_info_max_plen=64
@@ -1606,7 +1604,7 @@ fib6_ra_to_static()
 
 	check_rt_num 2 "$($IP -6 route list | grep -c "nexthop via")"
 
-	log_test "$ret" 0 "ipv6 RA route with nexthop do not merge into ECMP with static"
+	log_test "$RET" 0 "ipv6 RA route with nexthop do not merge into ECMP with static"
 
 	set +e
 
@@ -1651,18 +1649,18 @@ fib6_temp_addr_renewal() {
 	# Restore it
 	$NS_EXEC ra6 -i veth2 -s fe80::1 -d ff02::1 -P 2001:12::/64\#LA\#3600\#3600 -e
 
-	ret=1
+	RET=1
 	for i in $(seq 1 25); do
 		sleep 1
 		num_dep="$($IP -6 addr | grep -c "temporary deprecated" || true)"
 		num_tot="$($IP -6 addr | grep -c "temporary" || true)"
 
 		if [ "$num_dep" -eq 1 ] && [ "$num_tot" -ge 2 ]; then
-			ret=0
+			RET=0
 			break
 		fi
 	done
-	log_test "$ret" 0 "IPv6 temporary address cleanly deprecated and regenerated"
+	log_test "$RET" 0 "IPv6 temporary address cleanly deprecated and regenerated"
 
 	set +e
 
-- 
2.53.0

