Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383928;
	b=j1gbs6HzB+dA9VhADESeW9imefEE+y/BPMuBr1atpMSNt5Iyb3hTG5mKLQDml8KL2KaY
	 z0zBz/wvJaHwRuyut44309lcUgaocUWjQjXVEGvSZW2oUOP87lzONCCub+Xr4IsM7Hdix
	 LRtoiS/RxP2csUNwaF9M5tlbwIkPSW0/jfOSBDsMbq7IFBOmVg+V92ReiSDMCx9nQ6r82
	 tRFxaN01eabXeIHXDYTDdNvkY4fyMFEOHInb647O97mYoSLvPZmVOvQ+VmrG90sxWSxN/
	 i1T2IlI6Mtgt3CZyeNT2m1ZMA1Mh5GqbHWY/qMs9WU3V2//ezhWCXQNsFbUhsPiKdEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Ac6IENnZ/VCmkHnGOx+zXraHR6Rw7/Nw8yjlE2Hmko=;
	b=fWwiX2XxKmKFDy+czxscjIVvNNaPOEk1Ig0wVYpfmB+kgec2yk4pb41TPqncGEcjyRG4
	 7kSIDnpIVvhC+QyAYElQaKMdMW0w1KNQsYCf+Q/AhvkjXUy/LiAQaubDvMxUNznFi12i4
	 4EZGa2ywPoo3lp0MdxaTB855uXjkRJRLaIzVNEz9s3PAGxFl0VWH6Uzr3fuQLu7r5ckd0
	 D7c7jT6sSDsdzN3F8SCJFA6oQw4H/Y9ARdyZvd/1rXSs7tssjO4lHFYLP3mX+ilRn1zK6
	 a+MoylSjtZbVpUWwKYPBKu6WlczCUInCXouhuwHIclLGi8ToCGilCgKOXxMm4uJethg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AlyciJE9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 725F3606A330;
	Fri,  4 Dec 2026 11:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AlyciJE9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5301F0092C;
	Fri,  4 Dec 2026 11:32:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383928;
	bh=1Ac6IENnZ/VCmkHnGOx+zXraHR6Rw7/Nw8yjlE2Hmko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AlyciJE9Z4BkJQ5PSsahe69ma5xbjtgnk20hWO2wYet1RiAbkNDzCId/24YTho8QQ
	 FvxOnYtf0iTGasdHGGqI4cT0L3NV+JeY7HelYANsCoNKQKX3moTXxGi3i+ooeFPFYR
	 Uq8ZR6vd3thIjQpAGOhXURs1ydFSp7ekQTtwl9DM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tony Battersby <tonyb@cybernetics.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Edward Srouji <edwards@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>
Subject: [PATCH 6.12 427/555] RDMA/mlx5: Skip vport context query on FW without ib_virt support
Date: Fri,  4 Dec 2026 19:07:50 +0900
Message-ID: <20261204100625.940087349@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Moshe Shemesh <moshe@nvidia.com>

commit e7732ec135b501e87ab060d992b3b5f2ec4396c9 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/infiniband/hw/mlx5/main.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/infiniband/hw/mlx5/main.c
+++ b/drivers/infiniband/hw/mlx5/main.c
@@ -3316,7 +3316,8 @@ static int mlx5_port_immutable(struct ib
 	if (err)
 		return err;
 
-	if (ll == IB_LINK_LAYER_INFINIBAND) {
+	if (ll == IB_LINK_LAYER_INFINIBAND &&
+	    MLX5_CAP_GEN(dev->mdev, ib_virt)) {
 		if (ibdev->type == RDMA_DEVICE_TYPE_SMI)
 			port_num = smi_to_native_portnum(dev, port_num);
 


