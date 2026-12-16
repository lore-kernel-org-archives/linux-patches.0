Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433022;
	b=OVptmwMG2JKIHunKQWWKIz7nuxWIpS+dXlfiDtOY/wVpqGm2qXKTcIL9Q6cCsapwwxSB
	 G1gt091IBTPN6vQ043pOoPLnpyRTQJknWjBD+vRqBHgA2BgRMZJUrUcHhm0CA1pvLxncn
	 6cQdIX6sOM+Ca/qWiL9LzaI9GJvoEmXXSHVz3BUqyERmqDyK0BNbU8i9WsJvCCvgjNtHb
	 I9kxHutaGN9irThDT9o9950N8YmqAL+dgPZq+klMBaV4GP1mYIKKzM4h4DTVtipmf/aTm
	 sP/aqVqNl7aOf7mps+8z0oexGr7KjWkCdnJ75xtkV+d7KLQB+XqJWjNbkcq5+Q1RWvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433022;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iZGwGH6lmsXJU84QIipuhVzeBvT0w02H0syuKPbqwpA=;
	b=4ut6QPyGF7ZOdIuTbMx9A6RS1Y8vCjWZdIwQxefQRcFiCIffOYf3AotCwF/PXUyfn7Nl
	 z1U6j+m7wEMFScobeulfg8/zrfuXPIx66zzEyELeE7rH/GP8e4+D6IkOtCAdSkD39pt4p
	 B6cqoZz0ukAI3pPZfRX4nd5iCKgDZWmlcL0jFbME38VQRZ6LJQmgd0GQY9dkoe/mbjwn4
	 V5k/E0i96Pxct6miGzD1ewlq+F/fA+VhafrEBl7m0iKsXoKT1itixjoPKMYvJMOMISp3Y
	 xXCm1UU6UuoPVcO6NBYX0l4jNLLXVUe/qK1qXoNJS4rbD0roKTXg586vDm9QBVQ3h9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0/ixt0h5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD74F606A33E;
	Wed, 16 Dec 2026 14:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0/ixt0h5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 033021F01562;
	Wed, 16 Dec 2026 14:57:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433022;
	bh=iZGwGH6lmsXJU84QIipuhVzeBvT0w02H0syuKPbqwpA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0/ixt0h5FD7uPwl1mpCD6s7p+OfSJVbRnLNI6IHs7z2JmC07N2s1DcHSuYVsuueai
	 /ZXHZETCokKyzAp//pxLAgDMKNXcDfUap/KADRh5VeCbJReimrU8aYsjrvMSfTVKLA
	 pJX3P72epNQHak1XTkOIX4zrYtdq3anssJBwR0CI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0057/1124] net/mlx5e: Serialize IPsec netevent MAC snapshots
Date: Wed, 16 Dec 2026 15:36:38 +0100
Message-ID: <20261216145344.099672074@linuxfoundation.org>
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
index 4663fa37d0001..c1bec61fce566 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.c
@@ -675,15 +675,20 @@ static void mlx5e_ipsec_handle_netdev_event(struct work_struct *_work)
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
@@ -694,6 +699,7 @@ static void mlx5e_ipsec_handle_netdev_event(struct work_struct *_work)
 
 static int mlx5_ipsec_create_work(struct mlx5e_ipsec_sa_entry *sa_entry)
 {
+	struct mlx5e_ipsec_netevent_data *ndata;
 	struct xfrm_state *x = sa_entry->x;
 	struct mlx5e_ipsec_work *work;
 	void *data = NULL;
@@ -728,6 +734,8 @@ static int mlx5_ipsec_create_work(struct mlx5e_ipsec_sa_entry *sa_entry)
 		if (!data)
 			goto free_work;
 
+		ndata = data;
+		spin_lock_init(&ndata->lock);
 		INIT_WORK(&work->work, mlx5e_ipsec_handle_netdev_event);
 		break;
 	default:
@@ -999,7 +1007,9 @@ static int mlx5e_ipsec_netevent_event(struct notifier_block *nb,
 
 		data = sa_entry->work->data;
 
+		spin_lock_bh(&data->lock);
 		neigh_ha_snapshot(data->addr, n, sa_entry->dev);
+		spin_unlock_bh(&data->lock);
 		queue_work(ipsec->wq, &sa_entry->work->work);
 	}
 
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
index 6c17bd997a0ce..2165162f24766 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ipsec.h
@@ -164,6 +164,8 @@ struct mlx5e_ipsec_work {
 };
 
 struct mlx5e_ipsec_netevent_data {
+	/* Protects addr shared by the notifier and workqueue. */
+	spinlock_t lock;
 	u8 addr[ETH_ALEN];
 };
 
-- 
2.53.0



