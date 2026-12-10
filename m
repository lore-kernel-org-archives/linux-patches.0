Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910432;
	b=YX9Z0JCgRW1MFAuxXA5H/RsbByHZWYG/IKskfMB0y3JkHgdMjKH2fSl2NVqzM8j53Ukt
	 vWz6eiEpZ+uR9iFumwTzGjvVNKn3VW9NXpB+RVIOfARBmR3cr6zRZwY6rpktKojgvmdRi
	 ou0BaQnF2hqqy45hqgeufzHexWt89eE5m9nRSxezeKKcXrCPxizzc2umzS2RJ1/WhdiW9
	 Eo9sSmzb+NFhAhLOkQio0Gkbz+/bmG1xdPD2DKJp6XyWwGNjRRXlxttUGXE4asQc1it1r
	 nRgN/TjfL7tLcKLaPzPjUUVaM9wHlHhPXc2bNK+ySY929wTpwHsDDPHVJ+Q5d51JWsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nysmDaXO5lAp2By9NlD8kcQmZLcUrKgkFHnyfmP9EtU=;
	b=b3LR7QgB85pUTkMdOa2UP2n0NV7LhhVPGI/FjEZQf0x4XpBFTIYYUrM1lPA4XXRaXEhw
	 T0yVYsOn+fpLgU5bGeCoA+7djukwClVNjYh+OhSVfHAJEMa6M4gvNVSDIUql+oResHWfU
	 6mqtYQRARg2NRm6db/tBVEE/Xg9BRo6vHwthlxjmsoxH4WsMVEkFWZHm8XbPrJxv9ccz+
	 ZtPSvA9jnKPFJLCNVn2xB2BbSZC/ljRImwYfLjw0+DCN8d7AnA3Ke3vaDSjXgVOckb8en
	 FM2v8yH9gPW6dxBucvvkSWNDUxrA1wHCwpS8vDJOJ8b7I6IVzsgHtoB05hI1NrHiwOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=si+1nZ5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC23606A31D;
	Thu, 10 Dec 2026 13:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=si+1nZ5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D5D91F0092B;
	Thu, 10 Dec 2026 13:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910432;
	bh=nysmDaXO5lAp2By9NlD8kcQmZLcUrKgkFHnyfmP9EtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=si+1nZ5c5WptVeHeMDjRTCIbaqaU8YFAJcbQ/SCBrfjtaY9Wf8DXlraosDAu0e5aj
	 Cou+G5i5U0bPSXoXVSYo0V83D4eYXYPJuXMzcNUt+VeV70N0WKtmQ58Hm0KeUpqxpL
	 SCiZTFQ1GHsxf6ynDrbwciqU/XZdAIiagPGaKBaA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	"Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
	Chris Down <chris@chrisdown.name>,
	Balbir Singh <balbirs@nvidia.com>,
	"David Hildenbrand (Arm)" <david@kernel.org>
Subject: [PATCH 7.3 110/509] mm/migrate_device: dont collect a range twice
Date: Thu, 10 Dec 2026 14:34:17 +0100
Message-ID: <20261210134026.290313135@linuxfoundation.org>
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

commit 4fc9c04065870100c0a068b7868a282fc1a3bb66 upstream.

migrate_vma_collect_pmd() drops the page table lock to split a large folio
which it finds in the middle of a page table, and then starts over at the
"again" label. The entries for [start, addr) are in migrate->src[] and
migrate->dst[] by then.

While the page table lock is dropped the page table can go away, in which
case the restarted walk invokes migrate_vma_collect_huge_pmd(). However
this is passed start rather than addr, so [start, addr) is collected a
second time.

This can result in migrate->npages exceeding the number of pages the
caller asked for, and therefore in writes past the end of the
migrate->src[] and migrate->dst[] arrays.

Fix this by only handing over what has not yet been collected,
page-by-page, and flush the TLB for those entries which have been
previously replaced, similar to the other returns in the function.

Fixes: 022a12deda53 ("mm/migrate_device: handle partially mapped folios during collection")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ ljs: cleanup commit message ]
Tested-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Gregory Price (Meta) <gourry@gourry.net>
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Acked-by: Balbir Singh <balbirs@nvidia.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Link: https://patch.msgid.link/20261113-mason-migrate-et-al-fixes-v2-5-50a2ed382b61@kernel.org
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/migrate_device.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -257,13 +257,17 @@ static int migrate_vma_collect_pmd(pmd_t
 	pte_t *ptep;
 
 again:
+	/* [start, addr) is collected if we get here after splitting a folio */
 	if (pmd_trans_huge(*pmdp) || !pmd_present(*pmdp)) {
-		int ret = migrate_vma_collect_huge_pmd(pmdp, start, end, walk, fault_folio);
+		int ret = migrate_vma_collect_huge_pmd(pmdp, addr, end, walk, fault_folio);
 
 		if (ret == -EAGAIN)
 			goto again;
-		if (ret == 0)
+		if (ret == 0) {
+			if (unmapped)
+				flush_tlb_range(walk->vma, start, end);
 			return 0;
+		}
 	}
 
 	ptep = pte_offset_map_lock(mm, pmdp, start, &ptl);


