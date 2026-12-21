Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874222;
	b=DEIhW+aZOxqaS/+kerEJxJ/tCrA/+9ZsuCskLuic4tfy0XHPKnvNoMxlvqWC9A6Ipqr8
	 TQ73J4064fDoieK39Am2smjEY3ioq7yTD287ZgW98W3ZBureVkN4AL+gT81GrSsxPEdsO
	 Z40fRHRY49W+SOXRJCa4PD5nURWtIB9pUIGCqgozoCW8HWgTaVT0xg9tFBXc+pFSAMsAX
	 XnqgTvPBinnoco3J9kzbulxZTNhFb5VJUMbonU5RLQLfyYGUja1cnFrn9HJnkmArDjEdg
	 y3MkJ5QSaYHDNUdK01NOXtr5ff7Rx1uWNyc7VimQnPD8dublsGfj5JNDiSoAJToLQJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874222;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=p8Khh314yadZjiAkbaIikX3E2NYR90tvXvBPjHZS3zI=;
	b=qr9mxJAXP/vdFS9aFyXPvoQyjnB+XVsEqceOtZes5WwRNsT3fILIkSFX96MXayp/0yOt
	 cMvV9Kj6NU4mqiEKGAeNTyMpxb3tADw32hon9QkNOlBVlvr3R67/KCq3KsLySg4lY3Ngq
	 0/bVVhbQ39/iF767G10gVzNbpA4UuW+02bWKkOmp5SI+Ik3v3HGqZWvr08jdAfnhaQI4V
	 cZ2mNs8WgAAK4D9AgU3vXUdQIpSSRTfd+USYfZxslN6/rw7aD+7qFA7sYbMgEmQH8//+e
	 w6t+RdYX1AOrnhV4U36zbwLiVaEGx7C52QA0DgoYnTlHZDyLN9UF4H4cdJVCZk1Lehg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqppw5n0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46E24607960B;
	Mon, 21 Dec 2026 17:30:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lqppw5n0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53E41F000DA;
	Mon, 21 Dec 2026 17:30:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874222;
	bh=p8Khh314yadZjiAkbaIikX3E2NYR90tvXvBPjHZS3zI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lqppw5n0+rvav62H/aoEkD1HltojtfmWQIpwscKpHKgHuQY0goF4q5vuN0kjBaOGM
	 99876wLMDXHYxslazFMwUXJNEEofcnm3RuNVv7FoRsImNfdva/meGjbHhLZwAgmuZt
	 /lKdJJPwYxpCwMY5ScYJuAjRs1jRb62MAKIwHsRS7cIudGBUzTA27M/S2T1Kfy2WpJ
	 hfDy05yDNRzHbUitrHPSd9KGJ/j//gm2jN0q0iXs0+kmxDPNExjCuX3ngl+iAyqwFx
	 vmy+3uB4Yz6aTsNPlbOQGsZW0UIkMHYQOE45s25GnyZrFK6zz8hkIWaoaQe8bcV4tr
	 nPF+kys0AIJRQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nicholas Dudar <main.kalliope@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Helge Deller <deller@gmx.de>,
	Sasha Levin <sashal@kernel.org>,
	ast@kernel.org,
	andrii@kernel.org,
	James.Bottomley@HansenPartnership.com,
	bpf@vger.kernel.org,
	linux-parisc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] bpf, parisc: Add support for BPF_SDIV and BPF_SMOD in the parisc64 JIT
Date: Mon, 21 Dec 2026 11:57:42 -0500
Message-ID: <20261221171316.1184659-547-sashal@kernel.org>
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

From: Nicholas Dudar <main.kalliope@gmail.com>

[ Upstream commit 32a7b17bc8e7a198dc5cfb4601e1eef819e8e316 ]

emit_call_libgcc_ll() zero-extends the ALU32 operands and calls the
unsigned hppa_div64()/hppa_div64_rem() helpers regardless of the BPF
instruction's signedness, so the parisc64 JIT does not implement
signed BPF_SDIV and BPF_SMOD (off == 1). Signed ALU32 and ALU64
div/mod get an unsigned quotient and remainder rather than the
verifier's and the interpreter's signed result for negative operands.

