Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869755;
	b=FLSazOcM1UMiNuF3/UFOyz7gL4rBl+FkgvPzqApMQHhcMCWdTAYBg6uOYrKR7PC+kYa5
	 Jdvq7jPRXsKSEmW4c7ba3F2EgBF1LlWsUEjzS2+j1/715+zYZ036qHQyepptp6mEo10Nk
	 1uzVHeMOQDjPW0xBXP2OKvqxOEqRWsk4rw1fPAdbzKjJUdrE3ab6JaDly6rf5dRajYeOC
	 vec1CqLaOD5mT0fNCnG8e8rxp9TzE9hNxRTNltcVpsgx/1vzMUnWqUgpd6LpOrjug8OFq
	 XI2QNtw1Q9aT6LHGc3FdpsOgKJSMAC6VStKhqQlBP6EcI2CB/YYeUArK6uRhsCoqWsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MfQThStl5SIW5E/BpnhWt31147nwEMvMzqXy/sKhe6U=;
	b=YzpPta96hUIuMQwJ6u4sGBEPcNEiXqvjOVDvDfj0yaVdqLMNPdo77x7QxE27wYooz963
	 p8vuwjsGhW1wENNRZ5Y68RPs9Dm8dPy4brQ8e1Npfi9KDUEMmfT18MEm87Bh58UDLdU8v
	 mnVqHw9+EjbBWP4I2ZJsgsWAVDSgUbsvrD6uqIyk8aLvd6g7p70igCfDFyJcPQ9eLIJHr
	 7EASrnozTkOu0RgKyKAr/RHBtlsj3AVmWr1944YgO/JqUqK8+Ld8rgNmDC3HshyhyB3kS
	 dZSXreFuxxOkrGgXy0K/6U0scl6+HN81k8Dnd3MPJLsDa0ng4D9NwTjf1TKUe5mlbZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nCIB5ZQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72ED0606A333;
	Mon, 21 Dec 2026 16:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nCIB5ZQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4F841F000D9;
	Mon, 21 Dec 2026 16:15:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869755;
	bh=MfQThStl5SIW5E/BpnhWt31147nwEMvMzqXy/sKhe6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nCIB5ZQXcxg22Unzxir2FImq2TAZM6ar0ZgIzoAbZ/LSaU1Zy/+GzwdQINNhexiq+
	 YzBSSdxBiBExWu1G5aS4h7mqyo6RX8B5uiuZFCvFlRxrcKMLZLSxm9qAwTngV0IGpn
	 QzC8ttFAzkc4oqY4ndrkrwnBctnUhT/iwdxJzHHI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	George Guo <guodongtai@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 162/336] LoongArch: Call fixup_exception() for unaligned accesses
Date: Mon, 21 Dec 2026 16:51:43 +0100
Message-ID: <20261221155107.105606568@linuxfoundation.org>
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

From: Tiezhu Yang <yangtiezhu@loongson.cn>

commit b285a221cf1ec987e2e8eea12854cba40229898f upstream.

On LoongArch, atomic memory instructions (AM*) require a natural
alignment and always raise an EXCCODE_ALE exception when given an
unaligned address, whereas unaligned regular loads and stores are
either handled in hardware or emulated in software.

Consult fixup_exception() on the failure paths of both do_ale() and
emulate_load_store_insn() so that registered exception handlers can
catch and recover from unaligned access faults.

Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/bpf/sashiko-outbox-243049@kernel.org/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: George Guo <guodongtai@kylinos.cn>
Tested-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/traps.c     |   12 ++++++++----
 arch/loongarch/kernel/unaligned.c |    4 ++++
 2 files changed, 12 insertions(+), 4 deletions(-)

--- a/arch/loongarch/kernel/traps.c
+++ b/arch/loongarch/kernel/traps.c
@@ -556,8 +556,10 @@ asmlinkage void noinstr do_ale(struct pt
 	irqentry_state_t state = irqentry_enter(regs);
 
 #ifndef CONFIG_ARCH_STRICT_ALIGN
-	die_if_kernel("Kernel ale access", regs);
-	force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	if (!fixup_exception(regs)) {
+		die_if_kernel("Kernel ale access", regs);
+		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	}
 #else
 	bool pie = regs_irqs_disabled(regs);
 	unsigned int *pc;
@@ -586,8 +588,10 @@ asmlinkage void noinstr do_ale(struct pt
 	goto out;
 
 sigbus:
-	die_if_kernel("Kernel ale access", regs);
-	force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	if (!fixup_exception(regs)) {
+		die_if_kernel("Kernel ale access", regs);
+		force_sig_fault(SIGBUS, BUS_ADRALN, (void __user *)regs->csr_badvaddr);
+	}
 out:
 	if (!pie)
 		local_irq_disable();
--- a/arch/loongarch/kernel/unaligned.c
+++ b/arch/loongarch/kernel/unaligned.c
@@ -473,6 +473,10 @@ fault:
 	return;
 
 sigbus:
+	/* Did we have an exception handler installed? */
+	if (fixup_exception(regs))
+		return;
+
 	die_if_kernel("Unhandled kernel unaligned access", regs);
 	force_sig(SIGBUS);
 


