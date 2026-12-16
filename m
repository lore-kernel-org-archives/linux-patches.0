Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439434;
	b=FfivjzQOkox8YvP2NUE9/HXfCPWOxH7ydCBvLq4y1Z92ord5XCcLtzf6M5CT5c9AvCb0
	 45nqrHzuDJaymq9CAsvA4bB+IvM9hAshLsia7VHjSeTmc8WUVYVU984yv3sIVPw/UUfp5
	 LwYYjat0Zp75qXXg0y2MUzNYonwR6MX7Yn4MlRIx/tBvoJqDVrqdxeSq9X+FkNFdS6rvB
	 UaYeJNjDfLJCT5LHg/8XXJMzh/nVoARcdvNIiC83wvJDq9Y1zMaMInrW+29tNVgsr+12Y
	 cMpzwMqndkilE0eXG8ANv8yLiFGoSlc3GHTrsLJkI4OyDi/J/V24/0tV087BW/oQSzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439434;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9EkaHGXawNMzPmTCZBYPb+ptHZQU2VG+yXoA/teAwYU=;
	b=3xfjoQft/fA6yY3dArdK1xhXJ2SGEfyNlB91YkHr9Uf5u3GWB69jpmKVJaHxmEgOi6Sv
	 fLBqlPMIigfJWUzLKRNbjRHpfT/0pr85m1ttEAKtVrxHR6dplvDNjH4zXXh4yMdaGdCK+
	 kf63aaLVJTDBtxNgt/rEagh47MR/Ap4/qQCaS2pryf5E0ybG5T3EUb0pSg3htCUHCRMhq
	 aen2oHA7WQdYp5uZp0nRGS/bVuHSeHE+cw/vt7ebC95CuxiAXD5qF/PEgCEz/7r/ZLOWM
	 2XoBDZHp+VfN+1+YztTcnYrSbF00MKbn2VcMlFu+q34npOZWan1yUHOsEO6rivjWeOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d40yWgKu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8671606A31D;
	Wed, 16 Dec 2026 16:43:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d40yWgKu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0FEEB1F00936;
	Wed, 16 Dec 2026 16:43:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439434;
	bh=9EkaHGXawNMzPmTCZBYPb+ptHZQU2VG+yXoA/teAwYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d40yWgKulcVaB+Az6gHBtKvONPcraL1eS38hwzcWeTh3nePh6i1gK0MKckk2i6y3G
	 4Bn25Q1n7E4RWvh+VI9KUwQuBhdCwr2ztzgiSeSY1GPvn2CMweTagfB8vUYdKY2peQ
	 T+ldltLGUFVQiz6UlxzY4GtM3TZOtJNqRUbq1t5o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Todd Freed <toddfreed@meta.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 696/986] net/mlx5e: ring the tx doorbell when an accel offload drops a packet
Date: Wed, 16 Dec 2026 15:49:15 +0100
Message-ID: <20261216145345.593065569@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Todd Freed <toddfreed@meta.com>

commit bfc41dd2f61c24a880d3088ff2e2cc64469cbc32 upstream.

When mlx5e_accel_tx_begin() drops the skb, e.g. because PSP can't
encapsulate it, mlx5e_xmit() returns without posting anything. The skbs
before it in a bulk dequeue may have been posted with xmit_more, which
defers the doorbell to the next one, and an MPWQE session may be open.
The device then doesn't see them until the next transmit on that SQ, and
since the queue isn't stopped, the TX watchdog doesn't fire.

Flush the SQ on this drop like the DMA error paths do: close the MPWQE
session, post a NOP and ring the doorbell.

mlx5e_tx_flush() doesn't check whether the NOP leaves less than
stop_room in the SQ. For the DMA error paths that is rare, but a run of
offload drops would post NOPs without stopping the queue, and could
overrun WQEs in flight. So check it in mlx5e_tx_flush(), like the other
producers do. The completion of the NOP wakes the queue again.

The next patch makes the PSP drop reachable from user space, with an
IPv6 extension header set on a PSP socket.

Fixes: 2ac9cfe78223 ("net/mlx5e: IPSec, Add Innova IPSec offload TX data path")
Reviewed-by: Dragos Tatulea <dtatulea@nvidia.com>
Cc: stable@vger.kernel.org
Signed-off-by: Todd Freed <toddfreed@meta.com>
Reviewed-by: Tariq Toukan <tariqt@nvidia.com>
Link: https://patch.msgid.link/20261124010601.3995693-2-toddfreed@meta.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/en_tx.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en_tx.c
@@ -365,6 +365,7 @@ static void mlx5e_tx_flush(struct mlx5e_
 	};
 
 	wqe = mlx5e_post_nop(&sq->wq, sq->sqn, &sq->pc);
+	mlx5e_tx_check_stop(sq);
 	mlx5e_notify_hw(&sq->wq, sq->pc, sq->uar_map, &wqe->ctrl);
 }
 
@@ -672,8 +673,13 @@ netdev_tx_t mlx5e_xmit(struct sk_buff *s
 	}
 
 	/* May send SKBs and WQEs. */
-	if (unlikely(!mlx5e_accel_tx_begin(dev, sq, skb, &accel)))
+	if (unlikely(!mlx5e_accel_tx_begin(dev, sq, skb, &accel))) {
+		/* The skb was dropped: ring the doorbell which the previous
+		 * ones may have deferred to it
+		 */
+		mlx5e_tx_flush(sq);
 		return NETDEV_TX_OK;
+	}
 
 	mlx5e_sq_xmit_prepare(sq, skb, &accel, &attr);
 


