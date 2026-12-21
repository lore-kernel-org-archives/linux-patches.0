Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873512;
	b=3okkPrKUcnhtgmEaz02rjzIp6aAJ0TEOQgnCh7k0Y6vlmDBgB7uhQoxdZWSabKgEaMFZ
	 B8St/n9HHvvp0rP9UcXfzPwzWYjAxo3MyPFNylmrfhqAaZ2XsC2EV6snJta0Vnh4ZIZZL
	 knF7/m0kg5WM3ZXq4FNvsBDWF4X8cT8v9hNJ2d3sQxH8dGB3aXA2bR9b2VUeD4mwiqbnc
	 aHHb5sa++HEG+va8GCpBO4iHUpQ8GrPa8w/Xm7S1NNmk19VitBhmIGlp+ZRyeGqqsSd6a
	 MqQwZO/cXy5suK0b3AD0qZlCzXF0MzI6E1L804B7XJjNneckgdMJACCb8H6mWjcF8WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873512;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=U7+aBSO7IKCj/LI7yxL5iP1XDIRPLWM/8RGWy3LYmME=;
	b=xRrJYKCFQOfLgZQ/0GvONVqru6bWo+cRhQ0bkt5EWwiNyWs5hDi8SJzK6Q5mJQjFjd6L
	 QsWvrRFyyfD7QjaLz3fKuSVi/UDChUl1ZHZGh+g36MH8SnPcDw3KacyRZnyed39wTwh0l
	 /3Ur1ZzHNelA/44zd8eQFKWfpsF1l1rmlAPiW/otoJChXZippdX0gf6y5EpqjhT8SchWl
	 a4fHPugwoxxMoFuISLCd0DsgWEcp7gQN91b/eJLqb11MVXBuMh0oHf9qEpZ5qMTNQPZ7v
	 ubuXxfabiuNylQS2HuF0f6v2tF3p+F8KLydXGDaTSP0TsoerHz5UdWLqhQ4y6wSMA9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciE+esdi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCCA3606AB27;
	Mon, 21 Dec 2026 17:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ciE+esdi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBEA51F00ACA;
	Mon, 21 Dec 2026 17:18:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873512;
	bh=U7+aBSO7IKCj/LI7yxL5iP1XDIRPLWM/8RGWy3LYmME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ciE+esdiA9cU3AiSDnv0IUDImYXQTsEldo3/TR2AJwmlz70i/iVhw1JRcW9gp1R2e
	 eHj1/A4EwuBHv/yKsPHn5RlU3RRsVyaocIiqF7AkryuU2jjPedOLG33Pb3X5RRaNlH
	 yKQgdpxoyCVO+LiT+mHAkylAf9f+5a1iGSlV98OfwJeLm2RG24T/Fl1uZkr08LP1cM
	 gDV2p0AfOpQEUG8gogAHzC+z2U0H0JS5aYim0O0ntxQA9ZdzYBhoSRwfxiJ0CrtRC+
	 pTzPltlQcyPxijN56/n1O9e3U369xAlsQ8BCV5zaSt03diyaAGSROnkrtk1PmtQpcy
	 iUtm31k3cBk4w==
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
Subject: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Mon, 21 Dec 2026 11:51:25 -0500
Message-ID: <20261221171316.1184659-170-sashal@kernel.org>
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

[ Upstream commit 89d8e19811f2b18c273fe4056d193e82afaa6e1a ]

The unconditional BSWAP instruction from the eBPF v4 ISA was not
implemented. This caused programs using the instruction to fall
back to the interpreter.

Implement the unconditional BSWAP instruction.

