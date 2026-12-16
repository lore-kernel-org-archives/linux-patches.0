Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433876;
	b=hp/G51tvYryp+2hhZDbOjpBTt9PBSvlhBDKyS6WmpV7VsIjL4ITfbt8txmXjzoOpwfpF
	 sbKCHRRw0uefj1Yq9SSR89QY4QGLwTo1kLa09MlBluyAA/5SVrOWZnBqjpwmIGcMTiHTS
	 IleALDS90ML4Y0o+j1Re6i6r6M88JTsJ/zueIA5OMu3v2dP4Yv/qzXYxmG2lRynkalbvC
	 VpUUXPsFR/3a3MWHvEAaYTw5T6OSbDEMNb+y5TBpooqW8GB8mjh09tS5uERRYh3YYsrgL
	 xyGcbl+yVLQGzeR44Qoi9Q+/7CQWcc34CEVB/RkxuoyIUaOdQHUHGfhBpPr0LSzqfdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8dlkAiKy/J7beV5VWGPQtd6I00P6FxFml7/noVnSB70=;
	b=zKrChWUMgIKVuy7mUKo/6u4tvIV64c2macL5mc2OAJP8AlNX0k+IFmVQVcBsNofmq71r
	 trbH7VxbroDw30J+9d73EriXcKY/oRqXEHA3lkdYqGL1vRHNZ3wJm/7Z225KPuBAvQgC3
	 viecZx2QK1Nx+MDARO07P1ZemWPEE6MSge9nlTh2yDosy/8cow3QnGVeSd9vEGQdVUuWb
	 PCarszrm/BZGqfaHgD+SI71uOsnzobYgkFVQp9aaiAHebFvNv8jD/JPyHbXPVRy5twAfe
	 e0uqJ+UsYmfq2xmMUnNR9ORvSi068sin5ohtvqC1I8ypLWH+fk2YedERw3okXFeEfXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JVJgMFZc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 213F0606A31D;
	Wed, 16 Dec 2026 15:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JVJgMFZc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718C11F00936;
	Wed, 16 Dec 2026 15:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433876;
	bh=8dlkAiKy/J7beV5VWGPQtd6I00P6FxFml7/noVnSB70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JVJgMFZczrjo14DPCsapXrXS1OYtKzXv63idRSpud3UGtT+Z+OVbjQzzcq1Bm3YBX
	 BD84Ze2KEfcKFMoSwbSR0LQAAatBnf+NJ3NxUm4oy0C+zcvVU2daO+ao3JqbM0RrZR
	 +9Zfcai2OMSTq1bOULfKxMX45bEp2WQegA6+o0Xo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0352/1124] veth: wake the peer txq when deleting NAPI
Date: Wed, 16 Dec 2026 15:41:33 +0100
Message-ID: <20261216145351.245998231@linuxfoundation.org>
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
index 5d49ee56a71d2..2b28448cf9a43 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1087,6 +1087,7 @@ static int __veth_napi_enable(struct net_device *dev)
 static void veth_napi_del_range(struct net_device *dev, int start, int end)
 {
 	struct veth_priv *priv = netdev_priv(dev);
+	struct net_device *peer;
 	int i;
 
 	for (i = start; i < end; i++) {
@@ -1099,11 +1100,17 @@ static void veth_napi_del_range(struct net_device *dev, int start, int end)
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



