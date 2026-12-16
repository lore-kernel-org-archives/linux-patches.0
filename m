Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442399;
	b=ut7S6cuFBrzxfhpE0HfbgQL4xhfvN/dy+Gt208yki+PtSZjW42MMPvQQmBYbaHInVD4g
	 Mg5SOsC7Tf7+O0H4OiDRiFlir2oWVP+CtvxxrLV1EsWWIbB88uRWB/nQqlj/tz9ouHH+r
	 4j+Hr0wlt8WSpbeSsIqwCIMItL4SYCJbBmlM8JsiazXyRxgYX5XvZ4sF+wxOuyGSiY6DK
	 Rsk0hkcrHw24UCpi2zTceMntrH9bpZvqXQVPLOXkY0YlkP9RjejDyQkQeXtRAIX9IqltY
	 el2OtRkyz4tR20GVmhymSIwgeBBtBjz/FfcWLciW8aXcWkMXsV84Ige83hqvst3FXlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Px4koH1G/WJcPhUzTfcL1dv63cRu6GHRQmkQ5EHrvsg=;
	b=BYsqoM6ZIy3hQDdqRcn2nBZ32KufQzT7bSrjZTS4qgttZkScWwA14BH2YB0BSOi0VhHY
	 vK4P4VOVaXxK/LvHC8iBRihjon2xdRWnUVVfeocXvEEeL4jaaAgXh37NsRzsZAfRyxkR3
	 o35yWb1KFUIo0SM7uTaWkMopY7uSki9138IDvv8nyUvjNwjbkTFba3+QmBlWD33a7NlGa
	 ynTQG2iudH+xN9wfG+ockk2BYRjAobXB9Njd/fnldBKkUMI0yRr/OWydtv0Rg2JlD7Hvq
	 OOF8U8GEqHohA/gQlNjS0lIiEkCOgMwv+frhCUyEkNIxS1rftCBoqt7eLhqcO62m4fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sxjYhTqt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEBF606A320;
	Wed, 16 Dec 2026 17:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sxjYhTqt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 046B21F01562;
	Wed, 16 Dec 2026 17:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442399;
	bh=Px4koH1G/WJcPhUzTfcL1dv63cRu6GHRQmkQ5EHrvsg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sxjYhTqtXiltxFX+fh5jxji77kRAirWBzIC7voebUw/dpvVrgUQjulhmdfqtRvH6O
	 mPzgW45/uDjjSJjwYAbuiVvbgYzMJ8noRXdLloaJFhFSbIT1DYJkgw92DYhs3eCLwD
	 8gYJfbC40pubtVYrJTrujy6ZB0fWY//wFTW/RVR8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Daniel Wade <danjwade95@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 005/631] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Wed, 16 Dec 2026 15:43:01 +0100
Message-ID: <20261216145253.984859198@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted wp_page_copy() context to match mk_pte() on new_folio->page and the existing pte_uffd_wp() handling. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memory.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/mm/memory.c b/mm/memory.c
index 35a9457042bad..6a4b6832457e2 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3170,8 +3170,11 @@ static vm_fault_t wp_page_copy(struct vm_fault *vmf)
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



