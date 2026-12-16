Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441023;
	b=TyaC8ZWyjppXe4y6rkSxpPr2n52x+wzAOsJXcekTHpMNuLPRj01ZflWrXNN4Hu1lcJSB
	 ahr47Lw9NHczF5rqg+mZpB3l1Wzx+9lFkV5u+ScFYYoQrqEwW2Pvg7uI9mHisC1pD3gRa
	 X7vo8tvCymmB7CP3iZ66gnKr8nMclqEBiKdZPPddUSewjR7vrRhcu8RrhJbsk/mFsks3b
	 J/8DwZUC8z7d9QKbdU5coPFJ1gEpEJtQfd7N8PxC0AHwsC5wMBbJz7lodLO/WYt/+Fulc
	 ID4MKTM96xF9vEeNClPQ1bG5/fnbD2qElfdha4N5C959+0lJZpEMBhnoHTMq2pmRXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4fCsVaobvX/ntMyGCaTVhAiE97OHwtQVRYcxKQbi9ko=;
	b=O/+4hGMJz6EBWwT1xYVuqix0j1a3ez626ovNCF9R/367+PN6wwYwZsvrh6/Nasb/gvBV
	 2fyO2bf1RCr5ni84j7UTXcEBL3/SbP0NbgEmEDhlfihK5/j0cmWp81utwzj2Dd9ePi5Ia
	 YchbHTeJBLf3cbEMU2nw3txe1qjdZjZs8E0FZ4qWPrwdQraKJ3n5Nlpx+M3TO3VJPSroH
	 qYNAxhLkWvNmaVf7unytvJUeJlOEY5DOL3SNuBjDPXltm/gz/G7Wtb4faCG+OwBRjiOEb
	 IJpTwIhPYsYYytnenMjNLQ9XQ7LStWoUqA0oIzvbnd2kH6LQ1Zc+uxnLZSzfDKjKJmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w7648pRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871CE606A320;
	Wed, 16 Dec 2026 17:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w7648pRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE67C1F00936;
	Wed, 16 Dec 2026 17:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441023;
	bh=4fCsVaobvX/ntMyGCaTVhAiE97OHwtQVRYcxKQbi9ko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w7648pRC9NaLiw/xIRlrl0HV6GsmZY3rEXV4t/ySvHT3UKo1T2Uq2koWZmMZoqApT
	 kIw/QvIgXpEWS3Xa7/B3q4/v0KcR+La/FJ5EbewnPCLcH2Rg+KNl+zCzxkcd+9SRIm
	 xVbsQD0EZ4UFvOk34QZV6eOWQ+UzAr7oC6DRAFMk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 277/747] virtio_net: Disable AF_XDP pools on queues above curr_queue_pairs
Date: Wed, 16 Dec 2026 15:45:47 +0100
Message-ID: <20261216145313.387474136@linuxfoundation.org>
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

From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

[ Upstream commit 1932779607d2fc895464c676a2a420aa07403976 ]

With an XDP program attached, virtnet_xdp_set() adds nr_cpu_ids queue
pairs for XDP_TX and raises curr_queue_pairs and real_num_rx_queues to
match. virtnet_xsk_pool_enable() accepts any queue below
curr_queue_pairs, so an AF_XDP zero-copy socket can be bound to one of
them.

When the program is removed, the queue count goes down again while the
pool stays bound to the driver. When the socket is closed afterwards,
virtnet_xsk_pool_disable() rejects the queue with -EINVAL, and the core
frees the pool anyway:

  WARNING: net/xdp/xsk_buff_pool.c:160 at xp_disable_drv_zc+0x1ee/0x260
  BUG: KASAN: slab-use-after-free in xp_alloc_batch+0x930/0xb40
  Read of size 8 at addr ffff8880028eb400 by task ksoftirqd/0/14
   xp_alloc_batch+0x930/0xb40
   try_fill_recv+0xb27/0x26e0

as rq->xsk_pool still points to it and the queue is refilled from it.

The device going away with XDP attached, e.g. on hot-unplug or driver
unbind, ends the same way without an explicit removal:
unregister_netdevice_many_notify() removes XDP before the xsk notifier
unbinds the socket, so the pool is disabled on a queue above
curr_queue_pairs there as well.

Removing XDP must not fail, so let virtnet_xsk_pool_disable() accept
any queue the driver has, below max_queue_pairs. The receive and send
queues above curr_queue_pairs still exist, so they are unbound as usual.

This was pointed out by the Sashiko review of v1 of this series, and
reproduced in QEMU by binding a socket to an XDP queue and then either
removing XDP and closing the socket, or unbinding the device from
virtio_net.

Fixes: 09d2b3182c8e ("virtio_net: xsk: bind/unbind xsk for rx")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261110153003.23731-3-yanhaishuang@cmss.chinamobile.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/virtio_net.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/virtio_net.c b/drivers/net/virtio_net.c
index f8c9b15e6cbcd..509ef27f853b8 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -5753,7 +5753,8 @@ static int virtnet_xsk_pool_disable(struct net_device *dev, u16 qid)
 	struct send_queue *sq;
 	int err;
 
-	if (qid >= vi->curr_queue_pairs)
+	/* Removing XDP can leave the pool on a queue above curr_queue_pairs */
+	if (qid >= vi->max_queue_pairs)
 		return -EINVAL;
 
 	sq = &vi->sq[qid];
-- 
2.53.0



