Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873644;
	b=GJOGuUkk3Gh2WDw6kipjXSjFa127eNQJETc8S0cN4bmBjczqsbrdeqCgNEttu1VWXlly
	 luM8lmp0Z4daWu06icOWtJ+2iCuGC5MmkDcNeDbIrq73EuMVTdlgAOpSer+tA3enfkNl3
	 3Kjc+XZ8dXaUewzokJf0unF7/Xmj8G4c9Uo5dl2uts7tYcL22d0M8HJ81Wny/akZKouzu
	 GfqsEwdcw83oCJvqDF12h75lt/ifzTwHOxKaJ9UYjs8gCNEt54SwZzkBv9jFZ6TFM6mX2
	 2EwJtZcMslms25sTY9YfreP/a+2TaqEaDr42SF5lZzVXIfJRacg+Xz22WBVBdA+DAEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=pXleMslUq0Y5V87Bg+FTWQGy9kbIKlpyDLhSn/xQv3o=;
	b=IAtbfYWTrlmzB8HWgnS7N50Co7HrBHUhPkDCG414P2bPj1+63UrvbICifnf3FHy5EG/p
	 Wy7rk1flaVvNXjowdjdnuczGtCg+DfFFjCeTUTzI26BaTtp10BhmEm5nmPJ7QVkvKl+rA
	 PKSBcCPqdNSHdSIOCEP6dP7NSxbKfW+IKpuKxLLS7xfint5H200ggL7hSe9dyx3IKMgut
	 6ETwUxLoSHROSFDXdb4i5gz8OyE58tIQnvrintTI8lc8tZZ7luGUqJy9O/JPiYQTonDAC
	 FnCGXd317KctiPUd0v4ilAbGBPc5/flK6EWUyFI8OfFMemhvIfRlJdmAiB+4yIYM3jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krDSvZgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570B9606E13C;
	Mon, 21 Dec 2026 17:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=krDSvZgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 427D81F00AE8;
	Mon, 21 Dec 2026 17:20:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873644;
	bh=pXleMslUq0Y5V87Bg+FTWQGy9kbIKlpyDLhSn/xQv3o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=krDSvZgoT+wUjUuqXhFC7Z5mNPV+lxunyErFv1NwMbUkdXfhAEndQ7U2D1YUrl9hq
	 sxnOC7RrSZKoGZVrKB1MN0ziTFQKLIIdUg7C1daGXqTrFB5fNng78Vi6frfRgvv5Zn
	 ihCUgIkwrBtCjz8fL6PVf6utz32I+Vn4+czfdyQ+E/UkP8/uOewuG3ziE5lx/eIuqF
	 3GadRmdKYmhV/P/4ZHeSzRV3vEK/Tep/yAN3V/xdLDo6gl2qzg4ap8RUn74s/89Uge
	 xF2aCLWszPGGIhw6bnEOBMa+EXcmRosPVOroqiB4L12gvdAJY/xQgx0OlakTCMG4el
	 7bF0n5tf7+AsA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>,
	gor@linux.ibm.com,
	agordeev@linux.ibm.com,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] s390/probes: Add missing fixup for bctgr and bic
Date: Mon, 21 Dec 2026 11:52:38 -0500
Message-ID: <20261221171316.1184659-243-sashal@kernel.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit ebac476520afb06028c5e539f47badb2415cd85f ]

For the bctgr and bic instructions the probes fixup is missing.
For both instructions the instruction address must only be fixed up
if the branch is not taken. If the branch is taken the instruction
address is already correct.

Return FIXUP_BRANCH_NOT_TAKEN instead of the default FIXUP_PSW_NORMAL
to reflect that.

Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

My recommendation for 7.3.6 is **YES**. The fix is 12 lines, applies
cleanly, and stops a wild jump (a kernel crash for kprobes, a broken
process for uprobes) when a probe sits on one of these two branch
instructions and the branch is taken.

## Phase 1: Commit message

- **1.1 Subject.** Subsystem `s390/probes`. Verb "add missing fixup". It
  claims that `probe_get_fixup_type()` gives the wrong answer for
  `bctgr` and `bic`.
- **1.2 Tags.** Only `Signed-off-by: Heiko Carstens` (an S390
  ARCHITECTURE maintainer per MAINTAINERS). There are no Fixes:,
  Reported-by:, Tested-by:, Link: or Cc: stable tags. Its sibling, patch
  1/3 (cgrb opcode fix), was sent with `Fixes: 6b169ac9b434` and `Cc:
  stable`; this one was not.
- **1.3 Body.** Both instructions branch to an absolute address. If the
  branch is taken, the PSW address after single-stepping is already
  correct. Only the not-taken case needs relocating. The code fell
  through to the default `FIXUP_PSW_NORMAL`, which relocates in both
  cases.
- **1.4 Hidden fix?** It's an explicit bug fix with no symptom
  described. The symptom is a wrong PSW after the probe, so execution
  continues at the wrong address.

## Phase 2: The diff

