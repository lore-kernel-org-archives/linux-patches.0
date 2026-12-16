Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433743;
	b=tSda1R3I8Jkh0n09xPRaV9ebGDZ48NdfjnjKxU5/HXkgEv5fTGJTxFzqAtsQ2171A7xk
	 ovyJi79/Yt4NHuP83PJUe10TYhZhy33G3b31DnQTLsWYsb8zN1nPDpYhFjXkk/h2SCSM2
	 WFgOtj/3nxHxJODxbXzxPkDmdeW1aptjpdbPAFJY0EJjZZoNx8t9Z/sskQ1WNuGSHf0Zp
	 LerXAFeAvKBOiWsct3yAFVIFhUzuZgatOpiTZyRxyM8EHMWGZilyAEm4QPi7UOSQRxBVe
	 fnHTJt4oP3ZomN1pqZbNti4cSjx8xMCoDSI01ZoVyUyeLzBqBRVVuO9lFddvCf+TeWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433743;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C5bXHjHR4RQ2NqbM6AwrtW8Hifm/gJMo/hw23L+mAB0=;
	b=Ew3DdiXRfuIF8yDnc4LeMHSzJNCRgDK72v7t78teWqUoS0yfY8PxWwMhiFfHoAASB5Lr
	 pyVarWQc6S3JT+woP+kIDcmnQq6/X988gdpnzQoV7yTm1TNw+ZpDCZXYDroWgXoxtptCG
	 d5q6csKGsZlzHT5/FrQIVqCEEbGgNstlL+Q9g8xvR7nAjWXjJgajWIuM9nNd12HoXSeuj
	 WzVTkWVxTGEhf9bFq19nM375W7uIWWE6UJWiXPp7/g4/ZV07oc4ZPKwyhACtmGChPQ/rY
	 Op51XCtO2IXEsxtwFp9zp7i/3GA0Q26zGCwwlPoRvVc903EvhXHCgWEdY4qVrxnEe4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pUNBXMVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C38A606A337;
	Wed, 16 Dec 2026 15:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pUNBXMVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE4771F01565;
	Wed, 16 Dec 2026 15:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433743;
	bh=C5bXHjHR4RQ2NqbM6AwrtW8Hifm/gJMo/hw23L+mAB0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pUNBXMVny7quv4djbYkGefQ/Mz/tBdAwuRIqHwCO6N/uDY++CLhcMFb0CBX3sTOEM
	 fsisppY/wtSqsgyR3dfWvj1ebrnxigxS0ApHfKVrSNqN0rWUS7RxhFUYsuu7hi6T55
	 e0gAvMPxD5iCIz9E0u7IzmehN8wQEno3tsfbabws=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0286/1124] Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb
Date: Wed, 16 Dec 2026 15:40:27 +0100
Message-ID: <20261216145349.609090371@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 0d8f6981f55e28d8fac703bbd0e29bd9496c8b5b ]

The l2cap_chan_ops recv callback takes ownership of the skb on success and
leaves it to the caller on failure.  chan_recv_cb() violates this: when
recv_pkt() fails it returns -EAGAIN even though skb_share_check() may
already have dropped the caller's reference to a shared skb and replaced
it with a clone.  The L2CAP caller then calls kfree_skb() on the original
skb, over-releasing it, while the clone is leaked.

Make recv_pkt() free the skb on its drop path and have chan_recv_cb()
always consume the skb and return 0, including the lookup failures, so the
caller never frees it again.  A dropped packet is accounted in rx_dropped
and no longer reported as a receive error to L2CAP.

Fixes: 11e3ff707278 ("6lowpan: Use skb_cow in IPHC decompression.")
Assisted-by: OpenCode:claude-sonnet-5.5
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/6lowpan.c | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/net/bluetooth/6lowpan.c b/net/bluetooth/6lowpan.c
index 99fee6f4de88b..28e45ddfac5e3 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -345,6 +345,7 @@ static int recv_pkt(struct sk_buff *skb, struct net_device *dev,
 	return NET_RX_SUCCESS;
 
 drop:
+	kfree_skb(skb);
 	dev->stats.rx_dropped++;
 	return NET_RX_DROP;
 }
@@ -356,21 +357,26 @@ static int chan_recv_cb(struct l2cap_chan *chan, struct sk_buff *skb)
 	struct lowpan_peer *peer;
 	int err;
 
+	/* The skb is always consumed, so never return an error that would
+	 * make the caller free it again.
+	 */
 	peer = lookup_peer(chan->conn);
 	if (!peer)
-		return -ENOENT;
+		goto drop;
 
 	dev = lookup_dev(chan->conn);
 	if (!dev || !dev->netdev)
-		return -ENOENT;
+		goto drop;
 
 	err = recv_pkt(skb, dev->netdev, peer);
-	if (err) {
+	if (err)
 		BT_DBG("recv pkt %d", err);
-		err = -EAGAIN;
-	}
 
-	return err;
+	return 0;
+
+drop:
+	kfree_skb(skb);
+	return 0;
 }
 
 static int setup_header(struct sk_buff *skb, struct net_device *netdev,
-- 
2.53.0



