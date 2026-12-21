Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873668;
	b=hIXC+r3+CWtLyK7pYRsKVPvDOkwPOU+nnW1j8yJJut9SRCEaBtPavjiBUkBdpNclkU4z
	 z+85yfN5h4w8UzpJczT34pyandepH17DGfMO80lNOqwdn1QINe1YiJ4lm+ZoCHaHsLIaG
	 RihNVmHC/+3SxaRkDGr9nS/BdYH1KoKbUDrbG2m753DnqaOGDUWtMFS+eTu/mASqn4lF1
	 1AZXBkuWVBYmKflg31zjQZ1h5hLkaLCmQq8P8QFKSuqQ2XXGQ+Svv9bVeE3gmqYGBaxAd
	 unN7ezzLpqQh9V+bSVBsDvF3F8Eq/A2IAhukw+d5kFdjv7mEkqInaWc9QO7Z87MBIHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=mSXEbPn7Jy/olr6lRc62FCcM7/U53TR201iw1hORKjc=;
	b=SVAyLJ3nGazFCEARTe4C833piT91vSc8jWBSLN594aAcE0UKl6uTfYbrBEfOBjcAJmKk
	 uzv3qu2QVXmORjRQUtyuu90ZwLJk8KuEAJyQEPth4OlgJLErc4K0bxbqnluCmOS9aFPcB
	 1o3kJDRFHYldE4/6Arb5lPdWV+OEaLWkUof5raW8KA3Smta8Id9opZkAg3LxtDWzodxiX
	 L14z8UyEcWwGw8a223dB9fGGOr7ov9Yb4uXVJCwoRtjYvLedYWDbvQOdiNI1Qjv6oH7q1
	 ILk/2/UQeAkvONH0UP74M2Sm3wSjRoFeXYYgCF1sL3RGP78938Ua/xc2mBH5hmd3WNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpPffOnh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE22560A0333;
	Mon, 21 Dec 2026 17:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jpPffOnh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41E211F000DC;
	Mon, 21 Dec 2026 17:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873668;
	bh=mSXEbPn7Jy/olr6lRc62FCcM7/U53TR201iw1hORKjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jpPffOnh2nXg7g0EvtxpXfDDmYgqutPOUkVGnQjkc4cK5FqjKmwq97oOeF0QQHhLd
	 nhMx1ZhosQTEr0+qZKV7j/A20uMoqjw0A81mnpCa+koGzFySrScjhluKl3ItqjQNSs
	 FdtDkuGM3vlYhym6BM5g8s2Brj9zmRxoQqiawLy33SKSIKRJIt+5/WyALxJkmVN2+D
	 cRU6umIsH5UwNGLsoynpkMIihzrbOKpMHfiqsGHeeWP8V6pvd77Y+tXlhMk5Jdbfon
	 XzjMWMpm99MYPuNrCdIqhbwWq9BSjDN2SVO/H2wtI60pEO+EuecYSvKPmfoQpYrVsV
	 Oo0TB/23QgVuA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alessio Faina <alessio.faina@canonical.com>,
	Andrea Mayer <andrea.mayer@uniroma2.it>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] selftests/net: skip srv6_end_dt[4/6]_l3vpn_test.sh if vrftable not available
Date: Mon, 21 Dec 2026 11:52:51 -0500
Message-ID: <20261221171316.1184659-256-sashal@kernel.org>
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

From: Alessio Faina <alessio.faina@canonical.com>

[ Upstream commit 6a64e9d76a794aacbe06f5a3fbf4e5d4542392f7 ]

In case iproute2 is older than version 5.11.0, released ~Feb 23, 2021,
the vrftable support is not available and the tests
contained in the following 2 test files
 - srv6_end_dt4_l3vpn_test.sh
 - srv6_end_dt6_l3vpn_test.sh
are failing in some kernel backports.
This is the result of one of those tests in an unsupported environment:

 ##########################################################################
 TEST SECTION: SRv6 VPN connectivity test among hosts in the same tenant
 ##########################################################################

    TEST: Hosts connectivity: hs-t100-1 -> hs-t100-2 (tenant 100)    [FAIL]

    TEST: Hosts connectivity: hs-t100-2 -> hs-t100-1 (tenant 100)    [FAIL]

    TEST: Hosts connectivity: hs-t200-3 -> hs-t200-4 (tenant 200)    [FAIL]

    TEST: Hosts connectivity: hs-t200-4 -> hs-t200-3 (tenant 200)    [FAIL]

