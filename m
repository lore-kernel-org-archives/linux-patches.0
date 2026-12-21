Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874472;
	b=2CHaPHpROjWZk/EX9bzczSUM+8MTReJQPKDm6ZncOuAD+HJTxMrQ88soDhxB8gZHjwJ8
	 YDM0MbeJdErwftZkk4dJyiW5br5F3ElhnF2Dkoc4fJjca7WvGsnggiA619kZCVOglcmJO
	 JoEHoH+zelTz/SHJYom/eCqU/UrHmIgs1vtomzkbZwQ8dy6VIciQmd3ZfzmKiMPwN91K9
	 Q/NUFJu93Cc7F4Ol6s0uvQiAN6O0tAY3jmAJ9I8CfRm0gtLQIOCK73/ClforPfLUkZqAH
	 ueKTdmLFUU/PexWZ2Ye8+4/CT9+nHlT3R8JMjYoOsRfuLkLN+3b1PKe+pHTCijgRm8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=uzk9w4WNOmRKtT5d01cC4tYXGhnZoKToCmgkT/W28nw=;
	b=eOgt7Gu04C83HiXEjZUJEwe0lFTWCxJes9+o+Na/Eh3K9swQ0PKL3E4JQLYghOsai1j6
	 eVRX1VktS6aJICBtqhg1YecElSJcriZxN+H18i9fAmZ0KH3Vm1Ax4oE/aH/5jh8ik5Xnb
	 tJ4ZB0qTBafJANvOZcoI4Vy9Vq6jMWYfArBXRVH2c9G0YLrOmBrXEcegwnWoGX2HXwzHU
	 M+JSXmDEmH4M2bLknLuEA3Qf9EjlmS8VdcLmkJ1MEh+T0kyd1pCqZspJbp/rwzP7qjiDy
	 te6K8QvFoxE5/+U6bT/YIyK+tPvYgtnM+yy+gr3WWl8WdtS2SdnkeDhTuCyr8Xu+WlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZfUKo3G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA2A360A8D22;
	Mon, 21 Dec 2026 17:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZfUKo3G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7928F1F000DA;
	Mon, 21 Dec 2026 17:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874472;
	bh=uzk9w4WNOmRKtT5d01cC4tYXGhnZoKToCmgkT/W28nw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YZfUKo3GSPbn/QIG2XUSLHF3QwwJf1mMyetn7F30Z+Aus3HnMTx3MNZl7hlapOmuu
	 xF8ulqdbSJ8sVECJ7dMu8v8zGeyTSn42rkWJO0Ju1TXBJmRi046InDtXvh08vWsSTa
	 y7ZQIJsXd/MXguOzFXk9lKlElFoN2i2mvdtKQ9GgwjwzV9A8maOJAixG8I9sXIU0Aq
	 saFDL9y1afakUJaGMj4q6OPcTgqzRmvLA3rm07K96vPEcVUGBGMAWGTIHrqL8VgAiL
	 FbsVtChh4MhjhkEb8lUhrPRhRYwdEx4wZ06Er82wb7E4zz2ahGySsBtWMKq1f9YzpE
	 Ookq5WUxTediw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Link Mauve <linkmauve@linkmauve.fr>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>,
	mpe@ellerman.id.au,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] =?UTF-8?q?powerpc/sstep:=20Don=E2=80=99t?= =?UTF-8?q?=20define=20variables=20we=20won=E2=80=99t=20be=20using?=
Date: Mon, 21 Dec 2026 12:00:00 -0500
Message-ID: <20261221171316.1184659-685-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Link Mauve <linkmauve@linkmauve.fr>

[ Upstream commit 16736e0587530a2ad074ef716a6a2f1d45f63827 ]

When compiling with W=1 on 32-bit PowerPC, -Wunused-but-set-variable was
set, and alongside -Werror caused the build to fail with this error:
```
../arch/powerpc/lib/sstep.c: In function 'analyse_instr':
../arch/powerpc/lib/sstep.c:1350:28: error: variable 'suffix' set but not used [-Werror=unused-but-set-variable]
 1350 |         unsigned int word, suffix;
      |                            ^~~~~~
../arch/powerpc/lib/sstep.c:1346:38: error: variable 'rc' set but not used [-Werror=unused-but-set-variable]
 1346 |         unsigned int opcode, ra, rb, rc, rd, spr, u;
      |                                      ^~
cc1: all warnings being treated as errors
```

