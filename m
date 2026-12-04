Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383582;
	b=Aj8pK/MUGcGGIXZ+zijurbzleSTGe+TZXsZgH7cc7eLZL/7GI8HlQFyaRWMcZ2RsBK4g
	 wNIF0QklpJY3IUINW0Byl9ldlJZhvvoFJh1FgmhXkIl3vRt6xwYxfsvP8mof6m3fBrOPQ
	 b+Z9mrUW934VQNx9WrsOhGgNg+HNLJHYBRX/yK7k5x2azZcKm2VQneY+kPyfak3Kz1kK2
	 d31VRwSDC2S0ghf4B6TAQEPF4pKPYmHDS8JZbsEutjm582tRWdka1er+4vN+FWqWUTRRK
	 d5VfUq+AMRZki66d5G6jAM31Up0LQK0gSXV3XudkcUXvHuse9LB4ls9xywzqfCwzbQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383582;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v+Ous44mHFQI0mJNTLBTkSv5hLoMUfmzvW/LQqKhucI=;
	b=wyUXAZdN0L4S0QKCIAYtJRgKucG851Cf7L9y+NMwklh6wgQ9z7EuYdEc1hzT6K7vWs0R
	 fKPmLNeCYaXTWa5MrzsNg/Kg9I/PIKqHEE8I0f8ad5Z75lOeBUC9F0t3+v1WkCD80WVek
	 w54gcVxHuLWH85V1jr+LURuh2t71eFYghHLZGMNA84y+73vJPHqGQ7Soe50+pfuwXnfCh
	 GVVXWqpzUx2u7cAjS3hJqYLWl7bhkqxjEsbozB9HlFX/o1eB9jJFaiXf9tgjLvJDfw0Xm
	 fpX5F8eAlnyCAqIupeduq2QW2WQtr6OBP5pAe3tIkwqmrKE+j6ie6hvSDSyX5BhL9AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qv0ypzfu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C60C4606A330;
	Fri,  4 Dec 2026 11:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qv0ypzfu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39D821F000CE;
	Fri,  4 Dec 2026 11:26:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383582;
	bh=v+Ous44mHFQI0mJNTLBTkSv5hLoMUfmzvW/LQqKhucI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qv0ypzfu3O1IoiSkL7ZxRmq1ASGAboPg55gGNpLhR2eZRfmDHEAl2jZW+wqmodPiQ
	 561rJqfNGNssKC0iP4JfRQPF9/W7A24gKWD9nw7om5s+dPy+1jdgTMr+HtHX4+VPfp
	 rRS7ALoE0EWTj3GiffpHzw25Or0D5fYhmbTZr6gY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Han Gao <gaohan@iscas.ac.cn>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 233/555] riscv: efi: Map runtime MMIO with device attributes
Date: Fri,  4 Dec 2026 19:04:36 +0900
Message-ID: <20261204100618.097116597@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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



