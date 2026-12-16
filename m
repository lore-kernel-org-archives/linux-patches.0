Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444228;
	b=GJnsfyxNMotTvd1uq2In+RImEWpNSjjay3yrTwmkY7s/xbip3gxX+s48fUflvWIVxbog
	 gqtC+XOSMAvvU7WWBpZEnRbQ08Usyh9wnQOctuyAF8lLie9ENtlu0mmPx8FdD6huOW9e6
	 dOa3S5Z1Df7m7pDfWQJiaehN0y1+6PKEvpybeWOB7rymnQFSnLJLT36LSRLdpiPgEGJla
	 UfMY0KMO86OIOBQfG0/FT4N4k8nuvMEhT/KH3iR369QXdNFBkZwGTe9EIKYIsxTlyMR46
	 2uaB0ZmCvIY7Bc/IOj1urMubwS0pg91/8u48yXvp3MvAsxp8w+41yEtFXrk5pN2lg3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444228;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uIM39is/gRaoRAbgeWeX/0B4oX1AcUbwPq+vsDy2CO0=;
	b=mFkWnZ4U1Rdpt4xD7iCiM6H27rdmOysdveVlkmV4msAj5RljkEU6ZcKe3ZTeps8VLYhm
	 HRt/eKDgPu+wiyjS1lPbBROU5S6KRrUKaXcg5xAG/XdIGGiuzagH07/G3jzmD6/UIChHK
	 439UQd056GQdi5M55/793cJnWYqjWPGT2UeP2QxuT/pZGtZBXRc+SEZCkBN6jx/NpssYr
	 54yyu0LxsgGRZJpS7K1lELWh4kmiEoHBU4dTupMBi9OSf28efWx8RRDaLGIQyquiVm2pL
	 Zkf5xq4fli2BNMu/B8TfshBb1ECl+amCksagr7GAvzzqEhV5tc24XhYoDPgOz6sv3hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SMniI7ci;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A2160A380D;
	Wed, 16 Dec 2026 18:03:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SMniI7ci
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F4F41F0156A;
	Wed, 16 Dec 2026 18:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444228;
	bh=uIM39is/gRaoRAbgeWeX/0B4oX1AcUbwPq+vsDy2CO0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SMniI7ci9hRkkgofl0xWN8OuKp21O63sIPKL4L6VEWwRyEedgVAEsGvwwqa9CNbII
	 EVG908OPWcPjdEWkira5UhaDe9hP9E+AaFkpATxbzElR83YEomRcEToYAKoakMBG60
	 +9Ykja4eFWVDjHtRTmUr/bnRQw3z7cTH01XXPdw0=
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
Subject: [PATCH 6.1 008/540] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Wed, 16 Dec 2026 15:44:25 +0100
Message-ID: <20261216145246.444679663@linuxfoundation.org>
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
[ sashal: Adjusted shrink_folio_list() context to match TTU_SPLIT_HUGE_PMD and the older pageout(folio, mapping, &plug) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/vmscan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index da105247467e2..8ca81ccd08823 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1885,6 +1885,12 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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
@@ -1941,12 +1947,6 @@ static unsigned int shrink_folio_list(struct list_head *folio_list,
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



