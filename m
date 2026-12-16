Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442491;
	b=2ollelh70fCLr8IOfi5/MG3n9sdljBudn3Dh5DWDvUe6cgFK1zs56Qr/vVTD8uqYk24e
	 uNT2/sTqYIJPJO1ApkqV9CwmAVuMu1fQts5P6NPF8QerIPsr2H3hs9cFvt5qjoA4ChrT8
	 T5z8o5ZUxeOg3es9s0aYoZ7zqmyUUG0jm/IsICS8K+at83H6hTs1z65SX4DcZrDesGMQJ
	 Y6SOcJ0UMhKfqFF2vryMsAZ5XYYhSZ9WEFB6WoW3Q9iWITZf2FV8SHRbxad4GPtSI5gwe
	 8qJ0O95zYeF40/j2sbjvjkUKydGq1X6RysvAF+MvEe1qLkQ49C/aXEwQCSKiKlBa4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442491;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2QC3xPdcd1VrzPfMez0PBo5qxLZ7fmeih2KxfPlZuIg=;
	b=K9r+LAOasYIWQ9amod5lPWxI5CjTzp/ON9Vhn09lnAkZ8C33cek2re1N7ynmUpf9DVzA
	 +7IB1XI76ex+cD/tnGblBOGrkw1MparknpxBp/lYIYtqrcbTtgBrnvb1CCTBS0ZIhmjoQ
	 uUSEuOFODpBAvq/fLr0RroqKm5XmRPs/fh4V8kF3K9CJUAKRO3tA0nzVT/sYwa5JrRIu0
	 z8uKmeOVQ0N+EY8xrQdB05mNS+l6MOVWLL+Zeg3vtuF8Cm3bRyvhm2n6GGocp2u0W80rd
	 lkxb0w9rame0CBsigTQl6tSQmz1ehIm9jaGteouLdQ9rWIggxjJ4KiGhsLoAHxPqI/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZkuJV76i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65A49606A31D;
	Wed, 16 Dec 2026 17:34:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZkuJV76i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B70FA1F01566;
	Wed, 16 Dec 2026 17:34:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442491;
	bh=2QC3xPdcd1VrzPfMez0PBo5qxLZ7fmeih2KxfPlZuIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZkuJV76irK3TLcOTqqwQgo3L38O7Dhew/RRh5qFeIthhRHMs2WbzlbF0taJSPckBV
	 TJfCN6zILhjV2Z4CKU117OfGSJerDxkdsyR7WaBh5lBFNgdna5o8brRAtaK7Xl3oyf
	 r8YfcmDPvPb9sssueJjSl6G83yLuW2yrIx9MLfk4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Atish Patra <atishp@meta.com>,
	Thomas Gleixner <tglx@kernel.org>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 055/631] x86/entry: Make SafeRET robust also against NMIs
Date: Wed, 16 Dec 2026 15:43:51 +0100
Message-ID: <20261216145255.480916252@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Atish Patra <atishp@meta.com>

[ Upstream commit 86d477c009ed7f3a24b420b7f4aa314fabe36be3 ]

On NMI entry, the kernel copies three exception frames which are used in
crazy ways in order to be able to handle nested NMIs.

However, when that handler interrupts a SafeRET sequence of a #VC
exception, it would copy the SafeRET-unfixed rSP and rIP into those
frames.

paranoid_entry() later will fix up the original frame but the IRET frame
which is the one actually used to return from the NMI handler remains
unfixed, leaving the two frames inconsistent.

And because this is a #VC exception which gets to use
__sev_es_ist_enter() to handle NMIs raised in the #VC exception entry
code, that function will use the fixed up stack pointer from pt_regs.

However, in doing so, it will overwrite the return address which the
stale IRET frame still needs, leading up to the NMI returning to the
old, now stale VC stack slot.

Convert the SafeRET frame fixup code to asm and change it so that it
can get a frame passed in and it can correct it before it gets worked on
later.

And because it is an asm macro, it doesn't need the LFENCE speculation
stopper anymore.

