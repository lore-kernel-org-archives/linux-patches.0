Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874461;
	b=iROPZSGw9clb1aZhODExA6VnXawhFeKVjthV+muhPJNmkB1Pf3vAwPOufsZ1NoPHKndF
	 xD3I+luLUtIG/BrRy+Lf72mqqGHkeJRwJq0PXB3gfgCMlq7xNxfKKu6B6arNnpC5imHg2
	 I5YWV1N0iQ0MxImL6ilRjrzeKiGdPTohQGywb30xnW7Thgs+/iPQ6CC+JfVdI81w7X6lQ
	 5xdIXlXdbD3KaFa4ntBJEdHh4xSgZ5hqide5DpxsG5De3eAoAl2yRU3LJQn/OL8RMRwsj
	 9LW3FJ4uBH543oUVcbC6dcA0RDTuS/loBBmZQr2slkN4C9snUks2mJd7K5297kO0Y4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=O5mEdeeIALwHo3im7iJ3aYDE20FiftI1y06fMnQiK9Q=;
	b=4J1o+m9YR23LoVEEXDQGg/BZJqIeqtIam4gaTwPt0P9VSTjS7Hygu/mFa3p1+lTY57cK
	 kh/dijJtExKFiw1ai7fhIiAoxcASBW6Zj3U94tdotL1fUDd+TCXOSGwOBM4bzQNWgc2iS
	 RaiFt9wSTNNhEygx5gDvR39LBPIR/B/UK1hsytAYC8en0wTKD3JD/h7w/6VMjLSURlfG7
	 Dd8jZ8yk0DX244nQOX0H6u7eT8TVNtxVrpU6VfSoc2+u/5wNq014vshe+uqccs090RiG9
	 vDiAaKupOJ9KT01tEdlZ7V11QEqfT1gI094EvDwXM2IRFxY/GK/edGOScLkPfbsbL1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG+WgBNx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 534E260A86C0;
	Mon, 21 Dec 2026 17:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HG+WgBNx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF8D51F000DA;
	Mon, 21 Dec 2026 17:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874461;
	bh=O5mEdeeIALwHo3im7iJ3aYDE20FiftI1y06fMnQiK9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HG+WgBNxOv/qjvVVbItVXOhNncIXzImOFdYc/FH4e3R1KwYPU9YU7oRptZSgNn7k+
	 5ZPqF6N7PY3naweB5Xcnoomuv/TCUbztsAedNQ147nxXiJoPPTnQC2oKP25naiGlIJ
	 dzylRNX4kXfq9kndYndcWfBn0+EOeMfPkSHXCIKMF5RGcRV7+LerEOlirx1ajfEkRt
	 CeEcqCrKihtwULAbTxTdvSeFVLIC00R2IGR0drARNcipPEHGc4qPxS4ZHEWhCbseCw
	 NaQnRzebFb+0mEYwIrFnBvv6V7+B8Gni8Cr9IyZ6bfpZGAmG3rz4GKGZLe41klQklY
	 1TVWpv4esuZ2Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	shuah@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] selftests: net: gro: fix OOB access when under-coalescing
Date: Mon, 21 Dec 2026 11:59:52 -0500
Message-ID: <20261221171316.1184659-677-sashal@kernel.org>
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

From: Narcisa Vasile <narcisav.kernel@gmail.com>

[ Upstream commit 7bc21b740291c06b6437fd7ed7fab2d707b35cff ]

When more packets than expected are received, num_pkt
could index beyond the end of the array. Add a check to prevent
OOB access.

Continue receiving until the FIN is received to obtain
the total packet count. This helps diagnose issues by
distinguishing the cases where no coalescing happened from
the partial-coalescing cases that didn't meet the test check.

