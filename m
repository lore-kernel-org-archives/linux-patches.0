Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445106;
	b=KA3+gUnX1GAbtedljrylXYK6k6Yt0fTdlCb/0NQxDJTnY5wlBUUtRogeHOjC3u8PBTr+
	 RXhyXQbWXcwxRuj7CvtHm16H2SsQ8lUpmmAdxNZ9WeHxHTkdqVc+o/g/6i8YNRJawIjjr
	 44b0iWpNPjFjKnDx+aeI8Guwq4nZm99pr762dYsvrQW+8EpzSrUVqlUMyV/Ann8LSvhuS
	 G931Z/rWR/Wpr5OneRXJyakDx35wOYOiD4pm/9QJZsIhvuENw5aFNBREPi9SAgnfC29S9
	 /Yl8Ru8/8+Q7kFH/mSqCdGh7/fvS31PhXswMqrwVsCCg4xFAfh0fHjydgbf7z/segfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445106;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7EIycNgsYs7fu0vsfkThc+3PO+SvoU0p2oUDXyiiChQ=;
	b=V98QVbunlh22MG71rUXGo4p0VlRo4GEzuM3jLuW6RJvMSBcZXLmiBc94OdQi/53yDkKG
	 JOPPVMD/3XWYapmYI/1iR0/mWZk70SHtQdGHJmFjxqQwJjzy/YXDbXGERReV1iXcu0+uj
	 3j3H3x6Ozto4slrcrGw1vV0Ftz04tuj43GFAzP4MBPeqAAXTVrWDpTEu0uKhmBmNmC38Z
	 fZRDmO6QpzVGyPDfpDxDMRJaFt0q2tIS4sg3fjH+ILAcF2jVR4Zw6R30krGfvzYrywjto
	 3zxxaI1p5/eDcbwmqjU66B7aqiAPRJ0YzK3CPaXgH83BZ8jliu40wyb2egXt1wAJ4sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqpRSpUt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9EF606A31D;
	Wed, 16 Dec 2026 18:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqpRSpUt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CD231F00936;
	Wed, 16 Dec 2026 18:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445106;
	bh=7EIycNgsYs7fu0vsfkThc+3PO+SvoU0p2oUDXyiiChQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqpRSpUtG2S84RDoAcgeR7vbxq3SulAOlwscAXJogkjsM/KQs9xYTp3Eg9sHkpS8K
	 Te1rXO1J7fV6HV9pj/Lb9vXBxbYBUGbhvsbg/TXPxvdqEPTKyfoqZauPq9pPFUUFpJ
	 u/qThrMu8sRVMKq9hLPt2URgz5C8f4eYj8um1840=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Daniel Wade <danjwade95@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 341/540] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Wed, 16 Dec 2026 15:49:58 +0100
Message-ID: <20261216145255.754089247@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Daniel Wade <danjwade95@gmail.com>

[ Upstream commit e81dfb6df941a84ec004b1eff0a5492ca919d537 ]

wp_page_copy() only calls pte_mkdirty() for write faults, so the copy it
makes for FAULT_FLAG_UNSHARE comes out clean. Nothing marks the folio
dirty either and there is no swap entry.

Unshare faults come from R/O GUP pins, like process_vm_readv() on a page
shared with a child. If the process forks after the pin is gone,
MADV_FREE in one of them marks the folio lazyfree and reclaim frees it.
The other process then reads zeroes.

Mark the copy's PTE dirty. pte_mkdirty() also sets soft-dirty on x86, so
take soft-dirty from the old PTE in both directions.

Side effect: smaps and numa_maps count an unshare copy as Private_Dirty
or Shared_Dirty rather than _Clean.

Fixes: c89357e27f20 ("mm: support GUP-triggered unsharing of anonymous pages")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Daniel Wade <danjwade95@gmail.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261117100622.807-1-danjwade95@gmail.com
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Adjusted wp_page_copy() context to retain the existing mk_pte() and pte_uffd_wp() calls. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 9655ab40058f7..b9ed1afa954fa 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3210,8 +3210,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = mk_pte(new_page, vma->vm_page_prot);
 		entry = pte_sw_mkyoung(entry);
 		if (unlikely(unshare)) {
+			entry = pte_mkdirty(entry);
 			if (pte_soft_dirty(vmf->orig_pte))
 				entry = pte_mksoft_dirty(entry);
+			else
+				entry = pte_clear_soft_dirty(entry);
 			if (pte_uffd_wp(vmf->orig_pte))
 				entry = pte_mkuffd_wp(entry);
 		} else {
-- 
2.53.0



