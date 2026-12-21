Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873876;
	b=pPU6WUKTJjA/iaNs6bMbDT7sfU3FMl2eH+cNPpyyzg5FujBNft6CYon09ebNECOveXVU
	 tECfAOeXw7thE/V496FlRUeKqIm1W9CO/erpSbvux6ul7equ59lu3JkZCx4h95ZyvZXgK
	 oRn+tL6skic6uwMan0HlmJNvgfuyUhN2Wtbp9Me8KbBRPssocMAHVKm/mDb7B2k/sVJzk
	 S6fvKyod4sDTonyW2B76H9KRXxXTEpZrPx81D7TzkAZqQHS8WuJtvj/YEAKtw6gsjg0B7
	 9u31FWPzEG8WgK67Sgg2vCihiPV1omUxtlka4t0qNPWC53i6Px7BD8sTaY6YiW2Eqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=tRWgWaBTuxEqIi40vuOOXHa0CBZevo62feO3syrrqU8=;
	b=mGlvO0MDp2CApG473rPGOxR7Lvk5YCFVoAOB6hiY9dgog1IMUeAokjuwqkZGsx91h/IW
	 PG/BAYgHxYIcAQUtd/zgWYPyEPJyNiwO5AnmdGPhA6r6SbDg7RN4evA5zwdpFhbom+4Cj
	 WplGmePyPqdKRto0S+whg+nSvjgnk7tk7ZPQvdhx4MVDsrEcGBxmggy3Hv/5SULFNmvND
	 HUh6Lpyv6cDSYM2SANQucwDkF4zWP66EZSb+Wp24qvAY4yCMjc7z1Gk0F6L9ty/H4jZQ9
	 TA+UYtjIXs98LGNs8Esde26Vrz+xDTVSIiUPxBd6EKk5DDxjcYV8HiMCtDn2Zp4ofIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k34gcNuR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C555260C656E;
	Mon, 21 Dec 2026 17:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k34gcNuR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352671F00AEF;
	Mon, 21 Dec 2026 17:24:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873876;
	bh=tRWgWaBTuxEqIi40vuOOXHa0CBZevo62feO3syrrqU8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k34gcNuRSXSF12oJhh5TrLLnXLeUAzSFSTuaWD/AhBDKg1KWYL9WDHeeSyZTZ4srk
	 Qk/w2646TdoLndf899Y5BDk5CPlWSZgDXcyM9bczkg7nINRTlFgFdSrz8flsZTtl+8
	 4qFAe+1D3hQvHksoyFUskZW/COV+uq9eJL6adBTtir+xQ+x+YI1r9RN98BEpKwYGUs
	 yn2OX+1TFEpWEdxSpwy6ccicTZQ/OXyu43kgBLVAohjKvOkj2E2cg1ET+ydVr1PMjQ
	 hQdxrY/qFpKjw5oAQSSsx2+Asv3KkQoEYcNlDxZjGsGmiWFsg02CPpz/Zm6V4aJpqx
	 t7i0b/J0x9a+Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yongjian Wang <echoowall@gmail.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] Revert "selftests: net: packetdrill: add tests for advertised MSS with PMTU exceptions"
Date: Mon, 21 Dec 2026 11:54:44 -0500
Message-ID: <20261221171316.1184659-369-sashal@kernel.org>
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

From: Yongjian Wang <echoowall@gmail.com>

[ Upstream commit b4aac29a21d96974ae6e6d8e7b1b01e1f95c4348 ]

