Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381165;
	b=PWE7CX+fJfnEmDbqlc8riE/lW8JZcDx0ov2ztnCZjdka1jND07Ch0okSQO2C1f9ZEuOO
	 zeh7AcbpOTD2KI2abtqrfs6bWcbrrDtl1YyOuYya+T3Q5IEChYVq8zS4Si/WEYuvEemOZ
	 QMULLz2eakcFrNf9QUr8lOPeuonsmOVIuq7QjMMCTge+ddJ/46savCzSGvqPq1f6Qwb+3
	 DeJCq9WxMKb1PCnoVjX3i9QU2yMkXv9wlll2/UllXq2dG+MNbqr7ohHs/mdY4hsXRW89h
	 kyAa8twnHdOMgBPNuLyvU+1zGnweFfNGROaRsyfRF6N47cjbWBGujxWN0mEw1v+Yd2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8JrgFXlJ4eXCXKlhgSxU6futBdP9fdEJy3OOQ/AtQ0w=;
	b=yACn+amgZVofDkGIeXI3TuQtm96P/I5SrtO+RLOxjYLqsdKEcqioZRgFjv+57mr8hEiA
	 avzLzF4jMEeisdKrtVYF4/caDAiy1ZzJlPMFJytYGSV4yc4zO6xeLKQaAyGk7+WFTTp+F
	 QgrDywpT6K7qsQtgWnjy3cEaVUplWQMrxiJtTlT5Ti/Fs8hRz36A+u7P4vqA58SNTEvAV
	 wx1XULCE9ULhG1zsY0h+sekTZtY/RAAmSOrXpkrdpPwjPVWABH8SOB2QDuOzJ8Yx0AlBx
	 AuYH02eZYXLpgh1dhXYQhHOdW+8nzcfokvW3ec+KkR31WN8YHSeEbNcog7ASv+Lj00A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bglCO9AL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF8D606A32F;
	Fri,  4 Dec 2026 10:46:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bglCO9AL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4266D1F000C2;
	Fri,  4 Dec 2026 10:46:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381165;
	bh=8JrgFXlJ4eXCXKlhgSxU6futBdP9fdEJy3OOQ/AtQ0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bglCO9AL6i6PHfuIjT2AricMPDY4YAeRdMEMtMYUEqW6kE7sb7yITpI6u9XkTiH/Y
	 7KVQ/ONZsqjGW6Lc7vod/PM3Ntz1mtmRndlO0ApU4Sv90YT60GvTcyyHc78eLi3NA6
	 4T+0pnpxipu2QqCXDfMURYYEsf6GlN7bp2E3kAL8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 588/742] parisc: irq: Trace hardirq state in do_cpu_irq_mask()
Date: Fri,  4 Dec 2026 19:07:32 +0900
Message-ID: <20261204100650.746335565@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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


