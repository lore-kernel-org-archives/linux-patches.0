Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874365;
	b=b9HmnlinfcSP6VPVE498rqBC742Rrvg0uHKfvMFMbFLxNMD1JylVoNv7qkWGT0QIEsmX
	 Xy0ZLxrxCj4AVRWrQiZFDrXOawemr+LuFKCF9jKAsaEGLJsv0ySPw9tgH8E86UFtkH3ID
	 IewLINHLfB0QOFk57kp5Z3MagkH6YM1hEn5EKSFIfBPmgOLsx4N/1Zav2MPBTUAX7psJb
	 9R0TWN9faw6YBgavPx7Qy5eCnzs7HnUD9cS8eiRoma07p4YMSVMLB5ewFosrDXij4NyIo
	 xtjHfYtTWwo+dQ1Bz7ms3iW0tilVzSuIRF9UhBSwbks63Qon7ocTS18dz6ghlYXsCow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874365;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sLRTmUenogJXvT2nCKUdLNeJVRkCb4gvZPUlKiiIJus=;
	b=OFJbN4PDyzYmOUZgJ7PrKyPTtDNOmnmUULb6iigkxTUtbybX1ycaar5rMWYjyPe4ax5P
	 fGNZ692OjZOLBiWpbCsdxDAjCNShbGH1r+bruDT4642HMPnGfucHDxAG0XdtPc9sQBN8E
	 mgQHXt0WD5fhcvSFBYFUCYM6ncMZQjdEZ9Bxe0kBb2y8YaeO8GYpIWtNmPsngBwLbR40O
	 v+XhnDbk1vu4/iUXCwWweD/JMCQ4QfAysc8eQdYOMRvvI3y75CxzfOeMUlQXdLqvUYfHD
	 vUwZ79d5Qful55lfhSXcMHAJMpJHFzjHRF3d0Yyhk5/RNaiBpQRvCijcR9oyw3nq6gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZI2HsB9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A23C607BAAA;
	Mon, 21 Dec 2026 17:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cZI2HsB9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62FD31F008B3;
	Mon, 21 Dec 2026 17:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874364;
	bh=sLRTmUenogJXvT2nCKUdLNeJVRkCb4gvZPUlKiiIJus=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cZI2HsB98IaWvQZPhN2MPY0nZM8Hkizta0yfiZCz20M2lbQq90brR1KHhu/u87sGV
	 7//zm4PM1Nl9vmfQsfTgKqQi/X78m2YBUfc12vPX2MNdij5u80KKhm/TTD5TWjnjhg
	 +FSQNhhMsU6MqbYXEm9ewQdVlBsmVc6pWQLCyjWpBgqgeZpjLtoNM0/8vsLjI0TUHL
	 UVsrr9bIl4Lj5oSMbXuuLWRW15mpA2bI5dcwuJHEbu/lgxsbmqqS1mcVFydUDa4k1P
	 xMurh0GSfEAVVOVdlZvpLYw9Gdd4CBCeU0J23qxuVbpt2hPfT+mRfmYzS1jWy/czjo
	 Uor5aonPYVbGw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jakub Kicinski <kuba@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: netfilter: nft_queue.sh: only queue icmp echo request/reply
Date: Mon, 21 Dec 2026 11:58:57 -0500
Message-ID: <20261221171316.1184659-622-sashal@kernel.org>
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

From: Jakub Kicinski <kuba@kernel.org>

[ Upstream commit 99fa01d7d1feb14389487d72652065861f7640f6 ]

The bridge test flakes on debug kernels:

  FAIL: Expected 10 packets total, but got 24 packets total
  hook 3 packets 00000008
  hook 4 packets 00000010

The surplus are icmp fragment reassembly timeouts.  The udp flood in the
stress test leaves incomplete datagrams behind in ns2 and ns3, 30 seconds
later their reassembly queues expire and both namespaces send icmp time
exceeded to ns1's pre-bridge address.  ns3 is not reconfigured when the
router is turned into a bridge, so its messages arrive via veth2 and are
then forwarded out of br0. Such packets are locally originated from the
bridge point of view and are queued from the bridge output and
postrouting hooks, which is why only those two counters are off.

Restrict the ipv4 rule to echo request/reply, the icmpv6 rule already
does this.

