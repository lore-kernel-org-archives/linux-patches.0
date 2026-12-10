Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914463;
	b=WCZ0UZzb1w6fBvdUhDBlppBS/GtHThdIPbuHyQvc+oZfGinpWdET8AqqWCOunesy32UI
	 gpTaoStyPmyWpzUxOjIhCyyaWiYap2xZ4k317Xa8+5+jNWO8hftCiRSBcEd+UwzB5PzQ8
	 vMHhCvvmZWT/2eg661qIGrppC/4dOhjaHcDH2zOWQzY+Cwja53mLJ8M551UfppqZU/qcC
	 jI7Uw79uqHrZ+wXcNk+TkP7re040QKYv7W9qNWIapy1DLIwEB+H/zB4rzzY+MKhryQ5PN
	 xKT56tPBhUTKvlHpiiF5S1cbL106MYd/gwuiwCt5QrmQJ/2uZlLZFk0XAHgfIxelu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ebCROZtxK8PTrOmmCsQ8bzyq1hLuSTuaqHPV01SvO8Q=;
	b=D7XrThgbJx7VK+8QAclETSWYe7+5x6pVrAIN3opnJkuNGBkPkqjp2+R539gL7RdvYsbL
	 LEDZp9+0jpG4HVjUKuYvwYDGNrt6YQOt3pRVcZeLeJTM8KuqxAyAsCtfITae4DngBqbp4
	 8bUlQ+FxhGExpuhb5BvIgOhwoDmQEPEFRKrXgD+UnAXKjrJKJCM8wofzGVmbsWRROs/Qz
	 fnDKraa02+yLxtI+t7pikXNSYs3f5MZ27DJVtF1hn0ykW83txr8iztWe/P36ACX4U35hF
	 WqaKVRuUt+v2Mqrv+KjwzJkZg4yGjfv/IREeDz4xE4IZktJRPOzhoHm6AV5My11jFgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nUdD9hs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99CA6606A31A;
	Thu, 10 Dec 2026 14:54:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nUdD9hs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFAC51F0092B;
	Thu, 10 Dec 2026 14:54:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914463;
	bh=ebCROZtxK8PTrOmmCsQ8bzyq1hLuSTuaqHPV01SvO8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nUdD9hs3iQFjogjHQcz5C8KQBys9Lewh8yksCoDpvCLra1hxjjyOURJ0rgtu2zuOG
	 wJcd6zix+zFhSDq6mKXQtVc7csMbwL3LtfPcl3DfyfHiGvlym5bwDALbx0d7aMLjcW
	 1S6EuhFdqabz7acV7uo0Z2IPHngje/07w7VpM6DE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Tzin <amirtz@nvidia.com>,
	Shay Drori <shayd@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 278/592] net/mlx5: Fix left shift overflow calculating sf_bar_length
Date: Thu, 10 Dec 2026 14:35:49 +0100
Message-ID: <20261210134039.513839438@linuxfoundation.org>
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

From: Amir Tzin <amirtz@nvidia.com>

[ Upstream commit 0f8829325889c7d2a600f2fcc8b4b89085139eec ]

If the log_min_sf_size firmware capability is >= 20, the calculation of
sf_bar_length overflows [1]. Use BIT_ULL which cast the calculation to
unsigned long long.

[1]
[] ------------[ cut here ]------------
[] UBSAN: shift-out-of-bounds in
   drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c:346:27
[] shift exponent 34 is too large for 32-bit type 'int'
[] Tainted: [O]=OOT_MODULE, [E]=UNSIGNED_MODULE
[] Hardware name: Nvidia BlueField-4/BlueField-4, BIOS 26.07.3 20260708
[] Workqueue: events work_for_cpu_fn
[] Call trace:
[] show_stack+0x24/0x50 (C)
[]  dump_stack_lvl+0x80/0x140
[]  dump_stack+0x1c/0x38
[]  __ubsan_handle_shift_out_of_bounds+0x154/0x260
[]  mlx5_sf_dev_table_create+0x4e0/0x4f0 [mlx5_core]
[]  mlx5_load+0x108/0x3e0 [mlx5_core]
[]  mlx5_init_one_devl_locked+0x3d0/0x820 [mlx5_core]
[]  probe_one+0x444/0x618 [mlx5_core]
[]  local_pci_probe+0x4c/0xe0
[]  work_for_cpu_fn+0x28/0x58
[]  process_one_work+0x178/0x430
[]  worker_thread+0x310/0x430
[]  kthread+0x114/0x130
[]  ret_from_fork+0x10/0x20
[] ---[ end trace ]---

Fixes: 90d010b8634b ("net/mlx5: SF, Add auxiliary device support")
Signed-off-by: Amir Tzin <amirtz@nvidia.com>
Reviewed-by: Shay Drori <shayd@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261126210849.766754-1-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c
index 99219ea52c4b4..212a3b96a10e2 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c
@@ -331,7 +331,7 @@ void mlx5_sf_dev_table_create(struct mlx5_core_dev *dev)
 
 	table->nb.notifier_call = mlx5_sf_dev_state_change_handler;
 	table->dev = dev;
-	table->sf_bar_length = 1 << (MLX5_CAP_GEN(dev, log_min_sf_size) + 12);
+	table->sf_bar_length = BIT_ULL(MLX5_CAP_GEN(dev, log_min_sf_size) + 12);
 	table->base_address = pci_resource_start(dev->pdev, 2);
 	xa_init(&table->devices);
 	dev->priv.sf_dev_table = table;
-- 
2.53.0



