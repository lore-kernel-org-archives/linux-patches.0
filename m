Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873874;
	b=QMhdM6r0XNpXxel4qKKRi/E280O8Jo5J7alUkTnt1R5xR1qS6sm0mLtJDXN4o6UMl8jO
	 4aZR+RCIzRzoibDL5zqDA2XiXOB8t3MdWimYXIGzByPPTMlg3y+R+YSMwIfpsEvAqvxZ3
	 j57RhqJJB1kZZQDR3Khclz30Hx4db++iIiInyt9AvuLowGqGML5PjGXmxrj4cqglPBMwy
	 oOfE1nj4pdVVLwK97QrvvElCzzW9c9XCwJQcAxKzhXRppEZVNNe/NxZ2xmVEAa1cuJnO1
	 TYgegnJ8rsZUYlwPuVzfOE4MNpxf/MDYaZLer91bbORZKa88p6xmGZVpbFH2qURhDBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DhtkWRZndlrLfisFaSCVaaXXcnlSTDyb1d/pq/ieaAQ=;
	b=coOZ0WRhHk4hL/YCl1rEIKLrHGz5OtKEDxHBBMczVfB1M7kEVqnXiysfctL6NhkGKLXh
	 DANnvGdBxwm4/6g/WpXsXy5k0eZ9aGZrZSRhcoUDAwp15/XPhpO48I5z8fm34Rzppbign
	 iLAd6CNBOcopN90gRUEufVQicNHLaeGebQV++R3Igi6PSJ1pGDHPG5b1qnRw6s45Fu8Jk
	 SQiK6CNE0u3LUqvi9uc2YZVArnIdyyzfGltIGT5CcsBMx/vfQE15bxIsQzJggzw5ue6D4
	 B5IfBr0Y4qb8HRIJlJgNnvLGhNVRN/RSS4YVc8+1SGcGkSIt/0UuBy0dvW8pS1gHrHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3ccjCou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BD5F6086CC4;
	Mon, 21 Dec 2026 17:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g3ccjCou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5CFD1F000E8;
	Mon, 21 Dec 2026 17:24:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873874;
	bh=DhtkWRZndlrLfisFaSCVaaXXcnlSTDyb1d/pq/ieaAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g3ccjCou6m/kGwJ16m4pgW1nQMxmQeZDTYKe/W1+AKQihY2Uv+ErsMITHqwHG7muL
	 XDRvvFJPOcd8uXCePuRSzJxM6A+cR/vP1Dnsnl+iACSu8MTQvIA2MMPxdyz/1fhaOU
	 tpj2W0X87ZjXYfWzR7ZIgLK9gVnls8td6dKg37hJr0PucgpqPlJ65vqcQMJjLe1/1C
	 p6Fbk665lPwtx1EVBY1nn+f/Pn+4ZAKBDASalmuCHaxr5EhauR9sTq3wzgzexsm+2B
	 vNo3bi+418PIYSj74kOFy/E6h378O/S3Tf6FGbajdo6gaxL2SiJQhNSDxXMdDfg9Fg
	 XnNTgBAOb6z1g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Edoardo Canepa <edoardo.canepa@canonical.com>,
	Po-Hsu Lin <po-hsu.lin@canonical.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests/net: run tun tests in a dedicated network namespace
Date: Mon, 21 Dec 2026 11:54:43 -0500
Message-ID: <20261221171316.1184659-368-sashal@kernel.org>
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

From: Edoardo Canepa <edoardo.canepa@canonical.com>

[ Upstream commit fcc1a92b7a901473ce052d34c2d1d33da15739e4 ]

The tun_vnet_udptnl fixture creates a fresh tap device, assigns it a
fixed MAC address and installs the outer neighbor entry as
NUD_PERMANENT.  On systems where systemd-udevd is running and a systemd
.link file sets

    MACAddressPolicy=persistent