Signed-off-by: Johan Almbladh <johan.almbladh@anyfinetworks.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20260925231932.1063678-2-johan.almbladh@anyfinetworks.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `89d8e19811f2` to the checked-out Linux v7.3.6 tree.** Both
MIPS JITs reject an unconditional byte swap that the local verifier
accepts. When interpretation is available, the whole program falls back
to the interpreter. With `CONFIG_BPF_JIT_ALWAYS_ON=y`, an otherwise
valid program containing that instruction fails to load with
`-ENOTSUPP`. The eight-line fix removes that failure. Both patched
backends cross-compiled successfully. [Runtime
selection](/home/sasha/linux-cve/kernel/bpf/core.c:2671) · [Patch with
v7.3.6 context](/tmp/mips-bswap-review.awtWTp4T/bswap-v7.3.6.patch)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `bpf, mips`. Action `Add`. The stated intent
is to implement native code generation for unconditional BSWAP. |
| 1.2 Tags | `Signed-off-by: Johan Almbladh
<johan.almbladh@anyfinetworks.com>` and `Signed-off-by: Alexei
Starovoitov <ast@kernel.org>`. The `Link` trailer points to the
[original submission](https://patch.msgid.link/20260925231932.1063678-2-
johan.almbladh@anyfinetworks.com). These are the complete trailers. |
| 1.3 Body | The author identifies a missing eBPF v4 instruction in the
MIPS JIT and reports interpreter fallback. The message gives no kernel
release, crash, or individual user report. |
| 1.4 Hidden fix | The subject describes added support. The local
runtime establishes a functional consequence beyond the reported
fallback: configurations that require JIT compilation reject the program
load. [JIT requirement](/home/sasha/linux-cve/kernel/bpf/core.c:130) ·
[Load failure](/home/sasha/linux-cve/kernel/bpf/core.c:2705) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `arch/mips/net/bpf_jit_comp32.c` and
`arch/mips/net/bpf_jit_comp64.c` each gain four lines in `build_insn()`.
Eight insertions, zero deletions, two backend implementations of the
same operation. |
| 2.2 Hunk behavior | On MIPS32, opcode `BPF_ALU64 \| BPF_END` goes from
the unknown-opcode path to `emit_bswap_r64(ctx, dst, imm)` on a register
pair. On MIPS64, the same change dispatches to the native 64-bit
register helper. Both hunks affect compilation during program load.
[MIPS32 dispatch](/home/sasha/linux-
cve/arch/mips/net/bpf_jit_comp32.c:1634) · [MIPS64
dispatch](/home/sasha/linux-cve/arch/mips/net/bpf_jit_comp64.c:803) |
| 2.3 Mechanism | This is an opcode-dispatch omission. The verifier
accepts widths 16, 32, and 64. The ISA specifies an unconditional swap
for the `ALU64` encoding, so the new case correctly bypasses the host-
endian test used by the adjacent conversion instructions.
[Verifier](/home/sasha/linux-cve/kernel/bpf/verifier.c:19282) · [ISA
definition](/home/sasha/linux-
cve/Documentation/bpf/standardization/instruction-set.rst:438) |
| 2.4 Quality | Both backends already use the selected helper for byte
swapping. Each local helper is byte-identical to its counterpart in the
candidate’s upstream parent. The verifier limits the immediate to the
widths those helpers implement. Regression risk is low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | Blame traces the adjacent endian cases to
`eb63cfcd2ee8` on MIPS32 and `fbc802de6b10` on MIPS64, both first
released in v5.16. The support gap began in v6.6, when `0845c3db7bf5`
introduced unconditional BSWAP in the verifier and interpreter. That
commit is an ancestor of local `HEAD`. |
| 3.2 Fixes trailer | The candidate has no `Fixes` trailer. The
introduction above was established from the interpreter change and
release-tag ancestry. |
| 3.3 Related changes | Local history includes `8110ba0977787`, which
corrected zero extension for 16- and 32-bit swaps on older MIPS64 CPUs.
The corrected helper is present. The candidate was submitted as patch 1
of 2. |
| 3.4 Author | Johan Almbladh is a listed MIPS BPF JIT maintainer,
authored both backend introductions, and authored the MIPS64 zero-
extension fix. Alexei Starovoitov is a listed BPF core maintainer and
the candidate’s committer. [MIPS JIT maintainers](/home/sasha/linux-
cve/MAINTAINERS:4851) · [BPF core maintainers](/home/sasha/linux-
cve/MAINTAINERS:4918) |
| 3.5 Dependencies | The existing local emitters supply everything the
new cases call. Upstream signed-division work changed an adjacent call’s
arguments, which affects textual patch context. Neither that work nor
the companion jump patch is required to compile the backport. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the patch ID. Its
revision search found v1 only. The retrieved thread contains the cover
letter and two patches, with no reviewer objection or stable nomination.
The author reported zero `test_bpf` failures across 12 QEMU targets
covering MIPS32 and MIPS64, r1/r2/r6, and both byte orders. The tested
configuration included the series and an additional MEMSX patch. [Series
cover letter](https://lore.kernel.org/bpf/20260925231932.1063678-1-
johan.almbladh@anyfinetworks.com/) |
| 4.2 Review recipients | `b4 dig -w` confirmed that the submission
included MIPS JIT co-maintainer Paul Burton, BPF maintainers Alexei
Starovoitov and Daniel Borkmann, and the BPF, Linux MIPS, and kernel
mailing lists. The thread contains no independent `Reviewed-by` or
`Tested-by`. |
| 4.3 Bug report | The commit link resolves to the patch submission. The
retrieved thread supplies author testing but no separate bug report or
affected-user count. |
| 4.4 Series context | Patch 2, `f4f496decae1`, implements `JMP32_JA`.
Its diff concerns jump handling. The isolated BSWAP backport built
without it or MEMSX. [Companion patch](https://lore.kernel.org/bpf/20260
925231932.1063678-3-johan.almbladh@anyfinetworks.com/) |
| 4.5 Stable discussion | Exact-subject searches returned no match on
the stable list. A broader MIPS byte-swap search found discussion of the
separate MIPS64 zero-extension fix. I found no stable-specific technical
objection to this candidate. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The modified function is `build_insn()` in each
backend. The MIPS networking Makefile selects the implementation for the
configured word size. [Backend selection](/home/sasha/linux-
cve/arch/mips/net/Makefile:4) |
| 5.2 Callers | The shared `build_body()` calls `build_insn()` for each
instruction and propagates a negative return. `bpf_int_jit_compile()`
calls `build_body()` and returns the program without setting `jited`
when that pass fails. [Caller](/home/sasha/linux-
cve/arch/mips/net/bpf_jit_comp.c:871) · [Compilation failure
path](/home/sasha/linux-cve/arch/mips/net/bpf_jit_comp.c:941) |
| 5.3 Callees | For 16- and 32-bit swaps, MIPS32 clears the upper
register and MIPS64 zero-extends the result. Each backend has an
existing full-width swap implementation for 64 bits. [MIPS32
helper](/home/sasha/linux-cve/arch/mips/net/bpf_jit_comp32.c:599) ·
[MIPS64 helper](/home/sasha/linux-
cve/arch/mips/net/bpf_jit_comp64.c:274) |
| 5.4 Userspace reachability | The ordinary single-program path is
`BPF_PROG_LOAD` → `bpf_prog_load()` → `bpf_check()` →
`__bpf_prog_select_runtime()` → `bpf_prog_jit_compile()` → MIPS JIT.
Runtime selection returns `-ENOTSUPP` when JIT compilation is required
and `jited` remains clear. This error propagates to the loader. [Load
entry](/home/sasha/linux-cve/kernel/bpf/syscall.c:6410) · [Verifier
handoff](/home/sasha/linux-cve/kernel/bpf/verifier.c:21746) · [Runtime
decision](/home/sasha/linux-cve/kernel/bpf/core.c:2705) |
| 5.5 Similar patterns | The local x86 JIT routes the unconditional
encoding to its byte-swap implementation. The local interpreter
explicitly implements all three widths. Both corroborate the MIPS
dispatch change. [x86 JIT](/home/sasha/linux-
cve/arch/x86/net/bpf_jit_comp.c:2197) · [Interpreter](/home/sasha/linux-
cve/kernel/bpf/core.c:2141) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Both backend files and their swap helpers exist. Both
dispatch switches lack opcode `0xd7`. |
| 6.2 Backport difficulty | Plain `git apply --check` rejected both
upstream hunks because of the adjacent arithmetic calls. A three-way
merge resolved both files cleanly. I verified that its output adds
exactly the intended four lines per file, refreshed the patch context,
and cross-compiled both resulting objects. [Verified v7.3.6
patch](/tmp/mips-bswap-review.awtWTp4T/bswap-v7.3.6.patch) |
| 6.3 Related fixes | The local MIPS64 zero-extension fix corrects the
value emitted by the helper. Inspection of the switches and path-limited
history confirmed that the unconditional instruction still cannot reach
that helper in this checkout. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by the requested classification. The
change is confined to the architecture-specific MIPS eBPF JIT. Its load
failure matters to users of that backend. |
| 7.2 Activity | The last 20 local `arch/mips/net` history entries
include the MIPS64 byte-swap correction, a MIPS32 jump correction, JIT
interface updates, and CPU errata work. The backends remain maintained.
|

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | MIPS32 and MIPS64 systems using the eBPF JIT. MIPS
selects `HAVE_EBPF_JIT` when `CPU_MICROMIPS` is disabled. I confirmed
that both tested MIPS configurations accept
`CONFIG_BPF_JIT_ALWAYS_ON=y`. [MIPS Kconfig](/home/sasha/linux-
cve/arch/mips/Kconfig:71) · [BPF Kconfig](/home/sasha/linux-
cve/kernel/bpf/Kconfig:58) |
| 8.2 Trigger | An otherwise valid program reaches the JIT with an
unconditional BSWAP. The failure is deterministic. An unprivileged
caller can reach this path with an allowed program type, such as a
socket filter, when system policy permits unprivileged BPF. Deployment
frequency is unknown. [Load permission checks](/home/sasha/linux-
cve/kernel/bpf/syscall.c:2983) |
| 8.3 Severity | **MEDIUM.** An affected program cannot load when the
JIT is mandatory. With an available interpreter and fallback permitted,
it can still execute with the specified byte-swap semantics. The
evidence establishes a load failure and loss of native execution. |
| 8.4 Risk–benefit | **High benefit for affected JIT-required loads, low
regression risk.** The patch restores a valid operation through tested
emitters and changes dispatch for one opcode. That functional benefit
justifies the small backport. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** deterministic load failure, existing ISA
semantics, corrected local helpers, author-reported QEMU coverage, and
successful local cross-compilation. **Against:** architecture-specific
reach, working fallback for eligible programs, and minor context drift.
**Unverified:** field prevalence and runtime execution of this isolated
backport on v7.3.6 hardware or QEMU. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Verified dispatch
and helper semantics, upstream emulation results, and local builds. **2.
Real user-visible bug — PASS.** A valid program load can fail. **3.
Important issue — PASS.** A supported JIT-required configuration loses
the ability to load affected programs. **4. Small and contained —
PASS.** Eight insertions in two backend switches. **5. No new feature or
API — PASS.** The userspace opcode and its meaning already exist in this
tree. **6. Applies locally — PASS.** The context-adjusted patch passes
`git apply --check` and builds. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | No exception category is needed. The ordinary
functional-fix criterion applies. |
| 9.4 Decision basis | Restoring successful program loads on JIT-
required MIPS kernels is sufficient reason to backport the two dispatch
cases independently. |

