Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440541;
	b=UvaexWy1IgBZg/n4PdS3DaoO2GztP9fIJ2zv8O1oRpV+tTQbKwI13FJ0MyKqPfu+N3dg
	 g0uv2BN5Uu7KIgy0KEPYoHUlMcpguUgDQyqQMYrzRVmWIrvaQ6L0+CNay3MhnYYASovun
	 WVx4QSt0Px2IJqj0ucMJBDFz/N7G8+tNEFhGYqf00PmyGqtSNolF55ddokBsI3MuGrtnR
	 E2cGvFDyH5trkOEuZpQ9tKsl0efMD0ruXWtAayGB2rq5MZNGLZpDhEZ2ZUMf+j8KxoArW
	 gqo4ABu6Khad0dr8Rhxf8JBW9vX+28lIQeStv7pVH+ldW5jHw96qoUmoKIpR61hM+hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440541;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TLFobMtYoiEyUT3k8wSboVBMbTklCp8lDZncQtE+veQ=;
	b=Qp0h+m/qg4FM2RuQqM9W6NXHLBQJdAPr5GOXPMWW1g3pqjNl7wW0M0d4tMaoZmQqrp0G
	 hp54aKjBLjM4gJDUgr0zWF5EdtR1ntNGsE8Bqi/PGTmlzrPKFjkOm+jcQzGMO4PQpjf2s
	 qeDYGhgV/a0rLADFr73x48oRqPF08dUscNzDHPlUvlz8HA0JlCfd1rdeqkYBWl7yNTsRy
	 HD1zMidJeMNDHFeksU8RzcAg7WonJ64PNyuc7b9kFR2VkPgVWtQoz6uh2dSR7+kBI3XzT
	 o+1XJP2e9zbP0KwI6pU391opvmWYDWtmTkaffOBvmLHaP1qG4faeiPse/j34mYx/2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nHIWKvJD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 519AF606A33C;
	Wed, 16 Dec 2026 17:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nHIWKvJD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FFAF1F0156F;
	Wed, 16 Dec 2026 17:02:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440541;
	bh=TLFobMtYoiEyUT3k8wSboVBMbTklCp8lDZncQtE+veQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nHIWKvJDSdzSzrcpP5jOYk1ZXmlGWvR0QeKbF1setAHtXdEdlsXZdmGgmX2Zk/3fp
	 jY4QkcMV1ywtJElkLRvSc1T4kPQGx0odnp+kqwGGQHu9/m2w7MuvmTTGkewH6XcXJE
	 nMApwte2oH5znFNcY++XvpJMEJT/XL3iCPgJ4DzE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 106/747] net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
Date: Wed, 16 Dec 2026 15:42:56 +0100
Message-ID: <20261216145308.527233568@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit d06c5e6489ec962f48042ea6cae1f5546fca5d44 ]

ipsec->sadb and ipsec->ipsec_obj_id_map are created without
XA_FLAGS_LOCK_BH, so their lock type is a plain spinlock, but every
mutation uses the _bh accessors.

Node insertion drops+reacquires the lock with the lock variants
corresponding to the configured type. Using the wrong type therefore
leaves bottom halves disabled during the allocation.

Fix this mismatch by using the correct locking type.

Discovered by Sashiko. Reproduced on ConnectX-7 (fw 28.48.1000) with
failslab failing the GFP_NOWAIT node allocation of the SA insert:

  BUG: sleeping function called from invalid context
  preempt_count: 200, expected: 0
   __xas_nomem
   __xa_insert
   mlx5e_xfrm_add_state

No splat with the fix.

Fixes: 403b383a3ce3 ("net/mlx5e: Store all XFRM SAs in Xarray")
Fixes: 91bafc638ed4 ("net/mlx5e: Handle IPsec offload for RX datapath in switchdev mode")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126215614.792598-2-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c    | 2 +-
 drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
index 9a588332fdad4..7bf56a58a86c1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
@@ -999,7 +999,7 @@ void mlx5e_ipsec_init(struct mlx5e_priv *priv)
 	if (!ipsec)
 		return;
 
-	xa_init_flags(&ipsec->sadb, XA_FLAGS_ALLOC);
+	xa_init_flags(&ipsec->sadb, XA_FLAGS_ALLOC | XA_FLAGS_LOCK_BH);
 	ipsec->mdev = priv->mdev;
 	init_completion(&ipsec->comp);
 	ipsec->wq = alloc_workqueue("mlx5e_ipsec: %s", WQ_UNBOUND, 0,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index a6eb35870455a..edaa2d2c5d01e 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2345,7 +2345,8 @@ int mlx5e_accel_ipsec_fs_init(struct mlx5e_ipsec *ipsec,
 		mutex_init(&ipsec->tx_esw->ft.mutex);
 		mutex_init(&ipsec->rx_esw->ft.mutex);
 		ipsec->tx_esw->ns = ns_esw;
-		xa_init_flags(&ipsec->ipsec_obj_id_map, XA_FLAGS_ALLOC1);
+		xa_init_flags(&ipsec->ipsec_obj_id_map,
+			      XA_FLAGS_ALLOC1 | XA_FLAGS_LOCK_BH);
 	} else if (mlx5_ipsec_device_caps(mdev) & MLX5_IPSEC_CAP_ROCE) {
 		ipsec->roce = mlx5_ipsec_fs_roce_init(mdev, devcom);
 	} else {
-- 
2.53.0



