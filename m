Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386435;
	b=2oFZNGTiN4Nr1K1NlavTDOxlf1iyTB1I19VE29Cc5lU+X5OHuElZwsQat0Cb5d2ST8/B
	 vcOShwJVggR4AbumHYT5OWL5qxHgLUXcFd9IlI4ZnOcZJkKxh1JdxUnmsU2AUZAqX/N1H
	 mVolxUOgwN1JSCiG25omTg3GBfk0ghZfGOSSPUnwrY3B64BNbYCAbENZmFNZ+a4BWHyKN
	 UtN9JskuwP7dSE1hJCpQJOE2DgWmQGEK8oeOJaoQtHNYVOqDSMsKgryX7SwMQMrc2tHV6
	 vshslGWjsIkloMlnutf73dBYAfV0OKDifp++JaDiuhsp5nG2irqrEamU0AFYChlRQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386435;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kU++TBg6wbbnsU88CwAeNrmYd2z4uKSWvpliLyLgz/0=;
	b=pejYrSdwoAVBIT2NRYv6jagtin9XpBRVaul9usJT1XB5qlO2CfZ/+wVb/gM6pI63U5Z1
	 xqQp/EsiCuGgRThBDcQFgNukKO4QCs2O4sMFlzLebingLz0jnIgzuhhPIgtANBdHVWHRu
	 weTYI264Z5Q47Jv04fgvVd29c9eRfBJiuKTZmmd8t+7u/Gw3X4Q/4+er+hjpZ156weJ1B
	 A048Nva2G/efcKqsIx+nQinD8Sc9j6BPgTGBUKJhsJULUk9ngtr6Gjzio2hxRN+BX1aIQ
	 bJtVLJ+wyx76c3zDtD+P9Ef9Mi8FmB3XuohLek/UiB/L+Gi7KUjopAz1eNyAlevl1Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kHKeY1pW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17BD606A322;
	Fri,  4 Dec 2026 12:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kHKeY1pW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32B9D1F000CE;
	Fri,  4 Dec 2026 12:13:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386435;
	bh=kU++TBg6wbbnsU88CwAeNrmYd2z4uKSWvpliLyLgz/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kHKeY1pWd2rSrKj+yA5KJYg+MngGa6Ilpb5aEpLU7iA294eLABgK87ZkJ2sJ/elpr
	 tn/uJakJR5a/wTQjbpkEf4PBnVr6VmpqUL4L8eRcO42ZPbo04abzS2p1AIUjEKlPzg
	 JHQI7owiWenXy5uf/ZhmCQxupSN0VuxOW7w7gaIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0961/1167] net: systemport: restart DIM from the default profile on start
Date: Fri,  4 Dec 2026 19:06:28 +0900
Message-ID: <20261204100727.225376748@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 332e0745eb754..28e9088a772cd 100644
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



