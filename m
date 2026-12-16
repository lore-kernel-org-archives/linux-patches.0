Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441101;
	b=ODpgYJ45v4iduZibLo7DEsw8UyoEM1pq0VRMKl+aHoqlt83r6VyuRCcIQ/UMUipfPoNk
	 atPguP798xr0v5twy6Mu7iWScTqGNM4etggmfl9v4DumOwofZ9e13viAyeEqPvPkeKtxb
	 F4etS5Y/QRSCsS48XGhpqjPBvMcTfb56x3M0zQJB+R0ZIUqkpxtRY/vfQ6wDUwxiYHbUh
	 h5X0eTXDHG7oJfU1g6SwHNuRPQmo29cfFtem3CKKA7R6MnoCroqvkip+loxoV+vD94yUt
	 HV68b/kZZiMJAADckh2s2XU3Q2mjQNtR9DSMYmoCx6go65fWgRFPK8RXm0+iJLEIhIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441101;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lsO6/J0OcWEy2XOVDWB9UlfGB4j1dOSOvpJ/0ogOSJM=;
	b=Wbvpryim+izrYNojN0EOo6Di/rFz+Ge1ZwJ4fgOgZ00bVgois8SlJwaC5fdaBtVOJuE1
	 ND6ggKQNR+f33mKuZ7UUfDixCDezw31KMO6VPcBy/r3H6KlaYjFj+VzfIOCzHgQ5WpTKe
	 o4vID/r9fHSIgL6//G7NQEOh+7WhA0THzoweYr/eSugrotNwuC9jKzpNZDYL9zDVt0skZ
	 oquokFpL9J6KIcOjkU5wXwpFe4f9mf2bpXtWIyM/CGgy+gigyVOfG3Yg2lDb7EetUeMFD
	 nlbN0V6q36/amMVD/v9k2jzDQMOtnmaM+DG3DRjD8tp6EXUToN0zB5wHHBq2DIJ/kwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AresLP/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBB6606A31D;
	Wed, 16 Dec 2026 17:11:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AresLP/T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E61F1F00936;
	Wed, 16 Dec 2026 17:11:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441101;
	bh=lsO6/J0OcWEy2XOVDWB9UlfGB4j1dOSOvpJ/0ogOSJM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AresLP/T7NNiaqzox1/rNKCc2Af8v9Rh+xuZGoWGe/9/VEoM1TN72PsPMTdWipLFU
	 LLQAyP9RleOlsr8VuCpmmhhswKS4ZbI7rrNBhg8SaqGz+Q0C6fgeWLi0X2Nz/GlSZq
	 qzqgUhdejtB+0mer+vurCl+FZcNfZM+RArBLpS6o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 266/747] Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb
Date: Wed, 16 Dec 2026 15:45:36 +0100
Message-ID: <20261216145313.055642596@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index ab8efe35761e5..12f7bc0399a19 100644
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



