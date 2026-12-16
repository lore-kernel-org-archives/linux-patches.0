Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442843;
	b=HMZeAUFAz4esn6kZ3kSM9ZjQQcfSD4QKrc0efyagOBnb/oKB5za9U3dDlYX9YsRxu46A
	 ruiRDAg43lsCW8mzYxC0djoBbBlt7YdAjt3/2mJM1hSQnJMF1XmQzRGxTqNHOnXqcT+A0
	 EdPhZcNJuGm6LjlqaFvLMNnIFu1lbQbwe7JgTuSToZkw3ZZJWo7R/f2eVuangzyNWx/lR
	 oPIejVXxNTRvz6CcV8sZLjEcya3a1RvC11F4KvMjE+7ZlVnrbxBYzGCBCdlXjRtzkGirW
	 3ZZjhu+1VOiEfw5iTXX0w1UWHUnI1ig6dtSSiG77XrDxm5AOFUeOAhefmTkScjU9qaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2RIWH+GPX3LYKNVWYbVmQlPaZ81u7n1sblqyb2xDKGg=;
	b=I4jMdrQ0164GsfX9rR0joGaAVSVN8OnXMkoDRsuLZ7oWgZQqYgTYkQHQYxd+hwTP7dzF
	 eTpocmzVGvvPKkrin4rluzdMDgZA45X3ezUuLBheYtKHlXMaVV0Jrn95jtfq0fmcr5DIN
	 9JHqH/5s0o6l683wKrF7yGJQSOzztGqUuwFh/33irs8j7lxF176sf7kjB3gYg4bxvHR82
	 ISJ/36mI0n0HP10Vm73Rk6XLz9NXVc+Z9k2b8iuNzJFh86HVI1YUoDdnoUZeOgPv6ywCv
	 1GPk3XLHlRybrTAxKtrfYYCa3E3h0ZzUh/+wczwc/g9hMdoAlkbl40yAiBPN8ajyy6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CM+3/pP4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9050A606A331;
	Wed, 16 Dec 2026 17:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CM+3/pP4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A771F01565;
	Wed, 16 Dec 2026 17:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442843;
	bh=2RIWH+GPX3LYKNVWYbVmQlPaZ81u7n1sblqyb2xDKGg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CM+3/pP4mpAqijEa7V8s4MJDMujruRO5mSl+wKDOguHSHee7RuDU/M9epiDtDKLYQ
	 y/21F3j7WhWzeuJjS8StK9PiTA+QtN58yzo3Ap4ozKDX+Q3PjOSgk1RniBU38I43Nm
	 /DlSzf6Bsfrtp13shoevPGgyJodjfxv8C6S7zgCw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nickolai Zeldovich <nickolai@csail.mit.edu>,
	Muchun Song <muchun.song@linux.dev>,
	Jisheng Zhang <jszhang@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 180/631] riscv: mm: Define PAGE_KERNEL_RO
Date: Wed, 16 Dec 2026 15:45:56 +0100
Message-ID: <20261216145258.938203016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index dcdf285b63c11..6bad65d1645c6 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -199,6 +199,7 @@ extern struct pt_alloc_ops pt_ops __initdata;
 
 #define PAGE_KERNEL		__pgprot(_PAGE_KERNEL)
 #define PAGE_KERNEL_READ	__pgprot(_PAGE_KERNEL & ~_PAGE_WRITE)
+#define PAGE_KERNEL_RO		PAGE_KERNEL_READ
 #define PAGE_KERNEL_EXEC	__pgprot(_PAGE_KERNEL | _PAGE_EXEC)
 #define PAGE_KERNEL_READ_EXEC	__pgprot((_PAGE_KERNEL & ~_PAGE_WRITE) \
 					 | _PAGE_EXEC)
-- 
2.53.0



