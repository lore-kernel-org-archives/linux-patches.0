Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910394;
	b=Vbi0ef9wfzTMyGgFwN3LdHcc+OUE+lEr0EdYp9u79M80Lzhv14qC4JECt+CAhLTp41Oi
	 9MVhMEO+BCaPr2+GJwAUVXZ3dNz8tFPt3eaPXYj2G/DNKx/skk73L0iaL5NbyP38vgg6l
	 9rjqZ9yLIxOm6uwTVodbYxCrMm2K2ER+xWa4dih5hp4tLVkhm7WDHr/bbZr1H++bYuQwQ
	 fEdpO1VUdkVuQU38b5xjVOa5iqXuuE8nfDwGz0+KtGjjfXdXsXhZ/8nr8Tf+PIrSi+M8+
	 e2rNdVoOj0jGnGlIxCHJqebb7NBtYkNLcZjZQ0SDp2IYqNzirtCMm8mRYMZFVKlC7BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910394;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/KF2KTyUTomPWJiOLfLxbtBxhiHyXtWLKqBVb+sKXmQ=;
	b=T74UvEMA5S6xb4dSzjbkOsaJxCOij64bgTJnd9+1sK9x+Dg+NVQelQTCv8EbQZ5y4goX
	 iEmK1Sf/5amzrOuUCvaCA5U7HqEGzHMa01+2AMJdvi+wobuD77MB/Itv6gwceOYMudzWn
	 eQQG7IawdD8GmoklxL0mOa7i1nfCj84OYJ0XzBlEnap6TMywAmBW9F5KxbXDQXlTQAXEr
	 uI/z3gq4d/xeuYWrGR3J2c+B2WfqTNV1OD2JK/EyvdWCw6nfVi5n4991dL+fttJfVEttz
	 hpGwjXFPNvtnFFVhi9cfNRsiMzodo07y3urHHULYhAQL+WWnzuDnJqxqjmbVg8q/OSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTbniGF9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B5F606A31A;
	Thu, 10 Dec 2026 13:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wTbniGF9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C02A71F0092B;
	Thu, 10 Dec 2026 13:46:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910394;
	bh=/KF2KTyUTomPWJiOLfLxbtBxhiHyXtWLKqBVb+sKXmQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wTbniGF9606ReP4AMftyHKMDH+zVD1eiQ2Ko+KtyyV6QnrIilPBAbWFS4IuctffKz
	 UoyOgUOhyVs5NAh1mATOBAbAGQOBqA2q2bhiyOr3Y5HvkLKFeb6Bz08o3QjXEcAQB7
	 rCoAUpwL+dTZ1oWvsSEVpJ+HeeMqpWAO1diSgzPw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Daniel Wade <danjwade95@gmail.com>
Subject: [PATCH 7.3 097/509] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Thu, 10 Dec 2026 14:34:04 +0100
Message-ID: <20261210134025.943990041@linuxfoundation.org>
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

From: Daniel Wade <danjwade95@gmail.com>

commit e81dfb6df941a84ec004b1eff0a5492ca919d537 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/memory.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/memory.c
+++ b/mm/memory.c
@@ -4086,8 +4086,11 @@ static vm_fault_t wp_page_copy(struct vm
 		entry = folio_mk_pte(new_folio, vma->vm_page_prot);
 		entry = pte_sw_mkyoung(entry);
 		if (unlikely(unshare)) {
+			entry = pte_mkdirty(entry);
 			if (pte_soft_dirty(vmf->orig_pte))
 				entry = pte_mksoft_dirty(entry);
+			else
+				entry = pte_clear_soft_dirty(entry);
 			if (pte_uffd(vmf->orig_pte)) {
 				entry = pte_mkuffd(entry);
 				if (userfaultfd_rwp(vma))


