Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873574;
	b=ZrccCTVZeOnT9ZZ/8RpHtf+6JdchirA040U7/lB5kUJJB145J2wzsdCQICnzh+dMNHwd
	 wj1AbB3swGUEfvNxNvWmD8LmRTWyHgRY/RID5F8FjYqumJCedObwXAO0/Kr+v0yihZ4W1
	 /mUijvO83MWnkHol82F+zx/MZ0uvzCS/lanIru7t2nz2qvx+XcCiD2foE7CPrB/cLpBbT
	 bAaoQOr0Fc9/NaAJ+weqZWYj7Qx2wOumrKJw2Zzm6g2tGi8xbd9RnvovYA53Z/8WMDOSw
	 UY7lmiyxfIAYNCXj8LuTBb4Nbsdmjwa8QVPVnAeBG9+xZHKb5ROGOUwvKeDnvW+bzMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hOLUWZ/w18jTVp6GSIzN0AV8c/qnl8zvotGx+jfDVYM=;
	b=43sumA+Ii3TdkLZJIX+v5hsWTbQZf5ONdjqJaRTIEnmRkX9EOJvn31YVF8CFz1bqoGHN
	 DxxbB/4WeMXhPuu3qxjgK1NlHND5CEZNElclcFn/49Qf8zWtUjg7GyjWih9kxlEE/S+xa
	 9yPrNZ9dmCCf434LFJIvYvv9IYdgK0jj7awVfFBA3VYdSy/mml8GkFC/Xc8kQN5/W74oi
	 UfOIQRa5sEYQq+WhU+nsry1MsHqenG8H9oH2284Xej2/+z9WdxJqhOioR/ZSokKwHO1Ca
	 LNfpsN/OMFaB7xU/vaf+cDlLgquNj1hFRWaHzzEi8QI4lOQfTjWF5zeWweqxwv3X/qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VElwmYS+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BEF56077796;
	Mon, 21 Dec 2026 17:19:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VElwmYS+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C24C1F000E8;
	Mon, 21 Dec 2026 17:19:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873574;
	bh=hOLUWZ/w18jTVp6GSIzN0AV8c/qnl8zvotGx+jfDVYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VElwmYS+hIZlKeDKs7i6+I0j2Hh8g57jtpurKv0r8k6T1tYjE6KcIk0i6ccl/D8Uy
	 lucUMpi7WRiiOhQTm8wjTrzJQBSYYVP3/Hzt6nRG7Ll2ZW8ZxqDAi6Z9JupiS6LtUS
	 K6nzzjrH6mtjHz1YuJW4SgsywHycApgEefEgBSa7PQL1bnS8op0w7lWUt5xh66Yks9
	 MLR3I9QPez7OtE9C49jvbzZ16ru96TxUFN+Hh9U9jxYEW0VWJNwk4Bkz+H7pZXUgwe
	 FrGsszkwO8iTIU/GT88bVFXQBSo01HHM1eQYyo3L4wcaiJb69zCOn8syI3TdHxH+fY
	 Vg2aZbGQESomA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests: icmp_redirect: remove xfail support
Date: Mon, 21 Dec 2026 11:51:57 -0500
Message-ID: <20261221171316.1184659-202-sashal@kernel.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit b5a252adbe4a7c611c8a131383f278852a2773d2 ]

