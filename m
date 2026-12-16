Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433701;
	b=2tF911cfLIDo15MZXBAr5FUn0cgP3e+LeVc/mAoGl6g7zgEjtT6nv7bG3qmZaUTaBIL6
	 1gKIwMHes5IP1FrdQfu6NWQ24SNtGo82t1cm8iDN4H3ZaxRZVisJROrLttWtL43JCazcf
	 c+1zWaNqIV5/Sbt7V5VbsklVwWwMANeQv4qChKHWxYd4+QTZrw1QZgqp/779KUu9LX1Ue
	 +b2VoOWOktUFHyFt0iOqioB7HUt3SFt+wWPN3AWp58woLwZkPwitt7QXsUbKUMfMI/r9I
	 2kZI1aUdj3cejEYG0cOY6JmtPnrRt1SizMsblPrun8OavNM5TjXS4xhYA9QAbjuCKIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zqlpxu2ZnA9VOKlpU7aJYbAzIEu2xhpDX/wMHuO4dxs=;
	b=d9qZNre/PD9bkm3/Rcmksi5081EnylVyOM8GPi1EUNa9e2v+Im9yFsKxleqpiaZCJiml
	 zyPFq3IVqWCsc04n7CquqH9vlM40HXuSRwgsaLd63hQLMvg2YAp1AwvfO89g0dF/Um5kL
	 iPQ2vu/SlPDtsN/tvZskB6Ns+b+7zpIRwcZZLRH3IfCCEwKzcJ1t2ay5bp86EgeThY2tw
	 z5wJLzSf9ARSsw3uO7duMk+O7NHNotJylYIoDsfB/8AXX4mHo5lDIharb5bydnhrrQmig
	 SsLEJdWtpkyB0QfI/hY1dVnS+lBABHqgmJxXMIdewSEnrgkKFPjUDgUZOP8dTYDr1zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ztt57FXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5690F606A31D;
	Wed, 16 Dec 2026 15:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ztt57FXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71DA41F01562;
	Wed, 16 Dec 2026 15:08:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433701;
	bh=Zqlpxu2ZnA9VOKlpU7aJYbAzIEu2xhpDX/wMHuO4dxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ztt57FXeEMeMPZ14LalYz1RWJ/86Ye4rjpr+wDS5a4ORqKgkNZBhjqnQNEhCKt44I
	 9BbRy1IXSubacoPL73JC3RfshNEbUImK72fnbCcFiXzXJNRkFzSG4ogsOsMDDj190S
	 KNaPvAUDCdV/ME08ZSP0lHysr0LecGydD09QQnvM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0299/1124] virtio_net: Disable AF_XDP pools on queues above curr_queue_pairs
Date: Wed, 16 Dec 2026 15:40:40 +0100
Message-ID: <20261216145349.935773990@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 3a34a1376752d..4566715df1ebe 100644
--- a/drivers/net/virtio_net.c
+++ b/drivers/net/virtio_net.c
@@ -6023,7 +6023,8 @@ static int virtnet_xsk_pool_disable(struct net_device *dev, u16 qid)
 	struct send_queue *sq;
 	int err;
 
-	if (qid >= vi->curr_queue_pairs)
+	/* Removing XDP can leave the pool on a queue above curr_queue_pairs */
+	if (qid >= vi->max_queue_pairs)
 		return -EINVAL;
 
 	sq = &vi->sq[qid];
-- 
2.53.0



