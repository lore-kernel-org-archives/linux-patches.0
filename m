Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438070;
	b=5sYFaIYviE0MGOoiVGvAfVhqFOad8hpnJjAfBdobNaiqBtbjjvPTd2iJCgfXEV7V+3X4
	 Lmx+eMx96XaKZ3Hjh4R4zViBKCn00nzQl5hJ1wdkIxLUuOBslg8KPjRl2uEuEX6a938UZ
	 MWIvahwcB1TnzzT5iJhqY82h0hkq3qp/NnVOUQOIoFAIkiRffwEBxiFikWpTBeGb4GLy/
	 8kPEhRTUPcu22nLK0hQEb/VMkxKrCqb9GqWwcjyxDdsA1Y1Sib1bkFjlK/J+N3CmaV/yY
	 Kahsn1prgLADYRrBqMQknmCbBhfzf9Zu9RafG5i696Yg7Qn0R9TsqxjX5ACXdmMhNjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AP9M83BW6hY2Zz6qmMNFvfacn0rZswfXhyep4gLb3Vs=;
	b=zqPsoIkVpfRWVQK5kNtcbLhQ7k6Z56dpfUeioal01+JudDI0r/GFCDq0rcx2xitvczdV
	 SEW0Ev32Ok5qsyEapcknvcp4LhkbY4UwszUyAe78VYgGleLt6xH3o/EEzZaI7um1ZHsh2
	 m2W/m75W0A1Eqf7Pa8mWfJw3daXT4/2k8FrmpQoNru+Qlw8gHCZqecMfySmFCdOVsrsOl
	 FfZ6KbQmnUJEPrz605sdV4eBfaS/Go31Ed4o8VUKtNRJ1WmyDUSx9hAokKVrzjHkUXkdK
	 HYHvjMNih9bt3HQ4iCHOj1b4g7DhUbu7aNZUHHqIQmrqNXCklvdG4zZVlGBzczejzZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BdMkf6zc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E87606A31D;
	Wed, 16 Dec 2026 16:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BdMkf6zc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59441F00936;
	Wed, 16 Dec 2026 16:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438070;
	bh=AP9M83BW6hY2Zz6qmMNFvfacn0rZswfXhyep4gLb3Vs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BdMkf6zcmLE7ix8SPk5vPnbcCkwJD5RGcGK8JRVpLzo8TwI/vJ3EDV3Nlr70+GI9c
	 Dr5YK6onU7ldeYW6JamLavMROpISH/5XwCYQXuuG8M1br14Tb43qXC3hl57HFLrHHe
	 uoHVrsLAhRq6LoGmGF9Z+X5UDCaW2RZNR3bN063Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Muchun Song <muchun.song@linux.dev>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 211/986] riscv: mm: Define PAGE_KERNEL_RO
Date: Wed, 16 Dec 2026 15:41:10 +0100
Message-ID: <20261216145334.524968685@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index bbe1bbe5e8037..a500c47ec4a4d 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -203,6 +203,7 @@ extern struct pt_alloc_ops pt_ops __meminitdata;
 
 #define PAGE_KERNEL		__pgprot(_PAGE_KERNEL)
 #define PAGE_KERNEL_READ	__pgprot(_PAGE_KERNEL & ~_PAGE_WRITE)
+#define PAGE_KERNEL_RO		PAGE_KERNEL_READ
 #define PAGE_KERNEL_EXEC	__pgprot(_PAGE_KERNEL | _PAGE_EXEC)
 #define PAGE_KERNEL_READ_EXEC	__pgprot((_PAGE_KERNEL & ~_PAGE_WRITE) \
 					 | _PAGE_EXEC)
-- 
2.53.0



