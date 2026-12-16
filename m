Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441982;
	b=19s7L/bL+BWV4dsoTb8re8FofutFx2jhDOQXlhIct7b6KRM4YptRpjWawmRFYWHlKflm
	 GpzqgUPBaaY5DO4KZg89NnI8GupxVqY1oAH5U+cQ+k+oA1iHEPVabt1XTQlz+oMUPzs/6
	 Sz3QUZu2Fh/T4/ar5Am7sSgCN/UdextQ4ic/T6FRwppNbauCbw6op8ppCdnhMTkxBWiLX
	 UekfQ4+06K8Dzc8iTgJixlYRiyVk+upK/wT+j3FJEcDtt/EPxYPIvO8Ix1MtjO4s98DdY
	 hIq1JSbzswj7jKmS0Wz3VUelJffe7I955h8Sd854EBTXHToERfRZRkPGnKfCI8/irfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVPqKFXOu5aqeUkyrf9dpf2xKiKCvu0oZeKgEdWq6Yk=;
	b=zJGtfHa9U/Th/icfnLTvvl3rBdcxM84+ApOSre3R+Rlj1r2i9RStm+77J6xCC/4+VWGr
	 sMQiWwK5x1m7sXfmbqqfp+orpCAGCcVjWMkXMnG5Xe7dI1J5xI9EVPfoDRDJPLz1LDT2r
	 x/PwhzPa4mtz4S7RInnpqoo4YFO6oPNn0Yj8ZLkfqp4XQG26lTbB3KP6/wCAc5voceT6O
	 QmzMPQhGF86L2m0JcSb/3k85pOIozjIihUJk7nsfjYwQGSlNM9ZqTIdRwMXOg3rCeNFj9
	 f5tfW0orb1BHGSxM8KV+h4pHsJRDcuSTgvvR4Ge2Y9Oup+LUUm6dGunK+kMYIw/5Ccg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FYo1V3Nq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C2BC606A320;
	Wed, 16 Dec 2026 17:26:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FYo1V3Nq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07841F01568;
	Wed, 16 Dec 2026 17:26:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441982;
	bh=DVPqKFXOu5aqeUkyrf9dpf2xKiKCvu0oZeKgEdWq6Yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FYo1V3NqszF5VQp2lZo0xQmh20VaVtydShWUR34De+uJPAw9IRizhCAYTEUmYcG9+
	 qtAfwDzcraqFLI/JZhfCqcQRsy8gMZrY82+wljW+9yCRcMFohFwuB9IfQD8p/WRv1k
	 8dOEWjC1QVNvsyFnEFvv66HxsiY/ret/9iXFbunM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	Wei Fang <wei.fang@nxp.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 617/747] net: fec: fix TSO DMA mapping failure handling
Date: Wed, 16 Dec 2026 15:51:27 +0100
Message-ID: <20261216145322.203443217@linuxfoundation.org>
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

From: Keisuke Tsukuda <tkdkei@outlook.jp>

commit ca35739fb53ea494c12e82a5fada934b4cec1fc8 upstream.

The TSO descriptor helpers free the skb and return NETDEV_TX_OK when
dma_map_single() fails. As this is zero, fec_enet_txq_submit_tso()
continues after the failure. A failed data mapping then reaches
tso_build_data() with the freed skb, causing a use-after-free.

Return -ENOMEM from the helpers without freeing the skb. The caller
can unmap staged descriptors, free the skb once, and return
NETDEV_TX_OK after consuming the failed packet.

That cleanup must retain BD_ENET_TX_WRAP at the end of the ring.
It must also avoid touching descriptors already owned by the MAC:
the helpers currently set READY as each descriptor is built, so a
prior transmission can advance into a partly mapped TSO packet before
a later mapping fails. Leave the first descriptor unready until all
mappings succeed, then publish it after dma_wmb().

The error cleanup in fec_enet_txq_submit_tso() came from commit
61dc1fd9205b ("net: fec: implement TSO descriptor cleanup").
Backports to older trees need that cleanup or an equivalent.

