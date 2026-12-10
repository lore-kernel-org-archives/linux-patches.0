Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910435;
	b=Z7jZse/3R7R9JgIG07XDKuo5sO+ke1569GZb5Ny2MjChvfAUUEvvm+BrOFOPQj14QKuq
	 jiJOivtm3XeVoJgDRVK3sud/C6RxFkLIdvxR9wynjlLRVovgGnyXcBE73wpu6PsTkfXdz
	 55QroAnlGsBhGJ5opf+jq3AN+VxWg+GFQ+o5fuWKVKGE+wi9Lx4e3hQPfimO3/pRcXqKm
	 Hi/cHz/5QWYTPQffxLVlCSLLhOhWcj1ry11D8xq3L20oyTs8S7UFvJ+JT/errmue5R1x1
	 KjuUTjOQBVQaartzplz+HNQ83OCjg/GF6CI5/FsnxfbpKlp4y+ZSn4sJrN3POTHEsEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BLX1cckfT0aUsmqIgd7H3lATvCkhNsnvC0N3mt875Es=;
	b=2Wsry5BRUfxHbYhBkEC2kL0oRMakq0XOPIkYPsQ6vh1c/ZBQb9PlOMtb/wyu+SkFgvh8
	 Qxg7ScqCS7JMbvgSk11gq3wH7V6jbqoSpACG9vMryDgz5VqnfXftPw1FXPR9DvesB1nIP
	 H0KjxU3rve+8wR+txtFfINSLPnHP+NM/902B7DSVNiRGMT/S6/nu/IsENmAbRr4EUpSOo
	 hi82pFb9EWPmSZYxQJstd76qhEzC4KdEDtfh3Xdh2fQ1gteMAHNBDg64dBeHNnu6RmcWm
	 JRAeh6I3HoenlCjGSlUp9rOThUe3DUTJ1VNRDPCtSdjTAnxmpCF9G48i5N8SSIZupwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDr6W6cA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DF9606A31D;
	Thu, 10 Dec 2026 13:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lDr6W6cA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A221F0092B;
	Thu, 10 Dec 2026 13:47:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910435;
	bh=BLX1cckfT0aUsmqIgd7H3lATvCkhNsnvC0N3mt875Es=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lDr6W6cAEc36PLvxdZFnNPm6XEdulk6ssKFyvNxINV+zqB2je0X4VIAYBrWYVGLg8
	 uTDCAV3yy3mkQlmOcXXevHQJ/ThOYUY9c2/YDyoNAKR1aWEOBq3tnzQ6akOPZEAK5d
	 h6HeE0Ybt2jaZ9551AOqyK7US7XD/O9KdtrGDUx4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Balbir Singh <balbirs@nvidia.com>,
	Chris Down <chris@chrisdown.name>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 111/509] mm/migrate_device: dont let go of the fault page
Date: Thu, 10 Dec 2026 14:34:18 +0100
Message-ID: <20261210134026.316992723@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 20365e376b05d942bd9196e5a4b0486470b04b55 upstream.

When migrate_vma_split_folio() has split the folio of the fault page,
the lock and the reference which the fault handler has taken are at the
former head page.

It then moves them to the folio which now holds the fault page, by
taking a reference on and locking that folio, then unlocking and putting
the former head.

split_folio() has unlocked the new folio and has dropped its own
reference on it, so until folio_get() nothing but the page table entry
holds it.

Only the mmap lock is held for read, which does not prevent another thread
from zapping the entry with MADV_DONTNEED.

If this happens the folio is freed which results in folio_get() taking a
reference on a free device page, which the driver can hand out again at any
time.

In addition, folio_lock() can sleep here with the lock of the head page
held.

Utilise split_huge_page() which will leave the lock and reference at the
fault page correctly.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ ljs: tweaked commit message ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Balbir Singh <balbirs@nvidia.com>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-6-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/migrate_device.c |   39 ++++++++++-----------------------------
 1 file changed, 10 insertions(+), 29 deletions(-)

--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -87,39 +87,20 @@ static int migrate_vma_split_folio(struc
 {
 	int ret;
 	struct folio *fault_folio = fault_page ? page_folio(fault_page) : NULL;
-	struct folio *new_fault_folio = NULL;
-
-	if (folio != fault_folio)
-		folio_lock(folio);
-
-	ret = split_folio(folio);
-	if (ret) {
-		if (folio != fault_folio) {
-			folio_unlock(folio);
-			folio_put(folio);
-		}
-		return ret;
-	}
-
-	new_fault_folio = fault_page ? page_folio(fault_page) : NULL;
 
 	/*
-	 * Ensure the lock is held on the correct
-	 * folio after the split
+	 * The lock and the reference of the fault handler stay with the
+	 * folio which holds the fault page after the split.
 	 */
-	if (!new_fault_folio) {
-		folio_unlock(folio);
-		folio_put(folio);
-	} else if (folio != new_fault_folio) {
-		if (new_fault_folio != fault_folio) {
-			folio_get(new_fault_folio);
-			folio_lock(new_fault_folio);
-		}
-		folio_unlock(folio);
-		folio_put(folio);
-	}
+	if (folio == fault_folio)
+		return split_huge_page(fault_page);
+
+	folio_lock(folio);
+	ret = split_folio(folio);
+	folio_unlock(folio);
+	folio_put(folio);
 
-	return 0;
+	return ret;
 }
 
 /** migrate_vma_collect_huge_pmd - collect THP pages without splitting the


