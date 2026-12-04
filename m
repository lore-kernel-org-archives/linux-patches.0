Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386721;
	b=qkoyBRfE8maQNFk9vle3P7jA2+pZm5YHHu9w1UX6twSrPfe7YPJ531H/8hAtFH8MZ0E7
	 J/O2zeoDKsPcnqFZFCWT3U9Yd1OclNQdIoXSshjHx565BTa3bh497gbLZjOBC2yaS6dag
	 vYutRHLoK7SbmhguYTeK11b2lnmWHxpYRleXPUh487esXDLzWHoEvUnbH7kd0zPqZmGeT
	 odPWUikc8IBGhElRrwWmqyhH55WH2qaDBHX/ZUTz3ULg4hoCTy4Qpc+6d1/w0iO0yehhw
	 a6GsK9za7WuvZMyi/ZObwNrMczqpnm+/Gr7nnVX2PTpy0cmNvfho+baIg3bWkoB6Lsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386721;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b/1/8JKOgOKVci13F3QiAy7Z5+gm0m+eZV3+YxFSKig=;
	b=NjS5joP1uRXz6a6z/iPAiAjx2sWhA/JpZZQNdfiMo/4HHbEq9llMAb9vDh9M0zuPIw2n
	 9HiwR0U4nahS4SyiLU+q8pK8DUaT+xy6EAQxj/NeUQKDqj3yzoMA9FJMTgBHwSHmwdUoE
	 rpN6DPBMAVvWYX3aVIP33JIc7O8p+QKNGnhTVM7hX6X7wGK3UhZFaBZfrm7+IAISazND3
	 SEpql/FOPqcj1jOdPTG0TpyyadMSToXUFwsD3vF/U66S+YMX/GRNNa2ACi1pe1kRjSJyw
	 5BrY/xUowlL5DE0+5D9dekXdHhToU/9fX2nZ3v3bOBXbI3am9xulxzRWtQyyblwSHrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K2jaetc6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D503606A322;
	Fri,  4 Dec 2026 12:18:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K2jaetc6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 757EB1F000CE;
	Fri,  4 Dec 2026 12:18:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386720;
	bh=b/1/8JKOgOKVci13F3QiAy7Z5+gm0m+eZV3+YxFSKig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K2jaetc6oQChIce9Fqej3Mhw23N3RRAt0G8Z681WN+MP1TZ4WIhwQMoeUEeoM7WTK
	 S8M6Zpp+49FmWjAkhPfemDSaQO1JvbwiF34KhYsolhRGwSfJ98lb7M+gU55EL4qzyK
	 HpuvVhPYPwJVY3Tu3NZIfVnTMbjvDX3z5Cpg66kk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1086/1167] parisc: irq: Trace hardirq state in do_cpu_irq_mask()
Date: Fri,  4 Dec 2026 19:08:33 +0900
Message-ID: <20261204100730.480132257@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


