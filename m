Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873652;
	b=mNrMNu7eMIdZZ0t6cKjgtaoaVa08JqnolohIbb0GzbBP0SkpWuwC0xeYqGy3r+i4+7JS
	 fYZ7G/3z/wFDYEGAAVp1NdlW5LYlzVnJQV1Oyi40ld9vG5ARCbRL+fc8C1tHWDn0c7mT3
	 PRlodBxW/mIG+6hlqLzSBJNyVtgfDSnaOtwR/KRbOs2hzSUNJa9Pr7D3M88+rD0itbhtQ
	 ZN43coB978yvA+EoO1+lB3Fd0kyUtgDVsN2RkbfOy4Nyky8wpASuWGOCGajcCm/URfgAt
	 qj0IVZn24pWaZHjZvybd3OF0LHIPL6Abynj1ft2Dp+Oqfb3EXt9lSvFUOq7xyR+3r0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ufeQS+dS1q3uSdcUUSMG6JpI93HNjmAqxcP+yDQOmNg=;
	b=vaUT+NU0IQANSzNEzno4Akx5Edwnw44RpJCDIXy//FMBNRZA47LmtUR3VRcq8s8xGb65
	 Ux3n9rDWAwvwXcGZqWa/YCjhTgwMWXhW3dI0AM+MWntON8mdcHvzXcCgo+LBt/QwWeRA3
	 dyihidmLrF0phVnNmtYrc+hwPM/9gXtGVVAkY3qJzq9Qrs2+7iQrmEEwam9qSVU7VRtSv
	 P7+jCqZwca9hxBPY4xXa+kyp+O7AXl5HCc1+1vxhG7YB4I7Y4aPpkYPZdHb82PEHilHfO
	 hch3zYwz9NdZjv7YK0KNb35x+7D687MVMIabk9mk9PuZt2gqtHpMyaKCirwLLceeHlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhWISLpW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A3FB609DFA0;
	Mon, 21 Dec 2026 17:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhWISLpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EEF51F008B5;
	Mon, 21 Dec 2026 17:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873651;
	bh=ufeQS+dS1q3uSdcUUSMG6JpI93HNjmAqxcP+yDQOmNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nhWISLpW5p6NLrEmOk7ppDSWPtCvGzelBCCOIxmE0fVoJVo7Ptks5vuWHIuG10z0f
	 LFx7gIZgrCBkTP0XKsZ/HLzsa8hsPzUuFDkihFwPQtnJouqDRaKMH1JKE0m4pjXAZ9
	 RJXxyGVbL20whhQqOQjXSI6TL6N2owtXgfSfr5UZc3Y7OwbONaCl97yZiVLPnOf1I8
	 ld0rPu60fcUed9xvzVY07IrPKkhL17p6NjNGDH9hPnMfIy2mLZzsg8u9bPo7YkzqzS
	 +DHWbnAFkoA78uPcCx+X6rVrjPbkn2UCpaVVZg04JsE3w45cX9AvTOnhaT9Z10EtU5
	 0b1/L8IineBsw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Qingshuang Fu <fuqingshuang@kylinos.cn>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: net: fou_mcast_encap: load the fou module
Date: Mon, 21 Dec 2026 11:52:42 -0500
Message-ID: <20261221171316.1184659-247-sashal@kernel.org>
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

From: Qingshuang Fu <fuqingshuang@kylinos.cn>

[ Upstream commit 6e0ee63cd2c9f0b0d3892306d4d40bd7ef07b285 ]

setup_ipv4() creates a GRETAP tunnel with FOU encap and configures a FOU
port via "ip fou add". Both require the fou module, which cannot be
auto-loaded.

The test assumes CONFIG_NET_FOU=y, which matches the default selftests
config, but fails on kernels built with CONFIG_NET_FOU=m. Without the fou
module, tunnel creation fails and the test reports a false failure with
0/100 received packets:

  RTNETLINK answers: Invalid argument
  TEST: FOU/GRETAP IPv4 multicast encap resubmit (received 0/100)  [FAIL]

Load the fou module and skip the subtest cleanly when unavailable. This
matches the existing fou6 handling in this script and the pattern used in
pmtu.sh.

modprobe is a no-op when CONFIG_NET_FOU=y, so default selftest builds
remain unchanged.

