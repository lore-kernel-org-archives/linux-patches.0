Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386009;
	b=5EUyye83LDz2U8ADdmKPJEFb0O4z4VxLlgnX7KgHKvXF2NGAbXFnSee+OMy6gzcvR8Kr
	 5MKyJV9/ShHyWIUiDRZ6u6SBSafqoEIkhMrBYvc6l7kxlkC/tD/a9R/rGlzG3aHxqkbYT
	 549rLYqGfj3Y8afsXe1DumJAmhaHLEvrv/0teqHivmciGrmwCAOLdPNot0EYxtHPnZURw
	 2IrJ9YIObFEnlIUrgyB+iyuGHzRQLNBWBEu+t2bc/Jk/YHSMTyFZb+/1DwlZ3YTRkBpm3
	 ihmE5jY7DIvtxIM9vu8wx+pgcAFxAAP2eH2ybNHzCm/rOLS6uBC8sHSHRmrweDJ+Oqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386009;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r3GK7rBPJUdT9doT+juWTGEnBHWKzOGpOvAqUmHIWtg=;
	b=t1ZoOFhhlu+zujoi9CXtp9lRyxMvW+b0hioLw7q6irmcsXirS6hUSs3Gn5NiI1g7xtah
	 DkNd+nrXQzOvHf28DvM9CtUZBL1qYLMGbmqnN9STw8PpRIhFyXg0DvU1Z9O/SKNcICh3v
	 kcfdGY4BwgvampAPr19SlfqpkDq0dKwEX4qsVti5PtMoFB4k+tKNxAp/gD51PRbHttQHD
	 6c7kJSDUqFMmxzzeeEMRTJMaL4whicNFa3FH/v5iOkmYTCq61WW4WOf8x3phUJdgu8D2A
	 bi80I4e50vTPGMSwOMzvsNCBraHaQw9bNVacP9xfhmnnCUB1X8z3LOpDTQkAzGTDdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=le2fzMZl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADBEB606A322;
	Fri,  4 Dec 2026 12:06:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=le2fzMZl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238281F000C2;
	Fri,  4 Dec 2026 12:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386009;
	bh=r3GK7rBPJUdT9doT+juWTGEnBHWKzOGpOvAqUmHIWtg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=le2fzMZlQW26K9z3kBgcVBhSgkdbot34hMQl1KytTuBs/JxCXKt2TlGr9ekOK4OPB
	 1SRt6OUOWVsiO//JmVgzJog8M5OXDtLUBrngRmAAU9W7Ebo410pegvgqAQR65GoYL1
	 uSN0zYyjjYayBR2Qp7L5XGz6YEjnF61enXop7BXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0787/1167] mm/page_alloc: remove the zone_spans_pfn() check from get_pfnblock_bitmap_bitidx()
Date: Fri,  4 Dec 2026 19:03:34 +0900
Message-ID: <20261204100722.620125343@linuxfoundation.org>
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

From: Vlastimil Babka (SUSE) <vbabka@kernel.org>

[ Upstream commit 2122887b04f3f2d76daa80055c2c273926032fa0 ]

Whenever the flags of a pageblock are read or written, a kernel with
CONFIG_DEBUG_VM makes sure that the pfn lies within the zone of the page.
Unlike bad_range(), that check reads zone->zone_start_pfn and
zone->spanned_pages without zone->span_seqlock.

Memory hotplug changes the two fields one after the other. If the lower
end of a zone moves, the zone seems to end before its last pages in
between. A page of that part which is freed at that moment, on another
CPU, ends in

  page dumped because: VM_BUG_ON_PAGE(!zone_spans_pfn(page_zone(page), pfn))
  kernel BUG at mm/page_alloc.c:372!
   free_unref_folios+0x55e/0xed0
   folios_put_refs+0x2b5/0x530

An attempt has been made [1] to fix this with the span seqlock check.
But that can trigger all sorts of problems in restricted contexts, as
noted by sashiko [2].

Since this is just a sanity debug check and anything with BUG_ON is
frowned upon anyway, just remove it altogether.

Reported-by: Josef Bacik <josef@toxicpanda.com>
Closes: https://lore.kernel.org/all/20261027-pgalloc-ai-hotfixes-v1-9-9c7d1aca801e@kernel.org/ [1]
Link: https://lore.kernel.org/all/sashiko-outbox-188081@kernel.org/ [2]
Fixes: 86051ca5eaf5 ("mm: fix usemap initialization")
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261103-pgalloc-ai-hotfixes-v2-5-e0d2890ab74f@kernel.org
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
[ sashal: Moved the zone_spans_pfn() check removal from get_pfnblock_bitmap_bitidx() to set_pfnblock_flags_mask(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_alloc.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index 8841d29345d13..f9ba41abb3b63 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -444,8 +444,6 @@ void set_pfnblock_flags_mask(struct page *page, unsigned long flags,
 	word_bitidx = bitidx / BITS_PER_LONG;
 	bitidx &= (BITS_PER_LONG-1);
 
-	VM_BUG_ON_PAGE(!zone_spans_pfn(page_zone(page), pfn), page);
-
 	mask <<= bitidx;
 	flags <<= bitidx;
 
-- 
2.53.0



