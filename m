Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875314;
	b=xZ3FWaFPzFcDyj0UUXJonE/pbne/HpBvLAgQgRYD+VROuncleGoPXZP4rvWrjWy+o02z
	 FiqX1DbVukvYdGkevP0liXUEddUvzX+3iV7PRYCvKmina6w2JBB9g6ZDRjBeJlSoJnxsz
	 vg1N/Kh2jfOhOEt10lH910d7+TYs6S3wPDrvPF7Hk8vhZV8vmigXEOg3VM+PLrRoKSymQ
	 oqa99AYC8Oto4ViRT0aqSv1ShhwToHLmhR8KXAvVCbQLByVTHnrZamHPDU9vIKbEXhSvZ
	 DvuLQvamhmhb44EA8NfZDkqgwDfyhEArVUS/9AfAOoq0avRwdEyaRuiCkhwS2AnV1jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=vdijcOuwD703tNhRlaRSZXQM8+EHq5Mea76BhrCXfiY=;
	b=L6+cVAxG8Wh2mA4fP3p6/LHKC+uExWEIWLwMwp2X9YDlqiJeB8jEUEFjj8cp1fLAvtBe
	 OUf0E1GrF4YAueNDFVVr3+ldyE6sLjQ0qSBgxyQgXyZ4M5zFbJ8RW0FGSYokLcs2i+9Yj
	 MhskN8A34S2E60SWaCNIAfZtWwaKfU40jDwvk9KnMMQ5K6lxNKOqS3igt2XUL/hnP5Xbr
	 Y8ZyCX+zyZ8H/7DW0a79urYzAvWijpyxx9Op7qmgOSbqMnBaVr+yD7JDZwTU2CsuOZveD
	 53EgWrPqU1jhdNr7v2rJOMl98VekfSPLCjCCYIRr7fRfRp+83sr8jjDZ2QCZUtMt/xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gMOeF/Vz";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B4D36074FB9;
	Mon, 21 Dec 2026 17:48:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gMOeF/Vz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E7B51F000DA;
	Mon, 21 Dec 2026 17:48:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875314;
	bh=vdijcOuwD703tNhRlaRSZXQM8+EHq5Mea76BhrCXfiY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gMOeF/VzjL4mP2r7ehO7jnUGULHAymNcnQ8zkJqBVLdHaFibH4wmPwLdYE8sBIrK9
	 r47MgKWsw8tnydZBtaC/PUXnfnpihdw3WRfpokFpaUZJCgsd2oLsnMSa0j7f8161gA
	 T/aty6RAr5uTujg0+E0xnqn5pUd6550JH17w/G3Oud5A3fM46XWuBR7/7E5PmqQlW1
	 7s5uP+1bIN9qBY6PABheGPnYfhql+Mmou8Ec0DL5Er5pLL4QnbUJgAiVp2VguW/26a
	 bsCIRsFRlqI1QnqcB0JAXv/cz8a59s9uyxpdXWuWupyTLfqIDidlGKVbiJJJv4QLEg
	 FwSGaVyIsMU0g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Pu Lehui <pulehui@huawei.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/bpf: Avoid jiffies quantization error in setget_sockopt
Date: Mon, 21 Dec 2026 12:07:47 -0500
Message-ID: <20261221171316.1184659-1152-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Pu Lehui <pulehui@huawei.com>

[ Upstream commit 153a855d0b3d3b740d7470fc248fe4ebccf06970 ]

The setget_sockopt selftest fails on kernels with HZ=250 (such as the
default on riscv64), specifically in the TCP_BPF_DELACK_MAX and
TCP_BPF_RTO_MIN sub-tests.

The test sets a socket option value in microseconds via bpf_setsockopt()
and immediately reads it back via bpf_getsockopt() to verify that it
matches. However, the kernel converts the value to jiffies internally
for storage and converts it back to microseconds upon retrieval. When
HZ=250 (4000 us per jiffy), 30000 us cannot be divided evenly:

  usecs_to_jiffies(30000) -> 8 jiffies
  jiffies_to_usecs(8)     -> 32000 us (!= 30000 us)

This mismatch triggers an assertion failure.

Change the test value from 30000 to 40000. 40000 us divides evenly
across common kernel timer frequencies (HZ=100, HZ=250, and HZ=1000),
avoiding quantization errors and making the test robust across different
architectures.

Signed-off-by: Pu Lehui <pulehui@huawei.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20260930083522.1914145-3-pulehui@huaweicloud.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Lore research is done; writing up the verdict now.

