Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874402;
	b=c2tSYfvbzBKayonXmHchmiOYdAJ0QodCWjlM8zh5HHTlV/4w16OSMjMi/8OxSsv1qdDa
	 vlWxC4kASOgF99AOX6KQoCV2U3oTkf62Aw5M2rCoEZWu3/MPEjntC5xUqQgdwYLjWj9kw
	 FsmZDTeLfD7KAna1XpmCHBdaBlhCGKhsvZWvyASYvwhH/uZhSMtKB+N5zw/CF5wQtgUlG
	 Ri9RB77/lPbS+FNXzRe0V/aFn05i/Oiyju7hNf3Pf/6RNR4XNRIPk93c5Rvwji48cM8Dt
	 9lO9stWGa5fWn/2hrEj8hjrh6lCC1Clugi8GnT0hWsuMyQ3OieHHwVFRYhXPJ8BQfzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874402;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=iHj+zEhBSc+xm4CmJRJxvLZqb1G/nfoGctOpUXDUpIU=;
	b=LaGYYbWyuJJ6fpfwlG3yhlAOuTjpa2Bo7YzELk2korHwhyrnfHKjUDEbQ+kmYP+TM7xN
	 +8Jk0WHza6TZQ7s7NkZwO/fp9cUe4Zw4jju/qbxNKgf8qwO6h3yjWkYOPrc228fFg/oJD
	 gKgGLLVSLJV3Ib441tXSZYAUhyc1Vo7zDEXap+hKhgVtoQ1LebMpAwHm0G2dnHyH0njeQ
	 3bCVKFIJgEZKgix75rPEveYLanN1rsvlSEd8z+esogIC9wpd5JFZlvt2iAvGfDjpD8aOY
	 idZrGFSeQ9cfe0HKhURNyS/86I6KdMBiiyCHZMgObUy3DW0FIkX6TaKCX+07FYzjjxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6rD98bI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBED1609F199;
	Mon, 21 Dec 2026 17:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i6rD98bI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0416F1F000DC;
	Mon, 21 Dec 2026 17:33:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874401;
	bh=iHj+zEhBSc+xm4CmJRJxvLZqb1G/nfoGctOpUXDUpIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6rD98bIWkGwKn6CC6Qnm9h0WyLqulMnF/+PK4tbTX2uTPf5JMqMuBEuiRyGkfPFg
	 oVTFwACocHmjUl0KZS4/RkzDI8/RltrVQsYkvgXqZb+xOKn+vQ0iZII926ZNhSBqs3
	 C+bOudh3aoUocOYjbHOmXr10+pv5CgdsnSojOnk5MWm58OJtwXrX33pGYs3kIMiNS0
	 2x8RzwvFHI+VHT3rsdc2joD9XpfvTimTIStWvvcSv1KpNVI0JuFRXSN+0vPKHX75c8
	 b6DAaHGNR43M7uoWYOzN1mJeNiRz/Naf2cECzPCgnuqK3gvTslo9O+OAiWwPdJpKxm
	 xXhr56sp0KOAQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mykyta Yatsenko <yatsenko@meta.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	yoshfuji@linux-ipv6.org,
	dsahern@kernel.org,
	andrii@kernel.org,
	tglx@linutronix.de,
	mingo@redhat.com,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] bpf: Size backward jumps by the insns they jump over
Date: Mon, 21 Dec 2026 11:59:16 -0500
Message-ID: <20261221171316.1184659-641-sashal@kernel.org>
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

From: Mykyta Yatsenko <yatsenko@meta.com>

[ Upstream commit ebf0ab370bcdcd17f4faa204e1d2cc8e817ca6b1 ]

A backward jump is sized from its target's current-pass address and its
own previous-pass address, so it can grow while other jumps shrink. Two
passes may then give the same image length with jumps still changing,
which ends in "bpf_jit: fatal error", and a jump growing in a padding
pass ends in "unexpected jmp_cond padding".

