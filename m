Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441960;
	b=ng9GINnnqu1QDKOEzzBojkB74oLof54GhyIWHEg7hrc4oXz9PwITVILn7nG6pjmbrIGn
	 LB4/5+r3Vo6PZ4AwxCC85i2fEO9zR+etnAWv9ZzLpSpUDGWm+LFAOrrr2tvdzUuMglw2K
	 xDZmDH/Lf3vOfIp8oDc/wHlRivXYGQNl3b07vZAz5rGG5X5zN69km/D+zyZlOOyuqE1F+
	 MxSwOMF8oypPTCbmDpXr4aifAcXVcwXJa8vMqS8GjVOAvUkH9dTxq0sXp+bkbaJ5RkrqD
	 EM2bjr9OioZf71dcyOi/31Vt3F5WUoyZ0u37jk8Au6gANUQybVC4a2UtQpGg8BD87AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lKq3vOFcE/srwn/rLIflp892uKRcOmHLV8DRlngP6Ns=;
	b=KNfzcW74DlRu7BwyYSBfIqTsO2bjdX5ZP+KeRxU47PPH+hCnN19RXp0KfOVMWMgHlZhY
	 g7nzH7rFxzMPSDbL1BuiNrYX7jc9RP8H3rAOXfQJLNoqILOH0NUySk6gqkWGl+swBoA22
	 TB6/u2gWkg2eM6qAsyluPmVLaLwk7wOEVR+x/OhNX0MSghc0v61uQ81P7iMxHnvetcPR+
	 y3v1ndADTDMwfRvMs4Bgvulx4NgmrDo1/8PxA0Z/MTwnwhoP/pQbHQhVhny4Oqv07b4dc
	 gp80wvL56aiSCgpGIWKbKXCvZ+FIiNxO/WQIdaE3ksFudfdZKLT6CRWo7Gxyk0/Noag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MTN3ewvd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB5E606A320;
	Wed, 16 Dec 2026 17:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MTN3ewvd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67C511F00936;
	Wed, 16 Dec 2026 17:25:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441959;
	bh=lKq3vOFcE/srwn/rLIflp892uKRcOmHLV8DRlngP6Ns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MTN3ewvdDlX8z4I4ITRBb+FXV4rRAiU9JFwf62RBzfQhDgjWIGV6ymlxvw5rvglUu
	 Qjxi3IEgm/E7VpyhQXMQbCi3bUYt6Ae8OYR7qyA3qA+3PGXmaUP5LZIewLyulDqDo+
	 Bf9Er7KFNHHcD26wZclmMiiURJBLiMZ7EVo0Nih8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Todd Freed <toddfreed@meta.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.12 610/747] net/mlx5e: ring the tx doorbell when an accel offload drops a packet
Date: Wed, 16 Dec 2026 15:51:20 +0100
Message-ID: <20261216145322.035576590@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
 


