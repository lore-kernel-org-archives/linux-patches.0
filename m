Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869985;
	b=NJozSp+/RH1L45DwUJKh/MejMugp6N2rtfSX1na+Ua7Q24eXSk+RyAPPLawOZDP22Mnk
	 5aXMN9NVLF2k0uPbYZgsT+tg9wggoJzE3KezvefxNp2rttwQwsEqw7uqDk3YOfHGCOTdg
	 EPSmHYVvb1Sz+wX6LWUiStnrg+LJkJwqdDZ77mnV5OHuZmVVTMTgWRjd3ticw065CGzjk
	 uEUFzwkg3UdBd12EbK26O7ahsoXpDP4nsJClvYuAFFudMnwWkz/jerylUDXIYSRbe+jKF
	 YFcsOZYGRv+ODfAQtbtsV6XFfeiOo5U3qkfmvaHy51PMK7NNhD5xeUdMHLCMW7ZvhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IRP6H1l2pa9nreVdoai6cBSqZpZx907b1DAT2XPe3v8=;
	b=v9RohmqVVBz5ec4+VIRKZ5aN6h1+syl6XJeA0arbr8qbOfNqeePYV0djRjcjta5gQ1qL
	 eIkr6lKN5lGfupBYX9ib0yLpoIKIT+rUO/iUMPAZOOTvYyzmvVKnDOqkNJYKg73J+7jBw
	 ExqPQ2XWml4xS0mkZCrHUB7HvIuevMzdrb7oTQwefckszww5W/VQrtQ+Ghatok3px4Mhg
	 teJCFZ0v4LA3QZXkacJpWE6PFisXxKws65dVbiPvdDIXqXD4jf/vTh96Y2Vxbyc6CXbf7
	 Y/BUswICva6ZNBC2Ya9JkBID/L6akUlNXkadLtgBL+cACveul+VekkgnT+2+e2nnOGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GIKgvAmA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42978606A31A;
	Mon, 21 Dec 2026 16:19:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GIKgvAmA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E9CF1F000D9;
	Mon, 21 Dec 2026 16:19:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869985;
	bh=IRP6H1l2pa9nreVdoai6cBSqZpZx907b1DAT2XPe3v8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GIKgvAmA9w9HvBrJlV6KK3XmO6mM1+vyM6v9LaKozzuyolqYpKCTKOzZvtVaOgHCt
	 EvHb0HYsd8F01VVvc3mKQDIuIlP7TunVXOib1QGlILKHzSuDvFJOvmI7LjIL0VdWRH
	 UjhUe7sZoAQSVBin+WWc4Q8u1AQDsTmoQkQrhcXY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitri Daskalakis <daskald@meta.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 254/336] net/mlx5e: Hold netdev instance lock for XDP features on profile change
Date: Mon, 21 Dec 2026 16:53:15 +0100
Message-ID: <20261221155109.276692871@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Dimitri Daskalakis <daskald@meta.com>

[ Upstream commit eb71efcafb3c9422025a4c79fcb55afabd859e15 ]

Switching the eswitch between legacy and switchdev re-inits the
registered uplink netdev, and mlx5e_nic_init() and
mlx5e_build_rep_params() update its XDP features holding only RTNL.
xdp_set_features_flag_locked() requires the instance lock, so lockdep
warns whenever the features change across the switch.

Take the instance lock inside RTNL, as mlx5e_attach_netdev() does right
after profile init.

This was verified on a host with a ConnectX-7 and lockdep enabled.
With an XDP program attached, legacy -> switchdev -> legacy:
  before: WARNING: ./include/net/netdev_lock.h:17 at xdp_set_features_flag_locked+0x65/0x70
  after:  no warnings

Fixes: 8f7b00307bf1 ("net/mlx5e: Convert mlx5 netdevs to instance locking")
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Link: https://patch.msgid.link/20261210210429.3191091-1-dimitri.daskalakis1@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 13 +++++++++----
 drivers/net/ethernet/mellanox/mlx5/core/en_rep.c  | 13 +++++++++----
 2 files changed, 18 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index ca65f9e8dc52b..fa30ae47210dc 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -5891,7 +5891,7 @@ void mlx5e_destroy_q_counters(struct mlx5e_priv *priv)
 static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 			  struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_flow_steering *fs;
 	int err;
@@ -5924,17 +5924,22 @@ static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 	mlx5e_health_create_reporters(priv);
 
 	/* If netdev is already registered (e.g. move from uplink to nic profile),
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 
 	mlx5e_psp_register(priv);
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
 
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	return 0;
 }
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
index 6099a109b02e8..5a9951c9eb8ba 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
@@ -845,7 +845,7 @@ static int mlx5e_rep_max_nch_limit(struct mlx5_core_dev *mdev)
 
 static void mlx5e_build_rep_params(struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_rep_priv *rpriv = priv->ppriv;
 	struct mlx5_eswitch_rep *rep = rpriv->rep;
@@ -870,14 +870,19 @@ static void mlx5e_build_rep_params(struct net_device *netdev)
 		params->log_rq_mtu_frames = MLX5E_REP_PARAMS_DEF_LOG_RQ_SIZE;
 
 	/* If netdev is already registered (e.g. move from nic profile to uplink,
-	 * RTNL lock must be held before triggering netdev notifiers.
+	 * RTNL and the netdev instance lock must be held before triggering
+	 * netdev notifiers.
 	 */
-	if (take_rtnl)
+	if (need_lock) {
 		rtnl_lock();
+		netdev_lock(netdev);
+	}
 	/* update XDP supported features */
 	mlx5e_set_xdp_feature(priv);
-	if (take_rtnl)
+	if (need_lock) {
+		netdev_unlock(netdev);
 		rtnl_unlock();
+	}
 
 	/* CQ moderation params */
 	params->rx_dim_enabled = MLX5_CAP_GEN(mdev, cq_moderation);
-- 
2.53.0



