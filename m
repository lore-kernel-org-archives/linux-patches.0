Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915990;
	b=MYcbtve/YxWIwGRHvbXmk5TNa6PBJ6nal86DjpGk2MqMvj+bPjEXVbp619igEj6ctMRA
	 EQWAZkaC6AFIXwStGaJy1l0sP6M43RzDMjXg0VLLmWzJl6f8l4PcEfWO4ltAA8bvXZ8sI
	 NuB+1Oziu/1S7vkR2zMhZGeedIRxfKofcHzmXSUMAetxJwWdWxVAPBe10QGy08cpTU5lk
	 au35RkinLKpeL6DoLE2VwLksAx6beeOe8zc6TytdFFJubU6VBZ1Uxv/VWaXNY27HUR3Ma
	 xxvc+C/kqpQdtqmd5egjwPreW6e7A3sCJJsTQOS6f2NSAIpqgXXgqnZQKoGC56UlWGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VNLGjFMt7VwWg2oQJj1BxHWWEVmSz57Pzdv0BrYKhuI=;
	b=ahd7rhDkXzWfsgG/DgndveKvdIEHLch6dIg9n044+OJVUpf84lCU4EeClXlamNK/lm60
	 39imSzxZnGFxuJjTFuqK21yk2L4tYi0oisIEo4iwYo0xpc591h87P5U0/vkNlHI6T73YE
	 FmbsNRmqUAnRtpyffQmgyi/l8vNLRU5/En3LkSF25WsMdKXJntsK0gUnVfQWE/zysae8U
	 8OWNIB2EgtevtU7wpAIzgliB73x7QNhK1ddik6lRo1i0ytLxqUD0w94DxOZFWak/6SiVv
	 K/jUU15Lj+6x2FWkuXRUvCk5XHvTb4d+bIu/xuN3lxxK8J4YvZC4Sy2mMcicgSC9exQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hSSdjQi+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D01E606A31A;
	Thu, 10 Dec 2026 15:19:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hSSdjQi+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 567811F0092B;
	Thu, 10 Dec 2026 15:19:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915989;
	bh=VNLGjFMt7VwWg2oQJj1BxHWWEVmSz57Pzdv0BrYKhuI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hSSdjQi+/pa8UXFL+4/UxvqSx8c11Te5XYD1iw4H12RzBAV8aoEq2oZ62RmOt6Jzn
	 602m/gWAleEnZ5waXkxJ/6VOT3vaVkJnHUHU39uaSI4k5UjAo54HIDPtOBsXUZxpQV
	 4rqfVvbit0vWsx8pNlyZMP4JMcif/34lhNYKQ8hM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shay Drory <shayd@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 222/502] net/mlx5e: TC, use the owner eswitch for encap neigh updates
Date: Thu, 10 Dec 2026 14:36:10 +0100
Message-ID: <20261210134029.101130511@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Shay Drory <shayd@nvidia.com>

[ Upstream commit 3de4ad91efcdc0a406331adeedd316b7f0a83ace ]

Encap entries are kept in the encap table of the eswitch of the flows
that use them, while the neigh hash entry is attached to the out_dev
uplink. The neigh update and neigh-used paths took the eswitch from
netdev_priv(e->out_dev), assuming out_dev is always the uplink of the
owner eswitch.

Since MPESW peer flows were added, an encap entry of one eswitch can
route through the uplink of another eswitch. A neigh update on that
uplink then:
- takes the wrong encap_tbl_lock,
- adds the slow path rule to the other eswitch's FDB chains, where it
  shares a match with the origin flow's rule, while the flow later
  removes it from its own eswitch chains. This unbalances the fs_chains
  refcount ("Couldn't find table", leaked flow tables on unload) and
  with HWS, which emulates same-match NO_APPEND rules with a single
  pending rule, fails the origin's slow path update with -EEXIST,
- allocates the packet reformat on the other device, which the owner
  eswitch FDB rejects on HWS.

