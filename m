Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917397;
	b=CoYx0Buz3bxjCrKZMhaeit3dReGvdBjgE7Ds+XMb8x+FhTsWsUi2HvzZWuC1OVaARimV
	 GYCXOHmIBuKfBoaXLoWrxGBqqBjcrl5/TEEt2iztLG7Uzr6+Tv+9bK+Ze5/99elyBRjoG
	 m6vn4O437Uay71XEa6oWgoQ+SNJHq13+qBsq4CXAyl3f1+9pZwN4oCZKqCIn6bTvBKmQL
	 SQtOdP1UI0UNdJUJdRDObT+Z1JUd1ul6w6Zl2QQ49wHGMKghNdwly6SII1/iuJBTdGO0d
	 CT15qG2iRhnHhzRV7Z1GLQqTGypO+v41lSPB4mOIoAqjbuKjH0c0YuobL7ofFruTvhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gLEu3Lq754NlgwBrbv+wePaiYA+4Rmn5IzasH8egS6Y=;
	b=g2/q3PrwyncrGHtgcG+clk8T/rX+ABhRZqrnzHmuYjlqCIYDYdDNbROlHUvtKrVlqf0v
	 y2q6l2nt86rUTNNFCOgSv++JcyLsDTnDg2Lhe9ARQTgMPQlFzdcoi893aftD1jpqzhiV5
	 aDkuWGIEWsvLZhG+Kt6t+k8vFL+ZlrBDCYn5BqBa9hG9+65B2uGtPZz8qPcDQOi78H51S
	 jOcGlApxpt6rMckQPm7GRRP5vDCF92kfscTxE+SoWUg5wkHYyvabgfiKAmUy6L4qLgnks
	 UZNampcAs9zAXI5fCPVotuYD0nO7vo0jnJy8N+kr1zCdn8U69D/ip1QFCPrLDfbjYhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fReW2on6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E810C606A31A;
	Thu, 10 Dec 2026 15:43:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fReW2on6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43B4F1F00A07;
	Thu, 10 Dec 2026 15:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917396;
	bh=gLEu3Lq754NlgwBrbv+wePaiYA+4Rmn5IzasH8egS6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fReW2on65fW52P6nnPTNqw0xuWlAMCwa5iean+VY+DuDKVqf81c4xkMfxzj9sKZSQ
	 F3KzoEIDb/KSR+bjL47qD6g/fIH8XWgR5N//NYx0Xd4UlxqW0C5z5+MbGxM5yh28fZ
	 K0mn5z8KC6oTcoq7HgC15/5vVVPZ3VLIR19QF348=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 214/443] net: stmmac: fix XDP RX buffer DMA sync length
Date: Thu, 10 Dec 2026 14:36:57 +0100
Message-ID: <20261210134025.836183025@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>

[ Upstream commit 363ff816277d4c7064514b160e655bed1dfb3ed8 ]

stmmac_rx() bounded the DMA sync length by the largest data_end seen
before and after the XDP program and passed it to page_pool_put_page()
on the XDP_CONSUMED path. bpf_xdp_adjust_tail() zeroes the grown area,
which dirties the CPU cache, but a later negative adjust only moves
data_end back. If the program grows and then shrinks the tail, both
endpoints miss the zeroed range, so those dirty cache lines are not
written back before the page is reused.

The length was also wrong since commit 88095728511e ("net: stmmac: fix
rx Scatter-Gather support") moved the page_pool DMA window to offset 0
and set max_len to dma_buf_sz + page_offset: the driver still
subtracted buf->page_offset, so it synced [base, data_end - page_offset)
instead of [base, data_end).

On a non-coherent platform those dirty lines can be evicted after the
device has DMA'd the next frame into the recycled page and corrupt it.

Sync the whole page_pool DMA window on the XDP_CONSUMED path with
page_pool_recycle_direct(), as the PASS path and page_pool allocation
already do. The device only writes [page_offset, page_offset +
dma_buf_sz), so syncing [base, base + max_len) covers every cache line
it can touch, regardless of how the program adjusted the packet.

Fixes: be8b38a722e6 ("net: stmmac: Add support for XDP_TX action")
Fixes: 88095728511e ("net: stmmac: fix rx Scatter-Gather support")
Signed-off-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Link: https://patch.msgid.link/20261027-stmmac-xdp-fixes-v2-6-10eae8a093a8@oss.qualcomm.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Dropped the pre_len/sync_len bookkeeping and the fcs_stripped/ctx.* context lines this tree lacks, leaving only the page_pool_recycle_direct() call on the XDP_CONSUMED path. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/stmicro/stmmac/stmmac_main.c    | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 182011f1fb74a..37267394d7ae9 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5464,8 +5464,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		}
 
 		if (!skb) {
-			unsigned int pre_len, sync_len;
-
 			dma_sync_single_for_cpu(priv->device, buf->addr,
 						buf1_len, dma_dir);
 
@@ -5473,24 +5471,14 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 			xdp_prepare_buff(&ctx.xdp, page_address(buf->page),
 					 buf->page_offset, buf1_len, false);
 
-			pre_len = ctx.xdp.data_end - ctx.xdp.data_hard_start -
-				  buf->page_offset;
 			skb = stmmac_xdp_run_prog(priv, &ctx.xdp);
-			/* Due xdp_adjust_tail: DMA sync for_device
-			 * cover max len CPU touch
-			 */
-			sync_len = ctx.xdp.data_end - ctx.xdp.data_hard_start -
-				   buf->page_offset;
-			sync_len = max(sync_len, pre_len);
-
 			/* For Not XDP_PASS verdict */
 			if (IS_ERR(skb)) {
 				unsigned int xdp_res = -PTR_ERR(skb);
 
 				if (xdp_res & STMMAC_XDP_CONSUMED) {
-					page_pool_put_page(rx_q->page_pool,
-							   virt_to_head_page(ctx.xdp.data),
-							   sync_len, true);
+					page_pool_recycle_direct(rx_q->page_pool,
+								 virt_to_head_page(ctx.xdp.data));
 					buf->page = NULL;
 					rx_dropped++;
 					goto next;
-- 
2.53.0



