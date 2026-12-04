Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382592;
	b=tRznqFSPuTRXrfFZIxJW/BczBMWTQ30yM/pALsh3BbC6d76XZm+Q2bVNniV1+dDtwALc
	 1K/rRK+0D2NAtIR7k+yFwMG6mNVq/Bt6wtRaHWms57yJ+PzT+swR7RHqpJhO4HeIDKMGK
	 L+hWZ5cFZ6ItCTOKy44pVWHZeVzyZilA6h61B+GjCCnb5hj25SJ7h4mRGSTOHBOSqs9ft
	 JWxMR+7kUFCLlBWXQtzeNQ0lKMdsujqsMsWTgO69tgiAlNUhB0y4lISedLzRofjtteVkN
	 chi1nu+3PdciBUc2SGqEtu+6or7DqrXXiJu+AmgliS1rEhzaAd/kzZo4JFn3aHvzOqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5aI+y6D5oJ4vhR1nXawCADLRsbCjQnvtifUVIVhKtoU=;
	b=PyUFq3MC+yVYxx4MzmASV8nWC1HXiBYjWU5jVVhMojHN/o/8RNGq5TK2qOAcDg/xZ63C
	 XI/P4W+H9KZLco+X/OXkdKtOPIYy25ClkVXm5+E3ZRhcSo1a0OdLZAlOIGNSrCMymT1Y4
	 E+tjiK4K+HVcIvMVZ7b3ldpHy5e5jM13of0j33R6vBr3hGOFDRDzMEradt9S3QvOKklFl
	 IhcdNfyl8cOwTfbpZqpuxvXkM8FHpK7dL+OsEuya3evF7At5FwBaf1CMMgcKe5S4Nt7cK
	 haaNI3MazSHM3Ljl/rNMGzgZrinX9vX49TzsZHZxnMpYEsf3swdXSQmjcVLXfoerbQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Atmk+M6A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F1B606A322;
	Fri,  4 Dec 2026 11:09:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Atmk+M6A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430A71F000C2;
	Fri,  4 Dec 2026 11:09:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382592;
	bh=5aI+y6D5oJ4vhR1nXawCADLRsbCjQnvtifUVIVhKtoU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Atmk+M6AOvEn4Jp5odlW2Q5UCTtO9UC1yl6VMk5RetoTh+w4vhxsuI12keGfOMG7b
	 HkOmdPE/muUHUVJJd6I84e2i781iRjU5Dnx33ilYMZ1qBqpGCbU3jvABbPu4ABI9Z7
	 k1l29pNWp4uCCyB+qPz9rNcHaiKuAvSIL+uJ2niY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 520/703] parisc: irq: Trace hardirq state in do_cpu_irq_mask()
Date: Fri,  4 Dec 2026 19:06:59 +0900
Message-ID: <20261204100641.626513503@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


