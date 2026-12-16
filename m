Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433799;
	b=EYxQwE+cmpmrRdVlK7GN64fv1owW9n/miKRnf6WAdCUuhpCN82ulg40v5ozyKIxJHTQf
	 WWXaKzWsGX3huP0r2JwnGvmEgDtnwbfByLScozZ8XKSF7nHFl8rKt1JD1FDvgQ80f6CyN
	 7v6PmzU3q09rjbZ2ZATnHpwlYRTK2JejezAimT0kDHHuL+sIaD3EwGdsbz1YP7eMNNmuV
	 cRALgwnGTzwOEnrDXPtKIHxYbI6kjnimXBajUpZVbU8d/qZHISYNgWKX7gtJKotZf2Hdj
	 eEy++ERSGXVfxRX3LcyxbbVKcfUK3If1j3rWaCks2p9tuETfhSNXmYr9cK6qs4h1MCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VZ6AWLjza3DPuk2zjmDPaIQMGVep3Lxt0tGYzNhKdcs=;
	b=bh0TUxgX8nMcAAqgUsUjTw23fjHH8jSbwS2rYWogLdBWj3BoTjwfEuv6sCpk71CoPj24
	 LGI9hm93Jqy2WmsQWD+ptLZE2wNot6ahRXhdk17hvLgmP9fyUWPF6mYPud6EuuYCA86Ed
	 g6aCF1g1H4Gc8d4P0T0/UiMLeY6sp1Ae1iGhCL4uya0I2lP9Pq9RwM0GSRjUDCXtC9stD
	 7Lx5UYxzQ/SPdayY4eiX6WNJz4vIoBGhnfe4yPhsnZ5XNfV+PoPqQL7zJfZ9ZdKIEWWE7
	 4Co5QQWidJ3BKohT3iNT6Xgz5puFitdSb/u4G+OMjifpD/IXosw4g1WH8nZTrcWS80Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="lgxJMN/c";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84511606A31D;
	Wed, 16 Dec 2026 15:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lgxJMN/c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BE71F00936;
	Wed, 16 Dec 2026 15:09:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433799;
	bh=VZ6AWLjza3DPuk2zjmDPaIQMGVep3Lxt0tGYzNhKdcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgxJMN/cOA+x+oPSriGli/prrJx0xfdrBxo3vBPrwPdyBuFcVcCqr03roWoBXzZvJ
	 hsY+oI+bLmDEf4z9rDXDehwXmj1PuYAsjOLY4BUP9Sz0Trc1CWmZahXzZy+SDztO7K
	 ABI8nVavxrliqjSA8tjPkkGquQJ7RaoFBdvTuzO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gal Pressman <gal@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0326/1124] net/mlx5e: Fix XSK pool corruption when switching channels
Date: Wed, 16 Dec 2026 15:41:07 +0100
Message-ID: <20261216145350.610539600@linuxfoundation.org>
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

From: Gal Pressman <gal@nvidia.com>

[ Upstream commit ff1ee9cc8993b1e5cf6459108dba1576fee221d0 ]

When the device supports tis_tir_td_order, mlx5e_safe_switch_params()
closes the old channels only after the new ones are activated.  With an
AF_XDP socket bound, the old and the new channel hold an XSK RQ on the
same pool.

The old RQ returns its buffers to the pool while the new RQ is already
allocating from it. Since the pool is lockless and expects a single user
at a time, it gets out of sync.

Close the old XSK queues before activating the new channels, the rest of
the old channels can still be closed later.

The crash was hit by our regression tests, with a random sequence of
binding xdpsock to every queue and later changing the ring size.

This resolves the following call trace:
  BUG: kernel NULL pointer dereference, address: 0000000000000068
  RIP: 0010:mlx5e_free_rx_mpwqe+0x113/0x250 [mlx5_core]
  Call Trace:
   mlx5e_dealloc_rx_mpwqe+0x38/0xb0 [mlx5_core]
   mlx5e_free_rx_descs+0x126/0x170 [mlx5_core]
   mlx5e_close_rq+0x81/0xb0 [mlx5_core]
   mlx5e_close_channels+0x4b/0xa0 [mlx5_core]
   mlx5e_safe_switch_params+0x34d/0x3e0 [mlx5_core]
   mlx5e_xdp_set+0x287/0x3a0 [mlx5_core]
   dev_xdp_install+0x269/0x400

Fixes: 3b88a535a8e1 ("net/mlx5e: Defer channels closure to reduce interface down time")
Signed-off-by: Gal Pressman <gal@nvidia.com>
Reviewed-by: Nimrod Oren <noren@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261115072934.353341-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/mellanox/mlx5/core/en_main.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 25cc80e2a4573..e447e6741f147 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3421,6 +3421,23 @@ static int mlx5e_switch_priv_params(struct mlx5e_priv *priv,
 	return 0;
 }
 
+/* The old and the new channel of the same index are bound to the same
+ * XSK pool, which is lockless and expects a single user at a time.
+ * Close the old XSK queues before the new ones are activated, even
+ * when the closure of the rest of the old channels is deferred.
+ */
+static void mlx5e_close_channels_xsk(struct mlx5e_channels *chs)
+{
+	int i;
+
+	for (i = 0; i < chs->num; i++) {
+		struct mlx5e_channel *c = chs->c[i];
+
+		if (test_bit(MLX5E_CHANNEL_STATE_XSK, c->state))
+			mlx5e_close_xsk(c);
+	}
+}
+
 static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 				      struct mlx5e_channels *old_chs,
 				      struct mlx5e_channels *new_chs,
@@ -3452,6 +3469,8 @@ static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 	mlx5e_set_xdp_feature(priv);
 	if (!MLX5_CAP_GEN(priv->mdev, tis_tir_td_order))
 		mlx5e_close_channels(old_chs);
+	else
+		mlx5e_close_channels_xsk(old_chs);
 	priv->profile->update_rx(priv);
 
 	mlx5e_selq_apply(&priv->selq);
-- 
2.53.0



