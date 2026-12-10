Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910921;
	b=VwGuCV2ucw2SHfhdwHakqyE5ZUly9EW3+xSg+UAMS4oUGZeKXkiB7t89YjzFzhjBV3kp
	 fXMCP3z6rsVfeJPJqQFXoLUmzHxrMLb5hT1TAR1ju7W/8ZDxEaHPJ6An9g2ZSN9GzUJwa
	 4gUA6QUx+QqOqAe0TEjQyG/zdYbfxuaDgNKvXYhXtQselkrPlFJexL75Py1KRWKHQan9t
	 4cL974CjORUmCYQwstuWH+6C0HBnJgAsscxk/HbP4qwam6HT9rAtyDOrVkE6a+2rZVpA1
	 8AUwBoLd9h20Mr6n/Nx+YOwIO5DCqQG+zCvTcSLjc8LprfynVfmmSx8pfb0MY1itamQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910921;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hyMmr2o5rO1rgWIKCPrpHyYOkUc9XBocaFgbK/CqliM=;
	b=iN3h5673ZRdwGt6j21L/N7NW6Ji8OujZXc8KiZA+dpjY3dONi4zXO99SQOhVyCE45umH
	 AnyaYzYbG7Vb7i2OQPxOfLx0Hc8H24alqziBf9rgBzbqj60M7K5VTQ/IyCe5M9meMQPrm
	 Zfvs3PAxDN1LR10OpgrR/By+mTlK6ypx9f81OfftQXRbbfZNUvB2G8j9ntgKjK5Rb/uO5
	 vGcbclX21yVC0ryp+jIvmZrHoW57gqpMyM7/0QTge5FIazh+jfkxo3K5m+A55tS0DZQGl
	 T47rI6QBJ2/XPfEftP9OPaIekbtfJy2lUuc8AhprWp1Vl7kel0bAAw6IUZc7+KH+Fyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ed8QpLHJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32408606A31A;
	Thu, 10 Dec 2026 13:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ed8QpLHJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7C71F0092B;
	Thu, 10 Dec 2026 13:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910921;
	bh=hyMmr2o5rO1rgWIKCPrpHyYOkUc9XBocaFgbK/CqliM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ed8QpLHJVBrTQikLe5bxQAqygvE1gtSt1Nd/VRzXFNBnjZCdDVB7uCqQ4n3WHwc4c
	 tQVw01PvqbRKKSi1sYgl6rLFwQY3W2eo22seWglfImZ4OTgWWtUptXdJGS6PZCQBxC
	 ueccVcdH3cLcnnzC+75u+kVmTc03z3spoIDqfO00=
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
Subject: [PATCH 7.3 245/509] net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
Date: Thu, 10 Dec 2026 14:36:32 +0100
Message-ID: <20261210134029.863062249@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 023d87f17e90b..4b16f35666953 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -1693,6 +1693,11 @@ esw_chains_create(struct mlx5_eswitch *esw, struct mlx5_flow_table *miss_fdb)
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
@@ -1707,8 +1712,6 @@ esw_chains_create(struct mlx5_eswitch *esw, struct mlx5_flow_table *miss_fdb)
 			goto level_1_err;
 	}
 
-	mlx5_chains_set_end_ft(chains, nf_ft);
-
 	return 0;
 
 level_1_err:
-- 
2.53.0



