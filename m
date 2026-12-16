Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436845;
	b=P9spqxCq5I3x3nYMoUHArUA0S4QDCqFy9wfFW27BNWw8Nvi+lCto82zW31ghNm1TDsL1
	 WaBYkIF0dGY2NKzVlrYB6fvhN9stuYmd/M18PqPKbGfXLEwDwTKFxykSV9fc4C+PccLVW
	 nLi6gSHMaP2y8n9NDPX+wFKw+aKwXOqDasMXXVv/Dfh2YPE/GQuguMWdMB2thjC7I0vj8
	 WlRo3kR2nce8XXqPE2++GbnZb844ynRxTENrvtU+kJvqRq/uTfwScU5fMi10b3ZEt92Jc
	 M5wnUuHMf+jugfaXqyaIDq4ttY2llUx1Xre3BU3hc12KNhKL1w4XzCbQOoJOM/4D6Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436845;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o5toBmisVEL5JScgyR4t21kJr0Q3U28RX0sP2kYpp54=;
	b=N8QopEx0F4IOZvLympiC+YbHAfoR2iq2sQ1cTh5naTQzmRPkZXfJakepXeWbywDD/DNN
	 MBohOa7kkLILpIxBO3fmDBEeoeDBbH4nAIllNYKb++KFqmahrYtYHunT80f8vH6jAu1Cz
	 g1klk+555Kk83vWxqBlv5Vmvrss20rXsRMSJGEhPSvVuzsLJuscFlRZHiSaZSqPvmEYq0
	 n+jaIN8pYD90n2x49s1LOsVZWnNcKtm/7JxyZ3ufueSronoDAH1kPCFnqKQwgy0yJjjmL
	 wokl9lUPdjGBt4ARoBsrrNizA7+vBJHC6atDI+anvzpkOLw0PI3eEjxeo65SCf+C5tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iGQv0Aim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCE1606A320;
	Wed, 16 Dec 2026 16:00:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iGQv0Aim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3EE1F00936;
	Wed, 16 Dec 2026 16:00:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436845;
	bh=o5toBmisVEL5JScgyR4t21kJr0Q3U28RX0sP2kYpp54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iGQv0AimK/naDsY7SVDOpufWHMYErwyczZsoq9fzSbvHUSQJhKIBviqL65Wd7EICJ
	 BpswPUEsoTTUwihKUq803XM6FyuHAsUc5p9LJJ+Fu5ccRygxaWoGtit9v/G5pM0SAN
	 gvJbikn+Q5siANhJFuIRO2FEjF1MaCCZIiq8bf+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vasily Gorbik <gor@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 078/986] s390/vmem: Support 2G page splitting for KASAN shadow freeing
Date: Wed, 16 Dec 2026 15:38:57 +0100
Message-ID: <20261216145331.530968336@linuxfoundation.org>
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

From: Vasily Gorbik <gor@linux.ibm.com>

[ Upstream commit 6a35d02fec5a1e2ab6c0c94ccc5b0c57a580b098 ]

Export split_pud_page() so it can be used from the vmem code and teach
modify_pud_table() to split PUD-sized mappings when only a subrange
needs to be removed.

If the range to be removed covers a full PUD-sized mapping, keep the
existing behavior: clear the PUD entry and free the backing large page
(for non-direct mappings). Otherwise, split the PUD-mapped page into
PMD mappings and let the walker handle the smaller ranges.

This is needed for KASAN early shadow removal support: memory hotplug
freeing the KASAN early shadow is the only expected caller that will
try to free 2G PUD-mapped regions of non-direct mappings.

Signed-off-by: Vasily Gorbik <gor@linux.ibm.com>
Reviewed-by: Heiko Carstens <hca@linux.ibm.com>
Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
Stable-dep-of: 44ae1baa5e5c ("s390/mm: Skip holes in identity mapping in set_memory()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/s390/include/asm/page.h | 2 ++
 arch/s390/mm/pageattr.c      | 2 +-
 arch/s390/mm/vmem.c          | 6 +++++-
 3 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/arch/s390/include/asm/page.h b/arch/s390/include/asm/page.h
index 9240a363c8935..c1d63b613bf9b 100644
--- a/arch/s390/include/asm/page.h
+++ b/arch/s390/include/asm/page.h
@@ -166,6 +166,8 @@ static inline int page_reset_referenced(unsigned long addr)
 	return CC_TRANSFORM(cc);
 }
 
+int split_pud_page(pud_t *pudp, unsigned long addr);
+
 /* Bits int the storage key */
 #define _PAGE_CHANGED		0x02	/* HW changed bit		*/
 #define _PAGE_REFERENCED	0x04	/* HW referenced bit		*/
diff --git a/arch/s390/mm/pageattr.c b/arch/s390/mm/pageattr.c
index 348e759840e7c..01b5191865de7 100644
--- a/arch/s390/mm/pageattr.c
+++ b/arch/s390/mm/pageattr.c
@@ -206,7 +206,7 @@ static int walk_pmd_level(pud_t *pudp, unsigned long addr, unsigned long end,
 	return rc;
 }
 
-static int split_pud_page(pud_t *pudp, unsigned long addr)
+int split_pud_page(pud_t *pudp, unsigned long addr)
 {
 	unsigned long pmd_addr, prot;
 	pmd_t *pm_dir, *pmdp;
diff --git a/arch/s390/mm/vmem.c b/arch/s390/mm/vmem.c
index f48ef361bc831..8011eea103ea5 100644
--- a/arch/s390/mm/vmem.c
+++ b/arch/s390/mm/vmem.c
@@ -327,10 +327,14 @@ static int modify_pud_table(p4d_t *p4d, unsigned long addr, unsigned long end,
 			if (pud_leaf(*pud)) {
 				if (IS_ALIGNED(addr, PUD_SIZE) &&
 				    IS_ALIGNED(next, PUD_SIZE)) {
+					if (!direct)
+						vmem_free_pages(pud_deref(*pud), get_order(PUD_SIZE), altmap);
 					pud_clear(pud);
 					pages++;
+					continue;
+				} else {
+					split_pud_page(pud, addr & PUD_MASK);
 				}
-				continue;
 			}
 		} else if (pud_none(*pud)) {
 			if (IS_ALIGNED(addr, PUD_SIZE) &&
-- 
2.53.0



