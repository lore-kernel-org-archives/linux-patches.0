Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438820;
	b=aWCRMpRKZ9PeF3+fDpp/iI91YxjuUfRWNEjeOqipTjR/23w0qGm9kWt/ViZHH+3+VYLc
	 2ibcarpacmszOquCKyAT4dBrgDsNZvCFUeeUpTwkLvSN4WF4ehOCzpiUYjOhjY+pal8cP
	 CqPRgbliHOl1NuycHS1+v6xD5VcpCbUM0VHBF8B8rz0hWUL4bxYm4HYBTSvlRzmSJevaM
	 ieJxgQnakcJ2G93ltyJ7XRyIxRWerHqNABhJMZJ3trpzpIr8aDT5yGXPVT6yf3YbsIJAh
	 lfUsCzHFkwiYR+RqhLu4dqt5oI8f+bm+tOUxWPjgtNURRkExyq/ZnCjQ9UJOS3gmccw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=od2QXdO3bX4+i1+9/bOWf/yrpFi163+PylU1BkDuGyA=;
	b=epr/5nJxOsABajgLcmrUaSzBfnaCY/EEmM4xFur9b4VUBOMfuy/DRn5x3OM746QNhSH0
	 e5DI7Py6R+FmsxD6M+l1sInW9qGCFqLEVhfDYWUOy+rAP2hFZFA7q2yw1lssrTqZmyUeD
	 5pyJhBs2xk2i+5gJk1lNjgeIrgqpDGAG/QOLndmr2jaIutDJSDnKMmXNMt1ao9IVbZHC2
	 p5mRZGbM6mZumkFtcFY105/gj1TB5yzaehh2cJnHO4MQ2ad2sogFEYZCSNIQwZj17gry5
	 c2KYEKehszvGmyykbFFPYchTh7FoQDLuFBiiAHUzZIqotQBWKZ7ckQCMS4Otsywwa8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBoGiVF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29E3606A31D;
	Wed, 16 Dec 2026 16:33:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LBoGiVF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FB931F00936;
	Wed, 16 Dec 2026 16:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438820;
	bh=od2QXdO3bX4+i1+9/bOWf/yrpFi163+PylU1BkDuGyA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LBoGiVF3q45QWs5vbI1B/iOgxxNr8EBGDR1Y4jXVFrGggOErTpfiZm48IDgxp+ZsL
	 ZDWXNXz+2DdrCSWR5bdlpw6lSwtp1mz42pvtqxRSTdiMlTJwV9YGl2IlfI0pNYjzAL
	 rHLw1O+p2mWv7/UTRTi5ICsTaKi/cxFEyjZ3nRqs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>
Subject: [PATCH 6.18 472/986] arm64: mm: Dont defer the barriers when installing a fixmap entry
Date: Wed, 16 Dec 2026 15:45:31 +0100
Message-ID: <20261216145340.373205134@linuxfoundation.org>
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
 arch/arm64/mm/fixmap.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index f66a0016dd02..951004ad700c 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -127,7 +127,9 @@ void __set_fixmap(enum fixed_addresses idx,
 	ptep = fixmap_pte(addr);
 
 	if (pgprot_val(flags)) {
-		__set_pte(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
+		/* The slot must be usable on return, even in lazy MMU mode. */
+		__set_pte_nosync(ptep, pfn_pte(phys >> PAGE_SHIFT, flags));
+		emit_pte_barriers();
 	} else {
 		__pte_clear(&init_mm, addr, ptep);
 		flush_tlb_kernel_range(addr, addr+PAGE_SIZE);
-- 
2.56.1



