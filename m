Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873308;
	b=GDwWzoY0a+drvRslVrErXCPEGM9iBcRE0H0W2Wm5y3w8p8He0jtW7dS5xNlUFdKYTLb4
	 mY/l+hustYJhedBgg1AkA/mQ9gFk2AZehdsdEAW8HBOp7uhunMxrzcCA8yZEIhRKrRQ/l
	 F/LaMlGH/ANtCCnT9GuPpovFI9yd2je+EITpt0WMBZBWewTxbn9B0lFPcMLKIfnH/RGq1
	 zfIdkAgEpvjoJQ7CDPYN4cFiEocbnhERv1Ak6ZTyBEfMh+Qk2h1u1wocanzJkzBtrVjaW
	 NFUVDYBTTaqCXfnC/tL5TwVu+t+XjpwKZBAkzzDoniIH4ul2otKdhJKxsrie7L70m7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873308;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=JTCKLYmx1lvQ/CYSzqJAXr9R7KkHQ6Jss8P2MFJnWMc=;
	b=hYpK8H+aT05eQS9k7fa/EjOIwBAshQNSSA+d6RE7dM2DOPu0qGk+o+/Rxy4+uwh4RFz4
	 m3DBjwdq9GGbvgacO98rQRFvmoYVGph55CQ4qWrVU2id0NsHTPPlKc93NhbapE8GtrZwm
	 cau3Bh0H58YviKND+wKBIuRrc5ek5qE3YG1ZBhtD35DfSGny7RQfwa4w14aBMNebBpwHe
	 cXeuAhNfP66I/fSAIYcMWc+bSVZBdBO7Pg08RrEDHFQwe35JfGTY8WwB+8HhnQAwjFToX
	 tNqz4Y/TCponOw0Vv0c4ItnGWpzRnI4OEFfxl1PSwAfyAA3NX4/nwVVOBybSSS0t9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm12D4GJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 378CA60A5BCE;
	Mon, 21 Dec 2026 17:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fm12D4GJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 659261F008B4;
	Mon, 21 Dec 2026 17:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873307;
	bh=JTCKLYmx1lvQ/CYSzqJAXr9R7KkHQ6Jss8P2MFJnWMc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Fm12D4GJhYULyEGt0Zb2XJKer4JmraaUYBs2n15hOppPWa//7hFcuqL3UIg9Xlro3
	 VQ53I/Z2xR8S89u07VqYkBKTbFqfRJwbX6jYXS5Y+4SLqBapmtwN0RfYE1abtRoEia
	 ZU0DPInbT9Mt3r4CtX+zT64E/J7PqQXlF0HJxHZ98qM0xDSjf/ieqFtGsUu23Josz3
	 1acggB20/JZxRyCcTmTheiwnnpK5Yd7SUkb6yp1NnPwL5/qFZK6Vc0l/wFur1aCR9Z
	 IrNj09cltdX8/iisBafgiXGCThc3CfVui7qpgcSgb21jXsd6o/djqwtFF69LM8yGZ5
	 QKTZx0OgCHB1Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Tianyi Gao <tianyi@cloudflare.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests: net: veth: test XDP_TX to a peer with GRO enabled
Date: Mon, 21 Dec 2026 11:49:35 -0500
Message-ID: <20261221171316.1184659-60-sashal@kernel.org>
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

From: Tianyi Gao <tianyi@cloudflare.com>

[ Upstream commit a70575ae9e812908acf658ec785f81daeba1a23b ]

Test that XDP_TX frames reach a peer that has GRO enabled and no XDP
program. GRO enables NAPI on the peer, so the frames are queued on the
peer's ring, and the peer's NAPI must be scheduled to process them.

Attach a program that returns XDP_TX for every frame, send 5 echo
requests and check that all of them were sent back and that the peer's
NAPI received them, as counted in its xdp_packets statistic. IPv6 is
disabled on both devices, so that only the echo requests are counted.

Add the program to xdp_dummy.bpf.c in a section of its own, so that the
tests that load "section xdp" still get XDP_PASS.

Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://patch.msgid.link/20261016214217.16942-3-tianyi@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Analysis: "selftests: net: veth: test XDP_TX to a peer with GRO
enabled" (upstream a70575ae9e812) for the local tree, 7.3.6

