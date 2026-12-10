Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917634;
	b=c7mnsUGiURYtt01g2MMcEdY4OVY7gWl0JmbMxfZv/nZo9xAuM+9FVM/6xuD6/MJBTLvQ
	 4KNQXcgTtWj4LpdNnoWQTwdp3PFHwhIPGJiYhISkwX66PoqdLEIbNlnRmiWoflFSMWUfC
	 NgEWvlExOxAAV0km7EZL610jva5Q4ZxovkK94dp/vYbGRG078cloTefoMF5YMpRrhtWUA
	 WRWzk0RE2koG3QTWVIvWav7WnX8QhTxONicT4YjpS3TXu1tOls8O7tlwjAyZ0AcbxHoHJ
	 aw+SS8qsFcFndxdDkQNoAMWd95LHKJmBmE22MIBnWP4jZBOuZuIXW3jH6yMxGnn+xrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AkSInwEtNJ9UDBSiHrFZYg2bqcx6car5QZjrztTxCJw=;
	b=1cG0omSM8FNzp3KLLY7YnDdof+SxA0ZCkgC5WVcNbvJyPOGvd8GPARYzgZIYJPaeK9fU
	 FIT4+B59rBcC4ApYjLI1cGgjI+1esW7/otwYktd9J3ylcoTvhF1U5STfNr3xDqzkKxeTF
	 U7YPqjiFsGDC7todoUte/k/1R4YcbEvEp7mhsiWN7XAxopoAsl1SuCYo2clGSgvMmXY+N
	 Z7XVTWUCl7QDiszEFXrf+lk2+MArJ/1PlZSt2CULcOgjPLmgG2tjMx5hjNPjxW9oebJVw
	 l9woxd4Mr4QzTqf44FceTyXht2UqcGiH4Mxf0b+BunwxJDnlQOD1dyDr83cpY/518Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRB0mlPB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53920606A33B;
	Thu, 10 Dec 2026 15:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MRB0mlPB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6527B1F00A1F;
	Thu, 10 Dec 2026 15:47:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917633;
	bh=AkSInwEtNJ9UDBSiHrFZYg2bqcx6car5QZjrztTxCJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MRB0mlPBki84lfKXFV+oBAZIlcnB4WBv07MtV7MCcRw3nuSgJE1raOzxOX2PliL73
	 SQes3RiCp/s6kgKb3A48oC1VyuZk0egQNF+4lEe1bNtBJdllse6gavuidwmM4P6tTS
	 dTjMkNpquebeD/oW/T7yUd/HxsGnpqz+fL545oXk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Gal Pressman <gal@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 298/443] net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state
Date: Thu, 10 Dec 2026 14:38:21 +0100
Message-ID: <20261210134028.029255337@linuxfoundation.org>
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
[ sashal: Adapted the merge check to the older condition by calling the kTLS helper directly in en_rx.c, dropping the PSP wrapper hunk, and using skb->decrypted instead of skb_is_decrypted(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../mellanox/mlx5/core/en_accel/ktls_txrx.h   | 21 +++++++++++++++++++
 .../net/ethernet/mellanox/mlx5/core/en_rx.c   |  3 ++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
index 2dd78dd4ad65b..530967b3c13a3 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_accel/ktls_txrx.h
@@ -60,6 +60,21 @@ mlx5e_ktls_handle_tx_wqe(struct mlx5_wqe_ctrl_seg *cseg,
 {
 	cseg->tis_tir_num = cpu_to_be32(state->tls_tisn << 8);
 }
+
+/* The first CQE of a HW-GRO session sets skb->decrypted. A resync request or
+ * a TLS error is handled on the first CQE only, so it starts a new session.
+ */
+static inline bool
+mlx5e_ktls_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
+{
+	u8 tls_offload = get_cqe_tls_offload(cqe);
+
+	if (unlikely(tls_offload > CQE_TLS_OFFLOAD_DECRYPTED))
+		return false;
+
+	return (tls_offload == CQE_TLS_OFFLOAD_DECRYPTED) ==
+	       skb->decrypted;
+}
 #else
 static inline bool
 mlx5e_ktls_tx_try_handle_resync_dump_comp(struct mlx5e_txqsq *sq,
@@ -93,6 +108,12 @@ static inline void mlx5e_ktls_handle_rx_skb(struct mlx5e_rq *rq,
 					    u32 *cqe_bcnt)
 {
 }
+
+static inline bool
+mlx5e_ktls_shampo_can_merge(struct sk_buff *skb, struct mlx5_cqe64 *cqe)
+{
+	return true;
+}
 #endif /* CONFIG_MLX5_EN_TLS */
 
 #endif /* __MLX5E_TLS_TXRX_H__ */
diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 346db86c59483..62ee74de76b33 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2113,7 +2113,8 @@ static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cq
 
 	stats->gro_match_packets += match;
 
-	if (*skb && (!match || !(mlx5e_hw_gro_skb_has_enough_space(*skb, data_bcnt)))) {
+	if (*skb && (!match || !(mlx5e_hw_gro_skb_has_enough_space(*skb, data_bcnt) &&
+				 mlx5e_ktls_shampo_can_merge(*skb, cqe)))) {
 		match = false;
 		mlx5e_shampo_flush_skb(rq, cqe, match);
 	}
-- 
2.53.0



