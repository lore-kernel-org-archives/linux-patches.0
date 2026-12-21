Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875234;
	b=IDfTA+q/vGZoc53iHA5Zoide4zqUA1WvT+z+4WUBHYLtbBkXOQRI75movKGaFgAeHTgn
	 /884kBRt6jgOTcdoxngVonC73n0MqpRSNFDI9MPt4NN7pJGbVMVvd8apUKUp+nCLn4GRo
	 bZSE5/Gj14iFNMQ2TMek05CeGidLAV7M8WIYmI6xSXyD5NHOJvstWDWzcv4P+vtiUa0Ng
	 qRIEPMlS0c+FAAIW4rk4O0oeFyQtWknYPDOeD+Fgh8yXm7eVpSrqvnAF17UqszXzfZeBM
	 il1u3GP8nIyAFO0FDEvR4Rg0CrjyFRk79rjDZ28Qx0yVCStq5Z0WeQHhC5Y6KcgIhQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=3B8ZF9CCupwYfP/1cOUSxiuNnAcFEMwQdYnoJjn5ZyY=;
	b=x2UqQtP9RZVsDWdu3xRRSHA/smkqXuu4cGUXfQCiOqRwm9X/8U7oMXjoUjSEhJQimzDG
	 s6qGrJkk3ERDBRYqKfwkUlyjJJN9w1mxasikTgbeIB3Jcr3+TAgDi8vlvbiZkZZnTXmZG
	 SM3ddxLq63G/4Jvk7IIc8ytYH4rFqbgjjYYRjrZ7mQ9RMzkPuNZTDnqjCH5OQBr1Ohxxn
	 Yu5M4gqJXiNpgyhuaKeWT3dkccijy+Y4QCBx3qyHLch5Qheqbes6E4KfXforaNcDsWMkd
	 kDDRJIMumzikJVVLcY6R6oUVE4EzdFs8y63Er9drmiMSPTC+osbyIyb9LBs1PfO956w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giCPqT+q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B025160D2371;
	Mon, 21 Dec 2026 17:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=giCPqT+q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F22691F000D9;
	Mon, 21 Dec 2026 17:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875234;
	bh=3B8ZF9CCupwYfP/1cOUSxiuNnAcFEMwQdYnoJjn5ZyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=giCPqT+qa2J/S54yhaGAbbyzJrUQho8vobQr+2TwuDdVInTh9UZSHwZbsEKoPWdfG
	 t2SJkP8hmbbLVRLLErPvoZlTrLBT/GYpK6hSLxMWxh6Ifzk4meU7rE0HzeFM0EuUcd
	 LP7DTQ/LoeeA0rXpQg7iJz5wUpf6QC/5tM1PG7zwQb6ThhicITnB0BX6W9BsYJBLhV
	 kElZMACXJ0WhxsNYYKzhFCfrwgG1pUgjfjJtIfR5dXilRuf+wfsCCpiz0J5sxrklBJ
	 o0VbTxBd4LcFbir2d0W9F8XOWMq2MOXbmUVodPHHbNyWOI7O1P4mmhu6kf44GUgAzq
	 /hZ1M7URjNnYg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Brad Fitzpatrick <bradfitz@tailscale.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: net: add a test for GRO of GRE over FOU and GUE
Date: Mon, 21 Dec 2026 12:07:07 -0500
Message-ID: <20261221171316.1184659-1112-sashal@kernel.org>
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

From: Brad Fitzpatrick <bradfitz@tailscale.com>

[ Upstream commit d0eb9632fd987bf3029fc0c845b65ba6b661a41f ]

Send bulk TCP through GRE tunnels carried over UDP by FOU and by GUE,
each over IPv4 and IPv6, with GRO on at the receiving veth and
segmentation off at the sender so the receiver gets wire-sized packets
to merge. Check that the receiver counts no UDP errors.

Verified under virtme-ng: without the previous patch, all four cases
fail, with the encapsulation socket counting every merged packet in
UdpInErrors or Udp6InErrors. With it, they pass in a few seconds.

Signed-off-by: Brad Fitzpatrick <bradfitz@tailscale.com>
Link: https://patch.msgid.link/20261011-bradfitz-gre-fou-gro-b4-v1-2-df713aad1531@tailscale.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