### Phase 1: Commit message

**Step 1.1.** Subsystem is `selftests: net: veth`. The verb is "test".
This is a test-only change: it adds a regression test for XDP_TX sent to
a veth peer that has GRO enabled and no XDP program.
Record: [selftests/net/veth] [test] [regression test for the missing
peer NAPI schedule after XDP_TX]

**Step 1.2. Tags.** Signed-off-by Tianyi Gao (Cloudflare) and Jakub
Kicinski (netdev maintainer). Link:
patch.msgid.link/20261016214217.16942-3. There is no Fixes:, Reported-
by:, Tested-by:, Reviewed-by: or Cc: stable. In the thread, the reviews
(Mohsin Bashir R-b, Lorenzo Bianconi Ack, Jesper Brouer Ack) were given
on patch 1/2, the kernel fix.
Record: maintainer sign-off only; this is patch 2/2 of a `[PATCH net]`
series.

**Step 1.3. Body.** The test attaches an XDP_TX program to veth$DST,
turns on GRO on veth$SRC, and sends 5 pings. It then checks two
counters: 5 frames counted as `xdp_tx` on DST, and 5 frames counted as
`xdp_packets` by the peer's NAPI on SRC. IPv6 is disabled so that only
the echo requests are counted. The new program goes in its own `xdp_tx`
section, so tests that load `section xdp` still get XDP_PASS.
Record: no bug is fixed in the kernel. This is test coverage for the bug
fixed by patch 1/2.

**Step 1.4.** This is not a hidden bug fix. It is a test.

### Phase 2: Diff

**Step 2.1.** Two files change:
- `lib/xdp_dummy.bpf.c`: +6, a new `SEC("xdp_tx")` program that returns
  XDP_TX.
- `veth.sh`: +25, one new test block between the GRO/TSO block and the
  channels block.

Total is +31/-0, all under tools/testing.

**Step 2.2.** Before the change, nothing tested this path. After it,
veth.sh prints `xdp_tx to peer with gro on` as ok or fail.

**Step 2.3.** Category: a test for a fix. No kernel code changes.

**Step 2.4.** The change is minimal, and it cannot cause a runtime
regression in the kernel. I checked whether the extra BPF section could
change what other users of `xdp_dummy.bpf.o` load. All of them (gro.py,
hds.py, ping.py, xdp.py, hw/irq.py, hw/xsk_reconfig.py, hw/gro_hw.py,
hw/nk_qlease.py) pass an explicit `sec xdp` or `sec xdp.frags`. The file
already holds two sections (`xdp` and `xdp.frags`), so a third one
follows existing practice.

### Phase 3: Git history

**Step 3.1.** veth.sh in this tree already has the GRO/TSO and ndo-xmit
blocks that the hunk's context needs. The ndo-xmit block came from
c017800af5c71, which is in v7.3.

