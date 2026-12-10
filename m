Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914331;
	b=wVqQuYsPE36c+UR963MYWcK3syS+znZmzJCBGldSGAbHbTX2Cg5FChIhfWI+LxjJ+WtC
	 8wqHYYAtU1qe3nBa3VJSY/peTsu0OuqEcZjT8PVfORmnkfP3AUtT6qS9uJAT0351SwwVJ
	 /uSpUxm0KROErVIjq16AUVVwMa0jcXmFV8j33YezL0WRwsp3kn76pJ+bV85K4Tt/Punji
	 3Vt21kpfb2/hoEOqsFGOYOrVXf42zoJtWp377Nvdae4dh9AvE7vBIL0u3xpIctw5VQEik
	 HfL+/Qbke7FTaTrli/WkkGwKdbgLsrweFFNLzAsBfXMS/SZK9ndVLPmTQfJ+ujapWKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914331;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KzHPbJwlyAHmGC2mj449bedsRs514LTwBUBY+aMSca4=;
	b=LEksPWBVrVsnSrQY8DKQlAdAEZ3Su07aq+jkAJYbMTpXYMo7O/XwP6QFpzoCZg5tPWVL
	 cjpumkfzJun90OA172qTPGeWwAvzW/1+a7JgqluKs68RuuCmlkSNhDwo/58yFrbg6ISHu
	 I0fV3wATqSdHA3iwf7wgie+IDnqsMJqbi9gb2nogNcEuJibK0H3Pgn+NiLT7qMMUQT70s
	 /UcTIb0gcOCEgXDcTBsE0q50BWuTu5LIpk7h90sun+T4/S9obbGHFDOCQVVpWpa/0B+PV
	 ru6GFhbeLF1s8U95of2hT1cHVuO0TIgktOg//jpZPGTJIidUuwtU1i3iwFU+pIdypZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wRtCPt2V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C239D606A32F;
	Thu, 10 Dec 2026 14:52:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wRtCPt2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C2CC1F0092B;
	Thu, 10 Dec 2026 14:52:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914331;
	bh=KzHPbJwlyAHmGC2mj449bedsRs514LTwBUBY+aMSca4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wRtCPt2VciQGva95HSWHYMQClR7eyCYlYRKr6kyaOchgTpoNa48nBcjVVRDuGMQ7s
	 kW6CtsBcEqFdq2b8u4BAcn6LMx9sctfeUwn+2A077uacybtKjs8GIRwJELfeChuQbM
	 +vmjjaqHey/u/KSDI8tT9rEveKOBpmqmcbf/yj3w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Muhammad Zuhayr al-Tayyar <mzuhayr@earthlink.iq>,
	Tariq Toukan <tariqt@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 231/592] net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
Date: Thu, 10 Dec 2026 14:35:02 +0100
Message-ID: <20261210134038.334863725@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Tariq Toukan <tariqt@nvidia.com>

[ Upstream commit a00e4afd118e30ecc1bae127e1eadafd8391c427 ]

In switchdev mode, nf flowtable entries offloaded to the FDB are
installed but never hit, and the traffic keeps going through the slow
path.

esw_chains_create() opens the nf flowtable chain, then the root table
(chain 0, prio 1), and only then sets the nf flowtable table as the end
table of the chains. mlx5_chains_create_prio() takes the miss
destination of a new prio from the end table when the prio is created,
which for the root is still the default table, i.e. the slow path. So
the root misses to the slow path, and the nf flowtable chain is never
reached.

Another chain 0 prio, e.g. of a tc rule, hides the issue: the root's
miss is rewired to it, and its own miss goes to the nf flowtable chain.
This stays so after that prio is destroyed, until the eswitch is set up
again. Setups that always have such a prio, like OVS, don't hit it.

Set the end table before opening the root, as it was before the
offending commit.

Tested on ConnectX-6 Dx in switchdev mode, with two VFs routed through
their representors and an nftables flowtable with offload on them.
Without this patch, the connections are HW_OFFLOAD but 99% of their
packets go through the representors until a chain 0 prio 2 tc rule is
added; with it, they are forwarded by the eswitch from the start, in
both SMFS and DMFS.

Fixes: ae430332557a ("net/mlx5: Refactor multi chains and prios support")
Reported-by: Muhammad Zuhayr al-Tayyar <mzuhayr@earthlink.iq>
Closes: https://lore.kernel.org/netdev/AM0PR02MB4307F6D53A2B0AD628D91C81C6682@AM0PR02MB4307.eurprd02.prod.outlook.com/
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261125115815.87909-1-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
index 39b8b272f4b1c..c50573f5cd233 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -1591,6 +1591,11 @@ esw_chains_create(struct mlx5_eswitch *esw, struct mlx5_flow_table *miss_fdb)
 		goto nf_ft_err;
 	}
 
+	/* Set the end table before opening the root, so that the root's
+	 * miss rule goes to the nf flowtable chain, not to the slow path.
+	 */
+	mlx5_chains_set_end_ft(chains, nf_ft);
+
 	/* Always open the root for fast path */
 	ft = mlx5_chains_get_table(chains, 0, 1, 0);
 	if (IS_ERR(ft)) {
@@ -1605,8 +1610,6 @@ esw_chains_create(struct mlx5_eswitch *esw, struct mlx5_flow_table *miss_fdb)
 			goto level_1_err;
 	}
 
-	mlx5_chains_set_end_ft(chains, nf_ft);
-
 	return 0;
 
 level_1_err:
-- 
2.53.0



