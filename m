Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389035;
	b=UgcpXt/7WTPt3iXefJHdaoRJsljkpYF/6D1TUB8HDsTVzuCEJDUPF2u1Jn0dnWSLHpU1
	 GN7Nj9wzluzYH2v0BD1/wTHYrBGDQCKbEVPYRmhbJ9L+VZQCmKIfv+eiAusO0eMYphScg
	 atJZwzqLM4A3xQWvcQbNooVsOAE9+11tEzKy+NsdmLWVFv8L4+9+M0l2Lk+j2qublwUQx
	 ot8ZJllPf6xNdGPOCQDAjKtsEVNL680HQyt4JIho84jtXG6pIbNalGBFjil7h4cM71aZp
	 x0wH7Btx4cXreBf7eqkWYBvx+tr2z2F2/5qogvvCwg8LIYMOgGCoHyt2YhKlqOF3IpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RcafuBLq26rk1K97P01u+riHEZVB1WY+yOewihfisTQ=;
	b=WJy467MhXhbZnKYximRZdx1dmEVEEXslzSVGvwPWUYDVGLg/hEnpr78DyYvbtTFx0ZIJ
	 CH6QzK1WXJc5vfkzJ5Q1ampoiL3mwaiDagX2IowN6bUW6zgv0KkDST0hE/YX4j0oZuz5B
	 sdqdjgNV/G9ZBQ2NvpKn094I3gGmHSZE46mo5RNdM6dFP5KSpNsGwMUwx8zDJ91JtUsxB
	 YVSBXYPRnyqW0uMly34lCG3eywQveTQe05eI3ap6guxoaVd98EHhL04vk3DwYzu9V6mVw
	 +o5h3s5IBHoSfAStMO8Q+iADhMCr3XandJpxR4Mhpa0Gyzyim559wUQEeowPxkft0Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c7Zuh2Sw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 239C7606A330;
	Fri,  4 Dec 2026 12:57:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c7Zuh2Sw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE5B1F00897;
	Fri,  4 Dec 2026 12:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389034;
	bh=RcafuBLq26rk1K97P01u+riHEZVB1WY+yOewihfisTQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c7Zuh2SwojFHdm1PsIcYzWKxNjZehohBzmft8neqpWdF7XZ9pWBoFviJIOpxXeWTM
	 bQO1uRvxznCDY5raQQiNkmJJpKN0YgiC+yQ5uketMsL+mcyrpOjQO9DGFTBXzzxVOx
	 3wZZeu/uoGKcMojpWl4bi18JcUX8PyrAajmSOxBE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gal Pressman <gal@nvidia.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0840/1059] net/mlx5e: Release FIB event work flows before dropping RTNL
Date: Fri,  4 Dec 2026 19:06:11 +0900
Message-ID: <20261204100705.785165760@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Gal Pressman <gal@nvidia.com>

[ Upstream commit bfccb4e44e4725270ccef366078d7b6063920ff3 ]

The FIB event work, neigh update work and the neigh stats work all use
flow->tmp_list to hold the encap flows they work on, while RTNL is what
keeps them from using it at the same time.

mlx5e_tc_fib_event_work() drops RTNL before it is done with its list.
A neigh work can then take the same flows while the FIB work is still
walking them, and the two overwrite each other's list.

Release the flow list before dropping RTNL.

The issue was hit once in our regression testing (OVS connection
tracking with the VXLAN endpoint on a VF, KASAN build):
  BUG: KASAN: stack-out-of-bounds in mlx5e_flow_put+0x23/0x80 [mlx5_core]
  Write of size 4 at addr ffff8881226d7b20 by task kworker/u40:1/20171
  Workqueue: mlx5e mlx5e_tc_fib_event_work [mlx5_core]
  Call Trace:
   mlx5e_flow_put+0x23/0x80 [mlx5_core]
   mlx5e_put_flow_list+0x82/0xe0 [mlx5_core]
   mlx5e_tc_fib_event_work+0x704/0x1fb0 [mlx5_core]
   process_one_work+0x8df/0x1660

The race was also reproduced with an msleep() inserted between
rtnl_unlock() and mlx5e_put_flow_list() to widen the window, a VXLAN
encap rule whose endpoint IP is on a VF, and route churn on the endpoint
address.

Fixes: 8914add2c9e5 ("net/mlx5e: Handle FIB events to update tunnel endpoint device")
Signed-off-by: Gal Pressman <gal@nvidia.com>
Reviewed-by: Jianbo Liu <jianbol@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261118143653.1915247-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c
index 407556334495d..393b28f25e398 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/tc_tun_encap.c
@@ -1605,9 +1605,9 @@ static void mlx5e_tc_fib_event_work(struct work_struct *work)
 		r->flags |= MLX5E_ROUTE_ENTRY_VALID;
 out:
 	mutex_unlock(&esw->offloads.encap_tbl_lock);
+	mlx5e_put_flow_list(priv, &flow_list);
 	rtnl_unlock();
 
-	mlx5e_put_flow_list(priv, &flow_list);
 	mlx5e_route_put(priv, event_data->r);
 	dev_put(event_data->ul_dev);
 	kfree(event_data);
-- 
2.53.0