**Step 3.2.** There is no Fixes: tag, because this is a test. The fix it
exercises is upstream f16b8c6a656e ("veth: schedule the peer's NAPI
after XDP_TX when only GRO is enabled"), which has `Fixes:
0e672f306a28`. That fix is already in this tree as 6a0eefa1faca1. It
first shipped in v7.3.6; it is not in v7.3.4 or v7.3.5.

**Step 3.3.** Upstream, the commits after this one touching veth.sh are
109b08f37639d (a separate ndo-xmit test) and c1f04ea0aa0f8 (a carrier
test). Neither is a follow-up fix to this test. There are no reverts and
no flakiness fixes.

**Step 3.4.** The author, from Cloudflare, also wrote the kernel fix.
Jakub applied both.

**Step 3.5.** The only dependency is the kernel fix, and it is present.
`git apply --check` of the upstream commit on HEAD succeeds cleanly.

### Phase 4: Mailing list

**Step 4.1.** `b4 dig -a` finds a single revision: v1, `[PATCH net
0/2]`, 2026-10-16. The cover letter explains the impact of the bug: the
peer ring fills and every XDP_TX frame is dropped. It also describes the
usual workaround, a dummy XDP program on the peer, which cost about 33%
of TCP throughput in the author's tests. It says "Patch 2 adds a test
for this case to veth.sh."

**Step 4.2.** The series was sent to netdev and linux-kselftest. The
reviewers (Bashir, Bianconi, Brouer) reviewed patch 1. Patchwork-bot
shows Jakub applied the series to net.

**Step 4.3.** There is no external bug report. The problem comes from
Cloudflare production use.

**Step 4.4.** This is the companion test to patch 1/2, which is already
in this tree.

**Step 4.5.** I found no stable-specific discussion in the thread. I did
not do a separate lore stable search.

### Phase 5: Code semantics

**Step 5.1.** The only "function" added is the BPF program
`xdp_dummy_tx`, plus the shell test block.

**Steps 5.2–5.4.** I traced the path the test drives through this tree's
`drivers/net/veth.c`:
- veth$DST runs the XDP program and gets XDP_TX.
- `veth_xdp_tx` → `veth_xdp_flush_bq` → `veth_xdp_xmit` queues the
  frames on the peer ring, and `xdp_tx` is incremented at veth.c:598.
- `veth_xdp_flush` at veth.c:605-623 now checks `rcv_rq->napi`, which is
  the backported fix.
- The peer's NAPI runs and counts `xdp_packets`.

The `xdp_packets` and `xdp_tx` per-queue ethtool stats the test reads
exist in this tree (veth.c:100, 105).

**Step 5.5.** The BPF selftests have their own `xdp_dummy` in
tools/testing/selftests/bpf/progs, a separate object that this change
does not touch.

### Phase 6: Local tree

**Step 6.1.** `git describe` reports v7.3.6. Both the fix under test and
all of the test's infrastructure are present.

**Step 6.2.** The patch applies cleanly; `git apply --check` was
verified.

**Step 6.3.** The test is not already present. 109b08f37639d is not in
HEAD, but this patch does not need it.

### Phase 7: Subsystem

**Step 7.1.** Networking selftests (veth/XDP). There is no runtime
criticality, because this is test code.

**Step 7.2.** Activity is high. 7.3.y has taken 86 selftest commits
since v7.3, including net ones such as 781f1375270ef and d9af0b56bb2d3.

### Phase 8: Impact and risk

**Step 8.1.** This affects people who run kselftests on 7.3.y (CI,
distros, KernelCI).

**Step 8.2.** It only takes effect when veth.sh is run.

**Step 8.3.** It fixes no kernel failure mode. Its benefit is that it
checks the backported veth fix works and catches a future stable
regression of it.

**Step 8.4.** The kernel risk is zero. The test-side risk is very low:
it is deterministic (static neighbour entry, IPv6 disabled, exactly 5
frames) and should pass here because the fix is present.

### Phase 9: Synthesis

**Step 9.1. Evidence.**
- For:
  - It is the companion test of a fix already backported to 7.3.6.
  - It applies cleanly.
  - It is 31 lines, test-only.
  - 7.3.y routinely takes net selftests.
  - It gives stable CI coverage for a real fix (dropped XDP_TX frames,
    ring exhaustion).
- Against:
  - It does not fix a kernel bug.
- Unresolved:
  - I did not run the test on a 7.3.6 kernel.

**Step 9.2. Stable rules.**
1. Correct: PASS (trivial, maintainer-applied).
2. Real bug: test for a real bug, whose fix is present (PASS under the
   selftest-accompanying-fix practice).
3. Importance: the test covers a dropped-traffic bug.
4. Small: PASS (+31).
5. No new features or APIs: PASS (test only).
6. Applies: PASS.

**Step 9.3.** No exception category applies directly. It falls under the
usual stable practice of taking selftests that accompany backported
fixes.

**Step 9.4.** The underlying fix 6a0eefa1faca1 is already in this tree.
This is its upstream companion regression test, from the same 2-patch
net series. It is self-contained, applies cleanly, and carries no kernel
risk. Taking it keeps stable's veth.sh able to verify that fix.

### Verification
- [Phase 1] Parsed tags: author and Jakub Kicinski SoB, Link to -3
  msgid. No Fixes, Reported-by or Cc: stable.
- [Phase 2] Diff: +6 in xdp_dummy.bpf.c (new `xdp_tx` section), +25 in
  veth.sh. No kernel code.
- [Phase 2] Grepped every user of net/lib `xdp_dummy.bpf.o`: all pass
  explicit `sec xdp` or `sec xdp.frags`, so the new section is not
  picked up by mistake.
- [Phase 3] `git show 6a0eefa1faca1`: the fix (upstream f16b8c6a656e) is
  in HEAD. It is in v7.3.6 and not in v7.3.4 or v7.3.5.
- [Phase 3] `git merge-base --is-ancestor`: a70575ae9e812 and
  109b08f37639d are not in HEAD; c017800af5c71 (context) is in v7.3.
- [Phase 3] `git log a70575ae9e812..origin/master`: no follow-up fixes
  or reverts to this test.
- [Phase 4] `b4 dig -a`: single revision v1, `[PATCH net 0/2]`. Cover
  letter read; reviews and acks are on 1/2; patchwork-bot confirms it
  was applied.
- [Phase 5] veth.c in this tree: `xdp_packets`/`xdp_tx` stats exist
  (lines 100, 105); `veth_xdp_flush` checks `napi` (line ~617).
- [Phase 6] `git apply --check` of the upstream commit on v7.3.6: clean.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests`: 86 commits,
  so selftests are routinely taken into 7.3.y.
- UNVERIFIED: I did not run veth.sh on a 7.3.6 kernel. That it passes is
  inferred from reading the code path.

**YES**

 .../testing/selftests/net/lib/xdp_dummy.bpf.c |  6 +++++
 tools/testing/selftests/net/veth.sh           | 25 +++++++++++++++++++
 2 files changed, 31 insertions(+)

diff --git a/tools/testing/selftests/net/lib/xdp_dummy.bpf.c b/tools/testing/selftests/net/lib/xdp_dummy.bpf.c
index e73fab3edd9f7..95abd67cc184f 100644
--- a/tools/testing/selftests/net/lib/xdp_dummy.bpf.c
+++ b/tools/testing/selftests/net/lib/xdp_dummy.bpf.c
@@ -16,4 +16,10 @@ int xdp_dummy_prog_frags(struct xdp_md *ctx)
 	return XDP_PASS;
 }
 
