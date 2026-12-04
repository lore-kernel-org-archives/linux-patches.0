Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380326;
	b=syDstAjdCeNJDLAchcEHO5aBATWJ+p0gVHMwmwPiF9jCXTm6Eb5Du+i1PSRyXz/8Dlv4
	 es+VHRzkPvFSSo27zfWgBGMi7UAdDgvlEDhyF0RUnzG3QdEIGiQBNFj2P7egQp5Iezi9/
	 rRQtAo+LYYRqi+v8nJMzHVdei2O/FTc3upJAfc4OVdsTMmM6p5v4AQd0+oXIRWNdfRoLy
	 ZHQiglGvbOgVjernvEoEJqufwueNr8+rdAqNj1C3YtAyMZRpvgZWOjoag07Uf9Cyl91Bb
	 Gp1O6TzOc5WlXpWAMS4DQlxNydtaXGH1VEACIwG77dSw7crl0uTzFQNz9lzeV2l08mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380326;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eiE5HH4+jJm6nm9/2VzP/g2uUqRM54Ue1HfbXBr1Esk=;
	b=i8gArWwkEcRCAboi3AQ7TGL4BCXe89P3Y5iKht9jyazR6WUbdxyHB7MQCk7TE1x90wui
	 jRiQ+T7MYB2vZJW4ypim5w9iWuLy0Xx53/wlm+sdbrlt+mzv1QM91oUvSmzZ3eG95qyXm
	 q6yLBsXkajRfWGZtJfjIZqvnADzUOXImGJTLFVBT3FKHljWv/hXbJyZa6VH6nbquvGfKH
	 K47wQql9pIeFNcyJNYLNqZ3siHr3Bn/bgnxYEM8nUhq01E5MmgQvbhXurdA384ao9rUnG
	 8yAPSDTUurIuIspsCJRpsTwDb2R0iuy/BBFqHTSxWSYl0Zae/qruwXYA/R6ZNgmDi+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AO4n8kIV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68326606A32C;
	Fri,  4 Dec 2026 10:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AO4n8kIV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBF7A1F000C2;
	Fri,  4 Dec 2026 10:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380326;
	bh=eiE5HH4+jJm6nm9/2VzP/g2uUqRM54Ue1HfbXBr1Esk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AO4n8kIVHtH5iHu6XOuoAez038iTydaLIlqpON+zIae0p9jZKQuFf6JaBRRC7hwm1
	 LJPKCAD57s+XOzO0yNhGqYlmRY88aPBGKcxDBGVKfN5iDpD4fq9gSByNSM5CZpztnO
	 yWshZ2UXpClqmIKW5OJ7bx2ftj9lXHUuLe5t9zzk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Han Gao <gaohan@iscas.ac.cn>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 184/742] riscv: efi: Map runtime MMIO with device attributes
Date: Fri,  4 Dec 2026 19:00:48 +0900
Message-ID: <20261204100639.968578901@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Han Gao <gaohan@iscas.ac.cn>

[ Upstream commit 7d49d6e0898680925ea410cbb9d1a6a0e6441462 ]

EFI_MEMORY_MAPPED_IO regions are mapped with PAGE_KERNEL, so device
registers end up mapped as normal memory.

On Milk-V Pioneer, GetTime() reads the clock controller registers and
faults:

  Oops - load access fault [#1]
  Workqueue: efi_runtime efi_call_rts
  status: 0000000200000120 badaddr: 0000007030012000 cause: 0000000000000005

Use PAGE_KERNEL_IO for these regions.

Fixes: b91540d52a08 ("RISC-V: Add EFI runtime services")
Signed-off-by: Han Gao <gaohan@iscas.ac.cn>
Signed-off-by: Ard Biesheuvel <ardb@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/riscv/kernel/efi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/efi.c b/arch/riscv/kernel/efi.c
index 2d3cc57b45352..11e85d0ebc911 100644
--- a/arch/riscv/kernel/efi.c
+++ b/arch/riscv/kernel/efi.c
@@ -22,7 +22,7 @@ static __init pgprot_t efimem_to_pgprot_map(efi_memory_desc_t *md)
 	u32 type = md->type;
 
 	if (type == EFI_MEMORY_MAPPED_IO)
-		return PAGE_KERNEL;
+		return PAGE_KERNEL_IO;
 
 	/* R-- */
 	if ((attr & (EFI_MEMORY_XP | EFI_MEMORY_RO)) ==
-- 
2.53.0