(the default shipped by systemd in 99-default.link, so this is what
most systemd-based hosts inherit), systemd-udevd's net_setup_link
builtin asynchronously sends an RTM_SETLINK to reassign the freshly
created tap device's MAC to a machine-persistent value.  When that
lands after the fixture has configured the device, both directions
break:

- recv_gso_packet transmits through the tap, and the address change
  flushes the neighbor entry the fixture installed:

    do_setlink
    -> netif_set_mac_address
       -> call_netdevice_notifiers(NETDEV_CHANGEADDR)
          -> ndisc_netdev_event (arp_netdev_event for an IPv4 outer)
             -> neigh_changeaddr
                -> neigh_flush_dev(tbl, dev, /* skip_perm = */ false)

  so the packet hits __neigh_create() and waits on neighbor resolution
  that never completes.

- send_gso_packet writes frames addressed to the MAC the fixture
  assigned.  Once the tap has a different address, eth_type_trans()
  marks them PACKET_OTHERHOST and the IP receive path drops them.

Either way nothing arrives before the receive timeout, and the test
fails with, for example:

  tun.c:947:send_gso_packet:Expected ret (0) == variant->data_size (1)
  tun.c:948:send_gso_packet:Expected r_num_mss (0) == variant->r_num_mss (1)
  tun.c:962:recv_gso_packet:Expected ret (0) == variant->data_size (1)

The failure is non-deterministic and reproduces on a plain
systemd-based VM with no containers.

Fix by calling unshare(CLONE_NEWNET) from both fixture setups.  The
harness runs each test in its own forked process, so every test gets a
private network namespace that is torn down with it, and all tap and
geneve devices are created in a namespace that systemd-udevd (running
in the init netns) does not watch, so its RTM_SETLINK never fires
against them.

Creating a network namespace needs CAP_SYS_ADMIN in the current user
namespace and CONFIG_NET_NS=y, neither of which the tests required
before.  Where they are unavailable the unshare() is reported with
SKIP() rather than aborting, so the binary still emits a full TAP
stream and a runner can tell "network namespaces unavailable" apart
from a real tun/tap regression.

Verified on a plain systemd-based VM running the affected kernel.
Without the fix, 1000 sequential invocations of

  tun -r tun_vnet_udptnl.4in6_nogsosz_1byte.recv_gso_packet

fail 10 times, and 2 out of 20 full runs of the test binary fail.  With
the fix there are no failures in either case.

