Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873589;
	b=qWpnozLT3IjHbdilEmGAn80KvcFTCwRIxfL9IuwvmW6oxFFvNfuhK9UALvKGbGlO784a
	 KLOy7NtW7IzMk1idvreeeT6DViTYZns53Ch9NU3/UuiwnlGSQW6K9AZzu+El05REB12yx
	 3NfeUl9TZYaPNilIzbeo1nYncuB8tGTR2DxI45Wj3j8FJZDf8pCMlKD4GYzBQUslZvnBm
	 8WuunyrB90Glet7N4SbYQEiuU5V4jvJ8PWxWjFi2Yp2b/FRokkFv+0CFNYrSOgKK9nuA7
	 KBSRkIUMjD2tVxJgXByl9FJrjmbFToRXdH/objGtQVpwPCGJRIJzs+k1mxMoZnsSCrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873589;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=6CazUrSMVb+tRYDzF60Z+DyDsrQ6We5HqA5Q3TxJpIk=;
	b=QglIAevWr/bNzQi5vMt1AeA3yjIkmPTWBvLQbdR6mF2n2nGgBbMymTfjASoq3sQ3yOoP
	 YXvqk194xO0jbtSXWfsYLTIyIG217BlmsGP72QmGD1rsyFnJDRv5t+hOsyYnTshd6OOqg
	 WcQN4l3wkU7428s9s2PQ7ezCk+zHPmBH0I045hKSYw9mDre2T96qZgVFauYz0q4tzTlMt
	 WKcBOtu/tZ2BpYA0YCmV9NgyQcNgxkRoDiMhgruu6+s5njOtK/FxsOG6uINKZhN7kLO5v
	 ODNhB+lREz3lBPLJtkMJuTcjz3l5MdEY7cnyWXPce6R/OjVKN3YyNyKrX+JSnh/7syQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFI4o7k9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B67609317B;
	Mon, 21 Dec 2026 17:19:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RFI4o7k9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2363C1F000E8;
	Mon, 21 Dec 2026 17:19:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873588;
	bh=6CazUrSMVb+tRYDzF60Z+DyDsrQ6We5HqA5Q3TxJpIk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RFI4o7k9+uSNEkXmFuO03B5+g75bVknus6QaYpK8SUHfvuEIO9vhlMeAtu9D5Gvp4
	 586JqetGWYe7qnJYaDFC24t9pyloIgHu37/msoxJRN79sC+Hxm6nUv7HEqX6ktWAm8
	 e6UIXsT7ZtK0xQ2hbKpOSA2sV7smM9PGdyYRalCNFXNISdLyr/0OVD9TuzP27LoSFw
	 KvRhlqx4aXKLCvOjCWzHoqIb6KMN8G5wa1fYoNUnSt/vzZhL3D0gjzaRK5Gak18s81
	 d+0heXj1FV+iTFnQ4rsl4vqAILWSYABKeJix+TQhDcDlUY5J46MYgvvl9ot58kPfUP
	 O/9tuX1YtiI4A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Narcisa Vasile <narcisav.kernel@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: net: big_tcp_tunnels: Fix the IPv6 route change
Date: Mon, 21 Dec 2026 11:52:05 -0500
Message-ID: <20261221171316.1184659-210-sashal@kernel.org>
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

From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

[ Upstream commit 4077df74d71697ddb59ee2fc4c78d89bf8374702 ]

On slow machines, do_test() raises initcwnd on the route into the tunnel
with "ip route change". For IPv6 traffic this fails with:

  RTNETLINK answers: No such file or directory

The IPv6 prefix route of the tunnel address has metric 256, while
"ip -6 route change" without a metric looks for a route with the default
metric 1024, so nothing is changed. The test still passes, but without
the larger initcwnd it is meant to use.

