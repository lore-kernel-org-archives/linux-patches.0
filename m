Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442918;
	b=LbF2C0eKGJOTYDWNRd26Zy2iodm5Hbz76Su6pyXeKEdOR+X7JZvsmrfmqDADCpOb7Ala
	 fXH7nZVeiqZwsLEFagW4j01nM5l2XAzech6wVKFyuPbXQe9vNxm3wdU3bs97q7mJ5graA
	 Jh2YQajjOvYZoPRY+rhaFRPIz3tuCdApm6DqxCsRoQKGyBORqU2908lkEXMbGxCGIF+9G
	 QJ7c6lT3rnlEQjDGW2hK3eI9Ww1E7C55C6+E6WOF6uvz17xwiQMxFxkIUJ4UW8hQK+AMo
	 dkLFJegwCE7oLAopO1ttJslLnAndrPDV5l6LsXCe2wgbMEJN5S08sAQNXpM7EkuLMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5BCRp8fw1HZcCYnjzxvgHEC4JNxRb7L3C7iTHCGcmg4=;
	b=hjaPii/j0dlB9L3lM6Z63R4m5mW6nW5d+c72Zsqc3tQJKKI5XeU8xROyjgxUHMZW/bMS
	 VaEj/cWJbErPuu/ZHw30wVxE3m1dHCXEWP2ApatyIlQM3O2MomETLVhUcWOCROjyQhD/f
	 iBCxUlvdQ3iPPlMDvs7sg290XrV6pOZ2Fdngx5tuxwVMMKhqp6sLbBFXmWzo/2yHFWo6t
	 tCMkuF0Ik15fW3YhyP1e4bc0v0Y+/QE+tjpn0G+Kwh5dJNsnjPAzo+yfHm4ZBSLYN0QbE
	 tFg0hl7TtFJfDxczDEGhYF6KZaSZsQkcHYfSpNo+pZ+rTEvFtfWx2vyY4+GylNVpZtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e75Q7mCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 356B5606A329;
	Wed, 16 Dec 2026 17:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e75Q7mCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 413231F00936;
	Wed, 16 Dec 2026 17:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442917;
	bh=5BCRp8fw1HZcCYnjzxvgHEC4JNxRb7L3C7iTHCGcmg4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e75Q7mCsMrnrh/7hHs6CE5hJ13qqTvi+7fIza6WeIcFpBNvyjC/hoibdFF9tBMBNV
	 d/10UluWe0NWoGzhrjcd7AS8nCrNysfdlYlO2KEKscD8FKzMNwq+BLadMmpjhb0B5Y
	 W3jMw01+3swqyIvbtm2xiGfZE7w9drjoIKtltFq4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 208/631] Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb
Date: Wed, 16 Dec 2026 15:46:24 +0100
Message-ID: <20261216145259.661454617@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index bdd6bc2d169bf..36456f94c6c44 100644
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



