Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433122;
	b=YdRhXaE1tFitZBI/PS1F07iZeBDCybuEl1+kVyOlKcAroMavdLk8jA6XnhQYrI5g+yu5
	 0pRVlOhDAeMQpdKTZ2DVwtlYkmGc86FbfVNiKQf+X/VTczY+gS6CVMkSxbQC204T2gpX/
	 iqkWtwdwegqFsQ2OeUfcg09AkLQy4JFwiKoY8HMykqWIoTFv9/JbajkrUM+0S667d1fex
	 VyfFPK2PhWas9xXWa/W20cWs5ADlVQhCPLrchvPNixjJ8JFj2XDfVHKjnECH/V2iVJQTf
	 w1Z9S/mnZKfNFT6R/QKt2SBXaYbU0lk/Kk8JmZ3771OwU+r7L8swOd4008pWJE6mKww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433122;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bw4LIR658STxQ5KkWpOAkxZaueUq7d8JWWgDtnCIwx8=;
	b=GtqOlsskZLXDIQHYfqvLn/qPTQmM7fUubT7j8TNyZmqyMYielRtyf4+cy/wtM0YZz3ok
	 V/XWWGxmRXFpRdZ2QqxMl62bz8LjQKNxp8wYBK6GgkGJrN/m+Eu8damZ+67LnhFn/5cDN
	 5CFKrCMv4AUECFy+6JV64EJFBRZVWOliVAC1R3quoZT5yKdm5buylPHqSVdBTlEEH1xj5
	 7X6LJCXsdmDgLz3oCqVheSaIvk3uW2JtWNJIFLv1dSP9t3Ny19DvmGtu7j2meDsnCLaKY
	 Hl04jzmQJtaJrqsaLvv/0vwuQdwoCgDGITvS8VFx/MU8UhVJvLavjMR6ZSvt08Gyt1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tyJa5vfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BE07606A320;
	Wed, 16 Dec 2026 14:58:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tyJa5vfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48D941F00936;
	Wed, 16 Dec 2026 14:58:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433121;
	bh=Bw4LIR658STxQ5KkWpOAkxZaueUq7d8JWWgDtnCIwx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tyJa5vfheJJ9e3aoL7j3YWx9e87HJ+Vk+3H5TJCeW0nhiFUAX73Whp8WKmCuWfV/Z
	 /5F54ios5LnEeNaSxGhPIiaupcV2fCssS3t3oBDhKOYqRllkl/SZard35Bva4vO/On
	 AZgDIY1Sk3BylcTlVrJXyMyPMjw4Kuls+wtjsa5Y=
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
Subject: [PATCH 7.3 0075/1124] net/mlx5: Fix RoCE steering use-after-free on eswitch mode change
Date: Wed, 16 Dec 2026 15:36:56 +0100
Message-ID: <20261216145344.525797440@linuxfoundation.org>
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
index e372484960caf..a5f07ac28eb01 100644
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