My recommendation is YES for this tree (v7.3.6). The commit adds only a
test, but the kernel fix it checks is already in 7.3.6, the test applies
cleanly, and 7.3.y already carries other tests added alongside their
fixes.

## Phase 1: Commit message

- **1.1 Subject.** Record: subsystem is `selftests: net:`; the verb is
  "add"; it adds a test for GRO of GRE over FOU and GUE.
- **1.2 Tags.** Record: author SoB is Brad Fitzpatrick. Committer SoB is
  Jakub Kicinski, the netdev maintainer. The Link: points to
  `20261011-bradfitz-gre-fou-gro-b4-v1-2-…`, which is patch 2/2 of a
  `net` series. There are no Reported-by:, Tested-by:, Fixes: or Cc:
  stable tags.
- **1.3 Body.** Record: the test sends bulk TCP over GRE carried by FOU
  or GUE, over IPv4 and IPv6. GRO is on at the receiver and segmentation
  is off at the sender. It passes if the receiver counts zero
  UdpInErrors/Udp6InErrors. Without "the previous patch" all four cases
  fail; with it they pass.
- **1.4 Hidden fix?** Record: no. Only test code is touched. It is the
  regression test for patch 1/2.

## Phase 2: Diff analysis

- **2.1 Inventory.** Record: one line in
  `tools/testing/selftests/net/Makefile` (TEST_PROGS) and a new 164-line
  `fou_gre_gro.sh`. No kernel code changes.
- **2.2 Flow.** Record: the script builds two namespaces joined by a
  veth, adds FOU/GUE ports and a gre/ip6gre tunnel, and moves 4 MiB with
  socat. It checks the nstat UDP error counters and the transfer's
  return code. If GRO did not merge packets, the case is reported as a
  skip rather than a pass.
- **2.3 Bug category.** Record: none; this is test coverage for the
  `gre_gro_complete()` gso_type fix.
- **2.4 Quality.** Record: no kernel runtime risk. Missing tools or
  kernel support lead to a skip: `require_command` covers socat, ethtool
  and nstat, and setup failures return `$ksft_skip`.

## Phase 3: Git history

- **3.1 Blame.** Record: not applicable to a new file. The code it tests
  is `gre_gro_complete()`, buggy since FOU gained GRO (afe93325bc02).
  That commit is in this tree.
