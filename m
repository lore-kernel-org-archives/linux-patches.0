Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874624;
	b=bFTlx3PPXPliwhESXSbsSFPZzqiGK+QEXRjRS6slokn6kiyRhNmflIpE2kKL4T+Nrvub
	 kOcuI2af72KhP641wJ0OCLES2HLgVPEP4LDhqQ9pUrK9G+3aAMYwy0htvklK56xRBC1gk
	 NfVg5433ORuhry85gQXZ2FTUa93o5NUkWLKkVPS3GDrs0AJDyrv+Oqx/HcWQqKjK697WP
	 utplmwb15I4PpeLAxpyQTVYh9Vt8iQXD7m+ynCMYm0+87nX+PTtwS08J8qMFIFaruZpZZ
	 AsqQVTjjiKTSGK+DGAFiwuoTksityfaL4NNBT3rGkE8yUk9qMB6034v/Br6qtpjrvgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874624;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=YqtgjCv6zQ0FmGoCqkjJAfqZtMc1ueg5G32A+8cg7mI=;
	b=ZdCepGUr0OEJrRxjqzGAhvKAfuPkVb9MB9JcwYe0l/vTSrAbzUtY2k5fy5w7E4xu1Stf
	 pAEkU4rMp+RwzvKDt4afUrc0ers0gDHvT3nJ3pBEJ5S+/+lXJQ8/3xrv3Sc2qC3uKye5A
	 +7V+rgd/D1+9O69ESsGPaLNLJW3QmP0hRLqkxYngn7jZXBF/dzqC0bHck/IhXQlF3vOtF
	 WT29titgekHmhgAmfezqngo3Ul4PMDE0N3SzsRheYhF+FAg/i++AKwHrec2uJuO+923Vj
	 UsL0r89/c0oTkoLptxq+G6EeL0r0ZSxmcJScpgUzBk4w+n+xl7zYJp+LvZwLpLQYSkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X23sPE6E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E806460B1392;
	Mon, 21 Dec 2026 17:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X23sPE6E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E88611F000E4;
	Mon, 21 Dec 2026 17:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874623;
	bh=YqtgjCv6zQ0FmGoCqkjJAfqZtMc1ueg5G32A+8cg7mI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X23sPE6E4WPfKPRYO3b/aZzqqz2RD/8zCLbYu2aHR8YYh2+vMXB5W/ZFmldOgn20Z
	 vcP287JrTvymTqbDp/t2Q+PCSDicqJqbpC94HPtm8UHxwc6UU7j8443gKo0kwqvq56
	 opM5fi7CfB8OBMkNS8x/WUAWu8xxvEkoWxgAdpeb9ZggYXV8wmxfQByZWoJ/qjeClL
	 oL0FoAOK+vNDH05KNa0/ZAGKVHmuEq3oK5I0V8ugQIEQjqKXwfMaMZbQaLOU9CnKrP
	 isUrh/jz5bWQvVkHSmTzlLzoCX4aFty003NI9OzBgO9Kx9Karh3glKIyUjC1OFOoiJ
	 9Rt1ht4vFqCag==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ARM: signal: check the FDPIC function descriptor address
Date: Mon, 21 Dec 2026 12:01:25 -0500
Message-ID: <20261221171316.1184659-770-sashal@kernel.org>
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

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit 0a4e3e979b5ecb2460ab8eb8f4f8aba3590a4043 ]

When a task has FDPIC_FUNCPTRS in its personality, setup_return() treats
the signal handler as a pointer to a function descriptor and reads the
entry point and GOT pointer from it with __get_user().  Nothing checks
that pointer: it is whatever the task passed to sigaction(), and any
task can set FDPIC_FUNCPTRS with personality(2).  BINFMT_ELF_FDPIC is
not limited to !MMU on ARM.

On most configurations this is harmless only by accident.  With
CPU_SPECTRE (ARMv7) __get_user() is get_user().  With CPU_USE_DOMAINS
(ARMv5 and older) it uses the unprivileged ldrt, but that only stops at
kernel memory when software PAN has put the kernel domain in client
mode; with ARM_PAN=n the kernel domain stays in manager mode, where
permissions are not checked.  So on an ARMv6-only MMU kernel, or an
ARMv5 or older one without ARM_PAN, it reads two words of kernel memory
that end up in the task's PC and r9.