Signed-off-by: Narcisa Vasile <narcisav.kernel@gmail.com>
Link: https://patch.msgid.link/20260916010029.50911-1-narcisav.kernel@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `7bc21b740291` to the checked-out **Linux v7.3.6** tree. Its
GRO selftest reads an expected-payload array before validating the
packet count. The patch applies cleanly, prevents the out-of-bounds
read, and still reports how many packets arrived. The benefit is
confined to people running the selftest, and the regression risk is very
low.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `selftests: net: gro`, the action is
  `fix`, and the stated intent is to prevent an out-of-bounds read when
  GRO delivers more packets than the test expects.
- **1.2 Record:** The complete trailers are `Signed-off-by: Narcisa
  Vasile <narcisav.kernel@gmail.com>`, `Signed-off-by: Jakub Kicinski
  <kuba@kernel.org>`, and one `Link` to the [original patch submission](
  https://patch.msgid.link/20260916010029.50911-1-
  narcisav.kernel@gmail.com).
- **1.3 Record:** The author identifies the received-packet counter as
  the unchecked index. She wants the receiver to continue through FIN so
  the final count distinguishes partial coalescing from no coalescing.
  The message gives no affected version, crash trace, or observed crash.
- **1.4 Record:** This is an explicit memory-safety fix. More useful
  failure diagnostics are a secondary benefit.

### Phase 2 — Diff

- **2.1 Record:** One hunk changes `check_recv_pkts()` in
  `tools/testing/selftests/net/lib/gro.c`, with two lines added and one
  removed.
- **2.2 Record:** Previously, every non-FIN packet prompted a comparison
  with `correct_payload[num_pkt]`. The new left operand, `num_pkt <
  correct_num_pkts`, short-circuits that comparison and guards the
  diagnostic read inside the branch. Extra packets still contribute to
  the byte and packet totals. The FIN break and final count check
  already existed. [Local receive loop](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1186)
- **2.3 Record:** The logical and physical bounds differ. The caller
  allocates four slots, while individual cases expect one to four
  packets. A surplus packet can therefore read a slot outside that
  case’s expectations while still inside the array. A fifth non-FIN
  packet indexes beyond the array itself. [Array
  size](/home/sasha/linux-cve/tools/testing/selftests/net/lib/gro.c:96)
  · [Caller allocation](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1568)
- **2.4 Record:** The guard uses the bound supplied by every caller.
  Valid entries still receive geometry checks, and an excess packet
  count still fails the test. The hunk changes no allocation, locking,
  interface, or kernel packet-processing code.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both unchecked reads to Coco Li’s
  `7d1575014a63`, `selftests/net: GRO coalesce test`. The original
  source contains the reads. Ancestry checks place their introduction in
  the v5.15 development cycle and confirm the introducing commit is in
  local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. Blame and
  inspection of the introducing commit independently establish
  provenance.
- **3.3 Record:** `8888bf4fb980` moved the helper for reuse.
  `69a4e74e4cc4` added separate over-coalescing accounting. Neither
  supplied the bounds check. The recent local change `bedf11540c68`
  removed an unused variable.
- **3.4 Record:** Narcisa Vasile also authored the adjacent BIG TCP
  selftests change, `9a483b60a0ad`. The local networking maintainer
  entry lists committer Jakub Kicinski. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:19014)
- **3.5 Record:** The BIG TCP commit is absent from local `HEAD`. The
  guard uses variables already present here, applies cleanly, and
  compiles independently of that commit.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID and found one
  revision, v1. The matched thread contains the submission and an
  automated application notice. It contains no review objection,
  requested revision, or stable nomination. [Patch thread](https://lore.
  kernel.org/netdev/20260916010029.50911-1-narcisav.kernel@gmail.com/T/)
