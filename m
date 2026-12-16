Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439451;
	b=EaIkwR9AyjC6ne6KwWJTm6+DXizF36QImhRZdz1GnqOhXpQSmj9hOUTbgURzuB6Yzcas
	 cPfsTmWXCqC7AtISorh3ihf84YpwInKMgMfjI2aZ/Yyej/flGqHQn6gCE/cUH/EgS2UlY
	 rgOgAWQAbbuXPg2vbyyp0ESBXMveCLg3ApdQLxBJ2HG6THi9nRN2TXJaOphBcpMpwGf1O
	 SEuPUhJTqlwcH9hLKMjPrpK3R6zJm5B0kI45LEpasVYMx/xZFr4xm9tf5fEAR4tINH5jU
	 ygBqDLEZvzuiZJxhd9QLtqpOj0/eIzSOviYMi0/N/b5o6A/dGo7FNxnyB2uP2G5uCWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sqgF6Ri14KTSrEhg49vbRIdLAicnoMT6c/GELEgFJ/w=;
	b=3IbFKKu2fg2gq3Zbr8pcXaKf7C92YpP6pUzIt/zdjHvojesWUVCuNLJHzZxum5mxhpJm
	 8m5FlVS/L7R97LXKvQE0l9ctiRiTBzXs1vTnrQ9SDttZ/CFNeZl8X4O5sjpo8IwlFhnDI
	 EeiKt0XXgh3cwHV8asibTy17fG5B92aGnUvyxT7mhgxgwbZQZt/gSKWymrsLgGH0U9AK/
	 LNpJ9wULKHxcB6brQwedqaxrPLFUuPs2ueiUqMWpc78AsSXGXujnFAaQHoNzP8KMEBmdw
	 3+IH/rK6XRmZMSjz4nTG6ZjEowSHpefmPGA4KsQQ+aOFhX6WK+QgVFF0w091jRTN3Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qEI1ZRWX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D951B606A31D;
	Wed, 16 Dec 2026 16:44:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qEI1ZRWX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF5D1F01565;
	Wed, 16 Dec 2026 16:44:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439451;
	bh=sqgF6Ri14KTSrEhg49vbRIdLAicnoMT6c/GELEgFJ/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qEI1ZRWX4SswaaL2Eik8Pn0J3XtsmpKK+YePXCo5I1WrmMlYvZJ0++ousLEI7D4Lg
	 FinLQ2nhwkaXEnzzhODbIHLUH8u2WrEaA4tO9SjCBVWoqJGVL+0ixDGxQyeInQY5fE
	 TEpAFu4Hi+G2Ulo2DWYwHh+0c7Un01qF8lOdR2HI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eugene Markus <eugene@fiftyone-percent.net>,
	Sandeep Haemoon <sandeeph@loljews.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 702/986] net: ethernet: mtk_eth_soc: reset dma_addr for every RX
Date: Wed, 16 Dec 2026 15:49:21 +0100
Message-ID: <20261216145345.734322499@linuxfoundation.org>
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
@@ -2209,7 +2209,7 @@ static int mtk_poll_rx(struct napi_struc
 	u8 *data, *new_data;
 	struct mtk_rx_dma_v2 *rxd, trxd;
 	int done = 0, bytes = 0;
-	dma_addr_t dma_addr = DMA_MAPPING_ERROR;
+	dma_addr_t dma_addr;
 	int ppe_idx = 0;
 
 	while (done < budget) {
@@ -2218,6 +2218,12 @@ static int mtk_poll_rx(struct napi_struc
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


