Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873350;
	b=WFBP2qedLAOmlxdnNUeJtC6j8ImTeKDFl63M7pAQ+rqooRexYW8LCi56Zvg9K08BKLfW
	 /PvN5dV38kF1vh0SCwgKpmeJn1l08lE5OPkugd3liuf7WvoLpckKWNwue73Y2l9HQdr7V
	 xclP4PWrKk7uHztDb1c68mQq6TqySj9SpLxXzHNvvySi9nXUATDQ9cawPYToCna5j6iB9
	 vqiU6cwFY3qZoSngasWtBYwRR31krqda+BlZeCo+vs0caf8pfYsfQsw6aIUSzQODUXF5N
	 mrfsHGOeXz5WksLzgPGlCitc4q4aW7coKqO69gZpPGVkFZ6wLtfQ0UEyJfGx9MgUqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873350;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bqJbyVWRA+tFg+CRKELHoNQAWaKfBz1ojkCRB9IK++Y=;
	b=05MePmVyzQzBeSpCONIJld8cr6Puo2txlSgtVTgLcq/AUriKKSD6/5KWLJfdAm4pghdD
	 rDbXjHrgiwjM/3LiNLVBcsYO91nJBRZc29WUbSNOaGn47Z159AexG+iEEHFwMnpPIiZbg
	 f3cNu/tXQtE956VyPOUAaFeO54sv6c5HhAUmHE49kXcrhYMqDooeWbmh4NbNLayshqjH4
	 xfTkwv2wrIQZvoXSpLw+tXaobFsb7vUgy+/0Pv3IhirTUoV3vUah+ASoHqDc+FDGd0LV4
	 yfTnlf+BuH53FKJaDeLCgNYYoBVvcj1tY1P2PCEuY3HWai59orTZ0RlCDS+tPLk0oAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dksWBxm4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D87260A3831;
	Mon, 21 Dec 2026 17:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dksWBxm4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3BD1F00AEE;
	Mon, 21 Dec 2026 17:15:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873350;
	bh=bqJbyVWRA+tFg+CRKELHoNQAWaKfBz1ojkCRB9IK++Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dksWBxm4zzJT89YzmoYkos1Ov75mzbW82XtUJvYmC2PTGj6SsjHY/Y9AF32rmpHY+
	 Nsqm+9v0PEEnc5oq7Gq4/x72fusmRwhCc1f3z1DPE0vvvqZO9dms88wsqMNxOpUE4k
	 rNR8rnmGXrFbrVOl+QO580mpuMK/F3nAyHTgRcpRcJbuQ9mOXzcl6fi2W7jGL9k1jb
	 Ys3BcTJyyPoJ7ciygNIlqSBcurHao2Ok8SMWodSX4QhxW4OE+EoOfkovdU1jXrqOuu
	 JPNQVUzF2GveQ7NsWfoD7ji1vjOq/Bu26isWkmxkFgvvZnvnUaDRe87+xrFDTfczOU
	 Zupcp5zriratw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Victor Nogueira <victor@mojatatu.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	xiyou.wangcong@gmail.com,
	jiri@resnulli.us,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] selftests: tc-testing: keep IPv6 autoconf out of exact-counter checks
Date: Mon, 21 Dec 2026 11:49:59 -0500
Message-ID: <20261221171316.1184659-84-sashal@kernel.org>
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

From: Victor Nogueira <victor@mojatatu.com>

[ Upstream commit eeb63e1e0bfc6203086dd496247e905b84704343 ]

Several tc-testing cases assert an exact bytes/packets value from a single
injected frame, but count every frame that traverses an egress qdisc (or
match with "protocol all"). Every case creates a fresh veth pair (and, for
the gso_skb cases, a netdevsim device) and brings it up with IPv6 enabled;
a device whose link-local autoconfiguration runs then emits neighbour
solicitations, MLD reports and router solicitations for a few seconds.
Those are ordinary Ethernet frames (0x86DD) and are counted too, so the
exact assertions race with the autoconf burst and fail intermittently. The
$DEV0 peer of the veth pair lives in the init netns, so its frames follow
the init-netns IPv6 sysctls.

Conditions to recreate the bug:
Run the affected cases with IPv6 enabled (the tdc default) on net-next
(7.3.0-rc6+). 4e6b fails intermittently (4/6 here); the four netdevsim
"gso_skb" cases fail intermittently too (fb6c 1/25, 0235 4/15, 476f 4/8).
1922 did not trip in the sampled runs but shares the same setup and is
fixed for uniformity. Each failure carries a stray autoconf frame, e.g.
"bytes: 98 != 188".

The Fix:
Fix the affected cases:

 - actions/ife.json 4e6b injects only an 0xED3E frame but matches with
   "protocol all"; scope the filter to that ethertype.

 - The four netdevsim "gso_skb" cases (fb6c, 1922, 476f, 0235) create $ETH
   from within the case and bring it up immediately before installing the
   qdiscs, so the autoconf burst overlaps the measurement. Set
   "addrgenmode none" before the link is brought up, so the device
   generates no link-local address and the counter holds only the injected
   packet. IPv6 stays usable (a manually added address still works), so
   cases that exercise IPv6 are unaffected. On a kernel without IPv6
   (CONFIG_IPV6=n, or booted with ipv6.disable=1) the attribute is not
   available, so the line is made non-fatal like every neighbouring setup
   line.

