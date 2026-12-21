Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874235;
	b=iBTqjyabb3g7I8KxYBaRTIIEuCuDb7KO2bsFBfCUNZau0V7XM75EJ4ijeALDax5zBLtu
	 iAD3DwR4Z9QFC/kTYXSCJgP9VLQzz6nifkWg5YLOrMoeb/i8RUgV6FXjD5GpshkQarGH6
	 LPMBD26WYfHsEajsOc5EFfaOPycvJ4ohrwtVpDychbqKWz7XRyzHMt4NLrkY+Mo+M84Z6
	 nQtCES3H70oOLpYPwK9KoMdhIxUqaSb/hrxkv9FsqpTPWp1tvSB/gV/Puw28aaDAM9Gcp
	 k7bGTs6iMT6i7HCi3Ec77+id+EyWQ5e9rzOrlgU74pQorb2j6oTD8BaOU+Sdci7ZoNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ls5PgnvSK8D8Yv72JL/C8Ehhym4zkWeuh3vnw04r4gY=;
	b=EdnaLYvPguRFNybYB66k5VtcG9VxdseuTJb22v2zQ3dQkwGtFgzGYmdVyzjyv5DZ5b+p
	 D0tMUZS29x8if8suyRdvJn79sVheA1CROqk7wWFpNPfhV2GFnmrpIx1GUDJSnItIinhk2
	 kREsmu9Vj8qpszjT0n0UZMFIdmgyQ2T181whTvuPcgQBrLcCednylejRK3a4CGZWdvmJp
	 ISmoGq32PMkOp8DEV/HApgbF39QNUxqtO7SLsDefaBfFhStR/HjvAuvFsciJ3wmhMK76b
	 t/7C/oSDFsKI641saJnSmyhSkHsbNK1obqJsdjOmaRJFbtlOtcHNtzsNtJGPUICJvJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvVP2Ztx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBCA6097307;
	Mon, 21 Dec 2026 17:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvVP2Ztx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EBCE1F000DC;
	Mon, 21 Dec 2026 17:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874235;
	bh=ls5PgnvSK8D8Yv72JL/C8Ehhym4zkWeuh3vnw04r4gY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YvVP2ZtxDHoatw0SF+ddm8W5fArYJei2nsk0CsqMJwH/wT2aRMUD+zsjGdP/UCGoE
	 aA/sCSe1MIVGTFzJVlKlqNR/WNSsiSpZEjD24bo7iUY29yeACR6F2fQQ2a/AJz5rTf
	 tA6dP21nXNLdLbp5/vSwe41SHVHqOdC6dDxjrCqwr4PwwHrDpnrPSZQhrh5DnXnoVg
	 H576JPzyZSnCaiBFG3Qu4SyEPxSPLM5N+rpg/CijhaOg5XXPbqxudVQ6THDy4o5nBz
	 h3DhUEA20mfK5Et5nJVXXljaVL6dZ34/0jKMgusVMzDPYdw8jPcRFDHKXjzSoU+KIh
	 euvU9gKvJ3Sjg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] bpf: Keep functions with address taken when removing dead code
Date: Mon, 21 Dec 2026 11:57:49 -0500
Message-ID: <20261221171316.1184659-554-sashal@kernel.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit fb1f5ac185b76e8e27c1d857dd8b1edc8c9e5a3d ]

ld_imm64 BPF_PSEUDO_FUNC may take the address of a function that
nothing calls: the helper call that takes it as a callback is dead
code, or the prog only stores or compares the pointer. The function is
not seen by the main pass and bpf_opt_remove_dead_code() removes it,
while ld_imm64 stays and points to whatever follows. If the function
was the last one jit_subprogs() hits:

  verifier bug: No program to jit at insn 8 (subprog < 0)

Otherwise the register gets the address of the next function.

