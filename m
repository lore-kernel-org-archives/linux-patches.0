Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914915;
	b=fImasgvHUuQE0k8TASN9KvpTfErxrTT7podI7C2L3i+rKUAQhJbDDT6VpWD9WUrBUtY5
	 /O30rruzFuzmFGuhXU5jgi8OT6zypeEiQt9quYJGu3ivIovgg2/qj5Cbnmj4HWzs08iqy
	 ghtSLgA7b2XCueVZuqPQdlPG8/HSmt5kYc+nxLdQQvbNR2VhHjlyomqaKEciCAOs/gKOX
	 KSLyjwaBVVY7thOGI2TW70zP6VCkULs10U4MNo4kiPkE9mpn3ly7jqP+zBuK8tZAYYX7r
	 cTAhp2M7Vdo0By9oBf7KuhlxzG+tFSngM27oGCXSaOxDhCi5ZPgPoBWsXxfoW9FHFhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8VxwM1Gr+xCfKJ5wqylomtQHnlKtpEVgGl4xQb2HDc=;
	b=ZQW8h1+3wOd7GpRSUHSxq1Gh4ATuW+EnRZSyHvo9GVMp7MIFlZfHVpYeeL6Ee+JvvZkX
	 IdEtOGWp3Kw6yUmVAL8cWEwX4O84eWAqDxWT7zFcxuIVeUXJOKiDvFwz5dv2Eh1S94x27
	 aO6juKULNJ75H8pdYfwdlxvJ4XA3FORr6G5Oj/aug93kR5tudtmq/v3Quw2JvSOz+5Ghs
	 TMfANfUDvCXcbakAsqBTp6zc3wxntzX6z92yPc5fMSfvcZxtZ1QCjuqLueNFoeAzy8nzz
	 VYr8e9OAdCz4GmrJY9XKPCtwWQUiYl3pZgzuUqNmoO7grGK4gBlT/ODfjVMkLqpfG/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y6cp4XC3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D760606A6BB;
	Thu, 10 Dec 2026 15:01:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y6cp4XC3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A9091F0092B;
	Thu, 10 Dec 2026 15:01:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914915;
	bh=X8VxwM1Gr+xCfKJ5wqylomtQHnlKtpEVgGl4xQb2HDc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y6cp4XC342vzbusa+rJ38/EbkglT9PFU3XVuW66BDqpSkn0apgQ8e48oEzWRUtfNa
	 uHLqi5qM0DR9H0dL3jhbnlYZQTiV1N+oLaJ/zODZC8bfFnzsku204EvAZl7uHkB0qt
	 ifOKcrsky6I76G14XxvklhvWPIOwNN0gsrY087Is=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	Gal Pressman <gal@nvidia.com>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 430/592] net/mlx5e: SHAMPO: Do not merge packets with different kTLS RX state
Date: Thu, 10 Dec 2026 14:38:21 +0100
Message-ID: <20261210134043.166003278@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Placed the kTLS check directly in the receive handler because the upstream SHAMPO merge helper is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_rx.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
index 71f0519be09de..14a2de70b31cf 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_rx.c
@@ -2368,6 +2368,16 @@ static void mlx5e_handle_rx_cqe_mpwrq_shampo(struct mlx5e_rq *rq, struct mlx5_cq
 		flush = true;
 	}
 
+	if (IS_ENABLED(CONFIG_MLX5_EN_TLS) && *skb) {
+		u8 tls_offload = get_cqe_tls_offload(cqe);
+		bool decrypted = tls_offload == CQE_TLS_OFFLOAD_DECRYPTED;
+
+		/* The first CQE sets skb->decrypted and handles resync and TLS errors. */
+		if (unlikely(tls_offload > CQE_TLS_OFFLOAD_DECRYPTED) ||
+		    decrypted != skb_is_decrypted(*skb))
+			match = false;
+	}
+
 	if (*skb &&
 	    !(match && mlx5e_hw_gro_skb_has_enough_space(*skb, data_bcnt,
 							 page_size))) {
-- 
2.53.0