Signed-off-by: Link Mauve <linkmauve@linkmauve.fr>
Reviewed-by: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
Signed-off-by: Madhavan Srinivasan <maddy@linux.ibm.com>
Link: https://patch.msgid.link/20260730065007.964703-3-linkmauve@linkmauve.fr
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `16736e058753` to the checked-out v7.3.6 tree.** GCC 15.2
reproduced both reported errors in `analyse_instr()` with
`pmac32_defconfig` and `W=1`. The backport cleared both errors, and the
PPC64 control build also passed. One line of surrounding context differs
from upstream. I applied and tested the fix without its companion
cleanup.

## Phase 1 — Commit message

- **1.1 Record:** `powerpc/sstep` is the subsystem. “Don’t define” is
  the action. The patch limits two decoder variables to the kernel
  configuration that reads them.
- **1.2 Record:** The complete trailers are `Signed-off-by: Link Mauve
  <linkmauve@linkmauve.fr>`, `Reviewed-by: Christophe Leroy (CS GROUP)
  <chleroy@kernel.org>`, `Signed-off-by: Madhavan Srinivasan
  <maddy@linux.ibm.com>`, and the `Link` to the original submission.
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or
  stable `Cc` trailers. [Original submission](https://patch.msgid.link/2
  0260730065007.964703-3-linkmauve@linkmauve.fr)
- **1.3 Record:** The author supplied GCC diagnostics for both `suffix`
  and `rc`. On PPC32, `W=1` exposes the unused-but-set warning, and
  `-Werror` stops compilation. The message names the architecture and
  flags but gives no affected release range.
- **1.4 Record:** The cleanup wording describes a build fix. Both
  diagnostics reproduced at the reported lines in this checkout.

## Phase 2 — Diff

- **2.1 Record:** The patch changes one function, `analyse_instr()`, in
  one file, with seven lines added and two removed across two hunks.
  [Decoder source](/home/sasha/linux-cve/arch/powerpc/lib/sstep.c:1340)
- **2.2 Record:** The first hunk puts the `rc` and `suffix` declarations
  and the `ppc_inst_suffix()` assignment under `CONFIG_PPC64`. The
  second puts the extraction of `rc` from instruction bits 6–10 under
  the same guard. Both affect normal decoder setup.
- **2.3 Record:** Every read of `rc` is in 64-bit multiply-add handling.
  Every read of `suffix` is in 64-bit prefixed-instruction handling. On
  PPC32, `ppc_inst_suffix()` returns constant zero, and the `rc`
  assignment is a shift and mask. Removing those evaluations discards no
  side effect. [Instruction accessor](/home/sasha/linux-
  cve/arch/powerpc/include/asm/inst.h:64)
- **2.4 Record:** The guards cover exactly the two unused locals and
  their assignments. The function signature, opcode cases, and return
  paths are untouched. I assess regression risk as low.

## Phase 3 — Git history

- **3.1 Record:** `930d6288a267` introduced `rc` for multiply-add
  decoding in the v5.1 development cycle. `650b55b707fd` introduced the
  unconditional `suffix` assignment in the v5.8 cycle. Blame attributes
  the current spelling of the `rc` assignment to `777e26f0edf8`, which
  switched to the instruction accessor. All three commits are ancestors
  of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target to follow. The introducing
  diffs and release ancestry independently establish the source history.
  They do not date the first compiler failure.
- **3.3 Record:** The candidate was patch 2/2. Its immediate parent,
  `a3b88f816f1b`, converted bit-width guards throughout `sstep.c` and is
  absent locally. The latest local file changes include `cd54714e938d`
  for scoped user access and `a26c4dbb3d9c` for VSX helper linkage.
- **3.4 Record:** Link Mauve has prior PowerPC work in local history,
  including `73b741adb264`. The local `MAINTAINERS` entry lists
  Christophe Leroy as a PowerPC reviewer and Madhavan Srinivasan as
  maintainer. [PowerPC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:15018)
- **3.5 Record:** The companion patch accounts for one context mismatch.
  `git apply -C2` applied both fix hunks to an isolated copy of v7.3.6,
  and both word sizes compiled. The guard conversion is unnecessary for
  this backport.

## Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the patch by patch ID and found v1
  and v2. On v1, Leroy independently observed the `W=1` condition and
  requested `CONFIG_PPC64` and a shared declaration. V2 incorporated all
  three points. He reviewed both patches. No NAK or stable nomination
  appeared in the recovered discussion. [V1
  review](https://lore.kernel.org/linuxppc-
  dev/c48b748a-67d9-4fd4-b516-c54d2cf70704@kernel.org/) · [V2
  review](https://lore.kernel.org/linuxppc-
  dev/3c39b0e5-8265-4d39-ab39-196ccf560a05@kernel.org/)
