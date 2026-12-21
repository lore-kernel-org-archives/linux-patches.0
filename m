Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869950;
	b=GA9WevrIUnyqLB4/2QsCooW9HnkTEzWXuwLoLZ/pVqJZII4zsTUdwbFr4CE0pfZu6SXz
	 bccgU0bS+awzoe2FImZJu47mKT1Maf8Cap4BtdSQyNbM/rkn0SMHp/swBD7mGd/EJ6nwf
	 oEsQazBrmwxZ1exxEhJRKsib0Y7BDfRuqMuT9GkrDfaf076FXPbxCUzKPeUGERG1mUmCy
	 IMO0gkMBRTDu3bPVmz5jZXnMJeKeRV/Kwlbm7PUAzc4LsPzWJkS4kRySza5XOPOy1yFWP
	 Mb2VGwkaI6rsgqwrOlDwtdkgo5iSEnp9J/psv9bGNB6RcqQAHsTkXYslJzr42qlxH/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869950;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zBk5oEgvzAihZoLBJHGBb7xyRDZJkZPUfjgQzx0s4Y8=;
	b=vauGa9cgE8lh/85/6/jK16ocV8sRExevhBCFiZehtBXNqfHAlQWzgZd0n5mhzWaUMCFD
	 4U8WC4GtpD6EY16M/QqoyYtkbHdEsP+Nnhq4ek9NL3ae3GSM0b0A8F2qLfKn/nOljwkQH
	 fDMiSPD9xow59/7UgiBTYLxQSQfi/ta3aInry8W83x8FvZtOxcQvNjvB8VpyP3MRT2U6u
	 p5FYnSgwZfLCkrQrOrQadtAIcVRk8QoaX/wm6cDd1RfXaABISqVFXARrKRsZRkzdHsM7m
	 GFfY1ZIgGj3/jiwQS700CSpH4UTBo7ULcCSnP+0F5/D7/McHB+AYcLpPzqnXppAGA/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fXZsmLXZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD0D606A31A;
	Mon, 21 Dec 2026 16:19:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fXZsmLXZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 599821F000D9;
	Mon, 21 Dec 2026 16:19:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869949;
	bh=zBk5oEgvzAihZoLBJHGBb7xyRDZJkZPUfjgQzx0s4Y8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fXZsmLXZtFhA6aaJiz4BGik/udX2HsqzChcpdqqVlLw4WDavTqv0+d5MrAUAaJHGl
	 zSR/BG0EdUyiHnzM3hxzzSauf7d13Gzc9Sr5hoUsnozIXlIIPiasxo/EIGruaBK+GM
	 bqEb762I6uKsgl0bItxe8UaAZwtXaLWysYx8uWOU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 241/336] xsk: Annotate the lockless accesses of cached_need_wakeup
Date: Mon, 21 Dec 2026 16:53:02 +0100
Message-ID: <20261221155108.977217945@linuxfoundation.org>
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

[ Upstream commit 548a0565220f0d095aa203f03f0c84dd33f5cebc ]

Drivers set and clear the need_wakeup flags of a buffer pool from
their NAPI, while sendmsg, recvmsg and poll read them without a lock.
Currently, the RX and TX flags share one byte, and all accesses are
plain. RX and TX may run in different NAPIs, as on igb with separate
RX and TX vectors. Then the helpers of one direction read the byte
while the other changes it, and two updates at once could lose one.

KCSAN reports the race with igb in zero-copy mode:

  BUG: KCSAN: data-race in xsk_clear_rx_need_wakeup / xsk_poll

  read-write to 0xffff0000ca569ba5 of 1 bytes by interrupt on cpu 0:
   xsk_clear_rx_need_wakeup+0x6c/0x90
   igb_clean_rx_irq_zc+0xac0/0xb28
   igb_poll+0x7ac/0x20c8
   __napi_poll+0x64/0x218
   net_rx_action+0x2c4/0x670

  read to 0xffff0000ca569ba5 of 1 bytes by task 328 on cpu 2:
   xsk_poll+0x14c/0x2e8
   sock_poll+0x158/0x180
   do_sys_poll+0x520/0x8a8

  value changed: 0x03 -> 0x02

Keep each direction in a field of its own, with a single writer, and
access the fields with READ_ONCE() and WRITE_ONCE(). Poll reads each
field once. The TX flag still starts set at bind, also in copy mode
and for drivers that never clear it. The ring flags are still set
before the cached flags, as before.

Found with KCSAN on igb in QEMU, with a zero-copy socket whose FILL
ring runs dry. Without this patch, a run gives 103 reports, or 257
with RX and TX vectors on different CPUs. An AI review of v1 found the
plain reads it left, which still give 3 reports there. With this patch
there are none, and the AF_XDP selftests on igb and veth are
unchanged. Not tested on hardware.

