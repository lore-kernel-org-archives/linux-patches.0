Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910424;
	b=b2sOsIV+QZ8yfQqQxGee1tgMvFXHexLRIxK0Stum2JmfzQmC8GQ0J2PadJMn3zX2I6HF
	 a3DdcNPQEyYl0hO8fQA+BvL6UjrVkzVlvZ5FD4WQI00EeEuPoJS0F9ZSpRmpXQMRVk7bG
	 C2FHSKFYC57kipG8NF6FSyPXU3omVrRl9LRwYoSxIdOtJndoGmW8GHnkDz00nSejm2Fvi
	 vx1LJ4OOrExirhX4AVFrdOpIsUCeuZLCd9GPitdWjnEoJh/jwqNxCg0cghfPkaZM7SnnP
	 Q9kct9+qlZInAkAQMipqbIG5yMHIe5oFtZrK3EyYvus7HP9omoRJSsTzf+nLOHvMvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910424;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F92gyYnaqU5LT8ctOS95eBGfqHspLCcoQl7R2wGPXXg=;
	b=EsMAm6uih0p0InU087vJL0k1yAyym3iODE+vq3a2ijlSBtTKSaDXHA1820cO0xN8b4y0
	 ASdRmotMXjarvh9PsnCqtsxFgc0ITv93t7JI6X/6ewZyD0P/Fhlej8HcnC0UVLk0nWd03
	 lffgcCmP3aiaLpaE/Wb/XBnQAEfplckA3xEHWkBITCRAZt9e2q/Q7xVCIfF5gJqs3sHav
	 6nEixLdO7SR8RCZ+lF9C01eRh+kQKV5j7wGO9JgR94E9AyTAaWsW/ef808k8CjROgFYxN
	 oW3WByyaZ69Ee13sJng68mTOKSSGw5KV1O/mEReF02aat4qaRln6BGuzKVbyhNGklWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="YLLR/HpI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C171606A31A;
	Thu, 10 Dec 2026 13:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YLLR/HpI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 92C851F00A04;
	Thu, 10 Dec 2026 13:47:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910424;
	bh=F92gyYnaqU5LT8ctOS95eBGfqHspLCcoQl7R2wGPXXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YLLR/HpIziQhylm7XKSWM0kvOWzf82F4u0MNbn1tI+e22IrQ89k/i1v6N5QH+Eiis
	 LFF9RsFe7nRyNzPCeNSf+NKezt1JOEkYfIDd2TcI6qDHL2g6w/haHrwYsuQktxdgFw
	 N/MEcD2kZ7A5K1a7XI+wBDPQGEz0K24GimIdAbgc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nhat Pham <nphamcs@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sashiko <sashiko-bot@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Christian Brauner <brauner@kernel.org>,
	Christopher Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Youngjun Park <youngjun.park@lge.com>,
	ryncsn@gmail.com
Subject: [PATCH 7.3 107/509] mm: vmscan: allow writeout of swapcache folios without anon mappings
Date: Thu, 10 Dec 2026 14:34:14 +0100
Message-ID: <20261210134026.209889931@linuxfoundation.org>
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

From: Nhat Pham <nphamcs@gmail.com>

commit 4436e171b0a46e06c16b8eb7dcc9e7ff5436dcee upstream.

Patch series "mm: fix swapcache writeout and cluster table races", v2.

Reviews of vswap and v1 of this series found bugs in existing swap code.
Allow swapcache writeout without anon mappings, publish cluster tables
with the allocator locks held, and leave tableless clusters to the
allocator.


This patch (of 3):

Unfaulted zswap readahead folios can be dirty and in swapcache without
an anonymous mapping. pageout() rejects them before swap_writeout(),
so reclaim cannot write them out while their swap entries remain
referenced.

Allow swapcache folios through the filesystem folio check. They already
have swap entries and can use the existing swap writeout path. Anonymous
folios outside swapcache have no mapping and already return PAGE_KEEP.

Link: https://lore.kernel.org/20261110151407.789960-1-nphamcs@gmail.com
Link: https://patch.msgid.link/20261110151407.789960-2-nphamcs@gmail.com
Fixes: 84798514db50 ("mm: Remove swap_writepage() and shmem_writepage()")
Signed-off-by: Nhat Pham <nphamcs@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-181078@kernel.org/
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Barry Song <baohua@kernel.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>
Cc: Yuanchu Xie <yuanchu@google.com>
Cc: Wei Xu <weixugc@google.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: Christian Brauner <brauner@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <ryncsn@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 mm/vmscan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)
---
 mm/vmscan.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -642,7 +642,8 @@ static pageout_t pageout(struct swap_io_
 	 */
 	if (folio_ref_count(folio) != 1 + folio_nr_pages(folio) || !mapping)
 		return PAGE_KEEP;
-	if (!shmem_mapping(mapping) && !folio_test_anon(folio))
+	/* Anonymous folios outside swapcache returned PAGE_KEEP above. */
+	if (!shmem_mapping(mapping) && !folio_test_swapcache(folio))
 		return PAGE_ACTIVATE;
 	if (!folio_clear_dirty_for_io(folio))
 		return PAGE_CLEAN;


