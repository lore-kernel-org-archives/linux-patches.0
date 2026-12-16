Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438344;
	b=5P8Rj4G7eRKMKLXwaaGihyp0gp8uEJPOHk5NS1P5/xXpO+AjUzoSo/rFA9fzvrS8wK//
	 IzS8D9ElKzo6Jc3NxHcCDSiv+jQIENUqYxcFmnAATTKJr8dGBJ6RpjBosSoLaVyivALHF
	 Cb+09p8n60Ojyv83I/8uWW2gy6RoAinvRm5SbVkbGKu2Auc+6bcD5W7CkCP8WKfXDs9+E
	 VXWBG6TVDcoVA6hIGRcs/eL+scgsfPqurqfj72mi3VbLySoBwNJJ+CvE65OGvEYpneHCI
	 SHGk8cqBfv8Qrj7EN6X1swkmwsAXIWRI8k+7z4z7PHVdS1TbGT/smGa7BrXPoItF/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438344;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TFNxnPQrv124iQnAqIDlvip1BhJPRIUeLfB3nZ/tyLE=;
	b=b3NUW6hW2aD4+pRCzQ/HAZWXR9lqDabcZK2zbXBHXt8H+Kxf+UN/NuHsRwkNe/pFYubD
	 POqt6lgOUjr54ftptt3Zc0vzjBOII1g+ujHRsp+DWtwNjBO4MI1/4IjMCkGCEjmoA/CP8
	 yr4VvB2bA2Mw/4N4hzVh8y+3T6YrJ5obwv8hWtIrWpPR2EvS3Ql75LCfv635NWD1LsmmS
	 pt/QUPncbfceu8f9o8Phowx4uN2dEyF/7e019yv0RGW06DA5Wc+0jFuUWQ6nCfmRd+HBp
	 OSCY4LXiX6r5FEQC0AXC0Cw/z+6jio3luXRFZti6k3EBjbZThz2zGKNmWfNyjzkI9Zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J0ZGDEBt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77333606A321;
	Wed, 16 Dec 2026 16:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J0ZGDEBt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4FF1F00936;
	Wed, 16 Dec 2026 16:25:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438344;
	bh=TFNxnPQrv124iQnAqIDlvip1BhJPRIUeLfB3nZ/tyLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J0ZGDEBth4H7LZ07SSHH/mrP0Ha7TT1orgeAu3vmRMZ3jv7pS/vz3MN2FNFuaiQsG
	 TOUV5PQBS+lJqDOi3wZK2mrDUUoNPru40wjjOIobSsszLtDHPFd08EHKQgtiar44Qt
	 NsIy1IQlEF2vu4m/YyGbY+AfwYgoA76WkdX9YjmY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 271/986] Bluetooth: 6lowpan: Always consume the skb in chan_recv_cb
Date: Wed, 16 Dec 2026 15:42:10 +0100
Message-ID: <20261216145335.860730795@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 9515b82cda688..52e475e00a9fb 100644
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



