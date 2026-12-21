Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875274;
	b=FGnjVFJRaCOAIy/tw0i4bSZEaJ+QW6+BwP/Hc0n+4eln9XajIQ5Ib3csln45b832IKtp
	 3nour7fjFKCylPE0p9iq1HPe06h+e2BD5Atnfrah8Nbl22MF2m2mYPqZjDe/1dWTT9G/M
	 5jJk1cm8z2E38+fDNL4FgPMVzDxeH4onGtjlRAgxIFDmWc748DfmUXMC/9tI4XDqexVMB
	 +qQweTcGEOgEsXn4tfLKdFVYq2PLHdq1hvSFyTmKb1jENccnCbaMIiRdt/6iWHA/l4HE5
	 byB5f8sSpsEm399VZb49blMD+8EGVbssX3Hfjkz83eD7hYFi+hbs/txrymJyHrj8WKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1inJqfeDP8AOA0d11KeLxL6L5TITRMWrD9p/0247aH0=;
	b=z7T3vhhFDz6n2DgOzPYs3uqmwS9qKJHyGYwCapg4+odl/NVY0gjsXt/2pstGWrNxoa32
	 ge/+J0RWtfFORdvITxUQjFPBpA7Je6x1fg+Bislbwv9+zZBqjCT0V9qzGmRG5brmLp8nn
	 1qR3RngKP/yMlm7pn+pBycU1ZjBGbXV7153jxxrpFiodWlWP2ASRCPaneoS7+enx5Wswo
	 B6lR4gmAQ2fg4tR2T6q8rWfxIuMiqWlGMTqZynBXeCFKQtttWyZ9QTcNh1tBMhuQRzSi3
	 TOmo+2P7Vo8/zqUBs/NX5Lt+ip8bZMI1K+nLOC/yuG3JVneTPo6riEf2IFatLzw9GFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ZB8ndoM/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BDE619844C;
	Mon, 21 Dec 2026 17:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZB8ndoM/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 33D781F000D9;
	Mon, 21 Dec 2026 17:47:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875274;
	bh=1inJqfeDP8AOA0d11KeLxL6L5TITRMWrD9p/0247aH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZB8ndoM/IkoFqJqmyKL4ITLnm4KGZ+kkda6DMfi6We6xx3NXkU1cnlpSbSu7KGM+W
	 gAYSD9knhSfsS26cSjYMnIrPv0SKkOo2PCbFl7q4FvqzWYefzPVboA8fPjrk86Hik3
	 v+SFLx2x2N105EQN8FSqdHhaP+imaq1iAg3YqLPVyBq/OhWwGo344N1KHPDzT7Si5j
	 lxweo+FDiR/4+Pi7tVkRYzhLpuKL2XxACFI2x/8vCI1YLUd/Nc9W3ofv+wY/mi7KxQ
	 JJEPcKdPzXIySDFe/g4F7V0uRRf981MUz/Yo64bLXZRnPK67VtfUPJpuvHUQg2lcNl
	 SAtAtY2lAoOsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for JMP32_JA
Date: Mon, 21 Dec 2026 12:07:26 -0500
Message-ID: <20261221171316.1184659-1131-sashal@kernel.org>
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

From: Johan Almbladh <johan.almbladh@anyfinetworks.com>

[ Upstream commit f4f496decae188ab1621023fecb3d2c191e6e43a ]

The JMP32_JA instruction from the eBPF v4 ISA was not implemented.
This caused programs using the instruction to fall back to the
interpreter.

Implement the JMP32_JA instruction.

