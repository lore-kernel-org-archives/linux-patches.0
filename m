Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435798;
	b=ndTyDsuYRjm7ix9EvM5GIAzPp1Njh7FBr8FZKkK3l+O5cX2z60v2v2n2dAf1PUZH1hqV
	 ke0faEbbTv80kU5TVtCk56QMMDxkN5ogYFl9CivdVl+GZyVO047vdBJjYwJeUQdCR+LMd
	 hWLoawyEjQdgrYfk86mgaobT+o+DGmgNuIBWDchVCBbFwtWB9e3PsEwkLgTLPgc1T1UAS
	 00cCvWtLUQOSSFOD8Uj2wyNpgnEZ+rCjq3586l+thrYKHzchuJ1P4fpOuxt0XvPLkcTi7
	 +pRLl2Dc0gnmnXaowUDJG7N1XiWCek4AWTeP8xFzflkNYbXtHNPQeGWtyB4LDZuWOGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pd+f2YaGd0KG56O7mMSb1LmWCgfiOwg042qKZfUYogs=;
	b=FaHBkoCvn77+r1oCJfoaect/kamdXmz9UHd2QTCQaoX2MK1HgdCEIzlZV6hzNdCCptfy
	 TW1J7tE7ARaaG/NJ/0lYxfwhYFSjd+3DSiH0d3tzyg1yrIIY6c5yijMhvIFb5lgSJmF/Q
	 cO63/chfCmqMf8RbZeg1SDVpnOMBTLLAItGg2apTjYEwsSBvtpOKRAbWgiLrXbDliVR/N
	 m28wIleCvrP7A+n8GyH9v0Y970phPj5WlAGnYTtDOcgjKlpMNfuwSrXAwGhpgl+thJzYq
	 KAxYXcxifZ5F68SGXkJYfi2WEC+XCtwca1IoTtN2OPIyBX7mrxaV25Bl9ynz8G01gRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Inne/yYk";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46072606A320;
	Wed, 16 Dec 2026 15:43:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Inne/yYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9276A1F00936;
	Wed, 16 Dec 2026 15:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435798;
	bh=pd+f2YaGd0KG56O7mMSb1LmWCgfiOwg042qKZfUYogs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Inne/yYkricwyfu5X9RL6rHYJDtmfOr4iLp3tMEq1ZlxMFtLNAIKzPLUWFKqhDl2F
	 98ypTT8JEd4JiH7FO4bcBjcQL5FSIvqbhR9RaiC45Rvo8DhkhbCY5q7oOW15F01Dz5
	 U97SVPxzNlJbS1CIkcVC22apug6ER04dNHddJQW8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dragos Tatulea <dtatulea@nvidia.com>,
	Todd Freed <toddfreed@meta.com>,
	Tariq Toukan <tariqt@nvidia.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0828/1124] net/mlx5e: ring the tx doorbell when an accel offload drops a packet
Date: Wed, 16 Dec 2026 15:49:29 +0100
Message-ID: <20261216145403.575836303@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
 


