Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870060;
	b=OP0eOaxUKQAoWegCzMiNhk5okrY83MFV4+1zaqLko/uPO4TDe22yZ8vtIC2pjjuE1JDZ
	 bYRX/fjXObsswRnRyvz6qalCA2RmiZk3avW3pSes8WUcJCJcP/31Hez7G0OzCKMeuFcLd
	 FQ40Ydm9A2EwpDD9HPP5gDQAlpYzDghixqTvub3ZrHWvOvweucIlBEM3gvXBij7I6JZ7/
	 WRyxlH8pjM5eciXwIsCiDdMFPvK77NuD/YesSzeoI9K2Dxlm3i71vNPX0Jc/WdJYG9DKf
	 cqGVJA/wk6AGc4/Yd6bL5xNiZyoGl9USB0nZdjesgxTn3290E4dUMAqgt72OlEywocQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870060;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x3FMDxeuDcGfMjGCzAXMB+OlsXY1sAYRNGWrwgpN2w4=;
	b=X2j8ZR3g6Iqs+U7rR8sNew1EloZ2Ua/kpwv5qOSpq1BzpAAC1TNxvqOjMMVAQYVAV6R3
	 3GZgsiPh5Mxy1q2n3rr1/yefjpwMI8weoH+1CT5rWzNChPlWLxt6CpEb8qxV4/eWqr3LV
	 eR4trCcXjckRJXbJRnzfrZs/oIvbnUPudiwqEbXYU7tc91uJrmf+Xd2P89u4/h39uk6kx
	 61a1tiCJYVAD0QQObob0m1kF+0/KE02LNh9M/fT5ZfrXCx8q7l8lbldTYdEdoAyCvOGeB
	 Fw1BnKVOEDF8/G3cNGy59OIHOc2A4SNNhczUz8IEB0HGLG3605wZEian3/SIyOaOc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qmeKdhAC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E69606A31A;
	Mon, 21 Dec 2026 16:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qmeKdhAC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 555D61F000D9;
	Mon, 21 Dec 2026 16:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870059;
	bh=x3FMDxeuDcGfMjGCzAXMB+OlsXY1sAYRNGWrwgpN2w4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qmeKdhACQm9v+bRqH77RLp04eCqk8gfD7mOSAZxigtx8giuq6yfNNB0/PNS6ri1Py
	 E0BrAOcTW4ubt4oE7pipi8O7DggwSoBEvwTcyFRwSik7aCaZrgFOnl5a7SdpVdeek2
	 dZIrI3f2xzVjtfKLkMXJRAR3Hdt9OvJMKPYTc/qw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 286/336] bnxt_en: Return XDP_TX fragments when freeing a TX ring
Date: Mon, 21 Dec 2026 16:53:47 +0100
Message-ID: <20261221155110.025727451@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index 84270bd839a77..f402122371665 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -3464,6 +3464,26 @@ static void bnxt_free_one_tx_ring_skbs(struct bnxt *bp,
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
@@ -11740,9 +11760,6 @@ static void bnxt_tx_queue_stop(struct bnxt *bp, int idx)
 			continue;
 
 		bnxt_hwrm_tx_ring_free(bp, txr, true);
-		bnxt_hwrm_cp_ring_free(bp, txr->tx_cpr);
-		bnxt_free_one_tx_ring_skbs(bp, txr, txr - bp->tx_ring);
-		bnxt_clear_one_cp_ring(bp, txr->tx_cpr);
 	}
 }
 
@@ -16537,6 +16554,7 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
 {
 	struct bnxt *bp = netdev_priv(dev);
 	struct bnxt_rx_ring_info *rxr;
+	struct bnxt_tx_ring_info *txr;
 	struct bnxt_cp_ring_info *cpr;
 	struct bnxt_vnic_info *vnic;
 	struct bnxt_napi *bnapi;
@@ -16570,6 +16588,16 @@ static int bnxt_queue_stop(struct net_device *dev, void *qmem, int idx)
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



