Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382704;
	b=EbFoKvIZ4PD0vzbJ6jsR2jcrbrWPsYQ711FJxUybFkBqQfAsg+29wmvo5CUeXSSh3OIh
	 JVZX7l0uDEorD2a+or4DiRXWe/zp2uX2uiTqejrlNOVfesJeYiy5QNc1y4NcID3z6XwiT
	 R29RqgaBYurVoLcdiXtYGuddKSwcNN7o3cbyANawJpql+/1S8kt1HIv0aPzIhUO3xfUsX
	 N1UA1kzGQ2z6p6kAsVOZQhX+nCreYRH2sGVhbUO7F0Id25zmBsQjL2M7O+bcuJhTa8apB
	 /D+Z3FlFsayjJVDoOcZXUZq5ySeoAUNmGlsKGS4mWYwid47MgeQQim4VyLVmUJ+RuIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382704;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=d1OXgYVaXJt/FZLynT3E2OBNYmNnTTS502Imx/Ukm1o=;
	b=L3rgemub2axhxOyj/er4mC+/aiRX5srCOLbJBD0HbT7UWDbJv2+wKNSbn8a8DTSPyElX
	 7hg6fiQaj7sQ8nZB+Nv0XUVqSUF3cFAkIgEAQoeqQ4dwbFWzt9ZFJFPobsXPbT9HEvSub
	 9t26bIy5RpIBAxukghkmFHyfkM89moKvn0tLEWJ6VK7ZC7Ko+ToLGUKwxBlCIaaC/zlA6
	 O1xdSq3hWkCH/WearUjRltm5eY3oTReZwkrkcNxgA/qDtQlzAabzS3zZ800B5eJhzCnwn
	 Di+8C0cvFwL1hcBpBZrzd31E84jCaJTUl74Xlbdl1LE2vlCIUFYbG02txIJnlzeN8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyFeQP1+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF6C5606A322;
	Fri,  4 Dec 2026 11:11:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gyFeQP1+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A9D61F00897;
	Fri,  4 Dec 2026 11:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382703;
	bh=d1OXgYVaXJt/FZLynT3E2OBNYmNnTTS502Imx/Ukm1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gyFeQP1+7bWm3eSIeIJM1Lr+eBR01zGzKFYt4lLaWyhlX2KjVAITbOFxQGsPKPZQZ
	 mfb4BmeYX40/BORHI2GfLnZHrXku3pqxYoHsh7dOILFUgtLre0ehgfHKZ6U/ANNO6/
	 ilCrq2iQ47TJSJ2dESZ8+kRzDtdLv1ja/0VdPeyw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Richard Weinberger <richard@nod.at>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Vinny Horgan <vinnyhorgan@gmail.com>
Subject: [PATCH 6.18 541/703] x86/Kconfig: Enable ROX also when STRICT_KERNEL_RWX is present
Date: Fri,  4 Dec 2026 19:07:20 +0900
Message-ID: <20261204100642.175753101@linuxfoundation.org>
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


