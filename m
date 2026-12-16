Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433485;
	b=iZ0eqEcEBnw9La5R50QveuWkqm6FHj9vRZtCblFM8J4qkN5e5plNbgYtrHSFILajDNyo
	 kfAM7SmjWRfyC5dWwxlGIT8EQdyOqv1wrgXwzQIRpwfeA/KrBi6n4h9h3k6SRQOOG32QT
	 UbufIwfER0FqL1I4J9g9YpdHCzQcz1g4QCo5MAVNOW8WMmcvXcx18L32CQKLcbsBwnyxo
	 xx2teGZJxbwwFEIJ4INxQBfY5F2Uqbs5A/o0RfNZteN9QhZz8mI+TFULL1s1iUjxDOFe/
	 WLLIzqKhUL4g19BJI5URjTZDn70qnd/YH3WPXp8hZ0KQpgR+VEdDjXT90kRHQpjbKAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433485;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7jxpEqw49k2fW2N3MBAX5jVAnUxNhCIQ9cht6dNPjpo=;
	b=SFmw8O7GYqHU8mEedr31tto2fJbhkkIdNrHvkbnjO9D+XgdUz+5yD3IULhUhBPaOvaow
	 u4eeh7PTTDxxFDyyEkzRMvAAZkv/I8meJrnRfiGs/dlf2ofTydS3lxTOkIHYxLdT2PMjs
	 bTKweM5MwfYmQU7G4Jz1HLGvCDLEDlBtu4rPuoGbAVANszss28I9yBakalGkZiQvpFvrF
	 PdIUEqM/ZeI3aPcdLz/lVWlvrypyw24pcd0x2beyVZnXUL7ebTdUFu5TlKQmxL98iPsNa
	 LUVYXndKpPzL9g1ut6cLBPxuw42sPOOETuf9HRaF0sSdwG/cazrh7810Vx442z6VHaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKAxlO2Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550EE606A31D;
	Wed, 16 Dec 2026 15:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IKAxlO2Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A69B41F00936;
	Wed, 16 Dec 2026 15:04:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433485;
	bh=7jxpEqw49k2fW2N3MBAX5jVAnUxNhCIQ9cht6dNPjpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IKAxlO2YSjvMbPck1JtQXtWxJRp4aTIv6zXe0+2EUlkvgUSFme0lCMBlV4XA7f11j
	 bSDJiL+fFSjjUOiydqSH7lvrpA0Na7J4VoSXy4j6MQfxVs8ENJPQaJfY2uWPJ7w8S+
	 wBA9ef+uG/5sGb1emq+SbFEKjfYFXoPF5rj8hZ8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Muchun Song <muchun.song@linux.dev>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0221/1124] riscv: mm: Define PAGE_KERNEL_RO
Date: Wed, 16 Dec 2026 15:39:22 +0100
Message-ID: <20261216145348.045252530@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Nickolai Zeldovich <nickolai@csail.mit.edu>

[ Upstream commit 551bdd6fcaba4ffc98fd95c4d969d4470eae580f ]

Kernel mappings that generic code creates read-only are writable on
riscv. With HugeTLB vmemmap optimization (selected by riscv and on by
default with CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON), the tail
vmemmap pages of every optimized huge page are remapped to one shared
page with PAGE_KERNEL_RO so that a stray write to a tail struct page
faults. On riscv that remap keeps _PAGE_WRITE, so such a write silently
changes the struct pages of every optimized huge page instead.
early_memremap_ro() (EFI system and configuration tables), the
firmware loader's vmap() of the loaded image, and acpi_os_ioremap() for
EFI runtime code and NOMAP regions, which asks for a read-only mapping
precisely to avoid a writable mapping of executable code, are affected
the same way.

riscv defines PAGE_KERNEL_READ but not PAGE_KERNEL_RO, so
include/linux/pgtable.h falls back to "#define PAGE_KERNEL_RO
PAGE_KERNEL". Define PAGE_KERNEL_RO as PAGE_KERNEL_READ. FIXMAP_PAGE_RO
then follows from asm-generic/fixmap.h: early_memremap_ro() now passes
0xe3 instead of 0xe7 to __early_ioremap().

Tested on QEMU virt (riscv64, defconfig with
CONFIG_HUGETLB_PAGE_OPTIMIZE_VMEMMAP_DEFAULT_ON and CONFIG_PTDUMP_DEBUGFS,
booted with hugepages=8): before, every vmemmap entry in
/sys/kernel/debug/kernel_page_tables has W set; after, the 28K of tail
vmemmap of each huge page is mapped R without W.

Fixes: a3c7d6b642e4 ("riscv: mm: hugetlb: Enable ARCH_WANT_HUGETLB_PAGE_OPTIMIZE_VMEMMAP")
Assisted-by: LLM
Signed-off-by: Nickolai Zeldovich <nickolai@csail.mit.edu>
Acked-by: Muchun Song <muchun.song@linux.dev>
Reviewed-by: Jisheng Zhang <jszhang@kernel.org>
Link: https://patch.msgid.link/20261018023649.798595-1-nickolai@csail.mit.edu
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/include/asm/pgtable.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 8b03b6106b59c..cce90c56b30f5 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -189,6 +189,7 @@ extern struct pt_alloc_ops pt_ops __meminitdata;
 
 #define PAGE_KERNEL		__pgprot(_PAGE_KERNEL)
 #define PAGE_KERNEL_READ	__pgprot(_PAGE_KERNEL & ~_PAGE_WRITE)
+#define PAGE_KERNEL_RO		PAGE_KERNEL_READ
 #define PAGE_KERNEL_EXEC	__pgprot(_PAGE_KERNEL | _PAGE_EXEC)
 #define PAGE_KERNEL_READ_EXEC	__pgprot((_PAGE_KERNEL & ~_PAGE_WRITE) \
 					 | _PAGE_EXEC)
-- 
2.53.0