Keep the first insn of such function and make it a trap like
sanitize_dead_code() does, so the address stays valid and unique.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20260924031042.1690890-4-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fb1f5ac185b76` to the checked-out Linux 7.3.6 tree.** Its
verifier can delete a subprogram while retaining a live reference to its
address. The JIT can then reject a valid program with `-EFAULT` or
assign the address of a different function. The patch preserves one
instruction per affected function, applies cleanly, and works
independently of the `callx` feature in the same series.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `bpf` · `Keep` · Preserve the identity of address-taken
functions during dead-code removal. |
| 1.2 Tags | `Signed-off-by: Alexei Starovoitov <ast@kernel.org>` and
`Link:` to the [original submission](https://patch.msgid.link/2026092403
1042.1690890-4-alexei.starovoitov@gmail.com). These are the complete
trailers. |
| 1.3 Body | A live `BPF_PSEUDO_FUNC` load can refer to a function whose
callback invocation is dead, or whose address is only stored or
compared. The author reports a verifier diagnostic when the deleted
function was last and incorrect address resolution when another function
follows. The message specifies no affected release. |
| 1.4 Hidden fix | The subject uses “Keep,” but the body identifies a
specific correctness failure. Function identity remains observable even
when the function body never executes. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `kernel/bpf/fixups.c`, with 29 insertions
and zero deletions. The single hunk adds `keep_funcs_with_addr_taken()`
and calls it from `bpf_opt_remove_dead_code()`. |
| 2.2 Before and after | Previously, the load-time removal pass deleted
every contiguous run of unseen instructions. The new pre-pass finds each
seen function-address load whose target is unseen, replaces the target’s
first instruction with `JA -1`, clears `zext_dst`, and marks that
instruction seen. The removal loop can still delete the rest of the
body. |
| 2.3 Mechanism | This fixes an inconsistency between instruction
removal and address resolution. Retaining a distinct entry for each
referenced function gives the JIT an exact subprogram start to resolve
after compaction. |
| 2.4 Quality | The target offset is validated during subprogram
discovery. The trap and `zext_dst` handling match the existing
sanitizer. The subsequent NOP pass recognizes `JA 0`, so it preserves
`JA -1`. The cost is one linear scan during program load. [Local removal
and NOP passes](/home/sasha/linux-cve/kernel/bpf/fixups.c:656) · [Local
sanitizer](/home/sasha/linux-cve/kernel/bpf/verifier.c:19652) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | Blame reaches `449f08fa59dda`, which moved the code into
`fixups.c`. Blaming the preceding `verifier.c` identifies
`52875a04f4b26` as the original dead-code removal commit, first released
in v5.1. `69c087ba6225b` added `BPF_PSEUDO_FUNC` in v5.13. Both are
ancestors of this checkout. That dates the coexistence of the
mechanisms; the earliest release exhibiting this exact diagnostic
remains unverified. |
| 3.2 Fixes tag | No `Fixes:` trailer to follow. The provenance above
comes from blame, the introducing diffs, and release-tag ancestry. |
| 3.3 File history | Local commits `aacd13e1eb68f`, `1969470a530e3`, and
`4d7421b7cb529` concern deletion metadata, exception-callback numbering,
and indirect jump targets respectively. The local deletion loop still
lacks protection for a live function-address reference. |
| 3.4 Author | `MAINTAINERS` lists Alexei Starovoitov as a BPF
maintainer. His nearby series commit `f2c33a159190c` addresses a
separate stack-depth traversal bug. [BPF maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:4918) |
| 3.5 Prerequisites | Every instruction predicate, metadata field, and
trap operation used by this patch exists locally. It introduces no
dependency on indirect calls or on the preceding stack-depth fix. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID to
v2 patch 03/17. It found v1 and v2 of the series. The author’s v2 cover
letter says this fix was new in v2 and explains that the failure occurs
independently of `callx`. The retrieved 36-message thread contained no
direct reply, NAK, or stable nomination for patch 03. [Patch](https://pa
tch.msgid.link/20260924031042.1690890-4-alexei.starovoitov@gmail.com) ·
[Cover letter](https://patch.msgid.link/20260924031042.1690890-1-
alexei.starovoitov@gmail.com) |
| 4.2 Reviewers | `b4 dig -w` lists the BPF mailing list, Daniel
Borkmann, Andrii Nakryiko, Eduard Zingerman, and Kumar Kartikeya Dwivedi
among the recipients. The commit records no individual review or test
endorsement. |
| 4.3 Bug report | The `Link:` points to the patch. The author reports
the verifier failure there. I could not establish an independent
reporter or affected-user count. |
| 4.4 Series | Test commit `e9b22d50796d7` covers a dead function at the
end, one followed by another function, and a case without `callx`. The
last case expects a successful load and return value `6`. The functional
fix stands alone. [Regression tests](https://patch.msgid.link/2026092403
1042.1690890-16-alexei.starovoitov@gmail.com) |
| 4.5 Stable discussion | Stable-specific archive queries returned
access or server errors. Separate stable-list discussion remains
unverified and carries no weight in the decision. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The candidate adds `keep_funcs_with_addr_taken()` and
modifies `bpf_opt_remove_dead_code()`. |
| 5.2 Callers | `bpf_check()` calls the removal pass after successful
verification on the BPF-capable path. The new helper has one caller, the
removal pass itself. [Verifier pass ordering](/home/sasha/linux-
cve/kernel/bpf/verifier.c:21654) |
| 5.3 Callees | The helper uses `bpf_pseudo_func()` and `memcpy()`. The
existing removal path calls `verifier_remove_insns()`, which compacts
the instruction stream and adjusts subprogram starts. Later,
`jit_subprogs()` looks up an exact start and materializes the selected
function’s JIT address. [Compaction](/home/sasha/linux-
cve/kernel/bpf/core.c:519) · [JIT lookup](/home/sasha/linux-
cve/kernel/bpf/fixups.c:1158) · [Address assignment](/home/sasha/linux-
cve/kernel/bpf/fixups.c:1293) |
| 5.4 Reachability | Userspace reaches the pass through `BPF_PROG_LOAD`
→ `bpf_prog_load()` → `bpf_check()`. For a non-offloaded program
requesting JIT, `bpf_fixup_call_args()` invokes `bpf_jit_subprogs()`.
The latter calls `jit_subprogs()` when more than one subprogram remains.
This qualification matters for the reported diagnostic. [Load
dispatch](/home/sasha/linux-cve/kernel/bpf/syscall.c:6409) · [JIT
gate](/home/sasha/linux-cve/kernel/bpf/fixups.c:1409) |
| 5.5 Similar handling | `sanitize_dead_code()` already traps unseen
instructions. The privileged removal pass needs the narrower treatment
because it physically deletes those instructions. |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The affected deletion loop and downstream JIT address
lookup are both present. |
| 6.2 Application | `git apply --check --verbose` succeeded on the
upstream diff. The sole hunk matched at line 653 with a 34-line offset.
No edit or prerequisite backport was necessary. |
| 6.3 Equivalent fix | Source inspection and path-limited history found
no equivalent protection. The local guard from `374b2c5561db8` rejects
references to the main program. This candidate preserves references to
ordinary static subprograms during later compaction. [Local reference
checks](/home/sasha/linux-cve/kernel/bpf/verifier.c:17515) |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** The affected code is shared BPF
verifier and JIT infrastructure. Its impact is confined to applicable
BPF program loads. |
| 7.2 Activity | The latest 20 local commits under `kernel/bpf/` include
active verifier, fixup, and lifetime maintenance. The historical blame
establishes the age of this particular mechanism. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users loading JIT-compiled BPF programs with address-
taken static subprograms. The source supports this configuration. The
checkout’s current `.config` disables `CONFIG_BPF_SYSCALL` and
`CONFIG_BPF_JIT`. |
| 8.2 Trigger | A function-address load survives verification while the
referenced body is unseen. The trigger depends on program structure
during load. `add_subprogs()` rejects function references when the
loader fails the token-aware BPF capability check. Production frequency
is unknown. [Capability gate](/home/sasha/linux-
cve/kernel/bpf/verifier.c:2982) |
| 8.3 Severity | **MEDIUM, user-visible correctness.** A missing final
target in the multi-subprogram JIT path produces a verifier diagnostic
and a hard `-EFAULT`. A following function can instead acquire the
removed function’s identity. The evidence establishes load failure and
wrong-address behavior. |
| 8.4 Trade-off | **Clear benefit, low regression risk.** The fix
restores an observable property of valid programs. Its small load-time
cost and one retained instruction per affected function are
proportionate to that benefit. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | In favor are the author-observed failure, matching
local code, regression coverage without `callx`, focused validation, and
clean application. The costs are the extra scan and retained
instructions. Open questions are production frequency, independent
stable-list discussion, and end-to-end results on this checkout. |
| 9.2 Stable criteria | **1 PASS** — the existing trap semantics match
and the isolated helper test passed. **2 PASS** — valid program loads
and function identity are affected. **3 PASS** — hard load rejection and
incorrect JIT address resolution are material correctness failures. **4
PASS** — one file, 29 insertions. **5 PASS** — no new feature or API.
**6 PASS** — the upstream diff applies cleanly. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exceptions | None needed. This qualifies as an ordinary
correctness fix. |
| 9.4 Decision | Backport the single functional change to Linux 7.3.6. |

### Verification

- **Phase 1.** Read the full commit from the local upstream ref and
  checked its subject, body, trailers, and upstream ancestry.
- **Phase 2.** Inspected `git show --numstat`, the complete diff, and
  the local sanitizer and NOP pass. Compiled the exact proposed helper
  with the checkout’s instruction predicates and trap macro in an
  isolated fixture. All **1,248 cases passed**, each checked twice. The
  cases varied reference direction, load type, and source and target
  visibility. The first compile required a retry with the UAPI export-
  header macro.
- **Phase 3.** Ran line-limited blame on both sides of the file move,
  inspected the introducing commits, and checked release and `HEAD`
  ancestry with `git merge-base --is-ancestor`. Reviewed file-scoped and
  author-scoped history and `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the original
  thread, cover letter, and upstream test descriptions. Direct web
  retrieval failed, but b4 recovered the thread. Stable-specific
  searches remained inconclusive.
