Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442779;
	b=RDu9OqP7M1HGSaCgSMhMEtQ9cZCZ56OmuERWrzwPx2IF8QVOD/8nVEPiFjcCZxO/aJFK
	 xRYsEe+Ckm0fqKXrAipW22OkSkxrZ3EzYUxtIqLe1R7JWGZnZeMx4PJO+YQ4Jj4b/FWC+
	 dhpi55LYdSy1uxyPqzrIbcaaabBXKg77Sk/do+GJcD9CFPSeLOZFXdkNUXIr8VBDbeET1
	 W5valP6BBhyr+p9O9sCdFnfxzNDSZjY/G12ufWsntoZuYTQnIZH3JdfmMJl4ErrRZCD68
	 /wZeLHVGMcJS5U9bzUPUuG0fRogEG7pQXDJRRIdilb+wLtWYZFi4x6CPbJFQR52qJpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DWQQrpGnQahs+PbAS/8CDegmAFcmyTbe+SJSy8+SKYM=;
	b=lQ0wyB2b6avnPCiuXcmGGHBbhJSnV9Y8lhcT2oNrFBnDyMwglz2wxeXN6jaS91JGM5z7
	 Um5Q1kS6AgIO5+QhxMY7r0LJGL8eogjwE1+PqkErgShMJLy/7ci3ExtgJQoNEVny1tVnG
	 RXQyWBm0Bf8fuyi5+g7lOoKPJ9cxzaelQQv0d6fHsLFXKfNIlLAYIZw+l7xhqibxXkREb
	 5c5rIXS51OfvL82e0e5NnqUximX+EYRkzA/0V58I/oAW8lZFu8QehXBslKr4K5Dww5UoO
	 kvJaCtfzr1zglz9h0/vUjgHpN0Rv0TH4Q2ZDqs3a6+d8koTOnMxC8f3PBcANR8QjQSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rr1XUQ4h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A260B606A31D;
	Wed, 16 Dec 2026 17:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rr1XUQ4h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0248F1F00936;
	Wed, 16 Dec 2026 17:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442779;
	bh=DWQQrpGnQahs+PbAS/8CDegmAFcmyTbe+SJSy8+SKYM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rr1XUQ4hBWXMwP7rCt10KLIPwb2N7SLfdZ9fhwzkBb6Em6goS5ZDaZwhKWFDjkS/Q
	 4XrxTMU3c+s04P1l5yb6f5E+Xe/Id3zAlCZPwuvXu/YwNMrO7DE7C1hQDrHKNW4vcL
	 tvkq50CbgA0jyDE2zEzK9ZR5mJth1OehRmENF1Gk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Uri Dar <udar@nvidia.com>,
	Moshe Shemesh <moshe@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 120/631] net/mlx5: Enter error state on surprise removal
Date: Wed, 16 Dec 2026 15:44:56 +0100
Message-ID: <20261216145257.260013064@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 3ac8043f76dac..b6bf5056350f8 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/health.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/health.c
@@ -219,6 +219,18 @@ void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force)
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
index b4794606a1ac4..41f46dc8b1082 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/main.c
@@ -1982,6 +1982,7 @@ static void remove_one(struct pci_dev *pdev)
 	set_bit(MLX5_BREAK_FW_WAIT, &dev->intf_state);
 	mlx5_drain_fw_reset(dev);
 	mlx5_drain_health_wq(dev);
+	mlx5_health_enter_error_state_drained(dev);
 	mlx5_sriov_disable(pdev, false);
 	mlx5_uninit_one(dev);
 	mlx5_pci_close(dev);
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
index 562729cd95a87..d80e96391a054 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/mlx5_core.h
@@ -191,6 +191,7 @@ int mlx5_cmd_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_force_teardown_hca(struct mlx5_core_dev *dev);
 int mlx5_cmd_fast_teardown_hca(struct mlx5_core_dev *dev);
 void mlx5_enter_error_state(struct mlx5_core_dev *dev, bool force);
+void mlx5_health_enter_error_state_drained(struct mlx5_core_dev *dev);
 void mlx5_error_sw_reset(struct mlx5_core_dev *dev);
 u32 mlx5_health_check_fatal_sensors(struct mlx5_core_dev *dev);
 int mlx5_health_wait_pci_up(struct mlx5_core_dev *dev);
-- 
2.53.0



