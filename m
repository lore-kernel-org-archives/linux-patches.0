Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869176;
	b=cF/Y801nF7vZ5N0jI2cGkEXajWnS44eLq+/mzVoVFFngciOP7SO+yIx6N/mLHqAATFl0
	 O67HiCy1e1W71xhclT/zYQEPXdBl2RzdfjdVvSsMwPrQWf/75Kz5N1oKYvmaaqhwY5NEk
	 ZBFawNYZyNKsSLBNXtx/XN81yJBOqfFiYu5XrQHXrSovZ+qwD1kSFHJNQkdU9izu9OdyZ
	 KGEtie9wOXj3NjfsTj4JBDQzbIGy1o3GUGOKlcMH4K8MuBRaiFiL/ZbzH86xUvqB/pZT9
	 yWePyAmZk95sKFzDBnbhRUkfZeJ1j3vgBtXtS1+OT6lKs019M5K2h9BLa+A001OpGWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869176;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BtWcCduxPHwelfNqBzB5OFzE/LfQsX+0e1LrFo7lseQ=;
	b=14IjaiyvkwwzFNUskM9i4J6Whs56ph/iCyX+S0ZALgSqTKi7tDSebuYuFfNBSvYQ631U
	 GdI9OPjAHxfvSEWVIUT3AzfU9ON74H/B/02FV3AJ2PCN2a3i6ANZYCRSc57BaBGxI1yhk
	 svnXVMT9te6czmyQiiHqYCTksXdj2Jt2rbCmMPWoAArajZVhgcPD/6Sl3RkpoW3MtGsG7
	 CSphVGMgWEEOJs3wfpEPoun2RNMB/H0c3NuZfzYvisVar4/48aGrVnHRpVeHnPaON5j1e
	 RKqAg3Bwxru6r0Q69kQ9SulaKbzUw7s3/t6Z92++KcsKQ4JeITCKn/wz4n/6GJe165Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ICjWZvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62294606A31A;
	Mon, 21 Dec 2026 16:06:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1ICjWZvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A74DC1F000D9;
	Mon, 21 Dec 2026 16:06:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869176;
	bh=BtWcCduxPHwelfNqBzB5OFzE/LfQsX+0e1LrFo7lseQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1ICjWZvxJm/464RTtjv8oWMDNiGvSONAE0//3xooBCo7OySQlxt0FMEymWSV6/OkT
	 AwFrRwTV3WJWA1T1QDqHyrCm3GCR/6+hUAS5UU2uhus9gjW6QfQtZrEB7jHQHiKzSs
	 iW1LVM+NZR3AqTp1EfFrJPqgyBJs82mrQpxV05b4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitri Daskalakis <daskald@meta.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 292/359] net/mlx5e: Hold netdev instance lock for XDP features on profile change
Date: Mon, 21 Dec 2026 16:53:12 +0100
Message-ID: <20261221155112.826712355@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index e447e6741f147..ae59f043b93f7 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -6048,7 +6048,7 @@ void mlx5e_destroy_q_counters(struct mlx5e_priv *priv)
 static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
 			  struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_flow_steering *fs;
 	int err;
@@ -6081,16 +6081,21 @@ static int mlx5e_nic_init(struct mlx5_core_dev *mdev,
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
index 962c70b9b5661..b1ee2634c0cba 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rep.c
@@ -847,7 +847,7 @@ static int mlx5e_rep_max_nch_limit(struct mlx5_core_dev *mdev)
 
 static void mlx5e_build_rep_params(struct net_device *netdev)
 {
-	const bool take_rtnl = netdev->reg_state == NETREG_REGISTERED;
+	const bool need_lock = netdev->reg_state == NETREG_REGISTERED;
 	struct mlx5e_priv *priv = netdev_priv(netdev);
 	struct mlx5e_rep_priv *rpriv = priv->ppriv;
 	struct mlx5_eswitch_rep *rep = rpriv->rep;
@@ -872,14 +872,19 @@ static void mlx5e_build_rep_params(struct net_device *netdev)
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



