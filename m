Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874211;
	b=iBf6BqyZB/LV+mLW5Yxgpc1wGY7Tf9kn3MxKTQ2yfworwC3t8uSCeOtMptejHXiYnCoM
	 R5JmjqgOtRpYDnIwWMieN/FA6FpfQb/vpsrzrqneHVdywu+JQR7UDl+lhtFOTuCksiesd
	 7SoP4ZPx/kJ1OQ1udbnyFYws/phEkoH0MpkyY9Rog9Ff9vJaF/RCdanQKiZHtmIRydt0r
	 2TjxRx78gsUYi4hCl1DGJPLIGKIWbkwE9UdrO5twDuc6rXzr6OPvdgYMB1U2sux94GHBi
	 NZ3QNy3T2K6SSeT/Zl1rLBmEPUJHY/HqJFsWztmR8sP7FWNsih61iZ+BmJfd1gpwJDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874211;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=BGzvuInUonu/RvW4cnN2hCe1peZi1Gm4ZpSXNDDYgAY=;
	b=f4mmiHlqJCitGQz63y+8zNThtcXVst1m7Um4YKOZiHoN1dboSNfukOIDeQzGB69NiEOK
	 b6Ynfs9AfP2J2dAk7aWF6R4tSGrhEN9vCBR6GfG6BOGZ1dw2C1KIOpc1HAxzB1tqeMprb
	 MHh9doH47BqpUzesTXTKYF8071PlQCFp8sgvGMaCwr81AarollPZv02acQgp4JmYMPPhy
	 bqUFGKA02Hq3FLj5H16dsMznaOfxw+MOEevMe+wZff8VlHqQplUT5CrEv5SRl8Azt2sLm
	 rilhZcYP7Z8e87BbvxOTLmdA4qImzYB9og2ZIvY5NIrkEpvM9Ozv/LbYHFdpAVHFo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRfnpxqq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E631560F566D;
	Mon, 21 Dec 2026 17:30:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRfnpxqq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02EB1F000E7;
	Mon, 21 Dec 2026 17:30:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874210;
	bh=BGzvuInUonu/RvW4cnN2hCe1peZi1Gm4ZpSXNDDYgAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gRfnpxqqN6MCc6iRcJOejnueJeM/nSuZVtldjbZ1RlEeubrv92+2SK6sKuowUjm7v
	 +KMHmuZeo26OfkXhTjqEoHQrUJ5wlaFoqOqCZwf/VGlN7kZHTfYA5UeaqpxGfJL1Mw
	 HWV8iwGXx41k0Ts6jAPtnkC2efJx/lCmkvkNuyFVvG+JSECyAa8JckH3VJqiOGpOZW
	 0nHhkxV8s/lNN7Y3a9zyD5EP9hCpSm8oKJbC51OGp+5AVGfU7HICoBWmALRUv+os+L
	 fn6VFj0EipyUY0NFeZWp1Ln2MdiF/DBU1kTSKxBhuISj5L1hrFTcXphEIKpMfQFE5O
	 m0LPpkmHD+aHg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Heiko Carstens <hca@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>,
	gor@linux.ibm.com,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] s390/entry: Last breaking event vs invalid kernel stack
Date: Mon, 21 Dec 2026 11:57:35 -0500
Message-ID: <20261221171316.1184659-540-sashal@kernel.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 737f5b4eaaa54edeb537687225ef14af2bde2589 ]

In case an invalid kernel stack is detected the last breaking event
address is copied to the orig_gpr2 member of the generated pt_regs
structure. Correct location would be last_break. Fix this.

This adds help information to the printed messages:

Before:
Kernel stack pointer invalid
...
Last Breaking-Event-Address:
 [<0000000000000000>] 0x0

After:
Kernel stack pointer invalid
...
Last Breaking-Event-Address:
 [<000001b802c1ae1c>] proc_reg_write+0x5c/0xd0

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This should go to 7.3.y. It is a one-line fix with no regression risk
and little benefit; I'm voting YES mainly because it finishes an earlier
fix that this tree and older stable trees already carry, and that has
done nothing until now.

## Phase 1: Commit message

- **1.1 Subject:** `s390/entry:`, verb "Fix" (in the body). It puts the
  last breaking event address in the right `pt_regs` field when an
  invalid kernel stack is detected.
- **1.2 Tags:** Reviewed-by Alexander Gordeev (s390 maintainer), Signed-
  off-by Heiko Carstens (s390 maintainer). There is no Reported-by,
  Tested-by, Link or Fixes tag, and no Cc: stable.
- **1.3 Body:** `stack_invalid` copies the last breaking event address
  (BEAR) into `orig_gpr2`, but `show_regs()` reads `last_break`. As a
  result, the "Kernel stack pointer invalid" panic prints `Last
  Breaking-Event-Address: [<0000000000000000>] 0x0` instead of the real
  address (`proc_reg_write+0x5c/0xd0` in the example). No versions are
  named.
