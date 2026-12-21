Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870170;
	b=g+yLmseqSeZQat6fqYPwMvynlPp84No18wiVLFmhvXSAAZOOR1RUUVM+TSqrgg3Wmhz6
	 6p2tF9YFNsakVAqKZkravMGyh+i0gaC46TEHpTf466+sfWdQNDfX5P39WGctIAVe5Ch3l
	 y8BewBjkNT7smuckrelFSoB+vuVXtAuu46ZuzgIukk3LeT0RTkoCWvvL7szzvB4XfCbLe
	 7b/evDiH3WlDtg7xDtzvaMdh+jfg9ZZDDEif8mQb09Y1IL7ZMeq3Q7W07mHLtFTAUuX8i
	 f+NcmkdHeVobytLG9a1GPbXzPTYwKYpHBo3DStNWO/Tu8eHXiIbHGAGyy6nEDMwftrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870170;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AX75UXClhoTC2VfezO3Ya/uJPka/31QzTNUY4CQNipA=;
	b=BeXfhEKyJXjC3P9fkyn35pySGCxNjUe+9yNO6lcdBNfBZUADtlLHAm/TbH7iieVHwoBp
	 u+uxdVzLIQdKqS5IBZSwtVOw1itpU2vssrO7ynRkdxCH4+EC/M/7bKhPGqnVzHNotVTi6
	 2V8azQFH6cD6rvz5vk8jNhl9uZlyECokm61T0AZa2dkQurwAclXU0uX0HpHfbtJwGiFBl
	 HrSDcZOHsjtCY5ORJU61Kbo0ERUaQ+JT348lHL97VMkM8fmz13XAmekuAa1EQQRGgudUq
	 3kD3nXiG2aVAWlkXcpjIDAMZFAxd3P8EXQ7z8v6JvkAtyJya9adbwV7f7T9FBWTTBJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dk5yAeDj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51273606A31A;
	Mon, 21 Dec 2026 16:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dk5yAeDj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AED4C1F000D9;
	Mon, 21 Dec 2026 16:22:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870170;
	bh=AX75UXClhoTC2VfezO3Ya/uJPka/31QzTNUY4CQNipA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dk5yAeDjKlh4td4KwYEiudmxlydgv7X8FSfBYkCBIGF99nbuZlPAqReI10iKuhSsv
	 riF6jumrdoGgo5FGhEekNtndzdok/kEpeRxHC47kR8APsE92pq9Glhb7qz7ZSrbgdL
	 vu+sbPPXYnYdIGJM2/9RarbBICj1y3swYQn5apZw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gal Pressman <gal@nvidia.com>,
	Nimrod Oren <noren@nvidia.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 330/336] net/mlx5e: Fix XSK pool corruption when switching channels
Date: Mon, 21 Dec 2026 16:54:31 +0100
Message-ID: <20261221155111.060386754@linuxfoundation.org>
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

From: Gal Pressman <gal@nvidia.com>

commit ff1ee9cc8993b1e5cf6459108dba1576fee221d0 upstream.

When the device supports tis_tir_td_order, mlx5e_safe_switch_params()
closes the old channels only after the new ones are activated.  With an
AF_XDP socket bound, the old and the new channel hold an XSK RQ on the
same pool.

The old RQ returns its buffers to the pool while the new RQ is already
allocating from it. Since the pool is lockless and expects a single user
at a time, it gets out of sync.

Close the old XSK queues before activating the new channels, the rest of
the old channels can still be closed later.

The crash was hit by our regression tests, with a random sequence of
binding xdpsock to every queue and later changing the ring size.

This resolves the following call trace:
  BUG: kernel NULL pointer dereference, address: 0000000000000068
  RIP: 0010:mlx5e_free_rx_mpwqe+0x113/0x250 [mlx5_core]
  Call Trace:
   mlx5e_dealloc_rx_mpwqe+0x38/0xb0 [mlx5_core]
   mlx5e_free_rx_descs+0x126/0x170 [mlx5_core]
   mlx5e_close_rq+0x81/0xb0 [mlx5_core]
   mlx5e_close_channels+0x4b/0xa0 [mlx5_core]
   mlx5e_safe_switch_params+0x34d/0x3e0 [mlx5_core]
   mlx5e_xdp_set+0x287/0x3a0 [mlx5_core]
   dev_xdp_install+0x269/0x400

Fixes: 3b88a535a8e1 ("net/mlx5e: Defer channels closure to reduce interface down time")
Signed-off-by: Gal Pressman <gal@nvidia.com>
Reviewed-by: Nimrod Oren <noren@nvidia.com>
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261115072934.353341-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_main.c |   19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

--- a/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_main.c
@@ -3363,6 +3363,23 @@ static int mlx5e_switch_priv_params(stru
 	return 0;
 }
 
+/* The old and the new channel of the same index are bound to the same
+ * XSK pool, which is lockless and expects a single user at a time.
+ * Close the old XSK queues before the new ones are activated, even
+ * when the closure of the rest of the old channels is deferred.
+ */
+static void mlx5e_close_channels_xsk(struct mlx5e_channels *chs)
+{
+	int i;
+
+	for (i = 0; i < chs->num; i++) {
+		struct mlx5e_channel *c = chs->c[i];
+
+		if (test_bit(MLX5E_CHANNEL_STATE_XSK, c->state))
+			mlx5e_close_xsk(c);
+	}
+}
+
 static int mlx5e_switch_priv_channels(struct mlx5e_priv *priv,
 				      struct mlx5e_channels *old_chs,
 				      struct mlx5e_channels *new_chs,
@@ -3394,6 +3411,8 @@ static int mlx5e_switch_priv_channels(st
 	mlx5e_set_xdp_feature(priv);
 	if (!MLX5_CAP_GEN(priv->mdev, tis_tir_td_order))
 		mlx5e_close_channels(old_chs);
+	else
+		mlx5e_close_channels_xsk(old_chs);
 	priv->profile->update_rx(priv);
 
 	mlx5e_selq_apply(&priv->selq);


