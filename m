Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433310;
	b=BW5s1qFttonJuUlcxBhKevWNzQw128nL9pByoM5oTQZsakb80H26MThnz2XJIIddTMjU
	 VSc0wuKYutYwar90AtGguDTHLwFTMq+CkEqKks2BTExZoCEzdka67+gxfx9MNF8mZjpdU
	 VWZej8vnSFc6aGVELCYr5371SRmu/hpnjaNQ8HxiyKmP/V6t9JmhGIKMz3zewaw8snIFZ
	 9HDi42aGZE5ww0vNMuy5uYBfOjI9rSazMXO3i0HlylEt1UfehZPZZfISlr1goteJSgUfc
	 sziW2pw6ONdlRyTO6pmGoQuIM2iQ2TQ4Y/yLW3lF4m/1mgkGhPkE3lFiGwBnu2hFQOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OxipP4MvjnmnlKpy7Gd1zPuapoX9+96JtL1+4OMVEzs=;
	b=REiyfDFKWNHTNRXZDAYlm0V4eIFex9pV9M4+Gfqzs4MQxi1/NedSGlcq33CSfGMrLQ36
	 2npagKOW1k13qL2hNlxFRx66aRuLeOYmsVCBKuXAoryccdNm7LUFMuu/+ar564nCjJ7Jj
	 hv6Zwu8SYtD2oqftSv7F9jacxlZdA+lyNJlKfJHH7AmchII1IGTKaTSw8B2XYP0tZS+OK
	 zN1YFBBX/O2igRLtZXDTQKBE3zr2iBEMTd0gpAs2NBUaNVWZl3+hUEc0gtkhFcHl2RRxV
	 fLgUCrx8QiuP8gC3VxFaaq2NVIr/6kpzNrd9V0dlzcLnQiQTQQVlT9/09kVvF/pVNvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dfnyba4H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE69606A31D;
	Wed, 16 Dec 2026 15:01:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dfnyba4H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B06BC1F00936;
	Wed, 16 Dec 2026 15:01:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433310;
	bh=OxipP4MvjnmnlKpy7Gd1zPuapoX9+96JtL1+4OMVEzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dfnyba4Hkk6lJMs07u3Ou7aMeoaW+14N5LD73TM0QukGKp1oF4fJR5Thu7aDmEUaw
	 mbvOR556pchpmfPO0TimArzTS6zeaeWEryQdnQ14BEJyfIiU1vcj6KBaJKJfAQv+gc
	 gWUH1YkVf4b6OLLRmCCIL9Z5rciV5i/dEvn1DwWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Uri Dar <udar@nvidia.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0120/1124] net/mlx5: Enter error state on surprise removal
Date: Wed, 16 Dec 2026 15:37:41 +0100
Message-ID: <20261216145345.615988497@linuxfoundation.org>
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
index fe98e35d15d21..8cd86c2222a2f 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -2010,6 +2010,7 @@ static void remove_one(struct pci_dev *pdev)
 	set_bit(MLX5_BREAK_FW_WAIT, &dev->intf_state);
 	mlx5_drain_fw_reset(dev);
 	mlx5_drain_health_wq(dev);
+	mlx5_health_enter_error_state_drained(dev);
 	mlx5_sriov_disable(pdev, false);
 	mlx5_uninit_one(dev);
 	mlx5_shd_uninit(dev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
index d6713a2ce6769..d9ac89317b8a6 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
@@ -231,6 +231,7 @@ int mlx5_cmd_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_force_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_fast_teardown_hca(struct mlx5_core_dev *dev);
 void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force);
+void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev);
 void mlx5_error_sw_reset(struct mlx5_core_dev *dev);
 u32 mlx5_health_check_fatal_sensors(struct mlx5_core_dev *dev);
 int mlx5_health_wait_pci_up(struct mlx5_core_dev *dev);
-- 
2.53.0



