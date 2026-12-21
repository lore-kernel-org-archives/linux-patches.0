Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874677;
	b=3uBd+1TPQa0udec+Uc89RTjFskwCOV8hbQ2+5dKVGUUctXZL+pFEOoQ0AGD2qF2S1vAc
	 igwafHPqiPwlQ+jspEch4RSg2xfo9GtM1MGA2Y80Z0jJ4IrRjKJZgoQpWMfSDIpmweOIY
	 vEzQr8CrVef5gengG4SjX3zs8bqEYtxI/D2GxEnLPcRsHB1HbIBS91Xo4SvcaF6cuLJBn
	 Suvm/Y9BYw7KO1bHuI9OSMTZbwWYCzGlaT7WtFr5yVhGyyLpsW8OF2mmo/FCKIKuaJRCt
	 XMNkBQSJGM3Dv+bRHJ0Cpei74vQ+z1EZQpMdps8fsJ0T7f34bIDC6GIZQlztNuBZpQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=L8jlvBlAnGwHSnmIou5dn6e4khzclADlyg0kXnhYPwE=;
	b=f0Na9CUacXkc5IHHBTpX2xSBMtpC1zW91pU4Jdx/aangWrBNxS7cqQnGvcrOLU9z6VMt
	 lLBqHKxPnfZUsFHu87oLRxHINiaFOXKRB2Wth8HVqZ8elO9ZqFMa8tnMVXfWI6+63OUGt
	 3WbR8UffFDEypbUKfMsBb6k2FWN3pEoR9KwvAE72s7BVfCxc/lHcD2XXH0dDej80u8UWF
	 zTJ+/PAuJdS9cmRYextvetxe7vipIPCKQHpGDyK8RrP0tOqZWV1mb/HerS/Fehk+5eP4j
	 SYYhZAaq+svvKUc1ieri2Tt+E5RXdnn7IiqIytM1EJvyHzflj+mZpXNn+XE8rBPhNTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBfCwPFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47D0D60B5049;
	Mon, 21 Dec 2026 17:37:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UBfCwPFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC7501F00AEB;
	Mon, 21 Dec 2026 17:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874676;
	bh=L8jlvBlAnGwHSnmIou5dn6e4khzclADlyg0kXnhYPwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UBfCwPFKIvtLRVPSOzaIq+eYOtvnjuVYLrjUtlluu1AbsAnUfIRzHJX1QfeuHBuAZ
	 vNce7R+0US6HmgW+faLLqUeiRo46Ckk3ZsICP7Ht6GJgg/ydo7OrVn4pFcDsQuwYfQ
	 WkboVOknR2yGipWo/CIAgByw9Xj3k85A4x/L7966tZlgCT7ANChttqWVz7/VrPKDgo
	 b/sSXaBAVvl/DZfkviSBw4mUQ5InIz7JoYCwdyIoESnKKdDaGmLiDEANjDIO+p2+bj
	 wiHOm8Gc45g1z9dThuiazO8f9KjwRD1EYpika3G25WT66DvgFMxWPNcjzYQ9eW9MIC
	 NZw1wZwLSaF9w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Onkarnath <onkarnath.1@samsung.com>,
	Ard Biesheuvel <ardb@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Maninder Singh <maninder1.s@samsung.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ARM: 9490/1: backtrace-clang: fix wrong sp usage for unwinding
Date: Mon, 21 Dec 2026 12:01:56 -0500
Message-ID: <20261221171316.1184659-801-sashal@kernel.org>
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

From: Onkarnath <onkarnath.1@samsung.com>

[ Upstream commit 358515f9f951e3140adda3795d0d0441db3f7436 ]

show_stack() can be called for any task, but c_backtrace is always
unwinding frames based on "sp" register.

Which leads to printing backtrace of current task instead of
required task.

Try with normal TC:
==================
       for_each_process(p){
               sched_show_task(p);
       }

[7.433271] task:kthreadd        state:S stack:0     pid:2     tgid:2     ppid:0      task_flags:0x208040 flags:0x00000000
[7.433633] Call trace:
[7.433640] [<80113418>] (dump_backtrace) from [<80113510>] (show_stack+0x14/0x18)
..
[7.433676] [<8016749c>] (sched_show_task) from [<803cb324>] (meminfo_proc_show+0x6c/0x930)
[7.434019]  r5:8158e300 r4:8b4882d0
[7.434024] [<803cb324>] (meminfo_proc_show) from [<80365788>] (seq_read_iter+0x148/0x4bc)
[7.434045] [<80365788>] (seq_read_iter) from [<803c044c>] (proc_reg_read_iter+0xb8/0xc4)
[7.434060] [<803c044c>] (proc_reg_read_iter) from [<80377104>] (copy_splice_read+0x228/0x308)

