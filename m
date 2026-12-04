Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381916;
	b=mzNW1TX548AXcTZaDyb+coxatO6HGrNyFkSZk1A64K7kzDcgKzjjIrDE47+yltB1eByu
	 g20AV6l/eTNrs6y6BN1ztosgasvZOU+G9Rpn6dPcBwAD6Wv5RrWSeC71DweOpd3/JOX5a
	 N/fR7I3aVNLCVAdaoeRCjUt/TKUladrwSiUhFFZikzBdh2MkHAu2ndqFYst2qU4bU306d
	 BsPwONeBaLZfmjthaFCuP4tT09WLUBnHmrE0eRpKenZ5qLvo6gt3Qzd5jmmGMYl5yk0Fo
	 yOGxLWYTRl0Z4Y8E20QcQNZnxhwL1wGnisk5ePvV493YzIUqfZ0W1uCESEWYouqBi4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAy3iR1WMg1qLLqaB3TrClltKNzjIZMbHfL30cgkrMk=;
	b=AFcVLZbBlK8OkhjMEkl0q+o7BN6G6gvNcRaraUuIrHXzGawac1bdeAF7LBBIa/l8OCLc
	 BZKH/93N4evRFpG26IBQBGBfw15Qib5fCXZjgPLF4zoF6YOi60xxCuMUQ6v76zXHfc7x9
	 +1bIU2UK8HSdCVqpVuL7gcu8NMgjGrDIEATgDHu57qOFlO+VJKL2xhNkQRKy3yHDPlBnz
	 2J2vVY4aT60RJSBshVfSrnXzbu/GuR7qvXkBvHFPZUG8l5dulxCFCsns//VMhXx3/KMZe
	 vO0tddXti/HVLVrhu4Ies2/BqhrJsIvsj8UNfh3v4SDQuoIoywvJAsUAn+uoUyrpUlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAnWH+L3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2682606A335;
	Fri,  4 Dec 2026 10:58:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VAnWH+L3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FD51F000C2;
	Fri,  4 Dec 2026 10:58:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381915;
	bh=IAy3iR1WMg1qLLqaB3TrClltKNzjIZMbHfL30cgkrMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VAnWH+L3pid5FTug2QRwHe1q+gw+8trvW0acnkoqEWvmyJIvQFhOIlNa6B3WtM+Jq
	 Y3iFq86pgvcCcFCL1noB8Nhef+YU4pYO09CBbZTBYChUtu+fhs42+W9P9wOjPughYE
	 +BQTw2UEpKKcq9N0oI9PzsCAU9nhPcmoj12jMRkc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Han Gao <gaohan@iscas.ac.cn>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 226/703] riscv: efi: Map runtime MMIO with device attributes
Date: Fri,  4 Dec 2026 19:02:05 +0900
Message-ID: <20261204100633.840823060@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
index b64bf1624a052..0cf27d4e10f0d 100644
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



