Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433029;
	b=CyAElVn1sPLLphnnC6gMAdeEEN0+147PMy7K7lW4ePiklfRBCdJwTkaoejI86kNZBLqt
	 tsjBx2E1syadmuJmWA4qDRcsDXSITl71FYl7ZDKUQEg30PJps9HgiKak/6JnvaSvP1tuE
	 uVtVwyZ2F6xSnEP7sDmWFAcAHvdTSpkXqwGPWT1U8KQlRWs0FMiFKmpA923WuJpyXIBaV
	 vYO9nrAk+W+CmPpVkHvZyQt6gcuK1Ef0HNtfldbxt4eLyVb6Nk0ugcAdR1GTuNAhtfEL8
	 wSwpBy7gBi+9/njiA4TSTpwa/JCE3KGJoDQya3PukCZyxkyrexdYjem/8IHMF9u+J8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433029;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q2v1rabh7xEoQr/MhI7KM9dSR7HhGcEkclznm/jPg9Y=;
	b=mg3I3UoU71BMQU4Dpd8Va3vgMo1BINhEppmJGRwdonWGunwEtW0VFW0gCCa8iAkdBW8W
	 f+ab/ghbSihvpwWmWNKFkLTzlVE05msfi2dDvWAhEm1kUFjVTtFzm4A25RrmBbB0YZJU4
	 JOWNtt5veEUuaEf1zyYTAGUnXqffR64dooG+3RSSUObwuEUKrEJaKo4kdG614hb45gi6p
	 QfUxxAT0hXWt7eBWgqyoVCc9WmjIt74sBbyypQ+xg9GGeFE1JbS+3CTD99sPAsNmqkj1v
	 axel93bgBb/nGrM8pSZH9aKAm3m8usoc3MPS3QKwhhH4mZvvSmVgPvjcvqR6OfSPpoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jhb+JtzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9BC3606A326;
	Wed, 16 Dec 2026 14:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jhb+JtzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A6861F00936;
	Wed, 16 Dec 2026 14:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433029;
	bh=Q2v1rabh7xEoQr/MhI7KM9dSR7HhGcEkclznm/jPg9Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jhb+JtzUV6cKS2pPfLD6FiFcqZG2qAFijJVSJFIjDsL3xHN7Gn4BsksWqo8ZfqhrW
	 N1dc2SPEvEYdLyZz0P7rAkmDvSOm//BLJh8cSjqNyyVzplLlGLXAEx4S37vgyKu7k4
	 tNLony3bjukI8GfIjDzwNSopFGH07TkCHS3R1QDo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Mikhail Zaslonko <zaslonko@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0059/1124] s390/mm: Skip holes in identity mapping in set_memory()
Date: Wed, 16 Dec 2026 15:36:40 +0100
Message-ID: <20261216145344.145808958@linuxfoundation.org>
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
index 1e202e3d08e75..47105a0921f23 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -76,6 +76,13 @@ static void pgt_set(unsigned long *old, unsigned long new, unsigned long addr,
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
@@ -86,8 +93,11 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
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
@@ -103,6 +113,7 @@ static int walk_pte_level(pmd_t *pmdp, unsigned long addr, unsigned long end,
 			new = set_pte_bit(new, PAGE_KERNEL);
 		}
 		pgt_set((unsigned long *)ptep, pte_val(new), addr, CRDTE_DTT_PAGE);
+skip:
 		ptep++;
 		addr += PAGE_SIZE;
 	} while (addr < end);
@@ -172,9 +183,12 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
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
@@ -191,6 +205,7 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 			if (rc)
 				return rc;
 		}
+skip:
 		pmdp++;
 		addr = next;
 	} while (addr < end);
@@ -260,9 +275,12 @@ static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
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
@@ -277,6 +295,7 @@ static int walk_pud_level(p4d_t *p4d, unsigned long addr, unsigned long end,
 		} else {
 			rc = walk_pmd_level(pudp, addr, next, flags);
 		}
+skip:
 		pudp++;
 		addr = next;
 	} while (addr < end && !rc);
@@ -292,10 +311,14 @@ static int walk_p4d_level(pgd_t *pgd, unsigned long addr, unsigned long end,
 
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
@@ -308,18 +331,24 @@ static int change_page_attr(unsigned long addr, unsigned long end,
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