## Analysis: selftests/bpf: Avoid jiffies quantization error in
setget_sockopt (upstream 153a855d0b3d)

**Tree:** v7.3.6 (`git describe HEAD`, Makefile 7/3/6).

### Phase 1: Commit message
- **1.1** Subsystem `selftests/bpf`. The verb is "Avoid", and the commit
  fixes a test that fails when it should pass. It is test-only.
- **1.2** Tags: Author SoB Pu Lehui, maintainer SoB Alexei Starovoitov,
  Link to the v3 2/4 posting. There are no Reported-by, Tested-by,
  Reviewed-by, Fixes: or Cc: stable tags.
- **1.3** The test sets TCP_BPF_DELACK_MAX and TCP_BPF_RTO_MIN to 30000
  us, reads them back and requires an exact match. The kernel stores the
  value in jiffies. At HZ=250, `usecs_to_jiffies(30000)` gives 8 and
  `jiffies_to_usecs(8)` gives 32000, so the assertion fails. The symptom
  is a false failure of `setget_sockopt` on HZ=250 kernels.
- **1.4** This is an honest test fix and is not disguised. It changes no
  kernel code.

### Phase 2: Diff
- **2.1** One file, +2/-2, in the static `sol_tcp_tests[]` table.
- **2.2** The two table entries change from `.new/.expected = 30000` to
  `40000`.
- **2.3** Category: a logic error in the test's expectation (HZ
  quantization).
- **2.4** The fix is obviously correct. At HZ=100, 40000 us is 4
  jiffies; at HZ=250 it is 10; at HZ=300 it is 12; at HZ=1000 it is 40.
  Each converts back to exactly 40000. Every value stays inside the
  kernel bounds checked in `net/core/filter.c:5608-5621`: at least
  TCP_TIMEOUT_MIN (2 jiffies) and at most HZ/5. The value still differs
  from the default `old` (200 ms), so the `old == new` early exit is not
  hit. There is no runtime kernel risk.

### Phase 3: Git history
- **3.1** Blame shows lines 64-65 come from a1e0783e1036a,
  "selftests/bpf: Add bpf_getsockopt() for TCP_BPF_DELACK_MAX and
  TCP_BPF_RTO_MIN" (2025, v6.15 merge window). That commit is in this
  tree.
- **3.2** No Fixes: tag. The effective culprit is a1e0783e1036a, which
  is present here.
- **3.3** The patch is 2/4 of "riscv, bpf: Prepare for upcoming daily
  CI". The other three patches are a riscv JIT fix, a vmtest.sh qemu
  config change and a DENYLIST change. This patch has no dependency on
  any of them.
- **3.4** The author is the riscv BPF JIT maintainer. Alexei applied the
  patch.
- **3.5** There are no prerequisites, and `git apply --check` of the
  upstream diff succeeds on v7.3.6.

### Phase 4: Mailing list
- **4.1** I fetched the thread with `lei q` (12 messages for v3, 26
  including v2). v2 changed this patch to the current approach of
  picking a different test value; v3 only changed a vmtest.sh comment.
  The applied version is v3. The patchwork-bot confirms bpf-next commit
  153a855d0b3d.
- **4.2** The patch went to bpf@, linux-riscv@ and LKML, and Alexei
  applied it.
- **4.3** No external bug report exists; the failure was found by the
  author's riscv CI.
- **4.4** The only review replies in the thread are on 3/4 (vmtest.sh).
  No one raised concerns or a NAK about 2/4.
- **4.5** I found no stable-list discussion.

### Phase 5: Semantics
The test's `bpf_test_sockopt_int()` does set, then get, then compares
with `tmp != expected`. The kernel's `bpf_sol_tcp_getsockopt` returns
`jiffies_to_usecs(icsk_rto_min / icsk_delack_max)` (filter.c:5564-5575),
and the setter stores `usecs_to_jiffies(val)` (filter.c:5608-5621). So
the round trip is lossy unless the value is a multiple of the jiffy
length, which confirms the failure on this tree at HZ=250.

### Phase 6: Local tree
- **6.1** The test entries and the kernel getsockopt support both exist
  in 7.3.6, so the false failure reproduces here on any HZ=250 build.
- **6.2** The patch applies cleanly.
- **6.3** 153a855d0b3d is not an ancestor of HEAD (`git merge-base --is-
  ancestor` returned 1), and no other fix for this is present.

