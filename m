Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869272;
	b=OtGhsQxf6uOWn/8xXFslIP9zf4v6+UQ1beNv7O3bDpFCTBamNYWUrgVa3sj0ROBw9kO+
	 viZuT4sVeQguaHjqbULMzjU4iJxtj28SbNMHCaw1swiUOZ4HiSpYqwBm/INwXetomGJG2
	 MzydBpJUDrVec4+F+EK43orm6vIwgNT4FwAG7MBfcrNB5KpC+F0VkWRTG6zg4TO2HXr+U
	 iQ1AENrK9UsJiaHCirs9YeD3bl/WzsjxpCIR0ND292i5dANwdtoEJqdJccGuJxUMIKRTr
	 qeKbxwe7XINjLBbnqUsJlmM6HLGM9OOmPTnRbFASBrrw1w5Xj0ZXrtji+2wqpC4Z/bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869272;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Bmj2yhvtFOQOsVIDsz+azXdVcKBkILLrmKQtckkIssU=;
	b=Lx/HMOhx3r1l+sCwpHRaEWeMSoLKw2qB8Nnf4tZpzlcORhvvN/3n9KuTO7NJTGmVkqQ9
	 7mFZlevvceBAemEV6/nD5QeIZAFoGtND4bOJI92ajJUU3IPUK3lLdXbf8BikqQ/gyGs9e
	 IqZkBZRFxppj9CkZutnJvGczeXWzmw0E1Uwc3HA2RRtGzHlYmNqTyEmPlyshySiVSqHko
	 Gh+JQsiZx1H6BgHa0WDsb0AhewIsTnn8ufvgaSVoy4zDZxS9TXHGxrc6VuntRbEVYofJQ
	 1o3CDsRorljJZBUNsW2tUrvY1RZ0GbWUJYkpG1BJVvK4kPVQTjGyyd/LyB1SJw2ChHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qsLUkD8i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36362606A31A;
	Mon, 21 Dec 2026 16:07:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qsLUkD8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 983D91F000D9;
	Mon, 21 Dec 2026 16:07:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869272;
	bh=Bmj2yhvtFOQOsVIDsz+azXdVcKBkILLrmKQtckkIssU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qsLUkD8i/WsJKfGkrYwiqxvaZQ+PLvYbULiCxgyCG4byiXcK7VX1/AEGW1myCGq1c
	 h3Jxz+TGh/8MtC0+OKvRkntLxBX2QZpS5cercUvQXbHMy/MdfURayYX7lr3eIJSVeY
	 JaCPjUXXwNF8zi0aA3+yqPwvBSfIZq0h9bTj4UxY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 331/359] bnxt_en: Return XDP_TX fragments when freeing a TX ring
Date: Mon, 21 Dec 2026 16:53:51 +0100
Message-ID: <20261221155113.717839341@linuxfoundation.org>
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

[ Upstream commit 6a892330932e9f21e64ffa9a84507953138048d1 ]

bnxt sends the fragments of a multi-buffer XDP_TX frame from pages of
the RX page pool, and returns them when the frame completes. With TPH,
a queue restart, as bnxt_tph_update() does, frees the TX ring, so
frames still in flight never complete. bnxt_free_one_tx_ring_skbs()
frees only skbs and XDP_REDIRECT frames, so their fragments stay in
flight, and the old page pool is never released.

Return the fragments to the page pool of their RX ring. Close, reset
and a failed open run the same walk, with the NAPI disabled or never
enabled. Like the one for skbs, it must not race with the NAPI
completing the same frames, but the restart walks the TX ring before
it disables the NAPI. Free only the TX ring while the NAPI runs, as
the ring free waits for a completion that the NAPI handles. Free the
completion ring and walk the TX ring once the NAPI is disabled. A
failed ring free is handled as before.

On a BCM57504 at MTU 9000, a link partner sent 8062-byte UDP frames at
49.9 Gb/s, which XDP_TX returned, so the XDP ring was full. 300 RX
queue restarts from a test-only debugfs hook left 154 page pools with
47764 pages in flight. With this patch, none, also under KASAN,
kmemleak and lockdep.

Fixes: fe96d717d38e ("bnxt_en: Extend queue stop/start for TX rings")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261214133447.3099126-4-bjorn@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 34 +++++++++++++++++++++--
 1 file changed, 31 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index d475857a22b40..665d5f6951c42 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3511,6 +3511,26 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
 			continue;
 		}
 
+		/* The head of an XDP_TX frame stays on the RX ring, but its
+		 * fragments go back to the page pool only on completion, see
+		 * bnxt_tx_int_xdp()
+		 */
+		if (idx < bp->tx_nr_rings_xdp && tx_buf->action == XDP_TX) {
+			struct page_pool *pool = txr->bnapi->rx_ring->page_pool;
+
+			last = tx_buf->nr_frags;
+			tx_buf->action = 0;
+			for (j = 1; j <= last; j++) {
+				tx_buf = &txr->tx_buf_ring[(i + j) &
+							   bp->tx_ring_mask];
+				page_pool_put_full_page(pool, tx_buf->page,
+							false);
+				tx_buf->page = NULL;
+			}
+			i += last + 1;
+			continue;
+		}
+
 		skb = tx_buf->skb;
 		if (!skb) {
 			i++;
@@ -11914,9 +11934,6 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 			continue;
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
-		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
-		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
 
@@ -16798,6 +16815,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 {
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
+	struct bnxt_tx_ring_info *txr;
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
@@ -16831,6 +16849,16 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 	napi_disable_locked(&bnapi->napi);
 
 	if (bp->tph_mode) {
+		/* With the NAPI disabled, nothing else uses the TX rings
+		 * bnxt_tx_queue_stop() freed or their completion rings.
+		 */
+		if (bp->flags & BNXT_FLAG_SHARED_RINGS)
+			bnxt_for_each_napi_tx(i, bnapi, txr) {
+				bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
+				bnxt_free_one_tx_ring_skbs(bp, txr,
+							   txr - bp->tx_ring);
+				bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
+			}
 		bnxt_hwrm_cp_ring_free(bp, rxr->rx_cpr);
 		bnxt_clear_one_cp_ring(bp, rxr->rx_cpr);
 	}
-- 
2.53.0



