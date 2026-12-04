Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384019;
	b=ASlktV6Q9rLzzYusaJaD3bOQRKjP5rlmRE1lL3kO2dSCAjY91Mv3NL9wyEUqkUoyazER
	 sbriEJ7U/hz65dIunegkTv/lhCa8WJKjKB9vuPO5BWpmMHbBAvBbYATA3lEEIHdq3zJ2x
	 5grbRrMGkpoMfBrKniA2pqi05xt8/R4i68xethLLBQVtt+SasGvJJdzX8BDFZB1wxFvg1
	 L2iJFQ7v37L+sonNIDDFOW6PtAlm4Jho07G0zjgjz1gbo3iV9R+73dJ4D+BZsYDmVJzLu
	 PoklPSB8tZuFSRTt+opqxizfbD26CyrZ7LUXhayIMWMMvHWhjNiKgr4iDzKkJ/BfgqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384019;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pJIVEZmgpZ70wRXF7iE/J4JHFrGj+EjM1VScXDz7QQw=;
	b=x663KLpsYYnFbGkyxtyql/cWfuLo195MmOehNJKL3iplsRaksowaqt1lZ0aDEayp+vff
	 QEpVZr3TnxbcpMWkaW6O37Y4kwzLPfb+AZpdaF+3aZvg64VucoGxEY9AQ4NlC+dE2bBhO
	 xkbchrW2k/n+ik58YFTzvTbkiD4hPo97W8opnJNpKvhWVnYs2NVSmEBoxXNtN3SdXUiHq
	 7lCRN5FzMBttxGTb5YV0bbaFI1QsfFG0kDWrfmq8JM1xvgqb5pz3KQZN2Y8nunYeBDde2
	 fGLXi7lGXhyRj+ghqGXh6C1fDQ86cZeBmR39o7yjdx/nSTgpYyOQA09wgeJ7Ib3V8Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TzT3SMEx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EB3A606A32F;
	Fri,  4 Dec 2026 11:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TzT3SMEx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 823891F000C2;
	Fri,  4 Dec 2026 11:33:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384018;
	bh=pJIVEZmgpZ70wRXF7iE/J4JHFrGj+EjM1VScXDz7QQw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TzT3SMExq7eRVMG0EvtE6Oa1lYB+36nRc7gL79sHkSCIoLQ1p8hIx32wYPmyN5kPr
	 A0So1sjB59pEvfxzJj1wC2Ui7TPFbjlZTMWNStI6GuC/PwnJx0FGZWBD/oTFVBLOSd
	 aGXTW/Z9Jyxk0i1tb4TwwUmAifZJcgP7wCPPF8JY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Jan Kara <jack@suse.cz>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	Krystian Kaniewski <krystianmkaniewski@gmail.com>,
	Pedro Falcato <pfalcato@suse.de>
Subject: [PATCH 6.12 421/555] mm/filemap: stop fault-around when the walk steps back
Date: Fri,  4 Dec 2026 19:07:44 +0900
Message-ID: <20261204100625.776038992@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>

commit cf5518aa1832d82b391ac2492863ae6a7315827c upstream.

filemap_map_pages() can dereference a PTE pointer outside the page table
it locked.  KASAN has reported this as a use-after-free read [1].  The
same path can also write out of bounds.  When the stray entry reads as
none, the fault-around loop maps a page there with set_pte_range().

Its fault-around loop walks the page cache and moves vmf->pte by the
change in index.  A lower index moves it back.  xas_find() can step back
to a lower index when a multi-index entry is split during the walk.

[1] fixes xas_find(), but the loop still relies on the walk never stepping
back.  Stop the fault-around when the walk steps back.  ->fault() maps the
faulting page if the loop did not.

Link: https://lore.kernel.org/20261031-jf-mm-filemap-map-pages-lower-bound-v2-1-21029744e589@linux.dev
Link: https://lore.kernel.org/20260904121301.200049-1-krystianmkaniewski@gmail.com [1]
Fixes: 6b24ca4a1a8d ("mm: Use multi-index entries in the page cache")
Signed-off-by: Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>
Cc: Pedro Falcato <pfalcato@suse.de>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 mm/filemap.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -3684,6 +3684,13 @@ vm_fault_t filemap_map_pages(struct vm_f
 	do {
 		unsigned long end;
 
+		/* A lower index could move vmf->pte out of its page table. */
+		if (unlikely(xas.xa_index < last_pgoff)) {
+			folio_unlock(folio);
+			folio_put(folio);
+			break;
+		}
+
 		addr += (xas.xa_index - last_pgoff) << PAGE_SHIFT;
 		vmf->pte += xas.xa_index - last_pgoff;
 		last_pgoff = xas.xa_index;