### Phase 7: Subsystem
BPF selftests are actively developed. The change affects test
infrastructure only, and test results are what stable validation (LKFT,
KernelCI, distro CI) relies on.

### Phase 8: Impact and risk
- **Who is affected:** anyone running BPF selftests on a 7.3.y kernel
  built with HZ=250. That is the Kconfig default (`kernel/Kconfig.hz:
  default HZ_250`), the riscv64 default and many distro configs. The in-
  tree `config.x86_64` uses HZ_1000 and `config.aarch64` /
  `config.s390x` use HZ_100, which is why BPF CI never caught it.
- **Failure mode:** a spurious test failure. Severity for the kernel is
  LOW, but it is a real nuisance for stable testing.
- **Risk:** essentially zero, since only the test changes.

### Phase 9: Synthesis
- **For backporting:** it fixes a deterministic false failure on the
  default HZ in this tree, it is a two-line test-only change, it applies
  cleanly, it has no dependencies, and it was applied by the maintainer.
  Selftest fixes that make tests pass on a stable tree are routinely
  taken.
- **Against backporting:** it fixes no kernel bug.
- **Stable rules checklist:**
  1. Obviously correct: PASS (arithmetic verified).
  2. Real bug: PASS (the test fails on HZ=250).
  3. Important issue: FAIL in the strict sense; the problem is test
     reliability.
  4. Small: PASS (2 lines).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** test fix with zero runtime risk.

On balance, removing a guaranteed false failure from stable test runs is
worth a zero-risk change.

### Verification
- [Phase 1] Parsed tags: SoB author and maintainer, Link only.
- [Phase 2] Computed the conversions by hand: 30000 us at HZ=250 gives 8
  jiffies and reads back as 32000; 40000 us reads back exactly at HZ
  100, 250, 300 and 1000. Checked the bounds against `TCP_TIMEOUT_MIN`,
  `TCP_DELACK_MAX` and `TCP_RTO_MIN` in include/net/tcp.h:150-163.
- [Phase 3] Blame on lines 64-65 gives a1e0783e1036a, contained in the
  v6.15-era merge and present in this tree.
- [Phase 3] `git apply --check` of the 153a855d0b3d diff on v7.3.6
  succeeded.
- [Phase 4] `lei q` found the v2 and v3 series; the patchwork-bot reply
  confirms 153a855d0b3d; there was no review objection on 2/4 and no
  stable discussion.
- [Phase 5] Read `bpf_test_sockopt_int()`: it requires an exact match.
  Read filter.c:5564-5621: the setter converts with `usecs_to_jiffies`
  and the getter with `jiffies_to_usecs`.
- [Phase 6] `git merge-base --is-ancestor 153a855d0b3d HEAD` returned 1
  (not present).
- [Phase 8] Kconfig.hz defaults to HZ_250; the selftest configs use
  HZ_1000 (x86_64) and HZ_100 (aarch64, s390x).
- UNVERIFIED: whether LKFT or KernelCI currently report this failure on
  7.3.y.

**YES**

 tools/testing/selftests/bpf/progs/setget_sockopt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/progs/setget_sockopt.c b/tools/testing/selftests/bpf/progs/setget_sockopt.c
index d96e99b67aebf..95e6a337ab714 100644
--- a/tools/testing/selftests/bpf/progs/setget_sockopt.c
+++ b/tools/testing/selftests/bpf/progs/setget_sockopt.c
@@ -61,8 +61,8 @@ static const struct sockopt_test sol_tcp_tests[] = {
 	{ .opt = TCP_NOTSENT_LOWAT, .new = 1314, .expected = 1314, },
 	{ .opt = TCP_BPF_SOCK_OPS_CB_FLAGS, .new = BPF_SOCK_OPS_ALL_CB_FLAGS,
 	  .expected = BPF_SOCK_OPS_ALL_CB_FLAGS, },
-	{ .opt = TCP_BPF_DELACK_MAX, .new = 30000, .expected = 30000, },
-	{ .opt = TCP_BPF_RTO_MIN, .new = 30000, .expected = 30000, },
+	{ .opt = TCP_BPF_DELACK_MAX, .new = 40000, .expected = 40000, },
+	{ .opt = TCP_BPF_RTO_MIN, .new = 40000, .expected = 40000, },
 	{ .opt = TCP_RTO_MAX_MS, .new = 2000, .expected = 2000, },
 	{ .opt = 0, },
 };
-- 
2.53.0

