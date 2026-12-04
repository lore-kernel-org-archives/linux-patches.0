Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389136;
	b=SWdAglh4kkkuPGmO+FgHQgwNXGHyCea8f4wvsSe/kA0/KhK8D8SMJO4Ejmmv7dZRf8xM
	 MUC4JDGDdx2XEfmp+wjTeLlS5i2ra/AZQlA/6WsiKlUMQWjNdhEKf0Erel777gkFohqQT
	 JTx3xnzyTv+dGcBHO/ug/2PtiGWqgcNFsY9zgobfbY2UbBS4BkFH0uh4SuQKqMqRuKfbb
	 Hz+JwDtTquwA0ue7bjO+ZVyr4M8GleQpKURWCpDd1ca27FoPAok8mvRK31Gx6gL/4Uy37
	 cFnhCIBewLusA/xb0m7+0WQUjmNHSc+3E94+VJtQd71SQcPQIyClaYBpJW+Z0xNo70g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/C633VMoM6uB4LNfR2X76EOiJTGA8cclbiuAtX4zIC8=;
	b=E8Dov5+kzt8TJnWjzeo0WwctiBCOC9Ag9OE28eZIFLQT2ZP4mjfMyxgIfrKrGnR9EiLD
	 2gCEKuQVo2Lzbrl7H8mOzBp+Ps3FFfeeRG7g+sjZib5POES4GLnl1hiGS5L5Gvw8odyKh
	 ZQt/f0OzvHC4WrS0O3ol7BBb83DX7zRFj4BW3nf5U1PrIl4EmWDVBK4eX5OvmjCucXcWt
	 ek8TyeQFuxxfNiicMDpU+ZrjrV1DIfki4AK4WkINKZRS9is3ZqQoFXANNMKxJAxyv2AFI
	 6GQ9c2g2id/Q7RsuyDy3o+z+fNGywbQG7KaBzLd1lPE2+tqVjOATL2TX2qubZaXzmYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fYMKMj4C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 873B1606A32C;
	Fri,  4 Dec 2026 12:58:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fYMKMj4C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 847931F00936;
	Fri,  4 Dec 2026 12:58:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389136;
	bh=/C633VMoM6uB4LNfR2X76EOiJTGA8cclbiuAtX4zIC8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fYMKMj4CDuHAkASrVWEgAqiJX6aUhyKr1YNziRaVIqtQHIF5KgoJxl9Cds9objz1Y
	 25EEYqToGwGBMReNc/UbjKHbLA6cwxgc+NMJECwABmoFBBYsxGq7Ft/U+pBmWLgifn
	 XjLsbxRCvvZR20zoCHY53AlzacTWhAIHigGMd9xo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0877/1059] net: systemport: restart DIM from the default profile on start
Date: Fri,  4 Dec 2026 19:06:48 +0900
Message-ID: <20261204100706.731161607@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index c9e6a3583f2aa..790050a93662e 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -1035,18 +1035,19 @@ static int bcm_sysport_poll(struct napi_struct *napi, int budget)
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
 		net_dim(&priv->dim.dim, dim_sample);
 	}
 
+	if (work_done < budget) {
+		napi_complete_done(napi, work_done);
+		/* re-enable RX interrupts */
+		intrl2_0_mask_clear(priv, INTRL2_0_RDMA_MBDONE);
+	}
+
 	return work_done;
 }
 
@@ -1475,8 +1476,11 @@ static void bcm_sysport_init_dim(struct bcm_sysport_priv *priv,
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



