Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435870;
	b=BBM4obRTiqXedabresswMegWFtOUg4I9UmCKzjRND8u71aBU7fmX9HoeApju6nksP16n
	 S3lR2OrUBoQ+pjiflhV9TfXZnrqRzXpnDma7ethfA+1OfIjAl9k9Fhzry4yOAUIlp5P62
	 T1PiwllrmeW2GlxHqHTJGSzYbL7nwa6IiHE95jOoymldvnAIkAAAxz5tuKIqmSGL3B3U/
	 IKs4Sn8wNPu9aDd/AqwwiqXMmkj/IwDiqEZpVT/zSF9cvLDnwfZB0qZbenBNN9Rqq3SS9
	 vkExshht9e7WHs7G7+2ghpvwUv70U2Rac4MSilvG+h3HXNJy2kU9AaJgd7IWMkXGNlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435870;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sKU76DQTMWFfVjr2UIAGTb1hoKy+d3+Zjs6x7d7TKMY=;
	b=MaI/pnP/K1bFtBZCPr+28bWFINL74t9apSER4PKHCHrsWTdaWbCHueKC3cQqk/wGj8+l
	 F8v6BPtFnKuhhmNRuhuIkimn7RrvEAbWVxTGpjwSBqKvlRJxXGmmxXpMQy1soOugO7n7D
	 C6A0Fkn8E1Xn/DoRBuqlYmEky/rZnRaWI35LA7wTEIaehFn+LQzOAcD1KycakiJtmapQv
	 lVMZS4K8Djem/6IEolm8m6Ok9EOggGDabW1BNEEeiosIssCq0NnVBacFTJbKwbb7BO8Gd
	 XruCIFKjTz4rqxIlaIyoNVuH6IolfnHOuzROlWyDB702mtL5dhmz48sSPBopp59fPwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mhDYao90;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99A80606A326;
	Wed, 16 Dec 2026 15:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mhDYao90
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD9651F00936;
	Wed, 16 Dec 2026 15:44:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435870;
	bh=sKU76DQTMWFfVjr2UIAGTb1hoKy+d3+Zjs6x7d7TKMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mhDYao90LrRHNKvb/L0pWXmAGOx7wv1uCHq2owR4+V9bGO9ErcI49Xe9ZWnjOs4Ro
	 GSJ2niHlZCybyJPYvU+2xdSJoTH765I0uQpT2/PnwpDn0ZMdiKHdvOo1XWN43BSscV
	 DyV+7htmz+fTViHC55amaGuLOQHVLxyVUhSjCJKE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Imre Kaloz <kaloz@kernel.org>
Subject: [PATCH 7.3 0852/1124] firewire: core: retry page batch allocation in fw_iso_buffer_alloc()
Date: Wed, 16 Dec 2026 15:49:53 +0100
Message-ID: <20261216145404.178040652@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Imre Kaloz <kaloz@kernel.org>

commit 23f2e0bb71429778cbfd7934741c79d02afb6e46 upstream.

alloc_pages_bulk() may return fewer pages than requested, e.g. a single
page when the per-cpu page lists are not used on a CONFIG_SMP=n kernel
since commit a373f371166d ("mm/page_alloc: effectively disable pcp with
CONFIG_SMP=n"). fw_iso_buffer_alloc() treats any short count as failure,
so isochronous buffers with more than one page cannot be allocated
there.

Call alloc_pages_bulk() again until the array is filled, and fail only
when a call makes no progress.

Cc: stable@vger.kernel.org # v7.1
Fixes: c2f60aa1602d ("firewire: core: use common kernel API to allocate and release a batch of pages")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firewire/core-iso.c |   13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

--- a/drivers/firewire/core-iso.c
+++ b/drivers/firewire/core-iso.c
@@ -39,8 +39,17 @@ int fw_iso_buffer_alloc(struct fw_iso_bu
 	// Retrieve noncontiguous pages. The descriptors for 1394 OHCI isochronous DMA contexts
 	// have a set of address and length per each, while the reason to use pages is the
 	// convenience to map them into virtual address space of user process.
-	unsigned long nr_populated = alloc_pages_bulk(GFP_KERNEL | GFP_DMA32 | __GFP_ZERO,
-						      page_count, page_array);
+	// A single call may return fewer pages than requested, e.g. when the per-cpu page lists
+	// are unavailable. Call again until the array is filled, or no progress is made.
+	unsigned long nr_populated = 0;
+	unsigned long last;
+
+	do {
+		last = nr_populated;
+		nr_populated = alloc_pages_bulk(GFP_KERNEL | GFP_DMA32 | __GFP_ZERO, page_count,
+						page_array);
+	} while (nr_populated != page_count && nr_populated != last);
+
 	if (nr_populated != page_count) {
 		// Assuming the above call fills page_array sequentially from the beginning.
 		release_pages(page_array, nr_populated);


