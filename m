Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870165;
	b=THEjvB44UuL+naDdEISCxe8OE7nsSKzQZ9bvgRTZFUc/ApudjSRc9FU9hwtdSCWTD7N0
	 kw6sPwHP0KI8fQWd0xS2ACS7R4M71WxAhrLdFBELohaovdd/8pHdiVEUdFTpQ8zG2c1Wq
	 1fcm1us1yX8GcTEf8lMPDWSlna7zsiFd+YL/E6/qaYjyfHO8i3DVxIPdPLDsKT6vCm0Ne
	 PIKK1ZkbvN7L3S5ePSG8V7Lz3CFXbCUB0F0xBmMl+5w0T5PjCKAZxzQ78zTgl0kuwFRl0
	 hS9x0YPhcBhFi2riOsOxiJauYa+kwV9g1EpZ9xL5U9IBEQeJQYXx3jt6MthBjBEY0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K1hF3FRR+d9RQrbq+sV+H8c7tufW5TzjxKuG9eO8Uqo=;
	b=TqiNX63PTwz/5xVhlz7jFGNucUprXTupghBp7iggGQaJeQAuNPowo3HDV+48wav+nLMf
	 RI7hZdwEOQCBM3drYH2QfjBCCTqcwC+GM0wK79ssdnv/dE6PaUrD27Y697+YRj6+If81u
	 mUHqEmlbw71P/WtypiCa3S88lvISCB2u+phuWZBQO2zwnmHdDijDVKJnWgr3AwJ6nD5Yz
	 rqyHuVGberPnMQ/N+Izka0W/XJWnHJetibSoSTU/RCiR7K60H3rIr+bnh17z9whgEuR0a
	 H/l6oy+Qn8bhYvJOz/aD1Dc6F9BlhdrwAbcB4TQKQKnKrlirM65xeiXQAcF98XXwoCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jVjlliiX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4475F606A31A;
	Mon, 21 Dec 2026 16:22:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jVjlliiX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5B7D1F000D9;
	Mon, 21 Dec 2026 16:22:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870165;
	bh=K1hF3FRR+d9RQrbq+sV+H8c7tufW5TzjxKuG9eO8Uqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jVjlliiX/RJ3rwXQHsERgzfQMHAGX8W551DtPrct11/Pk3s5DV5zxSi7s7RvQL68h
	 biVzoI61CyZlCiImu37GrmySLEtChu+SRG62ud+x7gjdGgcEOqdvHcjVZ/R+gkyIAL
	 qXeOdCK0Y07Vosk02Gk+yLG3aBvpOhbaIjCIZGo8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tariq Toukan <tariqt@nvidia.com>,
	William Tu <witu@nvidia.com>,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 328/336] net/mlx5e: Do not update BQL of old txqs during channel reconfiguration
Date: Mon, 21 Dec 2026 16:54:29 +0100
Message-ID: <20261221155111.014841481@linuxfoundation.org>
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

commit c8591decd9dbf395cb8ae398e70b0438fdd24aee upstream.

During channel reconfiguration (e.g., ethtool private flags changes),
the driver can trigger a kernel BUG_ON in dql_completed() with the error
"kernel BUG at lib/dynamic_queue_limits.c:99".

The issue occurs in the following sequence:

During mlx5e_safe_switch_params(), old channels are deactivated via
mlx5e_deactivate_txqsq(). New channels are created and activated, taking
ownership of the netdev_queues and their BQL state.

When old channels are closed via mlx5e_close_txqsq(), there may be
pending TX descriptors (sq->cc != sq->pc) that were in-flight during the
deactivation.

mlx5e_free_txqsq_descs() frees these pending descriptors and attempts to
complete them via netdev_tx_completed_queue().

However, the BQL state (dql->num_queued and dql->num_completed) have
been reset in mlx5e_activate_txqsq and belong to the new queue owner,
leading to dql->num_queued - dql->num_completed < nbytes.

This triggers BUG_ON(count > num_queued - num_completed) in
dql_completed().

Fixes: 3b88a535a8e1 ("net/mlx5e: Defer channels closure to reduce interface down time")
Signed-off-by: Tariq Toukan <tariqt@nvidia.com>
Signed-off-by: William Tu <witu@nvidia.com>
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Link: https://patch.msgid.link/1765284977-1363052-9-git-send-email-tariqt@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
@@ -914,7 +914,11 @@ void mlx5e_free_txqsq_descs(struct mlx5e
 	sq->dma_fifo_cc = dma_fifo_cc;
 	sq->cc = sqcc;
 
-	netdev_tx_completed_queue(sq->txq, npkts, nbytes);
+	/* Do not update BQL for TXQs that got replaced by new active ones, as
+	 * netdev_tx_reset_queue() is called for them in mlx5e_activate_txqsq().
+	 */
+	if (sq == sq->priv->txq2sq[sq->txq_ix])
+		netdev_tx_completed_queue(sq->txq, npkts, nbytes);
 }
 
 #ifdef CONFIG_MLX5_CORE_IPOIB


