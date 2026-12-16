Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445598;
	b=AL9icYcf4OiOUR+2ynDPhS3Vnfph4vJ/KKDx01KKucnvYGuKghnvCOig3uPqxQPhOojM
	 lf+yE39tfSG8vwZRCgrtBPIBZ4cF4NeM+jcUuux89/Ts3R/oay7Z8ZJBUSOHubCpZ3WCr
	 BfTVQFZkCE5Dw9fcgQCG3ydVS62zSx7whPwxjw4SthKXTo9NG8dgk0ebdVGdlwz1go5dm
	 HKJKnR1kmP+dMtOGQ+cg0PNIHS50FTLhpkTtkDbfzwQcJ3tU3OxRwxn2SyxN6VznvlyoG
	 3CT+Mt8JIfAXUnKwyvoWGLaFw32WBc7KaLbGcmIgdEoCNDE9YinqfEzcaAKSjJDoYUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Iq3Mtc5sBIvqkXXKjfwN03mN6c+Rrpm62I+KJjD7CJo=;
	b=xyfwblHVC9Ad6iWAYuDOx8+aRl+Kd63VmBnSAqVLnSJJPOhoRYoAHwLWftaqjrC1TbZS
	 cZiCGLBzJPKaMulyhFUKiF4mTB1lpBjb9HbZrS7zQ/+ZUYKFxL38PbaqTBAdT3O6rU45V
	 UNfZ+CrBn/uMEJ33ptvReydtVW7clUN9kXkDCzdVXiAji2UWnfjZ9nJnE5+f/KWQw8/ZJ
	 MHtGm6gZKksFdINpO0j6qhAk8mDZ3flcL66HMRojhBx/FMLHOOd2oAgFurw5K4Glm3VMJ
	 Ba187Fyk2sbsgNutjWvCMcfExvyRgD7IkV2Y4UllHMrPy5TpZ1jf7l67aizGyPfYJSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uoHy2d6q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FF2606A31D;
	Wed, 16 Dec 2026 18:26:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uoHy2d6q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 775C41F01565;
	Wed, 16 Dec 2026 18:26:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445598;
	bh=Iq3Mtc5sBIvqkXXKjfwN03mN6c+Rrpm62I+KJjD7CJo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uoHy2d6qwvwAj0w+4e/JRLmbUggU3xX9VVWY7hU7nWnD5rEs69ZdXOYRhD3rcCUhF
	 Y7uG6CUF3UdXWnw+cUXPbgrawplDuHLzDtLuyXACSObxTCUZpXePMWtGY1GRcJYWfq
	 NERUdukU1NEIH5IYIcna0mA8fNOXMNPszL8peaiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 517/540] parisc: unwind: Stop at interruptions from user space
Date: Wed, 16 Dec 2026 15:52:54 +0100
Message-ID: <20261216145300.480408899@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Matt Turner <mattst88@gmail.com>

commit 73806deb4cb1e8eb777fc67f99454610056d7c17 upstream.

When the unwinder reaches handle_interruption() or intr_return, it
reads the interrupted context's sp and pc from the pt_regs just below
the frame. That only holds for an interruption from kernel space.
For one from user space, get_stack_use_cr30 saves the registers in
task->thread.regs and starts the kernel stack PT_SZ_ALGN bytes above
the base of the stack, so the unwinder reads whatever stale data is at
the base of the stack.

dump_stack() from such a trap then unwinds through a bogus frame into
stale frames left on the stack, and repeats them:

  Backtrace:
   ...
   handle_interruption+0x674/0x106c
   __cmpxchg_u64+0x118/0x170
   unwind_once+0x30/0x74
   do_show_stack+0x10c/0x170
   show_stack+0x68/0x80
   dump_stack_lvl+0x1a8/0x260
   dump_stack+0x34/0x48
   check_preemption_disabled+0x18c/0x194
   __this_cpu_preempt_check+0x38/0x4c
   handle_interruption+0x674/0x106c
   __cmpxchg_u64+0x118/0x170
   ...

On a C8000 with lockdep enabled, this left one CPU unwinding forever
and the other CPUs soft-locked in smp_call_function_many_cond().

End the unwind when the pt_regs would sit at the base of the stack.

Fixes: 05dc16d6a175 ("[PARISC] unwinder improvements")
Fixes: c8921d72e390 ("parisc: Fix and improve kernel stack unwinding")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/unwind.c |   17 +++++++++++++++++
 1 file changed, 17 insertions(+)

--- a/arch/parisc/kernel/unwind.c
+++ b/arch/parisc/kernel/unwind.c
@@ -211,6 +211,19 @@ static bool pc_is_kernel_fn(unsigned lon
 	return (unsigned long)dereference_kernel_function_descriptor(fn) == pc;
 }
 
+/*
+ * An interruption from user space saves its registers in the task struct
+ * and starts the kernel stack PT_SZ_ALGN bytes above the base of the
+ * stack, leaving stale data where a pt_regs would be. End the unwind there.
+ */
+static bool unwind_stop_at_user_regs(struct unwind_frame_info *info, struct pt_regs *regs)
+{
+	if ((unsigned long)regs != (unsigned long)task_stack_page(info->t))
+		return false;
+	info->prev_sp = info->prev_ip = 0;
+	return true;
+}
+
 static int unwind_special(struct unwind_frame_info *info, unsigned long pc, int frame_size)
 {
 	/*
@@ -232,6 +245,8 @@ static int unwind_special(struct unwind_
 	if (pc_is_kernel_fn(pc, handle_interruption)) {
 		struct pt_regs *regs = (struct pt_regs *)(info->sp - frame_size - PT_SZ_ALGN);
 		dbg("Unwinding through handle_interruption()\n");
+		if (unwind_stop_at_user_regs(info, regs))
+			return 1;
 		info->prev_sp = regs->gr[30];
 		info->prev_ip = regs->iaoq[0];
 		return 1;
@@ -248,6 +263,8 @@ static int unwind_special(struct unwind_
 
 		dbg("Found intr_return()\n");
 		regs = (struct pt_regs *)(info->sp - PT_SZ_ALGN);
+		if (unwind_stop_at_user_regs(info, regs))
+			return 1;
 		info->prev_sp = regs->gr[30];
 		info->prev_ip = regs->iaoq[0];
 		info->rp = regs->gr[2];


