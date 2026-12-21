Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869980;
	b=D2YZRDU+WgkVP788INmF+yQA9akGoq6QmJjDDgF8IEu18CG5rTnlfmIKydWwqJVf/ERw
	 cT5l25hpJAcqtLqrzQEI8CAIKUj9hhjzPk8im+AKUjBVhKBCzNufYmLhxWe3VxlS5aIG7
	 FMrEsuDVe49MqbpvbHJOoYTgT/y1RqfxJ86AS54ZsqycvUDY3Ozb6ThivBmwzqAipuxqU
	 5pUQELmi9wu+628DUSjhbLr2RgVMBlFVctTs57t89D/nEGYs4D17ubfuwvarNOfs6w3gx
	 +dMaiu7sC7db0hWQrUiWGHyOu4LeYjU25DLCRHQTUGNUbFOXr3BBg9a13w4nBsWlDJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869980;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vYubAj8cjE77/hp7WJa8CC1HveRalY05nE4GS9/opZc=;
	b=MFumVgDaQ7JxhLnW1BMHML7oHEXpKPvpCE4Gj6cd5yl0au2n3VoznsBSXLCql19FFkTx
	 pt1j4bF4k1KHGQTxJHWiTUyNwdT1vPL1rSoSJbqK71+fcCqyQGx36tsV2g37V8hMt3QsR
	 8JgKt3Kc8ITF1CTCg0n1x5p0hJjBHvnrThlmImhU3tIFgs04TUd2c6kSRinm0od1vBmBg
	 I6gHmhX2nfbz9ck6YifhWVAzH2TG3Dg4uZt5Xh8USphP0vB2+HltkQEPXZluN2RwftWOy
	 j30d35wlqI0Q73zdPOvcM8J2K7TfCwOzYU2ntkXK/6bbszBIl+ZolKQkdYeZ1Td0cSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lCOruR1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18BE3606A31A;
	Mon, 21 Dec 2026 16:19:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lCOruR1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 799A11F000D9;
	Mon, 21 Dec 2026 16:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869979;
	bh=vYubAj8cjE77/hp7WJa8CC1HveRalY05nE4GS9/opZc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lCOruR1lhdvbTyMswulc7biM8vkZI3fA6TO5pC3c/m2qJLw+a2hBlHrHP+QL9Xbsh
	 3BZEmvpG4EEJ+dldXa8HbHu3aqNW2+mABgMqs2g2aQ+EKIVcFCtHpmIzdTIyoo6Oi/
	 jfWMOyBABNkRH2AR1NvLGlBGowwJplX0RirzFI9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 252/336] net/mlx5e: Defer channels closure to reduce interface down time
Date: Mon, 21 Dec 2026 16:53:13 +0100
Message-ID: <20261221155109.228498072@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Tariq Toukan <tariqt@nvidia.com>

[ Upstream commit 3b88a535a8e10d83335f04c60aafbdfd37146a01 ]

Cap bit tis_tir_td_order=1 indicates that an old firmware requirement /
limitation no longer exists. When unset, the latency of several firmware
commands significantly increases with the presence of high number of
co-existing channels (both old and new sets). Hence, we used to close
unneeded old channels before invoking those firmware commands.

Today, on capable devices, this is no longer the case. Minimize the
interface down time by deferring the old channels closure, after the
activation of the new ones.

Perf numbers:
Measured the number of dropped packets in a simple ping flood test,
during a configuration change operation, that switches the number of
channels from 247 to 248.

Before: 71 packets lost
After:  15 packets lost, ~80% saving.

Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/1761831159-1013140-8-git-send-email-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: eb71efcafb3c ("net/mlx5e: Hold netdev instance lock for XDP features on profile change")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
index 48c3c9ab97491..589a8d00fc564 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3390,7 +3390,8 @@ static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 		}
 	}
 
-	mlx5e_close_channels(old_chs);
+	if (!MLX5_CAP_GEN(priv->mdev, tis_tir_td_order))
+		mlx5e_close_channels(old_chs);
 	priv->profile->update_rx(priv);
 
 	mlx5e_selq_apply(&priv->selq);
@@ -3438,6 +3439,9 @@ int mlx5e_safe_switch_params(struct mlx5e_priv *priv,
 	if (err)
 		goto err_close;
 
+	if (MLX5_CAP_GEN(priv->mdev, tis_tir_td_order))
+		mlx5e_close_channels(old_chs);
+
 	kfree(new_chs);
 	kfree(old_chs);
 	return 0;
-- 
2.53.0



