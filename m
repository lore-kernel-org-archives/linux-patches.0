Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913447;
	b=5Y53ldznbHpPMLQFIL58hYo1W+D2RPtHXgmZrWC6kZXHT5AWxLHa3uWUtC/nqUpLI31M
	 jnCRzqgvnObmWakfZ4lZxBqgBdXJbXcrGr0/zq1MQL+JFjjqepacLtgj1fROihTW09f8j
	 az3IRkSOa9PuwImJvB5mkMNYqYri+10utq86zQoMfSwRV2zZ5dvbz3cR7KOOj6WeHHtu7
	 pIDSFzSUWaxhlitWPPVPOnNPN0PpKKdnJ8cjF6Um/z1aASGuMKykNClVYTyuLWOHghLbv
	 3XoghI2glurfHCB54tEKknlyQSsVWQDIXo1BzVgp8LiYFOnE+wYbCEpQIan2X26NNAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913447;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hgn+K4Z8gizuOl2mxdYN+jE+xDdP/UBulSrn4phiDpA=;
	b=xArB0n5j2qh2tW1n42eknFrPRhWitflPsN4CqRqFK9a3oa5N3qt847fDshB/YfEWleQi
	 bDRa7LHRI2FOGeyDIisIOL/DUEiN59nrFGQy2POwT15utaDn48T6zhSDLMkI4gvE2L3sU
	 m+QlTFvc2hkTlBDBo4R3g8FtiNxKyJsktuOOGug0yWWSAWa21FskA6h/B4oLHzJd8Pw55
	 av9X5ya2YGFylSOHSWXrYbos/umHu+3Lg5fcftWhk6fd5ZtZdvNI7aCCPzn5q+ObpZ6Lf
	 k7cLcm8bITAJ8B7vFHwDsShX3witlgmF0rhP6nNdAoL+s82D/YVHmU5T8HOov7ySWRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fnMngpFw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8414C606A31A;
	Thu, 10 Dec 2026 14:37:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fnMngpFw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8E181F00936;
	Thu, 10 Dec 2026 14:37:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913447;
	bh=Hgn+K4Z8gizuOl2mxdYN+jE+xDdP/UBulSrn4phiDpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fnMngpFwYNhcAnyKLDuJ5H714En7oJ4JKQGmzHHv6SanBeikN7Lq5bsvAwKz2IuqR
	 8obkgi3Td+A7GEQl63hrsG5uMJhWI5gndwscTj61cZDiVqGBpOz6Pl8bzlugiuq4T/
	 Vae4sg+MTmTOsyX6xydU8Zpj4q1GuJl19EHcy6j0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Daniel Wade <danjwade95@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 500/588] mm/memory: mark unshare copies dirty to fix MADV_FREE data loss
Date: Thu, 10 Dec 2026 14:39:32 +0100
Message-ID: <20261210134044.660980493@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Retained the existing pte_uffd_wp() handling in wp_page_copy() in place of upstream's newer userfaultfd helpers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/memory.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/mm/memory.c
+++ b/mm/memory.c
@@ -3776,8 +3776,11 @@ static vm_fault_t wp_page_copy(struct vm
 		entry = folio_mk_pte(new_folio, vma->vm_page_prot);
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


