Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436859;
	b=ebOX2jlMJvDZARqBLzcF+hsYfth1VQk5gKhsVfOUqIztv0KjiBrxp7C5Xi9X8FmlhIyF
	 1c7ruSaQ+Hc1GEzgjIzEYQNj9/UtIqAIlRLpg9OHnEnbJTS9xJXES+2RIKeK7+D8qzB6i
	 BBsT+vvcQvQmo+8i4FWdyPhYWDZ9FbFxHkaOAWHNolMlBi6u699dv2GrTd/qOCGfXJGW/
	 /xi0CReyb0ofnVeUAA+j9rWFmE7HPi9hfECHrKb0E4V+sVDbgx3XXtSZagvCjhlhfPLBW
	 76o7WAGSFiYMchYOT4WzqaX1ATRLztftwlvNrB3jBEZJpW3D626hzL2O+fZ0ztCpetA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cWzMfEKC9LOhfpPUwZfDj1y0dNbmv2M8pUUOhQlcBoE=;
	b=PiCaZYVKgmb0XjJCD/GGQtG/YVe+/7IDrbR22enbFxyJmkKHNqX+/HPv6xp1cTlV3Urq
	 EAliE8vDI42LC9CkPGgqCS4TYIEKMl4otuVCRvdVVphbenlQdCa9/bYabUzk8lV6UiCNS
	 4FT/WDE50fZxtiHY3PkMPGbIUmKucAQox5OwnTQnw/OtOvczuu+9hemB4GzrPNicjJvYx
	 S2k9C80S3YjCfbPNgUgCE4pNVqK5g4hxCHX0VClvSc/7cwSbLRjsEBmpmZ9PinoIa36Zk
	 mObj4AIsn0txFbYAQ1y0+rnjchjiYGqKkwC4utpyLLdp6sO8Wo1pUnt3jmudTTRtTzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CPa2OL3I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3300D606A31D;
	Wed, 16 Dec 2026 16:00:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CPa2OL3I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 854D21F00936;
	Wed, 16 Dec 2026 16:00:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436859;
	bh=cWzMfEKC9LOhfpPUwZfDj1y0dNbmv2M8pUUOhQlcBoE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CPa2OL3IRBUpqfZf8qITziDD6J3qlFOKHo9mBnAe7EqrSz0zhN5/PPAGPR1lSHtdW
	 5RYVeBXRYD/rK25Jn9tfedFEDM2I6O1hVRVaAKtuV7dFhlfLfe1+9gHWNxrTvq1KSR
	 xeHxm+GhiTvosvGDLaf0dhaAtxyA3YGFdQ/kgHuA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Mikhail Zaslonko <zaslonko@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 083/986] s390/mm: Skip holes in identity mapping in set_memory()
Date: Wed, 16 Dec 2026 15:39:02 +0100
Message-ID: <20261216145331.656105032@linuxfoundation.org>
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

From: Heiko Carstens <hca@linux.ibm.com>

[ Upstream commit 44ae1baa5e5c545045d820b4f6be0284af027e28 ]

With debug_pagealloc=on, vmem_map_init() panics with "Failed to set
kernel mapping permissions" if the identity mapping contains holes, e.g.
standby memory. __set_memory_4k() is called for [0, ident_map_size),
which may include holes, and change_page_attr() returns -EINVAL for the
first empty page table entry, which was silently ignored before the
referenced fixed commit.

Fix this by skipping empty entries if the range is within the identity
mapping, similar to x86.

Note: the fixes tag points to the commit which reveals this bug, but it
exists since much longer. Nobody noticed so far, since hardly anybody
uses debug_pagealloc, and also hardly anybody has configurations with
holes within the identity mapping.

Fixes: edc1e4b6e265 ("s390/vmem: split pages when debug pagealloc is enabled")
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Acked-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
Tested-by: Mikhail Zaslonko <zaslonko@linux.ibm.com>
Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/mm/pageattr.c | 53 +++++++++++++++++++++++++++++++----------
 1 file changed, 41 insertions(+), 12 deletions(-)

diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index f53759f8a9811..a6b413da3115e 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -85,6 +85,13 @@ static void pgt_set(unsigned long *old, unsigned long new, unsigned long addr,
 	}
 }
 