Use get_user(), which checks the address.  This goes back to commit
5c16595353e0 ("ARM: signal handling support for FDPIC_FUNCPTRS
functions").

Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

# Should "ARM: signal: check the FDPIC function descriptor address" go
to stable 7.3.y?

Yes, for 7.3.y (v7.3.6). The patch is a two-line, clearly correct fix
for a kernel memory read that any unprivileged user can trigger on some
ARM MMU kernels. It applies cleanly to this tree.

## Phase 1: Commit message forensics
- **1.1 Subject.**
  - Record: subsystem `ARM: signal:`, verb "check", adds the missing
    address check on the FDPIC function descriptor pointer.
- **1.2 Tags.**
  - Record: only Linus Torvalds' Signed-off-by. There is no Reported-by,
    Tested-by, Reviewed-by, Link or Cc: stable.
  - The body names the origin commit in prose: 5c16595353e0 ("ARM:
    signal handling support for FDPIC_FUNCPTRS functions").
- **1.3 Body.**
  - Record: the bug is that `setup_return()` reads the entry point and
    GOT pointer of an FDPIC function descriptor with `__get_user()`. The
    descriptor address is whatever the task passed to `sigaction()`, and
    the task sets `FDPIC_FUNCPTRS` itself with `personality(2)`.
  - The symptom is that two words of kernel memory land in the task's PC
    and r9. This happens on ARMv6-only MMU kernels, and on ARMv5 and
    older without ARM_PAN.
- **1.4 Hidden fix?**
  - Record: not hidden. The message spells out an information-leak
    mechanism. The commit came in through Linus's "__{get,put}_user()
    removal" branch, but this patch is the one in that branch that fixes
    an actual bug.

## Phase 2: Diff analysis
- **2.1 Scope.**
  - Record: `arch/arm/kernel/signal.c`, +2/−2, one function
    (`setup_return()`). Surgical, single file.
- **2.2 Before and after.**
  - Record: before, two unchecked `__get_user()` reads from a user-
    supplied pointer. After, `get_user()`, which also checks the address
    against the `TASK_SIZE - 1` limit through `__get_user_check`.
  - Kernel addresses now fail with -EFAULT. `setup_return()` then
    returns 1 and the signal frame setup fails, which is the same path
    used for any bad user address.
- **2.3 Bug type.**
  - Record: memory safety / security. A missing user-address range check
    allows an arbitrary read of kernel memory.
- **2.4 Quality.**
  - Record: obviously correct. The only changes are the range check and
    a `might_fault()`. The surrounding code already does `__put_user()`
    to the user stack, so it runs where faults are allowed.
  - Where the bug is absent, nothing changes: on !MMU `get_user` is
    `__get_user`, and with CPU_SPECTRE `__get_user` is already
    `get_user`. Regression risk is close to zero.

## Phase 3: Git history
- **3.1 Blame.**
  - Record: lines 333–337 come from 5c16595353e0 (Nicolas Pitre, 2017),
    first released in v4.15-rc1. The bug is in every tree from v4.15 on,
    this one included.
- **3.2 Origin commit.**
  - Record: 5c16595353e0 added FDPIC signal handling with the unchecked
    reads. It is an ancestor of HEAD.
- **3.3 File history.**
  - Record: mainline has one later signal.c commit, 600740a41fb51 ("stop
    using __put_user() for the signal frame"). It is a cleanup that this
    fix does not depend on.
  - The local file has no FDPIC changes since 2017, and there are no
    reverts or follow-up fixes in origin/master.
- **3.4 Author.**
  - Record: Linus Torvalds. The patch belongs to his tree-wide
    `__get_user`/`__put_user` removal branch, merged as 22a78a25438d2.
- **3.5 Dependencies.**
  - Record: none. `get_user()` is defined in the same `asm/uaccess.h`
    the file already uses, and `git apply --check` passes on v7.3.6.

## Phase 4: Mailing list
- **4.1 / 4.2 Original thread and reviewers.**
  - Record: `b4 dig -c 0a4e3e979b5ec` failed because lore returned
    server errors on all three match methods.
  - A lei search by subject found no posting. A lei search for patches
    touching `arch/arm/kernel/signal.c` since 2026-10-01 found five
    unrelated patches and not this one.
  - Linus appears to have committed it directly, without list review. I
    found no NAKs or stable nominations.
- **4.3 Bug report.**
  - Record: none. The bug was found by code inspection during the
    `__get_user` audit.
- **4.4 Series.**
  - Record: part of the removal branch, but the patch stands alone. The
    sibling commits are conversions in other architectures and drivers.
- **4.5 Stable discussion.**
  - Record: UNVERIFIED. Lore search was unreliable; no prior stable
    request found.

## Phase 5: Code semantics
- **5.1 Functions.**
  - Record: `setup_return()`.
- **5.2 Callers.**
  - Record: `setup_frame()` (line 463) and `setup_rt_frame()` (line
    485), which run on every signal delivery to user space.
- **5.3 Where the values go.**
  - Record: `regs->ARM_pc = handler; regs->ARM_r9 = handler_fdpic_GOT;`
    (lines 438–440). This confirms that the two words read end up in
    user-visible registers.
- **5.4 Reachability.**
  - Record: reachable by an unprivileged user.
    `personality(FDPIC_FUNCPTRS)` goes through `kernel/exec_domain.c`
    and calls `set_personality` with no privilege check. The task then
    calls `sigaction(sig, handler = <kernel address>)` and raises the
    signal, and `setup_return` reads the kernel words.
  - I did not test how the task then sees the values. By reasoning, they
    show up as the faulting PC in the resulting SIGSEGV, or in r9 and
    the ucontext.
- **5.5 Similar patterns.**
  - Record: the same branch converted other `__get_user` uses tree-wide.
    On the other FDPIC architectures (m68k, riscv, sh, xtensa), Kconfig
    allows FDPIC only with !MMU, so ARM is the only MMU case.

## Phase 6: Local tree
- **6.1 Is the buggy code here?**
  - Record: yes, line by line identical to the mainline pre-image at
    `arch/arm/kernel/signal.c:335-336`.
- **6.2 Backport difficulty.**
  - Record: applies cleanly (`git apply --check` OK).
- **6.3 Related fixes already here?**
  - Record: none.

## Phase 7: Subsystem
- **7.1 Criticality.**
  - Record: ARM architecture signal delivery, a core path for affected
    configurations. In practice the exposure is limited to specific
    platform configs.
- **7.2 Activity.**
  - Record: the file has been stable for years, so the bug has been
    present since v4.15.

## Phase 8: Impact and risk
- **8.1 Who is affected.**
  - Record: 32-bit ARM MMU kernels with `BINFMT_ELF_FDPIC=y` in one of
    two cases:
    - CPU_V6/V6K-only builds, with no CPU_SPECTRE. With no
      CPU_USE_DOMAINS, `TUSER()` is a plain `ldr`.
    - ARMv3–v5 builds (CPU_USE_DOMAINS, so `ldrt`) with ARM_PAN=n.
  - ARMv7 kernels are not affected, since CPU_V7 selects CPU_SPECTRE.
  - Kconfig only defaults FDPIC to y when !BINFMT_ELF, and no in-tree
    `arch/arm/configs` defconfig enables it. The population is small and
    embedded.
- **8.2 Trigger.**
  - Record: deterministic and trivially triggered by an unprivileged
    local user once the config is present.
- **8.3 Severity.**
  - Record: arbitrary read of kernel memory, two words per signal,
    repeatable. This defeats KASLR and could leak secrets.
  - Reads from MMIO mappings could also have side effects (unverified).
  - Severity HIGH: a security info leak.
- **8.4 Risk and benefit.**
  - Record: benefit is high for affected users. Risk is very low: a two-
    token change that is a no-op wherever the bug cannot occur.

## Phase 9: Synthesis
**For:**
- A real security bug: unprivileged kernel memory read.
- Present since v4.15 and present in this tree.
- Two-line, obviously correct fix by Linus, with a precise root-cause
  explanation.
- Applies cleanly with no dependencies and has not been reverted in
  mainline.

**Against:**
- Narrow config population (FDPIC=y on ARMv6 or pre-v6 MMU kernels).
- No visible list review; lore was unreachable through b4.
- Not explicitly tagged for stable. That is expected for candidates and
  does not count against it.

**Stable rules:**
1. Obviously correct: PASS. It swaps in the checked accessor from the
   same header; there is no Tested-by, but it is in mainline since the
   v7.4 merge window.
2. Real bug: PASS. I traced the unchecked kernel read from the Kconfig
   and macro definitions.
3. Important: PASS. It is an unprivileged information leak.
4. Small: PASS, +2/−2.
5. No new features: PASS.
6. Applies here: PASS, clean apply on v7.3.6.

**Exception category:** none needed; this is a security fix.

## Verification
- [Phase 1] `git show 0a4e3e979b5ec`: upstream commit by Linus Torvalds,
  committed 2026-10-20; `describe --contains` gives pm-7.4-rc1-2~…, so
  it is in the v7.4 merge window. Only tag is his Signed-off-by.
- [Phase 2] Diff: two `__get_user` calls become `get_user` in
  `setup_return()`, +2/−2.
- [Phase 2] `arch/arm/include/asm/uaccess.h`: `get_user` calls
  `__get_user_check` with limit `TASK_SIZE-1`. `__get_user` is
  `get_user` under CPU_SPECTRE (line 267); otherwise it is
  `__get_user_err` with `TUSER()` and no range check (line 279). On
  !MMU, `get_user` is `__get_user` (line 253).
- [Phase 2] `asm/domain.h`: `TUSER` is `ldrt` only with CPU_USE_DOMAINS,
  plain `ldr` otherwise.
- [Phase 3] `git blame`: lines 333–337 come from 5c16595353e0 (2017),
  first in v4.15-rc1, and are an ancestor of HEAD.
- [Phase 3] `git log 0a4e3e979b5ec..origin/master --
  arch/arm/kernel/signal.c`: only 600740a41fb51, a cleanup. No revert or
  Fixes: references to this commit.
- [Phase 3] Merge 22a78a25438d2 message read: this commit is part of the
  `__{get,put}_user()` removal branch, which describes the unchecked
  accessors as insecure.
- [Phase 4] `b4 dig -c`: lore returned server errors and found no match.
  lei subject search: no thread. lei `dfn:arch/arm/kernel/signal.c`
  since 2026-10-01: five unrelated patches.
- [Phase 5] Callers: `setup_frame` (signal.c:463) and `setup_rt_frame`
  (signal.c:485). The handler and GOT values are assigned to
  `ARM_pc`/`ARM_r9` at lines 438–440.
- [Phase 5] `kernel/exec_domain.c`: `personality()` has no privilege
  check. `FDPIC_FUNCPTRS` is 0x0080000 in the uapi `personality.h`.
- [Phase 6] `git describe HEAD`: v7.3.6. Local code matches the pre-
  image, and `git apply --check` passes.
- [Phase 8] `fs/Kconfig.binfmt`: `BINFMT_ELF_FDPIC` depends on `ARM ||
  (... && !MMU)` and defaults to y only if !BINFMT_ELF.
  `arch/arm/mm/Kconfig`: CPU_V7 selects CPU_SPECTRE; CPU_32v3/v4/v4T/v5
  select CPU_USE_DOMAINS. No `arch/arm/configs` defconfig enables FDPIC.
- UNVERIFIED: how the leaked words reach user space (SIGSEGV PC, r9,
  ucontext) was reasoned out, not run on hardware. I did not compile the
  patched file for ARM; the change uses a macro already defined in the
  included header.
- UNVERIFIED: any stable-list discussion, because the lore search was
  unreliable.

**YES**

 arch/arm/kernel/signal.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/kernel/signal.c b/arch/arm/kernel/signal.c
index 7be9188d83d98..d5d15b9ec4ab0 100644
--- a/arch/arm/kernel/signal.c
+++ b/arch/arm/kernel/signal.c
@@ -332,8 +332,8 @@ setup_return(struct pt_regs *regs, struct ksignal *ksig,
 	if (fdpic) {
 		unsigned long __user *fdpic_func_desc =
 					(unsigned long __user *)handler;
-		if (__get_user(handler, &fdpic_func_desc[0]) ||
-		    __get_user(handler_fdpic_GOT, &fdpic_func_desc[1]))
+		if (get_user(handler, &fdpic_func_desc[0]) ||
+		    get_user(handler_fdpic_GOT, &fdpic_func_desc[1]))
 			return 1;
 	}
 
-- 
2.53.0