- **4.2 Record:** `b4 dig -w` confirmed that Srinivasan, Leroy, Michael
  Ellerman, Nicholas Piggin, `linuxppc-dev`, and LKML were among the
  recipients. Leroy supplied the recorded review.
- **4.3 Record:** The author supplied the compiler output, and Leroy
  confirmed the warning condition on his build. The number of affected
  users is unknown.
- **4.4 Record:** Patch 1/2 changed 51 guard lines in each direction.
  Patch 2/2 contains the build fix. The isolated build verified that the
  smaller change suffices here. [Series cover
  letter](https://lore.kernel.org/linuxppc-
  dev/20260730065007.964703-1-linkmauve@linkmauve.fr/)
- **4.5 Record:** The global archive search recovered the submission and
  review threads. Stable-specific archive requests returned errors, so
  any separate stable-list discussion remains **unverified** and carries
  no weight in the decision.

## Phase 5 — Code semantics

- **5.1 Record:** `analyse_instr()` is the only modified function.
- **5.2 Record:** The direct PowerPC callers are `fix_alignment()`,
  `wp_get_instr_detail()`, `mce_find_instr_ea_and_phys()`,
  `can_optimize()`, `kvmppc_emulate_loadstore()`, `emulate_step()`, and
  the test helper `emulate_compute_instr()`.
- **5.3 Record:** The relevant helpers are `ppc_inst_val()`,
  `ppc_inst_primary_opcode()`, and `ppc_inst_suffix()` for decoding, and
  `mlsd_8lsd_ea()` for a 64-bit consumer of `suffix`. The multiply-add
  cases read `regs->gpr[rc]`.
- **5.4 Record:** One verified runtime chain is `alignment_exception()`
  → `fix_alignment()` → `analyse_instr()`. It can decode a userspace
  instruction. The reported failure occurs earlier, when Kbuild compiles
  the unconditional `sstep.o` target. [Alignment
  handler](/home/sasha/linux-cve/arch/powerpc/kernel/align.c:292) ·
  [Kbuild target](/home/sasha/linux-cve/arch/powerpc/lib/Makefile:67)
- **5.5 Record:** The neighboring `suffixopcode`, `prefixtype`, and
  `prefix_r` declarations already use `CONFIG_PPC64`. The patch follows
  that local pattern.

## Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The local declarations are at lines 1346 and 1350, and
  the unconditional assignments are at lines 1354 and 1472. [Local
  decoder](/home/sasha/linux-cve/arch/powerpc/lib/sstep.c:1346)
- **6.2 Record:** Plain `git apply --check` failed on the second hunk
  because the following context says `#ifdef __powerpc64__` locally and
  `#ifdef CONFIG_PPC64` upstream. `git apply -C2 --check` succeeded. I
  inspected the applied diff and verified that it retained the local
  guard and made exactly the intended edits.
- **6.3 Record:** File history and a warning-specific commit search
  found no equivalent fix. The unmodified checkout reproduced both
  errors.

## Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL by architecture scope.** The affected
  code is the PowerPC instruction decoder. Its object is built
  unconditionally within the PowerPC library.
- **7.2 Record:** The local PowerPC history is active. Its most recent
  20 entries include interrupt, ftrace, BPF, and KASAN fixes. The unused
  assignments have separate, older origins verified by blame.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is builders of 32-bit PowerPC
  kernels with extra warnings and fatal warning handling.
- **8.2 Record:** On `pmac32_defconfig`, `W=1` alone reproduced the
  failure. That configuration enables `CONFIG_PPC_WERROR`, which adds
  architecture-local `-Werror` even with global `CONFIG_WERROR`
  disabled. No runtime action or timing condition is involved. [PowerPC
  warning policy](/home/sasha/linux-cve/arch/powerpc/Kbuild:2) · [W=1
  handling](/home/sasha/linux-cve/scripts/Makefile.warn:111)
- **8.3 Record:** **MEDIUM severity overall.** The compiler cannot
  produce a required object under the affected settings, blocking that
  kernel build. The demonstrated impact is build availability.
- **8.4 Record:** The benefit is high for affected builders and the
  regression risk is low. Both patched object builds passed. PPC64
  disassembly and relocations matched the baseline exactly. PPC32
  disassembly differed even in a same-flags comparison, so the PPC32
  correctness assessment rests on the verified dead assignments and
  successful compilation. Runtime behavior was not tested.

## Phase 9 — Decision

