Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915623;
	b=jQKU2/cAXkFQ52MLMFRL0CtaPQ04n3G+Vz1CbW6SO6FPHoEdNs04p55O+8Se0qI0Szqn
	 reYCwOB/MtGlByJE+EBDVDzBmGCurDTyPhmZwU5Fl8r52lFSugGgSAPDvr9hJuX7kxY6e
	 RaHteR7+WgRIbttVJkagm1rre+PWYkkvR1bZQXPGLU/GgyXZLF6Rs2UwCD1aS6KHhTuWP
	 4ugYsdwLuPWRPTPaC9CMndM0MAN0uQO+QqEFqzSlhvdbUdv+9KYr3WBAl6HCJlFeRnfwU
	 meUpNqvrKPn2Lqe5Aga8F/1Qivr5GNmHHsaDk/aVNrv1vr2VgFRshpPxhtqk/23EG3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915623;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ooQEd2AcmJTu38sSo1EOFgEF9UWDLgtg23R+iYMuV+E=;
	b=2SR8rfKzi8H92MExmCk0z2v+/bm+GqqLrTgYNt0XM2kjnhTlxrnYcEFbtniYKYa1HbWj
	 PHuPa1NWC6uMeLTmInfpc920VKpJSS+Z44meCTYdxpbQojGE4DEVOAYx+MVGAb5X2uLez
	 XCMDa7SvRnKHtxl1AyyHGeV6Zx3jP4XXTnto5JPd/cEwVHQCPp1DuNtvyhKyUXKJt5W1n
	 tNDbd82CTFjFccjXCCCayB+RaJ+wIM4WLuC0FKc3qP5Nl/GW9s/1fxDKYTdBHAEN6c5Ce
	 brloNAkcKIDX61cJY8PPck732ZF/XPW3QUl8KGE/T0ILU/gvDMymIaSTWpZwE1xtS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MxVtvaJA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8F1606A31D;
	Thu, 10 Dec 2026 15:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MxVtvaJA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E2E01F00936;
	Thu, 10 Dec 2026 15:13:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915622;
	bh=ooQEd2AcmJTu38sSo1EOFgEF9UWDLgtg23R+iYMuV+E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MxVtvaJAlkjanMMd8KK1EZINVn+0s9GbRjd8fSCw2yatcD5Hq8IcmQVXDTb3CdJCE
	 yUQKBsZdZ49cCmE0S93LXfYS1f+nnm2xWNimWyGksYb4iG5men1grPgXPMz/sI8kXC
	 Lg3zs/IYUl20iofe+AXtObtF+uGTzWKJHuppouyE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tony Battersby <tonyb@cybernetics.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Edward Srouji <edwards@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 062/502] RDMA/mlx5: Skip vport context query on FW without ib_virt support
Date: Thu, 10 Dec 2026 14:33:30 +0100
Message-ID: <20261210134024.816385289@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Moshe Shemesh <moshe@nvidia.com>

[ Upstream commit e7732ec135b501e87ab060d992b3b5f2ec4396c9 ]

Since commit b02289b3d60f ("RDMA: Validate grh_required when handling
AVs"), mlx5_port_immutable() unconditionally issues
QUERY_HCA_VPORT_CONTEXT on InfiniBand ports to read grh_required.
Devices that do not support the InfiniBand virtualization interface
(ib_virt cleared) are not guaranteed to implement this command. For
example, Connect-IB with FW 10.10.5020 rejects it and mlx5_ib fails to
probe:

  mlx5_core 0000:01:00.0: mlx5_cmd_out_err:810:(pid 731): QUERY_HCA_VPORT_CONTEXT(0x762) op_mod(0x0) failed, status bad operation(0x2), syndrome (0x3590f5), err(-22)
  infiniband mlx5_0: Couldn't create per-port data
  mlx5_ib.rdma: probe of mlx5_core.rdma.0 failed with error -12

All other HCA vport context users in mlx5_ib are already gated on
ib_virt, either directly, as in set_has_smi_cap(),
mlx5_ib_get_plane_num() and mlx5_ib_modify_port(), or via
mlx5_use_mad_ifc(), which selects MAD_IFC for port queries when
ib_virt is not supported.

Skipping the query loses nothing. grh_required indicates a GID-based
vport, which only exists with InfiniBand virtualization. Without
ib_virt the port is always LID-based and the field is zero, even on
firmware that accepts the command. This also matches the behavior
before b02289b3d60f, when grh_required was filled in only by
mlx5_query_hca_port() and was never set on the MAD_IFC path.

Fixes: b02289b3d60f ("RDMA: Validate grh_required when handling AVs")
Cc: stable@vger.kernel.org
Reported-by: Tony Battersby <tonyb@cybernetics.com>
Closes: https://lore.kernel.org/all/064dfa67-8fd4-40f0-b925-6d1e0cd42e6a@cybernetics.com/
Tested-by: Tony Battersby <tonyb@cybernetics.com>
Signed-off-by: Moshe Shemesh <moshe@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
Link: https://patch.msgid.link/20261112-moshe-ib-virt-guard-v1-1-6d2caf8bdb1b@nvidia.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
[ sashal: Dropped the SMI device-type lines (smi_to_native_portnum) from the hunk context because this tree lacks them; the ib_virt gating change itself is identical to upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx5/main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/hw/mlx5/main.c b/drivers/infiniband/hw/mlx5/main.c
index 86512e9627045..599f441e41a17 100644
--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -3104,7 +3104,8 @@ static int mlx5_port_immutable(struct ib_device *ibdev, u32 port_num,
 	if (err)
 		return err;
 
-	if (ll == IB_LINK_LAYER_INFINIBAND) {
+	if (ll == IB_LINK_LAYER_INFINIBAND &&
+	    MLX5_CAP_GEN(dev->mdev, ib_virt)) {
 		err = mlx5_query_hca_vport_context(dev->mdev, 0, port_num, 0,
 						   &rep);
 		if (err)
-- 
2.53.0



