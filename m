Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382049;
	b=L+5jtcEVv3lc0HuxcxbL01pQTPn/7UlTXn1fbVLRvQtXILr34JJ2hxMl7gO5P2GIawkD
	 k+x9c6NHT30yulrSlLTNpL5EMzryoPqgQ8DzLqQnUoX6xrRp6zaw83ElSw4NONX2RsQdk
	 vER6RBFwnosKnFoTg2hWC/n8N/yRJuJYJOFkI04tCbnaxamVV7CAiS/zVWaXCyqLBsJHr
	 UAF9HssqJRYOPKpiDGLuhOn6jc1eL7oWIzeVj7cscZ/z/MSqwDzdCB4guFgnwXOx4cBj5
	 BfkSwS6HfueyFnAIwvtgdn/8bK6bae66DUsJ3mT8yEkPFWWTwVm2O4GSZNZIZ+JLSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382049;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DSGZ6/z2gs18w+/7hSnlyP4ZMUpViBfHagmyEEZgLwI=;
	b=wq4kBTFwndbAIYpY83/iTcQi9jq25Mj79+BKPGv8wLgZWnBWOvAXhBVhURkx8LowhCc/
	 ntgzhtr6T7E/jfka1Gk+sVBGgYvuGrD4ntRq27rHYDWi2erBlGMTziIwromItQn7/Vlb5
	 FhHGX+IkZ1atpA36VLxMkcdzg33+sHRyqx3JO7DwHRkdnHgEpGiDMuxgYOe795rtna9EX
	 tIBVJEKvVjxMDLvfw15qWk0Y4DPYYcsjADP5wTW/goRLfe79muPvaFfl6W8PMFM4KcvMI
	 d2ghct1+jX+84S9PggF4E5SwNVKDrUTQpMHNPNXM+FigFMytSEeEMvFsbSCyQrvYy2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FcS+Cqz3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4408606A322;
	Fri,  4 Dec 2026 11:00:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FcS+Cqz3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E58261F0092C;
	Fri,  4 Dec 2026 11:00:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382049;
	bh=DSGZ6/z2gs18w+/7hSnlyP4ZMUpViBfHagmyEEZgLwI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FcS+Cqz3EfI3sjv1YKF9mYVS2TWSVTV1q+bMSKjzu6EuKKc1Cm3AsHsE2ZUFXv5hy
	 Qy97wm5dm126WCZ4eOq7UBBjEnuE9ZdgYM/awVEWpR5ayyccxm73BU+9nSUQa6Nm6f
	 qp9anUTPYpxKQx+mczl/bEcLvaI5HXPGwwEMuJC4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 287/703] net: bcmgenet: keep DIM from getting stuck after close or suspend
Date: Fri,  4 Dec 2026 19:03:06 +0900
Message-ID: <20261204100635.419553093@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Nicolai Buchwitz <nb@tipi-net.de>

[ Upstream commit aa5a537ec43c13e4d2850468b0d88f97cce45dd3 ]

A close or WoL suspend cancels the pending profile work and can leave
DIM in DIM_APPLY_NEW_PROFILE, where net_dim() does nothing. Adaptive
coalescing then stays stuck after the next open or resume, and the
profile index no longer matches the hardware. The poll also calls
net_dim() after napi_complete_done(), so it can queue new work after
napi_disable() has returned.

Run net_dim() before completing NAPI and flush the work instead of
cancelling it, so the pending profile gets applied. Also reset the DIM
state on ring init and start from the default profile, which is what
bcmgenet_init_rx_coalesce() programs.

Fixes: 9f4ca05827a2 ("net: bcmgenet: Add support for adaptive RX coalescing")
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/genet/bcmgenet.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/genet/bcmgenet.c b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
index bc7200f70cf31..52b5e8daf9276 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2503,15 +2503,16 @@ static int bcmgenet_rx_poll(struct napi_struct *napi, int budget)
 
 	work_done = bcmgenet_desc_rx(ring, budget);
 
-	if (work_done < budget && napi_complete_done(napi, work_done))
-		bcmgenet_rx_ring_int_enable(ring);
-
+	/* net_dim() can queue work, so run it while NAPI is still owned */
 	if (ring->dim.use_dim) {
 		dim_update_sample(ring->dim.event_ctr, ring->dim.packets,
 				  ring->dim.bytes, &dim_sample);
 		net_dim(&ring->dim.dim, &dim_sample);
 	}
 
+	if (work_done < budget && napi_complete_done(napi, work_done))
+		bcmgenet_rx_ring_int_enable(ring);
+
 	return work_done;
 }
 
@@ -2703,8 +2704,11 @@ static void bcmgenet_init_dim(struct bcmgenet_rx_ring *ring,
 {
 	struct bcmgenet_net_dim *dim = &ring->dim;
 
+	memset(&dim->dim, 0, sizeof(dim->dim));
 	INIT_WORK(&dim->dim.work, cb);
 	dim->dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
+	/* Match the profile bcmgenet_init_rx_coalesce() programs */
+	dim->dim.profile_ix = NET_DIM_DEF_PROFILE_EQE;
 	dim->event_ctr = 0;
 	dim->packets = 0;
 	dim->bytes = 0;
@@ -3015,7 +3019,8 @@ static void bcmgenet_disable_rx_napi(struct bcmgenet_priv *priv)
 	for (i = 0; i <= priv->hw_params->rx_queues; ++i) {
 		ring = &priv->rx_rings[i];
 		napi_disable(&ring->napi);
-		cancel_work_sync(&ring->dim.dim.work);
+		/* Cancelling would leave DIM stuck in DIM_APPLY_NEW_PROFILE */
+		flush_work(&ring->dim.dim.work);
 	}
 }
 
-- 
2.53.0