It should unwind frame based on passed "fp".
(CONFIG_UNWINDER_FRAME_POINTER=y)

Extra sp manipulation is needed only when c_backtrace()
is called from dump_backtrace() with "frame == fp" i.e.
NULL regs and not current task. (Suggested by Ard Biesheuvel)

Otherwise passed "fp" should be used to unwind backtraces.

With fix:
=========
[13.933732] task:kthreadd        state:S stack:0     pid:2     tgid:2     ppid:0      task_flags:0x208040 flags:0x00000000
[13.934165] Call trace:
[13.934604] [<80afa1a8>] (schedule) from [<8015426c>] (kthreadd+0x124/0x208)
[13.934654]  r10:8100bbf0 r4:8116f440
[13.934664] [<8015426c>] (kthreadd) from [<8010010c>] (ret_from_fork+0x14/0x28)
[13.934691] Exception stack(0xf081df9c to 0xf081dfe4)

Suggested-by:  Ard Biesheuvel <ardb@kernel.org>
Reviewed-by: Nick Desaulniers <ndesaulniers@google.com>
Signed-off-by: Onkarnath <onkarnath.1@samsung.com>
Signed-off-by: Maninder Singh <maninder1.s@samsung.com>
Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES.** It's a 3-line fix that makes the clang ARM32 frame-
pointer unwinder walk the frame it was given. On this tree, a backtrace
requested for any other task currently prints the caller's own stack
instead.

## Phase 1: Commit message forensics
- **1.1** Record: the subsystem is `ARM: backtrace-clang`. The verb is
  "fix". The claim: `c_backtrace` ignores the frame pointer it is passed
  and always unwinds from `sp`.
- **1.2** Record: tags are `Suggested-by: Ard Biesheuvel`, `Reviewed-by:
  Nick Desaulniers` (who co-authored the clang unwinder work), author
  SoBs from Onkarnath and Maninder Singh (Samsung), and the `Signed-off-
  by` of Russell King, the ARM maintainer, as RMK patch 9490/1. There is
  no Reported-by, no Fixes: and no Cc: stable, which is expected for
  this review.
- **1.3** Record: `show_stack()` can be called for any task, but the
  clang `c_backtrace` replaces the passed `fp` with `sp+24`.
  `sched_show_task(p)` for kthreadd therefore printed the *caller's*
  stack (`meminfo_proc_show`/`seq_read_iter`) instead of kthreadd's
  (`schedule` from `kthreadd`). The message includes before and after
  traces, so the author tested it.
- **1.4** Record: this is an explicit bug fix and not disguised as
  anything else.

## Phase 2: Diff analysis
- **2.1** Record: one file, `arch/arm/lib/backtrace-clang.S`, +3/-1 (one
  of the added lines is a comment). Only `c_backtrace` changes. It is a
  single-file surgical fix.
- **2.2** Record: before, the code ran `add frame, sp, #24`
  unconditionally, so the r0 argument was discarded. After, it runs `cmp
  frame, fp; addeq frame, sp, #24`. The fake frame is used only when the
  passed frame equals the live `fp` register, which happens only for
  `dump_backtrace(NULL regs, current)`. In the regs case and the other-
  task case, the walk now starts at the passed frame.
- **2.3** Record: a logic error, the wrong input was used for unwinding.
  The GCC sibling `backtrace.S` uses `frame` directly, so only the clang
  variant is broken.
- **2.4** Record: the fix is obviously correct. Inside `c_backtrace`,
  `fp` (r11) is still the frame pointer of `dump_backtrace`, which is
  the value it passed for `tsk == current, regs == NULL`. A thread-saved
  fp from another task, or `regs->ARM_fp`, cannot equal it.
  `moveq`/`movne` already appear in the same file, so the conditional
  form adds no assembler risk. Regression risk is very low. The only
  behaviour change is in diagnostic output.

## Phase 3: Git history
- **3.1** Record: `git blame` shows `add frame, sp, #24` came from
  6dc5fd93b2f1ef, "ARM: 8900/1: UNWINDER_FRAME_POINTER implementation
  for Clang" (2019, v5.4 era). The bug has existed since the clang
  unwinder was added.
