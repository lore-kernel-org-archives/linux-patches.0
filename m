Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875271;
	b=GC9oUwGg7NNKtCgUyGXl1fWO7D3fI8+o4cJ1fpJkVq9tO+HxwnsZMAQOS1ZKjEe4i7mI
	 EneHZHeEF4gCisgzD90dJKTBu6V4yWnNlBUGoSct5sBLHQoucI8weMlPNzOm7t5xeuIZ9
	 yO+YYNI4C2veXk99wWUpNNwvoRvzmVeEPud5XQWmGnpYDw6bzP8tUOCLtCbpOfh+cPpps
	 6DnTEuK+Kr5DV7buZnSaYVUBiC3cUl4XFotXcSourx4V0tvtkxfg5wMZUiK9zAqLoFf6d
	 CMlWa+Oqa7cP7PseObdVgiCsrOz43gNGVeEdPtpMDPEdI9JMYJBUqm7cWcqH8dgTXFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Edxmm1IsWFVzxLiYecCFWmNiTtZh+oa3JFeV4d7oqrk=;
	b=ek+OoPM+uIS72oAenjnfmhgxMBS0PJNzvZbvjB7v2sHqEPxeGe2LGcgPMnLHW3AaoCm4
	 IVoqvEQMMwFj2NHKGq6eYCBuGPQqPdH8S8C+SDGifY0HZpgaHczE7gxHzdHWP5xlIf0vT
	 kqhBUj+k4/oXAdPgKJIgol3JK0BTk09qLYPBNnHtVZ20RnBjI/hA5nIPXDFo0bD0w0sfB
	 LUKGZSqef5YjP9+h/FXkF6KS3vDPRoeJBzij6f6ChceQM7NWno0JpKG8Lhx+V07U/qT85
	 Rj8JhQU/TK4KGxm7GuZfwz6LGncd0cp63IIQnMw/nRrXuV4IqiBh2S7EA3zG5jrCnKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhhm6qow;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFB560D31F5;
	Mon, 21 Dec 2026 17:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nhhm6qow
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E6F01F008B4;
	Mon, 21 Dec 2026 17:47:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875271;
	bh=Edxmm1IsWFVzxLiYecCFWmNiTtZh+oa3JFeV4d7oqrk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nhhm6qowM2HZo0mbkhRgL3ssTiwdOhkbiohWD72qr/aURJmR7YV/sjosimwVG9cFj
	 2kL2GFph1rVYAmyL8RosjVD/3ZhgWlkk1TQHZ0tccMqbGZXjqZok9dmiN8FEm4h/Ii
	 RJ/k4XoIiHZ49l4GG4pbLsVdADn5DeQQW7seYuX7rHb2sPh2h9LPHpy3o0pmMj5v7K
	 8IE454QldBj/BYY78PB1nx63j51FnvRBhQ5I3AfbLcGDiMrRvZJxlurg1FZmR30h+m
	 tqY2AAt+yfP7jWoMlYqF+CyAZqgpEfBS6PgDoEEbpJQ7YLAsM2+AZ5RPMEDo0vGCII
	 Sb6rzqMCu4RXw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jiayuan Chen <jiayuan.chen@linux.dev>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	shuah@kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] selftests/bpf: Test narrow read of bpf_tcp_sock u64 fields
Date: Mon, 21 Dec 2026 12:07:25 -0500
Message-ID: <20261221171316.1184659-1130-sashal@kernel.org>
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

From: Jiayuan Chen <jiayuan.chen@linux.dev>

[ Upstream commit 5256161e3573e0e35ac5e12f8ca904cf51e77f5b ]

Add a test that reads the two u64 fields bytes_received and bytes_acked
at offset + 4 with a u32 load, to make sure such a narrower access is
rejected with "invalid tcp_sock access".

Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261017143819.209510-2-jiayuan.chen@linux.dev
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES. This commit only adds a test, and it goes with a fix
that is already in this tree. In v7.3.6 the test applies cleanly, should
pass, and changes nothing outside the selftests.

## Phase 1: Commit message forensics
- **1.1** Subsystem `selftests/bpf`; verb "Test"; adds verifier tests
  that a u32 load at offset +4 into the u64 fields `bytes_received` and
  `bytes_acked` of `bpf_tcp_sock` is rejected.
  Record: [selftests/bpf] [test] [regression test for narrow-load
  rejection on bpf_tcp_sock u64 fields]
- **1.2** Tags: SoB Jiayuan Chen (author), SoB Alexei Starovoitov (BPF
  maintainer, applied it), Link to patch.msgid.link `...209510-2-...`,
  which is patch 2/2. There is no Fixes:, Reported-by: or Cc: stable on
  this patch. Its companion, 1/2 (upstream `af873495cbcb0`), has `Fixes:
  655a51e536c0` and three Reported-by tags from HUST.
