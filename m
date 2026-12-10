Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916329;
	b=dBnKruYGP8ar5jtP9EwAnDTk5pGjGiMufbQUr2Xb14Lerc8tKX1bhxOPH9y7HSCDDHNL
	 9bDG3klCDPRFdgGgfS0D/4RBdER+/LHdRHAx82uVRpvInH1eRJe8KcACNS2zGQCUpHj18
	 whikZ0NtsiQ+al4OacsI9RGfodWbbGWoYSKyjIj6qj5w5goWLgQWyWA6jGY7BBRjKfy8j
	 WPpcv/wwvsB4MgUuioszmVhlF6frP2oY0KPYtSOfdAYENCCHn0B6LWpIvDDIuoqGS5BDM
	 nUg9RGuc5p4yVbI5hdIaHNzp+kZTmo0a30nmOVDIUFQVpcb+cf85QzgCwecNVMGt0Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BM/+ypFtk8kQLqtI99mCvXM7fbCD3WjSmolgi95AVdU=;
	b=kjbCxpEWNS+tNM/w2XY6dgNyYtlISJHIpn9kwQYTWVf+K9hJpMBTgUj/SxWMZl/9/56w
	 P0mvVINoBxcfzpcL83OpwoyZLlT3+yDBfVfaFkxPP2ePLRz0pFRAbaoJT6urXmlN5Tv+2
	 +DYTBmfj8sfLDmYamIE519dbhGj/egkoVzZSj0l26aZuiPRioNDl3ooG8OZRU9D5hFMP3
	 +ugfhIYSVT3pFngyRjMY4ChXPKpDNmYe5XUjAj8YlFHyHDtnK2wpxZRzMc43eRBtNSDwJ
	 hnRpK0DsQl8p2t+AH8SL/6cGAJ1YVKPx/OaPJFtMsb68dZ2hhnq+cTypSjW2WBkofMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xz74nDsR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFA6606A31A;
	Thu, 10 Dec 2026 15:25:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xz74nDsR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292991F0092B;
	Thu, 10 Dec 2026 15:25:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916328;
	bh=BM/+ypFtk8kQLqtI99mCvXM7fbCD3WjSmolgi95AVdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xz74nDsRxDtUqSeVaaX7qVsuEEcrR8OuVPLVaX+uQh9fx0DfFbePSbTU276TAFh/z
	 iSqbavYZwVDS1zA3pj/V7XqkZYqLU1W/kR/eKsI2mJa+iI3R+t0K+aX8lMubZuyAOO
	 rngTOg2gXM28+d6EtTBUY1ccZKy6v6mrUkOz87m0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 311/502] net/mlx5e: Release IPsec root table reference on RX setup failure
Date: Thu, 10 Dec 2026 14:37:39 +0100
Message-ID: <20261210134031.425723802@linuxfoundation.org>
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

From: Cosmin Ratiu <cratiu@nvidia.com>

[ Upstream commit e8303b58108519ff103241442c0a7602fa106af5 ]

Switchdev RX setup takes a root-chain table reference before creating
its flow tables. If creation fails, rx_get() returns without
incrementing the RX reference count, so rx_destroy() never releases the
chain reference.

Extract the cleanup logic in a counter-partner to the function acquiring
the root table ref, and call it on error to properly release everything.
Also call it from the normal destroy path to reduce code duplication.

mlx5_esw_ipsec_rx_status_pass_dest_get() ignored chain table acquisition
errors, returning success with an error pointer as the destination. The
new unwind could then release a reference that was never taken.
Propagate the error so cleanup only runs after a successful get.

Discovered by Sashiko. Not triggered as it's an unlikely error path.

Fixes: 1762f132d542 ("net/mlx5e: Support IPsec packet offload for RX in switchdev mode")
Signed-off-by: Cosmin Ratiu <cratiu@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261105211637.1083978-2-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Moved the switchdev root-table release from status-pass rule teardown into the existing cleanup helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 20 +++++++++----------
 .../mellanox/mlx5/core/esw/ipsec_fs.c         | 10 ++++++++--
 2 files changed, 17 insertions(+), 13 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 27865213f3475..fbb685fc0b9fd 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -136,16 +136,14 @@ static void ipsec_rx_status_drop_destroy(struct mlx5e_ipsec *ipsec,
 	mlx5_fc_destroy(ipsec->mdev, rx->status_drop_cnt);
 }
 
-static void ipsec_rx_status_pass_destroy(struct mlx5e_ipsec *ipsec,
-					 struct mlx5e_ipsec_rx *rx)
+static void ipsec_rx_status_pass_dest_put(struct mlx5e_ipsec *ipsec,
+					  struct mlx5e_ipsec_rx *rx, u32 family)
 {
-	mlx5_del_flow_rules(rx->status.rule);
-
-	if (rx != ipsec->rx_esw)
-		return;
-
+	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family);
 #ifdef CONFIG_MLX5_ESWITCH
-	mlx5_chains_put_table(esw_chains(ipsec->mdev->priv.eswitch), 0, 1, 0);
+	if (rx == ipsec->rx_esw)
+		mlx5_chains_put_table(esw_chains(ipsec->mdev->priv.eswitch),
+				      0, 1, 0);
 #endif
 }
 
@@ -263,7 +261,7 @@ static int ipsec_rx_status_pass_create(struct mlx5e_ipsec *ipsec,
 static void mlx5_ipsec_rx_status_destroy(struct mlx5e_ipsec *ipsec,
 					 struct mlx5e_ipsec_rx *rx)
 {
-	ipsec_rx_status_pass_destroy(ipsec, rx);
+	mlx5_del_flow_rules(rx->status.rule);
 	ipsec_rx_status_drop_destroy(ipsec, rx);
 }
 
@@ -362,7 +360,7 @@ static void rx_destroy(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
 	mlx5_ipsec_rx_status_destroy(ipsec, rx);
 	mlx5_destroy_flow_table(rx->ft.status);
 
-	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family);
+	ipsec_rx_status_pass_dest_put(ipsec, rx, family);
 }
 
 static void ipsec_rx_create_attr_set(struct mlx5e_ipsec *ipsec,
@@ -516,7 +514,7 @@ static int rx_create(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
 err_add:
 	mlx5_destroy_flow_table(rx->ft.status);
 err_fs_ft_status:
-	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family);
+	ipsec_rx_status_pass_dest_put(ipsec, rx, family);
 	return err;
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
index 7dfec1629bab7..b5da1b11f156a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
@@ -34,9 +34,15 @@ void mlx5_esw_ipsec_rx_create_attr_set(struct mlx5e_ipsec *ipsec,
 int mlx5_esw_ipsec_rx_status_pass_dest_get(struct mlx5e_ipsec *ipsec,
 					   struct mlx5_flow_destination *dest)
 {
-	dest->type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
-	dest->ft = mlx5_chains_get_table(esw_chains(ipsec->mdev->priv.eswitch), 0, 1, 0);
+	struct mlx5_flow_table *ft;
+
+	ft = mlx5_chains_get_table(esw_chains(ipsec->mdev->priv.eswitch),
+				   0, 1, 0);
+	if (IS_ERR(ft))
+		return PTR_ERR(ft);
 
+	dest->type = MLX5_FLOW_DESTINATION_TYPE_FLOW_TABLE;
+	dest->ft = ft;
 	return 0;
 }
 
-- 
2.53.0



