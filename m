Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440604;
	b=kQUCtvidyq3qUJlXfR3hO7IKlUzn17m5HRczRffLzNaHu/ff8c37TfXQQUXrb4A2nz6p
	 d1wOjuK6dzvNsqx+hxPJe8gxAXUy/WmKmG2L789YFLY0v38t5eJz8kOv4dB/quTvZOKwt
	 oLK4QJHxUieEVGli2G6DrUHsHuxOsQOzfZztaJNjg1RBbAaLyV+/L0jSqDWHEkDPCcUtd
	 LIG2sT0X7WiVH75Ls6AvAFQHFmFlQ6Gl6f/2PeSvBrFV0v0XzlKeh2t8obMqC4XwSC2Q/
	 2weuBsFgmPuC5zC8QJsoqzXd5NFOpJDwgyC3mL11qKLdzWYC/b0uWdoYeE8HMn+HNMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MDHdeH0KzxXbeSqNHLU6xjaedQAL/o37NTRcP3dlTB8=;
	b=0l/XqbFKCNRyILMU0CIRWwzZZo9hGjxyNT4rnirL2eFGWBfkF6pUtCTwdUSoEQ8tl+ne
	 O1dpRRrmYTeHjNVgiYzs9wRWo9j5Hhc+FOd9f1r1PTk45h2g6+a13CyohYwoRAFPqH64E
	 R5pgffQIQtkZk24ybbc5JAB1K5kOTVcrjUHmOZB+w99AKntsplSkIwdmFp8HC054oD1Bh
	 q98EF7+wNvDHJA3jygYSoRoOkM/CY3OVDpMEU8/cIxJksxIMjqi8Q4Fhtv780NWmZoJyP
	 8rsuXzNfR+VqFB+9vVPUQrCnydaO2OuMjDdv0akZJF6oSNdsTCLuatS2hk4V+l9QFaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=biY63w7Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB45606A31D;
	Wed, 16 Dec 2026 17:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=biY63w7Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411791F00936;
	Wed, 16 Dec 2026 17:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440604;
	bh=MDHdeH0KzxXbeSqNHLU6xjaedQAL/o37NTRcP3dlTB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=biY63w7ZocDbK+PMGncWxsmuHDSuONrEfTdosjKYVLF++sgFveYHx+S83YfQ6rIo1
	 IepxT2efYLHjI9gTn5pN/THS9X+VX+5md8kFks3My7XzadlXQQ0PB7NhqN6BEC/MbC
	 2EBBwVmcn/c4ZUE0IXrNEUbIc/1tATjSo0OhnNgE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 127/747] net/mlx5: Fix RoCE steering use-after-free on eswitch mode change
Date: Wed, 16 Dec 2026 15:43:17 +0100
Message-ID: <20261216145309.096077587@linuxfoundation.org>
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

From: Dragos Tatulea <dtatulea@nvidia.com>

[ Upstream commit 6902a2bb708c4075d3de6ec18ab6a5864c4c1aa2 ]

mlx5_rdma_disable_roce() uses roce->ft to tell whether RoCE steering was
set up, but mlx5_rdma_disable_roce_steering() frees the table, group and
rule without clearing the pointers. The pointers in dev->priv.roce
survive a devlink reload.

If the next mlx5_rdma_enable_roce() returns early because the roce cap
is now off, the next mlx5_rdma_disable_roce() passes the !roce->ft check
and frees the stale objects a second time.

Caught on a CX-7 with KASAN when running the following sequence:

  devlink dev eswitch set pci/$PF mode switchdev
  devlink dev eswitch set pci/$PF mode legacy
  devlink dev param set pci/$PF name enable_roce value false cmode driverinit
  devlink dev reload pci/$PF
  devlink dev eswitch set pci/$PF mode switchdev
  devlink dev eswitch set pci/$PF mode legacy

The first legacy transition frees the RoCE steering objects. After the
reload, the roce cap is 0, so the switchdev transition creates nothing.
The second legacy transition then hits:

  BUG: KASAN: slab-use-after-free in mlx5_del_flow_rules+0x634/0x7c0 [mlx5_core]
  Read of size 4 at addr ff11000109bd4200 by task devlink/7695
  Call Trace:
   mlx5_del_flow_rules+0x634/0x7c0 [mlx5_core]
   mlx5_rdma_disable_roce+0x68/0x110 [mlx5_core]
   esw_offloads_disable+0xe4/0x180 [mlx5_core]
   mlx5_eswitch_disable_locked.cold+0x104/0x1dd [mlx5_core]
   mlx5_devlink_eswitch_mode_set+0x418/0xfb0 [mlx5_core]
   devlink_nl_eswitch_set_doit+0x1e5/0x4f0
  ...
  Freed by task 7581:
   kfree+0x16c/0x5c0
   mlx5_rdma_disable_roce+0x68/0x110 [mlx5_core]
   esw_offloads_disable+0xe4/0x180 [mlx5_core]
   mlx5_eswitch_disable_locked.cold+0x104/0x1dd [mlx5_core]
   mlx5_devlink_eswitch_mode_set+0x418/0xfb0 [mlx5_core]

The fix is simple: clear the pointers after freeing the objects so
that mlx5_rdma_disable_roce() can return early.

Fixes: 80f09dfc237f ("net/mlx5: Eswitch, enable RoCE loopback traffic")
Signed-off-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261202122656.3434304-1-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/rdma.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/rdma.c b/drivers/net/ethernet/mellanox/mlx5/core/rdma.c
index 5c552b71e371c..ed194724a8e54 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/rdma.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/rdma.c
@@ -15,8 +15,11 @@ static void mlx5_rdma_disable_roce_steering(struct mlx5_core_dev *dev)
 	struct mlx5_core_roce *roce = &dev->priv.roce;
 
 	mlx5_del_flow_rules(roce->allow_rule);
+	roce->allow_rule = NULL;
 	mlx5_destroy_flow_group(roce->fg);
+	roce->fg = NULL;
 	mlx5_destroy_flow_table(roce->ft);
+	roce->ft = NULL;
 }
 
 static int mlx5_rdma_enable_roce_steering(struct mlx5_core_dev *dev)
-- 
2.53.0