- **1.3** The body says the test makes sure the narrow access is
  rejected with "invalid tcp_sock access". It describes no bug of its
  own; it covers the bug fixed in 1/2. That bug: the verifier accepted
  the 4-byte read, `bpf_tcp_sock_convert_ctx_access()` emitted no
  instruction, and the fixup pass hit `verifier_bug()` ("error during
  ctx access conversion (0)").
- **1.4** Not a hidden fix. It is a regression test.

## Phase 2: Diff analysis
- **2.1** One file, `tools/testing/selftests/bpf/progs/verifier_sock.c`,
  +48/−0. It adds two `__naked` programs,
  `skb_sk_tp_bytes_received_narrow` and `skb_sk_tp_bytes_acked_narrow`,
  right after `skb_sk_beyond_last_field_2`. Scope: test only.
- **2.2** Each program gets `skb->sk`, calls `bpf_tcp_sock`, and does
  `*(u32*)(r0 + offsetof(field)+4)`. Both expect `__failure
  __msg("invalid tcp_sock access")` and `__failure_unpriv`.
- **2.3** Category: test coverage, not a code fix.
- **2.4** It follows the existing `skb_sk_beyond_last_field_2` pattern
  exactly and has zero kernel runtime risk.

## Phase 3: Git history
- **3.1** `git log -L` on `bpf_tcp_sock_is_valid_access()` in this tree:
  the switch came from `655a51e536c09` ("bpf: Add struct bpf_tcp_sock
  and BPF_FUNC_tcp_sock", v5.1-era). It was then changed by
  `e6171dcef8a8f`, the 7.3.y backport of `af873495cbcb0` (`[ Upstream
  commit af873495cbcb0... ]`).
- **3.2** No Fixes: on this commit. The companion's Fixes: target
  `655a51e536c0` is in this tree, and so is the companion fix itself.
- **3.3** Upstream in linus-next the commits are `af873495cbcb0` (fix)
  followed by `5256161e3573e` (this test), a two-patch series. The fix
  is in the tree and the test is not (`merge-base --is-ancestor` fails).
- **3.4** The author has other recent BPF fixes. The maintainer, Alexei,
  applied the series.
- **3.5** The test needs only things already here: `__failure_unpriv`,
  `__msg`, `__imm_const` (bpf_misc.h lines 135–146), the `bpf_tcp_sock`
  uapi fields, and the verifier message format at
  `kernel/bpf/verifier.c` ("%s invalid %s access off=%d size=%d"). `git
  apply --check` succeeds.

## Phase 4: Mailing list
- **4.1** `b4 dig`: posted as "[PATCH bpf v2 2/2]". Revisions: v1 was
  the fix alone (2026-10-16); v2 (2026-10-17) added this test as 2/2 and
  is the version that was applied.
- **4.2** The thread mbox has three messages: patch 1/2, patch 2/2 and
  the patchwork-bot "applied" notice. There were no objections, NAKs or
  stable discussion.
- **4.3** The bug report (Closes: in the companion) is the HUST report
  of the `verifier_bug` WARN.
- **4.4** This is half of a two-patch series. The fix half is already in
  this tree, so the test completes the pair.
- **4.5** I found no stable-list discussion. I did not do a broader
  search.

## Phase 5: Semantic analysis
- **5.1–5.4** No kernel functions change. The test exercises
  `bpf_tcp_sock_is_valid_access()` through
  `check_mem_access()`/`check_sock_access()` in the verifier. In this
  tree, `off = offsetof(bytes_received)+4` with size 4 passes the `off %
  size` check, falls inside `bpf_ctx_range(...bytes_received)`, and
  fails `size == sizeof(__u64)`. That produces "invalid tcp_sock access
  off=.. size=4", so the test should pass here. I did not run it.
- **5.5** The test mirrors the neighbouring `skb_sk_beyond_last_field_*`
  tests.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6. The fixed code (`bpf_ctx_range` cases) is
  present at `net/core/filter.c:7643-7644`.
- **6.2** Clean apply (verified).
- **6.3** The companion fix `e6171dcef8a8f` is already here. Without
  this test, the 7.3.y selftests have no regression coverage for that
  backported fix.

## Phase 7: Subsystem
- **7.1** BPF verifier selftests. They don't run in the kernel, but they
  are the regression coverage for an important subsystem.
- **7.2** Very active subsystem.

## Phase 8: Impact and risk
- **8.1–8.3** No effect on users at runtime. The benefit is that people
  who run BPF selftests on 7.3.y (CI, distros, KernelCI) get coverage
  for a fix that was backported.
- **8.4** Benefit: modest, as regression coverage. Risk: essentially
  none, since this is test-only, 48 lines and applies cleanly.

## Phase 9: Synthesis
- **For:** It is the companion test for a verifier fix already
  backported to this tree, so it validates that backport. It applies
  cleanly, needs no extra prerequisites, and carries no runtime risk.
  Stable regularly takes selftests that go with backported fixes.
- **Against:** It doesn't fix a bug itself.
- **Unresolved:** I did not run the test in this tree. That it passes is
  inferred from reading `bpf_tcp_sock_is_valid_access()` and the
  verifier message format.

Stable rules checklist:
1. Obviously correct and tested: **PASS** (follows the existing test
   pattern; applied by the maintainer).
2. Real bug: **PASS**, indirectly: it covers a real verifier_bug WARN
   that has been fixed in this tree.
3. Important issue: **PASS**, by association: the companion fixes a
   verifier WARN reachable when loading a BPF program.
4. Small and contained: **PASS** (+48 lines, one test file).
5. No new features or APIs: **PASS**.
6. Applies to this tree: **PASS** (`git apply --check` is clean).

Step 9.3: this falls under the usual practice of taking the selftest
together with a backported fix, not under one of the listed exception
categories.

## Verification
- [Phase 1] Read the commit and its companion `af873495cbcb0` in linus-
  next: confirmed 2/2 of a series, the companion's Fixes: `655a51e536c0`
  and its Reported-by tags.
- [Phase 3] `git describe HEAD` gives v7.3.6.
- [Phase 3] `git log -L` on `net/core/filter.c`: `e6171dcef8a8f` is the
  7.3.y backport of `af873495cbcb0`, and the code now uses
  `bpf_ctx_range`.
- [Phase 3] `git merge-base --is-ancestor 5256161e3573e HEAD`: the test
  is not in this tree.
- [Phase 3/6] `git apply --check` of the format-patch: applies cleanly.
- [Phase 3] grep of `bpf_misc.h`: `__failure_unpriv` and `__msg` are
  present.
- [Phase 3] grep of `include/uapi/linux/bpf.h`: both u64 fields are
  present.
- [Phase 4] `b4 dig -c`: found "[PATCH bpf v2 2/2]".
- [Phase 4] `b4 dig -a`: v1 had the fix only; v2 added this test.
- [Phase 4] Thread mbox: only the patches and the patchwork-bot
  "applied" notice. No objections.
- [Phase 5] Read `bpf_tcp_sock_is_valid_access()`
  (`net/core/filter.c:7632-7649`) and the verifier error format: the
  narrow load is rejected with the expected message.
- UNVERIFIED: I did not run the BPF selftest in this tree.

**YES**

 .../selftests/bpf/progs/verifier_sock.c       | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_sock.c b/tools/testing/selftests/bpf/progs/verifier_sock.c
index bf9f6fb6582ca..d96463f57e414 100644
--- a/tools/testing/selftests/bpf/progs/verifier_sock.c
+++ b/tools/testing/selftests/bpf/progs/verifier_sock.c
@@ -611,6 +611,54 @@ l1_%=:	r0 = *(u64*)(r0 + %[bpf_tcp_sock_bytes_acked__end]);\
 	: __clobber_all);
 }
 