Signed-off-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20260925231932.1063678-3-johan.almbladh@anyfinetworks.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f4f496decae1` to the checked-out Linux v7.3.6 tree.** Both
MIPS JITs reject `JMP32_JA`, an instruction this kernel’s verifier
accepts and can itself generate. When an interpreter is available, the
program can fall back to it. With `CONFIG_BPF_JIT_ALWAYS_ON=y`, an
otherwise valid program that needs this instruction fails to load with
`-ENOTSUPP`. The patch applies cleanly, and both patched backends passed
focused checks across the signed 16-bit displacement boundary. [Runtime
selection](/home/sasha/linux-cve/kernel/bpf/core.c:2671) · [Verifier-
generated long jump](/home/sasha/linux-cve/kernel/bpf/fixups.c:1583)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `bpf, mips`. Action `Add`. The stated intent
is to compile the eBPF v4 unconditional long jump on MIPS. |
| 1.2 Tags | `Signed-off-by: Johan Almbladh
<johan.almbladh@anyfinetworks.com>` and `Signed-off-by: Alexei
Starovoitov <ast@kernel.org>`. The sole `Link:` points to the [original
submission](https://patch.msgid.link/20260925231932.1063678-3-
johan.almbladh@anyfinetworks.com). No other trailers appear. |
| 1.3 Body | The author identifies the missing opcode implementation and
interpreter fallback. The message gives no kernel release, crash trace,
or user report. “v4” identifies the eBPF ISA revision. |
| 1.4 Hidden fix | The subject describes backend support. The additional
functional consequence is visible in the local runtime selector, which
returns `-ENOTSUPP` when native compilation is required and the program
remains uncompiled. [Error path](/home/sasha/linux-
cve/kernel/bpf/core.c:2705) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | Under `arch/mips/net/`, `bpf_jit_comp.c` and
`bpf_jit_comp.h` each change **+1/−1**. `bpf_jit_comp32.c` and
`bpf_jit_comp64.c` each change **+7/−0**. Total **+16/−2**, confined to
the shared `emit_ja()` helper and the two `build_insn()`
implementations. |
| 2.2 Four hunks | The common implementation widens `emit_ja()`’s
displacement from `s16` to `s32`. The header matches it. Each backend
adds the same load-time dispatch case. A zero immediate emits nothing. A
nonzero immediate goes to `emit_ja()`, with the existing `toofar` path
handling an unencodable target. |
| 2.3 Mechanism | Previously, the opcode reached the default case and
`build_insn()` returned `-EINVAL`. The new case reads `insn->imm`. The
older `BPF_JMP \| BPF_JA` case still reads `insn->off`. The wider
argument preserves long forward and backward displacements. [MIPS32
dispatcher](/home/sasha/linux-cve/arch/mips/net/bpf_jit_comp32.c:1865) ·
[MIPS64 dispatcher](/home/sasha/linux-
cve/arch/mips/net/bpf_jit_comp64.c:1029) |
| 2.4 Quality | The helper computes `current BPF index + displacement +
1`, matching the verifier and interpreter. It reuses the existing native
target-region check, jump emission, and delay-slot NOP. The main
regression risk is a wrong target from using the wrong field or
narrowing the displacement. Both were covered by the focused checks.
[Target calculation](/home/sasha/linux-
cve/arch/mips/net/bpf_jit_comp.c:826) · [Verifier
calculation](/home/sasha/linux-cve/kernel/bpf/cfg.c:574) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `eb63cfcd2ee8` introduced the shared emitter and MIPS32
short-jump case. `fbc802de6b10` introduced the MIPS64 case. Both first
appeared in v5.16. The coverage gap dates to v6.6, when `4cd58e9af8b9`
added the long-jump instruction to the verifier, interpreter, and x86
JIT. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected `4cd58e9af8b9` independently and confirmed it is an ancestor
of local `HEAD`. Its diff did not touch MIPS. |
| 3.3 File history | Recent local changes include `db762fd96be2`,
correcting MIPS32 immediate equality comparisons, and `8110ba097778`,
correcting MIPS64 byte swaps. Neither handles this jump. The candidate
was submitted as patch 2/2. |
| 3.4 Author | Johan Almbladh authored both MIPS eBPF backends and the
two recent fixes above. The local `MAINTAINERS` file lists him as a
maintainer for both MIPS JITs. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:4851) |
| 3.5 Dependencies | Patch 1/2, `89d8e19811f2`, adds unconditional byte
swapping. The jump patch uses no code from it. Applying and building
patch 2 alone against v7.3.6 confirmed that it stands on its own. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched patch 2/2 by patch ID.
It found one revision, v1. The retrieved thread contained the cover
letter and both patches. It contained no reviewer objection, requested
change, or stable nomination. [Patch
submission](https://lists.openwall.net/linux-kernel/2026/09/25/2358) |
| 4.2 Review | Original recipients included MIPS maintainer Thomas
Bogendoerfer, MIPS JIT maintainer Paul Burton, BPF maintainers including
Alexei Starovoitov, and the `linux-mips`, `bpf`, and `linux-kernel`
lists. Starovoitov committed and signed the patch. There is no
independent `Reviewed-by` or `Tested-by` trailer. [Submission
headers](https://lists.openwall.net/linux-kernel/2026/09/25/2358) |
| 4.3 Bug report | The commit link leads to the patch. Neither it nor
the retrieved thread identifies a separate reporter, a production
incident, or an affected-user count. |
| 4.4 Series and testing | The author reported zero `test_bpf` failures
and native compilation of every JIT-eligible test on 12 QEMU targets
covering MIPS32 and MIPS64, revisions r1/r2/r6, and both byte orders.
That run included both series patches plus MEMSX. It used no physical
hardware. [Author’s test report](https://lists.openwall.net/linux-
kernel/2026/09/25/2356) |
| 4.5 Stable discussion | Stable-list subject and opcode searches
through the `b4` archive client returned its no-match response. Direct
archive access returned HTTP 403. I found no stable-specific technical
objection or nomination. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `emit_ja()` and the MIPS32 and MIPS64 implementations
of `build_insn()`. |
| 5.2 Callers | `build_body()` calls the selected backend’s
`build_insn()` while compiling a program. The MIPS JIT uses
`build_body()` for discovery, layout, and final emission. The two
backends call `emit_ja()` for unconditional jumps. [Compilation
passes](/home/sasha/linux-cve/arch/mips/net/bpf_jit_comp.c:912) |
| 5.3 Callees | `emit_ja()` calls `get_target()`, which resolves the BPF
instruction through the descriptor table and checks the native jump
region. Successful emission produces `j` and its delay-slot NOP. [Target
resolver](/home/sasha/linux-cve/arch/mips/net/bpf_jit_comp.c:169) |
| 5.4 Call chain | `BPF_PROG_LOAD` → `bpf_prog_load()` → `bpf_check()` →
`__bpf_prog_select_runtime()` → JIT compilation → `build_body()` →
`build_insn()`. On failure the MIPS compiler returns the program with
`jited` clear. The runtime selector then determines whether interpreter
execution is possible. The verifier can also introduce this opcode when
expanding a sufficiently distant `may_goto`. [Program
load](/home/sasha/linux-cve/kernel/bpf/syscall.c:3156) · [Runtime
selection](/home/sasha/linux-cve/kernel/bpf/core.c:2671) · [Long-jump
expansion](/home/sasha/linux-cve/kernel/bpf/fixups.c:1585) |
| 5.5 Comparable code | The local arm64 and RV64 backends also take the
long-jump displacement from `imm`. The local interpreter advances by
`insn->imm` before its normal next-instruction increment.
[arm64](/home/sasha/linux-cve/arch/arm64/net/bpf_jit_comp.c:1572) ·
[RV64](/home/sasha/linux-cve/arch/riscv/net/bpf_jit_comp64.c:1686) ·
[Interpreter](/home/sasha/linux-cve/kernel/bpf/core.c:2202) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. Both local MIPS backends lack the case. The focused
baseline test observed `-EINVAL` from each backend. |
| 6.2 Apply and build | `git apply --check --verbose` accepted all four
hunks with line-number offsets only. I applied the candidate alone to a
temporary copy of the v7.3.6 files and cross-compiled the shared JIT and
the respective backend for MIPS32r2 and MIPS64r2, both with
`CONFIG_BPF_JIT_ALWAYS_ON=y`. |
| 6.3 Equivalent fixes | Path-limited history and direct inspection
found no equivalent MIPS handler. The baseline dispatch results
independently confirm the omission. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in tree-wide scope. This is
architecture-specific BPF code selected for non-microMIPS MIPS
configurations with the JIT enabled. [MIPS Kconfig](/home/sasha/linux-
cve/arch/mips/Kconfig:71) · [Backend selection](/home/sasha/linux-
cve/arch/mips/net/Makefile:4) |
| 7.2 Activity | The last 20 `arch/mips/net/` history entries show a
maintained backend, including two opcode correctness fixes in September
2026. Blame establishes that the unconditional-jump machinery itself
dates to 2021. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | MIPS32 and MIPS64 users loading host eBPF programs
whose final instruction stream contains `JMP32_JA` and for which native
compilation is requested. |
| 8.2 Trigger | Deterministic at program load, including for small
displacements. Unprivileged reachability is conditional on the system
allowing unprivileged BPF, the program type, and normal verifier limits.
Production frequency is unverified. [Load permission
checks](/home/sasha/linux-cve/kernel/bpf/syscall.c:2982) |
| 8.3 Severity | **HIGH for the affected workload when the JIT is
mandatory**: the entire program fails to load. With interpreter
fallback, the program can execute and the consequence is loss of native
compilation. No performance magnitude, kernel crash, corruption, or
security impact was established. [JIT configuration](/home/sasha/linux-
cve/kernel/bpf/Kconfig:58) · [Runtime error](/home/sasha/linux-
cve/kernel/bpf/core.c:2705) |
| 8.4 Trade-off | High benefit for affected JIT-required programs and
low backport risk. The patch reuses an existing emitter, preserves the
old short-jump operand, builds independently, and passed signed-
displacement boundary checks on both backends. |

### Phase 9 — Stable decision

**9.1 Record:** The strongest evidence for backporting is the loss of
program-load functionality on a supported configuration, including for
an opcode the kernel can generate. The main arguments against are its
narrow platform scope and its inclusion in an ISA-support series.
Deployment prevalence and physical-hardware results are unknown. The
decision rests on the verified local failure path, clean application,
and test results.

**9.2 Record:** Applying the requested criteria to this checkout gives
the following results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Target arithmetic agrees with
the verifier. Focused before/after checks passed on both widths,
alongside the author’s broader series testing. |
| Fixes a real user-visible bug | PASS | An otherwise valid program
requiring native execution can fail to load. |
| Important issue | PASS | The affected workload loses the entire BPF
program under mandatory JIT. |
| Small and contained | PASS | Four MIPS JIT files, +16/−2. |
| No new feature or public API | PASS | The opcode, verifier semantics,
and interpreter behavior already exist in v7.3.6. The patch supplies the
missing native translation. |
| Applies to this tree | PASS | All hunks apply, and both target builds
succeeded with this commit alone. |

**9.3 Record:** No device-ID, hardware-quirk, DT, build, or
documentation exception applies.

**9.4 Record:** The verified program-load failure and low backport risk
justify taking the commit for v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show -s --format=fuller` verified the commit identity, author,
committer, body, and trailers. |
| 2 | Inspected `git show --numstat --patch`, both local dispatchers,
the common emitter, and the verifier’s target calculation. `git diff
--check` passed. |
| 3 | Blamed the relevant ranges in all four changed files and the
interpreter. Inspected `4cd58e9af8b9` and used `git merge-base --is-
ancestor` at the release boundaries and local `HEAD`. Checked path-
limited file, author, and function history, the sibling patch, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read the
three-message mbox and cross-checked the submission and cover letter
against their public mirrors. Stable-list searches found no match. |
| 5 | Traced callers, callees, error propagation, verifier rewrites,
interpreter semantics, and sibling JIT implementations directly in the
checkout. |
| 6 | Confirmed the tag and Makefile version, checked application,
applied the patch in a temporary tree, and verified four MIPS ELF
objects across the two builds. The reviewed checkout’s JIT files have no
diff against `HEAD`. |
| 7 | Read MIPS and BPF Kconfig, the backend Makefile, maintainer
entries, and the last 20 subsystem commits. |
| 8 | Ran focused QEMU user-mode checks against baseline and patched
`build_insn()` on both widths. All nine baseline cases returned
`-EINVAL`. Patched cases passed for `0`, `+1`, `−2`, `+32767`, `+32768`,
`−32768`, `−32769`, and `±40000`. The harness checked the target and
delay-slot operation at the micro-assembler boundary. |
| 9 | Compared the findings with the checkout’s stable rules.
**Unverified locally:** a booted MIPS kernel running the full syscall
path, physical-hardware behavior, production prevalence, and performance
magnitude. The load errno was verified by tracing the local source. |