Reported-by: Po-Hsu Lin <po-hsu.lin@canonical.com>
Closes: https://bugs.launchpad.net/bugs/2158217
Signed-off-by: Edoardo Canepa <edoardo.canepa@canonical.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20260917111520.2614448-1-edoardo.canepa@canonical.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fcc1a92b7a90` to the checked-out Linux v7.3.6 tree.** This
tree contains the TAP fixture that intermittently reports a networking
regression when host `systemd-udevd` changes the test device’s MAC
address. The nine-line patch applies cleanly and builds. The author
measured 10 failures in 1,000 targeted runs and 2 failures in 20 full
runs before the fix, with zero failures in both sets afterward. [Patch
and measurements](https://lore.kernel.org/netdev/20260917111520.2614448-
1-edoardo.canepa@canonical.com/)

There is one local reporting caveat. I ran the patched binary with
namespace creation denied. All 96 tunnel cases stopped before device
setup and printed the reason. The harness marked 84 `SKIP` and 12
`XPASS` because it reclassifies skipped cases registered as expected
failures. This limits diagnostic accuracy on restricted runners. It does
not affect the isolation fix on runners that can create a namespace.
[Local harness](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:1247)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `selftests/net`, verb `run`. The intent is to
give each affected TUN selftest its own network namespace. |
| 1.2 Tags | `Reported-by: Po-Hsu Lin <po-hsu.lin@canonical.com>` ·
`Closes: https://bugs.launchpad.net/bugs/2158217` · `Signed-off-by:
Edoardo Canepa <edoardo.canepa@canonical.com>` · `Reviewed-by: Simon
Horman <horms@kernel.org>` · `Link: https://patch.msgid.link/20260917111
520.2614448-1-edoardo.canepa@canonical.com` · `Signed-off-by: Jakub
Kicinski <kuba@kernel.org>`. The commit has no `Fixes`, `Tested-by`,
`Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The fixture assigns a TAP MAC and installs a permanent
neighbor. A later MAC change by host udev invalidates the neighbor in
one traffic direction and leaves test frames addressed to the old MAC in
the other. The observable symptom is a receive timeout followed by a
zero-byte assertion failure. The author reproduced it on a plain systemd
VM and gave before-and-after counts without naming the VM’s exact kernel
release. |
| 1.4 Hidden fix | The subject describes test setup. The body documents
a real, measured false failure in both packet directions. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `tools/testing/selftests/net/tun.c`,
**+9/−0**. Three hunks cover an include and two fixture setup functions.
|
| 2.2 Hunk behavior | The first hunk adds `<sched.h>`.
`FIXTURE_SETUP(tun)` now calls `unshare(CLONE_NEWNET)` before its first
`tun_alloc()`. `FIXTURE_SETUP(tun_vnet_udptnl)` does the same before
`tun_open()` or any link, neighbor, route, or socket setup. Each failure
branch records `strerror(errno)` and returns through `SKIP()`. |
| 2.3 Mechanism | This fixes a race between test setup and host link
configuration. The test creates its devices in the child’s new network
namespace, which also determines where their device events are
delivered. |
| 2.4 Quality | Isolation occurs before the first device is created. The
patch changes no driver, packet-processing code, or ABI. The cost is a
new execution prerequisite for both fixtures, including the five basic
lifecycle tests. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `24e59f26eef2c` introduced the UDP-tunnel setup, including
the fixed MAC and neighbor configuration. It first appeared in the v7.0
development cycle and is an ancestor of this checkout. `839b92fede7ba`
introduced the older basic fixture in v5.19. The reported packet
failures concern the UDP-tunnel fixture. |
| 3.2 Introducing commit | The commit under review has no `Fixes`
trailer. The mailed v3 identifies `24e59f26eef2c`, independently
confirmed by blame and `git show`. Its intervening file history includes
the send and receive tests and a separate IPv6 addressing fix. |
| 3.3 File history | `400e658aa096c` added the send test,
`6bdd7ae6059ec` added the receive test, and `87db2fdef5a7c` added
variants. More recently, `ee2d4c2d7cc18` added a third fixture,
`tun_vnet_gso`, which tests VLAN-tagged GSO writes. |
| 3.4 Author | The path-limited author search found this patch upstream
and no earlier net-selftest commit by Edoardo Canepa in local `HEAD`.
`MAINTAINERS` lists Simon Horman as networking reviewer and Jakub
Kicinski as networking maintainer. [Maintainer
entries](/home/sasha/linux-cve/MAINTAINERS:19014) |
| 3.5 Prerequisites | Both target fixtures, the harness `SKIP()` macro,
and the original send and receive tests exist locally. No companion
commit or source adaptation is needed. |