- **4.2 Record:** Recipients included Jakub Kicinski, David Miller, Eric
  Dumazet, Paolo Abeni, Shuah Khan, original test author Coco Li, and
  the netdev, linux-kselftest, and linux-kernel lists. The commit
  carries no formal review or test trailer. [Original submission](https:
  //patch.msgid.link/20260916010029.50911-1-narcisav.kernel@gmail.com)
- **4.3 Record:** An automated review of the BIG TCP patch identified
  the unchecked access as a pre-existing issue. Vasile confirmed the
  finding and said she had sent a separate fix. This documents how the
  defect was found. The correspondence gives no field incident or
  affected-user count. [BIG TCP review thread](https://lore.kernel.org/n
  etdev/20260913052419.77910-1-narcisav.kernel@gmail.com/T/)
- **4.4 Record:** The BIG TCP series went through multiple revisions.
  The bounds fix was submitted separately as a single patch, consistent
  with the local dependency check. [Author’s discussion](https://lore.ke
  rnel.org/netdev/20260913052419.77910-1-narcisav.kernel@gmail.com/T/)
- **4.5 Record:** Two stable-list archive searches, by subject and by
  `correct_payload` with `under-coalescing`, returned no matches. This
  result carries no weight in the technical verdict.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `check_recv_pkts()` is the only modified function.
- **5.2 Record:** Its sole direct caller is `gro_receiver()`, with 34
  calls across test cases. Each passes the same four-slot array and a
  case-specific count. [Receiver dispatch](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1585)
- **5.3 Record:** The helper calls `recv()`, uses `recv_error()` on
  receive failure, logs lengths with `vlog()`, and uses `error()` to
  report packet-count or geometry failures. [Receiver
  implementation](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1161)
- **5.4 Record:** The Python test runner starts the GRO binary with
  `--rx`. Its `main()` dispatches to `gro_receiver()`, which opens a raw
  packet socket and invokes the checker. The affected read executes in
  the userspace test process. [Python runner](/home/sasha/linux-
  cve/tools/testing/selftests/drivers/net/gro.py:187) · [C entry
  point](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1881)
- **5.5 Record:** The sibling `check_capacity_pkts()` already bounds its
  `flow_order[num_pkt]` write while continuing to count packets. The two
  uses of `correct_payload[num_pkt]` are both covered by the candidate
  guard. [Capacity checker](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1237)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, the Makefile
  reports `7.3.6`, and `HEAD` is `1a0388846138`. The unchecked read is
  present at [gro.c line 1214](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:1214).
- **6.2 Record:** `git apply --check --verbose` succeeded with a 92-line
  offset. The exact patch compiled against this checkout without edits.
- **6.3 Record:** The local over-coalescing fix handles too few packets
  with the expected byte total. Inspection of the current loop confirms
  that a surplus packet still reaches the unchecked comparison.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** for networking validation. The affected
  executable is a userspace selftest built by the networking selftest
  library. [Build definition](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/Makefile:14)
- **7.2 Record:** The path-limited 20-commit networking-selftest history
  showed active maintenance, including checksum, return-value, and GRO
  helper fixes in November 2026.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is people and CI systems
  running GRO selftests from this tree.
- **8.2 Record:** The trigger is receipt of more non-FIN packets than
  the case expects. Existing large-packet tests send multiple segments
  and expect coalescing. The source documents timing sensitivity, and
  the runner retries eligible failures. Opening the receiver socket
  requires `CAP_NET_RAW` in the user namespace governing the network
  namespace. Trigger frequency in deployed test systems is unverified.
  [Large-packet sender](/home/sasha/linux-
  cve/tools/testing/selftests/net/lib/gro.c:566) · [Retry
  handling](/home/sasha/linux-
  cve/tools/testing/selftests/drivers/net/gro.py:362) · [Socket
  permission check](/home/sasha/linux-cve/net/packet/af_packet.c:3412)
- **8.3 Record:** **MEDIUM** severity. The verified defect is an out-of-
  bounds read in the test process during a failure it is supposed to
  diagnose. I found no evidence of a kernel crash, corruption, or
  privilege escalation.
- **8.4 Record:** The benefit is reliable, memory-safe failure reporting
  for stable-tree testing. Regression risk is very low because the new
  condition only suppresses comparisons for which the caller supplied no
  expectation.

### Phase 9 — Stable decision

- **9.1 Record:** The evidence for backporting is the longstanding
  unchecked read, its presence in this checkout, the clean application,
  and focused tests of the patched receiver. The limiting factors are
  the selftest-only scope and the absence of a full hardware run. No
  prerequisite or conflicting local fix emerged.
- **9.2 Record:** Applying the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7) gives the
  following results.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Short-circuit evaluation guards
