Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917275;
	b=k8yPqWuv9YA9qENuhYpL4qgMM3lNPPt90DnuGHM4nhTKVgOibj1ZPl/HdEnJOzUaFKXp
	 JcvfXkMQYf1BLB/NT4Ec/xsdKXoUG1YGptegF7oek1KhgNMAxZ/Y2XsET+UiMv1ruEEjh
	 LlL4rWpO1VbDAW6ZHrbVrZDBeCs4CpIvoK+2ddpudD0RXYdFhoUHQe6PEG+fZ7By7vjlA
	 bQqB7zlJFtvU2U9IlXyCJqy+2PGZw+hIC1ZZDB2H5PTMLdHANYcRfAmVjWz3a/b35Gm8/
	 vSXnnOP6f1v3bUT+1dQIQi45+37Pn9A3Qb1iCnbDLvj+Lb5wAfL1Q0PQGrcXu7lFkOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kmRtxOwOSqU1gkLiKiNV78YhwDU5hUFgtI/8YNfRxzg=;
	b=f2HP1JtjxPIrzBG1esubeoCEdSYArvHR+czAt0B3a1TTgVN0zREtBh4pKZTwcZVfBrBe
	 jyXLq5P3m6Dx6i6GKC3ZLfUbTblS5UmGuucZh9/j2m/LOkIb+/V8fFOPEM3YHXWdveUN/
	 nTjHVb9gUAvtdL85gjbTP5mDvc5FVjUjR9sOKoACzEMwhUiVNqBjGyNU8j2W30icfUL+R
	 LULkWSSlgvT6YAXvD+87+7JW4ZFGLvrm6OisIpWK9c9M+9ZWCvBK4nTEt/zChMsL1YflM
	 7+oa1BLrvlviTZxfx7PjrWxBIKwYHEU0T5qZ721y3j/W1PFAP9CsKGWrfrQhi7cWung==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ERsrmht/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3C29606A31D;
	Thu, 10 Dec 2026 15:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ERsrmht/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B481F00936;
	Thu, 10 Dec 2026 15:41:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917275;
	bh=kmRtxOwOSqU1gkLiKiNV78YhwDU5hUFgtI/8YNfRxzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ERsrmht/EF3m4w1sRCSCw6NptAO342unN5glSj40Cm5tvgjkjzpbYFp8GPwcSipwD
	 /GbFFp58xaJwTNpzvCPwQpf84d5zYkjQFWFQ5OHcJKC8NRe7AzbaonkTJuvDoW3mlZ
	 nTMB64dscDgndjpmlRbQ2xZkQpby6esFhAJ1MjFo=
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
Subject: [PATCH 6.1 145/443] net/mlx5: E-Switch, Fix offloaded nf flowtable rules never being hit
Date: Thu, 10 Dec 2026 14:35:48 +0100
Message-ID: <20261210134023.909367053@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index 004f869661f35..c7dfe2f1917de 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/eswitch_offloads.c
@@ -1572,6 +1572,11 @@ esw_chains_create(struct mlx5_eswitch *esw, struct mlx5_flow_table *miss_fdb)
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
@@ -1586,8 +1591,6 @@ esw_chains_create(struct mlx5_eswitch *esw, struct mlx5_flow_table *miss_fdb)
 			goto level_1_err;
 	}
 
-	mlx5_chains_set_end_ft(chains, nf_ft);
-
 	return 0;
 
 level_1_err:
-- 
2.53.0



