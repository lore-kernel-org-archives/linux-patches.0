Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914393;
	b=vu+jiIA+oZAdE1986VGhKuGJS9utVkL5kkZOnHT7CqY3HZzrvv7ol2SRE6R12LmMM5bf
	 hFasKM4aYFpkYdhrEa0VbnWnEhQzAuS+/pEKLoZPSS06kVnUxK2dw54p/AfAThFV5Z65d
	 81pgLnQXPnDcm3/feMBaemv6HEMrRks/MdMl3FavzjSScsyio3Nlrb2sVEHGXewKpF//i
	 iuCrUMJeX47wHWJbYBh8qNQuzRYXEIAC7g+YpHx5pSQAP5pkqDerwc44sINdMGIBtDT8u
	 y8h3umq4NAruR8LBmKXfczDUK6CESS0Sjgvt3YUuh6RjPrXxVO7ShqG431zlMOnQXzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914393;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bCED2Ure/TdDkWJdJizY9K/hozFApTd/Eggs0AneyN8=;
	b=YZpib8Sw62UJ2BWqGnhWvHINh156/Y+ankDncQgmBCY8KVBKLqVBvd8FlOWUh0BI3bTK
	 6jIEd6ZOyrUrBFaZ7bKu33F7mRbjKfAKPouwHwY2dI5mKBfbA92wrMqaXp+zUycQlSj+q
	 ixSFr1J2tVxtongMhyI662zuwGVL0T4332ttwoGEtJHw7d1XubeXk/VLKStk7G/14LFV1
	 1qkg7YIhLDZWky63jE2dyTqX564BXkONnTTLgdHxEWMjlh303MHWMqM9UwBt2FOZBVZw5
	 kPJKT1JNgXZLSi7jYnYSNogb6aujAqYksD9bVWmyOC/hZWdzfnQr1z0TXeTYGtQIJMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Km1NIUQN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E8CA606A31D;
	Thu, 10 Dec 2026 14:53:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Km1NIUQN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E2E7C1F0092B;
	Thu, 10 Dec 2026 14:53:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914393;
	bh=bCED2Ure/TdDkWJdJizY9K/hozFApTd/Eggs0AneyN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Km1NIUQNdby2W3Sv55ifPTMVKx7AI1zhe1V2lqPA1r+2QFS1JHZ3SqQHouR8WPEgV
	 KF55QBAqBEQjgUlygMcqjxtkldxIUE6IlMsNzY/OpUWzyr9Pp/Td+WvgP3exUJWq1V
	 a9IRKMD9JhICotowvMC08Nx0DOJJ+t6/kNSl/+pM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seiji Nishikawa <snishika@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 251/592] nvme-tcp: fix use of a released socket in nvme_tcp_poll()
Date: Thu, 10 Dec 2026 14:35:22 +0100
Message-ID: <20261210134038.865256741@linuxfoundation.org>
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
index 9ff0291e4beba..bbecb613f237c 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -3129,18 +3129,32 @@ static void nvme_tcp_map_queues(struct blk_mq_tag_set *set)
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



