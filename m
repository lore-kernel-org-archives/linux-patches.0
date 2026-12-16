Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436145;
	b=q+MqCXzanriqxuCdZaj7Btf+YrR40RmCddgPqSHG6Du9Z0if3CMuQbUOQZQIwA5qL3OT
	 n5Uyvc0k3fF6/7hI3RBKPtQmLbJR3+wiXUXDw9kfLl4aH7CadpKQwPi7vzrYDQlBsTE34
	 ahdf4pe6PzapvfVtYO1BH4koZNDHKVo4RUy9vfbXvUdKuoRm6dDR++R0VOGCN5YqrlpFV
	 48jE4Ifovzjz99H/3UT0FCudOKms/SybPhn3D5rd0ugqB3NwZiTyPHHgbBFu2juec3Bse
	 LDN5If+jbY4YcbaiMuQEJff0hvZFE6alHX3Fb9rPy0TkUzWmxxLZwfr3+oUS1qKlpBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CT8T07ZJkxfVByT1pcPSffo/5k17NdcXYw3Yck1uLCE=;
	b=KEuNl+Is+yXf99KYEk6q/XTCCtboKa0ldWJjQeL9qE6oerEzWwJCp9i+Cj0eMe0KfKJa
	 FTemPUxAG6yqAHn9SiWDFl/1xrml6WlyX6nBBdNxczDlOOuIT3qc0sxA4JtJdH+NIZyls
	 +/vJVJU+o/JMpCJ5yFNf7zOj20bcoWNLJlHnCZajBmwEZrN+G5J9+4hdhtyN3Mhqps//E
	 gNAuyve/46ioyh7pOqwGB5EvxT8uqAR5pyan6QqdGYkrn93e5XFAAgYJI81aeFCsqGR6w
	 3x+PA2qw+zdh3GLTcdteSf5ian4z8u8y89BS+5nQQMI+LEqoNA8vnFXZDxiJFUDkcLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjhbImzx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94C4606A322;
	Wed, 16 Dec 2026 15:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjhbImzx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D2951F00936;
	Wed, 16 Dec 2026 15:49:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436145;
	bh=CT8T07ZJkxfVByT1pcPSffo/5k17NdcXYw3Yck1uLCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WjhbImzxJjbSof4ptJVQ3pLFrMU6MqMj1DcmktFgj6+9sj7O1wB/6R0luSAyD6MYJ
	 cRadGz+PSy91jnv3FWyhtlmpz0Wnhr4+y+AZnuX+S2Z9/2+uABreE3qh1nGXGUzslK
	 RiqM9q8Z/C2esZZdO7owyNTujYZwDkXFH2B4zE+E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 0952/1124] parisc: Use inc_irq_stat() for the FP assist and unaligned counters
Date: Wed, 16 Dec 2026 15:51:33 +0100
Message-ID: <20261216145406.661001175@linuxfoundation.org>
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

commit 6a923ca66ddd55f09b8005cd6968a715f0501015 upstream.

handle_interruption() enables interrupts when the trapping context had
them enabled, so the FP assist trap (code 14) and the unaligned access
handler can run preemptible. Both bump a per-CPU counter with
__inc_irq_stat(), which is only safe with preemption disabled. A task
can migrate in the middle of the read-modify-write and lose an update
to another CPU's count, and with CONFIG_DEBUG_PREEMPT it warns:

  BUG: using __this_cpu_add() in preemptible [00000000] code: systemd-timesyn/1338
  caller is __this_cpu_preempt_check+0x38/0x4c
  ...
  Backtrace:
   show_stack+0x68/0x80
   dump_stack_lvl+0x1a8/0x260
   dump_stack+0x34/0x48
   check_preemption_disabled+0x18c/0x194
   __this_cpu_preempt_check+0x38/0x4c
   handle_interruption+0x674/0x106c

(The rest of the trace is garbage from the unwinder bug fixed by
"parisc: unwind: Stop at interruptions from user space".)

Use inc_irq_stat() instead.

Fixes: d0c3be806a3f ("parisc: show number of FPE and unaligned access handler calls in /proc/interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/traps.c     |    2 +-
 arch/parisc/kernel/unaligned.c |    2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -633,7 +633,7 @@ void notrace handle_interruption(int cod
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		perf_sw_event(PERF_COUNT_SW_EMULATION_FAULTS, 1, regs, 0);
 		handle_fpe(regs);
 		return;
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -378,7 +378,7 @@ void handle_unaligned(struct pt_regs *re
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->ior);
 
 	/* log a message with pacing */