- **3.2 Fixes: tag.** Record: none on this commit. The companion fix is
  upstream 718f364a20ec. In this tree it is 0553db6c101bf, "gre: keep
  the UDP tunnel GSO type when completing GRO", which changes `gso_type
  =` to `|= SKB_GSO_GRE`. 3d010c8031e3, the commit that turned the
  forwarding bug into a local-receive bug too, is also in this tree.
- **3.3 Related commits.** Record: this is 2/2 of a two-patch series;
  1/2 is already in 7.3.6.
- **3.4 Author.** Record: Brad Fitzpatrick (Tailscale) wrote both
  patches.
- **3.5 Dependencies.** Record: the test needs these `lib.sh` helpers:
  `setup_ns`, `cleanup_all_ns`, `log_test`, `log_test_skip`,
  `check_err`, `ret_set_ksft_status`, `wait_local_port_listen` (ns,
  port, proto) and `require_command`. All of them exist in this tree
  with matching signatures.

## Phase 4: Mailing list

- **4.1 Submission.** Record: `b4 dig -c d0eb9632fd987 -a` matched by
  patch-id to v1 `[PATCH net 0/2] gre: merged GRE-over-FOU/GUE packets
  are dropped`. There was only one revision.
- **4.2 Reviewers.** Record: davem, kuba, pabeni, horms, Shuah Khan,
  Willem de Bruijn, Antoine Tenart, netdev and linux-kselftest were on
  Cc. Eric Dumazet gave Reviewed-by on 1/2 ("Nice catch, thanks").
  Patchwork-bot shows the series applied to net on 2026-10-17.
- **4.3 Bug report.** Record: none linked. The fix's changelog has the
  author's own measurements: about 26 s with ~9.7k UDP errors before,
  and 0.2–0.4 s after.
- **4.4 Series.** Record: two patches; the fix is already backported
  here.
- **4.5 Stable discussion.** Record: grepping the saved thread for
  "stable" found nothing, and no objections were raised.

## Phase 5: Code semantics

- **5.1–5.4 Functions and reachability.** Record: not applicable; no
  kernel functions change. The fix it covers is reachable by anyone
  using FOU/GUE GRE tunnels (for example Tailscale-style setups) with
  GRO on the receiving device.
- **5.5 Similar tests.** Record: `gre_gso.sh` and `fou_mcast_encap.sh`
  already exist, but neither covers GRO of GRE inside FOU/GUE.

## Phase 6: Local tree

- **6.1 Tree and code.** Record: `git describe` gives v7.3.6. The code
  under test, and its fix, are present.
- **6.2 Apply.** Record: `git apply --check` of the upstream commit
  d0eb9632fd987 exits 0, so it applies cleanly, including the Makefile
  hunk between `fin_ack_lat.sh` and `fou_mcast_encap.sh`.
- **6.3 Already present?** Record: `fou_gre_gro.sh` is not in this tree.

## Phase 7: Subsystem

- **7.1 Subsystem.** Record: networking selftests. The code under test
  is in net/ipv4 and net/ipv6 GRO (IMPORTANT).
- **7.2 Activity.** Record: the `selftests/net` area is active, and
  several selftest commits have already landed in 7.3.y.

## Phase 8: Impact and risk

- **8.1 Who is affected.** Record: only people running kselftests. The
  kernel is unchanged.
- **8.2 Triggers.** Record: it runs when the kselftest net suite runs
  (LKFT, KernelCI and similar).
- **8.3 Severity.** Record: none for the kernel. The value is a
  regression guard for a fix that is already backported. That fix stops
  merged packets from being dropped, which slowed TCP over FOU/GUE GRE
  tunnels to about one segment per round trip.
- **8.4 Risk vs. benefit.** Record: low but real benefit (stable CI can
  confirm 0553db6c101bf works and catch it regressing). Risk is
  essentially zero (test only, skips when tools are missing).

## Phase 9: Synthesis

**9.1 Evidence for:**
- It is the companion test, patch 2/2, for a fix already in 7.3.6.
- It applies cleanly and every helper it needs is present.
- There is no kernel code change.
- 7.3.y already took tests added alongside fixes: 3acb86bdf4d70 (bpftool
  btf dump tests) and 5bcdf3c18c347 (ftrace event-filter-incomplete.tc).

**Evidence against:** by itself it fixes no bug.

**9.2 Stable rules:**

| # | Criterion | Result |
|---|---|---|
| 1 | Correct and tested | PASS (author ran it under virtme-ng) |
| 2 | Fixes a bug | FAIL on its own; it is test coverage for a
backported fix |
| 3 | Important issue | Not applicable (the fix it tests addresses
dropped packets) |
| 4 | Small and contained | PASS (165 lines, test only) |
| 5 | No new feature or API | PASS |
| 6 | Applies to this tree | PASS |

**9.3 Exception category.** Record: none formally. It belongs to the
regular practice of taking a fix's selftest along with the fix.

**9.4 Decision.** Record: YES. The fix is already in 7.3.6, so this test
is how stable CI checks that it works and stays fixed. It applies
cleanly, every helper exists, it cannot affect the running kernel, and
this tree already took similar tests.

## Verification
- [Phase 1] Read the upstream commit d0eb9632fd987: SoBs from Brad
  Fitzpatrick and Jakub Kicinski, a Link: tag, no Fixes:.
- [Phase 2] Diffstat: Makefile +1, new `fou_gre_gro.sh` +164, no kernel
  code.
- [Phase 3] `git show 0553db6c101bf`: the companion fix (upstream
  718f364a20ec) is in 7.3.6.
- [Phase 3] `git merge-base --is-ancestor`: afe93325bc02 and
  3d010c8031e3 are both in HEAD.
- [Phase 3] `lib.sh`: all eight helpers the script uses exist, and
  `wait_local_port_listen` takes (ns, port, proto).
- [Phase 4] `b4 dig -a`: only v1, a two-patch net series. The saved
  thread has Eric Dumazet's Reviewed-by on 1/2, the patchwork-bot notice
  that it was applied, and no stable discussion or objections.
- [Phase 6] `git describe HEAD` gives v7.3.6. `git apply --check` exits
  0. The test file is absent in this tree.
- [Phase 7] `git log --diff-filter=A v7.3..HEAD --
  tools/testing/selftests/` lists new test files from 3acb86bdf4d70 and
  5bcdf3c18c347.
- UNVERIFIED: I did not run the test on a 7.3.6 kernel.

**YES**

 tools/testing/selftests/net/Makefile       |   1 +
 tools/testing/selftests/net/fou_gre_gro.sh | 164 +++++++++++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100755 tools/testing/selftests/net/fou_gre_gro.sh

diff --git a/tools/testing/selftests/net/Makefile b/tools/testing/selftests/net/Makefile
index 590b33e16d9fb..55101ed41c524 100644
--- a/tools/testing/selftests/net/Makefile
+++ b/tools/testing/selftests/net/Makefile
@@ -42,6 +42,7 @@ TEST_PROGS := \
 	fib_rule_tests.sh \
 	fib_tests.sh \
 	fin_ack_lat.sh \
+	fou_gre_gro.sh \
 	fou_mcast_encap.sh \
 	fq_band_pktlimit.sh \
 	gre_gso.sh \
diff --git a/tools/testing/selftests/net/fou_gre_gro.sh b/tools/testing/selftests/net/fou_gre_gro.sh
new file mode 100755
index 0000000000000..21ed50f647ae5
--- /dev/null
+++ b/tools/testing/selftests/net/fou_gre_gro.sh
@@ -0,0 +1,164 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# Test that GRE packets carried over UDP (FOU or GUE) get through when the
+# receiver merges them with GRO.
+#
+# Send bulk TCP through such tunnels with GRO on at the receiver, and
+# segmentation off at the sender so the receiver gets wire-sized packets
+# to merge, and check that the receiver counts no UDP errors (UdpInErrors
+# or Udp6InErrors). Also check that GRO really merged packets, by comparing
+# the UDP datagrams the receiver delivered with the packets its veth
+# received, so that a setup where GRO doesn't engage skips rather than
+# passes.
+
+source lib.sh
+
+NSEND=""
+NRECV=""
+
+FOU_PORT=5555
+TCP_PORT=9000
+SIZE_MB=4
+
+TUN_S=192.168.99.1
+TUN_R=192.168.99.2
+
+cleanup() {
+	cleanup_all_ns
+}
+
+trap cleanup EXIT
+
+# setup_tunnel creates the namespaces, the veth between them and a GRE
+# tunnel over UDP encapsulation $1 (fou or gue) over IPv$2. It returns
+# $ksft_skip if the kernel or iproute2 can't set it up.
+setup_tunnel() {
+	local encap=$1
+	local family=$2
+	local type=gre
+	local addr_s=10.0.0.1
+	local addr_r=10.0.0.2
+	local fou_args="ipproto 47"
+
+	if [ "$encap" = gue ]; then
+		fou_args=gue
+	fi
+	if [ "$family" = 6 ]; then
+		type=ip6gre
+		addr_s=2001:db8::1
+		addr_r=2001:db8::2
+		fou_args="$fou_args -6"
+	fi
+
+	setup_ns NSEND NRECV || return "$ksft_skip"
+
+	ip link add veth_s netns "$NSEND" type veth \
+		peer name veth_r netns "$NRECV" || return "$ksft_skip"
+	ip -n "$NSEND" addr add 10.0.0.1/24 dev veth_s
+	ip -n "$NRECV" addr add 10.0.0.2/24 dev veth_r
+	ip -n "$NSEND" addr add 2001:db8::1/64 dev veth_s nodad
+	ip -n "$NRECV" addr add 2001:db8::2/64 dev veth_r nodad
+	ip -n "$NSEND" link set veth_s up
+	ip -n "$NRECV" link set veth_r up
+
+	ip netns exec "$NRECV" ethtool -K veth_r gro on || return "$ksft_skip"
+	ip netns exec "$NSEND" ethtool -K veth_s tso off gso off \
+		tx-gre-segmentation off tx-gre-csum-segmentation off \
+		tx-udp_tnl-segmentation off tx-udp_tnl-csum-segmentation off ||
+		return "$ksft_skip"
+
+	# shellcheck disable=SC2086 # $fou_args is several arguments
+	ip netns exec "$NSEND" ip fou add port "$FOU_PORT" $fou_args ||
+		return "$ksft_skip"
+	# shellcheck disable=SC2086
+	ip netns exec "$NRECV" ip fou add port "$FOU_PORT" $fou_args ||
+		return "$ksft_skip"
+	ip -n "$NSEND" link add gre_t type "$type" \
+		local "$addr_s" remote "$addr_r" \
+		encap "$encap" encap-sport auto encap-dport "$FOU_PORT" ||
+		return "$ksft_skip"
+	ip -n "$NRECV" link add gre_t type "$type" \
+		local "$addr_r" remote "$addr_s" \
+		encap "$encap" encap-sport auto encap-dport "$FOU_PORT" ||
+		return "$ksft_skip"
+
+	ip -n "$NSEND" addr add "$TUN_S/30" dev gre_t
+	ip -n "$NRECV" addr add "$TUN_R/30" dev gre_t
+	ip -n "$NSEND" link set gre_t up
+	ip -n "$NRECV" link set gre_t up
+}
+
+# recv_counter prints the sum of the receiver's nstat counters "$@".
+recv_counter() {
+	ip netns exec "$NRECV" nstat -az "$@" |
+		awk '!/^#/ { n += $2 } END { print n + 0 }'
+}
+
+run_test() {
+	local encap=$1
+	local family=$2
+	local name="GRO of GRE in ${encap^^} over IPv$family"
+	local datagrams
+	local packets
+	local errors
+	local pid
+	local rc
+
+	RET=0
+
+	if ! setup_tunnel "$encap" "$family"; then
+		log_test_skip "$name"
+		cleanup_all_ns
+		return
+	fi
+
+	ip netns exec "$NRECV" socat -u \
+		TCP4-LISTEN:"$TCP_PORT",bind="$TUN_R",reuseaddr OPEN:/dev/null &
+	pid=$!
+	wait_local_port_listen "$NRECV" "$TCP_PORT" tcp
+
+	# The timeout only bounds failing runs; passing ones take under a second.
+	dd if=/dev/zero bs=1M count="$SIZE_MB" 2>/dev/null |
+		ip netns exec "$NSEND" timeout 20 \
+			socat -u STDIN TCP4:"$TUN_R":"$TCP_PORT"
+	rc=$?
+
+	# Check the UDP error count rather than the duration, which depends
+	# on the machine.
+	errors=$(recv_counter UdpInErrors Udp6InErrors)
+	check_err "$errors" "$errors UDP errors at the receiver"
+	check_err "$rc" "transfer failed"
+
+	# Without errors, a pass only means something if GRO merged packets:
+	# then the encapsulation socket sees far fewer datagrams than the
+	# veth received packets.
+	datagrams=$(recv_counter UdpInDatagrams Udp6InDatagrams)
+	packets=$(ip netns exec "$NRECV" \
+		cat /sys/class/net/veth_r/statistics/rx_packets)
+	if [ "$RET" -eq 0 ] && [ $((datagrams * 2)) -gt "$packets" ]; then
+		ret_set_ksft_status "$ksft_skip" \
+			"GRO didn't merge: $datagrams UDP datagrams from $packets packets"
+	fi
+
+	log_test "$name"
+	kill "$pid" 2>/dev/null
+	wait "$pid" 2>/dev/null
+	cleanup_all_ns
+}
+
+require_command socat
+require_command ethtool
+require_command nstat
+
+modprobe -q fou
+modprobe -q ip_gre
+modprobe -q fou6
+modprobe -q ip6_gre
+
+run_test fou 4
+run_test gue 4
+run_test fou 6
+run_test gue 6
+
+exit "$EXIT_STATUS"
-- 
2.53.0

