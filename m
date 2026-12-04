Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383670;
	b=R8WFNWA7IOUhbP0Z3/Q9MnzuAYwX2zeUl2imBqjXGh9KM/IeccjnGOtzpsfmwW4qWrOQ
	 ngZSe3hh0+pl+im3CE1dA0+xwzeo8hhBShtHmpFMA1Q/tKopYVYsCGV13SJSsbMew0jMW
	 5IT2vvo0IL0ylErCW44aTLysGwnXJ3sku5FV27R+ErYU+falHo29GMRZd6+wgteFwq9GS
	 LmuIfU+ChN4HyulAuupatAKA5O5YnDGczlKKs+pqxrOHm+eO+ccdjb8Gj9h0mQcTPRVSD
	 ikRvZaB99rJ0EBSyHsIe4/CAWuEi8UxgNBVsPaPmylw1SUriaoGW8arC9nR+CbspWFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Slg/Z60yezKKNZVfk8y2Y8Q12Wlb1NdfeslhryALXFk=;
	b=fRQ4y6qlrMhW99AWfpr8qsAGyBIqLk6hgq5oHn+MM6+xvVDkoSlwIsQJDzbdyyZ6GoZW
	 gZ4uaYIbYVzZJ8DbRh0IeHhcFTfWnOo/wh+rBtKws2Vu/AQ4AK1kI277b3Ku7ddfvI9l9
	 pECWPGmSG8qrOqV/c/8gAnHkqmmkXie0ebd5oCvkA+yLgmIBmdtLNrPwLiXB518a2Jv/p
	 oiPevhqavP+eFcYCHMmQgBBBGLjwo+TC6Y0vp+oocuHc29S7H73PcPeIhlZjG+cdTtxZj
	 jfUtXHoc2ZSIyrTLPw/pFjUllaw1p06QRly8l05f8WmAOQxNjD4N3Jv10sKDBn37y5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z2wydQyw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF97606A322;
	Fri,  4 Dec 2026 11:27:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Z2wydQyw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6BF51F000C2;
	Fri,  4 Dec 2026 11:27:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383670;
	bh=Slg/Z60yezKKNZVfk8y2Y8Q12Wlb1NdfeslhryALXFk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Z2wydQywBRgSf1jmMI9UaM+wb22aIT/eywu4fg5GReuxjLk7DCNp4Wa/CB9QscrU2
	 rVPkcPdwW/kO4rdw7EbDmN9B1pntPVU11vaD60Yk1xsM6gpNheQaSuBorcCbAz9knT
	 cjJcMZthF1cHDXRZB450CmmViUmP7cAdEePlu2R8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 284/555] net: systemport: restart DIM from the default profile on start
Date: Fri,  4 Dec 2026 19:05:27 +0900
Message-ID: <20261204100619.941242652@linuxfoundation.org>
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
index 2cb3693080744..8dfe9bbe8207a 100644
--- a/drivers/net/ethernet/broadcom/bcmsysport.c
+++ b/drivers/net/ethernet/broadcom/bcmsysport.c
@@ -1046,18 +1046,19 @@ static int bcm_sysport_poll(struct napi_struct *napi, int budget)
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
 
@@ -1486,8 +1487,11 @@ static void bcm_sysport_init_dim(struct bcm_sysport_priv *priv,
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