Signed-off-by: Qingshuang Fu <fuqingshuang@kylinos.cn>
Link: https://patch.msgid.link/20260917033049.792209-1-fuqingshuang@kylinos.cn
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6e0ee63cd2c9` to the checked-out v7.3.6 tree.** Its IPv4
FOU/GRETAP selftest can report a multicast regression before it has even
created the tunnel. With `fou` available but initially unloaded, I
reproduced the original **0/100 FAIL** and measured **101/100 received,
PASS** with the patch. With the module unavailable, the patched test
reported **SKIP**. The patch applies cleanly and changes one shell
script. [Runtime log](/tmp/fou-backport-review.zNA2ka/guest.log)

The runtime check used the checkout’s script and the candidate’s patched
script on a Debian `7.3.4+deb14-amd64` guest. I verified the
configuration, affected code, and patch applicability separately against
the exact v7.3.6 checkout.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `selftests: net: fou_mcast_encap`. The action is
**load**. The intent is to make the IPv4 subtest request its FOU
prerequisite before creating the tunnel. |
| 1.2 Tags | `Signed-off-by: Qingshuang Fu <fuqingshuang@kylinos.cn>`,
`Link:` to the submission below, and `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. The committed message has no `Fixes`, `Reported-by`,
`Tested-by`, `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. [Submiss
ion](https://patch.msgid.link/20260917033049.792209-1-
fuqingshuang@kylinos.cn) |
| 1.3 Body | The author reports `RTNETLINK answers: Invalid argument`
followed by a 0/100 failure. The script assumes the selftest
configuration’s built-in FOU support. With modular FOU initially
unloaded, GRETAP setup fails and the script proceeds to count packets.
The message identifies a configuration condition and gives no release
range. |
| 1.4 Hidden fix | This is a test-correctness fix. A setup failure is
presented to the operator as a packet-delivery failure. I reproduced
both messages in the guest. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `tools/testing/selftests/net/fou_mcast_encap.sh`,
**+7/−4**, two hunks. The first touches a comment in `setup_ipv4()`. The
executable change is in the top-level dispatcher. [Local
script](/home/sasha/linux-
cve/tools/testing/selftests/net/fou_mcast_encap.sh:53) |
| 2.2 Before and after | Hunk 1 removes the built-in-only assumption
from the comment. Hunk 2 replaces unconditional IPv4 setup and ping with
`modprobe -q fou` followed by either setup and ping or `log_test_skip`.
Execution then reaches the existing IPv6 branch. |
| 2.3 Mechanism | Missing test prerequisite. The original dispatcher
ignores `setup_ipv4()`’s exit status and calls `run_ping_test()` even if
`eoudp4` does not exist. |
| 2.4 Quality and risk | The guard fixes the verified unloaded-module
case without changing the packet-count assertion. Its limitation is that
`modprobe` checks module availability. It can skip usable built-in FOU
when module metadata is missing, and a successful load alone cannot
establish that tunnel encapsulation was compiled in. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Both the assumption and the unconditional calls came from
Anton Danilov’s `e5382133c51cc`, which introduced the test. Ancestry
checks place it in **v7.3-rc1**, after v7.2, and in the local HEAD. |
| 3.2 Introducing commit | The committed candidate has no `Fixes` tag to
follow. The v1 submission identified `e5382133c51cc`, independently
confirmed by blame. Its diff added the script, Makefile entry, and test
configuration. |
| 3.3 File history | The local file history contains only the
introducing commit. On the candidate’s upstream history, the next change
to this file is the candidate itself. |
| 3.4 Author | Qingshuang Fu is a prior net-selftest contributor. Local
history includes `11e41444a3f6d` and `2d83aa65dc983` in `fin_ack_lat`.
The networking maintainer entry lists Jakub Kicinski among the
maintainers. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:19014) |
| 3.5 Dependencies | The local script already uses `modprobe` and
`log_test_skip` for IPv6. The regression test and the underlying
multicast resubmit change `3cb8d4b9bfeb8` are ancestors of HEAD. The
candidate needs no companion patch. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched v2 by patch ID. Its
`-a` output listed v2 alone, but the changelog linked v1, and I
retrieved both discussions. On v1, Kicinski questioned the fix’s
importance, requested removal of a comment, and asked whether the author
had reproduced the failure. V2 went to `net-next`. On v2, an automated
reviewer raised the tunnel-configuration and built-in-metadata concerns.
The author deferred a follow-up. [V1 maintainer review](https://lore.ker
nel.org/netdev/20260916174029.78939f6b@kernel.org/) · [V2 review](https:
//lore.kernel.org/netdev/178996230975.2160803.17640968761180621275@kerne
l.org/) |
| 4.2 Review coverage | `b4 dig -w` identified networking maintainers,
selftest maintainer Shuah Khan, original test author Anton Danilov, and
the `netdev`, `linux-kselftest`, and `linux-kernel` lists. Kicinski
participated directly and signed the commit. |
| 4.3 Bug report | Fu reported reproducing the failure on Ubuntu
`6.8.0-138-generic` and observing a skip after patching. That
establishes one author-reported occurrence. My guest test separately
verified the successful module-load path. [Author’s report](https://lore
.kernel.org/netdev/14cff809-d338-4a95-8e7d-10759615b394@kylinos.cn/) |
| 4.4 Series | Both revisions are single patches. V2 matches the
upstream commit. The subject and author search located both threads and
no later revision. |
| 4.5 Stable discussion | Neither retrieved thread contained an explicit
stable nomination. Targeted stable-archive queries returned HTTP 404, so
archive-wide absence of a discussion is **unverified**. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | `setup_ipv4()` loses a comment. The top-level shell
code supplies the new control flow. `run_ping_test()` appears in the
diff context and retains its implementation. |
| 5.2 Callers | The net selftest Makefile registers the script in
`TEST_PROGS`. Its top-level code is the sole caller of `setup_ipv4()` in
the script. `run_ping_test()` serves both address families.
[Makefile](/home/sasha/linux-
cve/tools/testing/selftests/net/Makefile:45) |
| 5.3 Callees | `setup_ipv4()` asks `ip` to create FOU-encapsulated
GRETAP links and register the receiver’s FOU port. `run_ping_test()`
reads the RX counter around 100 pings. `log_test_skip()` records the
kselftest skip result. [Packet check](/home/sasha/linux-
cve/tools/testing/selftests/net/fou_mcast_encap.sh:127) · [Skip
helper](/home/sasha/linux-cve/tools/testing/selftests/net/lib.sh:447) |
| 5.4 Reachability | Running the selftest reaches this path directly.
GRETAP’s `ipgre_newlink()` calls `ipgre_newlink_encap_setup()`, then
`ip_tunnel_encap_setup()` and `ip_encap_hlen()`. Without registered FOU
operations, the latter returns `-EINVAL`. Loading `fou` registers the
generic-netlink family and, with tunnel support enabled, the
encapsulation operations. [GRETAP handler](/home/sasha/linux-
cve/net/ipv4/ip_gre.c:1399) · [Encapsulation lookup](/home/sasha/linux-
cve/include/net/ip_tunnels.h:525) · [FOU
initialization](/home/sasha/linux-cve/net/ipv4/fou_core.c:1245) |
| 5.5 Similar patterns | The IPv6 subtest already loads `fou6`.
`pmtu.sh` loads `fou` and additionally checks whether port and tunnel
creation succeed. That distinction confirms the candidate’s narrower
coverage. [IPv6 setup](/home/sasha/linux-
cve/tools/testing/selftests/net/fou_mcast_encap.sh:89) · [PMTU
setup](/home/sasha/linux-cve/tools/testing/selftests/net/pmtu.sh:407) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The checked-out script, index, and HEAD all match the
exact candidate preimage, blob `70210d39fba33`. |
| 6.2 Application | `git apply --check --index` passed for the upstream
diff. `bash -n` passed for the patched script. No adaptation is
required. |
| 6.3 Equivalent fixes | Path-limited history and direct inspection
agree. The local dispatcher still calls IPv4 setup and ping
unconditionally. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT for network regression testing.** The
changed file is a userspace kselftest. Production networking code is
outside the diff. |
| 7.2 Activity | The latest 20 local commits under
`tools/testing/selftests/net` include test fixes and new coverage. This
particular script has had one commit in the local tree. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Network-selftest operators running the IPv4 case on
modular kernels. The supplied net-selftest config requests both
`CONFIG_NET_FOU=y` and `CONFIG_NET_FOU_IP_TUNNELS=y`. [Selftest
config](/home/sasha/linux-cve/tools/testing/selftests/net/config:90) |
| 8.2 Trigger | Run the test with tunnel support enabled and `fou`
initially unloaded. The v7.3.6 Kconfig accepted `NET_FOU=m` with
`NET_FOU_IP_TUNNELS=y` when the dependent tunnel drivers were modular.
This resolves the reviewer’s concern that the combination was
impossible. The setup requires network-administration privileges in the
relevant namespace, and inserting a module requires module-loading
privilege. [Kconfig](/home/sasha/linux-cve/net/ipv4/Kconfig:321) |
| 8.3 Severity | **MEDIUM for validation.** The original reported 0/100
and exited 1. The patched script received 101/100 and exited 0. With the
module file withheld it skipped and exited 4. The measured figure is the
tunnel interface’s RX-counter delta. [Guest results](/tmp/fou-backport-
review.zNA2ka/guest.log) |
| 8.4 Trade-off | The benefit is restored IPv4 multicast regression
coverage on a verified configuration. The risk is a false skip in a
minimal test environment, or a residual false failure when FOU loads
without tunnel support. The demonstrated coverage gain outweighs those
limitations for this tree. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is a reproducible false
failure, a measured recovery of packet reception, correct skip behavior
when the module is absent, and an exact clean application. The evidence
against is the maintainer’s low assessment of urgency and the limits of
`modprobe` as a capability check. The prevalence of minimal environments
affected by false skips is unknown.

**9.2 Record:** The local stable rules admit fixes for real problems
that bother users, including issues below production-crash severity.
[Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** — reproduced the original
failure and verified both new branches. |
| 2. Real bug affecting users | **PASS** — the shipped test reports a
packet-delivery failure when tunnel setup failed. |
| 3. Important issue | **PASS** — an entire IPv4 regression check gives
a false result on a supported configuration. The impact is on
validation. |
| 4. Small and contained | **PASS** — one shell script, +7/−4. |
| 5. No new feature or API | **PASS** — the change loads an existing
module and uses an existing skip helper. |
| 6. Applies locally | **PASS** — exact preimage and successful indexed
apply check. |

**9.3 Record:** No exception category is needed. This qualifies as a
selftest correctness fix.

**9.4 Record:** The measured failure and recovery justify backporting
this commit as written to v7.3.6.

### Verification

- **Phase 1.** Read the upstream Git object, compared its body and
  trailers with the supplied candidate, and confirmed its ancestry in
  `origin/master`.
- **Phase 2.** Inspected the complete diff, `--numstat`, and the
  numbered local script. Confirmed two hunks, one changed file, and the
  unconditional call after setup.
- **Phase 3.** Ran line-range blame, path-limited file and author
  histories, introducing-commit inspection, maintainer lookup, and
  `merge-base --is-ancestor` against HEAD and release tags. These
  established the introduction, author context, and prerequisites.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, retrieved v1
  separately, and read all five v1 and four v2 messages. Direct web
  access failed, but `b4` recovered both threads. Targeted stable
  searches yielded no usable discussion.
- **Phase 5.** Inspected the Makefile, script, shell helpers, sibling
  tests, FOU module objects, generic-netlink lookup, GRETAP handler, and
  encapsulation registration and lookup. Semcode was unavailable, so I
  traced the calls in source.
- **Phase 6.** Checked the version in Git and the Makefile, compared
  blob IDs, searched local file history, and ran the indexed apply and
  shell-syntax checks. The checkout’s script remained unchanged.
- **Phase 7.** Read the networking `MAINTAINERS` entry and compared the
  latest 20 subsystem commits with this script’s history.
- **Phase 8.** Resolved the modular configuration with this checkout’s
  Kconfig. Ran three tests in an isolated guest and verified its
  shutdown. A separate `modprobe` dry run using synthetic built-in
  metadata returned 0 with the index present and 1 with an empty module
  tree, confirming the metadata caveat. [Resolved
  configuration](/tmp/fou-backport-review.zNA2ka/kconfig) · [Runtime
  log](/tmp/fou-backport-review.zNA2ka/guest.log)
- **Phase 9.** Compared those results with the checked-out stable rules.
  **Unverified:** an end-to-end run on a booted v7.3.6 binary, the
  number of affected installations, and the completeness of the stable-
  archive search.

**YES**

 tools/testing/selftests/net/fou_mcast_encap.sh | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/net/fou_mcast_encap.sh b/tools/testing/selftests/net/fou_mcast_encap.sh
index 70210d39fba33..5f84d58d3075b 100755
--- a/tools/testing/selftests/net/fou_mcast_encap.sh
+++ b/tools/testing/selftests/net/fou_mcast_encap.sh
@@ -51,8 +51,6 @@ setup_common() {
 }
 
 setup_ipv4() {
-	# IPv4 FOU (CONFIG_NET_FOU) is built in on kernels configured for
-	# these tests, so no module load is needed here.
 	ip -n "$NSENDER" addr add 10.0.0.1/24 dev veth_s
 	ip -n "$NRECV" addr add 10.0.0.2/24 dev veth_r
 
@@ -160,8 +158,13 @@ run_ping_test() {
 }
 
 setup_common
-setup_ipv4
-run_ping_test -4 eoudp4 "$TUN4_R" "FOU/GRETAP IPv4 multicast encap resubmit"
+
+if modprobe -q fou; then
+	setup_ipv4
+	run_ping_test -4 eoudp4 "$TUN4_R" "FOU/GRETAP IPv4 multicast encap resubmit"
+else
+	log_test_skip "FOU/GRETAP IPv4 multicast encap resubmit"
+fi
 
 if setup_ipv6; then
 	run_ping_test -6 eoudp6 "$TUN6_R" "FOU/ip6gretap IPv6 multicast encap resubmit"
-- 
2.53.0