+SEC("xdp_tx")
+int xdp_dummy_tx(struct xdp_md *ctx)
+{
+	return XDP_TX;
+}
+
 char _license[] SEC("license") = "GPL";
diff --git a/tools/testing/selftests/net/veth.sh b/tools/testing/selftests/net/veth.sh
index 8b867e0675a7c..0167f78604efd 100755
--- a/tools/testing/selftests/net/veth.sh
+++ b/tools/testing/selftests/net/veth.sh
@@ -334,6 +334,31 @@ ip netns exec $NS_DST ethtool -K veth$DST rx-udp-gro-forwarding on
 chk_gro "        - aggregation with TSO off" 1
 cleanup
 
+create_ns
+ip netns exec $NS_SRC sysctl -qw net.ipv6.conf.veth$SRC.disable_ipv6=1
+ip netns exec $NS_DST sysctl -qw net.ipv6.conf.veth$DST.disable_ipv6=1
+ip netns exec $NS_SRC ethtool -K veth$SRC gro on
+ip -n $NS_DST link set dev veth$DST xdp object ${BPF_FILE} section xdp_tx
+# veth$DST sends every frame back, so neither ARP nor ping gets an answer
+mac=`ip netns exec $NS_DST cat /sys/class/net/veth$DST/address`
+ip -n $NS_SRC neigh replace $BM_NET_V4$DST lladdr $mac dev veth$SRC
+ip netns exec $NS_SRC ping -qc 5 -i 0.01 -W 1 $BM_NET_V4$DST >/dev/null
+tx=`ip netns exec $NS_DST ethtool -S veth$DST | \
+    awk '/rx_queue_[0-9]+_xdp_tx:/ {s += $2} END {print s + 0}'`
+rx=`ip netns exec $NS_SRC ethtool -S veth$SRC | \
+    awk '/rx_queue_[0-9]+_xdp_packets:/ {s += $2} END {print s + 0}'`
+printf "%-60s" "xdp_tx to peer with gro on"
+if [ $tx -ne 5 ]; then
+	echo " fail - $tx frames sent back, expected 5"
+	ret=1
+elif [ $rx -ne 5 ]; then
+	echo " fail - $rx frames received by the peer NAPI, expected 5"
+	ret=1
+else
+	echo " ok "
+fi
+cleanup
+
 create_ns
 
 CUR_TX=1
-- 
2.53.0

