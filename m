Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869778;
	b=THDltQQ8/Ov1LSsh5r4JUgi5W153E0gCBmW2d0aJ660HCuhvqDxYjqETeLYAZjeBoMK5
	 RwLfGt7fjegYXruIxF6YYspNGssFt6qQd+DS+I/ZMsKcj4ZPbfwGDShaWu/fLU1vv4EWJ
	 eaN7/2Q6DsxRMgYcQDR7fujKcy/n/UUgn692ra1bEKvcKxIC4eP8NjDl6cYXnlvq/AznF
	 2eLHUTZNyqQ3eFzNtdb2QR6PtWc0kFXcpa5zS2uwatiHAe0FlHrAPCdPf+5zYS6Ev+w8r
	 SkdrBObp1cc0hM+1Tp3hbTp5vtlJf7YLXv/sK4F9Vlk82Akx0p6kqMaMkpkFqLGFthw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869778;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gUY4ya1pvS1qMBVm+bYFS2arh9GL5bkzp6SPeyXdTuM=;
	b=1lI84f/Q0A7oqpgPOXBWwkoeuHcwiELa7UyKGSxVG8XF3e+pgm37lEnp+ItAn+UjflCI
	 phTKOJODOxYBZ4uEL4H0kPAJcYMC0QVleUsIKYArDvkwthaL8O7LS8dvcykOAftqRxaO5
	 HwsuiB1T6StSvDSqQ0ViGDyD+x0xfvBTL5kqJLj6GZHfr0E03RZdbKBrOtK90IJvhUEq2
	 TK+Kffm0Dn1cjot5RCV96nn/XPNTL8grY61ARS78b1/uc7IgcEyjUx7iXcx7tDV7skdzs
	 Kb8ZaU38mtocmz6jj+KTnUMZoI2+nqM6SrybkUn9uclETxHEctO+ksfQmzjhFA0ceSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zFV9xk6f;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2B67606A31A;
	Mon, 21 Dec 2026 16:16:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zFV9xk6f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6022B1F000DA;
	Mon, 21 Dec 2026 16:16:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869777;
	bh=gUY4ya1pvS1qMBVm+bYFS2arh9GL5bkzp6SPeyXdTuM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zFV9xk6f03RfaLf0H0dz0WdsYq42lpZVrSUWGuxSJhyYVHJQIQYpuvFTH9ttv46AX
	 XxUY3F6agO+gJ/kII2/Wx3QzkGNPe2fc8Ueudz+dOLGXOGNoXRBzmg6p4GkNz+2/o+
	 GoZq98gAqWqahBrbTzDkDNEKtwa0gVALLO2u4gtk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 170/336] LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()
Date: Mon, 21 Dec 2026 16:51:51 +0100
Message-ID: <20261221155107.288405937@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tiezhu Yang <yangtiezhu@loongson.cn>

commit 71080e781c6a3b516fa8de3ba361607e58608046 upstream.

