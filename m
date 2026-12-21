Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869267;
	b=sBwmkM/G8zLt6OcW2QceNwYW0DaRUPsQZr50JiTQxSKSv5RTFxNrO4orV3mZ2ZygSZli
	 EkGAtibhoJ7YpnqOMv8gQ0t6wmQSKS9GUIGjX15SvCiH7thBURdpwoQx2DfAZPRqzMgth
	 oNXBnQhXUixMTizfFOhbDDhMEkR65LQ3cJqpr0R/NmDd2ruBo9UhZlV4g6hHBEmJ/4VIp
	 ECLHWsQh3/68+zsbsYezsw6u9uhVydv1mhfxdmo8+oyqJnP7Isw+rt0Av5VvbTkZ4XbB3
	 pzubU9rYLRLgwYqJsGwQ+OesXAKC/a+KlPBrKieELGjlf1DhbMkg6Zl7eNBdPGeLdDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869267;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QtTxe5PTkFy5jFDMpH7aVGjdBX1woZ4pYGNWr8FvChI=;
	b=J51MSs1lHHBzLWpk0UnKthKp6bAF1WmVlylk/+hU9J9+uF0B3wL58pCiYqVkCjx4MWok
	 LGTt+SeE4blixSUbq5aY/l1eIrmrF7Bskng50SdvGIXYWThyFxqP5Ku4iZ4Hdm4Defx1N
	 V7ZHDvzLulqSs6UVomVax2CF2pDF+G47xtx9ZA5g5zZg3UKzICcdcV9vL3xmewrs0qzO9
	 e3dQf2A2SmgcP0GLiwoMeuMMxHMOAtfelYUH7//sYucZVK+jqF4GcQTFtEG85IyqGXz9o
	 YUReeIa/k0stparC/z+5ASfyhco+OPUQw/uUq/HNBwNVHiBFFRRKUcXcZiQiQ6+FJ9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLJJKKCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38179606A333;
	Mon, 21 Dec 2026 16:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JLJJKKCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AC1B1F000D9;
	Mon, 21 Dec 2026 16:07:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869267;
	bh=QtTxe5PTkFy5jFDMpH7aVGjdBX1woZ4pYGNWr8FvChI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JLJJKKCRYanzJRhV7RqYuYMjwEZgTxonMXCvVA5h0F/Bjy2YBMR2Fp4alQdrl+PYc
	 zabJveQHqgcSWpsH2cmkvmdjui9k+G1wngjzuWYydJzmdpyhIcvwXc9BM222IY14XM
	 AUMYhWKKgouhRPwHlhIFTJ696kjcG/ximP3es1Yk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 329/359] bnxt_en: Do not reset BQL of TX queue 0 when stopping an XDP ring
Date: Mon, 21 Dec 2026 16:53:49 +0100
Message-ID: <20261221155113.672899557@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit 1b038973466e43c1ef44a9bd9ffc7543c4d5c86c ]

With TPH, bnxt_tx_queue_stop() frees the TX rings of the stopped
queue's NAPI. It passes txr->txq_index to
bnxt_free_one_tx_ring_skbs(), which wants a ring index to tell XDP
rings from stack rings, and resets BQL of the TX queue with that
number.

An XDP ring has no TX queue, and its txq_index is 0. With XDP
attached, the NAPI of an RX queue holds only its XDP ring, so each
restart of an RX queue resets BQL of TX queue 0 while that queue keeps
sending. When a packet queued before the reset completes,
dql_completed() finds more completed than queued:

  kernel BUG at lib/dynamic_queue_limits.c:99!
  RIP: 0010:dql_completed+0x23a/0x240
   bnxt_tx_int+0x291/0x390
   __bnxt_poll_work_done+0x28/0x100
   bnxt_poll_p5+0x283/0x460

bnxt_tph_update() restarts an RX queue when its IRQ moves to a CPU
with another steering tag.

Pass the ring index, and reset BQL only for stack rings, by their
txq_index. bnxt_free_tx_skbs() already passes the ring index.

On a BCM57504 with XDP attached and TX queue 0 busy, the first RX
queue restart through that path, from a test-only debugfs hook, hit
the BUG. With this patch, 200 restarts ran clean.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261214133447.3099126-2-bjorn@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 9426cb5df9d33..767c11070e5ef 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3563,7 +3563,10 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 		if (skb)
 			dev_kfree_skb(skb);
 	}
-	netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev, idx));
+	/* XDP rings have no TX queue */
+	if (idx >= bp->tx_nr_rings_xdp)
+		netdev_tx_reset_queue(netdev_get_tx_queue(bp->dev,
+							  txr->txq_index));
 }
 
 static void bnxt_free_tx_skbs(struct bnxt *bp)
@@ -11912,7 +11915,7 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
 		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr->txq_index);
+		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
 		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
-- 
2.53.0



