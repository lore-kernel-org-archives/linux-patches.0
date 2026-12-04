Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380406;
	b=etjly3H3Y7mI6DKAjiCKwJFET+3cEeLerkSmmJPI9AWxS+/n62+30Lvr3B9cpAakzni/
	 zCqh8Uqo6yuMW6EruhitqAg8Bp8jqaRVUQEm01GvKsl+XtW0rWrl2aWsZV2u5qjAoDlxY
	 HFTNK8g46g9pIliVnomvhkQW68CPef9A3kLRMSIUAAEo3BpiYaxjyrWX3uav5WfRMDr1Q
	 CtxbA7rAJCDHTyFPD7vPS2yNZpNVDYkmSB7h5BjIUMm/Ua+m6iOcbFVkXJ84j4TTAPJjL
	 xdsAEPXq/Dpc/HpU5AIFRSkE7w071iDaiMzQ3u4CGy7kHqgqRUVooU8s8hCSUslXTNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R5Hw6TkdHKV0uDQlIRwnwBSErQ2EhCAmFeUc824SuqM=;
	b=yqqL9mBC2m76bxccJmL3V0Aj5zhLzgikc8xdqZB579wxBc4moRd0TI83T2LHgup5Pxu0
	 TEkG26Ri+jZztmNtHMo4mT+LV6zAR4sfee9iHPgDoyqHlWgakMrLNcYLTtpu5Ex+SkONE
	 c0BeiGsCsCoRztI/AOED7TyF2563LhC1KfoQgw0jF2GGBojE4bKID61QHzmhJ0rCwsQgL
	 EON537qfbprP/IK9yShDoour7HDT3N8oZBiR4JoF2qEFKxv9Nu8m7Uo4/geeWHppXqUPF
	 eU8qnFe+Wr5v2XXRILobWPBALJkrh2eOLL/0AK90npYyZfCtaOnHH0QZjzeRIm05dvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eXFNGwgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B563606A32C;
	Fri,  4 Dec 2026 10:33:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eXFNGwgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE39C1F000CE;
	Fri,  4 Dec 2026 10:33:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380406;
	bh=R5Hw6TkdHKV0uDQlIRwnwBSErQ2EhCAmFeUc824SuqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eXFNGwgxuKcqsGVxco+4DJPG1NuPRdrZfSyy+29PBeX11t3oHpgL/oM8FWAAD7U6z
	 KDxVY4aiMG1cKaFsq0wrWNlekBTW2EcNVAvW8ZiVx5klx9stVsybSwXBxBAzmTPoqW
	 sXbysZcofZNS7O8vxdyeWN7M+EtULg+7YNCI6MOQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 258/742] net: systemport: restart DIM from the default profile on start
Date: Fri,  4 Dec 2026 19:02:02 +0900
Message-ID: <20261204100641.915088414@linuxfoundation.org>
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

[ Upstream commit 8e428e263fa4fd3a752db8d9e1e584307f446aae ]

A close or suspend can cancel the pending profile work and leave DIM in
DIM_APPLY_NEW_PROFILE, where net_dim() does nothing. Adaptive coalescing
then stays stuck after the next open or resume. The poll also calls
net_dim() after napi_complete_done(), so it can queue new work after
napi_disable() has returned.

Run net_dim() before completing NAPI. Reset the DIM state on start and
begin from the default profile, which is what
bcm_sysport_init_rx_coalesce() programs.

Fixes: b6e0e875421e ("net: systemport: Implement adaptive interrupt coalescing")
Signed-off-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bcmsysport.c | 16 ++++++++++------
 1 file changed, 10 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bcmsysport.c b/drivers/net/ethernet/broadcom/bcmsysport.c
index 78909f5168231..4593fb0058549 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -1012,18 +1012,19 @@ static int bcm_sysport_poll(struct napi_struct *napi, int budget)
 	else
 		rdma_writel(priv, priv->rx_c_index << 16, RDMA_CONS_INDEX);
 
-	if (work_done < budget) {
-		napi_complete_done(napi, work_done);
-		/* re-enable RX interrupts */
-		intrl2_0_mask_clear(priv, INTRL2_0_RDMA_MBDONE);
-	}
-
+	/* net_dim() can queue work, so run it while NAPI is still owned */
 	if (priv->dim.use_dim) {
 		dim_update_sample(priv->dim.event_ctr, priv->dim.packets,
 				  priv->dim.bytes, &dim_sample);
 		net_dim(&priv->dim.dim, &dim_sample);
 	}
 
+	if (work_done < budget) {
+		napi_complete_done(napi, work_done);
+		/* re-enable RX interrupts */
+		intrl2_0_mask_clear(priv, INTRL2_0_RDMA_MBDONE);
+	}
+
 	return work_done;
 }
 
@@ -1452,8 +1453,11 @@ static void bcm_sysport_init_dim(struct bcm_sysport_priv *priv,
 {
 	struct bcm_sysport_net_dim *dim = &priv->dim;
 
+	memset(&dim->dim, 0, sizeof(dim->dim));
 	INIT_WORK(&dim->dim.work, cb);
 	dim->dim.mode = DIM_CQ_PERIOD_MODE_START_FROM_EQE;
+	/* Match the profile bcm_sysport_init_rx_coalesce() programs */
+	dim->dim.profile_ix = NET_DIM_DEF_PROFILE_EQE;
 	dim->event_ctr = 0;
 	dim->packets = 0;
 	dim->bytes = 0;
-- 
2.53.0



