Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436834;
	b=TYsFdj5gHRs9TEBvJkMTuwtu82hCbktRbMQY2LtMJ+vBLXxraszo/IqZ0+/5gYCgL54m
	 5sEhzkPqNnz2QzRm+v8QwHQej406kOJJqiRNn47jMxLULPzoc0XaqE/05Xr/0+xnlI6um
	 5blDhwaWzD7arjjjlunp4pMM87bDJnAQmmn92GTkWGD/xwrNDz2h59Ap7WqlyK6h3DCSk
	 yV6TAG022vD9W9eMjoBxKH+MZTTjwCmJwMePuvoIgxVF2XA5aL4InS8Jp5wON7RKVFGOw
	 atvBZWLStw4AVgPZ8sOHj6ac2nbZBurkUj+pTqUSmB6SNHJivb+yXOAuosZQgcdSKLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hDdX45tkKbVR33w5IRZxMOKKeXdOstvcv75zFbP06H8=;
	b=IeS0VBZWE68/wx4+9b+mVQtzYcLHcAxD1SqBvptZO0wKH5uNXypV1RBrLdDekdozMaIt
	 ykC8JHRZnlofrws2k2ZzkdBkAYBzMu7JWvkQChzS5FkRDEqQL/AnfAR4jCLCox8ys+Z1f
	 ishU4nNjra2MLv/73+K6pKTGAEqg/VmNOKgGesDNSNCL10VaPuFcYYa0AtbTdzxSE2JV4
	 ZX4BcArmNKWA4oywPN2iIsESy/Sgc/+tKfkW2Iryc1si4i6ANpCnK8e9m/olJdRTm/Urv
	 uEtbu9yZF8i3mOoTrcl6IRCfK6HJfcRJ4H2qypMeN+dwoK0fMiUZdoHjGItmjr6VbIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NRexO1VG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0D2606A320;
	Wed, 16 Dec 2026 16:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NRexO1VG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 512941F01562;
	Wed, 16 Dec 2026 16:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436833;
	bh=hDdX45tkKbVR33w5IRZxMOKKeXdOstvcv75zFbP06H8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NRexO1VG3Fju52CKH0BtXhUBb6Tu0v5jYTXWuP42JokbQAUqCjR9L0K/Pl8b8P1yD
	 1Ezop9KOf6+XbsRUP1yEJx09DdJZaR5Cs7XQAB/C3PPXYlImoeHiXIZQe/CC6UTuIv
	 GmaHZ1KC/3IJjBdmQ7muqZ6AvVQysspn6bd+m7EI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 075/986] net/mlx5e: Fix IPsec SA modify/stats update race
Date: Wed, 16 Dec 2026 15:38:54 +0100
Message-ID: <20261216145331.452202584@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit c850df54aa7ea9c0c45c5de1bcea358b93e715a4 ]

mlx5e_accel_ipsec_fs_modify() rule update races with
mlx5e_xfrm_update_stats(): The former removes and recreates steering
counters while the latter reads them.

Fix that by:
- moving the eswitch RX mapped id into struct mlx5e_ipsec_rule so
  everything related to rule creation is in the same struct.
- swap the pointer to it under x->lock to avoid the race.

Discovered by Sashiko. Not reproduced. Tested on ConnectX-7 (fw
28.48.1000) under KASAN and lockdep: 10k neighbour updates, each one
rebuilding the rules, with concurrent SA dumps and traffic. No splat,
no packet loss.

Fixes: b2f7b01d36a9 ("net/mlx5e: Simulate missing IPsec TX limits hardware functionality")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126215614.792598-4-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h  | 2 +-
 .../net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c   | 7 +++++--
 drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c    | 8 ++++----
 3 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
index f4b2d7b950c00..9bbcd9e4c3197 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
@@ -215,6 +215,7 @@ struct mlx5e_ipsec_rule {
 	struct mlx5e_ipsec_drop replay;
 	struct mlx5e_ipsec_drop auth;
 	struct mlx5e_ipsec_drop trailer;
+	u32 rx_mapped_id;
 };
 
 struct mlx5e_ipsec_miss {
@@ -286,7 +287,6 @@ struct mlx5e_ipsec_sa_entry {
 	struct mlx5e_ipsec_work *work;
 	struct mlx5e_ipsec_dwork *dwork;
 	struct mlx5e_ipsec_limits limits;
-	u32 rx_mapped_id;
 	u8 ctx[MLX5_ST_SZ_BYTES(ipsec_aso)];
 };
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 1fb4052f0cdd9..67bb0895d0a05 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2845,8 +2845,11 @@ void mlx5e_accel_ipsec_fs_modify(struct mlx5e_ipsec_sa_entry *sa_entry)
 	if (err)
 		return;
 
-	mlx5e_accel_ipsec_fs_del_rule(sa_entry);
-	memcpy(sa_entry, &sa_entry_shadow, sizeof(*sa_entry));
+	spin_lock_bh(&sa_entry->x->lock);
+	swap(sa_entry->ipsec_rule, sa_entry_shadow.ipsec_rule);
+	spin_unlock_bh(&sa_entry->x->lock);
+
+	mlx5e_accel_ipsec_fs_del_rule(&sa_entry_shadow);
 }
 
 int mlx5e_ipsec_fs_tunnel_allowed(struct mlx5e_ipsec_sa_entry *sa_entry)
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
index f8c97954b6eaf..2615bbc89a16d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
@@ -85,7 +85,7 @@ int mlx5_esw_ipsec_rx_setup_modify_header(struct mlx5e_ipsec_sa_entry *sa_entry,
 		goto err_header_alloc;
 	}
 
-	sa_entry->rx_mapped_id = mapped_id;
+	sa_entry->ipsec_rule.rx_mapped_id = mapped_id;
 	flow_act->modify_hdr = modify_hdr;
 	flow_act->action |= MLX5_FLOW_CONTEXT_ACTION_MOD_HDR;
 
@@ -104,7 +104,7 @@ void mlx5_esw_ipsec_rx_rule_add_match_obj(struct mlx5e_ipsec_sa_entry *sa_entry,
 		 ESW_IPSEC_RX_MAPPED_ID_MATCH_MASK);
 	MLX5_SET(fte_match_param, spec->match_value,
 		 misc_parameters_2.metadata_reg_c_1,
-		 sa_entry->rx_mapped_id << ESW_ZONE_ID_BITS);
+		 sa_entry->ipsec_rule.rx_mapped_id << ESW_ZONE_ID_BITS);
 
 	spec->match_criteria_enable |= MLX5_MATCH_MISC_PARAMETERS_2;
 }
@@ -113,9 +113,9 @@ void mlx5_esw_ipsec_rx_id_mapping_remove(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
 	struct mlx5e_ipsec *ipsec = sa_entry->ipsec;
 
-	if (sa_entry->rx_mapped_id)
+	if (sa_entry->ipsec_rule.rx_mapped_id)
 		xa_erase_bh(&ipsec->ipsec_obj_id_map,
-			    sa_entry->rx_mapped_id);
+			    sa_entry->ipsec_rule.rx_mapped_id);
 }
 
 int mlx5_esw_ipsec_rx_ipsec_obj_id_search(struct mlx5e_priv *priv, u32 id,
-- 
2.53.0



