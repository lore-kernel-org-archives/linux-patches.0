Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388693;
	b=e0kzCyH6RygAwgq+XTkcpYzeYydRVU84JPcQ2VUuW11+NxnSDKaChvVtLncwkdDD5BLR
	 S/rOD7Lif9F8d8GKfStribvkX05YeMFEzny5wA5JeRvHHZyVvLlRFFSxv0s/AKKhfMV7G
	 zQmOkgq5Y7XrmYrpGDFsGbvB5bRC8E6/g0uZrSlx4wW+vr31892MFVxGkxdwCh74W9v4a
	 pPBXsrG3wAYAfqglYNrv3/kPXg86D18WEGtAw5P9sXMxjjm/prGO7tgIn9V4TH2xPgWIs
	 BiUvOJUQoiAfJiXwXr0e9ytwOg/cUEfNDU4QPCtxQR5HLkqQk6y16b4G34rLwT2nXoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388693;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C+q7Fwqm7Qr59mSuUVIKKJHOvuO9Yti4RC+zyyAGfXw=;
	b=Cj/XN5hs0nN3bQu1XN35/3bPGHXLdBYZ3aP8pBxGEKxTfHNw4Wo+fo0XAXlqF0LMCFpL
	 ouSt1UcIz7EbtgdQTaszgDBl0sG7KtD/G3x66y4KPoJNRaBIKR4YN2CcGLYRrCY6Qp1sL
	 FjtCUq5rUIiJ6xSaugKz7u4pmf5UOaIVBwn4dKAJ5rhXA4sJrtLYFeiv5IT3Q57jonTUJ
	 iouHRBJJJ7W33uU6ZCqbph0ByhTJ7DN8WHPgxH5NzKiIMh/8fP9VmP1MCvg5vM/mrYAdr
	 ylTbQBEDsnyZuXxfpLQtF/yERf2YwCIOCPbTUvmu1agWl5HFE9kwM4d2vMqAhaE0zMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ubyW4nXg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C408A606A330;
	Fri,  4 Dec 2026 12:51:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ubyW4nXg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B28C1F00A05;
	Fri,  4 Dec 2026 12:51:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388693;
	bh=C+q7Fwqm7Qr59mSuUVIKKJHOvuO9Yti4RC+zyyAGfXw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ubyW4nXg42gtx5jUmTQuXu57tQLNA7fD9pRtVYtlwXYmIZdmNkxy/nDhdR5mgXhuz
	 PjYrEHugC5q07KY4gpkryMGYc4Wuxu+d/zWTT+YJ/RXx5jhj7YT4UwbGJctJyseIXI
	 7Lx7emWdYeZgJEmXCnuwDhO1deB8UUUAdGc0cUxI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jiabin Deng <dengjiabin2023@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0667/1059] net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported
Date: Fri,  4 Dec 2026 19:03:18 +0900
Message-ID: <20261204100701.307225927@linuxfoundation.org>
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

From: Jiabin Deng <dengjiabin2023@gmail.com>

[ Upstream commit 68c183619f24982a635930697bf8e148f2d78f71 ]

When SHAMPO and relaxed ordering writes are enabled, aligned RQ end
padding can corrupt received TCP data. Due to reordering, alignment
padding written at the end of one packet can overwrite data from the
next packet.

The current RQ end padding selection avoids alignment padding for LRO,
but not for SHAMPO. Extend the condition to SHAMPO to prevent this
corruption.

The issue was observed in a two-host test using a BlueField-3 NIC and
an NVIDIA H20 GPU. In the original test with MTU 1500, 354 of 400
transfers contained corrupted data before the fix. After applying this
change, all 400 transfers across eight message sizes from 32 KiB to
4 MiB, with 50 transfers per size, completed successfully, with no
incorrect bytes or corrupted intervals.

Fixes: e5ca8fb08ab2 ("net/mlx5e: Add control path for SHAMPO feature")
Closes: https://lore.kernel.org/r/CAFxp=AY2cVRQrZvB9WNnigbsobuw11NMG-cagHx0_V+ur2ToFw@mail.gmail.com
Link: https://lore.kernel.org/r/atZKOtjrb9HKSNHF@dtatulea-c5.nvidia.com
Suggested-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Cc: stable@vger.kernel.org
Signed-off-by: Jiabin Deng <dengjiabin2023@gmail.com>
Link: https://patch.msgid.link/20261110035723.26587-1-dengjiabin2023@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/params.c b/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
index 1b109a8499f2d..b8d5dd737920a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
@@ -867,10 +867,11 @@ static void mlx5e_build_rx_cq_param(struct mlx5_core_dev *mdev,
 
 static u8 rq_end_pad_mode(struct mlx5_core_dev *mdev, struct mlx5e_params *params)
 {
-	bool lro_en = params->packet_merge.type == MLX5E_PACKET_MERGE_LRO;
+	bool no_pad = params->packet_merge.type == MLX5E_PACKET_MERGE_LRO ||
+		      params->packet_merge.type == MLX5E_PACKET_MERGE_SHAMPO;
 	bool ro = MLX5_CAP_GEN(mdev, relaxed_ordering_write);
 
-	return ro && lro_en ?
+	return ro && no_pad ?
 		MLX5_WQ_END_PAD_MODE_NONE : MLX5_WQ_END_PAD_MODE_ALIGN;
 }
 
-- 
2.53.0