- **2.1 Scope.** One file, `arch/s390/lib/probes.c`: +12/-4, all in
  `probe_get_fixup_type()`. Surgical.
- **2.2 Before → after.**
  - A new `case 0xb9` with sub-opcode `0x46` (`bctgr`, RRE `b946`)
    returns `FIXUP_BRANCH_NOT_TAKEN`.
  - The old `case 0xe3` (bctg only) becomes a nested switch on `insn[2]
    & 0xff`: `0x46` bctg (unchanged) and `0x47` bic (new). The case
    moves above `0xeb`, which changes nothing.
- **2.3 Mechanism (logic bug).** `resume_execution()` in kprobes.c and
  `arch_uprobe_post_xol()` in uprobes.c handle `FIXUP_PSW_NORMAL` by
  adding `(original addr - out-of-line copy addr)` to the PSW. For a
  taken `bctgr` (target in R2) or `bic` (target loaded from memory), the
  PSW already holds the real target. Adding the delta sends execution to
  `target + delta`. `FIXUP_BRANCH_NOT_TAKEN` only relocates when `psw -
  copy == ilen`, which is the not-taken case. That is how `bcr`, `bctr`,
  `bct`, `bctg`, `bxhg` and the rest are already handled.
- **2.4 Quality.** Obviously correct. Both opcodes match
  `arch/s390/tools/opcodes.txt` (`b946 bctgr RRE_RR`, `e347 bic
  RXY_URRD`, next to `e346 bctg`). Regression risk is close to zero:
  only probes on these two instructions change, and they are broken
  today.

## Phase 3: Git history

- **3.1 Blame.** The `case 0xe3` block comes from 975fab17399a2
  ("s390/uprobes: common library for kprobes and uprobes", 2014, v3.18).
  The missing cases have been missing since then.
- **3.2 Fixes: target.** None tagged. The omission dates to the 2014
  code, which is in this tree.
- **3.3 Series.** This is patch 2/3 of "s390/probes: Various fixes". 1/3
  (d7ccab11a1347, cgrb) is already in this tree as e3d89fe356174. 3/3
  (450c172f0e59c) only fixes a comment. This patch stands alone.
- **3.4 Author.** Heiko Carstens, s390 maintainer, who also wrote the
  related kprobes/uprobes fixes in this cycle (2ba01cf7b2598,
  fc9bb0ecd310b, both already backported here).
- **3.5 Prerequisites.** None. The blob of `probes.c` in HEAD
  (049300b68ddd7) is exactly the upstream parent's blob.

## Phase 4: Mailing list

- **4.1 Thread.** `b4 dig` finds
  `20261012083629.2109206-3-hca@linux.ibm.com` (v1, the only revision).
  The cover letter lists the change as "Handling for bctgr and bic
  instructions is missing" under "Fix various bugs in uprobes/kprobes
  instruction fixup handling".
- **4.2 Review.** The only reply is from sashiko-bot: "found no issues".
  There was no human review in the thread, and the author committed it
  himself.
- **4.3 Bug report.** None; it was found by code inspection.
- **4.4 Merge.** It went into mainline through the `s390-7.4-1` merge
  (375d5d57545f5).
- **4.5 Stable discussion.** A lei search of lore turned up nothing
  stable-related, and no NAKs.

## Phase 5: Code semantics

- **5.1 Function.** `probe_get_fixup_type()`.
- **5.2 Callers.** `resume_execution()` (kprobes.c:352, the kprobe post-
  single-step path) and `arch_uprobe_post_xol()` (uprobes.c:78).
- **5.3 Callees.** None; it's a pure opcode decoder.
- **5.4 Reachability.**
  - **kprobes:** a kprobe on a `bctgr`/`bic` in kernel text, where the
    branch is taken, jumps to a bad kernel address and crashes.
  - **uprobes:** a uprobe on such an instruction in a user binary leaves
    the task at a bad address, so it gets SIGSEGV or runs the wrong
    code.
  - Placing either kind of probe needs privilege.
    `probe_is_prohibited_opcode()` does not reject either instruction,
    so probes on them are accepted.
- **5.5 Similar patterns.** The rest of the branch family is already
  handled the same way. This closes the remaining gaps.

## Phase 6: This tree

- **6.1** The tree is v7.3.6. The buggy code is present (lines 96–99
  still have only the bctg case).
- **6.2** `git apply --check` succeeds and the blob is identical, so it
  applies cleanly.
- **6.3** No other fix for these instructions is here. The sibling cgrb
  fix already is.

## Phase 7: Subsystem

- **7.1** arch/s390 probe infrastructure (kprobes/uprobes). Platform-
  specific (PERIPHERAL), but it is the tracing core on s390.
- **7.2** The area is active: several probes correctness fixes landed in
  7.4-rc1, and the others are already backported.

## Phase 8: Impact and risk

- **8.1 Who is affected.** s390 users of kprobes, uprobes, perf probe or
  bpftrace.