Shift the jump's previous-pass address by how far the current pass has
moved it, so a backward jump is sized by the insns it jumps over, like
a forward one. Also start every insn at BPF_MAX_INSN_SIZE instead of 64,
so none can grow in the first pass. Then no insn grows from one pass to
the next, and a repeated image length means nothing moved. The 123
limit on imm8 offsets worked around that growth and is dropped. The
ja -1 special case is subsumed, such a jump is now imm8 from the first
pass.

Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Daniel Borkmann <daniel@iogearbox.net>
Link: https://patch.msgid.link/20261022-jit_size_fix-v2-1-4bee6921b218@meta.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for 7.3.6: this is a real x86-64 BPF JIT bug in this
tree, and the patch fixes it. On unpatched 7.3.6 the upstream selftest
program fails to load; with the patch it loads and runs correctly.
`lib/test_bpf` gives identical results with and without the patch.

## Phase 1: Commit message

**1.1 Subject.** Record: subsystem `bpf` (x86-64 JIT); verb "Size". It
is a hidden fix: it corrects how backward jumps are sized so the JIT
passes converge.

**1.2 Tags.** Record:
- Suggested-by: Alexei Starovoitov (BPF maintainer).
- Signed-off-by: Mykyta Yatsenko (author), then Alexei (applier).
- Acked-by: Daniel Borkmann (BPF maintainer).
- Link: patch.msgid.link/20261022-jit_size_fix-v2-1-…
- No Fixes:, Reported-by:, or Cc: stable.

**1.3 Body.** Record:
- **Bug:** a backward jump is sized from its target's current-pass
  address and its own previous-pass address. That lets it grow while
  other jumps shrink.
- **Symptoms:**
  - Two passes can give the same image length while jumps are still
    changing. The image pass then fails with "bpf_jit: fatal error".
  - A jump that grows during a padding pass fails with "unexpected
    jmp_cond padding".
- **User impact:** the program fails to load (-ENOTSUPP when the JIT is
  required). The cover letter says CI hit it with `cgroup_tcp_skb` after
  an unrelated layout change.

**1.4 Hidden fix?** Record: yes. It removes the root cause behind two
earlier workarounds: the `ja -1` special case from 1612a981b766 (v4.17)
and the 123-byte imm8 limit from c8831bdbfbab (v6.12, added for a sched-
ext program).

## Phase 2: Diff analysis

**2.1 Inventory.** Record: one file, `arch/x86/net/bpf_jit_comp.c`,
+31/−78. Touches `is_imm8_jmp_offset()` (removed), new `jmp_distance()`,
`do_jit()` and `bpf_int_jit_compile()`. A single-file, surgical change.

**2.2 Hunks, before → after.** Record:
- **`moved`:** after each insn, `moved = addrs[i] - proglen` records how
  far back this pass shifted the next insn.
- **Backward jumps:** sized by `jmp_distance()` as current-pass target
  minus (current start + own previous size). That covers only the insns
  jumped over.
- **Exit-to-cleanup jump:** this backward jump also gets `+ moved`.
- **Initial estimate:** 128 bytes per insn (`BPF_MAX_INSN_SIZE`) instead
  of 64, so no insn can grow in pass 1.
- **Removed:** the 123 imm8 cap and the `ja -1` special case (both
  subsumed).

**2.3 Mechanism.** Record: a logic/convergence bug. With per-insn sizes
non-increasing between passes, the same length twice really means
nothing moved, and padding passes never see growth.

**2.4 Quality.** Record:
- I checked the `moved` arithmetic by hand.
- In the final pass `moved` is 0, so the emitted offsets equal the old
  formula.
- The existing `proglen + ilen != addrs[i]` check still fails safe on
  any mismatch.
- The existing `ilen > BPF_MAX_INSN_SIZE` check (local line 2985)
  guarantees the 128-byte starting estimate is an upper bound.
- Regression risk: it affects the layout of every x86-64 JIT image.
  Offsets 124–127 can now use imm8, and pass counts may change. Once
  padding starts at pass 15 the image can no longer change size, so
  convergence within MAX_PASSES=20 is guaranteed. Previously growth in a
  padding pass could abort the load.

## Phase 3: Git history

**3.1 Blame.** Record: the sizing logic dates back to early x86-64 JIT
code. The 123 workaround is c8831bdbfbab (v6.12) and the `ja -1` case is
1612a981b766 (v4.17). Both are in this tree.

**3.2 Fixes: tag.** Record: none. The predecessor workarounds above are
present in 7.3.