The mismatch was found by inspecting the TSO error path. On an i.MX6Q
board, test-only 7.4.0-rc2 RAM kernels injected a failure before
the first data DMA mapping using an unregistered netdev and fake TX
ring. The unfixed full caller produced a KASAN use-after-free in
tso_build_data(). With this change, a ring-end test kept the first
descriptor unready, retained WRAP, and freed the skb once without a
KASAN report. The probes performed no real DMA map or transmission.
The hardware race and header mapping failure were not reproduced.
Network selftests were not run.
The updated FEC object built under ARM allyesconfig and allmodconfig
with W=1 using GCC 13.3.

Fixes: 06a4df5863f7 ("net: fec: fix improper use of NETDEV_TX_BUSY")
Cc: stable@vger.kernel.org
Signed-off-by: Keisuke Tsukuda <tkdkei@outlook.jp>
Reviewed-by: Wei Fang <wei.fang@nxp.com>
Link: https://patch.msgid.link/20261128120520.20974-1-tkdkei@outlook.jp
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/freescale/fec_main.c |   21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

--- a/drivers/net/ethernet/freescale/fec_main.c
+++ b/drivers/net/ethernet/freescale/fec_main.c
@@ -752,10 +752,9 @@ fec_enet_txq_put_data_tso(struct fec_ene
 
 	addr = dma_map_single(&fep->pdev->dev, data, size, DMA_TO_DEVICE);
 	if (dma_mapping_error(&fep->pdev->dev, addr)) {
-		dev_kfree_skb_any(skb);
 		if (net_ratelimit())
 			netdev_err(ndev, "Tx DMA memory map failed\n");
-		return NETDEV_TX_OK;
+		return -ENOMEM;
 	}
 
 	bdp->cbd_datlen = cpu_to_fec16(size);
@@ -798,8 +797,11 @@ fec_enet_txq_put_hdr_tso(struct fec_enet
 	unsigned int estatus = 0;
 
 	status = fec16_to_cpu(bdp->cbd_sc);
-	status &= ~BD_ENET_TX_STATS;
-	status |= (BD_ENET_TX_TC | BD_ENET_TX_READY);
+	status &= ~(BD_ENET_TX_STATS | BD_ENET_TX_READY);
+	status |= BD_ENET_TX_TC;
+	/* Keep the first descriptor unavailable until all mappings succeed. */
+	if (bdp != txq->bd.cur)
+		status |= BD_ENET_TX_READY;
 
 	bufaddr = txq->tso_hdrs + index * TSO_HEADER_SIZE;
 	dmabuf = txq->tso_hdrs_dma + index * TSO_HEADER_SIZE;
@@ -814,10 +816,9 @@ fec_enet_txq_put_hdr_tso(struct fec_enet
 		dmabuf = dma_map_single(&fep->pdev->dev, bufaddr,
 					hdr_len, DMA_TO_DEVICE);
 		if (dma_mapping_error(&fep->pdev->dev, dmabuf)) {
-			dev_kfree_skb_any(skb);
 			if (net_ratelimit())
 				netdev_err(ndev, "Tx DMA memory map failed\n");
-			return NETDEV_TX_OK;
+			return -ENOMEM;
 		}
 	}
 
@@ -907,6 +908,10 @@ static int fec_enet_txq_submit_tso(struc
 	txq->tx_buf[index].buf_p = skb;
 
 	skb_tx_timestamp(skb);
+	dma_wmb();
+	txq->bd.cur->cbd_sc |= cpu_to_fec16(BD_ENET_TX_READY);
+	/* Make the READY update visible before advancing the ring cursor. */
+	dma_wmb();
 	txq->bd.cur = bdp;
 
 	/* Trigger transmission start */
@@ -933,7 +938,7 @@ err_release:
 					 DMA_TO_DEVICE);
 
 		/* Clear standard buffer descriptor fields */
-		tmp_bdp->cbd_sc = 0;
+		tmp_bdp->cbd_sc &= cpu_to_fec16(BD_ENET_TX_WRAP);
 		tmp_bdp->cbd_datlen = 0;
 		tmp_bdp->cbd_bufaddr = 0;
 
@@ -948,7 +953,7 @@ err_release:
 
 	dev_kfree_skb_any(skb);
 
-	return ret;
+	return NETDEV_TX_OK;
 }
 
 static netdev_tx_t


