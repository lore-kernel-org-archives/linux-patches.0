Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910388;
	b=3AaLENWPkDIfD0QXHYHF5DUS2GggvZlBJib8ajYzSci3bdGhTAeXKoS2KaUnTF/ShSUz
	 F0Gl6raVq8asxg3EmqhUqA5ELKbLThIVJV0uq28okfiTUVeoOhg6fyVysWxnxZBdc+Tjl
	 leh2DITu5qJ90gMgNFGTw83eGbBG79QWB8XyOrYHvCUDOF+MQxMR/mZcQEQJUUOZGLGEh
	 p3tSbc2CiG3ZuYWkHEt6CptjSr01ZYatNvbv+byzMtUcCqR9rftgWyckA36SGLIMKN/W3
	 aMTaVWmHusWD1Hs+zWbVd70meBS0K5jkuRlhF+MQeke219siOF303sadH9W0cvJGMgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2lkqGUhs9YKB4wMQaIj4LIMCl+dm5Xm08rdFulCre0=;
	b=aRoXkipuv9jESOVYZZP/qpCke8HxCGB0zr0CAp2/3fg+s3B9QHiSP5SiUZTgeDS5kFHV
	 b4nuah2Din+HoT6oQ8iCPwvALtCHh4KhBMr9NroH2kZNk1uVtId1zFb9D1gaB6MmY2UXQ
	 TKBupOYekinRvs50RDXIDXbDECWnxeLM79rT91HspLKJS/rGwFOgOC/XBKz37/A4wn+9T
	 nERHJRYHgbO3E0pblZ/8BbZDpNDBAnA+mMBX9CaBksf+CQC6Ef3oPqOlsih0OKjgL0S7q
	 cDqeyyxpzMGcuDSXqh0Nvgh1+crCgjC9oud9oBI+pNxcclq29j3t1ozI2Srg2OpkQqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qVb47ilg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D3606A325;
	Thu, 10 Dec 2026 13:46:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qVb47ilg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B9781F0092B;
	Thu, 10 Dec 2026 13:46:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910388;
	bh=L2lkqGUhs9YKB4wMQaIj4LIMCl+dm5Xm08rdFulCre0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qVb47ilg4GGc7eyd7Fqt7kOLPt0gsLww/Tqmh5effM7cXX7ejkjG07UxwnlteWq3A
	 QhQBwhipOGjuU/yrMGwE+TTFdO6nsfoxXAcKzXFM9MQ/SKBhG8oevk32dCzFf14MxV
	 bR/rpsL40AY9K9TezGEIfsUHxzFkywsAiSOKZmF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Daniel Wade <danjwade95@gmail.com>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	"Kiryl Shutsemau (Meta)" <kas@kernel.org>,
	Nico Pache <nico.pache@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 095/509] mm/khugepaged: mark ptes dirty and soft-dirty on mTHP collapse
Date: Thu, 10 Dec 2026 14:34:02 +0100
Message-ID: <20261210134025.890018405@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

commit 7b317adeb7f39c294607fff54e9b8813534ee669 upstream.

An mTHP collapse can lose soft-dirty PTE bits if pages were written and
the VMA was then made read-only, and not setting the PTE dirty in
VMAs without VM_WRITE can interact with a later MADV_FREE on a COW-shared
page such that all processes lose the data even though a single process
MADV_FREE'ed it.

Collapse does not preserve the soft-dirty bits of the old PTEs, so the
new entries must be marked soft-dirty. map_anon_folio_pte_nopf() relies
on pte_mkdirty() to do that, but only calls it if the VMA has VM_WRITE.

Further, after CoW-sharing such collapsed folios later, all PTEs will be
clean and the folios will be clean. One process doing a MADV_FREE can mark
the folios as lazyfree and result in all processes sharing it losing the
data once memory reclaim zaps it.

In map_anon_folio_pte_nopf(), call pte_mkdirty() unconditionally, just
like map_anon_folio_pmd_nopf() already does with pmd_mkdirty().

Consequently, we always mark these PTEs dirty (including soft-dirty) but
only set them writable if the VMA has VM_WRITE.

This essentially reverts Hugh's commit 1ac0cb5d0e22 ("mm: fix anonymous
dirtying") that back then touched do_anonymous_page() to avoid forcing
clean anonymous pages through swap instead of discarding them. This no
longer applies as shrink_folio_list() allocates swap for ordinary
anonymous folios and unconditionally marks them dirty before unmapping,
regardless of PTE dirty state. Keeping their PTEs clean does not make
them discardable.

This now also marks fresh anonymous PTEs dirty and soft-dirty in read-only
VMAs when page faults allocate real pages.

This has low urgency.

Fixes: e22f2fe72c74 ("mm/khugepaged: generalize collapse_huge_page for mTHP collapse")
Cc: stable@vger.kernel.org
Reported-by: Chris Mason <mason@kernel.org>
Reported-by: Daniel Wade <danjwade95@gmail.com>
Closes: https://lore.kernel.org/all/20261117075246.61336-1-danjwade95@gmail.com/
Reviewed-by: Daniel Wade <danjwade95@gmail.com>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Kiryl Shutsemau (Meta) <kas@kernel.org>
Reviewed-by: Nico Pache <nico.pache@linux.dev>
Link: https://patch.msgid.link/20261117-khugepaged_mthp_dirty-v1-1-024e4a12c2fa@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/memory.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5453,8 +5453,7 @@ void map_anon_folio_pte_nopf(struct foli
 
 	entry = pte_sw_mkyoung(entry);
 
-	if (vma->vm_flags & VM_WRITE)
-		entry = pte_mkwrite(pte_mkdirty(entry), vma);
+	entry = maybe_mkwrite(pte_mkdirty(entry), vma);
 	if (uffd_wp)
 		entry = pte_mkuffd(entry);
 


