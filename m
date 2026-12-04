Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384694;
	b=N9ZPBxcTUototvhqKBZU8z56kguehyZkx2Bq71S2yLRcEqYuqSQitAax4A3oAFRe5ZvF
	 fG9YLu6YCd/Q5+wbmmSqdwwRRF8zZg60mE498GUxsfl7dhh7RbcEkkM49DV/Jh5k3pbBc
	 fe9esatZZZ1uaXQURSWy1pbQdDfyGQQTK4SXV06phy4b+S/BAj4IEubpHQh8wVgzAPWHf
	 g/gZ/b0D0lFOhnRDrQbXNddwBP0QVhOpEf44UYGyDBBRHNymQX3+aU/kvTNYW3kcvg5bp
	 YARxF0FHDl/JmlRsnBKdq8wyQVhaZghkHWmG7/GCmJqVhtj+g6VTh2xlLvPklvUHGYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LKUBHFbxptWb9OCJuN2r9xFP3la/nK+N4OQbJ/433r0=;
	b=5thiGhX8qEX+NiWBxY7s54kJ0bjQ9CNDRpLRb4faCucW7zoO+qGjN6P0hlYrPbkZ94nX
	 oyzorZZNOIdOJnqCAs45qTBVOCvANL53On0gZ9TgtHvmAAGtg2We7AXNj1CrUDZaoXTgl
	 7lm+h8UaDY8aIMU5/7s//EGj8LIYpG41/lwNJvU1wVs45PvP1ZaW80aTCtd6bCL9aqgy4
	 48UudPRhPEyZHV28tcm2/P5F+80fpCJ2ikfbed2DgMH9CoSce+2o++A17hQzwNkJsBEdC
	 IbJernSI9FS6dztV4MeWmHF9wTNr6JxW00XK9zHL9YED0u/LrV6+ENJst/7WzRoie4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhoSfF8L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C957606A330;
	Fri,  4 Dec 2026 11:44:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OhoSfF8L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EBF1F00933;
	Fri,  4 Dec 2026 11:44:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384694;
	bh=LKUBHFbxptWb9OCJuN2r9xFP3la/nK+N4OQbJ/433r0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OhoSfF8LYZVP01zN/007TdtrNktqXMCiLEUqs0ALl7FUke/gRUTLatKznFShHubhH
	 2BuusIli2yXnjq8kV5X7Lstniq1OyWMzMZZz3ygxc5p9Ciu7qSxkblm2Zt9KjX0mHt
	 xvpXBUK6zVbb1kM4RYrIz2UKWM3vKcFVB8tFREbw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0254/1167] net: ena: avoid RX copybreak for multi-descriptor packets
Date: Fri,  4 Dec 2026 18:54:41 +0900
Message-ID: <20261204100708.679857804@linuxfoundation.org>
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
index f3a8b2f432248..94937bf5d4f48 100644
--- a/drivers/net/ethernet/amazon/ena/ena_netdev.c
+++ b/drivers/net/ethernet/amazon/ena/ena_netdev.c
@@ -983,7 +983,7 @@ static struct sk_buff *ena_rx_skb(struct ena_ring *rx_ring,
 	page_offset = rx_info->page_offset;
 	buf_addr = page_address(rx_info->page) + page_offset;
 
-	if (len <= rx_ring->rx_copybreak) {
+	if (len <= rx_ring->rx_copybreak && likely(descs == 1)) {
 		skb = ena_alloc_skb(rx_ring, NULL, len);
 		if (unlikely(!skb))
 			return NULL;
@@ -1290,7 +1290,8 @@ static int ena_clean_rx_irq(struct ena_ring *rx_ring, struct napi_struct *napi,
 
 		skb_record_rx_queue(skb, rx_ring->qid);
 
-		if (rx_ring->ena_bufs[0].len <= rx_ring->rx_copybreak)
+		if (rx_ring->ena_bufs[0].len <= rx_ring->rx_copybreak &&
+		    ena_rx_ctx.descs == 1)
 			rx_copybreak_pkt++;
 
 		total_len += skb->len;
-- 
2.53.0