Record the owner eswitch uplink priv in the encap entry and use it for
flow updates and entry release, keeping out_dev for neigh handling.

Fixes: 8ce81fc01b52 ("net/mlx5e: TC, Add peer flow in mpesw mode")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261125210629.239095-1-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c    | 2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c       | 3 ++-
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c | 7 ++++---
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.h          | 1 +
 4 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c
index 2e9bee4e5209b..76620f6fd2209 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/neigh.c
@@ -159,7 +159,7 @@ static void mlx5e_rep_neigh_update(struct work_struct *work)
 	 * the next one.
 	 */
 	while ((e = mlx5e_get_next_init_encap(nhe, e)) != NULL)
-		mlx5e_rep_update_flows(netdev_priv(e->out_dev), e, neigh_connected, ha);
+		mlx5e_rep_update_flows(e->priv, e, neigh_connected, ha);
 
 out:
 	rtnl_unlock();
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
index b12fe3c5a2585..9633dc79af8b4 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/rep/tc.c
@@ -117,7 +117,8 @@ void mlx5e_rep_update_flows(struct mlx5e_priv *priv,
 		/* Update the encap source mac, in case that we delete
 		 * the flows when encap source mac changed.
 		 */
-		route_dev = __dev_get_by_index(dev_net(priv->netdev), e->route_dev_ifindex);
+		route_dev = __dev_get_by_index(dev_net(e->out_dev),
+					       e->route_dev_ifindex);
 		if (route_dev)
 			ether_addr_copy(eth->h_source, route_dev->dev_addr);
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c
index 0263837f410db..2c78eaff98d32 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c
@@ -178,7 +178,7 @@ void mlx5e_tc_encap_flows_add(struct mlx5e_priv *priv,
 		return;
 	}
 	e->flags |= MLX5_ENCAP_ENTRY_VALID;
-	mlx5e_rep_queue_neigh_stats_work(priv);
+	mlx5e_rep_queue_neigh_stats_work(netdev_priv(e->out_dev));
 
 	list_for_each_entry(flow, flow_list, tmp_list) {
 		if (!mlx5e_is_offloaded_flow(flow) || !flow_flag_test(flow, SLOW))
@@ -349,7 +349,7 @@ mlx5e_get_next_matching_encap(struct mlx5e_neigh_hash_entry *nhe,
 
 	/* release starting encap */
 	if (e)
-		mlx5e_encap_put(netdev_priv(e->out_dev), e);
+		mlx5e_encap_put(e->priv, e);
 	if (!next)
 		return next;
 
@@ -412,7 +412,7 @@ void mlx5e_tc_update_neigh_used_value(struct mlx5e_neigh_hash_entry *nhe)
 	 * next one.
 	 */
 	while ((e = mlx5e_get_next_valid_encap(nhe, e)) != NULL) {
-		struct mlx5e_priv *priv = netdev_priv(e->out_dev);
+		struct mlx5e_priv *priv = e->priv;
 		struct encap_flow_item *efi, *tmp;
 		struct mlx5_eswitch *esw;
 		LIST_HEAD(flow_list);
@@ -877,6 +877,7 @@ int mlx5e_attach_encap(struct mlx5e_priv *priv,
 	init_completion(&e->res_ready);
 	entry_created = true;
 	INIT_LIST_HEAD(&e->route_list);
+	e->priv = netdev_priv(mlx5_eswitch_uplink_get_proto_dev(esw, REP_ETH));
 
 	tun_info = mlx5e_dup_tun_info(tun_info);
 	if (!tun_info) {
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.h b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.h
index bcd7b4e814d06..4be0b9fe94cd7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.h
@@ -211,6 +211,7 @@ struct mlx5e_encap_entry {
 	struct mlx5e_mpls_info mpls_info;
 	unsigned char h_dest[ETH_ALEN];	/* destination eth addr	*/
 
+	struct mlx5e_priv *priv;
 	struct net_device *out_dev;
 	int route_dev_ifindex;
 	struct mlx5e_tc_tunnel *tunnel;
-- 
2.53.0



