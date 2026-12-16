Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440563;
	b=uttBQjhwXxIgA3Ji0tF7LiB2m/jI2bKUm86InYx6wazbRWTLf+hqYapCilgnsOJVts7k
	 c6aSinjnrx6275KviHLL+TWGYlkMuJrgJaYOSnyjMSKmTz7Jkk9vmRDf1XR3LeLhJyl0r
	 aLPg3UEKYNkhQcI5Mqa2s2HfXCWbJ47f3AHWGZNk84PpWciiSmUgNP8ZiKhOhAB+2+Igx
	 K863IrBteRMcEo+ubvB2JIO4qdjQBrOmraUBf7xmRVv7JtQZ23iMIZgrL84l2y79E931u
	 ZQFj0Agxxe34jqpj27egO9UxLZquDj8b4xw6/PcH3v3SqJs5rc6kE2P+ttSKogLQLwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ttYOqxv5KVtnNy1JBMqLTeZcZPVLquLI1xDHoxbTR/E=;
	b=vUwcvuZmK5ZG4OW04+z/Mn48+MQDGY5VQKOipFlMNXbFZ3vXltotNgYBYjEchVLtcD9I
	 ae7a2aNCvTqOPjX+Fjl5qBRVmXF058cjJMV2JEue5zJt5JtdTQn1lH5Jj4TKCQQ81kN1+
	 +6sQFrpyXiyhF6ZMK1L2WiK7bMl34MzMMdeaEpmNgW3A4sVxmBsRj9Oc4qSjPO431pxPm
	 4+c/HzuvzgOtAsB2seooaD9iT4EExgLOdNf5HBGIfumD9xkweM7fsqtXN4oXu7tGRjH/G
	 N477WPCFuTM8QKW5MC9KFmN5iggqQkEdrBe4JiMwuu5AHXxtQFQ/8gmGw1zTosUvMmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T4ZhEcRI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616C2606A320;
	Wed, 16 Dec 2026 17:02:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T4ZhEcRI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45AC1F01562;
	Wed, 16 Dec 2026 17:02:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440563;
	bh=ttYOqxv5KVtnNy1JBMqLTeZcZPVLquLI1xDHoxbTR/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T4ZhEcRIp+lq0HvsMDk3AmMpkw42oK4sF5Wp3TO9USOVecWdYNVcnhM7u8DG5D9zP
	 BJxxJnk2xmSM5O7WN4y3B3hbNfTcUJPpngEqMBeXmWGXa2UXxGMEJpZhKhkJ2STm3G
	 tD3dp9OdCqBUQ2bvbYRaMzQsU9g537af7Jxf0Tes=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 114/747] net/mlx5e: Serialize IPsec netevent MAC snapshots
Date: Wed, 16 Dec 2026 15:43:04 +0100
Message-ID: <20261216145308.739565997@linuxfoundation.org>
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

[ Upstream commit 1a36bca2c8268a81edfe1b0b3b3d0b2fc480984e ]

mlx5e_ipsec_netevent_event() runs in atomic context on the global
netevent chain and snapshots the neighbour MAC into the per-SA work
data, which mlx5e_ipsec_handle_netdev_event() then reads from a
workqueue. The two are unsynchronized and can tear the address.

Protect the shared address with a dedicated spinlock in struct
mlx5e_ipsec_netevent_data. x->lock can't be taken here, it may
deadlock with the ASO event path.

Discovered by Sashiko. Not reproduced, the window is a few
instructions wide. Tested on ConnectX-7 (fw 28.48.1000) under KASAN
and lockdep with 10k neighbour updates during traffic, no splat.

Fixes: 4c24272b4e2b ("net/mlx5e: Listen to ARP events to update IPsec L2 headers in tunnel mode")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126215614.792598-10-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.c   | 14 ++++++++++++--
 .../ethernet/mellanox/mlx5/core/en_accel/ipsec.h   |  2 ++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
index 7bf56a58a86c1..3761c4e352f3c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
@@ -671,15 +671,20 @@ static void mlx5e_ipsec_handle_netdev_event(struct work_struct *_work)
 	struct mlx5e_ipsec_sa_entry *sa_entry = work->sa_entry;
 	struct mlx5e_ipsec_netevent_data *data = work->data;
 	struct mlx5_accel_esp_xfrm_attrs *attrs;
+	u8 addr[ETH_ALEN] __aligned(2);
 
 	attrs = &sa_entry->attrs;
 
+	spin_lock_bh(&data->lock);
+	ether_addr_copy(addr, data->addr);
+	spin_unlock_bh(&data->lock);
+
 	switch (attrs->dir) {
 	case XFRM_DEV_OFFLOAD_IN:
-		ether_addr_copy(attrs->smac, data->addr);
+		ether_addr_copy(attrs->smac, addr);
 		break;
 	case XFRM_DEV_OFFLOAD_OUT:
-		ether_addr_copy(attrs->dmac, data->addr);
+		ether_addr_copy(attrs->dmac, addr);
 		break;
 	default:
 		WARN_ON_ONCE(true);
@@ -690,6 +695,7 @@ static void mlx5e_ipsec_handle_netdev_event(struct work_struct *_work)
 
 static int mlx5_ipsec_create_work(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
+	struct mlx5e_ipsec_netevent_data *ndata;
 	struct xfrm_state *x = sa_entry->x;
 	struct mlx5e_ipsec_work *work;
 	void *data = NULL;
@@ -725,6 +731,8 @@ static int mlx5_ipsec_create_work(struct mlx5e_ipsec_sa_entry *sa_entry)
 		if (!data)
 			goto free_work;
 
+		ndata = data;
+		spin_lock_init(&ndata->lock);
 		INIT_WORK(&work->work, mlx5e_ipsec_handle_netdev_event);
 		break;
 	default:
@@ -978,7 +986,9 @@ static int mlx5e_ipsec_netevent_event(struct notifier_block *nb,
 
 		data = sa_entry->work->data;
 
+		spin_lock_bh(&data->lock);
 		neigh_ha_snapshot(data->addr, n, sa_entry->dev);
+		spin_unlock_bh(&data->lock);
 		queue_work(ipsec->wq, &sa_entry->work->work);
 	}
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
index 99dace3bbb701..b22aef58e76d8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
@@ -155,6 +155,8 @@ struct mlx5e_ipsec_work {
 };
 
 struct mlx5e_ipsec_netevent_data {
+	/* Protects addr shared by the notifier and workqueue. */
+	spinlock_t lock;
 	u8 addr[ETH_ALEN];
 };
 
-- 
2.53.0