- **3.2** Record: there is no Fixes: tag. The effective origin,
  6dc5fd93b2f1ef, is an ancestor of HEAD.
- **3.3** Record: the file's history is short (8900/1, the loglvl
  addition, the printk index, "avoid crash on bogus frame pointer", IRQ
  stacks). In mainline, 358515f9f951e is the only commit after
  `d4664b6c987f8`. The fix is standalone, not part of a series, and has
  no mainline follow-ups or reverts.
- **3.4** Record: the authors are Samsung contributors, not ARM
  maintainers. The fix was vetted by Ard and Nick and applied by RMK.
- **3.5** Record: no dependencies. `git apply --check` applies cleanly
  to v7.3.6.

## Phase 4: Mailing list
- **4.1** Record: `b4 dig -a` shows v1 (2026-06-24, removed the `add`
  entirely) and v2 (2026-08-05, conditional `add` as Ard suggested). The
  applied version is v2. On v1, Ard wrote: "The existing code does seem
  to be broken, as the provided frame pointer value is ignored
  entirely", and noted that dropping the fake frame outright would lose
  `dump_backtrace` in the `regs == NULL` case. The author retested with
  Ard's version and showed that the current-task trace keeps
  `dump_backtrace`. Nick reviewed v2. There were no NAKs and no stable
  nomination.
- **4.2** Record: the patch went to Ard, Nick, Russell King, Nathan,
  linux-arm-kernel and llvm. The right people saw it.
- **4.3** Record: no external bug report. The author found it with a
  `for_each_process(sched_show_task)` test.
- **4.4** Record: single patch, no series.
- **4.5** Record: a `lei` subject search for "backtrace-clang" on
  lore/all since 2026-06 returned only the 9 patch-discussion mails,
  none on the stable list. A direct stable-list query timed out (lei) or
  was refused by lore (curl 403).

## Phase 5: Semantic analysis
- **5.1** Record: modified function `c_backtrace` (asm).
- **5.2** Record: there are two callers.
  - `dump_backtrace()` in `traps.c`, used by `show_stack()` (so
    `sched_show_task`, sysrq-t/w, the hung-task detector and RCU-stall
    task dumps), by `show_regs()` (soft lockup, NMI/IPI CPU backtrace)
    and by `__die()` (oops).
  - The `CONFIG_DEBUG_USER` bad-syscall path at `traps.c:677`.
- **5.3** Record: `c_backtrace` calls `dump_backtrace_entry` and
  `dump_backtrace_stm`. Its loads are covered by `__ex_table` fixups.
- **5.4** Record: any `show_stack(other_task)` call hits the bug, and an
  unprivileged user can't reach it directly. The hung-task detector and
  sysrq-t print the wrong stack every time. For the `regs` paths (oops,
  `show_regs`), the trace now starts at the interrupted context instead
  of the dumping code's own frames.
- **5.5** Record: the GCC `backtrace.S` already uses the passed frame.
  This fix makes the clang variant consistent with it.

## Phase 6: Local tree (v7.3.6)
- **6.1** Record: the buggy line is present at `arch/arm/lib/backtrace-
  clang.S:111`. The bug has been there since v5.4.
- **6.2** Record: applies cleanly, verified with `git apply --check`.
- **6.3** Record: no other fix for this is in the tree.

## Phase 7: Subsystem
- **7.1** Record: ARM32 arch debug/unwind code. PERIPHERAL to IMPORTANT.
- **7.2** Record: the file changes rarely. It is mature code with a
  long-standing bug.

## Phase 8: Impact and risk
- **8.1** Record: affects clang-built ARM32 kernels with
  `CONFIG_UNWINDER_FRAME_POINTER=y`. `UNWINDER_ARM` is the AEABI default
  and no in-tree defconfig sets the frame-pointer unwinder, so this is
  config-specific.
- **8.2** Record: triggers on every backtrace of another task and on
  every regs-based dump.
- **8.3** Record: wrong, misleading kernel diagnostics. Hung-task and
  sysrq-t reports show the reporter's stack, which defeats deadlock and
  hang debugging. There is no crash or corruption. Severity is MEDIUM-
  LOW.
- **8.4** Record: moderate benefit for the users it affects; very low
  risk (a 2-instruction asm change that only alters which frame a print-
  only routine starts from). The ratio is favourable.

