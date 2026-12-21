Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868836;
	b=S6N6mQOhJTRYcr6RyfqBn1yo5y6HVVoFFbNG1IjUk8mtneXPTgrSso28fiSgRSpbYP/L
	 vRVKYg59xwMGduuvDIJODZXdKF37nfglxUkcm+wfftzLMnHs5MoNpZjdWJ0zWM0YFrPTA
	 MctR78hXihFRuLZoueE8A34E4jlPiol8aMBr/lloL5DzZWOyVJVZK7HpL+9NV2NjTailm
	 ijJjofffSAhRTlJQImxS7P9p5NqxU5Hdqc0ukKvt0K1ZLGt6Bwg4bCWxSsnxbZHBZNeEx
	 5yIQthPhkAsj2aKwQlemmHQ1GMXLhCTghvZ7Xd5IIZ6NN7P5d3Go4s0+gTVUt4y79mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T+yxL/bSduaiG9yywuQNgTCHI4SCGa4uHutJrHISKCM=;
	b=WIjsFLl7iuxxWb7uf9kxWkzBLadmmkNRBmt91C73QxBrOZLDfOh3NfehFyPlm/U0cJ3N
	 GGH1/fjmXgj66aKcog+Is+uN+gg5QFT7G63DGUp7Z/R1OlAwrneYii6mjG5kcjbfEFDZV
	 7S9oM3Rk2zxAAHcK+m5MbiUSEluiJOvjIsgGpRzLRR23qgQA6fFyCatN7x49PnJIMHk/D
	 QidMsw9Zy0Yxd9E8cfIt24DvBKyuuI4nBeGKt6ed2ADWxUifEhVYuUWu0+Cf/fA4oHhgF
	 Nal3no4MMepVPyCLNme2xYmZfZXbL1QxgDmI6LsIY8jINyP2e12sxL+0abV5AKdbvdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILhyFUcb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68958606A333;
	Mon, 21 Dec 2026 16:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ILhyFUcb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB2281F000D9;
	Mon, 21 Dec 2026 16:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868836;
	bh=T+yxL/bSduaiG9yywuQNgTCHI4SCGa4uHutJrHISKCM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ILhyFUcbwvRJ4D+E9s+kDPDnlMZliIUZiL0kXEOCaTS6JEh7pXuu5sYWVQgdI67Wq
	 DV4EWpm9GQrhAcBDgA+sy918prjOY18U2zPNK0mUG46OtzEs6rZY8sJINw+Rina6gO
	 vR6iHDmQbVxTmaWuboNYzsJi68bSxeQpUejSEkjg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	George Guo <guodongtai@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 155/359] LoongArch: Call fixup_exception() for unaligned accesses
Date: Mon, 21 Dec 2026 16:50:55 +0100
Message-ID: <20261221155109.678056465@linuxfoundation.org>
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
@@ -564,8 +564,10 @@ asmlinkage void noinstr do_ale(struct pt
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
@@ -594,8 +596,10 @@ asmlinkage void noinstr do_ale(struct pt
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
@@ -491,6 +491,10 @@ fault:
 	return;
 
 sigbus:
+	/* Did we have an exception handler installed? */
+	if (fixup_exception(regs))
+		return;
+
 	die_if_kernel("Unhandled kernel unaligned access", regs);
 	force_sig(SIGBUS);
 


