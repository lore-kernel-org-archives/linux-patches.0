Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440327;
	b=UpGC3BhF9prm/OgkvijbvwK1IgFLnPw7pbTAzwYt1xOimnXxj/30DtlOWAc86RbjisQG
	 CmcXZgyrB700LNlmyjB+PpNgSEfURQ4mBmRMAdoFhmSr8c5CuRBRT0A1qGUWZeoONdErS
	 MlHoOBTQ2XtrRr43CeWRHC80SoerhbWRQPp0kzWoyewj2FkVTeliDzUAkbopfdAdgqKLE
	 fMMu0Qf9aVEoBUd6Jd+H/Wyng368eDiLy5Fdu1EX1QpI/HWO1nBSLCGZJGLG9Gb1WQrDi
	 QsL/yJc4bJB4m9LCpqp0XqgTmp6DyKeKyEsWw1nLXyVguFosAKQB3jnp/oXN+IYsF0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440327;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S+Xwr01ZR4OS2PEeytOojTI6rHaFHTAihfQwK+urwRY=;
	b=KIDDIpe6PZoNW6PPqleocbMCLqQyuAdJ1WBPgr2VXvvoubibjW6WifnHNzV9C71EYUXb
	 Ux/F02uCbLdBUEVrLSMexD5zjGKxKNNFUs5RQvxa+H1LaL7jVMiLfpcp3QRs9kGs+D5pl
	 xvcDkM28WH7uMdKRSX9rC/P4KmtGoxYCy+s6qkR09envI0KLdVenS6IhRMVVo0ukBQJjm
	 JaWDRoyI171KBCEhNbaIZ2v+okmYvWEUILwd88t5KQtuMC5HZ5+2wCXvx7ji7xfqHzJLc
	 4/qhLYO1G8HeUD73vjOpVYNfTzXJMxpjy/n/gIJp5KROO/NShyYrpvA4uZ7NXjIj1nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i8EDW4ZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5500B606A320;
	Wed, 16 Dec 2026 16:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i8EDW4ZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A551E1F00936;
	Wed, 16 Dec 2026 16:58:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440327;
	bh=S+Xwr01ZR4OS2PEeytOojTI6rHaFHTAihfQwK+urwRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i8EDW4ZXeLCcqu9HNSaDcPMXQFI5XHpLnet+6ndKjTSMSzNGNxA8QZnA6cY4tDMuz
	 iBQgyoknos7tNp+JFasUBT14sgdN4Xoq9ztuNHG9H3TMF/3R4+7qjjWitPiWnwTgXA
	 bky5X3cFMd7TNc9kbhb1l0GgMnZQwD7E8XVsM2Fw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 030/747] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Wed, 16 Dec 2026 15:41:40 +0100
Message-ID: <20261216145306.364863850@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit fe7e4ee305cf62f86e2545b7f657949399af8aeb ]

phys_mem_access_prot() stores "pfn << PAGE_SHIFT" in a phys_addr_t.  The
shift is evaluated as unsigned long, so on a 32-bit kernel with
CONFIG_PHYS_ADDR_T_64BIT an address above 4 GiB is truncated before
uncached_access() compares it with __pa(high_memory).

mmap_mem_prepare() already shifts in phys_addr_t, so the mapping is
accepted and then left cacheable.  PFN_PHYS() casts before the shift.

On a MIPS32 XPA Malta guest, mmap of /dev/mem at 0xf00000000 without
O_DSYNC used the boot CCA.  The same mapping with O_DSYNC was uncached.
With PFN_PHYS() both are uncached.

Link: https://patch.msgid.link/20261113193812.1239880-1-ivanrwcm25@gmail.com
Fixes: 7e6735c3578e ("/dev/mem: use phys_addr_t for physical addresses")
Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Jann Horn <jannh@google.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org>

 mm/char-mem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/char/mem.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/char/mem.c b/drivers/char/mem.c
index 169eed162a7fb..7312786da701f 100644
--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -288,7 +288,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);
-- 
2.53.0



