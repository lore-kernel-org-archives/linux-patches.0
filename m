Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436143;
	b=dj7sXX6XlVGF6ZzsgT5yxZEZtK82FjUMR1pn5Jh/xlUKidm/t6FC07fxw9SkgSFZcugC
	 QnypwN6JM5w1oCQPVa9+02q/NXk96TgSIlWY5ncs/M8NcUIXLdvKXFbdL65cqK6y+ejLm
	 Yd0txFRP+/bRfFfXe6stclZ1ymeyMZ16GsAIzAUdq+KYsAXZSSMl9M77woS9umJFIwCWq
	 vjF/Sw2yB0qi/Ut+8vBUW4yz/yIpgsydduIhUGpdKKUasMX3hLngg1tWULP1tQr/Ao+bK
	 g+S2NXyFPPRtUJeDNRX0nJF66eQ/6eykjh1VeCLA0RsIUzN6v1atmwkK5SO0xvgKWDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436143;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7J0537TDF2Xnv2Ol3BYhT0yfK++H0KMT6EWNfA3jITs=;
	b=mQovWIotYEHvfYlcxcb+DGrzccJPEb+VA5LgWcQ6xJzrJBvQ9k4JSZV/+ZUTjhHDU9GA
	 0HcCJWbI3ywDydHReefAL4R4U+GTwHoajv+2o5Py6jxoWu+tPQ8ezi2AxzkwHgVeM+Hn1
	 YzPHtXr54GnhMvxe32f2m9v0pxdzhWu8LgSvyHTfjF1BHH8OAqlm7WlSZboYv6GnEFnr8
	 WkcuYbN5M4IcjXI86DwjXPI+jisbyX2ZDl/r2ewTE/DdYtqOy+F0UHOL9wJRCE34LZcvp
	 rKX5W55noPV6uOBaCCPEjihNJrjPeglrDWlcpq/dNu9uyWpxNDXUCQLvzBYAG5WgV+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ICJD3b88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA151606A685;
	Wed, 16 Dec 2026 15:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ICJD3b88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488AB1F00936;
	Wed, 16 Dec 2026 15:49:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436142;
	bh=7J0537TDF2Xnv2Ol3BYhT0yfK++H0KMT6EWNfA3jITs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ICJD3b8866Aa3VXrDcEOxuw4i2zEWS5xmG2ktkzcaN46tVMQB+ReZsEEgRsuOlCyX
	 wFl7Kw49Zv2NdN6OVjo439QqGBy8HoNVwIKtiFDmM37SqHGn7hEx+eBA+ckuledWwR
	 H5bPNL86/U6ziDQdevb+3ZBhvwnPcjbO2hcQ4vZc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 0951/1124] parisc: unwind: Stop at interruptions from user space
Date: Wed, 16 Dec 2026 15:51:32 +0100
Message-ID: <20261216145406.635242738@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -231,6 +244,8 @@ static int unwind_special(struct unwind_
 	if (pc_is_kernel_fn(pc, handle_interruption)) {
 		struct pt_regs *regs = (struct pt_regs *)(info->sp - frame_size - PT_SZ_ALGN);
 		dbg("Unwinding through handle_interruption()\n");
+		if (unwind_stop_at_user_regs(info, regs))
+			return 1;
 		info->prev_sp = regs->gr[30];
 		info->prev_ip = regs->iaoq[0];
 		return 1;
@@ -247,6 +262,8 @@ static int unwind_special(struct unwind_
 
 		dbg("Found intr_return()\n");
 		regs = (struct pt_regs *)(info->sp - PT_SZ_ALGN);
+		if (unwind_stop_at_user_regs(info, regs))
+			return 1;
 		info->prev_sp = regs->gr[30];
 		info->prev_ip = regs->iaoq[0];
 		info->rp = regs->gr[2];