Fixes: 7e7f81cf6f5c ("x86/bugs: Make Safe-RET robust against interrupt injection")
Signed-off-by: Atish Patra <atishp@meta.com>
Co-developed-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: <stable@kernel.org>
[ sashal: Used the local CONFIG_CPU_SRSO guard and explicitly included the ptrace ABI header for the named RIP and RSP offsets. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/entry/entry_64.S            |  8 ++-
 arch/x86/include/asm/nospec-branch.h | 86 +++++++++++++++-------------
 arch/x86/kernel/cpu/bugs.c           | 39 -------------
 arch/x86/lib/retpoline.S             |  6 +-
 4 files changed, 55 insertions(+), 84 deletions(-)

diff --git a/arch/x86/entry/entry_64.S b/arch/x86/entry/entry_64.S
index 3aee64b519214..36ba09f1fe289 100644
--- a/arch/x86/entry/entry_64.S
+++ b/arch/x86/entry/entry_64.S
@@ -18,6 +18,7 @@
  * - SYM_FUNC_START/END:Define functions in the symbol table.
  * - idtentry:		Define exception entry points.
  */
+#include <asm/ptrace-abi.h>
 #include <linux/linkage.h>
 #include <asm/segment.h>
 #include <asm/cache.h>
@@ -976,7 +977,7 @@ SYM_CODE_START(paranoid_entry)
 	IBRS_ENTER save_reg=%r15
 	UNTRAIN_RET_FROM_CALL
 
-	HANDLE_INTR_SAFERET 8(%rsp)
+	FIXUP_INTR_SAFERET %rsp
 
 	RET
 SYM_CODE_END(paranoid_entry)
@@ -1083,7 +1084,7 @@ SYM_CODE_START(error_entry)
 
 	VALIDATE_UNRET_END
 
-	HANDLE_INTR_SAFERET 8(%rsp)
+	FIXUP_INTR_SAFERET %rsp
 
 	cmpq	$.Lgs_change, RIP+8(%rsp)
 	jne	.Lerror_entry_done_lfence
@@ -1245,6 +1246,9 @@ SYM_CODE_START(asm_exc_nmi)
 	jmp	swapgs_restore_regs_and_return_to_usermode
 
 .Lnmi_from_kernel:
+	/* Repair the source frame before inspecting or copying it. */
+	FIXUP_NMI_INTR_SAFERET %rsp
+
 	/*
 	 * Here's what our stack frame will look like:
 	 * +---------------------------------------------------------+
diff --git a/arch/x86/include/asm/nospec-branch.h b/arch/x86/include/asm/nospec-branch.h
index 9a1531a43ce1d..342516810f491 100644
--- a/arch/x86/include/asm/nospec-branch.h
+++ b/arch/x86/include/asm/nospec-branch.h
@@ -193,45 +193,39 @@
  *
  * The Safe-RET sequence is:
  *
- * CALL
- * LEA 8(%RSP), %RSP
- * RET
+ *	CALL	L1
+ * L1:	LEA	8(%RSP), %RSP
+ * L2:	RET
  *
- * The two CMPs below check whether RIP points to after the CALL or after the
- * LEA.
+ * The C equivalent of the ASM sequence below is:
  *
- * The LFENCE below is to address this particular speculation case:
+ *	if (ptr->RIP > L2)	// After RET?
+ *		goto done;
+ *	if (ptr->RIP < L1)	// Before LEA ?
+ *		goto done;
+ *	if (ptr->RIP == L1)	// At LEA ?
+ *		ptr->RSP += 8;	// Emulate LEA
+ *	tmp = *ptr->RSP;	// Read original return IP
+ *	ptr->RIP = tmp;		// Overwrite interrupt return IP
+ *	ptr->RSP += 8;		// Emulate RET
  *
- * 1. Userspace runs and poisons the BTB around the safe-RET routine
- *
- * 2. Userspace triggers some kind of exception
- *
- * 3. Kernel executes error_entry() and mis-speculates the branch into thinking
- *    it actually came from kernel space
- *
- * 4. The kernel then further mis-speculates that the exception occurred due
- *    to an interrupted safe-RET
- *
- * 5. The handle_interrupted_saferet() routine speculatively executes and
- *    speculatively does a safe-RET. But this is unsafe since it was never
- *    untrained.
- *
- * The LFENCE fixes this by ensuring step 5 is never reached speculatively.
- * Note that this LFENCE only occurs if safe-RET was actually interrupted (so
- * it's outside of the normal path).
- *
- * (The 128 below is RIP offset, used as a naked number here for ease of
- * backporting).
+ * This ensures that this interrupt returns to the original return IP without
+ * resuming the interrupted safe-RET sequence.
  */
-#define __HANDLE_INTR_SAFERET(name, pt_regs)		\
-	cmpq	$(name), 128+pt_regs;			\
-	jb	1f;					\
-	cmpq	$(name)+5, 128+pt_regs;			\
-	ja	1f;					\
-	lfence;						\
-	leaq	pt_regs, %rdi;				\
-	call	handle_interrupted_saferet;		\
-	1:
+#define __FIXUP_INTR_SAFERET(name, ptr, rip_offs, rsp_offs)	\
+	cmpq	$(name)+5, rip_offs(ptr);			\
+	ja	2f;						\
+	cmpq	$(name), rip_offs(ptr);				\
+	jb	2f;						\
+	jne	1f;						\
+	addq	$8, rsp_offs(ptr);				\
+	1:;							\
+	movq	rsp_offs(ptr), %rdx;				\
+	movq	(%rdx), %rdx;					\
+	movq	%rdx, rip_offs(ptr);				\
+	addq	$8, rsp_offs(ptr);				\
+	2:
+
 
 #ifdef __ASSEMBLY__
 
@@ -328,7 +322,7 @@
 .macro CALL_UNTRAIN_RET
 #if defined(CONFIG_CPU_UNRET_ENTRY) || defined(CONFIG_CPU_SRSO)
 	ALTERNATIVE_2 "", "call entry_untrain_ret", X86_FEATURE_UNRET, \
-		          "call srso_alias_untrain_ret", X86_FEATURE_SRSO_ALIAS
+			  "call srso_alias_untrain_ret", X86_FEATURE_SRSO_ALIAS
 #endif
 .endm
 
@@ -362,12 +356,25 @@
 #define UNTRAIN_RET_FROM_CALL \
 	__UNTRAIN_RET X86_FEATURE_ENTRY_IBPB, __stringify(RESET_CALL_DEPTH_FROM_CALL)
 
-.macro HANDLE_INTR_SAFERET pt_regs
+.macro FIXUP_INTR_SAFERET pt_regs
 #ifdef CONFIG_CPU_SRSO
 	ALTERNATIVE_2 "", \
-	__stringify(__HANDLE_INTR_SAFERET(srso_safe_ret, \pt_regs)), X86_FEATURE_SRSO, \
-	__stringify(__HANDLE_INTR_SAFERET(srso_alias_safe_ret, \pt_regs)), X86_FEATURE_SRSO_ALIAS
+	__stringify(__FIXUP_INTR_SAFERET(srso_safe_ret, \pt_regs, RIP+8, RSP+8)), X86_FEATURE_SRSO, \
+	__stringify(__FIXUP_INTR_SAFERET(srso_alias_safe_ret, \pt_regs, RIP+8, RSP+8)), X86_FEATURE_SRSO_ALIAS
+#endif
+.endm
 
+/*
+ * Note the offsets encoding below:
+ *
+ * The IRET frame at call site in asm_exc_nmi() starts at 8(%rsp) (NMI handler
+ * users %rdx as a temp var so it pushes it on the stack on entry).
+ */
+.macro FIXUP_NMI_INTR_SAFERET fptr
+#ifdef CONFIG_CPU_SRSO
+	ALTERNATIVE_2 "", \
+	__stringify(__FIXUP_INTR_SAFERET(srso_safe_ret, \fptr, RIP-RIP+8, RSP-RIP+8)), X86_FEATURE_SRSO, \
+	__stringify(__FIXUP_INTR_SAFERET(srso_alias_safe_ret, \fptr, RIP-RIP+8, RSP-RIP+8)), X86_FEATURE_SRSO_ALIAS
 #endif
 .endm
 
@@ -706,7 +713,6 @@ static __always_inline void x86_idle_clear_cpu_buffers(void)
 
 void srso_safe_ret(void);
 void srso_alias_safe_ret(void);
-void handle_interrupted_saferet(struct pt_regs *regs);
 
 #endif /* __ASSEMBLY__ */
 
diff --git a/arch/x86/kernel/cpu/bugs.c b/arch/x86/kernel/cpu/bugs.c
index 72de35d67bc7c..32a27c19acde5 100644
--- a/arch/x86/kernel/cpu/bugs.c
+++ b/arch/x86/kernel/cpu/bugs.c
@@ -3489,42 +3489,3 @@ ssize_t cpu_show_vmscape(struct device *dev, struct device_attribute *attr, char
 	return cpu_show_common(dev, attr, buf, X86_BUG_VMSCAPE);
 }
 #endif
-
-#ifdef CONFIG_CPU_SRSO
-/*
- * Called during exception/interrupt entry if interrupted during the
- * safe-RET sequence.  The safe-RET sequence consists of 3 instructions:
- *
- *	CALL
- *	LEA 8(%RSP), %RSP
- *	RET
- *
- * An interrupt after the CALL or after the LEA could potentially lead
- * to branch predictor poisoning and results in the sequence not being
- * able to be safely resumed.
- *
- * Therefore, modify the regs state as if the remaining part of the
- * safe-RET sequence executed so the interrupt returns back to the
- * desired return target, instead of the to the safe-RET sequence.
- */
-void noinstr handle_interrupted_saferet(struct pt_regs *regs)
-{
-	unsigned long rip = regs->ip;
-
-	if (rip == (unsigned long) srso_safe_ret ||
-	    rip == (unsigned long) srso_alias_safe_ret) {
-	    /* Modify stack pointer as if LEA executed: */
-	    regs->sp += 8;
-	}
-
-	/*
-	 * Adjust registers as if RET executed:
-	 *
-	 * 1. Read the return address off the stack and into rIP:
-	 */
-	regs->ip = *(unsigned long *)(regs->sp);
-
-	/* 2. Pop rIP off the stack: */
-	regs->sp += 8;
-}
-#endif /* CONFIG_CPU_SRSO */
diff --git a/arch/x86/lib/retpoline.S b/arch/x86/lib/retpoline.S
index 46404f46140e9..7cc01d9a9bf37 100644
--- a/arch/x86/lib/retpoline.S
+++ b/arch/x86/lib/retpoline.S
@@ -164,13 +164,13 @@ SYM_START(srso_alias_safe_ret, SYM_L_GLOBAL, SYM_A_NONE)
 
 	/*
 	 * Tell objtool that those are not function pointers referenced by
-	 * __HANDLE_INTR_SAFERET(). Below too.
+	 * FIXUP_[NMI_]INTR_SAFERET(). Below too.
 	 */
 	ANNOTATE_NOENDBR
 
 	/*
 	 * Safe-RET sequence. If you need to change it, adjust
-	 * handle_interrupted_saferet() too.
+	 * FIXUP_[NMI_]INTR_SAFERET() too.
 	 */
 	lea 8(%_ASM_SP), %_ASM_SP
 	UNWIND_HINT_FUNC
@@ -215,7 +215,7 @@ SYM_START(srso_untrain_ret, SYM_L_LOCAL, SYM_A_NONE)
 SYM_INNER_LABEL(srso_safe_ret, SYM_L_GLOBAL)
 	/*
 	 * Safe-RET sequence. If you need to change it, adjust
-	 * handle_interrupted_saferet() too.
+	 * FIXUP_[NMI_]INTR_SAFERET() too.
 	 */
 	lea 8(%_ASM_SP), %_ASM_SP
 	ret
-- 
2.53.0



