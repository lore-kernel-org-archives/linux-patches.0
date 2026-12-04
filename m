Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381228;
	b=DsEgGch85ms+IcEgpWfY21gIKXuvNBvZ77nOqTJ7zJesd2LO/yDmwD7zCoA4G0dWOtBV
	 VqH2EX2mIYs1uzrWi9SdJJS8N8NC5b62ZXAtfp7A9PhPIcC9VQm+w8+9u7Teyd83Hqbpg
	 3GYsIrw9Qv2vD8NpFWG5WJBG3ikFHMTUggiKXFasXtXLIt9IfxpT1AEf8iPh9LHuKJqo7
	 2KRXynVx690IQ9HskI9Yjj/TLpV3yh0tMx+k3viIj2u2qv6N33eloO11n7W2Ex+4yhuC8
	 94/IWH5ak8aeunS8MyNa1IO7nhP0z7atJyWHS0G6luv04VunVEPw6zbgdxraRLtrSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b4opHkqu+plBwSEDSQKeVHDknmih+wbHtuJHoF0LfhY=;
	b=MlQIp7utz+XekX1r6hUeAzAwPdik4oNJ5y+FH+RNsP0ESr7tY3Rsvdod/9eKdAprJo9O
	 y4uIJ/84zpcTKHh+XhjQoHSb2rPZSWrvvzZ9WEL6uh9S02wSUqFBhFXtB2E7qkgol0Sua
	 nMwNaAXSWbu5nmoPLBm7VNbbtLgu+VUjGxvENY4wD6mzGVJtKCH7t2HJvLCnT0Nn3rBLI
	 IoWitkPssNIuV0v9aif829MJ2h0gxNA0mQaIn0FIlNclzVhiP1M05Oa41k08xbP4UvlXT
	 XicbrL37AvAjIeSOc6ygHbK7lz8W/i/TJJp5AA9soT1yTf04R07c0h3OlZA/nLFEykg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t5PiVF3h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A82606A32C;
	Fri,  4 Dec 2026 10:47:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=t5PiVF3h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC1C61F000CE;
	Fri,  4 Dec 2026 10:47:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381228;
	bh=b4opHkqu+plBwSEDSQKeVHDknmih+wbHtuJHoF0LfhY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=t5PiVF3hIoCU6fA9wXbqHXcU9GQAG511g7Px+iUu8HyHHzljm6h+3A8FPlKKLPcxF
	 NZEj9T4R5Gigo0DEvBPLdMsIdZpaQXJQlGEpq5ngN7Aer8AD2errxBPgFzcncwRfgr
	 +kOBRlpnhZE8PQIAJWXkrqAl/9HZpjKVDCOWUrYk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Richard Weinberger <richard@nod.at>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Vinny Horgan <vinnyhorgan@gmail.com>
Subject: [PATCH 7.3 612/742] x86/Kconfig: Enable ROX also when STRICT_KERNEL_RWX is present
Date: Fri,  4 Dec 2026 19:07:56 +0900
Message-ID: <20261204100651.368769298@linuxfoundation.org>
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

From: Richard Weinberger <richard@nod.at>

commit ae3398a7da224e1cb14a04ce8e9da66fc2948121 upstream.

Running a kernel with CONFIG_MODULES=n causes the W+X page detection
to trigger:

  x86/mm: Found insecure W+X mapping at address 0xffffffffc033a000

The W+X pages come from __its_alloc() with type being EXECMEM_MODULE_TEXT.
Without ARCH_HAS_EXECMEM_ROX pgprot is PAGE_KERNEL instead of PAGE_KERNEL_ROX.

Fixes: 47410d839fcda ("x86/Kconfig: only enable ROX cache in execmem when STRICT_MODULE_RWX is set")
Suggested-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Richard Weinberger <richard@nod.at>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Acked-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Tested-by: Vinny Horgan <vinnyhorgan@gmail.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20260625090627.1501095-1-richard@nod.at
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/x86/Kconfig |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/arch/x86/Kconfig
+++ b/arch/x86/Kconfig
@@ -85,7 +85,7 @@ config X86
 	select ARCH_HAS_DMA_OPS			if GART_IOMMU || XEN
 	select ARCH_HAS_EARLY_DEBUG		if KGDB
 	select ARCH_HAS_ELF_RANDOMIZE
-	select ARCH_HAS_EXECMEM_ROX		if X86_64 && STRICT_MODULE_RWX
+	select ARCH_HAS_EXECMEM_ROX		if X86_64 && (STRICT_MODULE_RWX || STRICT_KERNEL_RWX)
 	select ARCH_HAS_FAST_MULTIPLIER
 	select ARCH_HAS_FORTIFY_SOURCE
 	select ARCH_HAS_GCOV_PROFILE_ALL


