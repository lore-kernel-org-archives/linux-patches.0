Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910413;
	b=THVguEINcS61/+75+8ILDz+6zjlrPA0HBB+8JMJwCMNDQSLTFhCZwr8zoq7YA1z8Jmzn
	 WORt9jssDUjc0v0YV47q7++9AqKkB1ReoL95iTn0A5fRlKlhQJX7AMv9ed0wHACls4lSn
	 hrBUoQkUn1XCX6oVGf4K4YPgzuki8NDHB0UNRgDXTzCAleXyYW/Dv+NZz10ytKO80XMvx
	 mrfSJxQK9y0r7/adpD7WJluQs/tViWCQS/VL6bIOxXc/Ts1rn7SMo97WY84ZgzScphXEg
	 VEpyIs31o/OBmbKWhsbcE0uuWU2VltigJcIaeqVT4T4ITZHWZr1WXyUDYsyMvABweow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910413;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QhFHWzep3iVbQDqPWNioxS9vT/IPf2Qdey876awISMk=;
	b=IMvsVHkmyn3HSK1NNDq4Fxw+j2Pt0J9rFSnJgSVkNq4xl99Q8qFut2b4JSML3seD6eyo
	 DZLNi+9YPQaeAfy9UgPcHweDlUfqCFSXmDkmmMZFaenH5pzOHUKqvoS035g9xJNm3Dyil
	 vhdMLzfs+bXsJh23w7fU74ju78C8KA0wIje7aUMKfcMASjNoA/o1izofrsDqKS+IfC/7O
	 tDjo8oM1A78MfezEM94NW1NexE8wRp4hBX3+ezXsyx2leIoQm3sloqRdhWIWlBYofD2w6
	 5LCtZUuAmhTaehT41dMSxnauGcHYHS6cAb8BoAx4ZxRvo3dYtdRZR/5KGf3pN5zXMcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0sXENTh5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8D9606A31D;
	Thu, 10 Dec 2026 13:46:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0sXENTh5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FA731F0092B;
	Thu, 10 Dec 2026 13:46:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910413;
	bh=QhFHWzep3iVbQDqPWNioxS9vT/IPf2Qdey876awISMk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0sXENTh58nKI7aCQ24kjp9o8Iw9G+SuGOiKmB4yDjnSMB+wxo/TSMj1Qjt5ilcFOx
	 8V1BHK6bj4Zpaem4mf1tEmAje+Po0vQvorhOWKQHNX7BTyHCYst/YRsPrhrMk1y7E5
	 FnEGs8r8q1XWLDOt1A9V2SEjBOn9Dgyc4kFmL658=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 103/509] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Thu, 10 Dec 2026 14:34:10 +0100
Message-ID: <20261210134026.105770085@linuxfoundation.org>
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

commit ca13678be3c2a07a903210d92c1ad8f4a9bf1c66 upstream.

try_to_unmap() with TTU_BATCH_FLUSH transfers the PTE dirty bit to the
folio and defers the TLB flush.

Reclaim must flush the TLB before unlocking the folio, otherwise stale
writable TLB entries might be left behind temporarily: writeback started
by other mechanisms (e.g., fsync) will not find any mappings in
folio_mkclean(), so it will neither write-protect nor flush anything.

A write through a stale TLB entry after the folio was cleaned gets lost
once the folio is reclaimed.

However, reclaim currently does not flush the TLB if the now-dirty folio
does not get written back (e.g., gets activated or kept instead). Fix it
by flushing right after try_to_unmap() if the folio is dirty, which makes
the existing flush before pageout() unnecessary.

For dirty page-cache folios that reclaim activates, we will now flush the
TLB immediately after unmapping them instead of batching the flush, which
is the right thing to do. Performance-wise, it shouldn't really matter
much, because folios with dirty PTEs are usually young and reclaim won't
even try to unmap them.

Fixes: d950c9477d51 ("mm: defer flush of writable TLB entries")
Cc: stable@vger.kernel.org
Reviewed-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
Reviewed-by: Johannes Weiner <hannes@cmpxchg.org>
Acked-by: Zi Yan <ziy@nvidia.com>
Link: https://patch.msgid.link/20261118-file_folio_flush-v1-2-e9e739ed14e0@kernel.org
Acked-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/vmscan.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1346,6 +1346,12 @@ retry:
 				flags |= TTU_SYNC;
 
 			try_to_unmap(folio, flags);
+			/*
+			 * Flush deferred writable TLB entries before we could
+			 * drop the folio lock and others could start writeback.
+			 */
+			if (folio_test_dirty(folio))
+				try_to_unmap_flush_dirty();
 			if (folio_mapped(folio)) {
 				stat->nr_unmap_fail += nr_pages;
 				if (!was_swapbacked &&
@@ -1387,12 +1393,6 @@ retry:
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(&ctx, mapping, folio, folio_list)) {
 			case PAGE_KEEP:
 				goto keep_locked;


