Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386796;
	b=qzLQNXU2G3U7Pz+cISPjYNYqRucyf06aaSClkzivG2JZnDhgmtKg0y/ErdHGF7dsduvD
	 GBFcqgFUEIadMIWq8D00/p7pjO3T5KLg6fpjlKQQcZU/q+ATbzlOgw63vLdva991Zgq3/
	 D+i/Jj1S7Q53gd1WZVbnlhxoQjTtdJwxfxVoMaSoMgCSifkxxGNnx1tLZ+Uid18GimPWI
	 uDz1UMkVUxDvh6zIxJEDKgqXcnlvUJ6xqN8dD0g5DXKonEeNLNbNSS8pPAkr6CukyRNaI
	 cgC7PTaZ+1E3gb0PQVudBKlc+NmIjtUxeN9Mfsa19QUR4J0LgVLRFBWBNlwbikem1yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wObWh56rQmBx6xtM89gP0zzkEjlz1sWv9KmW+RHXnEY=;
	b=0P8M4DsiwWYEmnyKH3on86w2qB/4bQyC1Tp8+77ptaGyViePbtkqmyYu1zyfAHMZsn/D
	 fWHr0E4hYQwNIg/z7/rWYIeHKQl9fSK/IWLGgAirnBVlgyWQsM90izb5FXTRPI3jRSSD5
	 /jq4S/2MB2bflqYHGHXyJTV8zNHQB4suP2GETiTE8B4NYnbcbrvPbh/KUBgV/XjxKOHcD
	 qn6xvWwOaSvc1G+2nZYe6bt95Bk9CbFNbHLPQxx9d2UW7HnoF1lrfJj24ox3S2XYGK5tQ
	 sH3XLyi4Hn491pHXHX/xDYD9KSTRbnhZzh2GHbul7GhVUweUq7uo1/4C4tBMtw9EvlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+POfTsH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 946D7606A32F;
	Fri,  4 Dec 2026 12:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=u+POfTsH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1596D1F000C2;
	Fri,  4 Dec 2026 12:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386796;
	bh=wObWh56rQmBx6xtM89gP0zzkEjlz1sWv9KmW+RHXnEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=u+POfTsHaI1ys72gydxYuMf3Ip0WhzSAXQ2o/2gd3LQNRwQ2u/tVdN/c4DrY5axaQ
	 FGrZmaJrBDwv69R1q7YVN2iudCtNzbb3xIc2Lf2eDDG+iXWeZP+gvTnL/08J51p2MO
	 3+IISM55T9JsToECD/X/zm+vUno0cs68XAMwXePk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 6.6 1068/1167] mm/filemap: stop fault-around when the walk steps back
Date: Fri,  4 Dec 2026 19:08:15 +0900
Message-ID: <20261204100730.019275926@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>

commit cf5518aa1832d82b391ac2492863ae6a7315827c upstream.

filemap_map_pages() can dereference a PTE pointer outside the page table
it locked.  KASAN has reported this as a use-after-free read [1].  The
same path can also write out of bounds.  When the stray entry reads as
none, the fault-around loop maps a page there with set_pte_range().

Its fault-around loop walks the page cache and moves vmf->pte by the
change in index.  A lower index moves it back.  xas_find() can step back
to a lower index when a multi-index entry is split during the walk.

[1] fixes xas_find(), but the loop still relies on the walk never stepping
back.  Stop the fault-around when the walk steps back.  ->fault() maps the
faulting page if the loop did not.

Link: https://lore.kernel.org/20261031-jf-mm-filemap-map-pages-lower-bound-v2-1-21029744e589@linux.dev
Link: https://lore.kernel.org/20260904121301.200049-1-krystianmkaniewski@gmail.com [1]
Fixes: 6b24ca4a1a8d ("mm: Use multi-index entries in the page cache")
Signed-off-by: Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/filemap.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3651,6 +3651,13 @@ vm_fault_t filemap_map_pages(struct vm_f
 	do {
 		unsigned long end;
 
+		/* A lower index could move vmf->pte out of its page table. */
+		if (unlikely(xas.xa_index < last_pgoff)) {
+			folio_unlock(folio);
+			folio_put(folio);
+			break;
+		}
+
 		addr += (xas.xa_index - last_pgoff) << PAGE_SHIFT;
 		vmf->pte += xas.xa_index - last_pgoff;
 		last_pgoff = xas.xa_index;


