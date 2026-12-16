Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442430;
	b=4wy+I2Z+rW5gox1cJb/+g81HpEq5AQ1GDeX/OpurkPmhfUunZxrALOOy+HrPJ4s5yPUv
	 1msQYuEBLUeuh5A2IUfdSek5ir4JP4dAVq4zdMdd/yQtNOz5MaaoYkZJXcg4gnKZObYIk
	 Q3d/VK/iDW7ne1NAtA62CsES28owYa0zt18OTmXV5OQMTzMBcZZ+BCVZ/E7NSicSW9HAa
	 uYUbYATp6LM0XngnHF+VplZtb45X1VnoVfDAVugRKuHycVAYd/dKW5NqEiyCyp7X3zTw+
	 f+1NLNDwK8IBBOfAo9kBkf6avLPwOOJM9DDZM3n5vyuy0JaKoHNZJJpkRxAAASlWqVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vd93cLb4/o5T3Pj9H3aD3+J8DxHtu/oL4A6935b+TwE=;
	b=Cuc2jwcEOiewp6J0/p5PRLDR/ARkcO8N1kq0XXeHyNsAXR26GKqoPeifoy9bEWtaepyV
	 TO/DMSGzsMH8iFHhkWTSYaloUu492tkG6LafIkyiXzCJBnilqRbdDwy/3UiJNLuqu7m0/
	 Ncs6Dt5sqgl0qp0xc7t6NJw7K/3cwhSr/d/WOl4r6+3p1xcL2QZ3eyeQ9DR3QTEv9OQ5s
	 +uFIZxBxoiRP+Ec94hBCOz0gtPmwlw4DTqVJ3qh/QtoYMsW0tRqeLXtPmo+Bnrpo3O3jQ
	 nt41lYbHfSbCQr2/PwsaEyPPbBlamasYTK6BHrCOUAo9GZsu6JrDRFh3XNndbuNlN4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tu4LIXJL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2780F606A321;
	Wed, 16 Dec 2026 17:33:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tu4LIXJL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 82C3B1F00936;
	Wed, 16 Dec 2026 17:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442430;
	bh=Vd93cLb4/o5T3Pj9H3aD3+J8DxHtu/oL4A6935b+TwE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tu4LIXJLPTK9seAe2sYS+X0pL8EsmKSp78jYgLP/KM3FytZGi1l/6mq//aBFkDJ2Z
	 TUYsQrO6Sim6ehEMlp+fH5Na45kS/eU8VIbhZbHuG7GiF+qpimzXnP/+Lc+EiGPlMO
	 q6C8oCWcS12fKLKMj7GHrrsFd9j8gdbE88GycTgs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Zi Yan <ziy@nvidia.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 006/631] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Wed, 16 Dec 2026 15:43:02 +0100
Message-ID: <20261216145254.011088599@linuxfoundation.org>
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

From: David Hildenbrand (Arm) <david@kernel.org>

[ Upstream commit ca13678be3c2a07a903210d92c1ad8f4a9bf1c66 ]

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
[ sashal: Adjusted the deletion context to match the existing pageout(folio, mapping, &plug) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index d099623bd3ceb..8c22e8d0b0ebb 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1958,6 +1958,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 				flags |= TTU_SPLIT_HUGE_PMD;
 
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
@@ -2014,12 +2020,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(folio, mapping, &plug)) {
 			case PAGE_KEEP:
 				goto keep_locked;
-- 
2.53.0



