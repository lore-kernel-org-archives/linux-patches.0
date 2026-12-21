Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868846;
	b=37loE3WecLAArzbrkIBbr1BJiMK6oDLIR7q86Ue6dlADZpNTV0xc0WohRqrfWByBw4na
	 edf8f5IM8LaTWJonCPyq364UPW2cDRH2PyRnfHwxLg4wOkkiCtyJeZmv7lrWoG54CUrUx
	 ms71fEI975SK5teO1Es4iPInVKiZK1l/+Pa5Jzjj8R/fivFPMw3HOBT8OEXJyY8vPjdKg
	 wty6jkFSlqllcOhvCsG8pKA/oMlFehWXfDVV7k8idyuT7725agL/5qzHa6cc1Q8rKuFHK
	 rtKY27fEqnutGCpVqJ2lADkw609+tYdq7j9a+UIkFtoZo+7D+ezLVoGAYjkGRivPGhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868846;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uJk0SHhcUpeK79JTmfpjFALmNZ+d9PYElomoqYIPpA8=;
	b=g0dQcGEZBl7XfuFovxW7/c0Z6Yw6W3Ilxoqj4LFyUs3GPkUv7HE/DCvGc27B6gYWol9k
	 9oogGq3YiFXrSloUWLTJGKfHKgHSRF5HxtrPza2Aw/CvlrIQaTAv3UwG0SupsBcTNtW0h
	 qw/OwFYIwIDBQVt4g2Wxv66w1IbQhZoGAb5CrFP14k2QUQn2futFh/EsjjPH4qSJngmCY
	 sKZx/GnzgAwvWjmhTgVFSilGczcT/w1r13Ivtl2GDrV7URfpX0eLjFMhmmULpNhKPuh2+
	 97N8EuIrEeKRQSILHOt7Y7HkqoCPs3Fs4Jc1j+JYXlQYT3wq/bMB8fUmN/HQYPIcA2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IQa9mZKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E8F1606A31A;
	Mon, 21 Dec 2026 16:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IQa9mZKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0F3B1F000D9;
	Mon, 21 Dec 2026 16:00:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868846;
	bh=uJk0SHhcUpeK79JTmfpjFALmNZ+d9PYElomoqYIPpA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQa9mZKhS1me/Av5W+3ATWVI0JlwB8fpEoDxOBuG23MKB6NyhRB0nlbKa+7c3oKWC
	 93Hau4sgOFlSReCQmJB31/pDhE8cuLo+/81pkxef9NT2fgfcb5982domktuzjb+lfd
	 sLflKkAfe/fQSMW3mKC4PBxpkGzK3iNrM/y4zcAo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jinyang He <hejinyang@loongson.cn>,
	George Guo <guodongtai@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 159/359] LoongArch: Fix PCALA64 relocations across a page in modules
Date: Mon, 21 Dec 2026 16:50:59 +0100
Message-ID: <20261221155109.770313130@linuxfoundation.org>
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

From: George Guo <guodongtai@kylinos.cn>

commit c04d2157ec0a5a9034af5eb2bc4114821e08ac51 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/kernel/module.c |   31 +++++++++++++++++++++++++++----
 1 file changed, 27 insertions(+), 4 deletions(-)

--- a/arch/loongarch/kernel/module.c
+++ b/arch/loongarch/kernel/module.c
@@ -355,13 +355,36 @@ static int apply_r_larch_pcadd(struct mo
 static int apply_r_larch_pcala(struct module *mod, u32 *location, Elf_Addr v,
 			long *rela_stack, size_t *rela_stack_top, unsigned int type)
 {
+	s32 offset_hi20;
+	Elf_Addr pc = (Elf_Addr)location;
 	union loongarch_instruction *insn = (union loongarch_instruction *)location;
+#ifdef CONFIG_64BIT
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
+#endif
+
 	/* Use s32 for a sign-extension deliberately. */
-	s32 offset_hi20 = (void *)((v + 0x800) & ~0xfff) -
-			  (void *)((Elf_Addr)location & ~0xfff);
+	offset_hi20 = (void *)((v + 0x800) & ~0xfff) - (void *)(pc & ~0xfff);
 #ifdef CONFIG_64BIT
-	Elf_Addr anchor = (((Elf_Addr)location) & ~0xfff) + offset_hi20;
-	ptrdiff_t offset_rem = (void *)v - (void *)anchor;
+	anchor = (pc & ~0xfff) + offset_hi20;
+	offset_rem = (void *)v - (void *)anchor;
 #endif
 
 	switch (type) {