**3.3 Related history.** Record: only two commits touch this file in
v7.3..v7.3.6 (trampoline stack args, timed may_goto); neither is
related. Mainline has nothing touching this file between ebf0ab370bcdc
and v7.4-rc5 that references it.

**3.4 Author.** Record: Mykyta Yatsenko is a regular BPF contributor at
Meta. The design came from Alexei (v1 review).

**3.5 Dependencies.** Record: none. The selftest companion a938f51d3522
targets `jit_insns.c`, which does not exist in 7.3; it isn't needed for
the fix.

## Phase 4: Mailing list

**4.1 Thread.** Record: `b4 dig -a` finds v1 "Stop JIT passes only when
no insn moves" (2026-10-21) and v2 (2026-10-22). On v1, Alexei asked for
this approach ("It's the third time it bites us"). The applied patch is
v2. It went to **bpf.git master (the fixes tree)**, not bpf-next.

**4.2 Reviewers.** Record: Daniel Borkmann acked both patches. His only
nit was the subject prefix. The bpf CI bot's comment concerned only the
selftest.

**4.3 Bug report.** Record: no external report beyond CI. On 2026-10-29,
Shang En Sim asked on the thread for stable inclusion, after reproducing
the failure on 6.18.59 (errno 524, "bpf_jit: fatal error"). That mail
went to the bpf/netdev lists only, not stable@; there are no replies.

**4.4 Series.** Record: two patches, fix plus selftest. The fix stands
alone.

**4.5 Stable list.** Record: lei searches of stable@ for the SHA and
subject found nothing.

## Phase 5: Semantic analysis

**5.1 Functions.** Record: `do_jit()`, `bpf_int_jit_compile()`, new
`jmp_distance()`.

**5.2 Callers.** Record: `bpf_int_jit_compile()` runs for every BPF
program loaded on x86-64. That includes eBPF via `bpf(BPF_PROG_LOAD)`
and classic BPF (socket filters, seccomp).

**5.3 Callees.** Record: no new calls; the change is arithmetic on
`addrs[]`.

**5.4 Reachability.** Record: reached by loading any program whose jump
layout triggers the oscillation. I triggered it from userspace on 7.3.6
(below).

**5.5 Similar sites.** Record: in 7.3, the only jumps sized from
`addrs[]` across BPF insns are the three patched sites. Every other
`EMIT2(0xEB/Jcc)` uses a fixed in-insn offset.

## Phase 6: This tree (v7.3.6)

**6.1 Code present?** Record: yes. `is_imm8_jmp_offset`, `proglen +=
64`, the `ja -1` case and identical `MAX_PASSES`/`PADDING_PASSES` are
all there. **Reproduced**: the selftest program fails here with errno
524 and "bpf_jit: fatal error".

**6.2 Backport difficulty.** Record: `git apply` fails on context.
`patch -p1` applies all 10 hunks, three with fuzz (`__LOAD_TCC_PTR`
body, the `arena_vm_start` declaration, exit-case context). The
resulting diff is identical in content to mainline. It compiles cleanly
with W=1.

**6.3 Already fixed here?** Record: no; only the older workarounds are
present.

## Phase 7: Subsystem

**7.1 Criticality.** Record: BPF x86-64 JIT. IMPORTANT, bordering on
core: every x86-64 BPF user goes through it.

**7.2 Activity.** Record: very active; many jit commits in 7.4.

## Phase 8: Impact and risk

**8.1 Who is affected.** Record: all x86-64 BPF users whose programs hit
the layout. Large or complex programs (sched-ext, cgroup progs) are more
likely to.

**8.2 Trigger.** Record: deterministic for a given program layout, so a
program that fails always fails. Not timing-dependent.

**8.3 Failure mode.** Record: a valid program fails to load. That is
fatal whenever the JIT is mandatory (JIT_ALWAYS_ON, kfuncs, subprogs,
arena). Severity MEDIUM-HIGH: no crash, but a functional failure with no
workaround short of changing the program.

**8.4 Risk vs. benefit.** Record: benefit is moderate to high. Risk is
low to medium. The change is small, only alters jump sizing, fails safe
through the existing addrs check, and test_bpf results are identical.
The ratio favours backporting.

## Phase 9: Synthesis

**9.1 Evidence.**
- **For:**
  - Real, reproducible load failure on this tree.
  - Root-cause fix requested by the maintainer, acked by a second
    maintainer.
  - Routed through the bpf fixes tree.
  - A third party asked for stable after reproducing it.
  - In mainline since v7.4-rc1 with no follow-up fixes through v7.4-rc5.
- **Against:**
  - Changes JIT layout globally.
  - Needs fuzz to apply.
- **Unresolved:** I did not run the full BPF selftest suite, only
  `lib/test_bpf` and the reproducer.

**9.2 Stable rules.**
1. Obviously correct and tested: PASS. The arithmetic checks out, and
   it's tested by me plus upstream CI.
2. Fixes a real bug: PASS (reproduced).
3. Important issue: PASS. Valid programs are rejected and the JIT has no
   other path.
4. Small and contained: PASS (+31/−78, one file).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS with fuzz (context only).

**9.3 Exception category.** Record: none applies.

**9.4 Decision.** Record: YES. Convergence becomes guaranteed and both
fatal-error paths go away. The worst case for a mis-sized jump remains a
failed load, not bad code.

## Verification

- [Phase 1] `git show ebf0ab370bcdc`: tags as listed. Applied by Alexei;
  Acked-by Daniel Borkmann; no Fixes/Reported-by.
- [Phase 3] `git log -S`: `is_imm8_jmp_offset` comes from c8831bdbfbab
  (in v6.12-rc1), `jmp_offset = -2` from 1612a981b766 (v4.17 cycle).
  Both are in HEAD.
- [Phase 3] `git log ebf0ab370bcdc..origin/master --
  arch/x86/net/bpf_jit_comp.c` plus a `--grep` for the SHA: no follow-up
  fix.
- [Phase 3] `git merge-base --is-ancestor`: the commit is in v7.4-rc1
  and not in HEAD.
- [Phase 4] `b4 dig -a`: v1 → v2; applied version is v2. `b4 dig -m` and
  `b4 mbox` of v1: Alexei's redesign request, Daniel's acks, the pwbot
  note "applied to bpf/bpf.git (master)", and Shang En Sim's stable
  request (Message-ID 20261029222340.870378-1-sim@shangen.org, To
  ast/daniel, no stable@).
- [Phase 4] lei searches of lore for the SHA, and of stable@ for
  SHA/subject: no other discussion.
- [Phase 5] grep of `addrs[` and jump emitters in the patched local
  file: only the three patched sites size jumps across insns.
- [Phase 6] `git describe HEAD`: v7.3.6. `patch -p1 --dry-run`: all
  hunks apply, three with fuzz; the diff of the result is identical in
  content to upstream.
- [Phase 6] Scratch detached worktree under ~/build, x86_64 defconfig
  plus BPF_JIT: `make W=1 arch/x86/net/bpf_jit_comp.o` produced no
  warnings.
- [Phase 6] Built both kernels (BPF_JIT_ALWAYS_ON) and booted each in
  qemu/KVM with a static loader for the a938f51d3522 program:
  - **Unpatched:** `load FAILED errno=524`, "bpf_jit: fatal error".
  - **Patched:** `load OK jited_len=189`, test run gives res=11
    (expected 11).
- [Phase 8] `lib/test_bpf.ko` on both kernels: 1061 passed, 0 failed,
  1049/1049 JIT'ed; tail calls 10/10; skb_segment 2/2. Identical before
  and after.
- Cleanup: removed the scratch worktree, the build output and
  /tmp/bpfjit-chk. The reproducer source and boot logs remain in
  /home/sasha/build/bpfjit-repro.
- UNVERIFIED: BPF selftests (`test_progs`/`test_verifier`) were not run
  on the patched 7.3 kernel.

**YES**

 arch/x86/net/bpf_jit_comp.c | 109 ++++++++++--------------------------
 1 file changed, 31 insertions(+), 78 deletions(-)

diff --git a/arch/x86/net/bpf_jit_comp.c b/arch/x86/net/bpf_jit_comp.c
index 0b95d84259cc5..dc2bdbfc7fc45 100644
--- a/arch/x86/net/bpf_jit_comp.c
+++ b/arch/x86/net/bpf_jit_comp.c
@@ -69,56 +69,6 @@ static bool is_imm8(int value)
 	return value <= 127 && value >= -128;
 }
 