**YES**

 arch/mips/net/bpf_jit_comp.c   | 2 +-
 arch/mips/net/bpf_jit_comp.h   | 2 +-
 arch/mips/net/bpf_jit_comp32.c | 7 +++++++
 arch/mips/net/bpf_jit_comp64.c | 7 +++++++
 4 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/arch/mips/net/bpf_jit_comp.c b/arch/mips/net/bpf_jit_comp.c
index 6ee4abe6a1f70..5caf06be49f06 100644
--- a/arch/mips/net/bpf_jit_comp.c
+++ b/arch/mips/net/bpf_jit_comp.c
@@ -823,7 +823,7 @@ void emit_jmp_r(struct jit_context *ctx, u8 dst, u8 src, s32 off, u8 op)
 }
 
 /* Jump always */
-int emit_ja(struct jit_context *ctx, s16 off)
+int emit_ja(struct jit_context *ctx, s32 off)
 {
 	int target = get_target(ctx, ctx->bpf_index + off + 1);
 
diff --git a/arch/mips/net/bpf_jit_comp.h b/arch/mips/net/bpf_jit_comp.h
index a37fe20818eb9..89dd1390c41c4 100644
--- a/arch/mips/net/bpf_jit_comp.h
+++ b/arch/mips/net/bpf_jit_comp.h
@@ -204,7 +204,7 @@ void emit_jmp_i(struct jit_context *ctx, u8 dst, s32 imm, s32 off, u8 op);
 void emit_jmp_r(struct jit_context *ctx, u8 dst, u8 src, s32 off, u8 op);
 
 /* Jump always */
-int emit_ja(struct jit_context *ctx, s16 off);
+int emit_ja(struct jit_context *ctx, s32 off);
 
 /* Jump to epilogue */
 int emit_exit(struct jit_context *ctx);
diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index c181cdc83f8fe..54275df427f47 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1807,6 +1807,13 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 		if (finish_jmp(ctx, jmp, off) < 0)
 			goto toofar;
 		break;
+	/* PC += imm */
+	case BPF_JMP32 | BPF_JA:
+		if (imm == 0)
+			break;
+		if (emit_ja(ctx, imm) < 0)
+			goto toofar;
+		break;
 	/* PC += off if dst == src */
 	/* PC += off if dst != src */
 	/* PC += off if dst & src */
diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index ce5f0a82288a2..2a6a70f0ba9de 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -965,6 +965,13 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 		if (finish_jmp(ctx, jmp, off) < 0)
 			goto toofar;
 		break;
+	/* PC += imm */
+	case BPF_JMP32 | BPF_JA:
+		if (imm == 0)
+			break;
+		if (emit_ja(ctx, imm) < 0)
+			goto toofar;
+		break;
 	/* PC += off if dst == src */
 	/* PC += off if dst != src */
 	/* PC += off if dst & src */
-- 
2.53.0

