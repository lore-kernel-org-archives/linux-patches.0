Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915598;
	b=KJdR4tBKhMQopapWqKFKG15Cvlnl0DQkuIuTCDod9g1VhGN3Vl7jlr42ETCiV/QP2UiE
	 GmFBJ0/pI6j0P+pdkqcLiqL3OSxZQFg2HD6qNHjY5crC3n7J2fe2rGjq34714cR4aVAav
	 Q+I6m6xEQgFB8lTu65BgB4fQBv7tS1P+yUfvGRYblNAjCcTbqRX3RK61sxwkkcRiwjkRd
	 MWElEgEbDhbr2ufktpftgSftDiFldnZfqzL6DdPEkyqcBs1eQ6q48oRdyGYeMZbJwt8lr
	 4tZ/JkbFOkPR5Mtp4DMRciV5hQgPgsxSn9bCV4C7ssaXyCxne+BU2joKDZAAQng0B8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915598;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y1517G5ESGmAZN/sP5JqIdQBcm3mY1MwnXuF4gn43Is=;
	b=hXSc6JxpD9myogmxW54m0om897QYMJKL2v2JhDXyCnaW7139jdvXTw3uhQtDKUr5lV+K
	 3YFrqSYm/jnDy5ypbCYbLkHgBcyMM16GIU9S5s17EgtqBArw6oaY2wNgyWz0joRiNrVLN
	 TKmDa0sKwTxhYKDlQv1/h0sw6eulsPphucQKliBIS2XCKvxX7Jj41KLPMkNY33kUI6u5k
	 4bG8fXTBODKtZxHURo8w+xTgqhWwDVfFUMc1v7MJ1oE4Avx6qY5Q7vplDHNoFMy96GKiO
	 2Az4IrDc3pKFeaU4mxGKSuGAorM5C33lhISh0g5lXded401+HEQCVi2L/pVhb6vkdhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TfOpkvmU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05C91606A31A;
	Thu, 10 Dec 2026 15:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TfOpkvmU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AB511F00936;
	Thu, 10 Dec 2026 15:13:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915597;
	bh=y1517G5ESGmAZN/sP5JqIdQBcm3mY1MwnXuF4gn43Is=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TfOpkvmU0ZZv4YptNorBpRIPACVcqquLjmHWC6qR9Tfc4WcyOdb8zznMXP36MHd88
	 /XXeDktsiz7R+4VD0iAfht6wLDdqBOyHth3pqhjdFafzeJbJ9F1Cp003gUCQnN2Ksd
	 QfoCLuoVGOugqWi44TBk+etLNutg3a08w+iioj1k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Paul Walmsley <pjw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 089/502] riscv: mm: reserve the DTB before scanning reserved memory
Date: Thu, 10 Dec 2026 14:33:57 +0100
Message-ID: <20261210134025.559304280@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: adjusted context: the early_init_fdt_scan_reserved_mem() call is placed after the DTB memblock_reserve, directly before dma_contiguous_reserve(), since the backport lacks the upstream trailing context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/mm/init.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/riscv/mm/init.c b/arch/riscv/mm/init.c
index 70d06dfa2a868..64750fb2f091d 100644
--- a/arch/riscv/mm/init.c
+++ b/arch/riscv/mm/init.c
@@ -281,13 +281,6 @@ static void __init setup_bootmem(void)
 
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
@@ -297,6 +290,13 @@ static void __init setup_bootmem(void)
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



