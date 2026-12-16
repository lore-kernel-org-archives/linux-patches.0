Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444201;
	b=Q4l2PkmkdVC5hWmX0+hO9j3hHcutcbDg2M3vjt0Pvex2zmKafPeUZCDL0reVMGmd9kUK
	 LBsUT1kY9NNEnkdcDkmf1bv9zu+nE51+NZdIi7vkGjF+lnqbH8JjgNj2dnMe5pJknLcVj
	 XIWtrnHxTvsbtLEMtlA+kXJc6JF9zzdbUFj3jzwiPZh624cOIcvEmxCabz+Ef0DvhOuuz
	 FVwion50X5J1XdtrTpR5aUPEAxBBURpSSXjwG5a2qcsZO/pylMmJ23Eqw2YcNjr0KjFTR
	 zKCKMZJvkB2G7qKVcTPuYF3xXI5BefrOzbbGkUquZQNFYTEFnzhx2Nh/eZx4bvfUnGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FHSFJjktTKe6YaSI7wvU/O8oaATO17Nx9Rx7QNVALow=;
	b=L9UDGm6Xtje61jNbHpz6xoOaqm6WjmNBsgPRhC/3K7lN2AeDcPulO6A0ngYIg55dDnZO
	 IYNXfCd8I5e/+Cj0g+weqH1YOWVH8KfIsEger63HnDXbkvLEdnm0Du9Vx8/4BCoTSiKqH
	 n4WTWaBEiefyKXuBkMACwunMjVqgCWbeOWg2wTC6dcKaq4+JeVZQqdoOGr4n/wb3WqszS
	 67hZ5bWJWK4LJnIP2Ci43Vwif1Y29UVzHcy3781Il5NelFAJt8c+18r+2tAOyBaKfClmF
	 vZXc9nhlna5CWNYLenl+GMxER4+Wrk4hhGrniuc8vn1nIrqQQcT0bKyGMk8F+vM2QNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UySo4ifZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2114E606A692;
	Wed, 16 Dec 2026 18:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UySo4ifZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E7A51F00936;
	Wed, 16 Dec 2026 18:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444200;
	bh=FHSFJjktTKe6YaSI7wvU/O8oaATO17Nx9Rx7QNVALow=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UySo4ifZeFCAoxKidUFDsoikOR8H/smnv5ruJzSO+QefJHRGzYQwZwHJHeE+BNxtd
	 lyqIC7G4VhKsHgg4dRCgTrsAaB6eHcC0rFJnrWMutO4H27arf/ihsYj9hitT3xzL5t
	 Um7W6INR2WYGAdYiYgrVe9nmYswE4qUw3v/ZCeig=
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
Subject: [PATCH 6.1 028/540] mm: use PFN_PHYS() in phys_mem_access_prot()
Date: Wed, 16 Dec 2026 15:44:45 +0100
Message-ID: <20261216145246.998276266@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index 5611d127363e4..bf5d6555aee62 100644
--- a/drivers/char/mem.c
+++ b/drivers/char/mem.c
@@ -307,7 +307,7 @@ static pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 				     unsigned long size, pgprot_t vma_prot)
 {
 #ifdef pgprot_noncached
-	phys_addr_t offset = pfn << PAGE_SHIFT;
+	phys_addr_t offset = PFN_PHYS(pfn);
 
 	if (uncached_access(file, offset))
 		return pgprot_noncached(vma_prot);
-- 
2.53.0