Fixes: 77cd0d7b3f25 ("xsk: add support for need_wakeup flag in AF_XDP rings")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>
Link: https://patch.msgid.link/20261209062415.1395606-1-bjorn@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/xsk_buff_pool.h |  3 ++-
 net/xdp/xsk.c               | 27 +++++++++++++++------------
 net/xdp/xsk_buff_pool.c     |  2 +-
 3 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/include/net/xsk_buff_pool.h b/include/net/xsk_buff_pool.h
index 93b60d7294afb..63f7a710b99f3 100644
--- a/include/net/xsk_buff_pool.h
+++ b/include/net/xsk_buff_pool.h
@@ -85,7 +85,8 @@ struct xsk_buff_pool {
 	u32 tx_zc_pending_descs;
 	u32 xdp_zc_max_segs;
 	u8 tx_metadata_len; /* inherited from umem */
-	u8 cached_need_wakeup;
+	u8 cached_rx_need_wakeup;
+	u8 cached_tx_need_wakeup;
 	bool uses_need_wakeup;
 	bool unaligned;
 	bool tx_sw_csum;
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index bd15e1176c92f..538df47c54245 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -51,11 +51,11 @@ static struct kmem_cache *xsk_tx_generic_cache;
 
 void xsk_set_rx_need_wakeup(struct xsk_buff_pool *pool)
 {
-	if (pool->cached_need_wakeup & XDP_WAKEUP_RX)
+	if (READ_ONCE(pool->cached_rx_need_wakeup))
 		return;
 
 	pool->fq->ring->flags |= XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup |= XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_rx_need_wakeup, XDP_WAKEUP_RX);
 }
 EXPORT_SYMBOL(xsk_set_rx_need_wakeup);
 
@@ -63,7 +63,7 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX)
+	if (READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -72,17 +72,17 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup |= XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, XDP_WAKEUP_TX);
 }
 EXPORT_SYMBOL(xsk_set_tx_need_wakeup);
 
 void xsk_clear_rx_need_wakeup(struct xsk_buff_pool *pool)
 {
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_RX))
+	if (!READ_ONCE(pool->cached_rx_need_wakeup))
 		return;
 
 	pool->fq->ring->flags &= ~XDP_RING_NEED_WAKEUP;
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_RX;
+	WRITE_ONCE(pool->cached_rx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_rx_need_wakeup);
 
@@ -90,7 +90,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_TX))
+	if (!READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -99,7 +99,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
 
@@ -1368,7 +1368,7 @@ static int __xsk_sendmsg(struct socket *sock, struct msghdr *m, size_t total_len
 		return 0;
 
 	pool = xs->pool;
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
+	if (READ_ONCE(pool->cached_tx_need_wakeup)) {
 		if (xs->zc)
 			return xsk_wakeup(xs, XDP_WAKEUP_TX);
 		return xsk_generic_xmit(sk);
@@ -1408,7 +1408,7 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
 	if (xsk_no_wakeup(sk))
 		return 0;
 
-	if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
+	if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
 		return xsk_wakeup(xs, XDP_WAKEUP_RX);
 	return 0;
 }
@@ -1431,6 +1431,7 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 	struct sock *sk = sock->sk;
 	struct xdp_sock *xs = xdp_sk(sk);
 	struct xsk_buff_pool *pool;
+	u8 need_wakeup;
 
 	sock_poll_wait(file, sock, wait);
 
@@ -1439,10 +1440,12 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 		goto out;
 
 	pool = xs->pool;
+	need_wakeup = READ_ONCE(pool->cached_rx_need_wakeup) |
+		      READ_ONCE(pool->cached_tx_need_wakeup);
 
-	if (pool->cached_need_wakeup) {
+	if (need_wakeup) {
 		if (xs->zc)
-			xsk_wakeup(xs, pool->cached_need_wakeup);
+			xsk_wakeup(xs, need_wakeup);
 		else if (xs->tx)
 			/* Poll needs to drive Tx also in copy mode */
 			xsk_generic_xmit(sk);
diff --git a/net/xdp/xsk_buff_pool.c b/net/xdp/xsk_buff_pool.c
index 930bf80caee0f..30b36fde95a00 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -208,7 +208,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	 * for supporting drivers that do not implement this
 	 * feature. They will always have to call sendto() or poll().
 	 */
-	pool->cached_need_wakeup = XDP_WAKEUP_TX;
+	pool->cached_tx_need_wakeup = XDP_WAKEUP_TX;
 
 	dev_hold(netdev);
 	/*
-- 
2.53.0



