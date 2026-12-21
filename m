Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870200;
	b=F+zESUMiAFgSbkXeg1JcG7HTq6kGiuM6561nd/lrzPQ78+DsK+rKnMv9ubMQorPCq7Ta
	 kn3CI9JOtB54Zcmzz4AiJX6Z8DZQOOU5E1oyo8+nv1RSBoVqJz9azFCjHBB25q2/XLfby
	 2/0Umh4rjnMjvYzIApyGA/F5yqMwRuqNvFc5SHZsd+sBv/qJPqyARHIxDnA3V+pu4XArt
	 MMdwxQfuyal0DGgXZUL85UMUl2Lhn8/Mger3PO0TW9J771X2X1w2oQDWRSqcP5IgtwlRC
	 itbWNG02IqxQzvMsyzlZP+AyP5LhDp6l91bjYnjV85fpN/gQ4O2wbMPkoKbeUxnzzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=26kNNiQZKrjHqONSyjEKdCr1iA+StO6gNiugdXWqFXw=;
	b=X9tAbtMmy4KRsPsEyUTnKoQ0a05E6rqX6azXDUOXzti5hIEewM6yRq+1c2kkqcL+W9GT
	 1cWX810RDh7ZJ9T7x2pVgo2kUfobXnU+hUP/Pz9uRu4dLSXD9ywY8ChrznSyibweT1oxp
	 lFtY60sS/uJ5MnC0a80yVufWi2K8YjewMddouUmfIoPPvgQlwkVx4rhLZJVBMCGmJrDDo
	 r5/1p/WLlgk36hpmbzP01ED9O4VIdeOLB0jhG4lPb3uxhdpmtGQ6do1P1L9PLaSU8O7tM
	 zGO8K79y0WgGW2E2DKg6BFnUsOnENC8I6uPtPdLkDGIPZJgTdGOUb1pA7FGAC1t30NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N4OhVllR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44DE7606A31A;
	Mon, 21 Dec 2026 16:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=N4OhVllR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7BB51F000D9;
	Mon, 21 Dec 2026 16:23:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870200;
	bh=26kNNiQZKrjHqONSyjEKdCr1iA+StO6gNiugdXWqFXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N4OhVllR4ubhFqnNQ9cSwam+CvTavvZrgBK4qjbpQItLg10hVjR4RiuttBZkSxuog
	 2RwG02mO9TMrMPCCj6229TpjLf7hNZhTRjP71KcPo9/dfsSPTmU5wF+1mXbD0oL4T5
	 jHpk2NqvwvZar3uIipmNmJJbj4GYvjluPN2T+iC8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jinyang He <hejinyang@loongson.cn>,
	George Guo <guodongtai@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 324/336] LoongArch: Fix PCALA64 relocations across a page in modules
Date: Mon, 21 Dec 2026 16:54:25 +0100
Message-ID: <20261221155110.921292927@linuxfoundation.org>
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

From: George Guo <guodongtai@kylinos.cn>

[ Upstream commit c04d2157ec0a5a9034af5eb2bc4114821e08ac51 ]

The extreme code model builds an address with

  pcalau12i  rd, %pc_hi20(sym)
  addi.d     rt, $zero, %pc_lo12(sym)
  lu32i.d    rt, %pc64_lo20(sym)
  lu52i.d    rt, rt, %pc64_hi12(sym)

Modules use it for per-CPU variables.

LoongArch psABI computes R_LARCH_PCALA64_LO20 and R_LARCH_PCALA64_HI12
relative to the page of the pcalau12i as lld and BFD do, but currently
apply_r_larch_pcala() uses the page of the lu32i.d or lu52i.d itself.
When the sequence crosses a page boundary and the 32-bit offset to the
symbol wraps between the two pages, lu32i.d or lu52i.d gets upper bits
that are off by one, and then the sequence silently addresses the wrong
memory.

LoongArch psABI requires the four instructions to be adjacent, so the
pcalau12i is at PC - 8 for PCALA64_LO20 and PC - 12 for PCALA64_HI12.
Use its address for these two relocations.

Cc: stable@vger.kernel.org
Fixes: 9bd1e38032fb ("LoongArch: Support PC-relative relocations in modules")
Reviewed-by: Jinyang He <hejinyang@loongson.cn>
Signed-off-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
[ sashal: Kept the existing 64-bit-only form of apply_r_larch_pcala() with an s64 stack and no CONFIG_64BIT guards. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/module.c |   29 +++++++++++++++++++++++++----
 1 file changed, 25 insertions(+), 4 deletions(-)

--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -313,12 +313,33 @@ static int apply_r_larch_b26(struct modu
 static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
 			s64 *rela_stack, size_t *rela_stack_top, unsigned int type)
 {
+	s32 offset_hi20;
+	Elf_Addr pc = (Elf_Addr)location;
 	union loongarch_instruction *insn = (union loongarch_instruction *)location;
+	Elf_Addr anchor;
+	ptrdiff_t offset_rem;
+
+	/*
+	 * In the 64-bit sequence
+	 *
+	 *	pcalau12i  rd, %pc_hi20(sym)
+	 *	addi.d     rt, $zero, %pc_lo12(sym)
+	 *	lu32i.d    rt, %pc64_lo20(sym)
+	 *	lu52i.d    rt, rt, %pc64_hi12(sym)
+	 *
+	 * the upper bits are relative to the page of the pcalau12i, not of
+	 * lu32i.d or lu52i.d (psABI v2.30).  The sequence may cross a page
+	 * boundary, so compute them from the pcalau12i.
+	 */
+	if (type == R_LARCH_PCALA64_LO20)
+		pc -= 8;
+	else if (type == R_LARCH_PCALA64_HI12)
+		pc -= 12;
+
 	/* Use s32 for a sign-extension deliberately. */
-	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
-			  (void *)((Elf_Addr)location & ~0xfff);
-	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
-	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
+	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
+	anchor = (pc & ~0xfff) + offset_hi20;
+	offset_rem = (void *)v - (void *)anchor;
 
 	switch (type) {
 	case R_LARCH_PCALA_LO12:


