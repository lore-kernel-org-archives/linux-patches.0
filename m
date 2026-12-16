Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433670;
	b=JemxhRxjIBkgOHNJ9UJ8lsO2Yvvm7l2aZxxLYCJ/gf+LLzcTNyyj6oKELPLoeyCYmaIq
	 +zkRMKQG3HJmO/R8DTMI9mDshyhXERcs/8QR40LtT2MsgnnrKE68fZO1qUPO8PMtTphei
	 cJKGNJw4v9BmVo0XFQ9jUTfQFtrYdpycGhYNijS4pKBLhOWHmXNW207kIgTnihVHkQfRH
	 lKmU8qlevdrqsQ2jvium4n4TFzEt/wJk5dlZ/3JTt/gmhDr7iqcW/AdYM2molW6bs5leY
	 YEIcSfEYqX7To3HVYrZd8/FmybSjgPeRVDxbEswVRf15xz16AXlxmxP0OWyW01bggXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433670;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ICI2tyP3/eeniwcxMf5IIJ+U9tjjJvdcg4E01vdnpmE=;
	b=PSkfQw8b5CqDUwDQr84Y2HSyXEJKnD/s7NqyI27GFWeWRlr0vL0i9ZR0ZzbejEM+2MnU
	 0//B+HVlqME/E6pDmH71O29tL/QAk6q3wgx43OGyLUbSc9sJzA1vVRv6BYd+n/QEzyrKL
	 JFp+THO1TqsRSkkVW3YunGb06Y/3vysIDb1EO7BPZoadNHpPiU2ndMKU1hchAgAiWLe9G
	 57WYP6TWezqmGF5SXVEdf2o5DLUl0hc90hDJ7YdSS53rzuAGeJeFw68f4/Y8vYqH8uUSx
	 G53gHkUZm1kkr1GMkwPTRjMfNra2fRDUVm1LTTD99dtHs6HqcTFcZlBF1ScZ/GWx/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQyTX4QO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71E1D606A6B5;
	Wed, 16 Dec 2026 15:07:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RQyTX4QO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3A7B1F01D75;
	Wed, 16 Dec 2026 15:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433670;
	bh=ICI2tyP3/eeniwcxMf5IIJ+U9tjjJvdcg4E01vdnpmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RQyTX4QOA2Jrwe5zfykwWP8w1nXdG7cOdti/h7Vaq18rDS3NpCT5+ymdxoeaeRsTr
	 aFCaMqM3l9vsEXkM9cRks5P4GQrQgMwsRlShgCp2dCnJ18OUjPkYbUxNgXhjjS0lqC
	 hbG3VXrvVPZDnkpPm3EZOqjFnO+zux5tgteCBONw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shay Drory <shayd@nvidia.com>,
	Chiara Meiohas <cmeiohas@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Edward Srouji <edwards@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0248/1124] RDMA/mlx5: Add missing error flow in mlx5_ib_set_vport_rep
Date: Wed, 16 Dec 2026 15:39:49 +0100
Message-ID: <20261216145348.692632395@linuxfoundation.org>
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

From: Shay Drory <shayd@nvidia.com>

[ Upstream commit da0c7b9ba5e91b745aeb857be096a60d63c27ec8 ]

mlx5_ib_set_vport_rep() attaches the representor netdev to the IB
device, which takes a netdev reference, and then adds the LAG demux
rule. If mlx5_lag_demux_rule_add() fails, the error is returned
without detaching the netdev. The eswitch does not call unload() for a
representor whose load() failed, so the reference is never dropped and
a later unregister_netdevice() of the representor waits forever while
holding the eswitch representors lock.

Add the demux rule before publishing the rep and attaching its netdev,
so a failure there leaves nothing to undo. The rep pointers are still
set before ib_device_set_netdev() sends the netdev attach event, so a
listener never sees the attached port without its rep.

If ib_device_set_netdev() fails, delete the demux rule and clear the
rep pointers. ib_device_set_netdev() cannot fail here, as the port
index is always valid and the port data was allocated when the uplink
rep was loaded, so clearing the pointers does not race with lockless
readers.

Fixes: d6c9b4de8109 ("{net/RDMA}/mlx5: Add LAG demux table API and vport demux rules")
Signed-off-by: Shay Drory <shayd@nvidia.com>
Reviewed-by: Chiara Meiohas <cmeiohas@nvidia.com>
Reviewed-by: Mark Bloch <mbloch@nvidia.com>
Signed-off-by: Edward Srouji <edwards@nvidia.com>
Link: https://patch.msgid.link/20261109-rep-netdev-leak-v2-1-9a6d164142e5@nvidia.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/mlx5/ib_rep.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/drivers/infiniband/hw/mlx5/ib_rep.c b/drivers/infiniband/hw/mlx5/ib_rep.c
index 65d8767d1830c..c460018d04754 100644
--- a/drivers/infiniband/hw/mlx5/ib_rep.c
+++ b/drivers/infiniband/hw/mlx5/ib_rep.c
@@ -22,21 +22,30 @@ mlx5_ib_set_vport_rep(struct mlx5_core_dev *dev,
 	if (!ibdev)
 		return -EINVAL;
 
+	/* Only Vports that are not native to the LAG master eswitch need to add
+	 * demux rule.
+	 */
+	if (mlx5_eswitch_get_total_vports(dev) <= vport_index) {
+		ret = mlx5_lag_demux_rule_add(rep_dev, rep->vport, vport_index);
+		if (ret)
+			return ret;
+	}
+
 	ibdev->port[vport_index].rep = rep;
 	rep->rep_data[REP_IB].priv = ibdev;
 	ndev = mlx5_ib_get_rep_netdev(rep->esw, rep->vport);
 
 	ret = ib_device_set_netdev(&ibdev->ib_dev, ndev, vport_index + 1);
 	if (ret)
-		return ret;
+		goto err_set_netdev;
 
-	/* Only Vports that are not native to the LAG master eswitch need to add
-	 * demux rule.
-	 */
-	if (mlx5_eswitch_get_total_vports(dev) > vport_index)
-		return 0;
+	return 0;
 
-	return mlx5_lag_demux_rule_add(rep_dev, rep->vport, vport_index);
+err_set_netdev:
+	rep->rep_data[REP_IB].priv = NULL;
+	ibdev->port[vport_index].rep = NULL;
+	mlx5_lag_demux_rule_del(rep_dev, vport_index);
+	return ret;
 }
 
 static void mlx5_ib_register_peer_vport_reps(struct mlx5_core_dev *mdev);
-- 
2.53.0



