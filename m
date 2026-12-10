Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916502;
	b=FUc7zx09ORKElybBEtDuzdyIs5t41mKuWYo2XrohCn5wrFO7T8skAUCh5lNUi5s0vSgI
	 9brQp5obrLypmffCunQvT0Q5kGDDKXXMaa2Gig/+P9NWqIG1GJF/tI/myRjRYuT7K4zCC
	 7ttx7I7fE29jOHxF7W2BGTTgCg8Yy3f8nq5+PTu3/2IVu7FDfWe3sVq8mvABRltkAf6BG
	 J9lfv6fc9euWqKAtRmc06d5fEliUwg6JuEUqh68xGaiqW0uSOGvvuU3FLkytXHOiLSurR
	 E4/EXTKJLLdtS1FtUOqvp68P5qGz88fMBzryxpU/LLu7hYU4sy9L4KnY4YQCuCQw5Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tkirqwMsttiYjhok1yvj6Ik5ySDQsTmnDWwPSjZftd8=;
	b=FqFsWdjLvcQaEJTBNigpfC0w/ugpv+xn7ahNT7LYSFyZlH42PSxm5ko3gk4ORrUtKUb0
	 eK0nSoWmceQXtIxW3ZJEE1n+RmYZDOqsjffqya+WDEmYiDumNl9ThlsL0v4Geod/k6b3E
	 Q9/TfFl5aQ43ODbtty0F78RTUULucbXOcPd0DY1KIcT8KZg/XGSa560JfBaytCxCg2Etb
	 buPH63FG+wfpnF6SephWO0uwQgdHsriswC/tVCEu2qps6L4tGGlMds1bfHPLF+sBsrBbA
	 ZuPhi+ouc//eQ2vLX22/b2WjppW8AKB2PEnkIum9qRQ8L6cfcKketJCzHUlhGdp7kiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="A/6VAt1x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF07606A31D;
	Thu, 10 Dec 2026 15:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A/6VAt1x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 494E01F00A06;
	Thu, 10 Dec 2026 15:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916501;
	bh=tkirqwMsttiYjhok1yvj6Ik5ySDQsTmnDWwPSjZftd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A/6VAt1xQR7vLoGmU3WVCcH5xJFZKorJmgjtMUpxmR1oZkiA2PA2wGktkQzlECjgN
	 UkAGjQdBc18+nYzqgLscONspb+YZon65jMx4go+F5iZorhqZYsfYLPlZyx7wGNoaOD
	 TEtju/uvkrbXhLbZV6PNze374qymsvCOWiOu/XGs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Gal Pressman <gal@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 349/502] net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state
Date: Thu, 10 Dec 2026 14:38:17 +0100
Message-ID: <20261210134032.425285725@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Tariq Toukan <tariqt@nvidia.com>

[ Upstream commit e421df3c838692c0c3503768ec3c9183f6df77aa ]

HW-GRO (SHAMPO) sessions are not terminated by HW when the kTLS RX
offload indication in the CQE changes. The driver applies the offload
metadata of the first packet in the session only, so ciphertext and
plaintext can end up in the same skb under a single skb->decrypted
indication, and resync requests carried by non-first packets are lost.

Do not merge a CQE whose decryption state differs from skb->decrypted,
which the first packet of the session sets. Never merge a CQE that
carries a resync request or a TLS error, so that each of them starts a
session and is handled.

The failure was reproduced on ConnectX-7 with HW GRO and kTLS RX offload
on and 0.3% loss added by netem on the sender's egress: TlsDecryptError
increased and the receiving sockets failed with EBADMSG. With this
patch, TlsDecryptError stays 0.

Fixes: 92552d3abd32 ("net/mlx5e: HW_GRO cqe handler implementation")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Reviewed-by: Gal Pressman <gal@nvidia.com>
Reviewed-by: Cosmin Ratiu <cratiu@nvidia.com>
Link: https://patch.msgid.link/20261118144042.1916204-1-tariqt@nvidia.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Moved the TLS check from the SHAMPO merge helper into the receive handler, where it uses skb->decrypted directly. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 5df1ec397ddac..566188bf3c63a 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2383,6 +2383,18 @@ static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cq
 
 	stats->gro_match_packets += match;
 
+#ifdef CONFIG_MLX5_EN_TLS
+	if (*skb && match) {
+		u8 tls_offload = get_cqe_tls_offload(cqe);
+
+		/* Only the first CQE sets skb->decrypted and handles TLS
+		 * resync requests and errors.
+		 */
+		if (unlikely(tls_offload > CQE_TLS_OFFLOAD_DECRYPTED) ||
+		    (tls_offload == CQE_TLS_OFFLOAD_DECRYPTED) != (*skb)->decrypted)
+			match = false;
+	}
+#endif
 	if (*skb && (!match || !(mlx5e_hw_gro_skb_has_enough_space(*skb, data_bcnt)))) {
 		match = false;
 		mlx5e_shampo_flush_skb(rq, cqe, match);
-- 
2.53.0