- **8.2 Trigger.** A privileged user probes a `bctgr` or `bic` and the
  branch is taken. That is rare but deterministic.
  - **Unverified:** how often compilers emit `bctgr` or `bic` in kernel
    or user code.
- **8.3 Severity.** Kernel oops or panic from a wild branch (kprobes),
  or a corrupted user task (uprobes): HIGH when hit.
- **8.4 Benefit vs. risk.** Moderate benefit, very low risk. Favorable.

## Phase 9: Synthesis

**For backporting:**
- It's a real correctness bug that crashes on a taken branch.
- The fix is 12 lines, written by the maintainer, and matches existing
  handling for the rest of the branch family.
- It applies cleanly with no dependencies.
- The sibling fixes from the same series are already in this tree.

**Against:**
- The maintainer put Cc: stable on 1/3 but not on this patch.
- The trigger is rare and needs privilege.
- There was no human review on the list.

**Stable rules checklist:**

| # | Rule | Result |
|---|------|--------|
| 1 | Obviously correct | PASS (opcodes checked against opcodes.txt) |
| 2 | Real bug | PASS |
| 3 | Important | PASS (crash when hit) |
| 4 | Small | PASS (+12/-4) |
| 5 | No new features or APIs | PASS |
| 6 | Applies | PASS (clean) |

**Exception category:** none applies.

## Verification

- [Phase 1] `git show ebac476520afb`: only the author's SoB; committed
  by Heiko Carstens on 2026-10-14.
- [Phase 2] Compared the diff with `arch/s390/lib/probes.c` in HEAD;
  opcodes confirmed in `arch/s390/tools/opcodes.txt` (lines 536, 783,
  784).
- [Phase 2] Read the consumers: `resume_execution()` (kprobes.c:349-370)
  and `arch_uprobe_post_xol()` (uprobes.c:76-107), including how they
  apply `FIXUP_PSW_NORMAL` and `FIXUP_BRANCH_NOT_TAKEN`.
- [Phase 3] `git blame`: the `case 0xe3` block comes from 975fab17399a2
  (2014).
- [Phase 3] Upstream `git log v7.3..origin/master` on the probes files:
  siblings d7ccab11a1347 (already here as e3d89fe356174), 450c172f0e59c
  (comment only), 2ba01cf7b2598 and fc9bb0ecd310b (both backported
  here).
- [Phase 3] `git rev-parse`: the HEAD blob equals the upstream parent
  blob (049300b68ddd7).
- [Phase 4] `b4 dig -c`, `-a` and `-m`: v1 3-patch series, cover letter
  read, only sashiko-bot replied ("no issues"). Cc: stable appears only
  on 1/3.
- [Phase 4] lei lore search: only the s390 7.4 pull request and pr-
  tracker hits; no stable discussion.
- [Phase 5] `grep`: two callers of `probe_get_fixup_type()`;
  `probe_is_prohibited_opcode()` does not reject `b946`/`e347`.
- [Phase 6] `git describe`: v7.3.6; `git apply --check`: clean.
- UNVERIFIED: how often GCC or clang emit `bctgr`/`bic` in s390 kernel
  text or common userspace binaries. This affects how often the bug is
  hit, not whether the fix is correct.

**YES**

 arch/s390/lib/probes.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/arch/s390/lib/probes.c b/arch/s390/lib/probes.c
index 049300b68ddd7..3e7654223b05a 100644
--- a/arch/s390/lib/probes.c
+++ b/arch/s390/lib/probes.c
@@ -77,6 +77,10 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0xff) == 0xb2)
 			fixup = FIXUP_NOT_REQUIRED;
 		break;
+	case 0xb9:	/* bctgr */
+		if ((insn[0] & 0xff) == 0x46)
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+		break;
 	case 0xa7:	/* bras	*/
 		if ((insn[0] & 0x0f) == 0x05)
 			fixup |= FIXUP_RETURN_REGISTER;
@@ -85,6 +89,14 @@ int probe_get_fixup_type(u16 *insn)
 		if ((insn[0] & 0x0f) == 0x05)	/* brasl */
 			fixup |= FIXUP_RETURN_REGISTER;
 		break;
+	case 0xe3:
+		switch (insn[2] & 0xff) {
+		case 0x46: /* bctg */
+		case 0x47: /* bic  */
+			fixup = FIXUP_BRANCH_NOT_TAKEN;
+			break;
+		}
+		break;
 	case 0xeb:
 		switch (insn[2] & 0xff) {
 		case 0x44: /* bxhg  */
@@ -93,10 +105,6 @@ int probe_get_fixup_type(u16 *insn)
 			break;
 		}
 		break;
-	case 0xe3:	/* bctg	*/
-		if ((insn[2] & 0xff) == 0x46)
-			fixup = FIXUP_BRANCH_NOT_TAKEN;
-		break;
 	case 0xec:
 		switch (insn[2] & 0xff) {
 		case 0xe4: /* cgrb  */
-- 
2.53.0

