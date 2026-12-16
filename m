Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435817;
	b=HoqCZllvRpzk1RFuycxw8UTEGSL5X89kyTfZzJM6QxjWdJ2h/VCBctg5ZD4vEO4hLYP1
	 RujbziUsJr8abN4h2HVt8L0bk+Re/ML5mt28H3n4jlE6lNgeoyVJmrs+Xd2RVb0qF21S/
	 klsx5HZjI/LCDkmfZfOwFdsh4OxwNtDVCBVNTxcwjemOhrFpI4hSbpN/n8Rolf5mTai8U
	 e6Oc/HzgwRkXolotx3XgDXcRTLUYBK3QxlOihEMha0kPcZz2pd7+agBTRseujcx4Ur4Gw
	 6QbqcWN1GdxLgioWYQxkkGM5j3XudHTQaZi3HbY2uE9LjKXfMXBtE3gM+cjalJFGs5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQ8sUYwWxC1wN1CLgdJ+HfrIl9hddFSkDvUGqquogRs=;
	b=uPEbb4tEnMVFkJ13B3lTHiAaxl9bujb9gbTqVIWZgM7+2cRiRCSqXgagSzGddfMckFa1
	 g2DvD90I7TmzeBLIZ21B1wdMyISvTs35ptyW/EWmyNpAZJLx1AYETmgxcO6Uu0dGYx33o
	 P9ZjEpUTAVpPwdPMP7DR6fYpLBTw4xJ6VhI61cvKwt/BXDB4UwrM6YLEN2pkwAPjMNfCf
	 1DeII6PMEDTovXB8uhGKaBavECCxpfvuboSevVLH/A4IRiv2wsARSO0nlxbmObE2k1HRR
	 85zxQzzYrDSILeFR2yp2nXq/POozptCC6vFRgidlSu5iQVLkWwPmrGG3rhfsqozLKHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CnyYtqUj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A783F606A31D;
	Wed, 16 Dec 2026 15:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CnyYtqUj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 072761F01565;
	Wed, 16 Dec 2026 15:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435817;
	bh=fQ8sUYwWxC1wN1CLgdJ+HfrIl9hddFSkDvUGqquogRs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CnyYtqUjPjVv7kjyh7RUo4zUNJZU2TEjbPcd4pRBkv9U+pipMkBtb7LsDkb5F3g98
	 x6gZNIvu1jNXG3juDRNIpSg7B0gSekQ6gD4KRO2MSKbK98CYULbCtbydip7T9HYRI2
	 HD/zr0J+5mfFfBo/CBYfy4GhuFHIaZyGqMllRMZQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Keisuke Tsukuda <tkdkei@outlook.jp>,
	Wei Fang <wei.fang@nxp.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 0835/1124] net: fec: fix TSO DMA mapping failure handling
Date: Wed, 16 Dec 2026 15:49:36 +0100
Message-ID: <20261216145403.749479958@linuxfoundation.org>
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
@@ -746,10 +746,9 @@ fec_enet_txq_put_data_tso(struct fec_ene
 
 	addr = dma_map_single(&fep->pdev->dev, data, size, DMA_TO_DEVICE);
 	if (dma_mapping_error(&fep->pdev->dev, addr)) {
-		dev_kfree_skb_any(skb);
 		if (net_ratelimit())
 			netdev_err(ndev, "Tx DMA memory map failed\n");
-		return NETDEV_TX_OK;
+		return -ENOMEM;
 	}
 
 	bdp->cbd_datlen = cpu_to_fec16(size);
@@ -792,8 +791,11 @@ fec_enet_txq_put_hdr_tso(struct fec_enet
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
@@ -808,10 +810,9 @@ fec_enet_txq_put_hdr_tso(struct fec_enet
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
 
@@ -901,6 +902,10 @@ static int fec_enet_txq_submit_tso(struc
 	txq->tx_buf[index].buf_p = skb;
 
 	skb_tx_timestamp(skb);
+	dma_wmb();
+	txq->bd.cur->cbd_sc |= cpu_to_fec16(BD_ENET_TX_READY);
+	/* Make the READY update visible before advancing the ring cursor. */
+	dma_wmb();
 	txq->bd.cur = bdp;
 
 	/* Trigger transmission start */
@@ -922,7 +927,7 @@ err_release:
 					 DMA_TO_DEVICE);
 
 		/* Clear standard buffer descriptor fields */
-		tmp_bdp->cbd_sc = 0;
+		tmp_bdp->cbd_sc &= cpu_to_fec16(BD_ENET_TX_WRAP);
 		tmp_bdp->cbd_datlen = 0;
 		tmp_bdp->cbd_bufaddr = 0;
 
@@ -937,7 +942,7 @@ err_release:
 
 	dev_kfree_skb_any(skb);
 
-	return ret;
+	return NETDEV_TX_OK;
 }
 
 static netdev_tx_t