-/*
- * Let us limit the positive offset to be <= 123.
- * This is to ensure eventual jit convergence For the following patterns:
- * ...
- * pass4, final_proglen=4391:
- *   ...
- *   20e:    48 85 ff                test   rdi,rdi
- *   211:    74 7d                   je     0x290
- *   213:    48 8b 77 00             mov    rsi,QWORD PTR [rdi+0x0]
- *   ...
- *   289:    48 85 ff                test   rdi,rdi
- *   28c:    74 17                   je     0x2a5
- *   28e:    e9 7f ff ff ff          jmp    0x212
- *   293:    bf 03 00 00 00          mov    edi,0x3
- * Note that insn at 0x211 is 2-byte cond jump insn for offset 0x7d (-125)
- * and insn at 0x28e is 5-byte jmp insn with offset -129.
- *
- * pass5, final_proglen=4392:
- *   ...
- *   20e:    48 85 ff                test   rdi,rdi
- *   211:    0f 84 80 00 00 00       je     0x297
- *   217:    48 8b 77 00             mov    rsi,QWORD PTR [rdi+0x0]
- *   ...
- *   28d:    48 85 ff                test   rdi,rdi
- *   290:    74 1a                   je     0x2ac
- *   292:    eb 84                   jmp    0x218
- *   294:    bf 03 00 00 00          mov    edi,0x3
- * Note that insn at 0x211 is 6-byte cond jump insn now since its offset
- * becomes 0x80 based on previous round (0x293 - 0x213 = 0x80).
- * At the same time, insn at 0x292 is a 2-byte insn since its offset is
- * -124.
- *
- * pass6 will repeat the same code as in pass4 and this will prevent
- * eventual convergence.
- *
- * To fix this issue, we need to break je (2->6 bytes) <-> jmp (5->2 bytes)
- * cycle in the above. In the above example je offset <= 0x7c should work.
- *
- * For other cases, je <-> je needs offset <= 0x7b to avoid no convergence
- * issue. For jmp <-> je and jmp <-> jmp cases, jmp offset <= 0x7c should
- * avoid no convergence issue.
- *
- * Overall, let us limit the positive offset for 8bit cond/uncond jmp insn
- * to maximum 123 (0x7b). This way, the jit pass can eventually converge.
- */
-static bool is_imm8_jmp_offset(int value)
-{
-	return value <= 123 && value >= -128;
-}
-
 static bool is_simm32(s64 value)
 {
 	return value == (s64)(s32)value;
@@ -1631,6 +1581,17 @@ static void emit_priv_frame_ptr(u8 **pprog, void __percpu *priv_frame_ptr)
 
 #define INSN_SZ_DIFF (((addrs[i] - addrs[i - 1]) - (prog - temp)))
 
+/*
+ * addrs[] below i are from this pass, addrs[i] and above are from the previous
+ * one. 'moved' is how far back this pass moved the start of the current insn.
+ * With it a jump in either direction is sized by the insns it jumps over, plus
+ * its own previous size for a backward jump, none of which grow.
+ */
+static int jmp_distance(const int *addrs, int i, int off, int moved)
+{
+	return addrs[i + off] - addrs[i] + (off < 0 ? moved : 0);
+}
+
 #define __LOAD_TCC_PTR(off)			\
 	EMIT3_off32(0x48, 0x8B, 0x85, off)
 /* mov rax, qword ptr [rbp - rounded_stack_depth - 16] */
@@ -1741,7 +1702,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	u64 arena_vm_start, user_vm_start;
 	void __percpu *priv_stack_ptr;
 	int i, excnt = 0;
-	int ilen, proglen = 0;
+	int ilen, moved, proglen = 0;
 	u8 *ip, *prog = temp;
 	u32 stack_depth;
 	int callee_saved_size;
@@ -1859,6 +1820,7 @@ static int do_jit(struct bpf_verifier_env *env, struct bpf_prog *bpf_prog, int *
 	if (rw_image)
 		memcpy(rw_image + proglen, temp, ilen);
 	proglen += ilen;
+	moved = addrs[0] - proglen;
 	addrs[0] = proglen;
 	prog = temp;
 
@@ -2830,8 +2792,8 @@ st:			insn_off = insn->off;
 			default: /* to silence GCC warning */
 				return -EFAULT;
 			}
-			jmp_offset = addrs[i + insn->off] - addrs[i];
-			if (is_imm8_jmp_offset(jmp_offset)) {
+			jmp_offset = jmp_distance(addrs, i, insn->off, moved);
+			if (is_imm8(jmp_offset)) {
 				if (jmp_padding) {
 					/* To keep the jmp_offset valid, the extra bytes are
 					 * padded before the jump insn, so we subtract the
@@ -2871,23 +2833,10 @@ st:			insn_off = insn->off;
 			break;
 		case BPF_JMP | BPF_JA:
 		case BPF_JMP32 | BPF_JA:
-			if (BPF_CLASS(insn->code) == BPF_JMP) {
-				if (insn->off == -1)
-					/* -1 jmp instructions will always jump
-					 * backwards two bytes. Explicitly handling
-					 * this case avoids wasting too many passes
-					 * when there are long sequences of replaced
-					 * dead code.
-					 */
-					jmp_offset = -2;
-				else
-					jmp_offset = addrs[i + insn->off] - addrs[i];
-			} else {
-				if (insn->imm == -1)
-					jmp_offset = -2;
-				else
-					jmp_offset = addrs[i + insn->imm] - addrs[i];
-			}
+			if (BPF_CLASS(insn->code) == BPF_JMP)
+				jmp_offset = jmp_distance(addrs, i, insn->off, moved);
+			else
+				jmp_offset = jmp_distance(addrs, i, insn->imm, moved);
 
 			if (!jmp_offset) {
 				/*
@@ -2916,7 +2865,7 @@ st:			insn_off = insn->off;
 				break;
 			}
 emit_jmp:
-			if (is_imm8_jmp_offset(jmp_offset)) {
+			if (is_imm8(jmp_offset)) {
 				if (jmp_padding) {
 					/* To avoid breaking jmp_offset, the extra bytes
 					 * are padded before the actual jmp insn, so
@@ -2949,7 +2898,7 @@ st:			insn_off = insn->off;
 
 		case BPF_JMP | BPF_EXIT:
 			if (seen_exit) {
-				jmp_offset = ctx->cleanup_addr - addrs[i];
+				jmp_offset = ctx->cleanup_addr - addrs[i] + moved;
 				goto emit_jmp;
 			}
 			seen_exit = true;
@@ -3010,6 +2959,7 @@ st:			insn_off = insn->off;
 			memcpy(rw_image + proglen, temp, ilen);
 		}
 		proglen += ilen;
+		moved = addrs[i] - proglen;
 		addrs[i] = proglen;
 		prog = temp;
 	}
@@ -4051,20 +4001,23 @@ struct bpf_prog *bpf_int_jit_compile(struct bpf_verifier_env *env, struct bpf_pr
 
 	/*
 	 * Before first pass, make a rough estimation of addrs[]
-	 * each BPF instruction is translated to less than 64 bytes
+	 * each BPF instruction is translated to at most BPF_MAX_INSN_SIZE
+	 * bytes, so no insn grows in the first pass
 	 */
 	for (proglen = 0, i = 0; i <= prog->len; i++) {
-		proglen += 64;
+		proglen += BPF_MAX_INSN_SIZE;
 		addrs[i] = proglen;
 	}
 	ctx.cleanup_addr = proglen;
 skip_init_addrs:
 
 	/*
-	 * JITed image shrinks with every pass and the loop iterates
-	 * until the image stops shrinking. Very large BPF programs
-	 * may converge on the last pass. In such case do one more
-	 * pass to emit the final image.
+	 * Jumps are sized by the insns they jump over, which start at
+	 * their maximum size, so no insn grows from one pass to the
+	 * next. The loop iterates until the image stops shrinking, at
+	 * which point no insn has moved. Very large BPF programs may
+	 * converge on the last pass. In such case do one more pass to
+	 * emit the final image.
 	 */
 	for (pass = 0; pass < MAX_PASSES || image; pass++) {
 		if (!padding && pass >= PADDING_PASSES)
-- 
2.53.0

