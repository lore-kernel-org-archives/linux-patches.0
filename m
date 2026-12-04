Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383594;
	b=kIbhAhXMdl+ZT22f5SVqunW5NCLaVNirJzx/w1HBwmoMcynGznEIyDCCN7lsCrQxhluQ
	 rPZEe6VBeK7LA4xJ5XUEkK3R3fY089wjjiJHaZj8SeUZBNw0OuQZFFWkj5S16qnwx+KLd
	 W00b3dnkL7wb7XNXb9vqCv941G1t1mNIWKGmA9fQPH7TJGruGnd1aO73Ekn40hEXzgTjO
	 ooFI1wBYhHNOAwT+EGCnzRtB9n/nzt/HCjEuEm5d2f7CfVavec5K3gPLf38NWwBOqVJGI
	 e5k/T2577GWzkj32X7ytbWH1XBAypHpnx+Rd5b+dQu8drSe0tB2nmLCCDYg5B4FmgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383594;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T1x9rEsNGJrM6ogcw1EJ2ujwl6Ro/Ngs/8cN7h45H9I=;
	b=s46TY4Qt4pFFkUMEwws25U7B8za4QW43SKM91AbYhTALRV3b9zvrNlUmAbhx8Wpm8A1p
	 eugGVXLRjU37NEI/2h/zbFw7n04MLlNAISd6OGODtxEy9DLCfHqs0XRGwlRQFGwR4jyZx
	 xydeym8rw0BZv2xJh70Xr8YFeJVk8dv6dNdRGKDorDh0R1ga8aMaP/W59FTce8A9xVdGI
	 4FCBP+K5BKCzGX8Tg8fzRxs8Kv77kd8gYXb1t3sCgJttKO8Z/Qtr8QF68hC+1EDkLiHvW
	 VOfHXN7KCHE03T1jCuyr9gYZp/fr3wdnSpdu2NO9iC7pcMMF0H84vZDdwJnUoU9LECQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="oNzltx/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 096F4606A32C;
	Fri,  4 Dec 2026 11:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oNzltx/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ABC01F000CE;
	Fri,  4 Dec 2026 11:26:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383593;
	bh=T1x9rEsNGJrM6ogcw1EJ2ujwl6Ro/Ngs/8cN7h45H9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oNzltx/3hSntM8R1864w7UY2YKw9GuHwjxPFeIvRf152VSkZxg/G9HYOvlmuMzVos
	 yWuYgk1SBlXfrQkN3YeSzU/U93P4OsQRNoy9nM+uaCuJCxo0nh93I8Mejht5izngc6
	 zFEg9k0LfTapsDiI5gCJnSi5Y55oWkfROg9/5VEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 281/555] net: bcmgenet: keep DIM from getting stuck after close or suspend
Date: Fri,  4 Dec 2026 19:05:24 +0900
Message-ID: <20261204100619.835048276@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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
index 342ee9d25dab2..9e9d079564b77 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2427,15 +2427,16 @@ static int bcmgenet_rx_poll(struct napi_struct *napi, int budget)
 
 	work_done = bcmgenet_desc_rx(ring, budget);
 
-	if (work_done < budget && napi_complete_done(napi, work_done))
-		bcmgenet_rx_ring_int_enable(ring);
-
+	/* net_dim() can queue work, so run it while NAPI is still owned */
 	if (ring->dim.use_dim) {
 		dim_update_sample(ring->dim.event_ctr, ring->dim.packets,
 				  ring->dim.bytes, &dim_sample);
 		net_dim(&ring->dim.dim, dim_sample);
 	}
 
+	if (work_done < budget && napi_complete_done(napi, work_done))
+		bcmgenet_rx_ring_int_enable(ring);
+
 	return work_done;
 }
 
@@ -2629,8 +2630,11 @@ static void bcmgenet_init_dim(struct bcmgenet_rx_ring *ring,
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
@@ -2906,7 +2910,8 @@ static void bcmgenet_disable_rx_napi(struct bcmgenet_priv *priv)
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



