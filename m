Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387317;
	b=J1xYG84C3d0pz9ZKsKCKT9d3JMEU7YKqXBdLWEXHhoWQv2Z/fMpoCiV1/hsyG2SvSWca
	 ha7mHg/cFvDd5St6DdPy8fKF2wNhnEYWaxFskHPPXOLNRdVV704dRByLJ2LkQQV8GT+Og
	 4Pfq8ZStV34wcOc84ZSm6Qw1pcVLZDXO5FSI0Dkj9ZIhD4cFwNi1pbJqI4p4njtVt+nzN
	 KN7J/LkYzuIvUYMfSTS8/lC6GblhPL6ZmppuzxLW2Ou52VyDPvY68u/r6ZBHUS2nKHmVZ
	 lvXoMTEd45R94n5HdE9Gahjo8eLP+cwKaAssTMSWxl2p2UNjRqOeAhQJRGPKZ4KRvbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3CYdzOnWx6LdEavw4Omis7pCdjXopjcHtUJzDpkUg2w=;
	b=AeQKlwtXqQb9OD3ObVmN9/gjp6ZNRf1Y0DLQrF9SgerLVzTFtvku11uGmCAI+uA/i4LP
	 7pkFc8oD1gJCAEHHLko8Vu5DGn7PZ7gMOm78ShBRT08l83DBQOCarNBfbIZgMWj09seb1
	 vrNfdEgqXyjF1yyngUDmjYKSdjXzkDkrdL/80XjG+R7dsksrOS3lokHjggENolZvMF1ei
	 8tqoti/Xg+89SeJs5dRHVesgE/mcjVmaAJKbaDFfJXl0gWqiIJYo+qYeqswpHL0m/DyDV
	 gxUOlrA4LWLNMT+UAcd+Q+uirICLc6TTM8AjCzRKkYT/11SFOqK40ZCcoNPzqogoaIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="VtdsZ9s/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667B0606A32C;
	Fri,  4 Dec 2026 12:28:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VtdsZ9s/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D51E81F000C2;
	Fri,  4 Dec 2026 12:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387317;
	bh=3CYdzOnWx6LdEavw4Omis7pCdjXopjcHtUJzDpkUg2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VtdsZ9s/axfrePUipWc/eKUsUZfgHW3Sccm4oy5vin/O3AlNYqc09biXAHNTdimwq
	 db3iqPAqFr2R1dpWe6JQSJccD8NcTwCI5YKRggSywhxyonKQlRlvQ3pQIsveXFjVn+
	 YtrR9I9ZAWV7lLS20Z5hGHjf1GA8dRVZT5j7djV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0196/1059] net: ena: avoid RX copybreak for multi-descriptor packets
Date: Fri,  4 Dec 2026 18:55:27 +0900
Message-ID: <20261204100649.359207205@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit f3c790c34d228d46c4a05fe5d001d1bbea444e2b ]

ena_rx_skb() selects the copybreak path based on the first RX
descriptor's length without checking the number of descriptors. When
a packet spans multiple descriptors, this copies only the first
buffer into the skb and fails to recycle the remaining request IDs,
while RX cleanup advances by the full descriptor count.

Restrict copybreak to single-descriptor packets and apply the same
restriction to the rx_copybreak_pkt statistic. Multi-descriptor
packets then use the existing fragment-processing path.

Discovered by comparing the in-tree ENA driver with Amazon's
standalone ENA driver.

Compiled with W=1 under x86_64 defconfig.

Fixes: 1738cd3ed342 ("net: ena: Add a driver for Amazon Elastic Network Adapters (ENA)")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Link: https://patch.msgid.link/20261109141343.920187-2-thnkslprpt@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/amazon/ena/ena_netdev.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/amazon/ena/ena_netdev.c b/drivers/net/ethernet/amazon/ena/ena_netdev.c
index 87219ce075028..f7c440276463b 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -1502,7 +1502,7 @@ static struct sk_buff *ena_rx_skb(struct ena_ring *rx_ring,
 	page_offset = rx_info->page_offset;
 	buf_addr = page_address(rx_info->page) + page_offset;
 
-	if (len <= rx_ring->rx_copybreak) {
+	if (len <= rx_ring->rx_copybreak && likely(descs == 1)) {
 		skb = ena_alloc_skb(rx_ring, NULL, len);
 		if (unlikely(!skb))
 			return NULL;
@@ -1808,7 +1808,8 @@ static int ena_clean_rx_irq(struct ena_ring *rx_ring, struct napi_struct *napi,
 
 		skb_record_rx_queue(skb, rx_ring->qid);
 
-		if (rx_ring->ena_bufs[0].len <= rx_ring->rx_copybreak)
+		if (rx_ring->ena_bufs[0].len <= rx_ring->rx_copybreak &&
+		    ena_rx_ctx.descs == 1)
 			rx_copybreak_pkt++;
 
 		total_len += skb->len;
-- 
2.53.0



