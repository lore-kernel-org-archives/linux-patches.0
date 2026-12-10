Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914828;
	b=ZNKjNan+akHeNtCfM2BKthzu0UMCLubXDn3yUO9xHcZDMFHmPyqDKcFpNnDpYGfp6zFB
	 QTyPm4RAE97XfdTFzNgz80nkH0/+exhcoa06AdUGTLLwkU9M8/gjYHFX3izzBxnAVh9kh
	 tEj2yleAmLh/1uwTrsU3M6lYVTtwHuO7uTIOmBcNbKfyF63RHzVmvVOLW9p+jTneMA2zo
	 mPy0cf/284GY+qSHh8sbdcLKD2qHIkk1Yd+n2b6rqLio4RXiGtiVB9fnL1WTWbWOuhILj
	 O7a3oV2PxO+uLFL4BUAiYWZ5Yo8MBu/lZCn2dpdXE3dgeEP2ONYBucIHVU3ORR9n8Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A3nEzOBgeownu9A5pxiXAj343NQwLBVpdlo+tBmxyFE=;
	b=zKmI0RCMVToE7csNufz96vKS8YxR8pNE+0pOGfbXDKWxPwrWVUtB8vWiSEB7UMrrw8e3
	 kJMwEouNrPH8StMvAc/MLIdn0gaTeqC9MFW0W9D5L3aaiISQxa61Q3IlhyXh77uwfCeRs
	 iGTm7ko+JTX1qU1Gy3EhNCYcedkjHu5/Ethc0tzps1PjbGZFwOaINaikK1VH805RJKi4l
	 zVx7qVLRPw+uBhBYNa1ychZ+omkgFb+893PqCPCFvKBWnApg7unUCRZZic3S5NlS8lmGi
	 r2IaqrRgsEGlyDci22z6F3zHrYMHCZkYg/gXSpi/BkLRoA24jII+hpp7MzsdsbXHlLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QsONzyqA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B80606A33A;
	Thu, 10 Dec 2026 15:00:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QsONzyqA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E75F21F00A14;
	Thu, 10 Dec 2026 15:00:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914828;
	bh=A3nEzOBgeownu9A5pxiXAj343NQwLBVpdlo+tBmxyFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QsONzyqAIvotUFasTHhjpr/WY8z6uwyeD63Jlvy5/Y7qKvQWRYEtaG1I7SZ7U5CtX
	 ulAjlfraWiN9NbgYHoe+yVf4kGIVpVLgzwN+QVw6YSQtPgWZQvuOpsfHz2PkwRqrUP
	 SO/DkKNuPgncoThc5Pq0H2isVEGP1AwHVrI3uDgI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 389/592] net/mlx5e: Release IPsec root table reference on RX setup failure
Date: Thu, 10 Dec 2026 14:37:40 +0100
Message-ID: <20261210134042.184375112@linuxfoundation.org>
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
[ sashal: Repurposed the existing pass-rule teardown helper to release the root-table reference, moving rule deletion into its sole caller. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../mellanox/mlx5/core/en_accel/ipsec_fs.c    | 19 +++++++++----------
 .../mellanox/mlx5/core/esw/ipsec_fs.c         | 10 ++++++++--
 2 files changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 573895aa9b240..1c4c390ed5111 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -152,16 +152,15 @@ static void ipsec_rx_status_drop_destroy(struct mlx5e_ipsec *ipsec,
 	mlx5_destroy_flow_group(rx->status_drops.drop_all_group);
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
+	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family, ipsec->mdev);
 
 #ifdef CONFIG_MLX5_ESWITCH
-	mlx5_chains_put_table(esw_chains(ipsec->mdev->priv.eswitch), 0, 1, 0);
+	if (rx == ipsec->rx_esw)
+		mlx5_chains_put_table(esw_chains(ipsec->mdev->priv.eswitch),
+				      0, 1, 0);
 #endif
 }
 
@@ -438,7 +437,7 @@ static int ipsec_rx_status_pass_create(struct mlx5e_ipsec *ipsec,
 static void mlx5_ipsec_rx_status_destroy(struct mlx5e_ipsec *ipsec,
 					 struct mlx5e_ipsec_rx *rx)
 {
-	ipsec_rx_status_pass_destroy(ipsec, rx);
+	mlx5_del_flow_rules(rx->status.rule);
 	ipsec_rx_status_drop_destroy(ipsec, rx);
 }
 
@@ -614,7 +613,7 @@ static void rx_destroy(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
 	mlx5_ipsec_rx_status_destroy(ipsec, rx);
 	mlx5_destroy_flow_table(rx->ft.status);
 
-	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family, mdev);
+	ipsec_rx_status_pass_dest_put(ipsec, rx, family);
 }
 
 static void ipsec_rx_create_attr_set(struct mlx5e_ipsec *ipsec,
@@ -768,7 +767,7 @@ static int rx_create(struct mlx5_core_dev *mdev, struct mlx5e_ipsec *ipsec,
 err_add:
 	mlx5_destroy_flow_table(rx->ft.status);
 err_fs_ft_status:
-	mlx5_ipsec_fs_roce_rx_destroy(ipsec->roce, family, mdev);
+	ipsec_rx_status_pass_dest_put(ipsec, rx, family);
 	return err;
 }
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/esw/ipsec_fs.c
index b4fec9d6bff41..520ea894cb994 100644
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