### Verification

- **Phase 1.** Located the exact subject on `origin/master` and
  inspected the commit object, body, author, committer, and trailers
  with `git show`.
- **Phase 2.** Inspected the diff, both local switches, both swap
  helpers, the shared narrow-width emitter, the verifier’s width check,
  and the ISA definition. The candidate adds four lines per file.
- **Phase 3.** Ran line-limited `git blame`, path-limited file and
  author histories, `git show` on the ISA and helper fixes, and `git
  merge-base --is-ancestor` against release tags and `HEAD`. Checked
  maintainer roles against `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then fetched the
  full three-message thread with `b4 mbox`. Direct web fetches failed,
  but the retrieved mbox supplied the submissions and test report.
  Queried the stable archive by exact subject and broader terms. The
  local `lib/test_bpf.c` and the candidate revision each contain eight
  unconditional BSWAP test cases. [Local test cases](/home/sasha/linux-
  cve/lib/test_bpf.c:8137)
- **Phase 5.** Semcode was unavailable. Traced callers, error
  propagation, interpreter handling, and sibling backend dispatch
  directly in the local source.
- **Phase 6.** Confirmed the exact kernel tag and Makefile version.
  Tested the original diff, reduced-context application, and three-way
  merging on temporary copies. Verified the merged files byte-for-byte
  against the copies used to build. The refreshed patch passed `git
  apply --check --whitespace=error`.
- **Phase 7.** Checked the architecture Makefile, `MAINTAINERS`, and the
  last 20 path-limited subsystem history entries.
- **Phase 8.** Verified the syscall permission gates and JIT-required
  error path. Enabled `BPF_JIT_ALWAYS_ON` in temporary configurations
  derived from `econet_en751221_defconfig` and `loongson3_defconfig`.
  Clang produced the patched big-endian MIPS32 and little-endian MIPS64
  objects.
- **Phase 9.** Applied the local stable rules to the verified load
  failure, exact diff, and test evidence. The local checks cover
  compilation. Runtime coverage comes from the author’s combined-series
  QEMU tests.

**YES**

 arch/mips/net/bpf_jit_comp32.c | 4 ++++
 arch/mips/net/bpf_jit_comp64.c | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/arch/mips/net/bpf_jit_comp32.c b/arch/mips/net/bpf_jit_comp32.c
index 15a2a153dc873..c181cdc83f8fe 100644
--- a/arch/mips/net/bpf_jit_comp32.c
+++ b/arch/mips/net/bpf_jit_comp32.c
@@ -1631,6 +1631,10 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 	case BPF_ALU64 | BPF_MOD | BPF_X:
 		emit_divmod_r64(ctx, dst, src, BPF_OP(code));
 		break;
+	/* dst = bswap(dst) */
+	case BPF_ALU64 | BPF_END:
+		emit_bswap_r64(ctx, dst, imm);
+		break;
 	/* dst = htole(dst) */
 	/* dst = htobe(dst) */
 	case BPF_ALU | BPF_END | BPF_FROM_LE:
diff --git a/arch/mips/net/bpf_jit_comp64.c b/arch/mips/net/bpf_jit_comp64.c
index 6681ccac9dd9e..ce5f0a82288a2 100644
--- a/arch/mips/net/bpf_jit_comp64.c
+++ b/arch/mips/net/bpf_jit_comp64.c
@@ -800,6 +800,10 @@ int build_insn(const struct bpf_insn *insn, struct jit_context *ctx)
 	case BPF_ALU64 | BPF_MOD | BPF_X:
 		emit_alu_r64(ctx, dst, src, BPF_OP(code));
 		break;
+	/* dst = bswap(dst) */
+	case BPF_ALU64 | BPF_END:
+		emit_bswap_r64(ctx, dst, imm);
+		break;
 	/* dst = htole(dst) */
 	/* dst = htobe(dst) */
 	case BPF_ALU | BPF_END | BPF_FROM_LE:
-- 
2.53.0

