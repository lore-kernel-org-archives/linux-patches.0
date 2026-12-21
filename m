Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869320;
	b=Dv5DYJug5b04aaMArnRg4iJ60mPxKzWGqte5ynk+j5iy1QxoBJPzvzcktGA5r8Rs5rNF
	 xICEBdatCiXIXbZSTqUTZSpGp8X1cVzM62sipz58EAzfvibogdY34xKRwiWamrtWNBCYs
	 07E/1SWzDl6lDlxbZIg2v0W+3CV0MhHxh5EoJPAdQM7zc0ULAOfmqpd8a7+C9Pzen36bY
	 lfLcKM9w5WlaqUfmOO02Px20oDfswp1GEyZCvDvNCd+zNdL2VaDhgPb8gZTgemT6OXzde
	 Iwex+IvwUQN75/0SsIjfhFRCaIZ852AMRbFAL1oiDLAe5TGD7fOgByBHGJFTlc6IQZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869320;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+TmhKaZxenTGzbIUXFs7NrGt4pzaLbb9sBQmEzL0r7g=;
	b=LRa6soeAjEdFcyCkHASIKPYA++yaaxfsv8Uzcd9Gy5c9tVLtaSNigBdKgEX4BhtqntKX
	 Bk+uz+23XjTCexOGEN0mShLKhINdYMldZEVTZkgQBtD7EWNOGvVepuVUhxqozUndMdPl2
	 dqmA5DQgkbSNrvqkMbLID7S/MPuCQLjkmWuRQRtmLZWi/9RtaLbsorqKcW4HIgqyUmFPi
	 PA1yvIrizJW8d+CmlOia0Kvf5BKTuR7jmFXKS7fit2l/Vi8h/DbpER9N99Bj8tdKVccEw
	 URQX+lWmNg3dvptP4dT6S+U1D595gto8arc01wiI23wa735qz9KJf68S4AT/ewWqOIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r3uvbP+c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 448D2606A31A;
	Mon, 21 Dec 2026 16:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=r3uvbP+c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5DDD1F000D9;
	Mon, 21 Dec 2026 16:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869320;
	bh=+TmhKaZxenTGzbIUXFs7NrGt4pzaLbb9sBQmEzL0r7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=r3uvbP+c3Rf6iX98a/2VEBqcB4ciURYZ4+zYAoKPd9HY+iCuEght1V6kbtaSRZWdx
	 DMPPUkih5gb+y6d4ugHXTjFu5YZhzMqqsiXYVRnw2AqKoPgv8Eqs0uypB0VGA3NYYR
	 Z5dYP9dOWGQbn6kZkw/QZEjEZHs9kxXWysMHo+gI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Padhi, Beleswar" <b-padhi@ti.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 348/359] ARM: 9534/1: mm: update fixmap PMD in LPAE physical address switch code
Date: Mon, 21 Dec 2026 16:54:08 +0100
Message-ID: <20261221155114.101420552@linuxfoundation.org>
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