With this change the affected cases pass 20/20, and the whole ife.json
(51/51) and infra/qdiscs.json (48/48) suites pass, as do the protocol-ipv6
matchall cases (filters/matchall.json 0596, 41df, 8bd2, 2a4a).

Reviewed-by: Jamal Hadi Salim <jhs@mojatatu.com>
Signed-off-by: Victor Nogueira <victor@mojatatu.com>
Link: https://patch.msgid.link/QDISC-L9J8.v1.r0.20261014162217-1@mojatatu.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I'm recommending **YES** for 7.3.y. This is a test-only fix with no
runtime risk: it stops five tc-testing cases that exist in this tree
from failing at random, and it applies cleanly.

## Phase 1: Commit message

- **1.1 Subject:** `selftests: tc-testing:`, verb "keep". It makes flaky
  exact-counter test cases deterministic.
- **1.2 Tags:** Reviewed-by Jamal Hadi Salim (tc maintainer), SoB Victor
  Nogueira (the author), SoB Jakub Kicinski (net maintainer) and a
  patch.msgid Link. There is no Fixes:, Reported-by: or Cc: stable.
- **1.3 Body:** Five cases check an exact bytes/packets count after
  injecting one frame. But they count every frame on the qdisc, or match
  with "protocol all". New veth and netdevsim devices send IPv6 link-
  local autoconf traffic (neighbour solicitations, MLD reports, router
  solicitations) for a few seconds, and those frames get counted too.
  The result is intermittent failures such as "bytes: 98 != 188". The
  author measured failure rates of 4/6 (4e6b), 1/25 (fb6c), 4/15 (0235)
  and 4/8 (476f).
- **1.4 Hidden fix?** It is plainly a fix for flaky tests, not a kernel
  bug.

## Phase 2: Diff

- **2.1 Scope:** 2 files, +5/−1, all in JSON test definitions.
- **2.2 Changes:**
  - In `ife.json` case 4e6b, the filter changes from `protocol all` to
    `protocol 0xED3E`. Only the injected IFE frame can now reach the
    decode action.
  - In `qdiscs.json`, cases fb6c, 1922, 476f and 0235 add `$IP link set
    dev $ETH addrgenmode none || true` before the link is brought up, so
    no link-local autoconf traffic is sent.
- **2.3 Category:** Test reliability, a race between the measurement and
  background traffic.
- **2.4 Quality:** Obviously correct. The new setup line ends in `||
  true`, so it is harmless on kernels built without IPv6. The expected
  values are unchanged.

## Phase 3: Git history

- **3.1 / 3.2:** There is no Fixes: tag. The affected cases came from
  1704cc8640702 (the multiq/taprio gso_skb tests) and a4004aa0debf6 (the
  IFE truncated-header test). `git merge-base --is-ancestor` confirms
  both are in v7.3.
- **3.3:** Upstream there are no later commits to these two files after
  eeb63e1e0bfc6 and no revert. The commit stands alone.
- **3.4:** Victor Nogueira (Mojatatu) wrote the tests being fixed and is
  a regular tc-testing contributor.
- **3.5:** No prerequisites. `git apply --check` passes on 7.3.6.

## Phase 4: Mailing list

- **4.1:** `b4 dig` found a single v1, "[PATCH net-next] …", sent
  2026-10-15. Patchwork-bot confirms it was applied to net-next.
- **4.2:** Reviewed by Jamal Hadi Salim and merged by Jakub Kicinski.
- **4.3:** No external bug report; the author measured the failure rates
  themselves.
- **4.4:** Not part of a series.
- **4.5:** The thread has no stable nomination and no objections. I did
  not search the stable list separately.

## Phase 5: Code semantics

- **5.1–5.4:** Not applicable; the change is JSON test data only, with
  no kernel functions. tdc runs these setup commands as shell commands.
- **5.5:** The same pattern (fresh device, exact counters) could exist
  in other tdc cases. This commit fixes only the five that failed in the
  author's runs.

## Phase 6: This tree (v7.3.6)

- **6.1:** All five cases exist with the pre-fix lines. In this tree,
  4e6b uses `protocol all` (`ife.json:1411`), and fb6c, 1922, 476f and
  0235 bring `$ETH` up right after creating the netdevsim device
  (`qdiscs.json:1558/1601/1643/1683`).
- **6.2:** Applies cleanly.
- **6.3:** No equivalent fix is already present.

## Phase 7: Subsystem

- **7.1:** Selftests for net/sched. They run in CI (tdc), so they affect
  kernel users only indirectly.
- **7.2:** tc-testing is actively developed. 7.3.y has taken 86 selftest
  commits since v7.3, including flake fixes such as `61281b6c9231b
  selftests/bpf: Time tc_edt from its first packet with data`.

## Phase 8: Impact and risk

- **8.1:** It affects people who run tdc against 7.3.y: CI systems and
  stable validation.
