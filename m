Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435039;
	b=K29ARbpzrRAEvKBMMcA8dglH0xexHyIhhhwMNmVt3JJNRPgP77gDICzjEpHzTgGD5scN
	 mqQQQ1q/o97+ob1UHl6GSMup1dB73m84YPRMEXA8s4crxgpOOhLwTVsorcUlAzz0KLL2H
	 pIKrfUItN5WOKddmgCL+BHdYUXoRErajxW/NzBPvqUiARqwSANXh3AZ1dQIjnZkuWtvWL
	 SdUcLZRkNXCBEfWPyq4KgndVejMpeTf9EWOJHfZBcbd3ZtCzwa60GrHfIfal7+41+G9Gl
	 sOZwkYhcCWjrsL8cNqry+4BDRxhF3HhjYigFvI5iVdV3C3jXzJW3r+xUmSbAfmg10hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435039;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7GFJL7S1qBue9Cx1tQ0Ow+W15EBf+uD63aBWzvZ44Q4=;
	b=vqRILOvEFIg/uk1qMc1w+9pyQJuOznkZC7bTahwqTBITT4s8YaG6z0WHRNfVHWTnASCK
	 oxrN9GeyP4O6iVcrNXkK1IOfSaLVJd8F8aLopiA+QvK0WOp8cw0+t/HX0GWTHlhR1nAWz
	 2zYmKphEs+s54/ExH/6KmZhI+SloKE7JQY+kEY5csJ74sPZRVbYi1BzhXOTTj0Gisjh9t
	 nsGEas0/Xqp9aRCPXylLtOndOc1wTZ+t2L96b06D2BGL6L+6GuZD8mQRzDM7bYNr+7oej
	 rPHOD9xq3o9wPILnqogHBzSUiU1Rx4B5gqx/eMYKsTPmJu8Fkk6i3CHS0hG9yBUTwJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjyCJLkp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C15ED606A320;
	Wed, 16 Dec 2026 15:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mjyCJLkp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22D4B1F01565;
	Wed, 16 Dec 2026 15:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435039;
	bh=7GFJL7S1qBue9Cx1tQ0Ow+W15EBf+uD63aBWzvZ44Q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mjyCJLkpM7zBR1JHxz3987sXaGG/JRj/DZ18A97b8EgaOjQuYXOstoKFEZpy6eh97
	 KeSMCy3wRiCMLIh2vzrUNmQP1lN/uvVKAuI8C65ZS30fNPSpB7JVyfC65kvAhq4dzm
	 4y+c4F+AGkn8E1AZlweNYff4UFOVfaNC7Tb+fmws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 7.3 0558/1124] arm64: mm: Dont defer the barriers when installing a fixmap entry
Date: Wed, 16 Dec 2026 15:44:59 +0100
Message-ID: <20261216145356.513542719@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Fuad Tabba <fuad.tabba@linux.dev>

commit bb60ce2c3674ebdb803ff2bce0c0b6f30c80de4c upstream.

In lazy MMU mode, __set_pte(), which __set_fixmap() uses, only queues
its DSB and ISB, but a caller can dereference the slot as soon as
__set_fixmap() returns. On a CPU with BBML3, runtime changes to the
linear map are made in lazy MMU mode. With 4K pages and 39-bit VAs, for
example, such a change can update a top-level entry, which
set_swapper_pgd() writes through FIX_PGD. That store can fault, and the
kernel then warns about a spurious translation fault. When kgdb stops a
CPU in lazy MMU mode, in_interrupt() is false and its breakpoint writes
through FIX_TEXT_POKE0 can fault the same way, and fail. The kgdb
problem predates BBML3 support.

Emit the barriers directly in __set_fixmap().

Fixes: 5fdd05efa1cd ("arm64/mm: Batch barriers when updating kernel mappings")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Reviewed-by: Kevin Brodsky <kevin.brodsky@arm.com>
Signed-off-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm64/mm/fixmap.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -127,7 +127,9 @@ void __set_fixmap(enum fixed_addresses i
 	ptep = fixmap_pte(addr);
 
 	if (pgprot_val(flags)) {
-		__set_pte(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
+		/* The slot must be usable on return, even in lazy MMU mode. */
+		__set_pte_nosync(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
+		emit_pte_barriers();
 	} else {
 		__pte_clear(&init_mm, addr, ptep);
 		flush_tlb_kernel_range(addr, addr+PAGE_SIZE);


