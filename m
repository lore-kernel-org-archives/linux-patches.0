Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389608;
	b=DHvW/6zVHHyLbma2zEDvyjkXCE55PW5KqBkozXf2PE/Ma0mr/thCSD8cCcLnUFIZnGJW
	 0CaM1DSmQjNqIkN5nLflZvGMO8Ja0JCJHkRKJX9RvSkEVWVfS5wHINItvfpofW3VBZH9A
	 z6SQc+syL9w8B1c7cyWqVLAKasnI1nozKysW+oRG+3/1A1lO/0FpWAa9sbanCCiQOLazT
	 Vpf0Qa5FPmGdzNCLTsVKL56OHTA1hEvikS8PkU+aAOxYZ6TWtCZDyt5OeyftfR/Fl+w85
	 uwF9JBh73yIpO7U8xUIS7ifoFbqq3ngQEUhIGGHZ2RAEvzn/UtKWs7z90w0q+ckHg6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389608;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5Eh282n/xy+lMN+wJzC+ec0yrUNvJ2Wlx7GV9iaD4zU=;
	b=XG3K8LtvDbReZWD1ukYCYe7ZvHBsOm1rgipHaXnyHReSteYQ2eeI5LMWl/bB95OdtZf2
	 Up7XCwLy+F8eaDHu++KNXyM+XE/glnTULxSTitAu1DnpKb70vtHKdMzEckXKTa2dfzcsB
	 GH/QPYv+FLdIZB2TdvJ0bqfet9Ac1krIYfzqvoeMIGpSth73xoMS43KjQCunSynsrY8NS
	 vlyHxzKFEBZJcZlLGCJQ8tC/EyVOW/bG80CD+Jy93Pm3Jkvzw0NQNTrzNzeV+Aa732De+
	 aInSjEX1zsucdbTJtFjyzzKDiOiTcKDLRDzm4w27QyZzNnuKF7bGvTWhxWVU5nat3Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xlj214BB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77A5606A336;
	Fri,  4 Dec 2026 13:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xlj214BB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 635841F00936;
	Fri,  4 Dec 2026 13:06:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389607;
	bh=5Eh282n/xy+lMN+wJzC+ec0yrUNvJ2Wlx7GV9iaD4zU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xlj214BBkO7HgsUF58yhbfZAdo4QH3HLtfb2+94QjN/rwTlArpVxXm7dKgAw4fWME
	 jLLVzH7f+uHz9M2ft4IUe68rMJ8o1M9ZxpO0pYLS3dEemUfygRjbd46fUkYOL0fYku
	 8MQWF1FzRBvbUYY++9HtXVB4mQLBUuWVKre711XQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Wei <davidhwei@meta.com>,
	Michael Chan <michael.chan@broadcom.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 1057/1059] eth: bnxt: fix the wake condition
Date: Fri,  4 Dec 2026 19:09:48 +0900
Message-ID: <20261204100711.335493663@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jakub Kicinski <kuba@kernel.org>

commit 649c3fed36730a53447d8f479c14e431363563b6 upstream.

The down condition should be the negation of the wake condition,
IOW when I moved it from:

 if (cond && wake())
to
 if (__netif_txq_completed_wake(cond))

Cond should have been negated. Flip it now.

This bug leads to occasional crashes with netconsole.
It may also lead to queue never waking up in case BQL is not enabled.

Reported-by: David Wei <davidhwei@meta.com>
Fixes: 08a096780d92 ("bnxt: use new queue try_stop/try_wake macros")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Link: https://lore.kernel.org/r/20230607010826.960226-1-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -718,7 +718,7 @@ next_tx_int:
 
 	__netif_txq_completed_wake(txq, nr_pkts, tx_bytes,
 				   bnxt_tx_avail(bp, txr), bp->tx_wake_thresh,
-				   READ_ONCE(txr->dev_state) != BNXT_DEV_STATE_CLOSING);
+				   READ_ONCE(txr->dev_state) == BNXT_DEV_STATE_CLOSING);
 }
 
 static struct page *__bnxt_alloc_rx_page(struct bnxt *bp, dma_addr_t *mapping,