Add hppa_sdiv64()/hppa_sdiv64_rem() wrapping div64_s64(), thread
is_signed = (insn->off == 1) through the div/mod emit sites, and on the
signed path sign-extend the ALU32 operands (and the immediate divisor)
instead of zero-extending them before calling the signed helpers.
bpf_do_misc_fixups() rewrites the zero-divisor and INT_MIN/-1 cases out
of the instruction stream before the JIT runs.

Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
Signed-off-by: Daniel Borkmann <daniel@iogearbox.net>
Tested-by: Helge Deller <deller@gmx.de>
Acked-by: Helge Deller <deller@gmx.de>
Link: https://lore.kernel.org/bpf/20260915022905.1535566-2-main.kalliope@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `32a7b17bc8e7` to the checked-out `v7.3.6` tree.** Its 64-bit
PA-RISC JIT silently miscompiles signed BPF arithmetic. For example, the
local kernel test expects `-7 % 2` to return `-1`, but the JIT’s
unsigned helper produces `1`. The patch applies cleanly, and the author
reported that the signed arithmetic tests failed before the change and
passed afterward under QEMU. [Local test cases](/home/sasha/linux-
cve/lib/test_bpf.c:6305) · [Upstream test
report](https://lkml.iu.edu/2609.1/17574.html)

## Phase 1 — Commit message

- **1.1 Record:** Subsystem `bpf, parisc`. Action `Add support`. The
  stated intent is to implement signed division and remainder correctly
  in the 64-bit PA-RISC JIT.
- **1.2 Record:** `Signed-off-by` Nicholas Dudar
  `<main.kalliope@gmail.com>` and Daniel Borkmann
  `<daniel@iogearbox.net>`. `Tested-by` and `Acked-by` Helge Deller
  `<deller@gmx.de>`. One `Link` trailer points to the submission. The
  commit has no `Fixes`, `Reported-by`, `Reviewed-by`, or stable `Cc`
  trailer. [Commit’s Link trailer](https://lore.kernel.org/bpf/202609150
  22905.1535566-2-main.kalliope@gmail.com)
- **1.3 Record:** The author describes a wrong numerical result for
  negative operands. The JIT ignores the signedness field when choosing
  helpers and zero-extends ALU32 operands. The body gives no affected
  release, crash trace, or separate user report.
- **1.4 Record:** This is a correctness fix despite the subject’s
  wording. The local verifier already accepts `off == 1` for division
  and remainder, and the interpreter implements that encoding at both
  widths. The existing JIT accepts the instruction and emits the wrong
  operation. [Encoding validation](/home/sasha/linux-
  cve/kernel/bpf/verifier.c:19322) · [Interpreter](/home/sasha/linux-
  cve/kernel/bpf/core.c:2005)

## Phase 2 — Diff analysis

- **2.1 Record:** `arch/parisc/net/bpf_jit.h` changes by +2/−0,
  `bpf_jit_comp64.c` by +26/−9, and `bpf_jit_core.c` by +14/−0. Total
  **+42/−9**, confined to one architecture’s JIT.
- **2.2 Record:** The header declares two signed helpers.
  `emit_call_libgcc_ll()` gains a signedness argument and uses it to
  choose sign extension or zero extension for ALU32 inputs.
  `bpf_jit_emit_insn()` passes `false` for multiplication, reads `off ==
  1` for division and remainder, extends immediate divisors
  appropriately, and selects the matching helper for register and
  immediate forms. The core hunk defines `hppa_sdiv64()` and
  `hppa_sdiv64_rem()`.
- **2.3 Record:** The bug is instruction-selection logic on the normal
  execution path. The signed quotient uses `div64_s64()`. The remainder
  is `dividend − quotient × divisor`, which gives the truncated-division
  remainder required by the BPF instruction set. [BPF arithmetic
  specification](/home/sasha/linux-
  cve/Documentation/bpf/standardization/instruction-set.rst:396)
- **2.4 Record:** The fix preserves ALU32 result handling, unsigned
  helper selection, and the multiplication path. I verified the
  exceptional inputs separately. The verifier rejects an immediate zero
  divisor. Its fixups handle register zero and signed `-1` before
  execution reaches the division helper, covering signed-minimum
  overflow. [Immediate validation](/home/sasha/linux-
  cve/kernel/bpf/verifier.c:16333) · [Division
  fixups](/home/sasha/linux-cve/kernel/bpf/fixups.c:1656)

## Phase 3 — Git history

- **3.1 Record:** Blame traces the unconditional unsigned calls and
  ALU32 zero extension to `c95e269773b3`, the original 64-bit PA-RISC
  JIT. The shared unsigned helpers came from `22de5d626231`. Generic
  signed BPF division and remainder came from `ec0e2da95f72`. All three
  first coexist in the v6.6 development cycle and are ancestors of local
  `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. Independent
  history checks found `7dd34d7b7dcf`, which supplied signed-overflow
  fixups, and `44fdd581d273`, which added verifier range tracking. Both
  are in this checkout. The architecture emitter still calls the
  unsigned helpers.
- **3.3 Record:** The affected files’ intervening history includes an
  unaligned-access fix and common JIT plumbing changes. Patch 1 of the
  submitted two-patch series is independently usable on parisc64. Patch
  2, `dbda00ac6f0a`, uses patch 1’s helpers in the parisc32 backend.
- **3.4 Record:** The author-filtered local PA-RISC history returned no
  earlier Nicholas Dudar commits. Upstream history returned both patches
  in this series. `MAINTAINERS` identifies tester Helge Deller as a PA-
  RISC maintainer and signatory Daniel Borkmann as a BPF maintainer.
  [PA-RISC maintainers](/home/sasha/linux-cve/MAINTAINERS:20730) · [BPF
  maintainers](/home/sasha/linux-cve/MAINTAINERS:4918)
- **3.5 Record:** The local tree supplies `emit_hppa64_sext32()`,
  `div64_s64()`, and the verifier fixups. The candidate supplies its own
  new helper definitions. No prerequisite backport was identified.

## Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the July v1 submission by patch ID.
  The September v2 submission and the committed diff have the same patch
  ID as v1. Review raised two questions about patch 1: whether parisc32
  was covered and whether the original JIT deserved a `Fixes` tag. Dudar
  identified patch 2 as the parisc32 change and explained the `bpf-next`
  submission choice. I found no unresolved objection to the parisc64
  code in the retrieved threads. [July review
  exchange](https://lkml.iu.edu/2607.2/04473.html) · [September submissi
  on](https://lkml.iu.edu/hypermail/linux/kernel/2609.1/17575.html)
- **4.2 Record:** `b4 dig -w` and the saved submission headers confirm
  that BPF maintainers, PA-RISC maintainers Helge Deller and James
  Bottomley, and the `bpf`, `linux-parisc`, and `linux-kernel` lists
  received the patch. Deller supplied the testing and acknowledgment.
- **4.3 Record:** The author reported signed `test_bpf` cases failing
  before v1 and passing afterward under QEMU. The v2 cover letter also
  reports Deller testing the series on physical machines and QEMU. The
  author rebuilt both JITs and `test_bpf.o` with `W=1` for v2 and
  explicitly claimed no fresh runtime run for the rebase. The number of
  affected installations is unknown. [Author’s test
  report](https://lkml.iu.edu/2609.1/17574.html)
- **4.4 Record:** The cover letter and both diffs confirm the dependency
  direction. Patch 1 fixes the 64-bit backend and provides shared
  helpers. Patch 2 consumes them. [Series
  description](https://lkml.iu.edu/2609.1/17574.html)
- **4.5 Record:** Dudar explicitly asked the BPF maintainers to consider
  both patches for stable after mainline inclusion. This was an **author
  request**. Direct stable-list archive queries failed, so I could not
  verify a separate stable-maintainer response. [Author’s stable
  request](https://lkml.iu.edu/2609.1/20253.html)

## Phase 5 — Code semantics and reachability

- **5.1 Record:** Two functions change, `bpf_jit_emit_insn()` and
  `emit_call_libgcc_ll()`. Two arithmetic helpers are added,
  `hppa_sdiv64()` and `hppa_sdiv64_rem()`.
- **5.2 Record:** During compilation, PA-RISC `build_body()` calls
  `bpf_jit_emit_insn()` for each instruction. Its multiplication,
  division, and remainder cases call the helper-call emitter. During
  program execution, the generated machine code calls the selected
  arithmetic helper. [JIT compiler loop](/home/sasha/linux-
  cve/arch/parisc/net/bpf_jit_core.c:16) · [Emitter call
  sites](/home/sasha/linux-cve/arch/parisc/net/bpf_jit_comp64.c:654)
- **5.3 Record:** The emitter uses the existing register-extension and
  function-call machinery. The signed helpers perform arithmetic through
  `div64_s64()`. I compiled the candidate’s helper bodies with the local
  64-bit math implementation and UBSan on the host. Both quotient and
  remainder matched an independent integer calculation for **224 operand
  pairs**, including 32- and 64-bit boundaries. This test covers helper
  arithmetic only.
- **5.4 Record:** I traced `BPF_PROG_LOAD` through `bpf_prog_load()`,
  `bpf_check()`, runtime selection, `bpf_int_jit_compile()`, and
  `build_body()`. The JIT installs its generated code as
  `prog->bpf_func`. A socket filter is one userspace-loadable program
  type that can execute through this path. [Program
  load](/home/sasha/linux-cve/kernel/bpf/syscall.c:3156) · [Runtime
  selection](/home/sasha/linux-cve/kernel/bpf/core.c:2671) · [Socket-
  filter execution](/home/sasha/linux-cve/net/core/filter.c:168)
- **5.5 Record:** The local parisc32 backend also selects unsigned
  operations. Its separate follow-up corroborates the pattern. The local
  interpreter provides an independent reference for the required result
  at both widths. [32-bit backend](/home/sasha/linux-
  cve/arch/parisc/net/bpf_jit_comp32.c:607) ·
  [Interpreter](/home/sasha/linux-cve/kernel/bpf/core.c:2005)

## Phase 6 — Local-tree applicability

- **6.1 Record:** `git describe HEAD` returned **`v7.3.6`**, commit
  `1a0388846138`. The Makefile agrees. The exact unconditional unsigned
  calls are present locally. [Local division and remainder
  cases](/home/sasha/linux-cve/arch/parisc/net/bpf_jit_comp64.c:663)
- **6.2 Record:** All three affected files are byte-identical between
  local `HEAD` and the candidate’s parent. `git apply --check --index
  --verbose` exited successfully for all three. **Clean application, no
  adjustments.**
- **6.3 Record:** Path-limited history and direct inspection found no
  equivalent architecture fix. The generic verifier and interpreter
  changes leave these PA-RISC helper selections intact.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** under the requested classification. The
  behavioral change is specific to the 64-bit PA-RISC eBPF JIT.
  [Architecture build selection](/home/sasha/linux-
  cve/arch/parisc/net/Makefile:3)
- **7.2 Record:** `git log -20 HEAD -- arch/parisc/net` returned nine
  commits spanning 2023–2026. The directory receives maintenance, but
  blame still attributes these arithmetic call sites to the original
  backend.

## Phase 8 — Impact and risk

- **8.1 Record:** Affected users run a 64-bit PA-RISC kernel with
  `CONFIG_BPF_JIT` enabled and execute a JIT-compiled program using
  signed division or remainder.
- **8.2 Record:** The trigger is deterministic and operand-dependent.
  The local tests cover negative dividends with both immediate and
  register divisors. Unprivileged socket-filter loading is possible
  where local BPF policy permits it. Deployment frequency is unverified.
  [Load-policy checks](/home/sasha/linux-cve/kernel/bpf/syscall.c:2983)
  · [Arithmetic tests](/home/sasha/linux-cve/lib/test_bpf.c:6305)
- **8.3 Record:** **HIGH correctness impact** for affected programs.
  Valid bytecode silently produces a result inconsistent with both the
  interpreter and the verifier’s arithmetic model. The demonstrated
  failure is a wrong result. A crash, privilege escalation, or other
  security outcome remains unverified.
- **8.4 Record:** **High benefit for affected programs, low regression
  risk.** The change corrects an observable numerical error, passes the
  reported architecture tests, and applies against identical source. Its
  principal risk is architecture-specific code generation. I did not run
  a PA-RISC kernel locally.

## Phase 9 — Stable decision

- **9.1 Record:** Evidence for inclusion is the local miscompile,
  existing regression tests with explicit expected results, upstream
  before-and-after testing, the PA-RISC maintainer’s acknowledgment, and
  exact applicability. The limiting factors are the architecture-
  specific population and lack of a fresh local PA-RISC runtime test.
  The 32-bit follow-up is a downstream dependency and poses no obstacle
  to this commit.
- **9.2 Record:** The six requested criteria against the [local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:8) are:

  | Criterion | Result | Evidence |
  |---|---|---|
  | Correct and tested | PASS | Matches the instruction semantics,
  reported QEMU tests, maintainer testing, and host helper checks |
  | Real user-visible bug | PASS | Existing signed instructions can
  return the wrong quotient or remainder |
  | Important issue | PASS | Silent JIT miscompilation contradicts the
  verifier and interpreter |
  | Small and contained | PASS | +42/−9 across three PA-RISC JIT files |
  | No new user feature or API | PASS | Implements arithmetic already
  accepted by this tree |
  | Applies to this checkout | PASS | Identical source preimages and
  successful indexed apply check |

- **9.3 Record:** No exception category is needed. This qualifies as an
  ordinary correctness fix.
- **9.4 Record:** The wrong arithmetic is demonstrated, the prerequisite
  code is present, and the published fix can be taken directly.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the upstream commit by path-limited subject search and
read its full message and trailers. Compared the claimed semantics with
local instruction validation, interpreter code, and the ISA
specification. |
| 2 | Read every diff hunk, counted changes with `--numstat`, and
checked the extension macros, math helpers, verifier exception handling,
and ALU32 result handling. `git diff --check` passed. |
| 3 | Blamed the modified regions in all three files. Inspected
introduction and related commits, ran path-limited file, function, and
author history searches, and checked ancestry against `v6.5`,
`v6.6-rc1`, and `HEAD`. Compared contributor roles with `MAINTAINERS`. |
| 4 | Ran `b4 dig` and its `-a`, `-w`, and `-m` modes, retrieved the v1
thread, read the v2 mailbox and archived messages, and compared both
submitted patch IDs with the commit. Initial lore lookups returned HTTP
503. The retry and saved threads established the review and tests.
Direct stable-list access returned HTTP 403, including on retry. |
| 5 | Semcode was unavailable. Traced callers and callees directly,
inspected the sibling backend and constant-blinding preservation of
`off`, and ran the 224-pair UBSan host arithmetic check successfully. |
| 6 | Checked `git describe`, `HEAD`, and Makefile version fields.
Compared the candidate parent’s affected files with `HEAD`, searched for
equivalent local fixes, and verified clean application without modifying
the checkout. |
| 7 | Read the PA-RISC JIT Makefile and Kconfig and checked the last 20
path-limited history entries for subsystem activity. |
| 8 | Read program-load capability checks, runtime selection, socket-
filter dispatch, and the local `test_bpf` expectations. The host is
x86-64 and no PA-RISC compiler or emulator was found on `PATH`. Local
PA-RISC runtime behavior, deployment counts, and security consequences
were not independently measured. |
| 9 | Read the local stable rules, confirmed upstream ancestry, and
assessed the six criteria using the verified numerical failure, test
evidence, scope, and apply check. |

**YES**

 arch/parisc/net/bpf_jit.h        |  2 ++
 arch/parisc/net/bpf_jit_comp64.c | 35 ++++++++++++++++++++++++--------
 arch/parisc/net/bpf_jit_core.c   | 14 +++++++++++++
 3 files changed, 42 insertions(+), 9 deletions(-)

diff --git a/arch/parisc/net/bpf_jit.h b/arch/parisc/net/bpf_jit.h
index 8b8896959f044..074115c93c909 100644
--- a/arch/parisc/net/bpf_jit.h
+++ b/arch/parisc/net/bpf_jit.h
@@ -467,6 +467,8 @@ static inline u32 hppa_t21_insn(u8 opcode, u8 r2, u8 r1, u8 ext8, u8 t)
 
 u64 hppa_div64(u64 div, u64 divisor);
 u64 hppa_div64_rem(u64 div, u64 divisor);
+u64 hppa_sdiv64(u64 div, u64 divisor);
+u64 hppa_sdiv64_rem(u64 div, u64 divisor);
 
 /* Helper functions that emit HPPA instructions when possible. */
 
diff --git a/arch/parisc/net/bpf_jit_comp64.c b/arch/parisc/net/bpf_jit_comp64.c
index 54b0d5e25e024..c326fa737ec8c 100644
--- a/arch/parisc/net/bpf_jit_comp64.c
+++ b/arch/parisc/net/bpf_jit_comp64.c
@@ -502,14 +502,19 @@ static void emit_call(u64 addr, bool fixed, struct hppa_jit_context *ctx)
 	emit_hppa_copy(HPPA_REG_RET0, regmap[BPF_REG_0], ctx);
 }
 
-static void emit_call_libgcc_ll(void *func, const s8 arg0,
-		const s8 arg1, u8 opcode, struct hppa_jit_context *ctx)
+static void emit_call_libgcc_ll(void *func, const s8 arg0, const s8 arg1,
+		u8 opcode, bool is_signed, struct hppa_jit_context *ctx)
 {
 	u64 func_addr;
 
 	if (BPF_CLASS(opcode) == BPF_ALU) {
-		emit_hppa64_zext32(arg0, HPPA_REG_ARG0, ctx);
-		emit_hppa64_zext32(arg1, HPPA_REG_ARG1, ctx);
+		if (is_signed) {
+			emit_hppa64_sext32(arg0, HPPA_REG_ARG0, ctx);
+			emit_hppa64_sext32(arg1, HPPA_REG_ARG1, ctx);
+		} else {
+			emit_hppa64_zext32(arg0, HPPA_REG_ARG0, ctx);
+			emit_hppa64_zext32(arg1, HPPA_REG_ARG1, ctx);
+		}
 	} else {
 		emit_hppa_copy(arg0, HPPA_REG_ARG0, ctx);
 		emit_hppa_copy(arg1, HPPA_REG_ARG1, ctx);
@@ -600,6 +605,8 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 	u8 rd = -1, rs = -1, code = insn->code;
 	s16 off = insn->off;
 	s32 imm = insn->imm;
+	bool is_signed;
+	void *func;
 
 	init_regs(&rd, &rs, insn, ctx);
 
@@ -656,29 +663,39 @@ int bpf_jit_emit_insn(const struct bpf_insn *insn, struct hppa_jit_context *ctx,
 		fallthrough;
 	case BPF_ALU | BPF_MUL | BPF_X:
 	case BPF_ALU64 | BPF_MUL | BPF_X:
-		emit_call_libgcc_ll(__muldi3, rd, rs, code, ctx);
+		emit_call_libgcc_ll(__muldi3, rd, rs, code, false, ctx);
 		if (!is64 && !aux->verifier_zext)
 			emit_zext_32(rd, ctx);
 		break;
 	case BPF_ALU | BPF_DIV | BPF_K:
 	case BPF_ALU64 | BPF_DIV | BPF_K:
-		emit_imm(HPPA_REG_T1, is64 ? (s64)(s32)imm : (u32)imm, HPPA_REG_T2, ctx);
+		is_signed = (off == 1);
+		emit_imm(HPPA_REG_T1,
+			 is64 || is_signed ? (s64)(s32)imm : (u32)imm,
+			 HPPA_REG_T2, ctx);
 		rs = HPPA_REG_T1;
 		fallthrough;
 	case BPF_ALU | BPF_DIV | BPF_X:
 	case BPF_ALU64 | BPF_DIV | BPF_X:
-		emit_call_libgcc_ll(&hppa_div64, rd, rs, code, ctx);
+		is_signed = (off == 1);
+		func = is_signed ? &hppa_sdiv64 : &hppa_div64;
+		emit_call_libgcc_ll(func, rd, rs, code, is_signed, ctx);
 		if (!is64 && !aux->verifier_zext)
 			emit_zext_32(rd, ctx);
 		break;
 	case BPF_ALU | BPF_MOD | BPF_K:
 	case BPF_ALU64 | BPF_MOD | BPF_K:
-		emit_imm(HPPA_REG_T1, is64 ? (s64)(s32)imm : (u32)imm, HPPA_REG_T2, ctx);
+		is_signed = (off == 1);
+		emit_imm(HPPA_REG_T1,
+			 is64 || is_signed ? (s64)(s32)imm : (u32)imm,
+			 HPPA_REG_T2, ctx);
 		rs = HPPA_REG_T1;
 		fallthrough;
 	case BPF_ALU | BPF_MOD | BPF_X:
 	case BPF_ALU64 | BPF_MOD | BPF_X:
-		emit_call_libgcc_ll(&hppa_div64_rem, rd, rs, code, ctx);
+		is_signed = (off == 1);
+		func = is_signed ? &hppa_sdiv64_rem : &hppa_div64_rem;
+		emit_call_libgcc_ll(func, rd, rs, code, is_signed, ctx);
 		if (!is64 && !aux->verifier_zext)
 			emit_zext_32(rd, ctx);
 		break;
diff --git a/arch/parisc/net/bpf_jit_core.c b/arch/parisc/net/bpf_jit_core.c
index 172770132440d..a2f93202a2ef9 100644
--- a/arch/parisc/net/bpf_jit_core.c
+++ b/arch/parisc/net/bpf_jit_core.c
@@ -190,3 +190,17 @@ u64 hppa_div64_rem(u64 div, u64 divisor)
 	div64_u64_rem(div, divisor, &rem);
 	return rem;
 }
+
+u64 hppa_sdiv64(u64 div, u64 divisor)
+{
+	s64 sdiv = div64_s64((s64)div, (s64)divisor);
+
+	return (u64)sdiv;
+}
+
+u64 hppa_sdiv64_rem(u64 div, u64 divisor)
+{
+	s64 sdiv = div64_s64((s64)div, (s64)divisor);
+
+	return (u64)((s64)div - sdiv * (s64)divisor);
+}
-- 
2.53.0

