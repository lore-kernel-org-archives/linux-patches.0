Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911465;
	b=VQh4l2xLGXjNPiSU+AUrIG+jm1rzkRtZlD21q0UQla188FgNabpQPCu6wv+EqnTjyw8l
	 chbk9sQxfKL6ZNBz5ZXGLGqE0mWSF0yFmX2aQMoF7ZVqYoXSEoF4gVjZQwuI92kCkD7Z3
	 jgUwFPnvvSwhJ5p+gszRKcQG4hhzNhZLOEZWCFg9xIzOUJz4RV4PNa0xgqx8JZlVDlvSa
	 4hfYLi+U3Of3Ayr+3qqqGGgnENHA3XFGCX41EvYAoFnrZzIlpj0mcTrPs/s5GaCMYZYV6
	 b51rPerPPyYmEr/OUnB6pm4/2nhVkDmnTMUHwA+68R9d9+WrmxGxu5IqVK9AGoYRJyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911465;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y5QNPZwDnqQoFYIOyC6cNydjdxrwRB6ybkkuFT3HyP0=;
	b=Sy9EUFctMsZNaTNA9j5QwxT1ykN3an1vMlL/ITfqlx1v4gpF3WYgKLfs9iLttXIROdNM
	 9Ub+4tOjNVaAQEzEFjpi7fBRcxSiS95ns+R8m2Ys+DJ2ME74s+FQJGSIENDpDxUd6AYry
	 mK0Vdl2qXnPx7uho8O/WZRYHWRkdcFSdiY4/L9RNHNZSpUHRh3YAKjFoMpSO4Zowdfbrd
	 NJ4DpVruXMg6v05kpAqDevUb3dsDZ2w03z0hvVZpYEfibvyx2qfm/dpkCnvDKK3CBhlQ0
	 Sb+6LGp3BK2yhk6N0eIFlFj3rnVNF7BwnRNHLcrqVkEV0hwcADj1S/EeunLcbcT7i0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mn02nVMg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63BED606A31D;
	Thu, 10 Dec 2026 14:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mn02nVMg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75D681F00936;
	Thu, 10 Dec 2026 14:04:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911465;
	bh=y5QNPZwDnqQoFYIOyC6cNydjdxrwRB6ybkkuFT3HyP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mn02nVMgrp5tHIuFZM/tvxnmBNIshl+K5FKR7p+kTUiWfe7hqgmYeXK48oyQa+IpI
	 KEwT/3XgodIpikv16nKslEt4wkLSlj+kfoneFZo4WY4BonEacZCLlXsRFGrMdYsDdI
	 +iUfEjUe3IdzuDi+W+W0kRZ4VRBAcql45WvNK0k8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 475/509] parisc: Let RCU watch interrupts taken from idle
Date: Thu, 10 Dec 2026 14:40:22 +0100
Message-ID: <20261210134035.952211742@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


