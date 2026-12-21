Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868861;
	b=eHwLmFJ2/0pJDVFFOdifq8+FKXJURYFGY0T8uOARHKCSojQeFNRzOtXXz8o1UsGdzqFk
	 g6FFHvl5AL+GjBGlXubf+ORmYc42ZK+wTLf4ujpvz6ml/DKcmyVJVK7W0PNNfnptjtFlo
	 2fSh/3cX/2NHWFsFlHUh+9V6hwPRG4kgu/OSVjRnz/1D3g86tjqPyvzXlFrMc8w5p168G
	 KIKOxKM9D9u7Aw/2tzhJXno/OkOlHo/fMdk4H5wImzDgRMKi2vwXabH7rz1oXTjxtsxkx
	 gV3vhD0A83sXNXADcICD3cAhIM8lRenrvZ18+AmCZD9iyCWna1IL8zT3uUaPNxWwOlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5+rvCGkLFZXtUSOpDi2SFc2HuSDGDXcDhMWSoy4TJw=;
	b=P+cFauV3UujxThr5CJLQuYr5t692VxVqKpcdjXGiycCCrtZ7SN5T9U9+YPrmAijVS0m+
	 zlqrrZ7hPVxYYLgOV4Jy3WPmyeBWn/cEjVuZrWUJ2+r37ZGyYo+NVLQKqZgBMqYYhYB97
	 BJafUHctzsxDiBK20SV49tVmE7qOI+F0LMOb3azExnKv0W7e87P1zMR/BOCWcMISxG9oI
	 9d0qwj+a1hsT1/F3NTuVF58Y09JWTe8nCe7HSbkn5Z5a1nMm29bSIEDQfngkAcYU5o5MC
	 Px24kw8DHWdnhS0bvMv9ZT27Jzr/4NECujV68B6f7K2FvSXaVQ9uUjAUjstfkSdNt6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfDzW9qC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771CF606A33C;
	Mon, 21 Dec 2026 16:01:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfDzW9qC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D99441F000DA;
	Mon, 21 Dec 2026 16:01:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868861;
	bh=I5+rvCGkLFZXtUSOpDi2SFc2HuSDGDXcDhMWSoy4TJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfDzW9qCG1BlMNN/vjYjFIdKK5Q9468UUQIg2VduyJSDaQOXamvygMKKPQu3ONyml
	 F9qA7fntIZz/fIJP/Yv5fwZC8XUmRnIRtc69XG1i8TSTFlFcrQ567Pt5AbIkSSFSWn
	 FaeslGndYMGU7mAAdRfB1ZBu8+LLKmuTFbNpFCYc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 164/359] LoongArch: Only send SIGTRAP signal for ptrace single-step in do_watch()
Date: Mon, 21 Dec 2026 16:51:04 +0100
Message-ID: <20261221155109.887059964@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -821,8 +821,6 @@ asmlinkage void noinstr do_watch(struct
 #ifndef CONFIG_HAVE_HW_BREAKPOINT
 	pr_warn("Hardware watch point handler not implemented!\n");
 #else
-	bool need_sigtrap = !!current->ptrace;
-
 	if (kgdb_breakpoint_handler(regs))
 		goto out;
 
@@ -858,13 +856,13 @@ asmlinkage void noinstr do_watch(struct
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


