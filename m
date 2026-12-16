Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436981;
	b=0n/t2te8KGAwvSUxazsRgQc0y5KDo+lOdFOFnJoWr6nvR4qDNseyJYLI2vV3nuW49m2E
	 WIgSJdMUfFkNStaIevETB7ygG8x7vYCRSWsC1qQD69Mt4icXZt69IUl1vH7HlLr5BUab4
	 aH4MnJ5lj30ydkT1s7JSc57qs/WgkNDI0K3sa3FXzZ/frr5NQptJCtotnBhq7ULrZmz+o
	 JW6IvVqpAhAjxWj4efhIviLT2lhAkOC9Ndznvfs4/ndnCcpd+grvksDR78188faXVTvl1
	 6tbRNVh6kay/uMHjAotrR9S3kRpDlXGUKbjzN66NIhJZtzT0ohiygeZX9AX7p+KPqLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9omZ58mVcRaZyKkjrFarYE2bm9wYz7Sx+AKd4tCewV8=;
	b=YHeo/Kxpqda0ZjKS2o6PnMNPOK9VLJG6+6xlzFk3BNXmTndEjnz70qcHv+dxFYNRSAEB
	 pQDVVrVLa8aB8CB3Yv4Z73tHSGvSBk4d+Oudec1dguUy+YAv9Gci2MfA53XT/aP93F/A8
	 jz1ul90t5LdXowQxSlC9J89aGRbp5UOkjPLUlfF4o6Xk6jrKGGwo+Kb2ngj5LLL/6Zy+z
	 9T3aUhACtR/Wu0uaAcsIqfGqU3Q9ARTVYQng8sZOJZMu7Lwnj2KkqZukwi2mI0F2vGdLC
	 rd6mfQ/HEtmn/BXj6wpDGNj/ZVHPbl6KIjE4VeTV29O2hFww2DcGIIeeLBjxeQm5Zsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SU+l2Rf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA53606A69D;
	Wed, 16 Dec 2026 16:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SU+l2Rf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA8E81F0157D;
	Wed, 16 Dec 2026 16:03:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436981;
	bh=9omZ58mVcRaZyKkjrFarYE2bm9wYz7Sx+AKd4tCewV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SU+l2Rf0TTJnau/GdPC+efxR0H80tVXIEKQHyRXI13Pg+g3IuqYxHACfBQdam4a8s
	 DkvovP43ouwf+3dpMH0AvZ6UNb89OomIyDYDyfQCt6L+3cm83RAElVsAl8VbITILtW
	 MNiVN7LQFvjohCv/c0QW7PXA7u4PMVBv8AHg5l50=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Uri Dar <udar@nvidia.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 127/986] net/mlx5: Enter error state on surprise removal
Date: Wed, 16 Dec 2026 15:39:46 +0100
Message-ID: <20261216145332.643744053@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Uri Dar <udar@nvidia.com>

[ Upstream commit 2a8133b10d21cd65ccdf0cba9279b8fae2938297 ]

On PCI surprise removal, remove_one() drains the health work before
tearing the device down, so the fatal health work never puts the dead
device in error state. Work already posted to the device, such as the
IPoIB multicast leave MADs sent during IB unregister, then never
completes and the removal hangs in mcast_remove_one().

On remove_one(), after draining the health work, enter error state if
the device is dead. Do it without the "previous error is still being
handled" check of mlx5_enter_error_state(): once the health work is
drained, nobody else will handle an error that poll_health() already
marked. Skip it when the device is not loaded, for example after a
failed reload: the command interface may not be set up, and no driver
is left waiting on the device.

Fixes: 41798df9bfca ("net/mlx5: Drain wq first during PCI device removal")
Signed-off-by: Uri Dar <udar@nvidia.com>
Reviewed-by: Moshe Shemesh <moshe@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261202194317.3593082-1-tariqt@nvidia.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/health.c    | 12 ++++++++++++
 drivers/net/ethernet/mellanox/mlx5/core/main.c      |  1 +
 drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h |  1 +
 3 files changed, 14 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/health.c b/drivers/net/ethernet/mellanox/mlx5/core/health.c
index aeeb136f5ebc7..622c9e0f065d9 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/health.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/health.c
@@ -224,6 +224,18 @@ void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force)
 	mutex_unlock(&dev->intf_state_mutex);
 }
 
+/* Caller must drain the fw_reset and health work before calling this */
+void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev)
+{
+	if (!mlx5_health_check_fatal_sensors(dev))
+		return;
+
+	mutex_lock(&dev->intf_state_mutex);
+	if (test_bit(MLX5_INTERFACE_STATE_UP, &dev->intf_state))
+		enter_error_state(dev, false);
+	mutex_unlock(&dev->intf_state_mutex);
+}
+
 void mlx5_error_sw_reset(struct mlx5_core_dev *dev)
 {
 	unsigned long end, delay_ms = mlx5_tout_ms(dev, PCI_TOGGLE);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/main.c b/drivers/net/ethernet/mellanox/mlx5/core/main.c
index b6878b33cea1b..e70b10c52010c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -2014,6 +2014,7 @@ static void remove_one(struct pci_dev *pdev)
 	set_bit(MLX5_BREAK_FW_WAIT, &dev->intf_state);
 	mlx5_drain_fw_reset(dev);
 	mlx5_drain_health_wq(dev);
+	mlx5_health_enter_error_state_drained(dev);
 	mlx5_sriov_disable(pdev, false);
 	mlx5_uninit_one(dev);
 	mlx5_pci_close(dev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
index f9195f0345df2..16ae95d3b104c 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
@@ -230,6 +230,7 @@ int mlx5_cmd_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_force_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_fast_teardown_hca(struct mlx5_core_dev *dev);
 void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force);
+void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev);
 void mlx5_error_sw_reset(struct mlx5_core_dev *dev);
 u32 mlx5_health_check_fatal_sensors(struct mlx5_core_dev *dev);
 int mlx5_health_wait_pci_up(struct mlx5_core_dev *dev);
-- 
2.53.0



