Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444686;
	b=Ny/OUFI4yAONzysA84uVVxPTamdz+h6cPnfnuZEKLRHMLsmUTAaEebNu1mPayGGNp6Il
	 FocMSXmFfkFNezwJK0pl1NR/4mNJX8677TrteNdDHTiyMjv9EaeH+1NH+CW5QCJp1nEbN
	 utPnRJ3FDuN2diujQuzaCkqwtEZNgGioARUSamPH8V1WmdQSos8/HDZ19T57ds46/sZKw
	 kqfKZUdSuKXJSA07kQNw9xD8RvMmRNtAYx89rajRNoAqDZZyWJy8m7fBEr0wvT+CjA28h
	 itJwvuavVODXSIvRORkQfWi4krYrrjIC/ZKsr+TjQN7v3pQ9ayYJw0Y7wcMmYTqY80Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444686;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pz4brxaqAuP/nNfI6RmQ2STp6Pg0xuG0EgXNnLubteI=;
	b=JFo2zzzbkwr7TWPUIg+ay+D0+04xilj8NK98S2+7ZmHXjwHN7YSX4RrJFSnNKmaJ2i4u
	 eUTU5gCNoyhnE9lEk6qy/av3lGXmhRkh8vwG0Lyganail92QFkX9khispn6HuHRu1iChH
	 qEjBlYwUpZcQUl+tjx8zRKSZm8kZ0yPO7D92UEMIutzsuvtRJqeI71rPsYBXM4zCXsppE
	 PYB4hnOqse2HSbvgF8+zWJ/NA3vzLqMNBFWqjVsovZZsNN6LEgG9TlQvFbRd+mZ/DCPXG
	 PTcmqP3qC1zQ38v4B+b0Z9RX4BjB4XihYpnOcMjijnHwN0B2K+kkTdYtwZtKxfan0wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=toBIBRkY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A14606A334;
	Wed, 16 Dec 2026 18:11:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=toBIBRkY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6220D1F00936;
	Wed, 16 Dec 2026 18:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444685;
	bh=pz4brxaqAuP/nNfI6RmQ2STp6Pg0xuG0EgXNnLubteI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=toBIBRkYl89tBMRdTOzngUVOvImbWHQsifiu++dF8KA0Vi7N9i081CBRjjx4SrVt+
	 kcFOyQvwzTPeAfOgCBkv7k7HGavnxuK6AK3aZ6XDOYZI1EsNVKg8r8hDfw5CfW7oWS
	 RLNal0+idzrLam3Y/R3JVSwS7UyscPjsMpGJtN54=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 194/540] Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb
Date: Wed, 16 Dec 2026 15:47:31 +0100
Message-ID: <20261216145251.497093061@linuxfoundation.org>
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
index 74fd4ca682df7..79281b8440be0 100644
--- a/net/bluetooth/6lowpan.c
+++ b/net/bluetooth/6lowpan.c
@@ -344,6 +344,7 @@ static int recv_pkt(struct sk_buff *skb, struct net_device *dev,
 	return NET_RX_SUCCESS;
 
 drop:
+	kfree_skb(skb);
 	dev->stats.rx_dropped++;
 	return NET_RX_DROP;
 }
@@ -355,21 +356,26 @@ static int chan_recv_cb(struct l2cap_chan *chan, struct sk_buff *skb)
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



