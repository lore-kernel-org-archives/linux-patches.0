Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916513;
	b=kk/qUubVNTly4CmKiztAvJ1eWhJ3a/joHZocS2LFeLH0MFV3g5zoMC5crqSoEbLcbHdX
	 cLsGCpp2Lf22eMWqcg8gJp5s474HcorT370C3dHbAl7nmm3UUC6r1scmnknV19edi104q
	 0ciMzsGIbHkJPXqH7pKe0d3J3dBzXZN+ehxPVHgT2t0LzNYdV94Ek3zEakcQahkD08DxV
	 dvNCpeFZkH8xhQDseAG8zMXXI8QqvujX/zLoP18Z96+BzStrIzdYJaLec646DelMG4lC4
	 5doDVhmxNq4hnNhLnaFPoWBaMwS9qfMDoHGBGkW7RmUJZG4AqZfjKkgH3uz9yRRyT3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916513;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8TAnJ7MwDdcnR2YhRBmhhXmD+1dJmxa+wEjVFhHZyNs=;
	b=ggTJ9AgDhfN7lEQc5xd6MzjKBVE96ldF/u5oNRTrEYQ4Qc31D+CuND1VHH2LAOQQIsJ1
	 XqY8iY7RnWtdauodVD9NcDNX0Z98N8iU5KSwqPgEmx/3ujjHzUsT0DPv5W3iOlBTxEFCp
	 7x252O3k+p/xOayjALzSlC+wPkSlt37M+aS5pdPO9blOOm3Zq3kvOGz3EAxA3HwfDZdcv
	 RHTSaDLToa2h54W0/HxWn8Xj+YIxl0Aq503BCfWQrYkwjoXfpjFyhurjBwqVO2IYKwzlL
	 wcUYhnFLM9V2m7n5+FNeIWHUnM1+ZwSHoOvmBIcXUJUnYk6Dt5Kiko+P2Kop+K8RBvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C7WLikNI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 176DF606A31D;
	Thu, 10 Dec 2026 15:28:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C7WLikNI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C301F00A21;
	Thu, 10 Dec 2026 15:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916512;
	bh=8TAnJ7MwDdcnR2YhRBmhhXmD+1dJmxa+wEjVFhHZyNs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C7WLikNIhbezTCbPWQNILMIqbjppWHMMwPrVqstgQFU1hsTJSKUWbvmUL/trEuglD
	 6lhHtUEATwwXToGWXttRZSacdpi8CDHMHMzeZRTmXaxATmRvMMX5gn8xau+1oJF5hZ
	 /+818HUIgv7ITxp/8oJ/koq524dWmSExoviqqOv8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 403/502] mm/memfd: handle GUP pins more reliably when write-sealing
Date: Thu, 10 Dec 2026 14:39:11 +0100
Message-ID: <20261210134033.832253494@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
[ sashal: Applied the check inline in both the initial and retry scans because memfd_folio_has_extra_refs() is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memfd.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/mm/memfd.c b/mm/memfd.c
index 2ab352f60cd99..af7a18ffca8c1 100644
--- a/mm/memfd.c
+++ b/mm/memfd.c
@@ -44,8 +44,13 @@ static void memfd_tag_pins(struct xa_state *xas)
 		    PageTransHuge(page) && !PageHuge(page))
 			cache_count = HPAGE_PMD_NR;
 
+		/*
+		 * Use the precise pincount where available to avoid racy
+		 * refcount comparisons.
+		 */
 		if (!xa_is_value(page) &&
-		    page_count(page) - total_mapcount(page) != cache_count)
+		    ((PageCompound(page) && page_maybe_dma_pinned(page)) ||
+		     page_count(page) - total_mapcount(page) != cache_count))
 			xas_set_mark(xas, MEMFD_TAG_PINNED);
 		if (cache_count != 1)
 			xas_set(xas, page->index + cache_count);
@@ -103,8 +108,9 @@ static int memfd_wait_for_pins(struct address_space *mapping)
 			    PageTransHuge(page) && !PageHuge(page))
 				cache_count = HPAGE_PMD_NR;
 
-			if (!xa_is_value(page) && cache_count !=
-			    page_count(page) - total_mapcount(page)) {
+			if (!xa_is_value(page) &&
+			    ((PageCompound(page) && page_maybe_dma_pinned(page)) ||
+			     page_count(page) - total_mapcount(page) != cache_count)) {
 				/*
 				 * On the last scan, we clean up all those tags
 				 * we inserted; but make a note that we still
-- 
2.53.0



