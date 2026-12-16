Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440994;
	b=wymkCJMoXPU9j1Ghr/Zm4EA5W9AL23Dvw5OH2N5Z9Vx0N0m5OFBRxqWRbNHohjJu2L3t
	 jCkaz6XCF7iuAEVEeqNn87vxqRnzWOBk/Y1K8u2alaKWyCnoMZxR8wxW5f+LSz6AKtmhW
	 8XCfxQBHKruw9B4Bige0z0nMFddE5cxLYZCC3Ttt7iYOk7hYQHt4l55CQagwOWw1lp4qr
	 q8Ea0ZAJXw/v5tdAUC5pjpqXJat49WQiSTYMge//6Hv13gNL3Obv4DL2iZI2QN+mP1reN
	 VyIIj409jR+jn7gR3IVFRrOwyLFscNhGcCrFDVp/sIG9oyk2O1Vl95KWdDJJgrh4Eeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K/AzZWA0ll3WQr7YBaER985qvRQOnca6Llcan4Sc0YU=;
	b=KmwftQlFddJ2G1cG/1rCI2+bbGYR5S+9uLv8aNQgUS6G2ilyDqAJIWYJJD6DRhuRigwC
	 A43TNnD5tER0Pa9ZSMTP0oFBhYm1FHLfIAjsPT/Cn4/b5N3rJGK54Hh2jBGNJX1ybzmAE
	 xnKWbOJL6O2rSokrNxPQ/NVSy0bIFHvNo7KftBMk4neYK83PdpWRIkwSKypn7rvZ3zbHq
	 YWZfBtoCvaLvrol4vWXhzCVjDBsKjydRrFypYJcXOefpp5ABi0pPRGb8bPpenwYjRC29G
	 NF3+1jZoGfsfIuor8nQAV+4LHhcZJZukUJg/DUHCp19ig6X4xn1kD1NQkafGNCpQhpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZOZ82fCf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7F7606A31D;
	Wed, 16 Dec 2026 17:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZOZ82fCf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CDF51F01567;
	Wed, 16 Dec 2026 17:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440994;
	bh=K/AzZWA0ll3WQr7YBaER985qvRQOnca6Llcan4Sc0YU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZOZ82fCf9raPSjsqco44zTz85YXuJaTtYlv+FvkBXYm8LMuT7tXAjwZuQaAEHSSnK
	 bpOxCfXfFk6UXu3ABPeywu2PQi6S1pE4e2PgbpfGxiygnSdnF5qw7Z/ont/3pd2VgH
	 sZLjS4LS8HoLACptZeYVe6AsTLXklz4lkzIUynRg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Muchun Song <muchun.song@linux.dev>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 228/747] riscv: mm: Define PAGE_KERNEL_RO
Date: Wed, 16 Dec 2026 15:44:58 +0100
Message-ID: <20261216145311.986636728@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 14bbd90c28496..9457626f68a4e 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -188,6 +188,7 @@ extern struct pt_alloc_ops pt_ops __meminitdata;
 
 #define PAGE_KERNEL		__pgprot(_PAGE_KERNEL)
 #define PAGE_KERNEL_READ	__pgprot(_PAGE_KERNEL & ~_PAGE_WRITE)
+#define PAGE_KERNEL_RO		PAGE_KERNEL_READ
 #define PAGE_KERNEL_EXEC	__pgprot(_PAGE_KERNEL | _PAGE_EXEC)
 #define PAGE_KERNEL_READ_EXEC	__pgprot((_PAGE_KERNEL & ~_PAGE_WRITE) \
 					 | _PAGE_EXEC)
-- 
2.53.0



