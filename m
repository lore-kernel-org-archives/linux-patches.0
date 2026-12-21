Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869146;
	b=RT8VONB4WmCywY/ZMWWeJlQ1Y5CfDoPtthqnEfDSxC0FKXPkFxYmfJlNU1UoWCeL8NhW
	 Tb2Pxq45i4xQfqS0JuFeEPrMXcK8tLqqoWtmG8CT8cnP1CMcBGcuyVFPb/9+ZeL1ch+5b
	 2VAI/bUEu5tn5K6Zvi719u5Veo73Xt/x8kZ7akbpgPQWR/5dQnN8SLgoVUl1NoEaeNoK+
	 hGHSyVmH6QEFXtJsiMPn+r7hJQyxaS6eswRj3jmJ0sGyU9tIzZEcqnXhi9GdY/mw9HAWb
	 7NVEwqFYd3X6AiDo5syYei5HUrP3sT0xIUvQlo6MaY+dql7hO+t1KfftD7rj0feONGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869146;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aaar9Pgh7pbsVtTehbZ3LtakceyHY0Foj0Ni1sRDnWc=;
	b=ZIq/ibk29BKuHqHO6BYHe/DFCJncop8/0Q/TKETyLV2wDpVzMdDmGQPD5lwZ5fNJiVsE
	 dA+84P7cJoh5aAKnNwfkxjYxr4mAS8ajQIwcWCUFW84E1hDbvDfGBXIw+3YymnmQQNGoC
	 7aGvuzrn6A34ruYlcrPh8RygnOssooelrJpsRPVJPnLNYkZLrcZQ+7feW6dQpuCJsKg0J
	 7ySNjTAWgEPehdsGkvOVevn79AW84rxnZAbz57OpUbJXT1mugpG8PB2f6XH40b3n2I6fj
	 iQRi//n4mhPcgkTvq4uwY0250139z7Qa3+6wSJm8HDIP3OOiDiLXwFz9iO84jt2btyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fc3bezcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D17F4606A31A;
	Mon, 21 Dec 2026 16:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fc3bezcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 025CA1F000D9;
	Mon, 21 Dec 2026 16:05:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869146;
	bh=aaar9Pgh7pbsVtTehbZ3LtakceyHY0Foj0Ni1sRDnWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fc3bezcHTpjO8q6jJerpBTIl2/v/2YXOqj+u/54LnBwkLFen/JCXEuviASLHOeqDf
	 58plu/fCjzA0TFJRK0CNf9uH3wg8NMhJLcr+QBZXO2PFeDmCA9M60Km63wZpkDHt4v
	 3iFNm8ny49Q/bWa4mKZfxRBQSX3qRJbqOSkDZPCk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jason Xing <kerneljasonxing@gmail.com>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 281/359] xsk: Annotate the lockless accesses of cached_need_wakeup
Date: Mon, 21 Dec 2026 16:53:01 +0100
Message-ID: <20261221155112.576178257@linuxfoundation.org>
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
index 02e89350faf9a..cc2bb8aaff459 100644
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
index aba113cbbdbf7..e534276792cea 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -56,11 +56,11 @@ static struct kmem_cache *xsk_tx_generic_cache;
 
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
 
@@ -68,7 +68,7 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX)
+	if (READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -77,17 +77,17 @@ void xsk_set_tx_need_wakeup(struct xsk_buff_pool *pool)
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
 
@@ -95,7 +95,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 {
 	struct xdp_sock *xs;
 
-	if (!(pool->cached_need_wakeup & XDP_WAKEUP_TX))
+	if (!READ_ONCE(pool->cached_tx_need_wakeup))
 		return;
 
 	rcu_read_lock();
@@ -104,7 +104,7 @@ void xsk_clear_tx_need_wakeup(struct xsk_buff_pool *pool)
 	}
 	rcu_read_unlock();
 
-	pool->cached_need_wakeup &= ~XDP_WAKEUP_TX;
+	WRITE_ONCE(pool->cached_tx_need_wakeup, 0);
 }
 EXPORT_SYMBOL(xsk_clear_tx_need_wakeup);
 
@@ -1448,7 +1448,7 @@ static int __xsk_sendmsg(struct socket *sock, struct msghdr *m, size_t total_len
 		return 0;
 
 	pool = xs->pool;
-	if (pool->cached_need_wakeup & XDP_WAKEUP_TX) {
+	if (READ_ONCE(pool->cached_tx_need_wakeup)) {
 		if (xs->zc)
 			return xsk_wakeup(xs, XDP_WAKEUP_TX);
 		return xsk_generic_xmit(sk);
@@ -1488,7 +1488,7 @@ static int __xsk_recvmsg(struct socket *sock, struct msghdr *m, size_t len, int
 	if (xsk_no_wakeup(sk))
 		return 0;
 
-	if (xs->pool->cached_need_wakeup & XDP_WAKEUP_RX && xs->zc)
+	if (READ_ONCE(xs->pool->cached_rx_need_wakeup) && xs->zc)
 		return xsk_wakeup(xs, XDP_WAKEUP_RX);
 	return 0;
 }
@@ -1511,6 +1511,7 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
 	struct sock *sk = sock->sk;
 	struct xdp_sock *xs = xdp_sk(sk);
 	struct xsk_buff_pool *pool;
+	u8 need_wakeup;
 
 	sock_poll_wait(file, sock, wait);
 
@@ -1519,10 +1520,12 @@ static __poll_t xsk_poll(struct file *file, struct socket *sock,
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
index 5b012019936a7..0a2542eb00f06 100644
--- a/net/xdp/xsk_buff_pool.c
+++ b/net/xdp/xsk_buff_pool.c
@@ -202,7 +202,7 @@ int xp_assign_dev(struct xsk_buff_pool *pool,
 	 * for supporting drivers that do not implement this
 	 * feature. They will always have to call sendto() or poll().
 	 */
-	pool->cached_need_wakeup = XDP_WAKEUP_TX;
+	pool->cached_tx_need_wakeup = XDP_WAKEUP_TX;
 
 	dev_hold(netdev);
 	/*
-- 
2.53.0