- **1.4 Hidden fix?** It is an explicit fix, but only of diagnostic
  output.

## Phase 2: Diff

- **2.1** One file, `arch/s390/kernel/entry.S`, +1/-1, in
  `stack_invalid`.
- **2.2** Before: `mvc __PT_ORIG_GPR2(8,%r11),__LC_PGM_LAST_BREAK(%r2)`.
  After: the same copy goes to `__PT_LAST_BREAK`. Nothing in the dump
  path reads `orig_gpr2`. `kernel_stack_invalid()` then calls
  `show_regs()` and `panic()`.
- **2.3** Category: logic, wrong destination field.
  `show_last_breaking_event()` (dumpstack.c:143-151) prints
  `regs->last_break`, which `stack_invalid` never fills, so it prints
  leftover panic-stack contents (zero in the example).
- **2.4** The fix is obviously correct. The normal program-check entry
  already uses this exact instruction (`entry.S:340`). The path runs
  only right before an unconditional panic, so there is no regression
  risk.

## Phase 3: Git history

- **3.1 Blame:** the faulty line comes from ae952eea6f4a7 ("s390/entry:
  Fix last breaking event handling in case of stack corruption",
  v6.15-rc6). Before that the code was `stg %r10,__PT_ORIG_GPR2`, dating
  from c5328901aa1db (2011). `show_regs` has read `regs->last_break`
  since c8f573eccb739 ("s390/ptrace: add last_break member to pt_regs",
  v5.16), so the output has been wrong since at least v5.16.
- **3.2 Fixes tag:** none. The real predecessor is ae952eea6f4a7. It
  carried `Fixes: 56e62a737028` and went to stable: it is in stable-
  queue releases 6.1.143, 6.6.96, 6.12.29 and 6.14.7. That fix stopped
  relying on r10 but still wrote to `orig_gpr2`, so it had no visible
  effect. This commit is what makes it work.
