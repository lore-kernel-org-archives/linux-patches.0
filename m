Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870090;
	b=fcCnx8rNqUktlsKomEIGyAnVb6kh2jJimB7aN3fs6jPsqTw1FSkwSGqXmyhDtqB03Wg7
	 EiMY019jtRVVhLpIuSuNI6SQFbypEdMCIFltBKciLGaCX20JfPx69EQHbIj23qg/0SPWj
	 A8r+SfPUDOUN4DPZJh3yOX6LNFA19CQr4aIUSn0jHYbPCBD1uLUuZq//yd/3vHDdRC/iz
	 lXuOfiHHB50WhvkXIT4ZfDGBEV/FrtWDi7I4Kw60ZgfpAW0QHHB4C0guH/v3tqoSyLxBh
	 QDsk/DU+A1DL0a+Prz1cneN2Fwptc+vW121RW6NzCGRHrpQe4/vDJwMNPtEUxfmCqdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sO3b01U3GwtzMWE7E/PZ9vZ/BTin+VjXCWSdWnylrlA=;
	b=mqQoeUNJtidxPp3putcp3w549FX7kcYyQPxJQ0DR0eHt755jZxosLuzAF0AcuTm9nYS1
	 xUmUnSVU1o64xdhqoFeL7rKn/opJxlqNYdR/NEADJ6vtMJDwRUqaRxetxrIG4rb/J6SRy
	 SZF/OCoU7AfnTiVKZjkt19jMI0PhwlHVxGfC4kv5x/Xo8KfFP32izl0F171tsOE/qWfNk
	 kJ/jzkgwIRXaAK3iVXfsAy+XcCxTvhyyptKxtmeXqRZ4AzWgfG7s3ET5g7wC9+dgyPRts
	 D93JiljmBJI1RFRBUNUlbywFPQd2hoaT4S+yHUJ2J0/sYPFwCo9su4OIPIT6mGHRwkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="wJA9g0/o";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB96606A31A;
	Mon, 21 Dec 2026 16:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wJA9g0/o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9973D1F000D9;
	Mon, 21 Dec 2026 16:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870090;
	bh=sO3b01U3GwtzMWE7E/PZ9vZ/BTin+VjXCWSdWnylrlA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wJA9g0/oHp78lNux8+7+cZF4YGQHqZS3yld9CmE3y5wib/PwlpAvyhYvm2DxXJs0M
	 7XbNBPYLwcPFHx19yVab+BRVp0ManGnE7rObToEt20wt949ZXsoJ0212bp2GrKSgK8
	 D5deOKqxXUUqrwYqUYYSJF5cwrBG19f3I1nlitLA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Padhi, Beleswar" <b-padhi@ti.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 297/336] ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch code
Date: Mon, 21 Dec 2026 16:53:58 +0100
Message-ID: <20261221155110.276397342@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit 188f388188bbe19a5544a93d52f3abbf2a38081a ]

early_fixmap_init() populates the fixmap PMD entry with the physical
address of bm_pte. On platforms using early_paging_init() to switch to
a different physical address space (like Keystone 2), the remap code
doesn't update that entry, so after the switch it points to the old,
no longer valid physical address. Any early_ioremap()/early_memremap()
use after early_mm_init() then hangs the boot.

This went unnoticed because nothing used the early fixmap after the
switch. Commit aa05faf81583 ("of: reserved_mem: allocate and map the
reserved_mem array early") started using early_memremap() from
arm_memblock_init() and exposed it, breaking boot on TI K2G.

Fix this by adding the physical address offset to the fixmap PMD entry
in lpae_pgtables_remap_asm, together with the other page table entries.
To make it possible, make asm/fixmap.h usable from assembly code.

Closes: https://lore.kernel.org/all/b6c27681-f4c5-491a-82c0-7475e256f881@ti.com/

Reported-by: Padhi, Beleswar <b-padhi@ti.com>
Fixes: d8dc7fbd53ee ("ARM: re-implement physical address space switching")
Fixes: a5f4c561b3b1 ("ARM: 8415/1: early fixmap support for earlycon")
Tested-by: Beleswar Padhi <b-padhi@ti.com>
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm/include/asm/fixmap.h | 10 ++++++++--
 arch/arm/mm/pv-fixup-asm.S    | 10 ++++++++++
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/fixmap.h b/arch/arm/include/asm/fixmap.h
index 707068f852c27..2d623537320e0 100644
--- a/arch/arm/include/asm/fixmap.h
+++ b/arch/arm/include/asm/fixmap.h
@@ -2,10 +2,14 @@
 #ifndef _ASM_FIXMAP_H
 #define _ASM_FIXMAP_H
 
-#define FIXADDR_START		0xffc80000UL
-#define FIXADDR_END		0xfff00000UL
+#include <linux/const.h>
+
+#define FIXADDR_START		UL(0xffc80000)
+#define FIXADDR_END		UL(0xfff00000)
 #define FIXADDR_TOP		(FIXADDR_END - PAGE_SIZE)
 
+#ifndef __ASSEMBLER__
+
 #include <linux/pgtable.h>
 #include <asm/kmap_size.h>
 
@@ -63,4 +67,6 @@ void __init early_fixmap_init(void);
 static inline void early_fixmap_init(void) { }
 
 #endif
+
+#endif /* !__ASSEMBLER__ */
 #endif
diff --git a/arch/arm/mm/pv-fixup-asm.S b/arch/arm/mm/pv-fixup-asm.S
index 1d9f52c71ad0d..4894dff3a0fe4 100644
--- a/arch/arm/mm/pv-fixup-asm.S
+++ b/arch/arm/mm/pv-fixup-asm.S
@@ -9,6 +9,7 @@
 #include <linux/pgtable.h>
 #include <asm/asm-offsets.h>
 #include <asm/cp15.h>
+#include <asm/fixmap.h>
 #include <asm/page.h>
 
 	.section ".idmap.text", "ax"
@@ -50,6 +51,15 @@ ENTRY(lpae_pgtables_remap_asm)
 	adc	r5, r5, r1
 	strd	r4, r5, [r7]
 
+	/* Update level 2 entry for the early fixmap (points to bm_pte) */
+	add	r7, r2, #0x1000
+	movw	r3, #((FIXADDR_TOP >> SECTION_SHIFT) << L2_ORDER)
+	add	r7, r7, r3
+	ldrd	r4, r5, [r7]
+	adds	r4, r4, r0
+	adc	r5, r5, r1
+	strd	r4, r5, [r7]
+
 	/* Update level 1 entries */
 	mov	r6, #4
 	mov	r7, r2
-- 
2.53.0