Commit 0a36a75c6818 ("selftests: icmp_redirect: support expected failures")
added xfail support to icmp_redirect.sh because the test "IPv6: mtu
exception plus redirect" was failing at the time due to a perceived
kernel bug described in commit 99513cfa16c6 ("selftest: Fixes for
icmp_redirect test").

However, commit 0e02bf5de46a ("selftests: icmp_redirect: IPv6 PMTU info
should be cleared after redirect") subsequently fixed the test logic:
after redirecting to a new path, the old PMTU information should indeed
be cleared, so the test was adjusted to verify the redirect without the
old PMTU.

Since that fix, the test has been passing and is no longer expected to
fail.

Leaving xfail=1 in log_test() for all IPv6 tests was not only obsolete,
but had the undesirable side effect of masking any future IPv6 failure
as XFAIL instead of FAIL. Furthermore, commit 3748939bce3f ("selftests:
icmp_redirect: pass xfail=0 to log_test()") had to work around a bash
syntax error caused by the empty xfail argument on IPv4 tests.

Remove the obsolete xfail support from log_test() and restore standard
pass/fail reporting across all tests.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Link: https://patch.msgid.link/20260908091327.349091-1-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b5a252adbe4a` to the checked-out v7.3.6 tree.** I verified
that when an IPv6 route incorrectly retains its old path MTU after a
redirect, the local selftest prints `[XFAIL]`, counts zero failures, and
exits `0`. The kselftest runner records that as a pass. With the
candidate, the same input produces `[FAIL]`, counts one failure, and
exits `1`. The patch applies cleanly and changes only the selftest.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `selftests: icmp_redirect` · `remove` · Restore ordinary
pass/fail reporting by removing the obsolete expected-failure branch. |
| 1.2 Tags | `Signed-off-by: Eric Dumazet <edumazet@google.com>`;
`Reviewed-by: Ido Schimmel <idosch@nvidia.com>`; `Link:` to the v2
submission; `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. No
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
[Linked submission](https://patch.msgid.link/20260908091327.349091-1-
edumazet@google.com) |
| 1.3 Body | The exception was intended for one IPv6 case, “mtu
exception plus redirect.” Commit `0e02bf5de46a` corrected that case to
require the old path MTU to disappear. The script continued accepting
status `1` for every IPv6 route assertion. The message gives no affected
release range or crash report. |
| 1.4 Hidden fix | This is a test correctness fix. Removing the branch
changes the process exit status on a genuine assertion failure, which
changes the result seen by automated test runners. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`tools/testing/selftests/net/icmp_redirect.sh`, with 2 insertions and 8
deletions. The edits touch `log_test()`, two calls in
`check_exception()`, and top-level counter initialization and reporting.
|
| 2.2 Hunk behavior | `log_test()` drops its fourth argument and the
XFAIL branch. The IPv4 call drops its redundant `0`; the IPv6 call drops
its `1`. The final two hunks remove `nxfail=0` and the `Tests xfailed`
summary. |
| 2.3 Mechanism | A route-output `grep` returns `1` on a mismatch. The
old IPv6 call classified that value as expected and bypassed `ret=1` and
`nfail++`. The candidate sends the mismatch through the existing failure
branch. |
| 2.4 Quality | The patch leaves the route queries, match expressions,
and network setup intact. Its observable effects are failure
classification, the exit status, the failed-test count, and activation
of the existing pause-on-failure option for these failures. Regression
risk is low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `0a36a75c6818` introduced both the XFAIL branch and the
`1` at the common IPv6 call site. Ancestry checks place its first
mainline release at v5.14 and confirm it is in local `HEAD`. |
| 3.2 Introducing commit | The candidate has no `Fixes` trailer. I
followed its four explicit references. `99513cfa16c6` documented the
original failure, `0a36a75c6818` added XFAIL, `0e02bf5de46a` corrected
the PMTU expectation, and `3748939bce3f` supplied the IPv4 fourth
argument to avoid a shell diagnostic. All four are ancestors of `HEAD`.
|
| 3.3 File history | Subsequent changes converted the test to unique
namespaces (`c1516b3563ac`) and removed redundant `rp_filter`
configuration (`50ad88d57631`). The common IPv6 XFAIL call survived
both. |
| 3.4 Author | The local `MAINTAINERS` lists Eric Dumazet and Jakub
Kicinski under networking and Ido Schimmel under IPv4/IPv6. Dumazet’s
path-limited history includes other network selftests, including PMTU
exception coverage in `e5c8e301b497`. |
| 3.5 Dependencies | The relevant prerequisite is the corrected IPv6
expectation in `0e02bf5de46a`, present in the checkout. The candidate
needs no companion patch or kernel networking change. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4` located v1 and v2. Both have the
same patch ID. V1 reports **40 passed, 0 failed**. Schimmel reviewed the
change and questioned v1’s attribution to a later UDP/RAW socket fix.
Dumazet corrected the changelog in v2. I found no objection to the code
or stable nomination in either thread. [V1 and test results](https://lor
e.kernel.org/netdev/20260907132423.3353361-1-edumazet@google.com/) · [Re
view](https://lore.kernel.org/netdev/20260907153733.GA755346@shredder/)
· [V2](https://lore.kernel.org/netdev/20260908091327.349091-1-
edumazet@google.com/) |
| 4.2 Recipients | `b4 dig -w` confirmed that netdev, Schimmel, David
Ahern, David Miller, Kicinski, Paolo Abeni, and Simon Horman were
included. Schimmel supplied the review. |
| 4.3 Bug report | Ahern’s original submission records failures in the
plain and VRF variants of “mtu exception plus redirect.” The subsequent
PMTU correction explains the intended result. I found no report
identifying a particular deployed kernel regression missed by the stale
XFAIL, and no affected-user count. [Original report](https://lore.kernel
.org/netdev/20190524233707.19509-1-dsahern@kernel.org/) |
| 4.4 Series | Both revisions were single patches. Hangbin Liu said he
would rebase his own `log_test()` cleanup on this change, placing that
work downstream of the candidate. [Follow-
up](https://lore.kernel.org/netdev/ap91kK58_DL2P9DH@fedora/) |
| 4.5 Stable history | Targeted stable-list searches found historical
postings of the PMTU correction and the IPv4 argument workaround. I
found no stable-specific nomination or objection for this candidate in
those results. [PMTU correction](https://lore.kernel.org/stable/20210726
153847.101750697@linuxfoundation.org/) · [IPv4 workaround](https://lore.
kernel.org/stable/20211220143042.254284802@linuxfoundation.org/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `log_test()` and `check_exception()` are the only
modified functions. |
| 5.2 Callers | `check_exception()` contains both calls to `log_test()`.
`do_test()` calls `check_exception()` at five checkpoints. Main runs
legacy routing with and without VRF, then both nexthop-object variants
when supported. |
| 5.3 Callees | `check_exception()` queries routes with `ip` and matches
the output with `grep`. `log_test()` consumes the match status, prints
the result, and updates counters and `ret`. The script ends with `exit
$ret`. |
| 5.4 Reachability | The net selftests Makefile registers the script in
`TEST_PROGS`. The kselftest runner uses the process exit status. An
isolated IPv6 assertion failure can therefore produce a passing result
for the entire script. [Test registration](/home/sasha/linux-
cve/tools/testing/selftests/net/Makefile:50) ·
[Runner](/home/sasha/linux-
cve/tools/testing/selftests/kselftest/runner.sh:142) |
| 5.5 Similar patterns | The neighboring `fib_tests.sh` logger already
sets `ret=1` and increments `nfail` on an unexpected result. A search
under the net selftests found `nxfail` only in `icmp_redirect.sh`.
[Sibling logger](/home/sasha/linux-
cve/tools/testing/selftests/net/fib_tests.sh:25) |

### Phase 6 — Local tree applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The checkout contains both the corrected PMTU assertion
and the fourth argument that masks its failure. [Local assertion and
logger call](/home/sasha/linux-
cve/tools/testing/selftests/net/icmp_redirect.sh:308) |
| 6.2 Application | The working file, the `HEAD` blob, and the
candidate’s parent blob all match `b13c89a99ecb`. `git apply --check
--verbose` succeeded. No backport adjustment is needed. |
| 6.3 Equivalent fixes | The file history and direct execution both
confirm the false pass persists. The earlier IPv4 workaround and IPv6
PMTU correction addressed different parts of the script. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for networking regression testing. The
changed file is a userspace kselftest for IPv4/IPv6 redirect and PMTU
behavior. Its direct impact is on test results. |
| 7.2 Activity | The local 20-entry net-selftest history shows active
maintenance, including a November 2026 subtest return-value fix
(`1c7e736601bf`). This script’s most recent local change was in May
2025. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers, stable testers, and CI systems running
`net/icmp_redirect.sh`. |
| 8.2 Trigger | An IPv6 route assertion returns `1`. The reporting error
is deterministic. The complete network test creates four namespaces and
configures links and routes, requiring network setup privileges; the
reporting path can be exercised unprivileged with controlled route
output. |
| 8.3 Severity | **MEDIUM**. A failed IPv6 routing assertion can yield a
successful test-program exit. No production crash, corruption, or
security impact was established. |
| 8.4 Trade-off | The benefit is restoring failure detection at all five
IPv6 checkpoints in each routing mode. The risk is low because only
result handling changes. Both the passing control and the IPv4 failure
control retained their exit statuses. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the demonstrated false
pass, the presence of the PMTU prerequisite, the clean application, the
reviewer’s endorsement, and the author’s successful full run. The
limitation is scope: the benefit accrues to users of the selftest. I
independently tested the reporting path with controlled route output. A
live namespace run on this exact kernel remains unverified.

**9.2 Record:** The six requested criteria, assessed against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9), are:

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Identical v1/v2 patch IDs, 40
passing tests reported by the author, and a locally verified failure
case. |
| Fixes a real user-visible bug | PASS | A failed IPv6 assertion
produced exit `0` and zero failures. |
| Important issue | PASS | A false success defeats the regression check.
This meets the documented provision for consequential correctness
issues, at medium severity. |
| Small and contained | PASS | One shell script, 2 insertions and 8
deletions. |
| No new feature or API | PASS | Removes obsolete test-result handling.
|
| Applies to the local tree | PASS | Exact parent blob match and
successful apply check. |

**9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
documentation exception applies.

**9.4 Record:** The false pass is reproducible in v7.3.6, and the
candidate corrects it without changing the routing behavior under test.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject with path-limited Git history. Read the
upstream commit object, complete message, and trailers; the v2 message
ID matches the supplied link. |
| 2 | Inspected `git show --numstat --patch` and every hunk. Confirmed
one file, two modified functions, and the two top-level counter edits. |
| 3 | Ran line-limited `git blame`, inspected all four referenced
commits, checked ancestry with `git merge-base --is-ancestor`, and
searched file and author history. The XFAIL introduction is absent from
v5.13, present at v5.14-rc1, and present in `HEAD`. Checked maintainer
roles against the local `MAINTAINERS`. |
| 4 | Ran `b4 dig` with the commit, revision, recipient, and mbox
options. Read both threads and compared their `git patch-id --stable`
results. Queried the stable archive by subject terms and commit ID.
Direct web fetches were inaccessible, and some historical queries
returned HTTP 503; exact-message `lei` queries recovered the 2019 and
2021 discussions. |
| 5 | With semcode unavailable, used `git grep` and read both functions,
their callers, the Makefile registration, the kselftest runner, its
status constants, and the sibling logger. Confirmed the runner maps exit
`0` to pass. |
| 6 | Checked `git describe HEAD`, `git rev-parse HEAD`, the Makefile
version fields, file history, blob identities, and `git apply --check
--verbose`. All identify the expected v7.3.6 preimage. |
| 7 | Read the latest 20 path-limited commits under
`tools/testing/selftests/net` and compared them with the individual
script history. |
| 8 | Ran `bash -n` on both script versions. Exercised their actual
`check_exception()`, `log_test()`, counters, and exit code with
controlled `ip` output. A valid route exited `0` in both; an IPv4
mismatch exited `1` in both; stale IPv6 PMTU changed from `[XFAIL]`/`0`
to `[FAIL]`/`1`. The local process had no effective capabilities, so the
full privileged topology run is **unverified locally**. |
| 9 | Compared the observed behavior, diff size, test evidence, and
application result against the checkout’s `Documentation/process/stable-
kernel-rules.rst`. No claim about a missed production incident is needed
for the decision. |

**YES**

 tools/testing/selftests/net/icmp_redirect.sh | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/tools/testing/selftests/net/icmp_redirect.sh b/tools/testing/selftests/net/icmp_redirect.sh
index b13c89a99ecba..35357d02e823b 100755
--- a/tools/testing/selftests/net/icmp_redirect.sh
+++ b/tools/testing/selftests/net/icmp_redirect.sh
@@ -64,14 +64,10 @@ log_test()
 	local rc=$1
 	local expected=$2
 	local msg="$3"
-	local xfail=$4
 
 	if [ ${rc} -eq ${expected} ]; then
 		printf "TEST: %-60s  [ OK ]\n" "${msg}"
 		nsuccess=$((nsuccess+1))
-	elif [ ${rc} -eq ${xfail} ]; then
-		printf "TEST: %-60s  [XFAIL]\n" "${msg}"
-		nxfail=$((nxfail+1))
 	else
 		ret=1
 		nfail=$((nfail+1))
@@ -303,7 +299,7 @@ check_exception()
 		ip -netns $h1 ro get ${H1_VRF_ARG} ${H2_N2_IP} | \
 		grep -E -v 'mtu|redirected' | grep -q "cache"
 	fi
-	log_test $? 0 "IPv4: ${desc}" 0
+	log_test $? 0 "IPv4: ${desc}"
 
 	# No PMTU info for test "redirect" and "mtu exception plus redirect"
 	if [ "$with_redirect" = "yes" ] && [ "$desc" != "redirect exception plus mtu" ]; then
@@ -319,7 +315,7 @@ check_exception()
 		ip -netns $h1 -6 ro get ${H1_VRF_ARG} ${H2_N2_IP6} | \
 		grep -v "mtu" | grep -q "${R1_LLADDR}"
 	fi
-	log_test $? 0 "IPv6: ${desc}" 1
+	log_test $? 0 "IPv6: ${desc}"
 }
 
 run_ping()
@@ -485,7 +481,6 @@ which ping6 > /dev/null 2>&1 && ping6=$(which ping6) || ping6=$(which ping)
 ret=0
 nsuccess=0
 nfail=0
-nxfail=0
 
 while getopts :pv o
 do
@@ -530,6 +525,5 @@ fi
 
 printf "\nTests passed: %3d\n" ${nsuccess}
 printf "Tests failed: %3d\n"   ${nfail}
-printf "Tests xfailed: %3d\n"  ${nxfail}
 
 exit $ret
-- 
2.53.0