- **9.1 Record:** The evidence for backporting is the independently
  confirmed build condition, exact local reproduction, narrow source
  change, subsystem review, and successful patched builds. The limiting
  factors are the strict-warning trigger and the minor context
  adjustment. Wider deployment impact and separate stable-list
  discussion are unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:9)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | All consumers are 64-bit-only.
  Both patched object builds passed. |
  | Real bug affecting users | PASS | GCC reproduced both reported
  errors on local PPC32. |
  | Important issue | PASS | A required object fails to build. The
  stable rules explicitly include build errors. |
  | Small and contained | PASS | One function, one file, +7/−2. |
  | No new feature or API | PASS | Only local declarations and
  assignments change. |
  | Applicable to the local tree | PASS | Tested with a context-only
  adjustment and no companion commit. |

- **9.3 Record:** The applicable exception is a **build fix**.
- **9.4 Record:** Backport the two guard hunks to v7.3.6. The broader
  guard conversion adds no required functionality for this fix.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the project-memory location, checkout identity, Makefile
version, and upstream commit message. The matching project had no memory
directory. The initial sandbox launch failed because `/tmp` had
exhausted its inodes. Subsequent checkout checks succeeded. |
| 2 | Read the upstream diff and `--numstat`, mapped each variable use
to its preprocessor guard, and inspected both accessor implementations.
Confirmed two hunks and no PPC32 consumer. |
| 3 | Ran bounded blame, inspected the introducing diffs, checked
release and `HEAD` ancestry with `merge-base --is-ancestor`, and
searched file, author, and function history by path. Confirmed both
origins and the companion commit’s absence. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, read the recovered reviews,
and searched by subject, author, and diagnostic. Direct web fetches
failed, but `b4` recovered both revisions. The separate stable archive
search remained inconclusive. |
| 5 | Used source searches and manual call tracing because semcode was
unavailable. Verified the seven direct PowerPC callers, representative
runtime chain, helper behavior, sibling guards, and unconditional object
selection. |
| 6 | Matched the isolated source checksum to `HEAD`, checked default
and reduced-context application, and inspected the resulting diff.
Initial isolated builds lacked host-tool and preparation inputs.
Supplying them from the same release allowed the tests to reach
`sstep.c`. |
| 7 | Read `MAINTAINERS` and the latest 20 path-limited PowerPC history
entries to verify roles and subsystem activity. |
| 8 | Cross-built `arch/powerpc/lib/sstep.o` with GCC 15.2 using
`pmac32_defconfig` and `ppc64_defconfig`. Strict results before/after
were **fail/pass on PPC32** and **pass/pass on PPC64**. Checked
architecture warning flags, repeated the PPC32 control with only this
diagnostic demoted, and compared `objdump -dr` output. |
| 9 | Checked the local stable rules against the observed results.
Removed the disposable build files and verified the checkout’s `sstep.c`
still matched `HEAD`. Full kernel links and boots were outside the
object-build test. |

**YES**

 arch/powerpc/lib/sstep.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/arch/powerpc/lib/sstep.c b/arch/powerpc/lib/sstep.c
index f0d6aa657c1ac..971a00d6a07f6 100644
--- a/arch/powerpc/lib/sstep.c
+++ b/arch/powerpc/lib/sstep.c
@@ -1342,16 +1342,19 @@ int analyse_instr(struct instruction_op *op, const struct pt_regs *regs,
 {
 #ifdef CONFIG_PPC64
 	unsigned int suffixopcode, prefixtype, prefix_r;
+	unsigned int rc, suffix;
 #endif
-	unsigned int opcode, ra, rb, rc, rd, spr, u;
+	unsigned int opcode, ra, rb, rd, spr, u;
 	unsigned long int imm;
 	unsigned long int val, val2;
 	unsigned int mb, me, sh;
-	unsigned int word, suffix;
+	unsigned int word;
 	long ival;
 
 	word = ppc_inst_val(instr);
+#ifdef CONFIG_PPC64
 	suffix = ppc_inst_suffix(instr);
+#endif
 
 	op->type = COMPUTE;
 
@@ -1469,7 +1472,9 @@ int analyse_instr(struct instruction_op *op, const struct pt_regs *regs,
 	rd = (word >> 21) & 0x1f;
 	ra = (word >> 16) & 0x1f;
 	rb = (word >> 11) & 0x1f;
+#ifdef CONFIG_PPC64
 	rc = (word >> 6) & 0x1f;
+#endif
 
 	switch (opcode) {
 #ifdef __powerpc64__
-- 
2.53.0

