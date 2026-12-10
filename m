Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915915;
	b=Z9bbiYyUj3uf2CnfFLnGJv5VsJsR71pPfq6dmsMYmMCnzrCGi05erDgdF3vcFcsYuZ6f
	 jFtYd4ss/mjqmk6/jl/wZ3necRfOpdsjddp2FLQmOug2nCINa9j/MmhYgh584GDimy8vg
	 fjjXkieR1kRXuKKpX2/aLPqcugWTM/kBnu+bavnJJpgJWZEqFqCQdFv4ZCwi5XZzpfoIO
	 7P7yfcB33kGvP++BmdUCeemiOCDfm5WmKJf/Lg7gRYiJRzinx+OjTDzLyJckijnIIhOMh
	 mtzhJXAfLwplFkKxBVGmY/fpugPDKqC4PB/Lv4lEel5Hx0t5IY8nz2ITsw7058Diajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915915;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1acZkOgdZHdXMqE8BVto9s7BMWLX91vsXeg/TiSp2JM=;
	b=eF6GkLOIKxij5DK3EsC+PviB27NiBbsDEeaX6ZqZZFha8XmjiOyCq7EvQ1r9yX/l9E6v
	 g+jhi4BmfPfaxb+0tQso2c8ju1u5G62VlEH5d1Je5zoJVYuW5YZEDg8ujHaWcqJuz5yNo
	 FCTWnFbaQbaBkoAZhWye3VQIwqYfTg4K0wzWsXIA32SEFBBsOdNx+xwLzdpvHKOltfvkI
	 96r6ZKyZ6VrJp4dAdb2xRkX2J4Jqlk5LZ0irBYbftjnzSXrnc+wFl69PhZ+2OOpRkT/dy
	 6ahrBTDgwcY2WoPeMDYOwCOnw5u+cUJ+PNoCh2zyxyra+M9eeKNmmHW4Qh+6Jr/rqRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tb48xrfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1064606A31A;
	Thu, 10 Dec 2026 15:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tb48xrfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 027551F00936;
	Thu, 10 Dec 2026 15:18:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915915;
	bh=1acZkOgdZHdXMqE8BVto9s7BMWLX91vsXeg/TiSp2JM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tb48xrfNA1M0JvRHfq7Ggom+TtBLGkie8V491cYTJ2+klz3QEEZIwcDnOP8ofH2bU
	 7w/tSUe3F3G04fjzL906eA6tGJjIsH6anBTpds+SnOGmnYpfoQIFga7u6d3kYMovFt
	 P7ch5tcjX5v1GvlngQt286ofvyl9YXTKzG3Bepi0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seiji Nishikawa <snishika@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 199/502] nvme-tcp: fix use of a released socket in nvme_tcp_poll()
Date: Thu, 10 Dec 2026 14:35:47 +0100
Message-ID: <20261210134028.489483730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Seiji Nishikawa <snishika@redhat.com>

[ Upstream commit dec3191a73935e2ed7eadffaa0bd3b723a7122a8 ]

A controller reset while polled I/O is running crashes the kernel:

  BUG: kernel NULL pointer dereference, address: 0000000000000018
  #PF: supervisor read access in kernel mode
  #PF: error_code(0x0000) - not-present page
  Oops: Oops: 0000 [#1] SMP PTI
  CPU: 2 UID: 0 PID: 2585 Comm: fio
  RIP: 0010:nvme_tcp_poll+0x14/0xd0 [nvme_tcp]
  Call Trace:
   <TASK>
   blk_mq_poll+0x6e/0xc0
   bio_poll+0x8e/0x140
   iocb_bio_iopoll+0x2e/0x50
   io_do_iopoll+0xda/0x470
   __se_sys_io_uring_enter+0x43f/0x7a0
   do_syscall_64+0xe9/0x340
   entry_SYSCALL_64_after_hwframe+0x76/0x7e

nvme_tcp_poll() reads queue->sock->sk before it checks NVME_TCP_Q_LIVE.
The reset stops the queue and then nvme_tcp_free_queue() releases the
socket and sets queue->sock to NULL. Nothing keeps nvme_tcp_poll() out
of the queue while this happens, so it reads a NULL queue->sock.
Checking NVME_TCP_Q_LIVE before the read of queue->sock does not suffice
because the socket can be released after the check.

In the vmcore of the crash above, the controller is in
NVME_CTRL_CONNECTING, and the queue that was polled has sock == NULL and
flags == 0. The reset work has freed all I/O queues and waits for the
admin queue connect command.

The crash is always reproducible by resetting the controller while
polled I/O is running on a poll queue. For example, connect with
--nr-poll-queues=4, run fio with --ioengine=io_uring --hipri on the
device, and run "nvme reset" every 10 seconds.

Take queue_lock in nvme_tcp_poll() and check NVME_TCP_Q_LIVE under it
before using the socket. nvme_tcp_stop_queue_nowait() clears
NVME_TCP_Q_LIVE under queue_lock, and nvme_tcp_free_queue() releases the
socket under queue_lock. So nvme_tcp_poll() sees either NVME_TCP_Q_LIVE
cleared or a valid socket, and the reset waits until nvme_tcp_poll()
drops the lock. nvme_tcp_get_address() already uses queue_lock in the
same way.

Use mutex_trylock() so that nvme_tcp_poll() does not sleep on the lock.
If the trylock fails, nvme_tcp_poll() returns 0 and the caller polls
again.

Fixes: 1a9460cef571 ("nvme-tcp: support simple polling")
Signed-off-by: Seiji Nishikawa <snishika@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/tcp.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 5c17ee845f836..20f6aa2cccc86 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -2588,18 +2588,32 @@ static void nvme_tcp_map_queues(struct blk_mq_tag_set *set)
 static int nvme_tcp_poll(struct blk_mq_hw_ctx *hctx, struct io_comp_batch *iob)
 {
 	struct nvme_tcp_queue *queue = hctx->driver_data;
-	struct sock *sk = queue->sock->sk;
-	int ret;
+	struct sock *sk;
+	int ret = 0;
 
-	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
+	/*
+	 * A controller reset stops the queue and releases the socket under
+	 * queue_lock. Hold queue_lock so that the socket stays valid while it
+	 * is used here. Do not sleep on the lock. If the trylock fails, return
+	 * 0 and the caller polls again.
+	 */
+	if (!mutex_trylock(&queue->queue_lock))
 		return 0;
 
+	if (!test_bit(NVME_TCP_Q_LIVE, &queue->flags))
+		goto out_unlock;
+
+	sk = queue->sock->sk;
 	set_bit(NVME_TCP_Q_POLLING, &queue->flags);
 	if (sk_can_busy_loop(sk) && skb_queue_empty_lockless(&sk->sk_receive_queue))
 		sk_busy_loop(sk, true);
 	ret = nvme_tcp_try_recv(queue);
 	clear_bit(NVME_TCP_Q_POLLING, &queue->flags);
-	return ret < 0 ? ret : queue->nr_cqe;
+	if (ret >= 0)
+		ret = queue->nr_cqe;
+out_unlock:
+	mutex_unlock(&queue->queue_lock);
+	return ret;
 }
 
 static int nvme_tcp_get_address(struct nvme_ctrl *ctrl, char *buf, int size)
-- 
2.53.0