+static bool is_identity_range(unsigned long addr, unsigned long end)
+{
+	unsigned long identity_end = __identity_base + ident_map_size;
+
+	return addr >= __identity_base && end <= identity_end;
+}
+
 static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			  unsigned long flags)
 {
@@ -95,8 +102,11 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 	ptep = pte_offset_kernel(pmdp, addr);
 	do {
 		new = ptep_get(ptep);
-		if (pte_none(new))
-			return -EINVAL;
+		if (pte_none(new)) {
+			if (!is_identity_range(addr, addr + PAGE_SIZE))
+				return -EINVAL;
+			goto skip;
+		}
 		if (flags & SET_MEMORY_RO)
 			new = pte_wrprotect(new);
 		else if (flags & SET_MEMORY_RW)
@@ -112,6 +122,7 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			new = set_pte_bit(new, PAGE_KERNEL);
 		}
 		pgt_set((unsigned long *)ptep, pte_val(new), addr, CRDTE_DTT_PAGE);
+skip:
 		ptep++;
 		addr += PAGE_SIZE;
 	} while (addr < end);
@@ -181,9 +192,12 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 	pmdp = pmd_offset(pudp, addr);
 	do {
 		pmd = pmdp_get(pmdp);
-		if (pmd_none(pmd))
-			return -EINVAL;
 		next = pmd_addr_end(addr, end);
+		if (pmd_none(pmd)) {
+			if (!is_identity_range(addr, next))
+				return -EINVAL;
+			goto skip;
+		}
 		if (pmd_leaf(pmd)) {
 			need_split  = !!(flags & SET_MEMORY_4K);
 			need_split |= !!(addr & ~PMD_MASK);
@@ -200,6 +214,7 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 			if (rc)
 				return rc;
 		}
+skip:
 		pmdp++;
 		addr = next;
 	} while (addr < end);
@@ -269,9 +284,12 @@ static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 	pudp = pud_offset(p4d, addr);
 	do {
 		pud = pudp_get(pudp);
-		if (pud_none(pud))
-			return -EINVAL;
 		next = pud_addr_end(addr, end);
+		if (pud_none(pud)) {
+			if (!is_identity_range(addr, next))
+				return -EINVAL;
+			goto skip;
+		}
 		if (pud_leaf(pud)) {
 			need_split  = !!(flags & SET_MEMORY_4K);
 			need_split |= !!(addr & ~PUD_MASK);
@@ -286,6 +304,7 @@ static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 		} else {
 			rc = walk_pmd_level(pudp, addr, next, flags);
 		}
+skip:
 		pudp++;
 		addr = next;
 	} while (addr < end && !rc);
@@ -301,10 +320,14 @@ static int walk_p4d_level(pgd_t *pgd, unsigned long addr, unsigned long end,
 
 	p4dp = p4d_offset(pgd, addr);
 	do {
-		if (p4d_none(p4dp_get(p4dp)))
-			return -EINVAL;
 		next = p4d_addr_end(addr, end);
+		if (p4d_none(p4dp_get(p4dp))) {
+			if (!is_identity_range(addr, next))
+				return -EINVAL;
+			goto skip;
+		}
 		rc = walk_pud_level(p4dp, addr, next, flags);
+skip:
 		p4dp++;
 		addr = next;
 	} while (addr < end && !rc);
@@ -317,18 +340,24 @@ static int change_page_attr(unsigned long addr, unsigned long end,
 			    unsigned long flags)
 {
 	unsigned long next;
-	int rc = -EINVAL;
 	pgd_t *pgdp;
+	int rc = 0;
 
 	pgdp = pgd_offset_k(addr);
 	do {
-		if (pgd_none(pgdp_get(pgdp)))
-			break;
 		next = pgd_addr_end(addr, end);
+		if (pgd_none(pgdp_get(pgdp))) {
+			if (!is_identity_range(addr, next))
+				return -EINVAL;
+			goto skip;
+		}
 		rc = walk_p4d_level(pgdp, addr, next, flags);
 		if (rc)
 			break;
-	} while (pgdp++, addr = next, addr < end && !rc);
+skip:
+		pgdp++;
+		addr = next;
+	} while (addr < end && !rc);
 	return rc;
 }
 
-- 
2.53.0



