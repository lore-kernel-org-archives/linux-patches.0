Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441977;
	b=Dxu1QSKg5y5kn2Q0uKxGJrwn2q3+2a4gJBo230Ey9dNFTdR0bJGUtfNj59biKelryPkO
	 eXO1jYCxfQ6kGh/7r7Zxphpmi57eHqkHP0AzTXKpayus9HZFfW6qC/WbapBLzidOsgk9C
	 tgabmQ15pzzJajXG/53mS7y4xOyf3QIZo5szKGSbOfm6JPzFU9jXEYjb2j3ubQL0qcwbA
	 2+gpOY0vP7s/UR4SYcyKcSzxYV8mWtxRqhq2jE4BueprIFSZVLXMf5NceWh0tYgvxZ/Qw
	 O7iRnEbT9amlLbZncPyFkEjIRfhJ5l/ks1W1S1OPM/kHqfw8gi2b4mcN86AeYUcK5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+Gk1risTlzHyae8GmNnOJkd7o9D0UQa4FrrMcm9A69Y=;
	b=14aA/l9FIvEev1D5t5WC8rzamRbfXReBzBsolbjuXAS9HGoGg5vJjvt7qxxy2dYb+5Lq
	 F2w0urPh4QCkS1NWCK6IYProD+nEgvFw/73t5NrAhSESl3o0pQ0EUX6rnANHlKe2IUwn3
	 scsFtmS5RUBzLzrSamNjXDlzhr6rwS6syG2Xjtle78ovu9mNaPE8hGjY6Ei1lfv2O2AnF
	 XbBNAQqRV0IePTj6KnAlDOg33MNd7Yc09ZmMKKwA1GZ4QYHd/6HjGxb2t023EsBqshBrZ
	 relNVsvS1vObv5f967xRMQEt8oraSAW0tVnm/9Bx0rfA0A3s2b5MLdJslwmAx20lvEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDpEuiUi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E98606A333;
	Wed, 16 Dec 2026 17:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NDpEuiUi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55DB31F01568;
	Wed, 16 Dec 2026 17:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441976;
	bh=+Gk1risTlzHyae8GmNnOJkd7o9D0UQa4FrrMcm9A69Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NDpEuiUiKMzHivb/gtSQLOpXwLQapbiAgmyky73h+WcFbiKi9CPmsGiZIgpxmJOug
	 nVrynZ/n36B/D9iBekwmwP6Jv4TaRpj5phbS/PYEK1dGNmLQER42WRX00IkinF7OHC
	 ioY45v9FkU9rl1NSMwmlxMLbR7m8+0QkrAWfZqlI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eugene Markus <eugene@fiftyone-percent.net>,
	Sandeep Haemoon <sandeeph@loljews.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 616/747] net: ethernet: mtk_eth_soc: reset dma_addr for every RX
Date: Wed, 16 Dec 2026 15:51:26 +0100
Message-ID: <20261216145322.179140064@linuxfoundation.org>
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

From: Sandeep Haemoon <sandeeph@loljews.com>

commit 62a62abea3150f4ada4bda942e5b520a3c54dad1 upstream.

mtk_poll_rx() keeps one dma_addr_t across the whole poll loop and only
refreshes it when a replacement buffer was mapped for the descriptor
being processed.  The paths that jump straight to release_desc (no
netdev for the source port, MTK_RESETTING set, or a refill allocation
failure) re-arm the descriptor with the buffer it still holds.  The
address written back must therefore come from the descriptor's own
rxd2, and the release path relies on dma_addr being DMA_MAPPING_ERROR
to select those bits.

The declaration was moved to function scope and initialised to
DMA_MAPPING_ERROR by commit e10a35abb3da ("net: ethernet: mtk_eth_soc:
fix uninitialized variable"), which also added the first check for
that sentinel on the release path.  The check was later replaced with
the FIELD_GET(rxd2) fallback below by commit 6e0490fc36cd ("net:
ethernet: mtk_eth_soc: fix SER panic with 4GB+ RAM").  Because the
sentinel is
only still true before the first successful mapping in a poll, that
fallback has only ever been taken before that point.  From the
second iteration on, the previous descriptor's high address bits are
combined with the current descriptor's low bits in rxd1.  With
MTK_36BIT_DMA and DRAM above 4 GiB the hardware then DMAs the next
frame into kernel memory the driver does not own, silently corrupting
it, and the driver passes the stale contents of the untouched buffer up
the stack.  mtk_rx_clean() unmaps the same mismatched address during a
SER, which is the panic that commit was fixing.

Eugene Markus reports that on an MT7988 board with 8 GiB of RAM,
misdirected frames corrupted page-cache and page-table pages.

Reset dma_addr to DMA_MAPPING_ERROR at the start of every iteration,
so a descriptor that is released without a new mapping keeps its own
address bits.

This change depends on the FIELD_GET(rxd2) fallback, so that commit or
its stable backport has to be present: on a tree without it the
release path would clear the high bits instead of preserving them.

Fixes: 2d75891ebc09 ("net: ethernet: mtk_eth_soc: support 36-bit DMA addressing on MT7988")
Cc: stable@vger.kernel.org
Reported-by: Eugene Markus <eugene@fiftyone-percent.net>
Link: https://lore.kernel.org/all/17e86b6f-25af-43fc-b0ca-a0eb982e6cf4@fiftyone-percent.net/
Tested-by: Eugene Markus <eugene@fiftyone-percent.net>
Signed-off-by: Sandeep Haemoon <sandeeph@loljews.com>
Link: https://patch.msgid.link/patch-d7f0fb2678768cc97f1e9fb7ff0a27b5@loljews.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/mediatek/mtk_eth_soc.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/mediatek/mtk_eth_soc.c
+++ b/drivers/net/ethernet/mediatek/mtk_eth_soc.c
@@ -2032,7 +2032,7 @@ static int mtk_poll_rx(struct napi_struc
 	u8 *data, *new_data;
 	struct mtk_rx_dma_v2 *rxd, trxd;
 	int done = 0, bytes = 0;
-	dma_addr_t dma_addr = DMA_MAPPING_ERROR;
+	dma_addr_t dma_addr;
 	int ppe_idx = 0;
 
 	while (done < budget) {
@@ -2041,6 +2041,12 @@ static int mtk_poll_rx(struct napi_struc
 		u32 hash, reason;
 		int mac = 0;
 
+		/* The release paths below hand the descriptor back with the
+		 * buffer it still holds, so only overwrite its address when
+		 * a new buffer was actually mapped for it.
+		 */
+		dma_addr = DMA_MAPPING_ERROR;
+
 		ring = mtk_get_rx_ring(eth);
 		if (unlikely(!ring))
 			goto rx_done;