- **Phase 5.** Traced callers and callees in the local syscall,
  verifier, compaction, and JIT code. Checked target validation,
  privilege gating, subprogram-count gating, and `-EFAULT` propagation.
- **Phase 6.** Checked `HEAD`, the Makefile version, relevant files
  against `HEAD`, related local fixes, and dry-run patch application.
  Initial sandbox reads failed because `/tmp` had exhausted its inodes.
  The read-only checkout checks succeeded on retry.
- **Phase 7.** Examined the last 20 path-limited subsystem commits and
  the BPF build rules.
- **Phase 8.** Checked the local `.config`, capability check, and JIT
  error path. The helper test was host-side. I did not run an end-to-end
  BPF load on a patched 7.3.6 kernel.
- **Phase 9.** Compared the verified behavior, diff size, test evidence,
  and applicability against the checkout’s stable rules. The decision
  does not depend on an assumed crash, security impact, or stable
  nomination.

**YES**

 kernel/bpf/fixups.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
index b39e6acfd002f..d35839cd8758c 100644
--- a/kernel/bpf/fixups.c
+++ b/kernel/bpf/fixups.c
@@ -653,12 +653,41 @@ void bpf_opt_hard_wire_dead_code_branches(struct bpf_verifier_env *env)
 	}
 }
 
