Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916985;
	b=YZdtNt/qvEA0K7de15Kx2+OgwLZjWQ96RtP3frww175CKf0KdNMbYp4K+jcSirltoinf
	 8595uWpYMu+c1BVMpBAqTC0pibLlTjnK9ZhrUj4NNBUtrYjgBcCGkSuywPU81qsRlA4FS
	 kjJr/nEm2N4Akqmgt8rYIVjXC024ZKBEx47+15E7XxL10O6XTY1TrcUqZcXKOMi55YECe
	 YTzPH0/TIqnbdr9EyVVP4urSPpccVPR8HZI/twuvBmsbnfzpVxnuYKly+Q6p5BGVosXre
	 eZS25+4dnN8v8iX5LedOc0zIyHXoXhmFbdpMqcluLrpqpvplZCrGGOSf3AusxRM1ohg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dQYYKT3QEsCJ5ntLQobrsib099oXcltF6X6aQkApzlg=;
	b=ZDfF159ULYL47wURzxDlDrZ80Ai9URmHGEDBEr17lGuLZUjBYGq9xU/A9BZYBs7ikDN+
	 ArTXYvPTozs0h7xpc9/t8RKPvKUhjkXrH1+iXvTbtoysqeLfyTcAba7iqyen8QMZ9CRz8
	 omYwx+6p3FMwyibq9TmvbtpTgyuCtwA0A60K2BEOX+kaN9hFxnUbBPART2ch8PSm+1rqd
	 gru09Swej0vXDHQV3PgpjbgxRjt3nCH/blP0rrUwn8EvcBYCgR6hd0q0MOi40vwr0X+Fz
	 a7LqzKDlKykpYYbc1APR+KLcfY4WXfRQ+Hi28uCf/ugDfEXsbFxJ+KAGM1Mzhc9HQsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gjQxHcEg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51AFD606A31A;
	Thu, 10 Dec 2026 15:36:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gjQxHcEg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A68301F0092B;
	Thu, 10 Dec 2026 15:36:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916985;
	bh=dQYYKT3QEsCJ5ntLQobrsib099oXcltF6X6aQkApzlg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gjQxHcEg9T/qUNTugXA4GdxtsCDKra4dwNm6dbYR9fi20Kkc0fpXWL9n2beOYVNmv
	 17K7U50PuIJQ2V2u/txj/Af3X4r+RRciKOtYpHy6xGCcpFZsw8jaesZ3Ml7y1qkdl+
	 0Cn6ujIBs/fLYriPCUbIOQjEqpohQZzWFRaJ2tHw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 070/443] riscv: mm: reserve the DTB before scanning reserved memory
Date: Thu, 10 Dec 2026 14:34:33 +0100
Message-ID: <20261210134021.795813277@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Moved the early_init_fdt_scan_reserved_mem() call to follow the DTB memblock_reserve() and sit before dma_contiguous_reserve(), because the surrounding context in setup_bootmem() differs. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/mm/init.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index d6cfa7de010a0..92f04404932a7 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -251,13 +251,6 @@ static void __init setup_bootmem(void)
 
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
@@ -267,6 +260,13 @@ static void __init setup_bootmem(void)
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



