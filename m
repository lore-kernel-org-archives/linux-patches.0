Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917298;
	b=F0ryh4AnHaRZgCAIJObaAapgOgyNqHX9BV7VdA+NVGn4lhrCy/MBL3iJzu7O7hi/2M3R
	 EFucfE08hXdyOReDh5zCQ6ZsU3mcfKug4Jds1tjKrtV0S+ksb7QZZWaDGj5uw2qapktWh
	 xEWGZ8sHrjQeTX+V9MIOkr4e+5lbvWgdTGpIVrQ99uMihkkTtcf63gn7atGUB8nmk6rPi
	 cDcliqc/ImcW8S8X3lGxc23cUGizhdSknGxRMGpV4w7b95RR/16AMZZWYKwcQ8adjfLWa
	 Zev1EY2XSaDkfB0k7AmAu6FhgDCPdwGH78SwdqULo8YThLD3K6f6KGqpdZlsi/cfhtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j2/tq88ecU9q5NIt18UoIDhyE8WXi9+RK94DoD2BsH0=;
	b=w5Ui0Qr4Q7qj9H3tt9TtziH9W7xeX+EJSgJeg8xzfVmvuBnyeyYAfw/sLIG99NnYhffl
	 8dj7o4I8KXngN6Dd378zhooHMmgFjLzkxetTU0PkXvSfb+2gysQZc1IoE97nObTk8fCDj
	 5QndQaIhhkbXb+SZeC0P2kZaM0P4FMDnGW2IErl5VIbagS3W3t9sl5xlSpFH+bJVf9mxU
	 AOu+d5x57U5FkPBSrR5Ovl5SU6ChoiRDQhsEJXKsd18S0rdhTaR9nBJ8DOLpVE3Fd1klq
	 J3uzhKpTY0zlgohHXLoz18490ExHW9HXlx/rftCMwW0SmFOFf5d3zJiJzLWOy4n3INw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2RZwNqqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E40606A327;
	Thu, 10 Dec 2026 15:41:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2RZwNqqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3A491F00936;
	Thu, 10 Dec 2026 15:41:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917298;
	bh=j2/tq88ecU9q5NIt18UoIDhyE8WXi9+RK94DoD2BsH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2RZwNqqIvRN3Belv3uifEQA5s4ZcxEkDyMzNr2/E81AOniRRG8UbgIWZljQrvB/6L
	 zFaYuTX+EmxiXiHCpp9DSCMlUEY5GX/alUNcrhDe4KRxAhSuYiO+QPssg9QGAlrfpg
	 5wppZMlRmfpMHLS1/kd1fv4shhGiHfv9Dx2g0irU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Amir Tzin <amirtz@nvidia.com>,
	Shay Drori <shayd@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 179/443] net/mlx5: Fix left shift overflow calculating sf_bar_length
Date: Thu, 10 Dec 2026 14:36:22 +0100
Message-ID: <20261210134024.848691752@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index dfa1dbe0170df..f7e952302fa6d 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/sf/dev/dev.c
@@ -302,7 +302,7 @@ void mlx5_sf_dev_table_create(struct mlx5_core_dev *dev)
 
 	table->nb.notifier_call = mlx5_sf_dev_state_change_handler;
 	table->dev = dev;
-	table->sf_bar_length = 1 << (MLX5_CAP_GEN(dev, log_min_sf_size) + 12);
+	table->sf_bar_length = BIT_ULL(MLX5_CAP_GEN(dev, log_min_sf_size) + 12);
 	table->base_address = pci_resource_start(dev->pdev, 2);
 	xa_init(&table->devices);
 	mutex_init(&table->table_lock);
-- 
2.53.0