This partially reverts commit f087903018e3 ("LoongArch: Only send
SIGTRAP signal if necessary in do_watch()"), removing the redundant
need_sigtrap variable and moving the ptrace SIGTRAP delivery into
the TIF_SINGLESTEP branch where it is actually needed to notify the
debugger after a single-step exception.

Previously, the main aim of adding attr.sigtrap checks was to avoid
forcing a SIGTRAP signal when attr.sigtrap is 0 so that normal perf
tests could run properly.

However, it mistakenly assumed that perf_bp_event() would not send
a signal when attr.sigtrap is 1, which led to adding the redundant
checks in breakpoint_handler() and watchpoint_handler().

The signals are already properly delivered through the functions
{breakpoint,watchpoint}_handler() -> perf_bp_event() in the else
branch (which handles hardware breakpoints and watchpoints):

(1) For ptrace breakpoints and watchpoints, ptrace_hbptriggered()
calls force_sig_ptrace_errno_trap() to send SIGTRAP with si_code
TRAP_HWBKPT.

(2) For perf events with attr.sigtrap set, send_sig_perf() sends
SIGTRAP with si_code TRAP_PERF.

So sending an extra SIGTRAP with si_code SI_KERNEL in do_watch() for
the else branch is redundant, and breaks the perf_event semantics by
delivering unexpected si_code SI_KERNEL instead of TRAP_PERF, causing
the BPF selftest "perf_skip" to fail.

Remove the redundant attr.sigtrap handling, and only send SIGTRAP for
ptrace single-step in do_watch().

Before:
  $ sudo ./test_progs -t perf_skip
  ...
  handle_sigtrap:FAIL:si_code unexpected si_code: actual 128 != expected 6
  ...
  Summary: 0/0 PASSED, 0 SKIPPED, 1/0 FAILED

After:
  $ sudo ./test_progs -t perf_skip
  ...
  Summary: 1/0 PASSED, 0 SKIPPED, 0/0 FAILED

Cc: stable@vger.kernel.org
Fixes: f087903018e3 ("LoongArch: Only send SIGTRAP signal if necessary in do_watch()")
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/include/asm/hw_breakpoint.h |    4 ++--
 arch/loongarch/kernel/hw_breakpoint.c      |   18 ++----------------
 arch/loongarch/kernel/traps.c              |   12 +++++-------
 3 files changed, 9 insertions(+), 25 deletions(-)

--- a/arch/loongarch/include/asm/hw_breakpoint.h
+++ b/arch/loongarch/include/asm/hw_breakpoint.h
@@ -116,8 +116,8 @@ extern void arch_uninstall_hw_breakpoint
 extern int hw_breakpoint_slots(int type);
 extern void hw_breakpoint_pmu_read(struct perf_event *bp);
 
-bool breakpoint_handler(struct pt_regs *regs);
-bool watchpoint_handler(struct pt_regs *regs);
+void breakpoint_handler(struct pt_regs *regs);
+void watchpoint_handler(struct pt_regs *regs);
 
 #ifdef CONFIG_HAVE_HW_BREAKPOINT
 extern void ptrace_hw_copy_thread(struct task_struct *task);
--- a/arch/loongarch/kernel/hw_breakpoint.c
+++ b/arch/loongarch/kernel/hw_breakpoint.c
@@ -485,11 +485,10 @@ NOKPROBE_SYMBOL(update_bp_registers);
 /*
  * Debug exception handlers.
  */
-bool breakpoint_handler(struct pt_regs *regs)
+void breakpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *bp, **slots;
 
 	slots = this_cpu_ptr(bp_on_reg);
@@ -499,27 +498,20 @@ bool breakpoint_handler(struct pt_regs *
 			bp = slots[i];
 			if (bp == NULL)
 				continue;
-
 			perf_bp_event(bp, regs);
-			if (bp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_FWPS_SKIP, LOONGARCH_CSR_FWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(breakpoint_handler);
 
-bool watchpoint_handler(struct pt_regs *regs)
+void watchpoint_handler(struct pt_regs *regs)
 {
 	int i;
 	unsigned int clear_mask = 0;
-	bool need_sigtrap = false;
 	struct perf_event *wp, **slots;
 
 	slots = this_cpu_ptr(wp_on_reg);
@@ -529,19 +521,13 @@ bool watchpoint_handler(struct pt_regs *
 			wp = slots[i];
 			if (wp == NULL)
 				continue;
-
 			perf_bp_event(wp, regs);
-			if (wp->attr.sigtrap)
-				need_sigtrap = true;
-
 			clear_mask |= (0x1 << i);
 		}
 	}
 
 	if (clear_mask)
 		csr_write32(clear_mask | CSR_MWPS_SKIP, LOONGARCH_CSR_MWPS);
-
-	return need_sigtrap;
 }
 NOKPROBE_SYMBOL(watchpoint_handler);
 
--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -813,8 +813,6 @@ asmlinkage void noinstr do_watch(struct
 #ifndef CONFIG_HAVE_HW_BREAKPOINT
 	pr_warn("Hardware watch point handler not implemented!\n");
 #else
-	bool need_sigtrap = !!current->ptrace;
-
 	if (kgdb_breakpoint_handler(regs))
 		goto out;
 
@@ -850,13 +848,13 @@ asmlinkage void noinstr do_watch(struct
 				goto out;
 			}
 		}
+
+		if (current->ptrace)
+			force_sig(SIGTRAP);
 	} else {
-		need_sigtrap |= breakpoint_handler(regs);
-		need_sigtrap |= watchpoint_handler(regs);
+		breakpoint_handler(regs);
+		watchpoint_handler(regs);
 	}
-
-	if (need_sigtrap)
-		force_sig(SIGTRAP);
 out:
 #endif
 	irqentry_exit(regs, state);


