Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440276;
	b=fWVllEDE2XUEowMfWEljjW/T/RhaypKF6XxkkLUEEd9mxACTrb9vgNcI6fbsTeibDIKG
	 P7A5JxA9dYcaA0BR79JYZ/AChgyMcAamPvLFXdv6uw9AqLk1LlN3NIoB+2mm+drZ5qDMd
	 K+M/rY11K3Sbl7620snhYTwq3GWsC6eShDoPjEq+rUI/64LKFfJcDf2LM7M5AyZnzALG3
	 dbQZibvZ/tO2Mea0uRfE6X4LGH6mYDFM4hkAz95BdD591Mz82lIwxT1jfgECBvRjOuRJN
	 L1lFBP/hZoMuM3EiVtNP54IyiIYYb8Tmafk0ULYEPKPHQ3dmWYbNFKyQIS1ZvSXOPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mwOuESC6/bqz0wnc2ezVSkSH3XYXVtntE/vxNUNiJoQ=;
	b=Rvt82VyrUUwLcM+O/5x00/Q66keoI0Hbfh6rEOKyjqP0jhq/HpGx2pAnXL15iu2aPS1j
	 egp622LaqLe0nmnVIvNnc9/4Riszv+aEaJpfgz4armbRqDcfuVyLcC5fKPVHyhsjsm+hg
	 cf2Vzz656xHAZRFDaQ7CeQGZDanCuXUSBaZLNOvoszJhPesluxQxxzikDJnHBP0pdl6Fx
	 0iFN+upjelksaSIFPESkG/Zhfkb8A2Yq+g6HYxD6JcknzPwGwv6wjXSn9qATvMgNrG1Ae
	 xDhmlGLrOE8J8c58pVvX8dJvOw6SQZhrHyDnFlc6Djne8EpgYEisbGkvbCsgO9VrMsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="d56/399N";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD90E606A31D;
	Wed, 16 Dec 2026 16:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d56/399N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1E41F00936;
	Wed, 16 Dec 2026 16:57:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440276;
	bh=mwOuESC6/bqz0wnc2ezVSkSH3XYXVtntE/vxNUNiJoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d56/399Ni5txVrBWZ69EonicP48o5lrnvTT7B8HMymswslzyg3dYCp2bAJecTPOe6
	 /9HcvekcpFOn+ig3yEkyW6WlzDrtsm0Yddh1R6EYsvlSP2/TLto/hnFxF7WI+RQksa
	 WApa0doLOV0IKF0t2eaJWXk38ajIVFBqqPH8Qn+M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Daniel Wade <danjwade95@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 004/747] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Wed, 16 Dec 2026 15:41:14 +0100
Message-ID: <20261216145305.636716758@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted wp_page_copy() context for page-based mk_pte() and the pte_uffd_wp() and pte_mkuffd_wp() helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 87436da4a9f35..d6246e5d4d51b 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3427,8 +3427,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
 		entry = mk_pte(&new_folio->page, vma->vm_page_prot);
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



