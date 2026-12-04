Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383979;
	b=RSUHUf3pMPhsQYengiI1BOxjv/sP1bbM99YcE8sSewUl+6rA6pb9azEmcPeeiur9OrKZ
	 rDre3lnL8zlUKDT3bj82eUjXTYIZVKiiraw68wwBB6iQVh9Oc0+hiAW/eDXxvX95X7Lby
	 UWUtDYOepDOSd1xqi0kEWRgL9V7zBwndWms7jD7d1VAIAdUKiLAiiCIfYnpT0WMYp4ddp
	 d+NSns+5REv6V6elgkrH2z9lEo2/KAV2DoC78d0uVXQsRW9JSAc49iUkDhqBw6bjNsLux
	 BOGu/QYP875SVvHaJoPvWxxxxaz5RHvcY3C3j3wJhdTuu15PUO9Awk3O+0gUouiuu+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383979;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C3fTBtPxRUkkAAjPjn6Lm+Lc5AxffOKE9JedY9VMpd4=;
	b=fMEDrGsnagCFhK01wUc4LJ/N1LmYENAacTaRb4tXbxEOlPY6yabjgxrIQJSGT0kUE5xI
	 TsDlHVdGbel39QxiPVlO+sFO0Y4ynJLeD/iVXP0IoyUrE1g8xpkEQvTJ9YSu2uhq5oRhe
	 SnI3JE50vwlPbyGm620DtO6TSScMNtHY7K2tp8/v0TG/QJ47b9HPxFgYOvmnd2jGpMxL0
	 0tHKT0UUeJtEKY+CBhPHQg3BRhjawru8II0+uNp5WJrBIAR6NYyJcpqXGzy8eXwZlkTUY
	 xZ5H144GZviADBUsU5jxynGu58/+qy31cHWfBtmm2pkskf7jtRDyzmZiahmbTkFcP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZDwZUyAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D48E606A69A;
	Fri,  4 Dec 2026 11:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZDwZUyAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAED81F000C2;
	Fri,  4 Dec 2026 11:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383979;
	bh=C3fTBtPxRUkkAAjPjn6Lm+Lc5AxffOKE9JedY9VMpd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDwZUyAMOkXw9VkD3GXyoZaQ3kR1n0gbfWA8wZjflVbntVzxwOcNOi407YRYQGLWS
	 T7jkXUt688oWOKF/dP9hop+USW8/yq5frnp/TrctAOqpgPQoeIf6IzyQ/8fcX+PyPW
	 lvw3M65PGxnPny7k3Ry5IWa4roGNJvF6wQzyiGKE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 444/555] parisc: irq: Trace hardirq state in do_cpu_irq_mask()
Date: Fri,  4 Dec 2026 19:08:07 +0900
Message-ID: <20261204100626.439745046@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

commit a739c9192173c0437ed3c76f87f5a39532ef9fe1 upstream.

intr_extint calls do_cpu_irq_mask() with PSW[I] already clear. Since
commit 044d0d6de9f5 ("lockdep: Only trace IRQ edges"), its
local_irq_disable() then skips trace_hardirqs_off(), and lockdep
assertions fail in the timer tick:

  WARNING: kernel/rcu/tree.c:2739 at rcu_sched_clock_irq+0x618/0x1f84

The return to a context with PSW[I] set has not been annotated since
TRACE_IRQFLAGS_SUPPORT was enabled. Annotate both transitions.

Fixes: 366dd4ea9d5f ("parisc: Fix ftrace function tracer")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Cc: stable@vger.kernel.org # v5.9+
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/irq.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/arch/parisc/kernel/irq.c
+++ b/arch/parisc/kernel/irq.c
@@ -497,7 +497,7 @@ asmlinkage void do_cpu_irq_mask(struct p
 #endif
 
 	old_regs = set_irq_regs(regs);
-	local_irq_disable();
+	trace_hardirqs_off();
 	irq_enter_rcu();
 
 	eirr_val = mfctl(23) & cpu_eiem & per_cpu(local_ack_eiem, cpu);
@@ -535,6 +535,8 @@ asmlinkage void do_cpu_irq_mask(struct p
  out:
 	irq_exit_rcu();
 	set_irq_regs(old_regs);
+	if (!irqs_disabled_flags(regs->gr[0]))
+		trace_hardirqs_on();
 	return;
 
  set_out:


