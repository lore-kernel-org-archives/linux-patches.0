Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910578;
	b=y+vjtI/u9ihj8lC0CZzErXPHQnZtaxrOIX37HD9wLSx318UnUyXUQFihbCtTcGLA7W46
	 jrL0A9MfN2fHMqGfTRz0OGG1zDF/F6CK3/hqUm4HnoX6mY65dyJwTC9TfM3g6mf0iaFqW
	 reLfOkpnFPHdaT5O7b14gKY1zvCizJa/Nv9wF1pSpFhgW1BdWtoSQv8ty95WzCEsoE7AJ
	 apXeUDZGB9i3k6HCo934JEhjsCoVxeLnTJdkQ8pL8IoRBVFqOWEmmLYqpit6TtNC9aQOx
	 TXhPIsx5POrXX5/wkRtuPEZEI5kvMlVQ47k8ee9QrpG6j3s3jqJKgnjPmwUQCmDATNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910578;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0EYjOf3crL7jFo6e/txQ2vdvg+t6r/tNO+t8FnP4aX8=;
	b=Txv6JGqu4At1Xn9bJjzxCcrEofayLpqAIJXAYV3wp11qT8toH3GC2MJpSS5zguYkhIsh
	 3tC2HJ/xL8eYYA+eVaFVXoDxz9anjPSxNu1qnKf3ODsUBQ920zk1WY/90GLUyMkmPsacN
	 zbkebg+8lNK0AuuRGuG/6pn8tu5L7Cx5uktuvOkBVm2qLv2iR8O/IGVhUTwp+RsvaAY4N
	 GY2qDi7yaZi408NRiNClnjf8i4SKeYqEyxam4ech/XfuWBDnVrreF+I7lp4PzkSlOq0nR
	 p3GVhekO/zU9uxAfuez2n5l1kaC07hGM4Ool1Ghru5H8sR0TF/eeO4Ip4yrfmT/7ZsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FstCOLCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 228A5606A31A;
	Thu, 10 Dec 2026 13:49:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FstCOLCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CAD71F0092B;
	Thu, 10 Dec 2026 13:49:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910577;
	bh=0EYjOf3crL7jFo6e/txQ2vdvg+t6r/tNO+t8FnP4aX8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FstCOLCn0Utub1wnktfYfxUdMgK6nPiXPNl/2bfGDrRA5p4NY+RDvqqKEXq1sp/2a
	 A6bxpLJAWn8d6IUi4rePQoK11bbMyTVRkBxo9pn9yapklHEqvXBEau45Ua7yO0S67z
	 QPUvGu+Tr9FVvtkvDQP/dy5dDadoyr2UsdkBUsWA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 114/509] mm/migrate_device: look up fault folio after a split
Date: Thu, 10 Dec 2026 14:34:21 +0100
Message-ID: <20261210134026.395702587@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 9804b9e0e796da9ca99d1a7d62ec40e97b132a50 upstream.

migrate_vma_collect_pmd() looks up the folio of migrate->fault_page once,
when it is entered, at which point the folio is locked.

The fault folio is assumed not to change after this, however if
migrate_vma_split_folio() splits a PTE-mapped large folio which contains
the fault page, the fault page ends up in a different folio.

Resolve the issue by looking up fault_folio again after each restart of the
walk.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ ljs: pared down commit message ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-7-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/migrate_device.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -233,11 +233,14 @@ static int migrate_vma_collect_pmd(pmd_t
 	struct mm_struct *mm = vma->vm_mm;
 	unsigned long addr = start, unmapped = 0;
 	spinlock_t *ptl;
-	struct folio *fault_folio = migrate->fault_page ?
-		page_folio(migrate->fault_page) : NULL;
+	struct folio *fault_folio;
 	pte_t *ptep;
 
 again:
+	/* The fault page is in another folio once its folio has been split */
+	fault_folio = migrate->fault_page ?
+		page_folio(migrate->fault_page) : NULL;
+
 	/* [start, addr) is collected if we get here after splitting a folio */
 	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
 		int ret = migrate_vma_collect_huge_pmd(pmdp, addr, end, walk, fault_folio);