+SEC("cgroup/skb")
+__description("bpf_tcp_sock(skb->sk): narrow load of tp->bytes_received")
+__failure __msg("invalid tcp_sock access")
+__failure_unpriv
+__naked void skb_sk_tp_bytes_received_narrow(void)
+{
+	asm volatile ("					\
+	r1 = *(u64*)(r1 + %[__sk_buff_sk]);		\
+	if r1 != 0 goto l0_%=;				\
+	r0 = 0;						\
+	exit;						\
+l0_%=:	call %[bpf_tcp_sock];				\
+	if r0 != 0 goto l1_%=;				\
+	exit;						\
+l1_%=:	r0 = *(u32*)(r0 + %[off]);			\
+	r0 = 0;						\
+	exit;						\
+"	:
+	: __imm(bpf_tcp_sock),
+	  __imm_const(__sk_buff_sk, offsetof(struct __sk_buff, sk)),
+	  __imm_const(off, offsetof(struct bpf_tcp_sock, bytes_received) + 4)
+	: __clobber_all);
+}
+
+SEC("cgroup/skb")
+__description("bpf_tcp_sock(skb->sk): narrow load of tp->bytes_acked")
+__failure __msg("invalid tcp_sock access")
+__failure_unpriv
+__naked void skb_sk_tp_bytes_acked_narrow(void)
+{
+	asm volatile ("					\
+	r1 = *(u64*)(r1 + %[__sk_buff_sk]);		\
+	if r1 != 0 goto l0_%=;				\
+	r0 = 0;						\
+	exit;						\
+l0_%=:	call %[bpf_tcp_sock];				\
+	if r0 != 0 goto l1_%=;				\
+	exit;						\
+l1_%=:	r0 = *(u32*)(r0 + %[off]);			\
+	r0 = 0;						\
+	exit;						\
+"	:
+	: __imm(bpf_tcp_sock),
+	  __imm_const(__sk_buff_sk, offsetof(struct __sk_buff, sk)),
+	  __imm_const(off, offsetof(struct bpf_tcp_sock, bytes_acked) + 4)
+	: __clobber_all);
+}
+
 SEC("cgroup/skb")
 __description("bpf_tcp_sock(bpf_sk_fullsock(skb->sk)): tp->snd_cwnd")
 __success __success_unpriv __retval(0)
-- 
2.53.0

