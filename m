Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914088;
	b=a1wWFg89+1CWo/kzBLZk61935tnKxYKQ1XdUoMahsjQH6ogD1sEUrf5FJEtC+LNkh0am
	 SEwJguha5LkFasI8jzlrxGh9ERFg9inusyuslwl7+gd3wIhcQLN4qOWMpgQc4xv/xmJHT
	 ndDzvTSchspC0cgn9IzfEcIlpRq8d0jDLvmH96Wkd0LLFs0pmQONKj6GBu90Vbemm5Fa2
	 J/y3MdExSM1SKKH1+yM7StAotLg8C5i+33aHWJ04Nr/O1YteKe++T5U3i6C2/h8wwk7mT
	 XCkr/qJysznYOMKrRuax1Xhh8xpmMcrtumXUS12mz4HySGs3B8fyyxDnlXV6go4XcPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N1PgzEplCWlpPECqVqTOwAWV+Nbi9W84B9ZygjXU72A=;
	b=SCuOYnA7hQI8Tw5QTx2fp2mNwahAiO7I/a74n81+JKraUHq3HHxMpqqe4lVye5JYGj7x
	 0Qg7+cUVGPWrIxOOBAOKmqBFQMkHHvhM67aUOz5fifzNPL1NlGBj6toCZfoVmc/molmv7
	 fcBk4iRP/YuY8/n63lByjWISjLamYKAzZXuq2FyAkpS61fN9ZQggf6CUpggxw8CAmKHBg
	 GUakspb0ZMIQY1BLUc3ApeuvoeE2PAU/Zvg0lua8n6xq6jrVksJOWxqgmKGv9Ccs34AX2
	 pIK9DB6/g/rEkM3U6Brh5BPh1oIsjuIeUXamDwmqZVnuIB+MaK5PsooOi61SgIAFAuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boyvpjNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5524606A687;
	Thu, 10 Dec 2026 14:48:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=boyvpjNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 484621F00A17;
	Thu, 10 Dec 2026 14:48:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914087;
	bh=N1PgzEplCWlpPECqVqTOwAWV+Nbi9W84B9ZygjXU72A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=boyvpjNNbxoiBW7yyYiOLCpvcho2VwwZ3cmO4Alq0vean2DmXK/xDP8DSHsejvjXW
	 /Ixzmiuacd9HD2aFwVbKwqL0wbsopW2zXv7M4/QxDbU6MHUr2rcudMF/0s2G6+htrd
	 cVwB8x1CZqtq3eZfLN2KnLjR+FU6yAx+ijOWmoN8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 104/592] riscv: mm: reserve the DTB before scanning reserved memory
Date: Thu, 10 Dec 2026 14:32:55 +0100
Message-ID: <20261210134035.032242613@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Marek Szyprowski <m.szyprowski@samsung.com>

[ Upstream commit fc91dacd0c2b4f9ca7e0ce30016f5aee6256cba5 ]

early_init_fdt_scan_reserved_mem() allocates memory from memblock while
it scans /reserved-memory: the reserved_mem array, and the regions that
are placed dynamically by size. On RISC-V the DTB was only reserved
after that scan, so memblock could hand out the memory the DTB occupies
while the DTB was still being parsed.

Reserve the DTB before the scan, so that memblock never allocates from
it.

Fixes: ef69d2559fe9 ("riscv: Move early dtb mapping into the fixmap region")
Closes: https://lore.kernel.org/all/b71ac175-fba5-4f61-bbdb-0b98dec9ccee@samsung.com/
Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
Link: https://patch.msgid.link/20261104104604.3370384-1-m.szyprowski@samsung.com
Cc: stable@vger.kernel.org
Signed-off-by: Paul Walmsley <pjw@kernel.org>
[ sashal: adjusted context in setup_bootmem(): the call is placed after the DTB memblock_reserve and before dma_contiguous_reserve(), since the surrounding code differs here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/mm/init.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index e52f7dabb370c..b19df2a592c9e 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -298,13 +298,6 @@ static void __init setup_bootmem(void)
 
 	reserve_initrd_mem();
 
-	/*
-	 * No allocation should be done before reserving the memory as defined
-	 * in the device tree, otherwise the allocation could end up in a
-	 * reserved region.
-	 */
-	early_init_fdt_scan_reserved_mem();
-
 	/*
 	 * If DTB is built in, no need to reserve its memblock.
 	 * Otherwise, do reserve it but avoid using
@@ -314,6 +307,13 @@ static void __init setup_bootmem(void)
 	if (!IS_ENABLED(CONFIG_BUILTIN_DTB))
 		memblock_reserve(dtb_early_pa, fdt_totalsize(dtb_early_va));
 
+	/*
+	 * No allocation should be done before reserving the memory as defined
+	 * in the device tree, otherwise the allocation could end up in a
+	 * reserved region.
+	 */
+	early_init_fdt_scan_reserved_mem();
+
 	dma_contiguous_reserve(dma32_phys_limit);
 	if (IS_ENABLED(CONFIG_64BIT))
 		hugetlb_cma_reserve(PUD_SHIFT - PAGE_SHIFT);
-- 
2.53.0