We used to see 1 flake a day in NIPA before locally queuing this change,
zero flakes since (over 9 days)

Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Reviewed-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: `99fa01d7d1feb` selftests: netfilter: nft_queue.sh: only
queue icmp echo request/reply

### Phase 1: Commit message
- **1.1** Subsystem is netfilter selftests (`nft_queue.sh`). The verb is
  "only queue", which narrows a match. The stated aim is to stop a flaky
  bridge-queue test failure.
- **1.2** Tags:
  - Author SoB: Jakub Kicinski (net maintainer)
  - Reviewed-by: Florian Westphal (netfilter maintainer, who wrote the
    bridge test)
  - SoB: Pablo Neira Ayuso (netfilter maintainer)
  - No Fixes:, Reported-by:, Link: or Cc: stable.
- **1.3** The bridge test fails on debug kernels with "Expected 10
  packets total, but got 24". The cause is that the earlier UDP stress
  test leaves incomplete fragmented datagrams in ns2 and ns3. About 30
  seconds later their reassembly queues expire and they send ICMP time-
  exceeded. The bridge test does not reconfigure ns3, so those ICMP
  packets go through br0. They count as locally originated, so the `ip
  protocol icmp` rule queues them on the bridge output and postrouting
  hooks. Jakub reports about one NIPA flake a day before the change and
  none in 9 days after it.
- **1.4** This is not a hidden kernel fix. It fixes a false failure in
  the test itself.

### Phase 2: Diff
- **2.1** One file, +1/-1, in the `load_ruleset()` heredoc.
- **2.2** Before, the nfq chain queued every IPv4 ICMP packet. After, it
  queues only echo-request and echo-reply, which matches the icmpv6 rule
  on the next line.
- **2.3** Logic fix in the test: the match was too broad.
- **2.4** Obviously correct. The test only checks ping traffic, so
  restricting to echo types keeps what it measures. No kernel code
  changes, so there is no runtime regression risk.

