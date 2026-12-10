Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913453;
	b=pxUpy4p8TcDne2/0dFF06xbODxVnNaupx2+X2FIZmgGYZaDA5gavxfdpVoq0FqZKrZX1
	 71ELcie5Ci9z6ZJ6ZjMCBzB62nIlp7LLg3Wedmb8MqlGUQsPmsjtj3uzLgabUYR9hhink
	 69rniD18lNqAY62t22etlsmnBRyYhWQ5rANOhzy0QhMlQWh4KrxXYSTS/1M9wsPRo8L87
	 C4oSgsFuhSoKl/hhB/XPjVCA9DXCwxTCRIuOvJFsiM1HHj6M6vIIToArPfw5dD4h+K67q
	 OdNBq7nRnthv18cDYEZvNAHpvvpg1bPUphplpzDILxWc/WYqdqteixT9DK5LU3+DyRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H6PgHzPfse3Kr6A0CaY10+ThCLj/W1Ua0qU0r9IsUyY=;
	b=Dz1IwCKFa1scikXFiR2GrMKF0425Ilo8+2ofYAW+2y4LrewEjOTEQjQHRevxHLwI9jOz
	 RSnu5axqlHDWCqdPc7z0pc2GFbnngiHgKY7P0eFrT5kL/24TLBQGqRGGHVv05qu2Xcibw
	 6UF9CPfLJrFw2eJuf7Y7kYzDrMc7Pz1rvYpRJndhCyP4BOvlp/oCnQZn8YEuGcSB+Te6g
	 dHILY1rOkq0wEvm3Kph2LneNqPOQk663ENm4K4G4gtyspKlN9UI8NUu3ben+9CviDkAS1
	 JF/YAzT3kU4w1vTqzcv4TGv7DG+xfWjUFxw6vCah8gw7ImFAjCyptyDzP/4kWz7jgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lxwsuaw6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF401606A31A;
	Thu, 10 Dec 2026 14:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lxwsuaw6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 564531F00936;
	Thu, 10 Dec 2026 14:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913452;
	bh=H6PgHzPfse3Kr6A0CaY10+ThCLj/W1Ua0qU0r9IsUyY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lxwsuaw6IcYhNDMZaBlObO3xcXM2ar2cyImSCmQ1OcXsrmNpKD+kpzPhdsxG/Fgip
	 q2EFSG4Qy9BUT8la5e3ToMnUHHi90hWGvfArYj8FQhQ+UGApryh5ZEDHnG3xxYtgdx
	 FMoaQ+Ji+itzteKkxoUnd/lZLyQox14KRhWTiL70=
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
Subject: [PATCH 6.18 502/588] mm/vmscan: flush deferred writable TLB entries before unlocking the folio
Date: Thu, 10 Dec 2026 14:39:34 +0100
Message-ID: <20261210134044.710116010@linuxfoundation.org>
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

From: "David Hildenbrand (Arm)" <david@kernel.org>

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
[ sashal: Adjusted the patch context to preserve the existing pageout(folio, mapping, &plug, folio_list) call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/vmscan.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -1394,6 +1394,12 @@ retry:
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
@@ -1450,12 +1456,6 @@ retry:
 			if (!sc->may_writepage)
 				goto keep_locked;
 
-			/*
-			 * Folio is dirty. Flush the TLB if a writable entry
-			 * potentially exists to avoid CPU writes after I/O
-			 * starts and then write it out here.
-			 */
-			try_to_unmap_flush_dirty();
 			switch (pageout(folio, mapping, &plug, folio_list)) {
 			case PAGE_KEEP:
 				goto keep_locked;