### Phase 4 — Mailing lists and bug report

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched v3 by patch ID. Its revision listing
showed v1 and v3. The v3 changelog linked v2, which I retrieved
separately. Jakub requested moving `unshare()` from a custom `main()`
into the fixture setups. Review also identified the need to report
unavailable namespaces. V3 corrected the send-path explanation, withdrew
an incorrect device-leak claim, and repeated the measurements on a
freshly booted host. Simon reviewed v3. I found no later revision or
outstanding objection in the retrieved threads. [V3 and revision history
](https://lore.kernel.org/netdev/20260917111520.2614448-1-
edoardo.canepa@canonical.com/) |
| 4.2 Review audience | `b4 dig -w` confirmed the recipients included
the networking maintainers, Simon Horman, kselftest maintainer Shuah
Khan, original fixture author Xu Du, and the `netdev`, `linux-
kselftest`, and `linux-kernel` lists. Simon supplied the formal review.
[Review reply](https://lore.kernel.org/netdev/20260921130901.GP13925@hor
ms.kernel.org/) |
| 4.3 Bug report | Ian Whitfield filed the Launchpad report. Retrying
changed which cases failed, and unexpected `not ok` results failed the
whole `net:tun` test. The report includes zero-byte results where 1,423
or 65,423 bytes were expected. Launchpad recorded one affected user and
zero duplicates. The commit credits Po-Hsu Lin as reporter. [Launchpad
bug 2158217](https://bugs.launchpad.net/bugs/2158217) |
| 4.4 Series | The upstream submission is one patch. An earlier Ubuntu
two-patch submission paired namespace isolation with the IPv6 address
correction. That correction is present locally as `ef01724fa235a` and
addresses a distinct routing problem. [Ubuntu
submission](https://lists.ubuntu.com/archives/kernel-
team/2026-August/171308.html) |
| 4.5 Stable discussion | The retrieved upstream threads contain no
explicit reviewer stable nomination or objection. Direct stable-archive
queries returned an access or server error. A broader subject search
recovered the upstream threads. Separate stable-list discussion remains
unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The modified functions are the setups for `tun` and
`tun_vnet_udptnl`. Semcode was unavailable, so I traced the local source
and harness macros. |
| 5.2 Callers | The `TEST_F` wrapper forks and calls setup in the child
before the test body. Five detach/delete/close cases use `tun`. Two
packet tests across 48 variants use `tun_vnet_udptnl`. [Harness
wrapper](/home/sasha/linux-
cve/tools/testing/selftests/kselftest_harness.h:435) |
| 5.3 Callees | Basic setup calls `tun_alloc()` twice. Tunnel setup
calls `tun_open()` to create and address the TAP, installs addresses and
`NUD_PERMANENT` neighbors, creates the Geneve interface, checks routes,
and opens a UDP socket. All occur after the new namespace check. [Tunnel
setup](/home/sasha/linux-cve/tools/testing/selftests/net/tun.c:864) ·
[Neighbor helper](/home/sasha/linux-
cve/tools/testing/selftests/net/tuntap_helpers.h:85) |
| 5.4 Reachability | `recv_gso_packet` sends UDP through Geneve and
reads the TAP. A MAC change sends `NETDEV_CHANGEADDR` to ARP or IPv6
neighbor discovery. Both call `neigh_changeaddr()`, which flushes even
permanent entries, leaving the test waiting for delivery.
`send_gso_packet` writes an Ethernet frame to the TAP and receives on
UDP. A unicast frame for the old MAC becomes `PACKET_OTHERHOST` and is
dropped by IPv4 or IPv6 input. Both paths are exercised directly by the
selftest. [Packet tests](/home/sasha/linux-
cve/tools/testing/selftests/net/tun.c:1071) · [Neighbor
flush](/home/sasha/linux-cve/net/core/neighbour.c:454) · [MAC
classification](/home/sasha/linux-cve/include/linux/etherdevice.h:651) |
| 5.5 Similar code | Other net selftests, including `icmp_rfc4884.c`,
already create private network namespaces. The third local TUN fixture
passes `NULL` for the MAC, installs no neighbor, and checks TAP write
results. It has no dependency on delivery to the fixed MAC involved in
this report. [VLAN fixture](/home/sasha/linux-
cve/tools/testing/selftests/net/tun.c:552) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Tree and affected code | `git describe HEAD` returned **v7.3.6**,
commit `1a0388846138e`. The local Makefile agrees. The UDP-tunnel setup
creates the TAP with `param_hwaddr_outer_src` and installs the outer
neighbor in the inherited namespace. [Local source](/home/sasha/linux-
cve/tools/testing/selftests/net/tun.c:875) |
| 6.2 Backport difficulty | `git apply --check --verbose` accepted all
three hunks. The two fixture hunks moved by 1 and 136 lines. The exact
patch then applied and the `tun` binary built in a temporary copy of the
local source. |
| 6.3 Equivalent fixes | File history and source inspection found no
local namespace isolation for these fixtures. `ef01724fa235a` changes
IPv6 test addresses, and `c952291593e54` changes assertions for expected
failures. Neither prevents the MAC change. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for networking validation. The change
is confined to the userspace TUN/TAP selftest. Its direct users are
kernel testers and CI operators. |
| 7.2 Activity | The last 20 local changes under
`tools/testing/selftests/net` include new coverage and fixes to existing
tests. The narrower `tun.c` history identifies the fixture and packet
tests precisely enough to establish applicability. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | Runners executing the TUN selftests in a
namespace where host udev manages newly created devices. The local
networking selftest configuration already requests `CONFIG_NET_NS=y`,
TUN, and Geneve. [Selftest configuration](/home/sasha/linux-
cve/tools/testing/selftests/net/config:98) |
| 8.2 Trigger | Host udev must apply its persistent-MAC policy after the
fixture has configured the TAP. The ordering is intermittent. Fresh TAP
creation already requires `CAP_NET_ADMIN` in the relevant namespace. The
patch additionally requires `CAP_SYS_ADMIN` in the current user
namespace and kernel network-namespace support to execute the test
bodies. [Namespace permission check](/home/sasha/linux-
cve/kernel/nsproxy.c:221) · [systemd default link policy](https://github
.com/systemd/systemd/blob/v259/network/99-default.link) |
| 8.3 Severity | **MEDIUM** for validation. A working kernel can fail
the entire TUN test run, as the distribution report documents. The
demonstrated failure is a test timeout and false regression report. [Bug
report](https://bugs.launchpad.net/bugs/2158217) |
| 8.4 Trade-off | **High benefit for affected runners, low overall
regression risk.** The measured false failures disappear on the author’s
VM. Restricted runners lose coverage for both fixtures, and the local
harness mislabels 12 skipped tunnel cases as `XPASS`. Every such result
retains the namespace-error diagnostic. |

### Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is the distribution failure
report, repeat-run measurements, verified local packet paths, maintainer
review, clean application, and successful build. The evidence against is
reduced coverage on restricted runners and the verified `XPASS`
reporting issue. I could verify the denied-namespace path locally. This
environment lacked `/dev/net/tun` and effective capabilities, so
privileged packet delivery on a running v7.3.6 kernel remains
independently unverified.

**9.2 Record:** I applied the six criteria to the checked-out tree. Its
stable rules explicitly allow a real, user-reported problem with
practical consequences. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Isolation precedes device
creation. The author tested both traffic directions through full runs.
The local build and restricted-runner checks succeeded, with the
reporting caveat above. |
| Fixes a real user-affecting bug | PASS | The distribution report
records unexpected failures of the complete test. |
| Important issue | PASS | Repeated false regression reports compromise
stable-kernel validation. Severity is medium. |
| Small and contained | PASS | Nine additions in one selftest source
file. |
| No new feature or API | PASS | Uses existing namespace and harness
interfaces. |
| Applies to this tree | PASS | Clean application and successful
compilation against v7.3.6 headers. |

**9.3 Record:** No device-ID, quirk, DT, build, or documentation
exception is needed. This qualifies as a selftest correctness fix.

**9.4 Record:** The measured validation benefit and absence of
production-code changes outweigh the restricted-runner coverage and
labeling costs on v7.3.6.

### Verification

- **Phase 1.** Read the upstream Git object and compared its subject,
  full message, trailers, failure counts, and diagnostics with the
  supplied candidate. The mailed v3 separately identifies the
  introducing commit.
- **Phase 2.** Inspected `git show --numstat --patch` and the complete
  local fixture bodies. Confirmed one file, nine added lines, and
  namespace creation before either fixture acquires resources.
- **Phase 3.** Ran line-range blame, inspected the introducing commit,
  checked the named commits with `git merge-base --is-ancestor`, and
  queried file, function-name, and author history with path limits.
  Release ancestry placed the tunnel setup after v6.19 and in v7.0-rc1.
  An exploratory `v6.20` tag lookup was unavailable and was unnecessary
  to that determination.
- **Phase 4.** Ran `b4 dig`, `-a`, `-w`, and `-m`, then retrieved the v1
  and v2 mailboxes. Read the reviewer replies, v3 changelog, and Ubuntu
  submission. Direct browser opens failed for several archive URLs. `b4`
  recovered the upstream messages, and the Launchpad API returned the
  report, affected-user count, duplicates, and discussion. Stable-
  specific archive access remained unsuccessful.
- **Phase 5.** Traced harness setup, skip, and teardown handling, the
  TUN open/write paths, Ethernet header construction, Geneve
  transmission, IPv4/IPv6 neighbor handling, and other-host drops.
  Checked namespace-tagged device event delivery and systemd’s link-
  policy implementation. [Kernel event delivery](/home/sasha/linux-
  cve/lib/kobject_uevent.c:382) · [systemd link configuration](https://g
  ithub.com/systemd/systemd/blob/v259/src/udev/net/link-config.c#L688) ·
  [systemd `RTM_SETLINK` construction](https://github.com/systemd/system
  d/blob/v259/src/libsystemd/sd-netlink/netlink-util.c#L286)
- **Phase 6.** Cross-checked the tag, HEAD, and Makefile. Ran the apply
  check, applied the exact patch in a temporary source copy, generated
  local UAPI headers, and built `tun`. Compared the result with the
  checkout and confirmed the nine-line difference. The checkout’s
  `tun.c` remained unchanged.
- **Phase 7.** Read the networking entries in `MAINTAINERS`, the
  selftest Makefile, and the 20 most recent path-limited networking-
  selftest commits.
- **Phase 8.** Checked the selftest configuration, kernel capability
  checks, local device availability, and process capabilities. Ran both
  patched fixture groups. The basic fixture emitted five skips. The
  tunnel fixture emitted 84 skips and 12 unexpected passes, all with
  `Operation not permitted`. Both commands completed with status zero.
  [Basic fixture results](/tmp/tun-review.Y5h2VoUG/ns-denied-tun.tap) ·
  [Tunnel fixture results](/tmp/tun-review.Y5h2VoUG/ns-denied-
  tunnel.tap)
- **Phase 9.** Compared the verified scope, impact, tests, and
  limitations with the local stable rules. The successful privileged
  before-and-after runs are the author’s measurements. Separate upstream
  stable-list discussion and a local privileged packet run remain
  unverified.

**YES**

 tools/testing/selftests/net/tun.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/tools/testing/selftests/net/tun.c b/tools/testing/selftests/net/tun.c
index afaa81c9bac53..34de2580e32ec 100644
--- a/tools/testing/selftests/net/tun.c
+++ b/tools/testing/selftests/net/tun.c
@@ -4,6 +4,7 @@
 
 #include <errno.h>
 #include <fcntl.h>
+#include <sched.h>
 #include <stdio.h>
 #include <stdlib.h>
 #include <string.h>
@@ -489,6 +490,10 @@ FIXTURE(tun)
 
 FIXTURE_SETUP(tun)
 {
+	if (unshare(CLONE_NEWNET))
+		SKIP(return, "Cannot create network namespace: %s",
+		     strerror(errno));
+
 	memset(self->ifname, 0, sizeof(self->ifname));
 
 	self->fd = tun_alloc(self->ifname);
@@ -868,6 +873,10 @@ FIXTURE_SETUP(tun_vnet_udptnl)
 	struct sockaddr_storage ssa, dsa;
 	void *sip, *dip, *smac, *dmac;
 
+	if (unshare(CLONE_NEWNET))
+		SKIP(return, "Cannot create network namespace: %s",
+		     strerror(errno));
+
 	flags = (variant->is_tap ? IFF_TAP : IFF_TUN) | IFF_VNET_HDR |
 		IFF_MULTI_QUEUE | IFF_NO_PI;
 	features = TUN_F_CSUM | TUN_F_UDP_TUNNEL_GSO |
-- 
2.53.0

