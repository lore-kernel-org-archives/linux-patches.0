Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869775;
	b=vaz5Cer25wVXUPPiSKImABy2+2NF4DRDauz9NP54UnpS/fFTDmIpwpzxKgQrU0NaDOaq
	 U36rKZzEVFgRXqAdMfWLwBgX1Gyca2FkwLnxhWYe0mJKLKLw6y6TbyNOPY4W9UMYYkIKv
	 To60MkXqHDVc46ZaaZ73UfmS5eJIy7HoBkqSpwyzyJFGcI7HRVal0+Y4UvTL9oKN8+i/Z
	 dTdIsW+eYDWvBsunvV3pl55SLyee+TzUL2lwjihnGiJXtVqRrb9L2KRoFRsmIuu3co+u3
	 wJXkz62RljG+i3VD1PVi8Vxn8HHQxuGoeTx+Aay9VsfS3W28uEH8id9iAG64HwaYp4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hrx5noyX09UFNCadUrBNM2N2b6ueyUO5qoy0M1rNvR4=;
	b=NUu0XZgDvuW67+rGUlMkq0COnyzqyvybOeQo5aaN+hmSzL8ZEIzGzWUmTJx+oT53TOaF
	 VT5XeDn7XVyvr748hEiVeDBzfowG+s9K8pfYgNmKa8Krlc9lQzpg5aWupnGAiGJI8hF6O
	 eCiNAl17DdE5LVrRe9xrzIoBqo80XrpI2BSNeYCmENZ1UL+2HnPWuEI5xoHOpB+CmcO8c
	 3yf/WDTxomiFdM4X4d5VK8iYhIgrCcUchaobvPrdv+upxyl31K3/bmYMps0u48hXgsx36
	 3A7VQTNI4a+1iBAe+6DPTsvualmC6cMmaLJxDEWa3F6BzDjTe2lN+Kp8np1BAe/vjjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aqvn9HX+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AA24606A31A;
	Mon, 21 Dec 2026 16:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aqvn9HX+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D81091F000D9;
	Mon, 21 Dec 2026 16:16:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869775;
	bh=hrx5noyX09UFNCadUrBNM2N2b6ueyUO5qoy0M1rNvR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aqvn9HX+iS+EwFZXXd7bWSiodgFyWwzvOfOadfo5CjO6CYiEi3hSmJj7K1Dkfa7od
	 NoufMphnX5GqaGjHfpDm/2wjmOnrKQiRuLYD0ZkwHpIMrb7L+ALfW9IS+pTOy4TSE+
	 bm1q4u3eXdjQGQYYn9Ni18q5H8azVI4ae31jpz6M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Qu <qc_n3ep@outlook.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 169/336] LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()
Date: Mon, 21 Dec 2026 16:51:50 +0100
Message-ID: <20261221155107.265913446@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Shirong Qu <qc_n3ep@outlook.com>

commit 9de382b4e8886aa91254757fc507a7ca35cc388b upstream.

force_fcsr_sig() expects its fcsr argument to contain only Cause bits
that are enabled in FCSR0, as documented in the comment right above it.
However, do_fpe() clears FCSR0 using mask_fcsr_x(fcsr) and then passes
the raw unmasked fcsr to process_fpemu_return() and force_fcsr_sig().

Per the LoongArch Reference Manual (Volume 1, Section 3.1.3.3,
"Floating-point Control and Status Register", and Section 3.1.4,
"Floating-Point Exceptions"), FPU instructions update the Cause field in
FCSR0 for all exceptions raised by the last operation regardless of the
Enables field, and trigger an FPE trap when any Cause bit and its
corresponding Enable bit are both 1.

Because force_fcsr_sig() checks Cause bits in fixed priority order, an
unmasked higher-priority Cause bit can shadow the enabled exception that
actually triggered the trap. For example, enabling only the Inexact
exception (FPU_CSR_INE_E) and executing DBL_MAX * 2.0 sets both Cause.O
and Cause.I, causing force_fcsr_sig() to report FPE_FLTOVF instead of
FPE_FLTRES.

So save mask_fcsr_x(fcsr) in a local variable "cause" and pass it to
process_fpemu_return() so SIGFPE si_code is selected only from enabled
Cause bits.

Cc: stable@vger.kernel.org
Fixes: 0603839b18f4 ("LoongArch: Add exception/interrupt handling")
Signed-off-by: Shirong Qu <qc_n3ep@outlook.com>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/traps.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -508,6 +508,7 @@ static int process_fpemu_return(int sig,
 asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 {
 	int sig;
+	unsigned long cause;
 	void __user *fault_addr;
 	irqentry_state_t state = irqentry_enter(regs);
 
@@ -516,7 +517,8 @@ asmlinkage void noinstr do_fpe(struct pt
 		goto out;
 
 	/* Clear FCSR.Cause before enabling interrupts */
-	write_fcsr(LOONGARCH_FCSR0, fcsr & ~mask_fcsr_x(fcsr));
+	cause = mask_fcsr_x(fcsr);
+	write_fcsr(LOONGARCH_FCSR0, fcsr & ~cause);
 	local_irq_enable();
 
 	die_if_kernel("FP exception in kernel code", regs);
@@ -525,7 +527,7 @@ asmlinkage void noinstr do_fpe(struct pt
 	fault_addr = (void __user *) regs->csr_era;
 
 	/* Send a signal if required.  */
-	process_fpemu_return(sig, fault_addr, fcsr);
+	process_fpemu_return(sig, fault_addr, cause);
 
 out:
 	local_irq_disable();