The test installs a route with the vrftable feature; if this feature is
not available, the approach taken is to skip the test rather than
failing it.

Signed-off-by: Alessio Faina <alessio.faina@canonical.com>
Reviewed-by: Andrea Mayer <andrea.mayer@uniroma2.it>
Link: https://patch.msgid.link/20260907100631.1923148-1-alessio.faina@canonical.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6a64e9d76a79` to the checked-out Linux v7.3.6 tree.** With
iproute2 5.5.0, I reproduced four false connectivity failures in each
selftest. The patch made both scripts return kselftest’s skip code `4`.
With iproute2 7.3.0, both scripts passed all 18 checks before and after
the change in the validation runs described below. The patch applies
cleanly.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `selftests/net`, action `skip`. Check
  whether the environment can install the required SRv6 route before
  running the End.DT4 or End.DT6 VPN test.
- **1.2 Record:** The complete trailers are `Signed-off-by: Alessio
  Faina <alessio.faina@canonical.com>`, `Reviewed-by: Andrea Mayer
  <andrea.mayer@uniroma2.it>`, the `Link` below, and `Signed-off-by:
  Jakub Kicinski <kuba@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. [Commit’s Link traile
  r](https://patch.msgid.link/20260907100631.1923148-1-
  alessio.faina@canonical.com)
- **1.3 Record:** Before iproute2 5.11.0, the route parser rejects
  `vrftable`. Setup continues without the decapsulation routes, and the
  same-tenant pings fail in both directions for tenants 100 and 200. The
  original report identifies `5.15.0-139-generic` as the kernel on which
  the author observed this. The relevant version boundary is in the
  userspace tool. [Original report and maintainer
  diagnosis](https://lkml.rescloud.iu.edu/2608.3/06508.html)
- **1.4 Record:** This is an explicit test-result correctness fix. The
  existing failure tells the operator that VPN connectivity failed even
  though setup could never establish the VPN being tested.

### Phase 2 — Diff

- **2.1 Record:** `srv6_end_dt4_l3vpn_test.sh` and
  `srv6_end_dt6_l3vpn_test.sh` each gain 21 lines, for **42 additions
  and zero deletions**. Each gains one shell function and one top-level
  call.
- **2.2 Record:** Previously, passing the root, `ip`, and VRF sysctl
  checks led straight to topology setup. Each new hunk inserts a probe
  at that point. It creates a temporary network namespace, enables VRF
  strict mode, brings up a VRF bound to table 100, and tries to install
  an IPv6 route using the script’s own `End.DT4` or `End.DT6` action.
  Both branches call `cleanup_ns`. A rejected route exits `4`; a
  successful probe proceeds to the existing tests.
- **2.3 Record:** The bug is a missing prerequisite check. An executable
  `ip` and an available VRF sysctl do not establish that the installed
  `ip` understands the route syntax. Trying the route also handles
  versions that parse the feature before advertising it in help.
  [Maintainer’s explanation](https://lore.kernel.org/netdev/202608280423
  57.1d6e802448752a8fdff5a485@uniroma2.it/)
- **2.4 Record:** The fix is contained and checks the operation both
  tests need. Its principal weakness is diagnostic precision. **Any**
  error from the probe’s route addition becomes a skip, including a
  genuine kernel route-installation regression. The command suppresses
  its error output. Packet-forwarding failures after a successful probe
  still reach the existing assertions.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both the unguarded route commands and
  the original prerequisite checks to Andrea Mayer’s `2195444e09b4` for
  DT4 and `2bc035538e16` for DT6. Both first appeared in the v5.11
  development cycle and are ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. The two introduction
  commits were verified independently through blame, their diffs, and
  ancestry.
- **3.3 Record:** Relevant local changes include `7844ec21a915` for
  kselftest skip codes, `7b2d941c81bc` and `792cd1dbc8a2` for unique
  namespaces, and `3f68f59e9593` for using `setup_ns` in SRv6 tests. The
  candidate is a standalone patch.
- **3.4 Record:** Faina previously fixed the sibling End.DT46 selftest’s
  iproute2 prerequisite in `6217246bc5bf`. Mayer authored both tests
  under review and is their listed SRv6 maintainer. [Local MAINTAINERS
  entry](/home/sasha/linux-cve/MAINTAINERS:19230)
- **3.5 Record:** Both scripts already source `lib.sh`, which supplies
  `setup_ns`, `cleanup_ns`, and `ksft_skip=4`. No prerequisite backport
  is needed. [Namespace helpers](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib.sh:189)

### Phase 4 — Mailing-list review

- **4.1 Record:** `b4 dig` matched v3 by patch ID. The threads establish
  three revisions. V1 checked help text and included DX4/DX6. Mayer
  identified the parser-versus-help distinction and explained why the DX
  tests were outside scope. V2 probed a real route in the two DT tests.
  V3 corrected the subject and commit message. Mayer reviewed v3. I
  found no outstanding objection or reviewer stable nomination in those
  threads. [V1 discussion](https://lore.kernel.org/netdev/20260824091537
  .2305107-1-alessio.faina@canonical.com/) · [V2 review](https://lore.ke
  rnel.org/netdev/20260904202546.a888aad9efbbf113aa1db900@uniroma2.it/)
  · [V3 review](https://lore.kernel.org/netdev/20260909152418.b94e314757
  b1a88dd5400b17@uniroma2.it/)
- **4.2 Record:** Original recipients included Mayer, Kicinski, David
  Miller, Eric Dumazet, Paolo Abeni, Shuah Khan, Simon Horman, and the
  netdev, linux-kselftest, and linux-kernel lists. Mayer supplied the
  recorded review.
- **4.3 Record:** Faina supplied the route-parser error and packet-loss
  output, then reported testing the proposed route probe with multiple
  iproute2 versions. The discussion documents one reporter. [Bug
  report](https://lore.kernel.org/netdev/ao7S04LkWVXAQpgq@cicciput/) ·
  [Author’s probe
  results](https://lore.kernel.org/netdev/apbe0PAvaes977l-@cicciput/)
- **4.4 Record:** V3 contains one patch. The earlier End.DT46 change is
  related precedent and supplies no code dependency.
- **4.5 Record:** Searches of the stable archive by subject and by
  script name plus `vrftable` found no matching stable-specific
  discussion. That search result carries no weight in the technical
  verdict.

### Phase 5 — Code paths

- **5.1 Record:** The only new function is
  `test_vrftable_supp_or_ksft_skip()`, defined separately in each
  script.
- **5.2 Record:** Each definition has one caller, at script startup
  after the VRF sysctl check. Both scripts are registered in the network
  selftest `TEST_PROGS` list. [Makefile](/home/sasha/linux-
  cve/tools/testing/selftests/net/Makefile:94)
- **5.3 Record:** The probe calls the existing namespace helpers and
  `ip`. On the original path, `setup()` calls `setup_vpn_config()` four
  times. Each installation of the decapsulation route is unchecked, and
  execution continues to the routing-rule setup. [DT4
  route](/home/sasha/linux-
  cve/tools/testing/selftests/net/srv6_end_dt4_l3vpn_test.sh:295) · [DT6
  route](/home/sasha/linux-
  cve/tools/testing/selftests/net/srv6_end_dt6_l3vpn_test.sh:305)
- **5.4 Record:** The observed failure path is `host_vpn_tests()` →
  `check_and_log_hs_connectivity()` → `check_hs_connectivity()` →
  `ping`. `log_test()` records the unexpected ping status and sets the
  script result to `1`. This path runs when an operator or test runner
  invokes the selftest.
- **5.5 Record:** `srv6_encap_lookup_l3vpn_test.sh` already probes route
  installation in a temporary namespace. The DT46 sibling checks `ip`
  help for its particular action. The maintainer explained why that help
  check would incorrectly skip supported DT4/DT6 environments. [Existing
  route probe](/home/sasha/linux-
  cve/tools/testing/selftests/net/srv6_encap_lookup_l3vpn_test.sh:966) ·
  [DT46 check](/home/sasha/linux-
  cve/tools/testing/selftests/net/srv6_end_dt46_l3vpn_test.sh:539)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, at
  `1a0388846138`. Both unguarded route commands are present.
- **6.2 Record:** The local script blob IDs match both patch preimages
  exactly. `git apply --check --index` succeeded. No adjustment is
  required.
- **6.3 Record:** Inspection of the scripts and their path-limited
  history found no equivalent guard. The related DT46 fix covers a
  separate script.

### Phase 7 — Subsystem context

- **7.1 Record:** Network kselftests, SRv6/VRF. I rate this **IMPORTANT
  for network validation**, with the direct impact confined to the two
  test programs.
- **7.2 Record:** The last 20 commits under
  `tools/testing/selftests/net/` show active test development and fixes.
  The narrower history of these two files shows their last local change
  was the May 2025 namespace-helper conversion.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected users are people and CI systems running
  these two selftests with an `ip` binary that cannot install the
  required route.
- **8.2 Record:** The failure is deterministic in the reproduced
  environment. The scripts require effective UID 0. I exercised them
  from an unprivileged host account mapped to root inside isolated user,
  mount, and network namespaces.
- **8.3 Record:** **MEDIUM for validation.** With Ubuntu iproute2 5.5.0,
  each original script’s setup rejected all four decapsulation routes,
  and all four same-tenant checks failed. Both patched scripts returned
  `4` and left no named namespaces. With iproute2 7.3.0, both suites
  passed **18/18** before and after the patch using the timing
  adjustment recorded below.
- **8.4 Record:** The benefit is reliable interpretation of a
  demonstrated stable-test failure. Regression risk is low and confined
  to test coverage. The main trade-off is that an unexpected route-
  installation error can also produce a skip.

### Phase 9 — Stable rules and decision

- **9.1 Record:** Evidence for inclusion is the reproduced false
  failure, correct skip result, successful supported-tool runs,
  maintainer review, and exact applicability. The evidence against is
  the probe’s broad treatment of route errors. Runtime verification used
  the host kernel `7.3.4+deb14-amd64`; the source and applicability
  checks used the requested v7.3.6 checkout.
- **9.2 Record:** The six requested criteria are assessed against the
  checkout’s [stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Exercised both skip and proceed
paths with real `ip` binaries. |
| Fixes a real bug affecting users | PASS | Reproduced the reported
parser errors and eight false connectivity failures. |
| Important issue | PASS | Repeated false failures invalidate the
affected stable validation results. Severity is medium. |
| Small and contained | PASS | 42 added lines in two shell tests. |
| No new feature or API | PASS | The only additions are test
prerequisites. |
| Applies to the local tree | PASS | Exact preimage matches and
successful indexed apply check. |

- **9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
  documentation exception applies.
- **9.4 Record:** The demonstrated improvement in test accuracy
  outweighs the limited risk of a false skip.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the commit object and trailers. Compared the tagged iproute2
parser sources. The `vrftable` parsing branch appears in v5.11.0 and is
absent in v5.10.0. [v5.10.0 parser](https://kernel.googlesource.com/pub/
scm/network/iproute2/iproute2/+/refs/tags/v5.10.0/ip/iproute_lwtunnel.c)
· [v5.11.0 parser](https://kernel.googlesource.com/pub/scm/network/iprou
te2/iproute2/+/refs/tags/v5.11.0/ip/iproute_lwtunnel.c) |
| 2 | Read both complete diffs, checked `--numstat`, and ran `bash -n`
on both patched files. Both passed. |
| 3 | Blamed both route commands and startup checks. Inspected the
introduction commits, file and author histories, sibling patch, and
maintainer entry. Ancestry checks placed both introductions in v5.11-rc1
and local `HEAD`. |
| 4 | Ran `b4 dig`, `-a`, `-w`, and `-m`. `-a` listed only v3; the
changelog and separately retrieved mboxes verified v1 through v3. A
combined `-w -m` invocation was rejected, and both operations succeeded
separately. Direct archive fetches returned HTTP 403; `b4` recovered the
review threads, and targeted archive queries returned no stable match. |
| 5 | Used Git searches and direct shell-source inspection to verify
callers, callees, startup order, sibling probes, failure logging, and
the runner’s handling of status `4`. |
| 6 | Checked the tag, Makefile version, `HEAD` blobs, path history,
worktree diff, and `git apply --check --index`. The reviewed local files
matched `HEAD`. |
| 7 | Read the SRv6 and general networking maintainer entries and
compared the last 20 network-selftest commits with the history of the
two scripts. |
| 8 | Ran both scripts in isolated namespaces. Corrected an initial test
`PATH` that omitted `sysctl`. An abbreviated one-second DT6 connectivity
run missed two pings. Runs in normal suite order retained the scripts’
original connectivity deadlines, shortened only the isolation-ping
deadline to one second, and passed all 18 checks in both scripts before
and after the patch. The old-tool skip tests used the complete patched
scripts. The cause of the two abbreviated-run ping losses is unverified.
|
| 9 | Compared the measured outcomes, patch size, applicability, and
remaining diagnostic risk against the local stable rules. All
verification commands finished. |

**YES**

 .../selftests/net/srv6_end_dt4_l3vpn_test.sh  | 21 +++++++++++++++++++
 .../selftests/net/srv6_end_dt6_l3vpn_test.sh  | 21 +++++++++++++++++++
 2 files changed, 42 insertions(+)

diff --git a/tools/testing/selftests/net/srv6_end_dt4_l3vpn_test.sh b/tools/testing/selftests/net/srv6_end_dt4_l3vpn_test.sh
index a649dba3cb771..037e5fe1da2a6 100755
--- a/tools/testing/selftests/net/srv6_end_dt4_l3vpn_test.sh
+++ b/tools/testing/selftests/net/srv6_end_dt4_l3vpn_test.sh
@@ -469,12 +469,33 @@ if [ ! -x "$(command -v ip)" ]; then
 	exit $ksft_skip
 fi
 
+test_vrftable_supp_or_ksft_skip()
+{
+	local nsname
+
+	setup_ns nsname
+	ip netns exec "${nsname}" sh -c "echo 1 > /proc/sys/net/vrf/strict_mode"
+	ip -netns "${nsname}" link add vrf-100 type vrf table 100
+	ip -netns "${nsname}" link set vrf-100 up
+
+	if ! ip -netns "${nsname}" -6 route add fc00::1/128 \
+			encap seg6local action End.DT4 vrftable 100 dev vrf-100 2>/dev/null; then
+		cleanup_ns "${nsname}"
+		echo "SKIP: SRv6 End.DT4 vrftable not supported"
+		exit "${ksft_skip}"
+	fi
+
+	cleanup_ns "${nsname}"
+}
+
 modprobe vrf &>/dev/null
 if [ ! -e /proc/sys/net/vrf/strict_mode ]; then
         echo "SKIP: vrf sysctl does not exist"
         exit $ksft_skip
 fi
 
+test_vrftable_supp_or_ksft_skip
+
 cleanup &>/dev/null
 
 setup
diff --git a/tools/testing/selftests/net/srv6_end_dt6_l3vpn_test.sh b/tools/testing/selftests/net/srv6_end_dt6_l3vpn_test.sh
index e408406d84898..9a29e0d6c9125 100755
--- a/tools/testing/selftests/net/srv6_end_dt6_l3vpn_test.sh
+++ b/tools/testing/selftests/net/srv6_end_dt6_l3vpn_test.sh
@@ -479,12 +479,33 @@ if [ ! -x "$(command -v ip)" ]; then
 	exit $ksft_skip
 fi
 
+test_vrftable_supp_or_ksft_skip()
+{
+	local nsname
+
+	setup_ns nsname
+	ip netns exec "${nsname}" sh -c "echo 1 > /proc/sys/net/vrf/strict_mode"
+	ip -netns "${nsname}" link add vrf-100 type vrf table 100
+	ip -netns "${nsname}" link set vrf-100 up
+
+	if ! ip -netns "${nsname}" -6 route add fc00::1/128 \
+			encap seg6local action End.DT6 vrftable 100 dev vrf-100 2>/dev/null; then
+		cleanup_ns "${nsname}"
+		echo "SKIP: SRv6 End.DT6 vrftable not supported"
+		exit "${ksft_skip}"
+	fi
+
+	cleanup_ns "${nsname}"
+}
+
 modprobe vrf &>/dev/null
 if [ ! -e /proc/sys/net/vrf/strict_mode ]; then
         echo "SKIP: vrf sysctl does not exist"
         exit $ksft_skip
 fi
 
+test_vrftable_supp_or_ksft_skip
+
 cleanup &>/dev/null
 
 setup
-- 
2.53.0

