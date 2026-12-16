Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439836;
	b=TmW0HpYRw9WdeLTGt2zb3uDfpDEJi2PGs3Gie+t9576jgxpQizp2Qve4Hs23czq706b9
	 LZyU3WpnIwwWH2ZnKzhNsWwae8/klhmCgqjFhuNMqUyjXKdgfBhOiWJLBhQA9xQ3fh2Ir
	 zRUi8NQ++1fbQJIaMk8b+fg5TgbYEl3kfJ+3TKvSfGFBV0KDjMtYPUhTM/kNfr6yGag6l
	 Kq2M0mW++UO9UFmLpj//CUV3CLCrYwzbsDVU9mIvL0e68Ph6vUalO/2dStey2Q3yUeJY1
	 Qd57YLwl3iVQxJMNVgPYRwrqHnYwRWAs8ld3+SZ2eyuXLa4TBr0ggw+GCsQdD5RDMxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VGx9k+CP0CHZj0hKf4GPjulMswR2XslqYQ1wiJgf+/Q=;
	b=izchdtiaDMV2lBcJ1XHyVUVwg8rM9y/vkdMznEe88y91Y6p8FVEMkQX/HbBMzNxVBn+V
	 H6SIOucH2LnKmFPKKUaJOW66Dmk7/nDdwh9nja3KH5aeV9k62WC1KsUdpKMCnsUJX842n
	 eaXGNwz1vcNILy3MH5L6PxfmdBYcWb1rvzdocw0kUaGcfu+LG3yCVPMY+vNCGBDnjU12b
	 Hl2+hO9bhDjMbUMBJVW1i4d7DCcWVFJNbecP9jVNmgcPHJFvZ5+KK8s8r2gB+84rEORJP
	 9fFBQcTg7QInVajt196Y31pLzk33BKfy55bAJwDtpEJuRDGSeMUStcDqmelQ06vU6uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bok6NFIP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3384606A31D;
	Wed, 16 Dec 2026 16:50:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bok6NFIP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43FDA1F00936;
	Wed, 16 Dec 2026 16:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439835;
	bh=VGx9k+CP0CHZj0hKf4GPjulMswR2XslqYQ1wiJgf+/Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bok6NFIP9gXtnmEo3CZt2DC0mftt7A9JSDnn4KUe3wBKqUVYCRvkwHASScZxoziYq
	 3AD/7iUgScsKIbgSd4AWdn2OC1L8vF+EpWtbXlGWN83i9oENfudysJ/wopIzr5I31x
	 FiLMKv1HUbLZSdUya70+MkVzFuiEnM6sUa+gu8S8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 801/986] parisc: align the boot wrappers page-aligned BSS
Date: Wed, 16 Dec 2026 15:51:00 +0100
Message-ID: <20261216145348.116890869@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit 9241cebd55f90cf3a8de1b91f3dcf8d62c6c4e1b upstream.

real2.S puts real_stack, the stack the boot wrapper uses for firmware
calls, in __PAGE_ALIGNED_BSS. In assembly that is only a .section
directive, and aligning the section is the linker script's job, which
the main kernel's BSS_SECTION() does. The boot wrapper's linker script
has no rule for .bss..page_aligned, so the catch-all *(.bss.*) sweeps
it up wherever the preceding input section happened to end.

In a gcc build of the boot wrapper for a C8000, real_stack lands at
0x1506168, which is aligned to 8 bytes rather than to a page. Where
it lands depends on the sizes of everything placed before it. An
experimental clang build put it at an address that was not even
doubleword aligned, and real64_call()'s first store to it took an
unaligned data reference trap before the kernel had been decompressed.

Align the section and name it explicitly, ahead of the catch-all.

Signed-off-by: Matt Turner <mattst88@gmail.com>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/boot/compressed/vmlinux.lds.S |    3 +++
 1 file changed, 3 insertions(+)

--- a/arch/parisc/boot/compressed/vmlinux.lds.S
+++ b/arch/parisc/boot/compressed/vmlinux.lds.S
@@ -76,6 +76,9 @@ SECTIONS
 	. = ALIGN(8);
 	.bss : {
 		_bss = . ;
+		/* __PAGE_ALIGNED_BSS is only a .section directive in assembly. */
+		. = ALIGN(PAGE_SIZE);
+		*(.bss..page_aligned)
 		*(.bss)
 		*(.bss.*)
 		*(COMMON)


