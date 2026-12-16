Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441210;
	b=LAr1BSJciQZA3gmLQpzmKZmbmnqa8mciM0nEVce8yKuDsSnhNBXPp/Tp1MDHMF7idWan
	 9ismLGJrCkli02U5BSmffnorm7Gce6Lcqpu3H5SR09NCiXnLmFnqQ02xlXNkIs/aeBEgB
	 wqoIHvDH3D23S63MUGSYBVll7Quz0Zn9FrpplNDBm5XnduBnbrd/69CQ5Fs7iw1bAcj/Q
	 SRQniyN12QuEWIfOBT/PyASGFNMh0b8AI2bXv06q1zdPeIJxIu5dWXC76nyM7DIEPgwui
	 oiw9uXFbdjX25TX0BcR6GM/rrmCUWdQ0rpO6teFbXsNgv9HF+Y7FJlzfjWf87URJP1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441210;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EAPcRjP44j6V/c9mMyBPXYNo0B7Q1FMNO3J8X84CGVE=;
	b=qH7mOdiQbZY3z0UscOMsuxYY1rGQkS5/heZ1iPrbzfNRP+SEPAz304eyYRo3vsmSFmAf
	 ZvGvx/+I1Yky/ZdDSfuRFLPyV9BWEkkaMCTtDQDX3y/F64sDp3dgD8qOIAfYwZlJG+dVU
	 efR/1XKSs0bZXEVnba1uwHAMAPjfBq5jRMb3wzJm7NZ3bGqBUot/a237iUQ/BFTY7Xjg0
	 7YSWxZjCVGW0HaEWmkCfTXgYoMjFH2FgqMydmy/qsK/Sx3hhMg0G/g20Km1Kqi0DGVrvj
	 gHDeDxRWJ7LBXZ1akmEUtfu6jJgSKyXV4JUwcnnO9h6xsi8PVuv7u1CLXurZrQNwikA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2egSJI88;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF856606A6A4;
	Wed, 16 Dec 2026 17:13:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2egSJI88
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D98DD1F01567;
	Wed, 16 Dec 2026 17:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441210;
	bh=EAPcRjP44j6V/c9mMyBPXYNo0B7Q1FMNO3J8X84CGVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2egSJI88U2mAjnLM7chMNjKBw9hDCIxFNWziIox1ohXLXbmGc7pUusTwNH+Qc4Wzz
	 L63o/11qt/FRaLKSqf5S7Ybrn/CZH0E8XUhqfPKip7l6IUCDglO/Y3xzpmUftsksiW
	 LVwds7DtejdayQITlPtINFhbR9p8s/1eeiGRsak8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 306/747] veth: wake the peer txq when deleting NAPI
Date: Wed, 16 Dec 2026 15:46:16 +0100
Message-ID: <20261216145314.194342998@linuxfoundation.org>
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

From: Simon Schippers <simon.schippers@tu-dortmund.de>

[ Upstream commit b2f4c44d7d83770ee1f235a732d8e1fd831c4926 ]

Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops"), only the peer's veth_poll() wakes a txq
that veth_xmit() stopped on a full ptr_ring.

If veth_xmit() stops the txq after the last poll before napi_disable(),
its __veth_xdp_flush() can no longer schedule NAPI. Nothing wakes the
txq, also not after NAPI is added back, so the device stops transmitting
for good. This can happen whenever the peer deletes its NAPI: when it
goes down, turns GRO off, detaches XDP or reduces its RX channels.

Wake the peer txq in veth_napi_del_range() once NAPI is deleted, also
when the peer is down, as opening it does not restart its queues.

Reproduced in virtme-ng with a pktgen flood while toggling GRO on the
peer, with a udelay() before netif_tx_stop_queue() to widen the race:
the txq got stuck within four toggles without this patch, and not in 300
with it. Without the udelay() it was not hit in 1200 toggles.

Fixes: dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to reduce TX drops")
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://patch.msgid.link/20261113104648.225983-3-simon.schippers@tu-dortmund.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index a5bc4cfc02080..e499028d1f23a 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1086,6 +1086,7 @@ static int __veth_napi_enable(struct net_device *dev)
 static void veth_napi_del_range(struct net_device *dev, int start, int end)
 {
 	struct veth_priv *priv = netdev_priv(dev);
+	struct net_device *peer;
 	int i;
 
 	for (i = start; i < end; i++) {
@@ -1098,11 +1099,17 @@ static void veth_napi_del_range(struct net_device *dev, int start, int end)
 	}
 	synchronize_net();
 
+	peer = rtnl_dereference(priv->peer);
+
 	for (i = start; i < end; i++) {
 		struct veth_rq *rq = &priv->rq[i];
 
 		rq->rx_notify_masked = false;
 		ptr_ring_cleanup(&rq->xdp_ring, veth_ptr_free);
+
+		/* veth_poll() can no longer wake a txq stopped on a full ring */
+		if (peer && i < peer->num_tx_queues)
+			netif_wake_subqueue(peer, i);
 	}
 
 	for (i = start; i < end; i++) {
-- 
2.53.0