- **3.3** The upstream sibling is 5cc8fe84f9117 ("Save lowcore on
  invalid kernel stack", patch 2/2). That one adds a feature for dump
  tools and is not needed here. The upstream context line `xc
  __PT_FLAGS` comes from 6128f9cd1ae0d ("s390: Clear pt_regs flags
  field"), which is not in this tree. It is context only, not a
  dependency.
- **3.4** The author is the s390 maintainer and also wrote
  ae952eea6f4a7.
- **3.5** No real dependencies. `__PT_LAST_BREAK` and
  `__LC_PGM_LAST_BREAK` both exist in this tree's asm-offsets.c (lines
  59 and 105).

## Phase 4: Mailing list

- **4.1** `b4 dig` found the submission as patch 1/2, v1 only, at
  https://patch.msgid.link/20261002152055.3305184-2-hca@linux.ibm.com.
  The cover letter calls the series "Two small improvements".
- **4.2** Recipients included linux-s390, Gorbik, Borntraeger and
  Gordeev. Gordeev replied with Reviewed-by, and sashiko-bot found no
  issues.
- **4.3** There is no bug report; the problem was found by the author.
- **4.4** Patch 2/2 is independent.
- **4.5** Nobody in the thread mentions stable. I did no separate search
  of the stable list.

## Phase 5: Code semantics

- **5.1 Function:** `stack_invalid` (assembly).
- **5.2 Callers:** only the `CHECK_VMAP_STACK` macro (`entry.S:58-73`),
  used by the program-check handler (`entry.S:333`). It fires when a
  kernel-mode program check finds the stack pointer outside a valid
  stack, for example on stack overflow or a corrupted r15.
- **5.3 Callees:** `kernel_stack_invalid()` (traps.c:286) calls
  `show_regs()` and then `panic()`.
- **5.4 Reachability:** the system is already crashing when this runs.
  The change affects only what the panic message says.
- **5.5 Similar code:** every other entry path writes `__PT_LAST_BREAK`
  (lines 54, 284, 300, 340, 360, 435). Only `stack_invalid` was out of
  line.

## Phase 6: This tree

- **6.1** `git describe` is v7.3.6. The faulty line is at `entry.S:625`
  and the bug is present.
- **6.2** `git apply --check` fails on the missing `xc __PT_FLAGS`
  context line. `git apply -3` applies cleanly, and `patch` applies with
  fuzz 2. The resulting change is the same single line.
- **6.3** No other fix for this is in the tree. ae952eea6f4a7 is
  present, and it is the incomplete one.

## Phase 7: Subsystem

- **7.1** arch/s390 entry code. Platform-specific (PERIPHERAL), but it
  is the panic path for all s390 systems.
- **7.2** Active subsystem with a mature entry path.

## Phase 8: Impact and risk

- **8.1 Who is affected:** s390 users only.
- **8.2 Trigger:** a kernel stack overflow or corruption, which is rare
  and not something a user triggers on purpose.
- **8.3 Severity:** LOW. The panic happens either way. The only harm is
  that the crash report loses its most useful clue for tracking down
  wild branches.
- **8.4 Benefit vs. risk:** low benefit, essentially zero risk.

## Phase 9: Synthesis

**For:**
- Correct one-line change, reviewed by an s390 maintainer.
- Matches the instruction the normal entry path already uses.
- Runs only right before `panic()`, so it cannot cause a regression.
- Finishes ae952eea6f4a7, which stable maintainers accepted into 6.1,
  6.6, 6.12 and 6.14 and which is in 7.3, but which on its own changes
  nothing.

**Against:**
- Diagnostic-only; no crash, corruption or security impact.
- The author called it an "improvement" and did not Cc stable.
- Needs a 3-way apply because of the missing context line.

**Stable rules:**
1. Obviously correct: PASS.
2. Fixes a real bug: PASS (wrong panic diagnostics, with before/after
   output in the commit message).
3. Important issue: FAIL on a strict reading; it is diagnostic output
   only.
4. Small and contained: PASS (+1/-1).
5. No new features or APIs: PASS.
6. Applies to this tree: PASS with a 3-way apply.

No exception category applies.

**Decision:** Rule 3 is weak. What tips it is that 7.3.y already
contains the incomplete fix ae952eea6f4a7 for this same symptom, and
older stable trees took it too. That fix has never worked, and this one-
line change, with no regression risk, makes it work.

## Verification

- [Phase 1] Read the commit message: Reviewed-by Gordeev, SoB Carstens,
  no Fixes/Link/Reported-by.
- [Phase 2] `entry.S:617-629`: `mvc
  __PT_ORIG_GPR2(8,%r11),__LC_PGM_LAST_BREAK(%r2)` is present.
  dumpstack.c:143-151 reads `regs->last_break`. traps.c:286-298 shows
  `kernel_stack_invalid` calls `show_regs` then `panic`. No `orig_gpr2`
  reference in dumpstack.c or traps.c.
- [Phase 2] `entry.S:340` uses the same `mvc
  __PT_LAST_BREAK(8,%r11),__LC_PGM_LAST_BREAK(%r13)`.
- [Phase 3] `git blame`: the line comes from ae952eea6f4a7 (`git
  describe --contains` gives v6.15-rc6~27^2~4). The original store dates
  from c5328901aa1db.
- [Phase 3] c8f573eccb739 (v5.16) switched `show_last_breaking_event`
  from `args[0]` to `regs->last_break`. The `pt_regs` layout shows
  `orig_gpr2` and `last_break` are separate fields.
- [Phase 3] Upstream commit is 737f5b4eaaa54 in origin/master. The
  context commit 6128f9cd1ae0d is not an ancestor of HEAD.
- [Phase 3] ae952eea6f4a7 appears in `~/stable-
  queue/releases/{6.1.143,6.6.96,6.12.29,6.14.7}`.
- [Phase 4] `b4 dig -a`: v1 only, patch 1/2. The thread mbox has the
  cover letter ("Two small improvements"), the sashiko "no issues" reply
  and Gordeev's Reviewed-by. No "stable" mentions outside list headers.
- [Phase 5] grep: `stack_invalid` is reached only via `CHECK_VMAP_STACK`
  at `entry.S:333`.
- [Phase 6] `git apply --check` fails on context; `git apply --check -3`
  applies cleanly; `patch --dry-run` gives fuzz 2, offset -1.
- UNVERIFIED: whether s390 users have hit this in the field; no report
  found and no separate stable-list search done.

**YES**

 arch/s390/kernel/entry.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/s390/kernel/entry.S b/arch/s390/kernel/entry.S
index 10dd9bbdf9856..4e99ed559dbdb 100644
--- a/arch/s390/kernel/entry.S
+++ b/arch/s390/kernel/entry.S
@@ -622,7 +622,7 @@ SYM_CODE_START(stack_invalid)
 	stmg	%r8,%r9,__PT_PSW(%r11)
 	mvc	__PT_R8(64,%r11),0(%r14)
 	GET_LC	%r2
-	mvc	__PT_ORIG_GPR2(8,%r11),__LC_PGM_LAST_BREAK(%r2)
+	mvc	__PT_LAST_BREAK(8,%r11),__LC_PGM_LAST_BREAK(%r2)
 	xc	__SF_BACKCHAIN(8,%r15),__SF_BACKCHAIN(%r15)
 	lgr	%r2,%r11		# pass pointer to pt_regs
 	jg	kernel_stack_invalid
-- 
2.53.0