- **8.2:** It triggers often with IPv6 enabled, which is the tdc default
  (4/6 runs for 4e6b).
- **8.3:** The failures are false test failures with no kernel impact.
  Severity is LOW for the kernel, but they create noise when validating
  stable releases.
- **8.4:** The benefit is reliable stable test runs for tests that exist
  in this tree. The risk is essentially zero because no kernel code
  changes.

## Phase 9: Synthesis

**For backporting:**
- The flaky tests exist in 7.3.y.
- The fix is tiny and obviously correct, and the tc maintainer reviewed
  it.
- It applies cleanly.
- 7.3.y routinely takes selftest reliability fixes.

**Against:**
- No kernel bug is fixed.

**Stable rules checklist:**
1. Correct and tested: PASS (20/20 runs, full suites pass, reviewed).
2. Real bug: PASS (a real test flake hitting CI).
3. Important: borderline in general, but PASS under the usual selftest-
   fix practice.
4. Small: PASS (+5/−1).
5. No new features: PASS.
6. Applies to this tree: PASS.

**Exception category:** Test fix, with no runtime risk.

## Verification

- [Phase 1] I read the commit message and tags: Reviewed-by Jamal, SoB
  Kuba, no Fixes:/Reported-by.
- [Phase 2] I reviewed the diff (+5/−1, JSON only) and `git diff --stat`
  of eeb63e1e0bfc6.
- [Phase 3] I confirmed with `git merge-base --is-ancestor` that
  1704cc8640702 and a4004aa0debf6 are in v7.3.
- [Phase 3] `git log eeb63e1e0bfc6..master` on both files found no
  follow-ups or reverts.
- [Phase 4] `b4 dig -a` found only v1. The saved mbox shows the
  patchwork "applied to net-next" note, with no stable discussion or
  objections.
- [Phase 6] `git describe` reports v7.3.6. Grepping the files showed all
  five cases with the pre-fix lines. `git apply --check` was clean.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests/` showed 86
  selftest commits in 7.3.y, including flake fixes.
- UNVERIFIED: I did not run tdc locally to reproduce the flakiness. The
  failure rates are the author's numbers.

**YES**

 tools/testing/selftests/tc-testing/tc-tests/actions/ife.json  | 2 +-
 tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/tc-testing/tc-tests/actions/ife.json b/tools/testing/selftests/tc-testing/tc-tests/actions/ife.json
index ece7ec41bf997..135e9fdc6e026 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/actions/ife.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/actions/ife.json
@@ -1408,7 +1408,7 @@
                 "packet": "Ether(type=0xED3E) / Raw(b'\\x00\\x02\\xaa')"
             }
         ],
-        "cmdUnderTest": "$TC filter add dev $DEV1 ingress protocol all matchall action ife decode pipe index 10",
+        "cmdUnderTest": "$TC filter add dev $DEV1 ingress protocol 0xED3E matchall action ife decode pipe index 10",
         "expExitCode": "0",
         "verifyCmd": "$TC -s -j actions get action ife index 10",
         "matchJSON": [
diff --git a/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json b/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
index 0cf12c50fb74b..556a1dda10472 100644
--- a/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
+++ b/tools/testing/selftests/tc-testing/tc-tests/infra/qdiscs.json
@@ -1555,6 +1555,7 @@
         },
         "setup": [
             "echo \"1 1 4\" > /sys/bus/netdevsim/new_device",
+            "$IP link set dev $ETH addrgenmode none || true",
             "$IP link set dev $ETH up || true",
             "$IP l set addr 01:02:03:04:05:06 dev $ETH || true",
             "$IP n add dev $ETH 10.10.11.1 lladdr 01:02:03:04:05:06 dev $ETH || true",
@@ -1598,6 +1599,7 @@
         },
         "setup": [
             "echo \"1 1 4\" > /sys/bus/netdevsim/new_device",
+            "$IP link set dev $ETH addrgenmode none || true",
             "$IP link set dev $ETH up || true",
             "$IP l set addr 01:02:03:04:05:06 dev $ETH || true",
             "$IP n add dev $ETH 10.10.11.1 lladdr 01:02:03:04:05:06 dev $ETH || true",
@@ -1640,6 +1642,7 @@
         },
         "setup": [
             "echo \"1 1 4\" > /sys/bus/netdevsim/new_device",
+            "$IP link set dev $ETH addrgenmode none || true",
             "$IP link set dev $ETH up || true",
             "$IP l set addr 01:02:03:04:05:06 dev $ETH || true",
             "$IP n add dev $ETH 10.10.11.1 lladdr 01:02:03:04:05:06 dev $ETH || true",
@@ -1680,6 +1683,7 @@
         },
         "setup": [
             "echo \"1 1 4\" > /sys/bus/netdevsim/new_device",
+            "$IP link set dev $ETH addrgenmode none || true",
             "$IP link set dev $ETH up || true",
             "$IP l set addr 01:02:03:04:05:06 dev $ETH || true",
             "$IP n add dev $ETH 10.10.11.1 lladdr 01:02:03:04:05:06 dev $ETH || true",
-- 
2.53.0

