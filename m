Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917920;
	b=5UhmsJY+G7SkCnWXqqppdST1jT8W2d7u7jjIVY0H/zlcLA0Rww8qC8UZvCvXimSr36q7
	 URqjEiMrXGTBHqAtBiyOWgNV7pgxEJ+JNK4bwAoJ5FbMFqqpopY1VOshDOMlZ63KrbP6a
	 upZtOTTPys1K3J5pfYowC21W739hbgjogQ5ryByD2jRMClzWjOsPOkROaCt3Q/XfLYPV1
	 X5fMw/+fhPCbmvvariMZdROiDOslepll8L6HVZroWGePBaxxGYeACLEYA99n12Pxriyl+
	 o1zMLQzPtil1oSIQzx/UEgNTpxfPjmWRR5coT5ZD4ZcTnGctMzW0HAxItdnU7OlFoUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NOLLJjHWRDia4gnH/U0zP3vV1ylyH+Azo08In44G4jU=;
	b=so/lItWLwz7VXQ7NE7B/cKajItgQEBtEX9o1njaT9+2NqKYGCK+hnmHjlEqhPBT4mjzz
	 r3v0dbn0ZNkv+U65Qw+pdcx/g+GUbXtNro4Q5G8PaCySAX8PLqVGlBYZE3WZfgogG72U8
	 dLi5Rm3RHAjow7pceJoHf1aYWKUuDytC7qUjnVNzhjXELR/HxLDwGZRUpASFC94BMcp0G
	 2AHCpLqQkrh7h4/IgMVTSiRLps1/sH6evJeD+rzUPix2fffC2aGuvRGoaRbRO2PbmNXfn
	 nT8wfg6BgN6Yr7AtQiBGFoe4PnuIzB82YUTeOdZ4Wrq6YaQe7OoO2gW7BCLPE1Sj8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RvcB1eur;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8CB9606A31A;
	Thu, 10 Dec 2026 15:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RvcB1eur
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE3051F00936;
	Thu, 10 Dec 2026 15:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917919;
	bh=NOLLJjHWRDia4gnH/U0zP3vV1ylyH+Azo08In44G4jU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RvcB1eurWRdu/nnCVtqzmmMDOXcQaLApB4GDd1Yj3I9qz/fyyR9y6UmLMOcznDmkh
	 ORa33yUGTkmDcF6lF9ESPE6jduDswAk4ekSXb8VgWdRT8sCHxgbnSu59+1OufSm449
	 wcblNFGYAFCcWfFPUk/5eiaM7NqVNWNIpknxmvgw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 361/443] mm/memfd: handle GUP pins more reliably when write-sealing
Date: Thu, 10 Dec 2026 14:39:24 +0100
Message-ID: <20261210134029.691635172@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

[ Upstream commit d369ba5a46c65c54b94c94713ca1fb4ad6a87ebf ]

memfd_wait_for_pins() detects GUP references by comparing a folio's
actual refcount with its expected refcount. As spelled out by
folio_expected_ref_count(), obtaining the expected refcount when there
can be concurrent folio (un)mapping is racy.

So it is possible that a changing folio mapcount can race with our
check for GUP references, and F_SEAL_WRITE might succeed even if there
are some, allowing file contents to be modified after sealing.

For folios with a reliable pincount, detect FOLL_PIN references using
folio_maybe_dma_pinned() before falling back to the refcount comparison.
For small folios without that, the 1024 pinning BIAS makes it very hard
(although not impossible) to misguide the refcount comparison.

This improves FOLL_PIN detection for folios with a pincount. Handling
FOLL_GET and small folios requires a more fundamental change.

Fortunately, most interfaces that allow for GUP'ing such pages use
FOLL_PIN, in particular interfaces using FOLL_LONGTERM. However, we
still have some FOLL_GET leftovers ...

Fixes: 05f65b5c7090 ("shm: wait for pins to be released when sealing")
Cc: stable@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>
Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Link: https://patch.msgid.link/20261103-fixes_core_2-v1-1-f332954f1df4@kernel.org
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[ sashal: Applied the change to both inline reference checks because memfd_folio_has_extra_refs() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memfd.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index b27c505956d9b..bc6218faa88c5 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -43,8 +43,13 @@ static void memfd_tag_pins(struct xa_state *xas)
 		    PageTransHuge(page) && !PageHuge(page))
 			cache_count = HPAGE_PMD_NR;
 
+		/*
+		 * Use the precise pincount where available to avoid racy refcount
+		 * comparisons.
+		 */
 		if (!xa_is_value(page) &&
-		    page_count(page) - total_mapcount(page) != cache_count)
+		    ((PageHead(page) && page_maybe_dma_pinned(page)) ||
+		     page_count(page) - total_mapcount(page) != cache_count))
 			xas_set_mark(xas, MEMFD_TAG_PINNED);
 		if (cache_count != 1)
 			xas_set(xas, page->index + cache_count);
@@ -102,8 +107,9 @@ static int memfd_wait_for_pins(struct address_space *mapping)
 			    PageTransHuge(page) && !PageHuge(page))
 				cache_count = HPAGE_PMD_NR;
 
-			if (!xa_is_value(page) && cache_count !=
-			    page_count(page) - total_mapcount(page)) {
+			if (!xa_is_value(page) &&
+			    ((PageHead(page) && page_maybe_dma_pinned(page)) ||
+			     page_count(page) - total_mapcount(page) != cache_count)) {
 				/*
 				 * On the last scan, we clean up all those tags
 				 * we inserted; but make a note that we still
-- 
2.53.0