This reverts commit e5c8e301b497 ("selftests: net: packetdrill: add
tests for advertised MSS with PMTU exceptions").

These tests assert the behaviour introduced by commit 2640e6419594
("net: advertise TCP MSS from the configured MTU, not the learned
PMTU"), which is reverted in the next patch because it causes a
regression. Remove them first so the series stays bisectable.

Signed-off-by: Yongjian Wang <echoowall@gmail.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261026-advmss-revert-v1-1-272fa4b7ecb6@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `b4aac29a21d96` to the checked-out v7.3.6 tree.** Both
packetdrill tests still require a SYN-ACK MSS of 1460 after the kernel
learns a smaller path MTU. The local networking revert `a9e8145606745`
restored the behavior that gives 1160 for the IPv4 test and 1220 for
IPv6. The candidate removes those obsolete expectations. It applies
cleanly, and I verified that exactly those two tests disappear from the
test manifest.

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests: net: packetdrill`. Action
`Revert`. The patch removes two tests for a TCP advertisement policy
that the companion patch reverses. |
| 1.2 Tags | `Signed-off-by` Yongjian Wang `<echoowall@gmail.com>` and
Jakub Kicinski `<kuba@kernel.org>`. `Reviewed-by` Eric Dumazet
`<edumazet@kernel.org>` and Jiayuan Chen `<jiayuan.chen@linux.dev>`. No
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable Cc trailer.
The sole `Link` is the [original
submission](https://patch.msgid.link/20261026-advmss-
revert-v1-1-272fa4b7ecb6@gmail.com). |
| 1.3 Body | The author identifies `e5c8e301b497` as the test addition
and `2640e6419594` as the behavior it asserted. Removing the tests first
keeps the upstream series bisectable. The candidate body gives no
affected version or packet trace. |
| 1.4 Hidden fix | The immediate fix is a selftest correctness issue.
Once the networking revert is present, a correct SYN-ACK can fail the
old assertion. That condition exists in this checkout. |

## Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `tcp_advmss_pmtu_ipv4.pkt` and
`tcp_advmss_pmtu_ipv6.pkt` each lose 67 lines. Total **0 additions, 134
deletions**, comprising two whole scripts. No kernel function changes. |
| 2.2 Hunks | **IPv4:** The first connection learns PMTU 1200. The
second requires advertised MSS 1460 while expecting outgoing payloads
capped at 1160. **IPv6:** The corresponding values are PMTU 1280,
advertised MSS 1460, and outgoing payloads capped at 1220. Each hunk
removes that scenario in full. |
| 2.3 Mechanism | The stale expectation is on the **second connection’s
SYN-ACK**. The first connection has already established the smaller
PMTU. The restored local route calculations use it when choosing the
default advertised MSS. |
| 2.4 Quality | Both deletions exactly reverse the original addition.
The trade-off is loss of the outgoing-segmentation checks bundled into
those scripts. The patch changes only selftest coverage. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | At the candidate’s parent, all 67 lines of each file blame
to `e5c8e301b497`. Ancestry places the addition in v7.3-rc1, first
released in v7.3. The local test/code mismatch begins with the runtime
revert, present by v7.3.4. |
| 3.2 Original commit | The candidate has no `Fixes` trailer. Its
explicit revert target serves the same investigative purpose. `git show`
confirms that `e5c8e301b497` added exactly these files, and the commit
is an ancestor of local `HEAD`. |
| 3.3 File history | Local history for the two paths contains only their
addition. Upstream, `b4aac29a21d96` removes them and is the direct
parent of the networking revert `564313447e545`. |
| 3.4 Author | Yongjian Wang authored both reverts and reported the
production regression. The local `MAINTAINERS` file lists Eric Dumazet
for TCP and Jakub Kicinski for networking. Dumazet also authored the
original tests, and Jiayuan Chen authored the original behavior change.
Both reviewed the removal. |
| 3.5 Dependencies | The runtime revert supplies the reason to remove
the tests. Its local counterpart, `a9e8145606745`, is an ancestor of
`HEAD`. No further prerequisite or backport edit is needed. |

## Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch by exact
patch ID and found v1, patch 1/2. Chen reviewed the test deletion
directly. The substantive review question concerned whether the server
had a fresh PMTU entry. The reporter retested that condition, and Chen
accepted the explanation without requesting v2. [Patch
review](https://lore.kernel.org/netdev/bf5f8ecd-f2bc-4ceb-
bafc-100bf7d7f697@linux.dev/) · [Follow-up](https://lore.kernel.org/netd
ev/f5c6c08f-2978-4c45-b8e3-91f0509b459f@linux.dev/) |
| 4.2 Recipients | `b4 dig -w` confirmed that networking maintainers,
selftest maintainer Shuah Khan, and the netdev, linux-kselftest,
regressions, and stable lists were included. |
| 4.3 Bug report | Wang reported production TCP uploads stalling after
the handshake for some clients behind a masquerading relay when inbound
ICMP was filtered. The follow-up compared uploads after another client’s
download had populated the PMTU entry. The report documents one
deployment and gives no affected-client count. This evidence concerns
the companion networking fix. [Original report](https://lore.kernel.org/
regressions/4F0FAEB6-A13B-47F3-BFF1-C706686C6F64@gmail.com/) · [Retest](
https://lore.kernel.org/netdev/D438C59D-09D4-4008-9240-
18DA0ABBDCEA@gmail.com/) |
| 4.4 Series | The cover letter explicitly pairs test removal with
restoration of the networking behavior. Both scripts establish the fresh
PMTU entry discussed in review. [Cover
letter](https://lore.kernel.org/netdev/20261026-advmss-
revert-v1-0-272fa4b7ecb6@gmail.com/) |
| 4.5 Stable discussion | Dumazet endorsed the revert for both net and
stable. A stable-list-filtered archive query found the cover and both
patches. No objection to deleting these tests appeared in the retrieved
thread. [Maintainer reply](https://lore.kernel.org/netdev/CAL4WiirsfX-
j2uP0HWq4dSPGK15N9GqjY6yz+fMFKreo=1MR7Q@mail.gmail.com/) |

## Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The candidate modifies no functions. The relevant
local implementations are `ipv4_default_advmss()` and
`ip6_default_advmss()`. |
| 5.2 Callers | The IPv4 and IPv6 SYN-ACK senders call
`tcp_make_synack()`. It obtains the route MSS through `tcp_dst_advmss()`
and `dst_metric_advmss()`. In the absence of an explicit route `advmss`,
the latter calls the address-family default. |
| 5.3 Callees | The IPv4 default uses `ipv4_mtu(dst)` and subtracts the
IPv4 and TCP headers. The IPv6 default uses `dst6_mtu(dst)` and
subtracts the IPv6 and TCP headers. With the learned MTUs in these
scripts, the calculations are `1200 − 40 = 1160` and `1280 − 60 = 1220`.
`tcp_synack_options()` puts the result in the MSS option. |
| 5.4 Reachability | The selftest Makefile discovers `*.pkt`. The
kselftest runner dispatches each script to `ksft_runner.sh`, which
invokes packetdrill in a network namespace. The scripts exercise the
normal TCP listener handshake. |
| 5.5 Similar patterns | A scoped search for PMTU exceptions and the two
ICMP event forms found only these scripts in the local packetdrill
directory. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local state | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. Both tracked scripts match the deletion preimages byte
for byte. The local IPv4 and IPv6 route implementations contain the
restored calculations. |
| 6.2 Application | `git apply --check --index` passed for both files.
Applying the patch to a temporary copy of the local selftests reduced
`make emit_tests` from **165 to 163** entries. Every other entry
remained in the same order. |
| 6.3 Related fixes | `a9e8145606745` resolves the networking regression
in this tree. The local file history and live test manifest confirm that
both obsolete tests are still selected for execution. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for networking validation. The changed
paths belong to the TCP packetdrill selftests. |
| 7.2 Activity | The latest 20 local directory commits include new old-
ACK, urgent-pointer retransmit, and SYN-RECEIVED reset tests. The suite
is actively maintained. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Developers, maintainers, and CI systems running these
network selftests are directly affected. |
| 8.2 Trigger | Running either script with packetdrill and permission to
create its network namespace exercises the stale assertion after the
first connection learns the PMTU. The script establishes the condition
explicitly. |
| 8.3 Severity | **MEDIUM** for validation integrity. The tests classify
the restored TCP behavior as a failure. I verified the mismatch from
source. Both local runner invocations returned `SKIP` because
packetdrill was absent, so there is no local packet trace. |
| 8.4 Balance | The benefit is removal of two false failure expectations
from the stable test suite. Runtime regression risk is negligible
because the entire diff is under selftests. The concrete cost is loss of
the additional segmentation checks in those two scenarios. |

## Phase 9 — Synthesis

**9.1 Record:** The matching test blobs, local runtime revert, SYN-ACK
calculation, clean application, and before/after manifest support
backporting. The counterweights are the lost test coverage and the
documented patch-size limit. Direct packet-level execution on this
checkout remains unverified.

**9.2 Record:** Applying the requested criteria to this candidate gives
the following results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result and evidence |
|---|---|
| 1. Obviously correct and tested | **PASS** for the deletion. The
before/after manifest test verified its full effect on test selection.
Packet-level execution was skipped. |
| 2. Fixes a real bug affecting users | **PASS.** Two discoverable
selftests require a value inconsistent with the checked-out kernel. |
| 3. Independently fixes a serious runtime issue | **FAIL.** The direct
issue is a false selftest failure. The companion commit fixes the
production TCP stall. |
| 4. Small and contained | **FAIL** against the literal 100-line limit.
All 134 lines are deletions from the two original scripts, which keeps
the technical scope narrow. |
| 5. No new feature or API | **PASS.** The diff consists entirely of
test deletions. |
| 6. Applies to the local tree | **PASS.** The index check and
application to an isolated copy both succeeded. |

**9.3 Record:** None of the listed device-ID, hardware-quirk, device-
tree, build, or documentation exceptions applies.

**9.4 Record:** The technical case is the verified mismatch in v7.3.6.
The line-count overrun comes entirely from deleting two obsolete tests
whose asserted behavior the local kernel has deliberately reversed.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the candidate Git object, subject, body, author, and all
trailers. The path-limited search on `origin/master` located the
upstream object. |
| 2 | Inspected `git show`, `--numstat`, and the raw tree diff.
Confirmed both full-file deletions, their preimage blobs, and each
script’s handshake and segmentation assertions. |
| 3 | Blamed both complete preimages. Inspected both original commits,
both runtime reverts, parentage, release ancestry, path-limited file and
author histories, and `MAINTAINERS`. These establish the introduction,
reviewers’ roles, and local prerequisite. |
| 4 | Ran `b4 dig` by commit, revision, recipient list, and saved
thread. Read the discussion and retrieved the original report with
`lei`. Direct web opens failed, the stable-only endpoint returned HTTP
503, and a broader subject query timed out. A list-filtered message-ID
query against the combined archive succeeded. Exhaustive stable-archive
coverage is unverified. |
| 5 | No semcode tool was available. Traced the runner, SYN-ACK callers,
MSS option, route metric fallback, and both MTU implementations in
source. Searched sibling scripts for the same test pattern. [Test
discovery](/home/sasha/linux-
cve/tools/testing/selftests/net/packetdrill/Makefile:10) · [SYN-ACK
MSS](/home/sasha/linux-cve/net/ipv4/tcp_output.c:3978) · [Route metric
fallback](/home/sasha/linux-cve/include/net/dst.h:185) |
| 6 | Checked `git describe`, the version Makefile, `git ls-tree`,
ancestry, file history, working-tree differences, and `git apply --check
--index`. Applied the candidate only to a temporary copy and compared
the complete manifests. [IPv4 calculation](/home/sasha/linux-
cve/net/ipv4/route.c:1360) · [IPv6 calculation](/home/sasha/linux-
cve/net/ipv6/route.c:3277) |
| 7 | Inspected the selftest target registration and the latest 20 path-
limited directory commits to establish scope and activity. |
| 8 | Inspected namespace and runner requirements. Invoked both scripts
through their runner. Each returned exit 4 with `packetdrill not found
in PATH`. |
| 9 | Compared the verified diff, local behavior, and test results with
the checked-out stable rules, including the explicit 100-line limit. |

**YES**

 .../net/packetdrill/tcp_advmss_pmtu_ipv4.pkt  | 67 -------------------
 .../net/packetdrill/tcp_advmss_pmtu_ipv6.pkt  | 67 -------------------
 2 files changed, 134 deletions(-)
 delete mode 100644 tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv4.pkt
 delete mode 100644 tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv6.pkt

diff --git a/tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv4.pkt b/tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv4.pkt
deleted file mode 100644
index f2ef931b77a1c..0000000000000
--- a/tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv4.pkt
+++ /dev/null
@@ -1,67 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-//
-// Test that IPv4 advertised MSS in SYN-ACK is derived from the configured
-// interface MTU (1500 -> MSS 1460), not the ICMP-learned Path MTU.
-
---ip_version=ipv4
-
-`./defaults.sh
-ethtool -K tun0 tso off
-`
-
-//
-// Connection 1: Learn PMTU exception (MTU 1200 -> MSS 1160)
-//
-    0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
-   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
-   +0 bind(3, ..., ...) = 0
-   +0 listen(3, 1) = 0
-
-   +0 < S 0:0(0) win 65535 <mss 1460,sackOK,nop,nop,nop,wscale 8>
-   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
-  +.1 < . 1:1(0) ack 1 win 257
-   +0 accept(3, ..., ...) = 4
-
-// Send a full 1460-byte segment
-   +0 write(4, ..., 1460) = 1460
-   +0 > P. 1:1461(1460) ack 1
-
-// ICMP Fragmentation Needed arrives indicating next-hop MTU 1200
-   +0 < icmp unreachable frag_needed mtu 1200 [1:1461(1460)]
-
-// Local host retransmits using the learned MTU 1200 (MSS = 1200 - 40 = 1160)
-   +0 > . 1:1161(1160) ack 1
-   +0 > P. 1161:1461(300) ack 1
-   +0 < R 1:1(0) ack 1461 win 0
-
-// Close connection 1 and listener
-   +0 close(4) = 0
-   +0 close(3) = 0
-
-//
-// Connection 2: New connection from the same peer
-//
-   +0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
-   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
-   +0 bind(3, ..., ...) = 0
-   +0 listen(3, 1) = 0
-
-   +0 < S 0:0(0) win 65535 <mss 1460,sackOK,nop,nop,nop,wscale 8>
-
-// Verify: SYN-ACK MUST advertise configured MSS 1460, NOT the learned PMTU MSS 1160
-   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
-   +0 < . 1:1(0) ack 1 win 257
-   +0 accept(3, ..., ...) = 4
-
-// Verify: Outgoing transmit MSS is still constrained by the learned PMTU 1200
-   +0 write(4, ..., 1460) = 1460
-   +0 > . 1:1161(1160) ack 1
-   +0 > P. 1161:1461(300) ack 1
-   +0 < . 1:1(0) ack 1461 win 257
-
-// Clean up
-   +0 close(4) = 0
-   +0 > F. 1461:1461(0) ack 1
-   +0 < F. 1:1(0) ack 1462 win 257
-   +0 > . 1462:1462(0) ack 2
-   +0 close(3) = 0
diff --git a/tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv6.pkt b/tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv6.pkt
deleted file mode 100644
index c7638b11a815b..0000000000000
--- a/tools/testing/selftests/net/packetdrill/tcp_advmss_pmtu_ipv6.pkt
+++ /dev/null
@@ -1,67 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-//
-// Test that IPv6 advertised MSS in SYN-ACK is derived from the configured
-// interface MTU (1520 -> MSS 1460), not the ICMPv6-learned Path MTU.
-
---ip_version=ipv6
-
-`./defaults.sh
-ethtool -K tun0 tso off
-`
-
-//
-// Connection 1: Learn PMTU exception (MTU 1280 -> MSS 1220)
-//
-    0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
-   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
-   +0 bind(3, ..., ...) = 0
-   +0 listen(3, 1) = 0
-
-   +0 < S 0:0(0) win 65535 <mss 1460,sackOK,nop,nop,nop,wscale 8>
-   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
-  +.1 < . 1:1(0) ack 1 win 257
-   +0 accept(3, ..., ...) = 4
-
-// Send a full 1460-byte segment
-   +0 write(4, ..., 1460) = 1460
-   +0 > P. 1:1461(1460) ack 1
-
-// ICMPv6 Packet Too Big arrives indicating next-hop MTU 1280
-   +0 < icmp packet_too_big mtu 1280 [1:1461(1460)]
-
-// Local host retransmits using the learned MTU 1280 (MSS = 1280 - 40 - 20 = 1220)
-   +0 > . 1:1221(1220) ack 1
-   +0 > P. 1221:1461(240) ack 1
-   +0 < R 1:1(0) ack 1461 win 0
-
-// Close connection 1 and listener
-   +0 close(4) = 0
-   +0 close(3) = 0
-
-//
-// Connection 2: New connection from the same peer
-//
-   +0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
-   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
-   +0 bind(3, ..., ...) = 0
-   +0 listen(3, 1) = 0
-
-   +0 < S 0:0(0) win 65535 <mss 1460,sackOK,nop,nop,nop,wscale 8>
-
-// Verify: SYN-ACK MUST advertise configured MSS 1460, NOT the learned PMTU MSS 1220
-   +0 > S. 0:0(0) ack 1 <mss 1460,nop,nop,sackOK,nop,wscale 8>
-   +0 < . 1:1(0) ack 1 win 257
-   +0 accept(3, ..., ...) = 4
-
-// Verify: Outgoing transmit MSS is still constrained by the learned PMTU 1280
-   +0 write(4, ..., 1460) = 1460
-   +0 > . 1:1221(1220) ack 1
-   +0 > P. 1221:1461(240) ack 1
-   +0 < . 1:1(0) ack 1461 win 257
-
-// Clean up
-   +0 close(4) = 0
-   +0 > F. 1461:1461(0) ack 1
-   +0 < F. 1:1(0) ack 1462 win 257
-   +0 > . 1462:1462(0) ack 2
-   +0 close(3) = 0
-- 
2.53.0