## Phase 9: Synthesis
**For:**
- It's a real, demonstrated bug, with before and after output in the
  commit message.
- Ard confirmed the code "is broken", and the fix is his design.
- It was reviewed by the clang unwinder's reviewer and applied by the
  ARM maintainer.
- It has been in mainline since v7.4-rc1 with no follow-ups.
- The bug has been present since v5.4, and the patch applies cleanly
  here.

**Against:**
- The failure is diagnostic output only, not a crash.
- It only matters for a non-default config.
- Oops traces on these builds change shape: the faulting function
  appears via the PC line of the register dump rather than as a "from"
  line, which matches what upstream intended.

**Unresolved:**
- I did not build-test the patched object.
- No stable-list discussion could be confirmed beyond the lei result.

**Stable rules:**
1. Obviously correct and tested: PASS. Before and after traces are in
   the commit, and Ard's version was retested by the author.
2. Real bug: PASS. Backtraces print the wrong task's stack.
3. Important: PASS, marginally. The hung-task, sysrq-t and soft-lockup
   diagnostics are unusable on these configs.
4. Small: PASS (+3/-1).
5. No new features: PASS.
6. Applies to this tree: PASS (clean).

No exception category applies.

**Decision:** stable regularly takes fixes for wrong-task stack
unwinding, because broken hang and lockup reports block diagnosis of the
serious bugs stable users hit. This one is tiny, maintainer-vetted,
self-contained and applies cleanly. The benefit outweighs the very low
risk.

## Verification
- [Phase 1] Read the full commit message of 358515f9f951e on
  origin/master. Tags as listed. No Reported-by, Fixes: or Cc: stable.
- [Phase 2] Read the diff: `add` becomes `cmp`+`addeq`, one comment line
  added. Read `dump_backtrace()` in `traps.c`: it passes the live `fp`
  only for NULL regs and `tsk == current`.
- [Phase 2] Compared with GCC `backtrace.S`: it uses `frame` from r0
  directly, with no `sp` substitution.
- [Phase 3] `git blame` attributes line 111 to 6dc5fd93b2f1ef, which
  `git merge-base --is-ancestor` confirms is in HEAD (for-
  linus-2019-09-27, the v5.4 cycle).
- [Phase 3] `git log origin/master -- backtrace-clang.S`: no commits
  after the fix. `--grep=358515f9f951`: no follow-ups.
- [Phase 3] The fix is contained in v7.4-rc1, rc2 and rc5.
- [Phase 4] `b4 dig -a`: v1 (2026-06-24) and v2 (2026-08-05). Read both
  threads (b4 and lei): Ard's analysis and suggestion, the author's
  retest, Nick's Reviewed-by, and the upload as RMK 9490/1.
- [Phase 4] A lei search for subject "backtrace-clang" since 2026-06
  returned 9 mails, all patch discussion and none on stable.
- [Phase 5] Callers checked with grep: `dump_backtrace` (show_stack,
  show_regs in `process.c:203`, `__die` in `traps.c:296`) and the
  `CONFIG_DEBUG_USER` path at `traps.c:677`. `__ex_table` fixups are
  present for the loads.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` of the upstream
  patch: clean.
- [Phase 8] Kconfig: `UNWINDER_FRAME_POINTER` is opt-in (default
  `UNWINDER_ARM` with AEABI, AEABI default y). `backtrace-clang.o` is
  built only with `CC_IS_CLANG`. No defconfig sets
  `UNWINDER_FRAME_POINTER=y`.
- UNVERIFIED: build test of the patched object; whether any stable-list
  request exists (the lore stable query timed out or returned 403).

**YES**

 arch/arm/lib/backtrace-clang.S | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm/lib/backtrace-clang.S b/arch/arm/lib/backtrace-clang.S
index 290c52a60fc65..9a10828992af0 100644
--- a/arch/arm/lib/backtrace-clang.S
+++ b/arch/arm/lib/backtrace-clang.S
@@ -107,8 +107,10 @@ ENDPROC(c_backtrace)
 
 /*
  * Switches the current frame to be the frame for dump_stack.
+ * (Only in case of current task using current registers)
  */
-		add	frame, sp, #24		@ switch to false frame
+		cmp	frame, fp
+		addeq	frame, sp, #24		@ switch to false frame
 for_each_frame:	tst	frame, mask		@ Check for address exceptions
 		bne	no_frame
 
-- 
2.53.0

