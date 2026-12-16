Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445654;
	b=Tve/VXkGNZEVYh6vSNyBtCaBpF2/LWqKCZcMs15t7kRr0CjL2lH7+fwfZOIid+fwU6PH
	 KdrFHAiZPWJISxCj4a/xQ0VjqxtoS5nC8nmA01M1C95zfLliM7VpAfnI/nRsVvz4O9mtD
	 p3lKaNc6znxdDdWMCH5XSuDh9PHy87EJi6x8um4u7gM5BnhtuTLXL/T4nM1nRdHE33Ym+
	 TaNZdgblr94trRmoAaYvdKbuHMHH77SFXAMGRLjpqvv73V4DOwJtLgAQEFZEwjxkphlg9
	 qspi7USSVo6dbHhp+oN8VwHAUcMOEX5rXfnl3EkTCyw/OVYjNKTMDcHt5i/5T5iFs4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445654;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ojwfVzDcxaR8PpZTMULA6fCZejk0Qy03Hrsoh7SBg6c=;
	b=eLu3oSJytrkR22xu0ZHWL4LXgzBQV7YmCfiXN07wp9BlxSzdIGk5lL24ezMpY8ItdPmY
	 BVU3OTTtl78QmkKWJcxx3SmEoy3fWuUGwnC8imrLVyPCPraGDrXYEDHhwUnZJ2UDVuf/N
	 6NsOp4jU1S+FqcsxLJpcW9pE+R12DNylQ+AbTYg5OaxhumXPP2y0PJAa0rYciPQ5tFw/z
	 dnO/a7cWas52se6OlC6JIE+eM1p8kVj/qLBpWcuAWmqy86TVv8bOwmOZgPdLe+2Mbuf4E
	 PMg/HnwuqH4t5H4pWUqOJeIM1dQyN5lfypMDFXn3uCt9QejNeMqKTJC6PaH4N5XlQfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvY5e0VU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7AF8606A320;
	Wed, 16 Dec 2026 18:27:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DvY5e0VU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15CF11F00936;
	Wed, 16 Dec 2026 18:27:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445654;
	bh=ojwfVzDcxaR8PpZTMULA6fCZejk0Qy03Hrsoh7SBg6c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DvY5e0VUujeGn7We4YHIAncmFk/dHUh/Rs0+sXyzdTg8oxnLcSOf/3jATkZ1N20ME
	 4iaLnLSndNX+pGFZU0gTXjof3swAzDvlq0sHVXQPWepzZe0uKkV2yAzZC6NZlDZGoO
	 TO52d3o7j8N4/5H0EPcixzsPchg2M3xSOWzNufyI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Ling <zhuling2709@phytium.com.cn>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 498/540] mmc: core: Mark the end of a truncated scatterlist
Date: Wed, 16 Dec 2026 15:52:35 +0100
Message-ID: <20261216145259.971813854@linuxfoundation.org>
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

From: Zhu Ling <zhuling2709@phytium.com.cn>

commit c4951075e3e0e94ec928f8bd71587840c8c5f806 upstream.

mmc_blk_data_prep() maps the remaining block request before trimming the
scatterlist to the size of the current transfer, for example during
single-block error recovery.

When the transfer needs fewer SG entries, the trimming updates sg_len and
the length of the final retained entry but leaves SG_END on the original
last entry. A host calling sg_last(data->sg, data->sg_len) on this list
will hit its end-marker assertion.

This assertion was reported during read recovery with a Phytium host
driver in a vendor Linux 6.6 kernel. The same trimming logic is present in
mainline.

Mark the final retained entry as the end of the scatterlist. Subsequent
blk_rq_map_sg() calls can still extend the list: blk_next_sg() clears
premature end markers before advancing to the next entry.

Fixes: 6a79e391df29 ("mmc_block: ensure all sectors that do not have errors are read")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Ling <zhuling2709@phytium.com.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/core/block.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/mmc/core/block.c
+++ b/drivers/mmc/core/block.c
@@ -1506,6 +1506,7 @@ static void mmc_blk_data_prep(struct mmc
 			data_size -= sg->length;
 			if (data_size <= 0) {
 				sg->length += data_size;
+				sg_mark_end(sg);
 				i++;
 				break;
 			}


