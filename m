Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382056;
	b=o+fyJl0p9x9nixpajEHN6gIxByaYlGNeGgv2+YZEjUFDWIi6n72grFhh4929w0bGmw1H
	 Xuqj+zj4nJALGjpBHGvQyeV5470FQEPdIRJhNKwF5mrKq90gMeAZTnRtkrVsD1yyGNELN
	 Q5SbmQ0RXKSze1Z+RIJ+Cg6d06UTplGwelwC60UDdk5kItf61FwKtU6qnbzCvZDLULlua
	 g7M37eKrwjgEkoJXuKcB0IuqIKovRA3PVk7LgB2pEiDBT9S8Wu+hthuKvUZQogZrNHO6D
	 qsJ6RujW3tcx2/YtGaRCPAzT7G6EwuQ4QBkyBCun+8Z3ve9S6KJCRQ2yyvK+vFPEu8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382056;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zSfsKekSt29FreNUg8hvl+VyGAFU/pVsjvV8wU5Hjzw=;
	b=JV4uC6msMgo6UsNmXT7k70rIDTQbjrs1R9BLcm2wEo85XkFYYrfiBBWEkoOSyAfy8/WU
	 8KdvrWYt/gjj5O+DSKubKUmEHhDRedZn+C1j8W7XZ7wGnmyZqb7UXlkDk6hrFsqTsnT4n
	 2xYGXVI2fZehRlvp19mVTVVxNsw1qlmCsTOCffTY4bI7NQBgSiVD1hzweZR+Xvl/gRPOO
	 wx0PZIf4IzTzqb3oum1YHyDd6xdTlotd9rTcuTqUF6Z3Op0erueHfrqyOVirVxcf1k2x/
	 /kr2x3ZVgSqth6RTelZcsU6S2GYW9MPBVB87Zrs7VDB0u5LEHzSgH6vSQ0ayEjr4rqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OcH8aw5g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710A4606A32C;
	Fri,  4 Dec 2026 11:00:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OcH8aw5g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE1971F00897;
	Fri,  4 Dec 2026 11:00:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382056;
	bh=zSfsKekSt29FreNUg8hvl+VyGAFU/pVsjvV8wU5Hjzw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OcH8aw5gC4wa+SnXoOl82/xg9XxScW2O9vZ42wWjwTNcm5oTZeEBXFuyG6Xc4zGoL
	 hD+WW8zT/RfSAXwsnAJHjnNtXMENo27MLkElggSxhB9JTOLigNSM0dMG5lHVH9r1Fv
	 y32zSaEhKqgV2nVUPoalzL73lrv46ftj9MLTna7U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nicolai Buchwitz <nb@tipi-net.de>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 290/703] net: systemport: restart DIM from the default profile on start
Date: Fri,  4 Dec 2026 19:03:09 +0900
Message-ID: <20261204100635.497416091@linuxfoundation.org>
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
index ff2512b2fe7b7..0119d360d4148 100644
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



