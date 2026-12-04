Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385416;
	b=nPuo0BacfU+GpxMznOAlBiJqhsRRqURt2LZ9UcANlwi+xqANwFENUySBo2siAWd+phXl
	 DSv5Ec5FmlMqInW7CVVgUFehZoBzGUC5n4/ze8rtdl4OvTahhRjvIYDIOU0JRz3++KIWv
	 afrKOKfFzT7qRGoxv6DvWWyv49Ce0F8Ghi1ETP6przwgMGYR5S8F+29xlQlTLSkB29oz8
	 ObOTrMuaklp07fMq7YuuVxR2NQPz03SRCAMDpLPzQZ042V8Pryl+6E3cyB/RaC6XsxZXe
	 PQ2pn6AYldqJogfoCvypq53crYlNiTrHG63Jn0st5FXK2A43u2JO1YD6SoZm70m3h3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ny3oi2ZXkfzuTXjPaD1mT4nBMla4R5KBeSRSBvNKYvs=;
	b=LlRLDGQuaFCh5gazaht2sFmeBZu2GDT5kpcZvQV6NLpIJOfqVvPiqgRI6U6rHd8nGwMs
	 ncIhsS4AdMhB8Np4ixlQhQQjmwrNz9jM6kW+YAFTcg9az/11DxjR2hckdZna5H/H3bzPv
	 YoBJbM6yiDpXelPplGn9+MPntkK8Ku3w9qkhGsKTztSOJqdoHem1pY/O3/38RjNNyYmYT
	 XSvhnfJtNMHllR1285jFkO0aCBAloo+t/vpM+cwkkBZSfjg9oL1oscl+iGzM1IsRGLLIw
	 0P97Y+4UWqt6DBgc7QHyWqAspgDGUkxH7Lo2mfG8MdnLnJOEUzOu0gKLnYGIyuJnsvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FcjiuPje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56438606A322;
	Fri,  4 Dec 2026 11:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FcjiuPje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61DD01F00897;
	Fri,  4 Dec 2026 11:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385415;
	bh=Ny3oi2ZXkfzuTXjPaD1mT4nBMla4R5KBeSRSBvNKYvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FcjiuPje75JnuVcYMuGXZQGJa7YYqxLxnuH7M/sU7Sb/WvBQL5aCXw21AFRN7T/7w
	 KtXDAPLd7q2v09RCD4uILmAtLOZcG9IYi+qeZoyFEgOR09QV/H0C4PEotmRT+wO9v4
	 jVm4MZEwHcCKwAJiOdKobw1SnK5i4+ifZaxVSqZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jiabin Deng <dengjiabin2023@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 0507/1167] net/mlx5e: SHAMPO, Disable end padding when relaxed ordering is supported
Date: Fri,  4 Dec 2026 18:58:54 +0900
Message-ID: <20261204100715.270294148@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Jiabin Deng <dengjiabin2023@gmail.com>

commit 68c183619f24982a635930697bf8e148f2d78f71 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/params.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/params.c
@@ -941,10 +941,11 @@ static void mlx5e_build_rx_cq_param(stru
 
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
 


