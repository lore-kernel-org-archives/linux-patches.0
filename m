Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433008;
	b=WZJAcGsIywMUNEjRy5e36uwzaPVwzJfHRRUESf8HaYgAdJwqnFBznQHhTSEwUhDzGGtA
	 7ZRuH1NzLUmpU2hCxTsKj2f/Z4hHu7g+IaJmUzGSQy9kMi5KHSW2f0dfo23IJmDh7kdPU
	 G9OUQC2BeUoMFevUQGTwnxE2GIk9+18byYzRAgcwtU5klgYfzmIGOWLbHsIZA3AArIjKL
	 EF1ruVrNQo5Dnhizy2MJ6l0ZRUFXe4BodRFkFjijegOvuyY8vy/e/Hkzki9Mmg3lepJzK
	 ubSVZzhMMsC/KZ8Lva58l8z2DJb+M7H2ezS8UreKB7QOGO+qEjrV+1O/fBO9GJ/rgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433008;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2IZGe74xECQB2k+8g8P4wetLP9V6+eK3rh56jQ32oqM=;
	b=tWnLkojPNqKEZNOIHOAVcu6u82N8mewxLAEeeBBndesZ2SNEymcsGLmyWvDsu5vqSn8e
	 s80HcA8twjxdtBq+kQLRbGwmBW7XXYNY6N0+bEUtmn5zlZqxoxfMcxuo0QWjfzFz1xRsS
	 R0fN/c6u5pZ3nNDaP/bERxRRzYvXgXYhSR7N89kiMp5Oaz6aLrQsPybkUPPzS2o5lbmqw
	 hl88HNtZla3uPGCSW4y7ntHfLcVL/gBLQY45clcVCVlxGTndXf9DTR9yfqWGp5UuIDCCn
	 xzFAod0wdGrgnvo+kJUY2fFpUTgwCAmSBtB1zp0jhBbGllszWcNvzM8eVDFpEbgLgjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WX33bpMs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CAB606A321;
	Wed, 16 Dec 2026 14:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WX33bpMs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 76C1C1F00936;
	Wed, 16 Dec 2026 14:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433008;
	bh=2IZGe74xECQB2k+8g8P4wetLP9V6+eK3rh56jQ32oqM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WX33bpMs5AJZHyiHSwLIZe2amUNOIM+o6LM5MEH9t2mw7/7FpOtKQejf5+fZU67YI
	 rtp/mxc+NTIF5LSlYZcPLMgB9thnnhFiuGzSj/2nyd8COF2Yjse0nyG2E38mSBMEcF
	 upAUmacKuwywhhmK8DnGYW/w32T0150Kn+Z8dUjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0052/1124] net/mlx5e: Initialize IPsec XArrays with XA_FLAGS_LOCK_BH
Date: Wed, 16 Dec 2026 15:36:33 +0100
Message-ID: <20261216145343.980026226@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index c1ff8f7a056e0..5e43f514e3a2b 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
@@ -1014,7 +1014,7 @@ void mlx5e_ipsec_init(struct mlx5e_priv *priv)
 	if (!ipsec)
 		return;
 
-	xa_init_flags(&ipsec->sadb, XA_FLAGS_ALLOC);
+	xa_init_flags(&ipsec->sadb, XA_FLAGS_ALLOC | XA_FLAGS_LOCK_BH);
 	ipsec->mdev = priv->mdev;
 	init_completion(&ipsec->comp);
 	ipsec->wq = alloc_workqueue("mlx5e_ipsec: %s", WQ_UNBOUND, 0,
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
index 5c69e89b13a72..502d89a18f9ec 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec_fs.c
@@ -2804,7 +2804,8 @@ int mlx5e_accel_ipsec_fs_init(struct mlx5e_ipsec *ipsec,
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



