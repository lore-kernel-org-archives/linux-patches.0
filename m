Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868859;
	b=FMHDHNi110jXGIlONn7Y46millF6F7QdUv7uUDewlmMlxyHftcNZ36eRDRUi+m7bNQ8u
	 pPYueiBm2mewSzAq63FD5bLcrEHbLqjPaSywQ56p4KYZJBewf2slHMmDl3hap/GKpVNhg
	 HH3tQDl+n1mmqxSBRZ0dIEt5JfqORnqERusseHy2rxiJ5OvXMy2p3DecyprE4TV7IpO27
	 N/SnEo4L1+9kkr9vVGP2WP6SIxRGTKui8uVK5stOJd+hnGuSJC5z4K3MfaZ7mBtP1U34o
	 f4rlrxNTA4gKAp3l0Qb83tBAP7PJmqYC8oMzgOiFjcXAhwpyD37nXRe7VqG8/dLPnOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FD/mzGaZ4rYLMA0lZh4nAX3ojrrklVQr8UDFvLzeQF4=;
	b=hZn3UweNVypoIGWPyxEIKCMb5+Z45wAgl7zNGwvI5wXY29XargnTEo0Xd/TEuwwytrOM
	 28aVcZ25SdRUspr5tFydv6roLRS8TAOcVo81IknUvW5ZBjukFbxObp1t8R9yCn+L5+4jS
	 6seRROJrSxAkDO78fA/rLkbu1Kq52DcBQsrHIM9rtQ6TNnHsA7i1rka36mQpx7N9Iw5RN
	 bG6OiivfMO895gld+gh5QvxIuZIXdSwnMJH+6g9pdrroWBFPQsWAq/L85pDYXKRCH+5x3
	 h0jcIE0CPyHJPESPPOFOW0NCxMN9K7+Ldjweh5PyUC3aRsK9LeuTlgvHYAb2C6nL+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QKKEzgSO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01124606A333;
	Mon, 21 Dec 2026 16:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QKKEzgSO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639A11F000DA;
	Mon, 21 Dec 2026 16:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868858;
	bh=FD/mzGaZ4rYLMA0lZh4nAX3ojrrklVQr8UDFvLzeQF4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QKKEzgSOWjBfA8J7NSU5W3+19RGZyTT9rR2bOtZGovOzJzzZT6PQ4/2gGy/988q2V
	 mvuDSoaz2oan5a+r2Kz6T3EijJzbmscc7o1jdMuoLrb0NI8uNoZQdYg14n65JVwh/l
	 g1Qtc88Pk2NUYBpbeBWXr+YMKfWI2plJRJc/lJbM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shirong Qu <qc_n3ep@outlook.com>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 163/359] LoongArch: Mask FCSR Cause bits against Enable bits in do_fpe()
Date: Mon, 21 Dec 2026 16:51:03 +0100
Message-ID: <20261221155109.863231919@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
@@ -516,6 +516,7 @@ static int process_fpemu_return(int sig,
 asmlinkage void noinstr do_fpe(struct pt_regs *regs, unsigned long fcsr)
 {
 	int sig;
+	unsigned long cause;
 	void __user *fault_addr;
 	irqentry_state_t state = irqentry_enter(regs);
 
@@ -524,7 +525,8 @@ asmlinkage void noinstr do_fpe(struct pt
 		goto out;
 
 	/* Clear FCSR.Cause before enabling interrupts */
-	write_fcsr(LOONGARCH_FCSR0, fcsr & ~mask_fcsr_x(fcsr));
+	cause = mask_fcsr_x(fcsr);
+	write_fcsr(LOONGARCH_FCSR0, fcsr & ~cause);
 	local_irq_enable();
 
 	die_if_kernel("FP exception in kernel code", regs);
@@ -533,7 +535,7 @@ asmlinkage void noinstr do_fpe(struct pt
 	fault_addr = (void __user *) regs->csr_era;
 
 	/* Send a signal if required.  */
-	process_fpemu_return(sig, fault_addr, fcsr);
+	process_fpemu_return(sig, fault_addr, cause);
 
 out:
 	local_irq_disable();


