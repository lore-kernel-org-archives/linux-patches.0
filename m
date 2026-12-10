Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917991;
	b=Lszg2yKSe35QDm2LTv0JFpsOsw+DwctfKvcgmnH2qaTOgqsfbe5cM30VYY1C/GVMPYWN
	 8zAhFEldltztZkFgYBplQtRHnivmy+09nAphUWpK8IfJabaCgL1lKdQzbJ+ElZxbOjmda
	 +G4zAI6zfyKNWgOMQCX4s3vw+1cox0UABUBcxBG0K51I54zk5tj1z4r6PikEYwxxLNftZ
	 lK3bSkXvgveGYz+hGCYFzuwPONll3CLWkILeLCyQGUCTd8HHLIedST+al/8UHilK1/CFb
	 cT0SOWoPdBOeMK8Si2/oZsqF/5ukfqgjW9q7oLrFY1x3QyYP/9ddmA1sESPqCk2QOqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917991;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VpOBhBSb/4pwkBzCR0+PKeh6dDIlz+n97m7P+0Y7ZMs=;
	b=vcE7YV+euqrWX4lI4Wqd7vYdopBcJYvRpjgsZMWpMlkcYhaf4pwxmaZjZoqo+rh+QvYM
	 PALOcZw64FvUBkeNzcbGPIbQdxmzHLOe6BaI/9LFh5Lc6ceU+/zlELeljfE8rRbgWWVhH
	 h0LiCWs5zwjSrZmJioOoWaPEaidQlNvOeUJodAU+K+ecuwYEXUW0RzdSzdk2zeuP9CudH
	 92FvTHxLS4D0aiA4xUdWtsftEUzjGCEwijcL1KcIgnB/uQoVXhRe8j1jm9pPxxBzSSLmK
	 oZ0wsdFID0sYPCHqOEWhFscgZV3MgMzKDtzwWKr9acMvM5wl/4+AXs7Q7snPNYgFK3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIu7s1HO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE881606A32F;
	Thu, 10 Dec 2026 15:53:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YIu7s1HO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EA651F0092B;
	Thu, 10 Dec 2026 15:53:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917991;
	bh=VpOBhBSb/4pwkBzCR0+PKeh6dDIlz+n97m7P+0Y7ZMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YIu7s1HO96dcgR7CXfaKA8HwvO7iyxZfoES7tIs7DGbPcfvU0nj2YJI6j1ulhRZur
	 8fHKs/2tQzFLuuxBAb2sziApRmS7o3AjOZxhWXJ+3QjPJDpQAUpj1w9YNZBYRNjfxO
	 328BnDqlyIB/eYJeq5xPyV12Fr75y1Q9+/XGEkbo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 425/443] parisc: Let RCU watch interrupts taken from idle
Date: Thu, 10 Dec 2026 14:40:28 +0100
Message-ID: <20261210134031.369484604@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
@@ -501,7 +501,7 @@ void do_cpu_irq_mask(struct pt_regs *reg
 
 	old_regs = set_irq_regs(regs);
 	trace_hardirqs_off();
-	irq_enter_rcu();
+	irq_enter();
 
 	eirr_val = mfctl(23) & cpu_eiem & per_cpu(local_ack_eiem, cpu);
 	if (!eirr_val)
@@ -536,7 +536,7 @@ void do_cpu_irq_mask(struct pt_regs *reg
 #endif /* CONFIG_IRQSTACKS */
 
  out:
-	irq_exit_rcu();
+	irq_exit();
 	set_irq_regs(old_regs);
 	if (!irqs_disabled_flags(regs->gr[0]))
 		trace_hardirqs_on();


