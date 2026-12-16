Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443831;
	b=Iy8L7MAVdlCcUavMnX0LudLlgRdAV0CCl1JgsQtdl6DIX9uIyNMEcQy3sPlSak/Hg8MS
	 eLiM77F95e/hOf6gNVxHZNEMpi2yHebuC4TNYFTKducJUOw2Nfeb5CwNNNdfkMXHwO5HX
	 h8w1aq+MPvkGZ9+1W31aUnqOKt11hT/vVQndYs2LJjxyj8Rs1yku+t8IAW9GUU8WQlwhp
	 Qge674/5ihSdjsQYk+Sj8sSUdK17eU+0Rk3TH8wTW91IN2N1XvhNhvdIpjfaOqTlfr3Gx
	 ai6dJApzpSvWAtP9gCRgIHk2fdG30cpV6fYyzIJ7Ls1Vz89wUhfb9yZ9vtpZL+P7l5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v1pKEFPMIKzI7LZlLlYpKN0QImRuYp5Ofa1XRS6K1Q4=;
	b=bigVgiLQmq/ecFwCOpMNvIUb8rn/FkluJBA/EB3ucbKUemhrl7Fj32ggEE4aK4LnJAiR
	 cykuWoiHawxAu+U0TncPxvGpgKG1ImsRpDtC7LY65L3CnzsbUQGYJZsvXNkey/aNCdxy8
	 Y/Vglte49gQLTeuycbmW+zveHqE+Uqu5sHGchdXhgFyCgk1BNeIvpvb2ZlDID+Z9QSugS
	 tdxeQz6RtqhffM+0cibBx0vnwnAwDYaimf2PDEzGzi2qhejg28Fc09taUBfuoqWZHYY8G
	 n/6Jt7nduYspiBI1Krj5fM5yXqJslmGdk/Mqj/Rng66L+R89dNrI8CEvo344s879Llw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J2FZGdW7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B749D606A33B;
	Wed, 16 Dec 2026 17:57:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J2FZGdW7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E20D51F00936;
	Wed, 16 Dec 2026 17:57:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443831;
	bh=v1pKEFPMIKzI7LZlLlYpKN0QImRuYp5Ofa1XRS6K1Q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J2FZGdW7EcpwPS1ChiM8DuSYrbwKpq6zlotSRGe3te82ODBntFMvVpBF+1C9em45e
	 thZBM9U8v6G+/5rkRO8t1wVPnS5Nzqxk+Qpb7sb9GvfaOSu65wPZ33Nc0V0/G9rkXc
	 7LvHCGUQBzjIh0WQ5NMTBcLai7lOnjcbVDNtzKRM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Todd Freed <toddfreed@meta.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 524/631] net/mlx5e: ring the tx doorbell when an accel offload drops a packet
Date: Wed, 16 Dec 2026 15:51:40 +0100
Message-ID: <20261216145308.133857549@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -359,6 +359,7 @@ static void mlx5e_tx_flush(struct mlx5e_
 	};
 
 	wqe = mlx5e_post_nop(&sq->wq, sq->sqn, &sq->pc);
+	mlx5e_tx_check_stop(sq);
 	mlx5e_notify_hw(&sq->wq, sq->pc, sq->uar_map, &wqe->ctrl);
 }
 
@@ -671,8 +672,13 @@ netdev_tx_t mlx5e_xmit(struct sk_buff *s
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
 