### Phase 3: Git history
- **3.1** `ip protocol icmp queue bypass` is at line 95 of this tree.
  The bridge test that exposes the problem, `8a2cfe7951f67` ("selftests:
  nft_queue.sh: add a bridge queue test", Florian Westphal), is in v7.2
  and so in this tree. The stress test `dde1a6084c5ca` is in v7.0.
- **3.2** There is no Fixes: tag. In practice the flake comes from
  `8a2cfe7951f67` combined with `dde1a6084c5ca`, and both are present
  here.
- **3.3** v7.3 to the fix has no other change to `nft_queue.sh`. The fix
  stands alone.
- **3.4** Jakub is the net maintainer and runs NIPA. Florian maintains
  netfilter and wrote the test.
- **3.5** No prerequisites. `git apply --check` succeeds on v7.3.6.

### Phase 4: Mailing list
- **4.1** `b4 dig -a` finds a single v1, "[PATCH nf-next] …", at
  `20260918183109.3918131-1-kuba@kernel.org`. The applied version is
  that v1.
- **4.2** Florian replied with "Thanks for debugging and fixing this!"
  and his Reviewed-by. He explained that he had not considered
  reassembly-timeout ICMP errors when he wrote the test. No objections
  or NAKs.
- **4.3** There is no external bug report. The evidence is the NIPA
  flake rate.
- **4.4** Standalone, not part of a series.
- **4.5** Not checked against the stable list (UNVERIFIED). It was sent
  to nf-next, not nf, so the authors saw it as non-urgent.

### Phase 5: Semantic analysis
- `load_ruleset()` is used for the inet tables (prio 0 and 20) and the
  bridge tables (prio 10 and 20).
- In `test_queue_stress`, socat floods UDP from `/dev/zero` to ns2 and
  ns3. `test_queue_bridge` flushes and readdresses only ns1 and ns2; ns3
  is left alone. That matches the mechanism in the commit message.
- The same file already restricts ICMPv6 to echo types, and the VRF test
  matches on `icmp type echo-request`. The fix makes IPv4 consistent
  with both.

### Phase 6: This tree (7.3.6)
- **6.1** The buggy rule, the bridge test and the stress test are all
  present.
- **6.2** Applies cleanly.
- **6.3** No related fix is in the tree.

### Phase 7: Subsystem
Kselftest for netfilter nfqueue. It is test code only, but the stable CI
systems (LKFT, KernelCI, NIPA-style runs) do run net selftests.

### Phase 8: Impact and risk
- **8.1** Affects people running `nft_queue.sh` on 7.3.y, mainly CI.
- **8.2** Triggers on timing, mostly on debug and slow kernels: the
  30-second reassembly timeout has to fire during the bridge test.
- **8.3** The result is a false FAIL with no kernel impact. Severity is
  LOW to MEDIUM: flaky tests in stable CI waste triage time and hide
  real regressions.
- **8.4** Small benefit, essentially zero risk. A one-line test change
  cannot regress kernel behaviour.

### Phase 9: Synthesis
**For backporting:**
- It removes a confirmed, root-caused flake in a test this tree ships.
- One line, test-only, reviewed by the test's author, applies cleanly.
- Stable routinely takes selftest flake fixes when the test is present.

**Against:**
- It fixes no kernel bug.
- It was sent to nf-next, not the fixes tree.

**Stable rules checklist:**
1. Obviously correct and tested: PASS (9 days without a flake in NIPA,
   reviewed by Florian).
2. Fixes a real bug: PASS, but the bug is in the test, not the kernel.
3. Important issue: FAIL in the strict sense; selftest fixes are an
   accepted category.
4. Small and contained: PASS (+1/-1).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS.

**Exception category:** a selftest correctness fix, close in spirit to
build and documentation fixes because it has no runtime risk.

On balance, the test that flakes is in 7.3.y and the stable CI farms run
it. A one-line fix with no kernel risk that stops false failures is a
reasonable pick.

### Verification
- [Phase 1] `git show 99fa01d7d1feb`: tags are Jakub's SoB, Florian's
  Reviewed-by and Pablo's SoB; there is no Fixes, Reported-by or Link.
- [Phase 2] Diff is +1/-1 in the `load_ruleset()` nfq chain, `ip
  protocol icmp` → `icmp type { echo-request, echo-reply }`.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `8a2cfe7951f67` (bridge test) is an ancestor of v7.2 and
  v7.3.
- [Phase 3] `dde1a6084c5ca` (stress test) is in v7.0.
- [Phase 3] The fix is in next-20261021, not in v7.3.
- [Phase 3] `git log v7.3..99fa01d7d1feb -- nft_queue.sh` lists only
  this commit.
- [Phase 3] `git apply --check` on the current HEAD succeeds.
- [Phase 4] `b4 dig -a` shows a single v1 sent to nf-next. The thread
  contains Florian's R-b and explanation, with no objections.
- [Phase 5] Read `test_queue_stress` (UDP floods to ns2 and ns3) and
  `test_queue_bridge` (only ns1 and ns2 readdressed). This is consistent
  with the commit's mechanism.
- [Phase 6] Line 95 of the local file has `ip protocol icmp queue
  bypass`, so the buggy rule is present.
- UNVERIFIED: the 30-second reassembly-timeout timing (taken from the
  commit message, not reproduced).
- UNVERIFIED: whether stable CI has actually seen this flake on 7.3.y.
- UNVERIFIED: any stable mailing list discussion.

I couldn't delete `/tmp/nfq-thread` (it holds the downloaded lore
thread) because it had become the session's working directory and the
safety check blocked the removal. You can remove it by hand.

**YES**

 tools/testing/selftests/net/netfilter/nft_queue.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/netfilter/nft_queue.sh b/tools/testing/selftests/net/netfilter/nft_queue.sh
index 7c857a2e0f349..c8d1f2eb41339 100755
--- a/tools/testing/selftests/net/netfilter/nft_queue.sh
+++ b/tools/testing/selftests/net/netfilter/nft_queue.sh
@@ -92,7 +92,7 @@ load_ruleset() {
 ip netns exec "$nsrouter" nft -f /dev/stdin <<EOF
 table $family $name {
 	chain nfq {
-		ip protocol icmp queue bypass
+		icmp type { "echo-request", "echo-reply" } queue bypass
 		icmpv6 type { "echo-request", "echo-reply" } queue num 1 bypass
 	}
 	chain pre {
-- 
2.53.0