Pass the metric of the prefix route.

Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Reviewed-by: Narcisa Vasile <narcisav.kernel@gmail.com>
Link: https://patch.msgid.link/20261007014731.1277055-1-yanhaishuang@cmss.chinamobile.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4077df74d716` to the checked-out **v7.3.6** tree. Its BIG TCP
tunnel selftest can report a pass after failing to set the IPv6 initial
congestion window. I reproduced the route failure on both VXLAN and
Geneve. In both cases, adding `metric 256` installed `initcwnd 100` on
the intended route. The patch applies cleanly and changes one selftest
command.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `selftests: net: big_tcp_tunnels`. Action `Fix`. The
stated intent is to make the IPv6 route change succeed during slow-
machine test setup. |
| 1.2 | The committed trailers are `Signed-off-by: Haishuang Yan
<yanhaishuang@cmss.chinamobile.com>`, `Reviewed-by: Narcisa Vasile
<narcisav.kernel@gmail.com>`, `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`, and the `Link` to the submission. The commit has no
`Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable `Cc` trailer.
The mailing-list submission and replies provide additional evidence
below. [Commit’s Link trailer](https://patch.msgid.link/20261007014731.1
277055-1-yanhaishuang@cmss.chinamobile.com) |
| 1.3 | The author reports `RTNETLINK answers: No such file or
directory`. The tunnel’s connected IPv6 prefix has metric 256. With the
metric omitted, the change requests metric 1024 and misses that route.
The script can still pass its packet-count checks. The message names no
affected release. |
| 1.4 | This is an explicit correctness fix. The observable defect is
that the test proceeds without a setting it announced and attempted to
install. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file and one hunk in `do_test()`, with two lines added and
one removed. [Affected command]( /home/sasha/linux-
cve/tools/testing/selftests/net/big_tcp_tunnels.sh:148) |
| 2.2 | Before the patch, the IPv6 branch requested `initcwnd 100` on
`2001:db8::2:0/112 dev tun0` with an implicit metric. The patch supplies
`metric 256` to the same command. This is test setup before traffic
generation. |
| 2.3 | The bug is a route-selection error. Local address configuration
assigns the prefix metric 256. The IPv6 netlink route handler defaults
an unspecified metric to 1024. The routing table compares metrics when
replacing a route and returns `ENOENT` when it finds no match for a
change-only request. [Metric definitions](/home/sasha/linux-
cve/include/uapi/linux/ipv6_route.h:61) · [Prefix
creation](/home/sasha/linux-cve/net/ipv6/addrconf.c:2498) · [Netlink
default](/home/sasha/linux-cve/net/ipv6/route.c:5710) · [Failed
replacement](/home/sasha/linux-cve/net/ipv6/ip6_fib.c:1299) |
| 2.4 | The explicit metric matches the route that this script creates
in its client namespace. The change is confined to that route, and the
before-and-after runtime check confirmed the intended result on both
tunnel types. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame on both `HEAD` and the candidate’s parent attributes the
faulty command to Alice Mikityanska’s `1d62b83fb751`, “selftests: net:
Fix slow configurations in big_tcp_tunnels.sh.” Ancestry places its
introduction in the v7.3 development cycle, by v7.3-rc1. It is an
ancestor of this checkout. |
| 3.2 | The original email explicitly identifies `1d62b83fb751` in a
`Fixes` trailer. Its diff introduced the slow-machine branch and both
route commands. Its message explains that slow configurations could
produce zero BIG TCP packets, motivating the larger window. The file
history from that commit through local `HEAD` contains no intervening
change. [Introducing patch](https://patch.msgid.link/20260822120308.1165
200-5-alice.kernel@fastmail.im) |
| 3.3 | Earlier file history includes test creation (`5cb53743e1ff`),
waiting for `netserver` (`dc170da3347e`), and two threshold adjustments
(`bb42c16f489f`, `f7d0400bd345`). The candidate directly follows the
slow-machine change in the file history. |
| 3.4 | Haishuang Yan has prior IPv6 tunnel contributions, including
`01f5bffad555` in `ip6_tunnel`. The local `MAINTAINERS` entry identifies
Jakub Kicinski as a networking maintainer. Narcisa Vasile supplied the
recorded review. |
| 3.5 | The slow-machine setup is present. The candidate needs no
companion patch, new helper, or interface change. The local script and
the candidate’s parent have identical Git blobs. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID and found one revision, v1,
posted October 7, 2026. Narcisa Vasile reviewed it. Alice Mikityanska
subsequently supplied `Tested-by: Alice Mikityanska
<alice.kernel@fastmail.im>`. The four-message thread contains no
objection, requested revision, or stable nomination. [Original thread](h
ttps://lore.kernel.org/netdev/20261007014731.1277055-1-
yanhaishuang@cmss.chinamobile.com/) · [Tested-by reply](https://lore.ker
nel.org/netdev/a300a06d-89d0-4977-95aa-a0b3d375a8b4@app.fastmail.com/) |
| 4.2 | Original recipients included networking maintainers David
Miller, Eric Dumazet, Jakub Kicinski, and Paolo Abeni, selftest
maintainer Shuah Khan, Alice Mikityanska, Matthieu Baerts, Simon Horman,
and the `netdev`, `linux-kselftest`, and `linux-kernel` lists. |
| 4.3 | The submission itself reports the IPv6 error and the passing
test. The earlier slow-machine series also links a CI run that recorded
zero BIG TCP RX and TX packets with inner IPv6 and checksum offload
disabled. That log documents why the setup matters. It predates the
faulty route command. The number of affected users is unverified. [CI
log](https://netdev-ctrl.bots.linux.dev/logs/vmksft/net-
dbg/results/751124/21-big-tcp-tunnels-sh/stdout) |
| 4.4 | This was a standalone `[PATCH net]`. The author’s nearby bareudp
coverage work was a separate series. |
| 4.5 | A targeted stable-list archive search returned no matches. On
the *earlier* slow-machine series, Paolo Abeni preferred `net-next` for
selftest stability improvements. Matthieu Baerts cited the CI benefit
and considered stable backporting optional. Those comments establish the
limited urgency of this class of change. [Predecessor discussion](https:
//lore.kernel.org/netdev/90a3231f-663b-4d24-b08a-
28ea87a2c148@kernel.org/) |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | `do_test()` is the sole modified function. |
| 5.2 | Its sole caller in this script is the top-level test loop,
immediately after `setup_tunnel()`. The networking selftests Makefile
registers the script in `TEST_PROGS`. [Caller](/home/sasha/linux-
cve/tools/testing/selftests/net/big_tcp_tunnels.sh:213) ·
[Registration](/home/sasha/linux-
cve/tools/testing/selftests/net/Makefile:16) |
| 5.3 | `setup_tunnel()` assigns `2001:db8::2:2/112` to `tun0` without
an explicit metric. `do_test()` sets the TSO sysctl, changes the route,
runs `netperf`, then evaluates BIG TCP and SACK packet counts. Those
assertions do not inspect `initcwnd`. [Address setup](/home/sasha/linux-
cve/tools/testing/selftests/net/big_tcp_tunnels.sh:76) ·
[Assertions](/home/sasha/linux-
cve/tools/testing/selftests/net/big_tcp_tunnels.sh:180) |
| 5.4 | The path is reachable by invoking the userspace selftest with
its namespace and networking prerequisites. Route modification requires
`CAP_NET_ADMIN` in the target network namespace. [Permission
check](/home/sasha/linux-cve/net/core/rtnetlink.c:7068) |
| 5.5 | A scoped search of `tools/testing/selftests/net` found only the
paired IPv4 and IPv6 `route change … initcwnd` commands in this script.
|

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6`, at `1a0388846138`. The
local script still omits the metric at line 148. |
| 6.2 | `git apply --check --verbose` accepted the upstream diff. The
local file and upstream preimage both have blob ID
`cc0875e52fb967e624018a370cd83ad5caa434a0`. No backport adjustment is
needed. |
| 6.3 | Local file history and direct source inspection found no
equivalent correction. The current command retains the failure verified
in the focused runtime check. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** to production runtime. The affected component is
the userspace networking regression suite. Its results matter to
developers and CI operators validating stable kernels. |
| 7.2 | The latest 20 commits touching `tools/testing/selftests/net`
show active maintenance, including corrections to packet filtering, test
return values, and packet-count validation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is operators running this BIG TCP tunnel
selftest in slow-machine mode. |
| 8.2 | The exact conditions are `KSFT_MACHINE_SLOW=yes`, inner IPv6
traffic, and transmit checksum offload disabled. Four of the script’s 16
tunnel combinations meet them. The metric mismatch reproduced
deterministically in the focused VXLAN and Geneve checks. |
| 8.3 | **MEDIUM for test validity, LOW for production impact.** The
route update fails, yet packet counters can satisfy the pass criteria. A
passing result therefore cannot establish that the requested initial
window was used. |
| 8.4 | The benefit is reliable setup for a known slow-machine test
condition. Regression risk is very low because the patch supplies one
verified route attribute inside the test namespace. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For:** the defect exists locally, the failure and correction
reproduced on both tunnel types, the original setup author tested the
patch, and the diff applies unchanged. **Against:** the benefit is
confined to selftest runs under specific conditions. **Unverified:** the
affected-user count and a full traffic run on the checked-out kernel. |
| 9.2 | The six stable-rule checks are recorded below. [Local stable-
kernel rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 | No device-ID, hardware-quirk, device-tree, build, or
documentation exception applies. |
| 9.4 | Backporting is warranted on technical merit. It restores a test
condition this tree already intends to enforce, with a verified and
tightly scoped correction. |

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** — local source establishes
the metric, both tunnel checks confirmed the result, and the thread
records independent testing. |
| 2. Fixes a real user-affecting bug | **PASS** — the selftest emits a
route error and can report success with incomplete setup. |
| 3. Important issue | **PASS for regression-test validity** — a passing
result can conceal failure to install a setting specifically introduced
for slow machines. Production severity is low. |
| 4. Small and contained | **PASS** — one command, one hunk, one script,
`+2/−1`. |
| 5. No new features or APIs | **PASS** — the change supplies an
existing `ip route` argument. |
| 6. Applies to this tree | **PASS** — exact preimage match and
successful dry run. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, Makefile version, and `git describe
HEAD`. Located the upstream object by path-limited subject search. Read
the commit and parsed its four trailers with `git interpret-trailers`. |
| 2 | Inspected the patch, numstat, and parent script. Confirmed one
changed command in the inner-IPv6 slow-machine branch. |
| 3 | Blamed lines 140–149 in the checkout and upstream parent. An
initial blame range was malformed, then the numeric range succeeded.
Read the introducing diff, checked release and `HEAD` ancestry with `git
merge-base --is-ancestor`, and searched path-limited file, function, and
author history. |
| 4 | Ran `b4 dig` by commit with the default, `-a`, `-w`, and `-m`
modes. Read the candidate and predecessor mailboxes. Direct web views
were unavailable and archive GET searches returned HTTP 403. The mailbox
POST searches succeeded for the general and netdev archives and returned
“No results found” for the targeted stable query. Read the raw
predecessor CI log. |
| 5 | With no semcode tool available, inspected the Makefile, script,
and sibling tests using scoped searches. Read the IPv6 prefix creation,
route default, FIB replacement, networking permission check, and TCP
initial-window lookup. |
| 6 | Compared the Git blobs, checked the working file against `HEAD`,
searched local history for related fixes, ran `git apply --check`, and
ran `bash -n` on the patched script. All applicability and syntax checks
passed. |
| 7 | Checked the networking and kselftest `MAINTAINERS` entries and the
last 20 commits under the networking selftests directory. |
| 8 | On the running `7.3.4+deb14-amd64` host, tested the route in
disposable namespaces on loopback, VXLAN, and Geneve. Each original
command returned `ENOENT`. Each corrected route showed `metric 256
initcwnd 100`. The tunnel and archive checks completed on retry after a
sandbox startup space error. The full selftest returned kselftest skip
code 4 because `netperf` was unavailable. |
| 9 | Compared the documented stable rules with the observed failure,
independent testing, local applicability, and test-only scope. The
verdict does not depend on a full traffic run or an estimate of affected
users. |

**YES**

 tools/testing/selftests/net/big_tcp_tunnels.sh | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/big_tcp_tunnels.sh b/tools/testing/selftests/net/big_tcp_tunnels.sh
index cc0875e52fb96..fb43fed824e31 100755
--- a/tools/testing/selftests/net/big_tcp_tunnels.sh
+++ b/tools/testing/selftests/net/big_tcp_tunnels.sh
@@ -145,7 +145,8 @@ do_test() {
 			    route change 192.168.2.0/24 dev tun0 initcwnd 100
 		else
 			ip -netns "$CLIENT_NS" -6 \
-			    route change 2001:db8::2:0/112 dev tun0 initcwnd 100
+			    route change 2001:db8::2:0/112 dev tun0 initcwnd 100 \
+			    metric 256
 		fi
 	else
 		ip netns exec "$CLIENT_NS" \
-- 
2.53.0