both reads. The patched receiver passed focused checks. |
| Real bug affecting users | PASS | Surplus packets can carry the
receiver’s index beyond its four-slot array. |
| Important issue | PASS | A concrete memory-safety defect compromises a
diagnostic tool on its own failure path. |
| Small and contained | PASS | One condition in one selftest function,
+2/−1. |
| No new feature or API | PASS | Only the bounds of an existing
comparison change. |
| Applies to this tree | PASS | Exact hunk applies and the patched
executable builds. |

- **9.3 Record:** No exception category is needed. This is a direct bug
  fix.
- **9.4 Record:** The verified local defect and low regression risk
  justify backporting the candidate to v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository and `HEAD`, checked the Makefile,
located the candidate with a date- and path-limited Git search, and read
its full message and trailers. Initial sandbox commands could not start
because `/tmp` had exhausted its inodes. The read-only checks succeeded
on retry. The matching project directory had no memory index. |
| 2 | Inspected `git show --numstat`, the complete hunk, and the local
receiver, array declaration, and calls. Confirmed one file, +2/−1, and
both guarded reads. |
| 3 | Ran line-limited blame, inspected the introducing source, checked
ancestry against v5.14, v5.15-rc1, and `HEAD`, and inspected file
history, author history, the BIG TCP diff, and `MAINTAINERS`. Confirmed
the origin and independence of the fix. |
| 4 | Ran `b4 dig -c`, then `-a`, `-w`, and `-m`. The combined
revision/recipient invocation was rejected, so those checks were run
separately. Direct archive page fetches failed, but the b4 mbox and
archive search endpoint supplied the original thread, related report,
author reply, and stable-list search results. |
| 5 | Semcode was unavailable. Source searches and direct reads verified
the 34 call sites, receiver dispatch, callees, sibling checker, and raw-
socket permission check. Initial guessed runner paths were corrected by
locating the tracked Python runner. |
| 6 | Checked `git describe`, Makefile version fields, tracked source,
scoped history, and `git apply --check --verbose`. Built a temporary
patched copy with GCC; the tracked source was untouched. |
| 7 | Read the selftest build definition, networking maintainer entry,
and 20 most recent commits scoped to networking selftests. |
| 8 | Ran the patched checker under AddressSanitizer using a local Unix
datagram pair. Matching geometry exited **0**, wrong geometry exited
**1**, surplus packets exited **1** with the correct total, and over-
coalescing exited **42**. A separate check supplied one expected length
and four received packets with distinct unused-slot values. It reported
all four and the count error without logging spurious geometry
mismatches. |
| 9 | Read the checked-out stable rules and confirmed the candidate is
in upstream release-candidate history. A full NIC-backed run, real-world
incidence, and an observed crash remain unverified. |

**YES**

 tools/testing/selftests/net/lib/gro.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/lib/gro.c b/tools/testing/selftests/net/lib/gro.c
index 1bc92e7a625f3..cd596aae191f0 100644
--- a/tools/testing/selftests/net/lib/gro.c
+++ b/tools/testing/selftests/net/lib/gro.c
@@ -1211,7 +1211,8 @@ static void check_recv_pkts(int fd, int *correct_payload,
 				- sizeof(struct tcphdr) - sizeof(struct iphdr);
 		}
 		vlog("%d ", data_len);
-		if (data_len != correct_payload[num_pkt]) {
+		if (num_pkt < correct_num_pkts &&
+		    data_len != correct_payload[num_pkt]) {
 			vlog("[!=%d]", correct_payload[num_pkt]);
 			bad_packet = true;
 		}
-- 
2.53.0