+/*
+ * The address of a function might be taken by the code that is not dead,
+ * while the function itself is dead code, since nothing calls it. Keep the first
+ * instruction of such function, so that the address remains valid and differs
+ * from the addresses of other functions. Make it a trap like
+ * sanitize_dead_code() does.
+ */
+static void keep_funcs_with_addr_taken(struct bpf_verifier_env *env)
+{
+	struct bpf_insn_aux_data *aux_data = env->insn_aux_data;
+	struct bpf_insn trap = BPF_JMP_IMM(BPF_JA, 0, 0, -1);
+	struct bpf_insn *insn = env->prog->insnsi;
+	int insn_cnt = env->prog->len;
+	int i, t;
+
+	for (i = 0; i < insn_cnt; i++) {
+		if (!aux_data[i].seen || !bpf_pseudo_func(insn + i))
+			continue;
+		t = i + insn[i].imm + 1;
+		if (aux_data[t].seen)
+			continue;
+		memcpy(insn + t, &trap, sizeof(trap));
+		aux_data[t].zext_dst = false;
+		aux_data[t].seen = env->pass_cnt;
+	}
+}
+
 int bpf_opt_remove_dead_code(struct bpf_verifier_env *env)
 {
 	struct bpf_insn_aux_data *aux_data = env->insn_aux_data;
 	int insn_cnt = env->prog->len;
 	int i, err;
 
+	keep_funcs_with_addr_taken(env);
+
 	for (i = 0; i < insn_cnt; i++) {
 		int j;
 
-- 
2.53.0

