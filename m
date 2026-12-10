Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913716;
	b=Y88Tk1yDGkt1/5Xg/0Gis1FpbzD93mAeLUrV9BeuZGRnJvWzRSvkaFHb+i0WBryDM+fC
	 5P/05fhhGdUONIafnTuV64UVgPLVu38UL5Nf3oNXEowVL3F6ZTplXwtvq14F7ThQiLiXo
	 iYW/1X4wQQslmfGYE+anPusHAtTf3WGmN7PMXsfpjJkAAc6HNHxTogQO1CGCQCuIoRTLD
	 rXLxMF0bPxhFdAxv3No3RMXiEPHXR+V9jE7RyWL2eFwrFQ7gQqNeCP/bmOEYK+hoIjsHZ
	 AEOYSeq/BPetTaVtaa5ECDyBdOJBZMlU8B0QE7CGtDI48EQZIvuCdRmEDhAxu7MdPkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913716;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ijV9TST4aDdfNW1NkwVmN4/uNymNY7jri9G0VXpshG8=;
	b=KTPW7pvqB7vtYkNJJb5nkqGg8dV2cd2ZPQpgKWFq//k4TnVCsXT6gTMJ7C7OY8COLG5B
	 fASTRwvRSiuzU4lhfWTH8Dvkdk33ox71WarlzjtbzWFx0Tlmu2gWrM4Z/dt4j0p1GeH8m
	 dYuyu06H22GfFaWgj/oJAWOdix0V+ItAf1O19dyjLjI1yuIuAjyQH4GJaLHwFI2poY0ni
	 RR3Bts0JIhLqo1FrKDurGHmDfWrjQQ0PLjZqOhnRbP7WYctcNf1a6i/kR+xW8b2giu75G
	 UvrtBjuHDWt5CdTIfNtC6Hi7YMWtDMT/zIP2kBwjDAsLBBeySx4u4s9c5dhKEUnlkDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B7w2f3fK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FED606A31A;
	Thu, 10 Dec 2026 14:41:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B7w2f3fK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5271F0092B;
	Thu, 10 Dec 2026 14:41:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913715;
	bh=ijV9TST4aDdfNW1NkwVmN4/uNymNY7jri9G0VXpshG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B7w2f3fKcBfw1RtfnGSLjlb7okBENcB0OiApY22AH9DPlOXyu456kklV1lLV+MMMH
	 SszTC48wYTSCcbfxBmOPfyxYY/LLjvYZfrEVl08DuNSUCwGTF3tfbxlMrtzGkSOzDv
	 L/XioYUAFMiHUhK5FmfgAuY1XymkgEAnb1Fw3HTY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 558/588] parisc: Let RCU watch interrupts taken from idle
Date: Thu, 10 Dec 2026 14:40:30 +0100
Message-ID: <20261210134046.054940676@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit 3bcf3b48cf5642d018e06f50debbc6625f81d7ac upstream.

Commit 73cb4a2d8d7e ("parisc: Use irq_enter_rcu() to fix warning at
kernel/context_tracking.c:367") switched do_cpu_irq_mask() from
irq_enter() to irq_enter_rcu() to silence a lockdep_assert_irqs_disabled()
in ct_irq_enter(). The irq_*_rcu() variants assume that the caller has
already told RCU about the interrupt, which nothing on parisc does. An
interrupt taken from the idle loop, where RCU is not watching, then runs
its handlers with RCU still not watching:

  RCU not watching for tracepoint
  WARNING: include/trace/events/lock.h:68 at lock_release+0x428/0x708, CPU#3: swapper/3/0
  ...
  Backtrace:
   ktime_get_update_offsets_now+0xf4/0x408
   hrtimer_run_queues+0xd0/0x2e4
   update_process_times+0xb0/0x2ac
   tick_periodic+0xac/0x284
   tick_handle_periodic+0x80/0x150
   timer_interrupt+0xc0/0xd8
   __handle_irq_event_percpu+0x10c/0x95c
   handle_irq_event_percpu+0x34/0xc8
   handle_percpu_irq+0x10c/0x154
   generic_handle_irq+0x64/0xb0
   call_on_stack+0x18/0x24
   execute_on_irq_stack+0xd4/0x100
   do_cpu_irq_mask+0x408/0x5c8
   intr_return+0x0/0xc
  hardirqs last  enabled at (112229): do_idle+0x158/0x584

That assertion fired only because lockdep did not know that interrupts
are disabled on entry to do_cpu_irq_mask(). Commit a739c9192173
("parisc: irq: Trace hardirq state in do_cpu_irq_mask()") fixed that by
calling trace_hardirqs_off() first, so go back to irq_enter() and
irq_exit().

Fixes: 73cb4a2d8d7e ("parisc: Use irq_enter_rcu() to fix warning at kernel/context_tracking.c:367")
Cc: stable@vger.kernel.org # v6.9+
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/irq.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/arch/parisc/kernel/irq.c
+++ b/arch/parisc/kernel/irq.c
@@ -498,7 +498,7 @@ asmlinkage void do_cpu_irq_mask(struct p
 
 	old_regs = set_irq_regs(regs);
 	trace_hardirqs_off();
-	irq_enter_rcu();
+	irq_enter();
 
 	eirr_val = mfctl(23) & cpu_eiem & per_cpu(local_ack_eiem, cpu);
 	if (!eirr_val)
@@ -533,7 +533,7 @@ asmlinkage void do_cpu_irq_mask(struct p
 #endif /* CONFIG_IRQSTACKS */
 
  out:
-	irq_exit_rcu();
+	irq_exit();
 	set_irq_regs(old_regs);
 	if (!irqs_disabled_flags(regs->gr[0]))
 		trace_hardirqs_on();


