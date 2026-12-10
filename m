Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914616;
	b=N2E7ESKm+MQveXSMu39mmBXO1QZPDSubcZL4ku9uGpwlPvq8yNdD4ArMrx80SecEu9aC
	 8Vbd3Ek5KZ1lajD94iD943lnYE264G7ZIhsTi+G2gCry/9/VWavbPwfxNiIqzvLQE9NM0
	 vQ24zk2poZNvP+JUB7mYA1FV3VCVN8O5o3VgJz8Eq2UWVo15JyDtJF0+SEHDmPtFPt9Xa
	 LloOoD4ezfXtWl0vLipBDaWghUCxZUAfAOVfcN3aSXS+NIuJLFvAij6O6TaWGKQByG5ZY
	 1uavxikX0BxNKedFYp1wn9KxKuVwSn93Seh5Gj128eb/8RGfE8A0Fj30VCiortetjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914616;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QCJq9u//M/pMmmSbwduDWCQ7BOvW7uaf1JO7NiYF/rQ=;
	b=VpFnlpc50OvwbfJXmElEzt2UhvJFkShLWV6goX5w2ViD4Zt+R9mI/SPhP/fEBOkcdxCA
	 7lwxzdrNP9t0hvFtw3WAKWGfuWXcD04viQd2yZCbUnXY0KqLgmOVR/FF6HCBcMFo/p9Ph
	 FhkKsGbDLDmn6QojaF7gsHnQAP6QW2EQHS+jhk17xyKkrrUT930hZNA0BsS8kplGiIN0A
	 cXl3jZoYRfd4uG01Z0CoeRa6KY8N4eZmGv1zgD9A1xdxwUxnW74XJDJE9NebzabkOdxvS
	 tQUz0qi9qRMpX1JCiNpi0wYNpcC3i3OO3siLhzIj+f/7SZg6ICFhsypMGm1HnMQ9rBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ChXHHmQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120FA606A31A;
	Thu, 10 Dec 2026 14:56:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ChXHHmQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 685EC1F00936;
	Thu, 10 Dec 2026 14:56:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914615;
	bh=QCJq9u//M/pMmmSbwduDWCQ7BOvW7uaf1JO7NiYF/rQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ChXHHmQWmrRdA6xhC3D3yKszVfFRLPGo9JwO87FTRR5Z6DYw9ebR99ZgZytZYu1OG
	 c8GvG4t3V8TLBOtCBiNt1d5ZIOxALSe5WlpZmBTrV6tRLpBfnIuECYWch7eSvLFo2r
	 T+UpNJojHmJc1g02RIQe/GF+HOFD7Ov9yRPgsZ2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 331/592] net: stmmac: fix XDP RX buffer DMA sync length
Date: Thu, 10 Dec 2026 14:36:42 +0100
Message-ID: <20261210134040.803090556@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Dropped the fcs_stripped = false; context lines, which depend on a missing earlier change, so the hunk applies with only the pre_len/sync_len removal and the page_pool_recycle_direct() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../net/ethernet/stmicro/stmmac/stmmac_main.c   | 17 ++---------------
 1 file changed, 2 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 857db7795d60e..740d67aac0c05 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -5669,8 +5669,6 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 		}
 
 		if (!skb) {
-			unsigned int pre_len, sync_len;
-
 			dma_sync_single_for_cpu(priv->device, buf->addr,
 						buf1_len, dma_dir);
 
@@ -5678,29 +5676,18 @@ static int stmmac_rx(struct stmmac_priv *priv, int limit, u32 queue)
 			xdp_prepare_buff(&ctx.xdp, page_address(buf->page),
 					 buf->page_offset, buf1_len, true);
 
-			pre_len = ctx.xdp.data_end - ctx.xdp.data_hard_start -
-				  buf->page_offset;
-
 			ctx.priv = priv;
 			ctx.desc = p;
 			ctx.ndesc = np;
 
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



