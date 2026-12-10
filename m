Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915269;
	b=U9wKWo1gdPlZPwejjNV/gtaEzIkJFnxtKjvtyd4NAV3+cFGy0yBh6A1HzhVA7szFSASw
	 6tlCEdIOrp/vv5WesaGW+MGvfQxVKLTJiuewLE8yFXT9uodXA2yNx9knxJCaPOnTpTF05
	 mpq4xkq1Aq1jKXt0vOs7otW1tD0H8E8Kiua90uaoKN1AuJTrOpH9wp0StIHZogii7Dtmu
	 ms5AOmWCXFWmpDP/Zrc1e3k+llt/Wjfx4vPHM+HGSwp3lbZ86gJoirzoe9V22tvaqTF9i
	 /S4gysGlPnWe4OuW9mAqV3vy/rKP8ggWbdirSPcBJ7a+dLd6WrHnBdy0xR0urytkUvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a7r5BfRdladxmrS0CK7d90ay42CAZ+8iIc5mSV8cD2o=;
	b=KrvIq+o72FgVZr+4ZXBfamHx35RDiD4FX7RaAcC5QuhzRF1PmtzRefMLmDgwH1PG3exE
	 rK6lVk7KftLEf7lXpv71t5ZKH09mIU42706UJGI5bwjErGX1+05W0o7PiaVq7aHfmcIhC
	 Gm7XeRt0ulM+mqSeDC2mRnthlDbXZxKlNguRsbtP/FWh9ZLqXmSqATAQj2IlGQT8TKYFD
	 SUXM0O+ZByKOhezWmeXB+zs7g8/h6Jc1AoJUyDl6nTYR8yEdMAiIXuCe6GYVsn2cYQMXw
	 rUePLHMqfi07t1h5s2lhkdjyr00wCHSnGEk9Mt5hNr1RcSpudOet79gV0S1XA6jY3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0CTvyRI6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770FD606A31A;
	Thu, 10 Dec 2026 15:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0CTvyRI6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C214A1F00936;
	Thu, 10 Dec 2026 15:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915269;
	bh=a7r5BfRdladxmrS0CK7d90ay42CAZ+8iIc5mSV8cD2o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0CTvyRI6jrf+TPULjC82gVcXaK81wuphIslvLnGZD2KXFrNQQbAyx9U3qadLXOtxn
	 uev7v4WsUF+86iOhKF4kwMPirsmbehglMMyUGWPnfP0sKwTkj4HMPEGZeaaplFcCe1
	 INj38scbfzUWaRe7IaSbJOAKE4pVbfPyuwf3msuw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 564/592] parisc: Let RCU watch interrupts taken from idle
Date: Thu, 10 Dec 2026 14:40:35 +0100
Message-ID: <20261210134046.449508824@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


