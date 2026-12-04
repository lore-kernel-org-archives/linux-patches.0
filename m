Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389118;
	b=egcH3PI8ZR1R8tFIAN+KGxFPnYyLVDB7H0DG6Y/Twh7nW3UCFFEp7BmtvfN2mODHOywm
	 ezWdreOCo7W5huYn2446KpeTEZVY1rhpQD+VQHrkKqGENOeIhtqnUMPZRwhQTTxcHIPs7
	 viUKhrNcCfCGi5uOGkJSNgOB5mpRX4FZIk9ZnGB8N4MQG6sulnKfOR/qpmq3u6yLNLMU+
	 8TdVzlYLDHCSPjwDrLSaUvcmAtHpP5ad4WXsJHsE1MCnFX3KUPgKl24wv4DmeLpDgavai
	 2lsHr1wwJ9/Sg9hroEDxRr6AggcmvSVrcFachdfh7SH0Lh3t2YXvtnHHMNtohzWaDTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389118;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmEWVwrD/aShkS1++0m132g5PY2MZzLoKthDR2Nn/Bo=;
	b=cyfUIDTnYQLkmVwDuhjW291jnCUdk/53mOttTMMJrP0CqnkRVyC0JY/4WxA5FI4AwIIY
	 KcYD+uuaBXEqlOCqqsVLfOB7sLvObL9DWuEQ5vYAC8AbYxVDKXjiilH3SOWsyr+jEcYsh
	 n9rL9p3n6ALzUHaHdoqsVq+NQTqJOL85eLM9jgsmI51JpRAbugA3KRrJhSdcAbHwYei5E
	 Bixf/oRwdPpXJcgYFjKRxOuaA7ZVhwZ2t6v4HYdpd/aOieOOsS9VPAMnu19+Wqte45sUf
	 0DMM3u49qJ3cIh7lDs924n1wSVDA8DS4l4p/xcOH/QE8G73IdpRYzj/twfwunkmZDeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w59tos9T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585F8606A322;
	Fri,  4 Dec 2026 12:58:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w59tos9T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B87F1F000C2;
	Fri,  4 Dec 2026 12:58:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389117;
	bh=HmEWVwrD/aShkS1++0m132g5PY2MZzLoKthDR2Nn/Bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w59tos9TYfA7YPURdym8fn+7agSeIYZ/TW5+irzxhW2r77gmQ3epWB5SLEYlPb2Yb
	 EM6g4bmxxaZjg5N3oAubRbL8n3wYRzSFNP4PTcwf8tWvC9TrqhwTAMCugnBk5NFKa9
	 Pg7nVVdwbnaU/hN679sn2BnMxOk7Wsi9xuLKCE88=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Han Gao <gaohan@iscas.ac.cn>,
	Ard Biesheuvel <ardb@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0845/1059] riscv: efi: Map runtime MMIO with device attributes
Date: Fri,  4 Dec 2026 19:06:16 +0900
Message-ID: <20261204100705.920737871@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 1aa540350abd3..15f203a225d59 100644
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



