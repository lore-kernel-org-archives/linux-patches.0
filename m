Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380399;
	b=WhHYULMOrNmxIbhQdYMC7zlSeqiio8GhVvxlZR0xQXp5jRrnN4Zm4d7eVvxoNeURjwEx
	 rCvTyCcLMda7+ymqm1ZPvJaUN/tsIAW7gVaEoM/evN2H+2bzJz3vF1HoQkZnTCWRiKgx2
	 AgoASN0IQvpZDJ6tBAipCWuRHS9yqgLFQrgUhFAShhoANtBU5SYIU5b6K1/I1ahf2WdX7
	 hbfY+L56WDLgd2mEH38xCZRkznFs3K156HFl9f1bE21avNNF5tlX2YcR6uSnjQKRNQKud
	 THNjL6c6jXYpC/Zfbnd8FWk3WxjBztkh2oskmPM/M1PRpaXZ4IZgmKflWtE/n4c4euA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380399;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xx+kPKTDC5FK4fp63kDbwbvlQFPy3v6RPMqEz5UrC90=;
	b=DTEGmOTnqKI7qcQ6qT+PZQRTkbzw9LVu/CN5Raedt/LETH4y1Ehwc2NNwogoAOy0oNUV
	 jlc2CIbU2EpS2RBti1d4fINsLmlcl55cMTWOGY/yy6LTpNgEOyRTl55ClxTv4mRWo1PM5
	 e9+5U6DC6GpRdf3FcX7JK1ChQ9sFXVEGrDL506QBUZoxdxsThvaAj14yJrBj0pv0S7lcp
	 sHGs/bMzxqhsgBEna0HT37PUfKyEOwIEv1CZJFLnlb+rL/hz4RNjUKqgO7vLrCJ6Dhsrk
	 ykz1hXwOPkwnqHMCSr8ekQuO2pp/YX1nffuIu54ylCnFN3dZQknpNZGpocVHgsusBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="O/dxOzz4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE0B1606A32C;
	Fri,  4 Dec 2026 10:33:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O/dxOzz4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8A0C1F000C2;
	Fri,  4 Dec 2026 10:33:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380399;
	bh=Xx+kPKTDC5FK4fp63kDbwbvlQFPy3v6RPMqEz5UrC90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O/dxOzz41AgxfIPgB0jfAEmdRQbc6ZDY1w9Z59woSxTfCLvMUeEJOYGDXkwiBrIir
	 Z1baeFwGljUw9xdF/A2H6DWezMr3iuseyltdenpBWF2XzzH1sy9UxBZTf8sBWbRe/W
	 UZjCKyKNRiSZQ1TbGF6DW3e81o+BKR1/zNF6ZVdE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 255/742] net: bcmgenet: keep DIM from getting stuck after close or suspend
Date: Fri,  4 Dec 2026 19:01:59 +0900
Message-ID: <20261204100641.833006990@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
index f258997f20a9f..2ca5c0be178d3 100644
--- a/drivers/net/ethernet/broadcom/genet/bcmgenet.c
+++ b/drivers/net/ethernet/broadcom/genet/bcmgenet.c
@@ -2507,15 +2507,16 @@ static int bcmgenet_rx_poll(struct napi_struct *napi, int budget)
 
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
 
@@ -2707,8 +2708,11 @@ static void bcmgenet_init_dim(struct bcmgenet_rx_ring *ring,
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
@@ -3019,7 +3023,8 @@ static void bcmgenet_disable_rx_napi(struct bcmgenet_priv *priv)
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



