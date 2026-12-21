Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870145;
	b=GoLVuVjyL2fDY/AmgUtOv8AoVT+K5vvYVOT8nN/oeDnk+Pn7xZWdHtlGsP4ZH1xTbRHW
	 7rwWJbRwlmUuUdA+kHhmsZgeGru8vxi5yLs5yux7SaiZn3xseCCZiR1BxroChdeNpRaLl
	 dYoLGvIwvJFO6MHdW//MhkJxDI3ms3nVXYFnIfzUKm3LqRIsov4TeIea6VyPt2ohL9fdd
	 +9bW0EvldQltvGfRxO4kws5AFWMt6Qj0QLEzaL7CVwQYXJn51X3KnzIaoxEMNxAbwrebS
	 7YnMutkVGG9CehfvB/Uqvna4Kg5ynA4EHRwRr6pca9yWugE4qxSHsEaklV6muM45vgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nYcV9sC3WpWQy9z6MRxAM5aHkDX2+u4DE1hsxzVGwhM=;
	b=thrcnBozaNHYA42z+dQPawGZcV5u+HRmWrZwuKzcR6KWYJ/11FB9N0qw+rHLSYISgt4C
	 lkeDNN9P4o7XHsZL5Up9Do1gk79DEJPWm4+MdgAzq0Hdk0aP6nOr3yuMg9y6ooye0RDUc
	 aENouE0uH44ehdlDyDVHLkJDzbHWCHIqz3IoO8BSFM8RFgKgjncKuNp5t6WnbtseFMbT8
	 oqqTGAUPSJekpTF+b5MjogUAMG/tWvoOzLW+NRzM++awRtVFGB216h0vkbABqGhXY5Cbe
	 n2G0MTwMx+RQaVwtuzMuls/P/u1wvhW8I1oemV6BC02HnUJGP0C5/Bn6WMLwlxaPYqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QeE5dV7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EDCB606A31A;
	Mon, 21 Dec 2026 16:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QeE5dV7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 879D51F000D9;
	Mon, 21 Dec 2026 16:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870145;
	bh=nYcV9sC3WpWQy9z6MRxAM5aHkDX2+u4DE1hsxzVGwhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QeE5dV7yQC7PyaOZ1M1coMoIUT/z4Oq42urpYICRZ4g3QHydWzsnZW6DwpMVI+dEg
	 G5dZ4p5Xl8eQdvv9Grkxr/KU+wnVNqJHxl1EA9eS4J2I3mKwOQjS6Hb2Wj+DOfKB3M
	 G1clzsEVwXDdoVWK+K1Y6UoQ3puqdL7OAx6raWn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 274/336] veth: order rx_notify_masked store in the veth_poll() re-arm path
Date: Mon, 21 Dec 2026 16:53:35 +0100
Message-ID: <20261221155109.748246999@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jesper Dangaard Brouer <hawk@kernel.org>

[ Upstream commit d8dc2869c0cbddfbe77fe28487601a769fe7f1cc ]

The re-arm path at the end of veth_poll() has the same store sequence
as __veth_xdp_flush(), without the barrier added in the previous patch.

Normally this is safe. The next poll runs in the same NAPI kthread, or
in softirq on the same CPU, so program order keeps the two stores in
order. Busy polling breaks this. veth GRO sets the NAPI ID on the skb,
so a socket can busy-poll the veth NAPI from another CPU. When the busy
poll loop ends, busy_poll_stop() calls veth_poll() on the busy-polling
CPU, and the re-arm hands NAPI to the kthread on another CPU:

  busy-poll CPU                   NAPI kthread
  -------------                   ------------
  busy_poll_stop()
    veth_poll()
      napi_schedule_prep()
      WRITE_ONCE(masked, true)
      set_bit(SCHED_THREADED)
                                  test_bit(SCHED_THREADED)
                                  veth_poll()
                                    napi_complete_done()
                                    smp_store_mb(masked, false)
  store masked = true lands, overwrites false

The race needs all three: threaded NAPI, busy polling on the same
queue, and an awake kthread. A kthread that sleeps is woken by
wake_up_process(), which orders the stores. The result is the same
latch as in the previous patch. We found this by code review, not in
production. herd7 confirms it: with the barrier only in
__veth_xdp_flush(), the veth-busypoll-rearm litmus tests still reach
the latch. With the helper, they do not. The tests are here:

  https://github.com/netoptimizer/veth-backpressure-performance-testing/tree/main/memory-model

Move the schedule sequence into a helper, veth_napi_schedule(), and use
it in both places. Both callers schedule NAPI the same way, so the
ordering rule now lives in one place.

No functional change for __veth_xdp_flush().

Fixes: 68468d8c4cd4 ("veth: fix races around rq->rx_notify_masked")
Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Signed-off-by: Jesper Dangaard Brouer <hawk@kernel.org>
Link: https://patch.msgid.link/20261209135831.191149-3-hawk@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 32 +++++++++++++++++---------------
 1 file changed, 17 insertions(+), 15 deletions(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index e79f87d58f1d0..5da631449dbde 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -298,19 +298,25 @@ static void veth_ptr_free(void *ptr)
 		kfree_skb(ptr);
 }
 
+static void veth_napi_schedule(struct veth_rq *rq)
+{
+	if (!napi_schedule_prep(&rq->xdp_napi))
+		return;
+
+	WRITE_ONCE(rq->rx_notify_masked, true);
+	/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
+	 * Pairs with try_cmpxchg() in napi_complete_done().
+	 */
+	smp_wmb();
+	__napi_schedule(&rq->xdp_napi);
+}
+
 static void __veth_xdp_flush(struct veth_rq *rq)
 {
 	/* Write ptr_ring before reading rx_notify_masked */
 	smp_mb();
-	if (!READ_ONCE(rq->rx_notify_masked) &&
-	    napi_schedule_prep(&rq->xdp_napi)) {
-		WRITE_ONCE(rq->rx_notify_masked, true);
-		/* Order rx_notify_masked before NAPI_STATE_SCHED_THREADED.
-		 * Pairs with try_cmpxchg() in napi_complete_done().
-		 */
-		smp_wmb();
-		__napi_schedule(&rq->xdp_napi);
-	}
+	if (!READ_ONCE(rq->rx_notify_masked))
+		veth_napi_schedule(rq);
 }
 
 static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
@@ -1002,12 +1008,8 @@ static int veth_poll(struct napi_struct *napi, int budget)
 	if (done < budget && napi_complete_done(napi, done)) {
 		/* Write rx_notify_masked before reading ptr_ring */
 		smp_store_mb(rq->rx_notify_masked, false);
-		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring))) {
-			if (napi_schedule_prep(&rq->xdp_napi)) {
-				WRITE_ONCE(rq->rx_notify_masked, true);
-				__napi_schedule(&rq->xdp_napi);
-			}
-		}
+		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring)))
+			veth_napi_schedule(rq);
 	}
 
 	/* Release backpressure per NAPI poll */
-- 
2.53.0



